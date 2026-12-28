/** Draws the 16x16 leaf, sapling, tool and extra textures. Nothing is copied from the game. */
import { deflateSync } from "node:zlib";

type Pixel = [number, number, number, number];
const CLEAR: Pixel = [0, 0, 0, 0];
const LEAF = "4b7d31";
const BARK = "6e4e2d";

function crc(bytes: Uint8Array): number {
  let c = ~0;
  for (const b of bytes) {
    c ^= b;
    for (let k = 0; k < 8; k++) c = (c >>> 1) ^ (c & 1 ? 0xedb88320 : 0);
  }
  return ~c >>> 0;
}

function chunk(type: string, data: Uint8Array): Buffer {
  const body = Buffer.concat([Buffer.from(type), data]);
  const out = Buffer.alloc(body.length + 8);
  out.writeUInt32BE(data.length, 0);
  body.copy(out, 4);
  out.writeUInt32BE(crc(body), body.length + 4);
  return out;
}

function png(pixel: (x: number, y: number) => Pixel): Buffer {
  const raw = Buffer.alloc(16 * 65);
  for (let y = 0; y < 16; y++) for (let x = 0; x < 16; x++) raw.set(pixel(x, y), y * 65 + 1 + x * 4);
  const head = Buffer.alloc(13);
  head.writeUInt32BE(16, 0);
  head.writeUInt32BE(16, 4);
  head.set([8, 6, 0, 0, 0], 8);
  return Buffer.concat([
    Buffer.from([137, 80, 78, 71, 13, 10, 26, 10]),
    chunk("IHDR", head),
    // Stored, not compressed: zlib builds differ, and the gate compares the files byte by byte.
    chunk("IDAT", deflateSync(raw, { level: 0 })),
    chunk("IEND", Buffer.alloc(0)),
  ]);
}

function addOutline(grid: Pixel[][], darkHex: string, k = 0.42): void {
  const solid = (x: number, y: number) =>
    x >= 0 && x < 16 && y >= 0 && y < 16 && grid[y][x][3] > 0;
  const copy = grid.map((row) => row.map((p) => [...p] as Pixel));
  const [dr, dg, db] = rgb(darkHex);
  for (let y = 0; y < 16; y++) {
    for (let x = 0; x < 16; x++) {
      if (copy[y][x][3] === 0) continue;
      const edge = !solid(x - 1, y) || !solid(x + 1, y) || !solid(x, y - 1) || !solid(x, y + 1);
      if (edge) {
        grid[y][x] = [
          Math.round(copy[y][x][0] * 0.55 + dr * k),
          Math.round(copy[y][x][1] * 0.55 + dg * k),
          Math.round(copy[y][x][2] * 0.55 + db * k),
          255,
        ];
      }
    }
  }
}

/** A fixed pseudo-random value from 0 to 1, so every run draws the same picture. */
function noise(x: number, y: number, salt: number): number {
  let n = Math.imul(x + 1, 374761393) ^ Math.imul(y + 1, 668265263) ^ Math.imul(salt + 1, 1442695041);
  n = Math.imul(n ^ (n >>> 13), 1274126177);
  return ((n ^ (n >>> 16)) >>> 0) / 2 ** 32;
}

function rgb(hex: string): [number, number, number] {
  return [0, 2, 4].map((i) => parseInt(hex.slice(i, i + 2), 16)) as [number, number, number];
}

function mix(a: string, b: string, t: number): string {
  const [ar, ag, ab] = rgb(a);
  const [br, bg, bb] = rgb(b);
  return [
    Math.round(ar * (1 - t) + br * t),
    Math.round(ag * (1 - t) + bg * t),
    Math.round(ab * (1 - t) + bb * t),
  ]
    .map((v) => Math.max(0, Math.min(255, v)).toString(16).padStart(2, "0"))
    .join("");
}

function shade(hex: string, k: number): Pixel {
  const [r, g, b] = rgb(hex).map((v) => Math.max(0, Math.min(255, Math.round(v * k))));
  return [r, g, b, 255];
}

/** Clustered foliage with organic holes and small resource-tinted leaf tips. */
export function leavesTexture(color: string, salt: number): Buffer {
  const base = mix(LEAF, color, 0.34);
  const dark = mix(base, "1b2b12", 0.35);
  const bright = mix(base, "dff2c2", 0.22);
  const accentDark = mix(color, "1f1c18", 0.28);
  const accentBright = mix(color, "ffffff", 0.26);

  // Tileable cluster mask from 5 leaf tufts.
  const tufts: [number, number, number][] = Array.from({ length: 5 }, (_, i) => [
    Math.floor(noise(i, 1, salt) * 16),
    Math.floor(noise(i, 2, salt) * 16),
    2.8 + noise(i, 3, salt) * 1.4,
  ]);
  const accentCenters: [number, number][] = Array.from({ length: 4 }, (_, i) => [
    Math.floor(noise(i, 11, salt) * 16),
    Math.floor(noise(i, 12, salt) * 16),
  ]);

  return png((x, y) => {
    const holeRoll = noise(x, y, salt + 100);
    const wrapDist = (ax: number, ay: number) => {
      const dx = Math.min(Math.abs(x - ax), 16 - Math.abs(x - ax));
      const dy = Math.min(Math.abs(y - ay), 16 - Math.abs(y - ay));
      return Math.hypot(dx, dy);
    };

    const nearTuft = tufts.some(([tx, ty, r]) => wrapDist(tx, ty) <= r);
    if (!nearTuft && holeRoll < 0.26) return CLEAR;

    // Resource-tinted bud clusters (2-3 px tight clusters, never random confetti).
    const onAccent = accentCenters.some(([ax, ay]) => wrapDist(ax, ay) <= 1.25);
    if (onAccent && noise(x, y, salt + 55) > 0.22) {
      const lit = (x + y) % 3 === 0 || noise(x, y, salt + 56) > 0.65;
      return shade(lit ? accentBright : noise(x, y, salt + 57) < 0.25 ? accentDark : color, 0.96 + 0.1 * noise(x, y, salt + 58));
    }

    // Layered leaf shading: darker underside on bottom-right of each 4x4 cell.
    const lx = x % 4;
    const ly = y % 4;
    const j = noise(x, y, salt + 150);
    if ((lx === 3 && ly >= 2) || (ly === 3 && j < 0.55)) return shade(dark, 0.88 + 0.18 * j);
    if ((lx <= 1 && ly === 0) || (lx === 0 && ly <= 1)) return shade(bright, 0.92 + 0.14 * j);
    return shade(base, 0.84 + 0.26 * j);
  });
}

/** Three distinct sapling silhouettes (rounded, bushy, pine) with outlines and highlights. */
export function saplingTexture(color: string, salt: number): Buffer {
  const leafBase = mix(LEAF, color, 0.28);
  const leafLight = mix(leafBase, "ffffff", 0.2);
  const leafDark = mix(leafBase, "1d2b14", 0.32);
  const style = salt % 3;

  const grid: Pixel[][] = Array.from({ length: 16 }, () => Array.from({ length: 16 }, () => CLEAR));

  // Tapered trunk with root flare.
  for (let y = 7; y <= 14; y++) {
    const stemX = y >= 13 ? [6, 7, 8, 9] : y >= 11 ? [7, 8] : [7, 8];
    for (const x of stemX) {
      if (y === 14 && (x === 6 || x === 9) && noise(x, y, salt) < 0.4) continue;
      const right = x >= 8;
      grid[y][x] = shade(BARK, right ? 0.78 : 1.05 - (y - 7) * 0.02);
    }
  }

  for (let y = 1; y <= 10; y++) {
    for (let x = 2; x <= 13; x++) {
      let inside = false;
      if (style === 0) {
        // Classic rounded oak crown.
        const d = Math.hypot((x - 7.5) * 0.95, (y - 5.2) * 1.15);
        inside = d <= 4.35 || (d <= 5.05 && noise(x, y, salt + 3) > 0.45);
      } else if (style === 1) {
        // Wide bushy canopy.
        const left = Math.hypot(x - 5.5, (y - 5.8) * 1.2) <= 3.3;
        const right = Math.hypot(x - 9.8, (y - 5.5) * 1.15) <= 3.4;
        const top = Math.hypot(x - 7.5, (y - 3.9) * 1.25) <= 3.0;
        inside = left || right || top;
      } else {
        // Layered pine / conifer triangle.
        const tier1 = y >= 1 && y <= 4 && Math.abs(x - 7.5) <= (y - 0.5) * 0.85;
        const tier2 = y >= 4 && y <= 7 && Math.abs(x - 7.5) <= (y - 2.6) * 0.9;
        const tier3 = y >= 7 && y <= 9 && Math.abs(x - 7.5) <= (y - 4.7) * 0.95;
        inside = tier1 || tier2 || tier3;
      }
      if (!inside) continue;

      const light = x <= 7 && y <= 5;
      const under = y >= 7 || x >= 10;
      const bud = noise(x, y, salt + 17) > 0.78;
      if (bud) {
        grid[y][x] = shade(color, light ? 1.16 : 0.92);
      } else if (light && noise(x, y, salt + 19) > 0.35) {
        grid[y][x] = shade(leafLight, 0.92 + 0.14 * noise(x, y, salt + 20));
      } else if (under) {
        grid[y][x] = shade(leafDark, 0.88 + 0.18 * noise(x, y, salt + 21));
      } else {
        grid[y][x] = shade(leafBase, 0.88 + 0.2 * noise(x, y, salt + 22));
      }
    }
  }

  addOutline(grid, "1b2416", 0.45);
  return png((x, y) => grid[y][x]);
}

export function dustTexture(): Buffer {
  return png((x, y) => {
    const wave = Math.sin((x * 0.65 + y * 0.35)) * 0.04;
    const speck = noise(x, y, 400);
    const k = 0.84 + 0.2 * speck + wave;
    return shade(speck > 0.82 ? "e2dac9" : speck < 0.16 ? "b5ab96" : "cfc5b2", k);
  });
}

/** Framed woven sieve mesh with clear openings. */
export function meshTexture(): Buffer {
  return png((x, y) => {
    const border = x === 0 || x === 15 || y === 0 || y === 15;
    if (border) {
      const dark = x === 15 || y === 15;
      return shade(dark ? "7e725c" : "c9bfa9", 0.94 + 0.1 * noise(x, y, 401));
    }
    const warp = x % 3 === 0;
    const weft = y % 3 === 0;
    if (!warp && !weft) return CLEAR;
    if (warp && weft) return shade("f0eadb", 1.0);
    const over = (x + y) % 2 === 0;
    return shade(over ? "dfd6c3" : "b9b09b", 0.92 + 0.1 * noise(x, y, 402));
  });
}

/** Outlined, shaded crooks and hammers with handle grain and beveled heads. */
export function toolTexture(kind: "crook" | "hammer", color: string): Buffer {
  const light = mix(color, "ffffff", 0.28);
  const dark = mix(color, "1c1c20", 0.36);
  const grid: Pixel[][] = Array.from({ length: 16 }, () => Array.from({ length: 16 }, () => CLEAR));

  const drawHandle = () => {
    for (let i = 2; i <= 11; i++) {
      const x = i;
      const y = 15 - i;
      grid[y][x] = shade(BARK, i % 3 === 0 ? 0.82 : 1.02);
      if (x + 1 < 16) grid[y][x + 1] = shade(BARK, 0.72);
    }
  };

  if (kind === "hammer") {
    drawHandle();
    // Ferrule collar.
    grid[5][10] = shade("4d4a46", 1.0);
    grid[5][11] = shade("3a3734", 1.0);
    // Chunky diagonal hammer head with top highlight and bottom bevel.
    for (let y = 1; y <= 8; y++) {
      for (let x = 7; x <= 14; x++) {
        const along = x + (15 - y);
        const across = x - (15 - y);
        if (along >= 19 && along <= 24 && Math.abs(across) <= 5) {
          const edge = along === 19 || along === 24 || Math.abs(across) === 5;
          const top = across < -2 || along === 20;
          const glint = x === 10 && y === 2;
          grid[y][x] = shade(glint ? "ffffff" : edge ? dark : top ? light : color, 0.94 + 0.08 * noise(x, y, 405));
        }
      }
    }
  } else {
    // Shepherd's crook: solid curved hook at top-right.
    for (let i = 2; i <= 10; i++) {
      const x = i;
      const y = 15 - i;
      grid[y][x] = shade(i < 5 ? dark : color, i < 5 ? 0.95 : 0.92 + 0.1 * noise(x, y, 406));
      if (x + 1 < 16 && i >= 3) grid[y][x + 1] = shade(dark, 0.95);
    }
    const hook: [number, number, "l" | "m" | "d"][] = [
      [10, 4, "m"], [11, 3, "l"], [12, 2, "l"], [11, 2, "l"], [10, 2, "l"],
      [9, 2, "m"], [8, 2, "m"], [7, 3, "m"], [6, 4, "d"], [6, 5, "d"],
      [7, 4, "l"], [8, 3, "l"], [9, 3, "m"], [10, 3, "d"], [11, 4, "d"],
      [12, 3, "d"], [13, 3, "d"],
    ];
    for (const [x, y, tone] of hook) {
      grid[y][x] = shade(tone === "l" ? light : tone === "d" ? dark : color, 1.0);
    }
    // Cord wrap near the neck.
    grid[6][9] = shade("c9b48a", 1.0);
    grid[6][10] = shade("9c8660", 1.0);
  }

  addOutline(grid, "18161a", 0.55);
  return png((x, y) => grid[y][x]);
}

/** Sculpted soil mound with outline, base shadow and granules. */
export function heapTexture(color: string): Buffer {
  const light = mix(color, "ffffff", 0.18);
  const dark = mix(color, "191410", 0.34);
  const grid: Pixel[][] = Array.from({ length: 16 }, () => Array.from({ length: 16 }, () => CLEAR));
  for (let y = 5; y <= 13; y++) {
    for (let x = 1; x <= 14; x++) {
      const top = 5 + Math.abs(x - 7.5) * 0.85;
      if (y < top) continue;
      const n = noise(x, y, 403);
      const isBottom = y >= 12;
      const isLit = y <= top + 1.8 && x <= 8;
      grid[y][x] = shade(isBottom ? dark : isLit && n > 0.35 ? light : color, 0.82 + 0.28 * n);
    }
  }
  addOutline(grid, "1e1814", 0.45);
  return png((x, y) => grid[y][x]);
}

/** Glossy shaded core orb, or framed energy block when `solid` is true. */
export function orbTexture(color: string, solid = false): Buffer {
  const light = mix(color, "ffffff", 0.42);
  const dark = mix(color, "10121c", 0.45);
  const grid: Pixel[][] = Array.from({ length: 16 }, () => Array.from({ length: 16 }, () => CLEAR));
  for (let y = 0; y < 16; y++) {
    for (let x = 0; x < 16; x++) {
      const far = Math.hypot(x - 7.5, y - 7.5);
      if (far > 6.2) {
        if (!solid) continue;
        const border = x === 0 || x === 15 || y === 0 || y === 15;
        grid[y][x] = shade(border ? "1d202c" : "2c3144", 0.88 + 0.16 * noise(x, y, 404));
        continue;
      }
      const spec = Math.hypot(x - 5.2, y - 5.0);
      if (spec < 1.35) grid[y][x] = shade("ffffff", 1.0);
      else if (spec < 2.8) grid[y][x] = shade(light, 1.0);
      else if (far > 5.0) grid[y][x] = shade(dark, 0.9);
      else grid[y][x] = shade(color, 1.08 - 0.05 * far);
    }
  }
  if (!solid) addOutline(grid, "141620", 0.55);
  return png((x, y) => grid[y][x]);
}

/** Embossed round medal with shaded gold rim and faceted star. */
export function sealTexture(color: string): Buffer {
  const light = mix(color, "ffffff", 0.25);
  const dark = mix(color, "141016", 0.35);
  const grid: Pixel[][] = Array.from({ length: 16 }, () => Array.from({ length: 16 }, () => CLEAR));
  for (let y = 0; y < 16; y++) {
    for (let x = 0; x < 16; x++) {
      const [dx, dy] = [Math.abs(x - 7.5), Math.abs(y - 7.5)];
      const far = Math.hypot(dx, dy);
      if (far > 6.8) continue;
      if (far > 5.3) {
        grid[y][x] = shade(x + y < 14 ? "f5d96f" : "b58e2f", 1.0);
      } else if (dx + dy < 2.0 || (Math.min(dx, dy) < 0.8 && far < 4.5)) {
        grid[y][x] = shade("ffffff", 1 - 0.04 * far);
      } else if (far > 4.6) {
        grid[y][x] = shade(dark, 0.9);
      } else {
        grid[y][x] = shade(x + y < 13 ? light : color, 0.96);
      }
    }
  }
  addOutline(grid, "3c2c0e", 0.5);
  return png((x, y) => grid[y][x]);
}

/** Outlined royal crown with beveled gold points and faceted jewels. */
export function crownTexture(colors: string[]): Buffer {
  const stones: [number, number][] = [
    [2, 4], [7, 2], [12, 4], [3, 11], [6, 11], [9, 11], [12, 11], [7, 7],
  ];
  const grid: Pixel[][] = Array.from({ length: 16 }, () => Array.from({ length: 16 }, () => CLEAR));
  for (let y = 1; y <= 13; y++) {
    for (let x = 1; x <= 14; x++) {
      const stone = stones.findIndex(([sx, sy]) => (x === sx || x === sx + 1) && (y === sy || y === sy + 1));
      const edge = 4.6 + 4.8 * Math.abs(Math.sin(((x - 2.0) / 11.5) * 2 * Math.PI + Math.PI / 2) - 1) / 2;
      if (y < edge) continue;
      if (stone >= 0) {
        const hi = x === stones[stone][0] && y === stones[stone][1];
        grid[y][x] = shade(hi ? "ffffff" : colors[stone % colors.length], hi ? 1.0 : 0.95);
        continue;
      }
      if (y === 12 || y === 13) grid[y][x] = shade(y === 13 ? "b68924" : "f6d45d", 1.0);
      else grid[y][x] = shade(x <= 6 ? "f8dc6b" : "d9ae38", 1.0 - 0.015 * y);
    }
  }
  addOutline(grid, "3f2e0a", 0.55);
  return png((x, y) => grid[y][x]);
}

/** A furnace front with a burning mouth, in a frame of the tier's metal. */
export function furnaceTexture(color: string): Buffer {
  return png((x, y) => {
    const edge = Math.min(x, y, 15 - x, 15 - y);
    const n = noise(x, y, 512);
    if (edge === 0) return shade(color, 0.55);
    if (edge <= 2) return shade(color, x + y < 15 ? 1.08 - 0.06 * edge : 0.8 + 0.06 * edge);
    const mouth = x >= 5 && x <= 10 && y >= 7 && y <= 11 && !(y === 7 && (x === 5 || x === 10));
    if (!mouth) return shade(y === 5 ? "4a4a4a" : "767676", 0.86 + 0.24 * n);
    const flame = y >= 9 + ((x + 1) % 3);
    return flame || y === 11 ? shade(y === 11 ? "ffd24a" : "f0801e", 1) : shade("1c1613", 1);
  });
}

/** The grey shape that an empty slot of the Tree Pot shows. */
export function slotTexture(kind: "soil" | "sapling" | "hopper" | "food"): Buffer {
  const mark: Pixel = [96, 96, 96, 255];
  const inside = {
    soil: (x: number, y: number) => y >= 6 && y <= 12 && y >= 6 + Math.abs(x - 7.5) * 0.85,
    sapling: (x: number, y: number) => Math.hypot(x - 7.5, y - 5.5) <= 4.2 || ((x === 7 || x === 8) && y <= 13 && y > 5),
    // Three grains, as bone meal.
    food: (x: number, y: number) => [[5, 6], [10, 5], [8, 10]].some(([a, b]) => Math.hypot(x - a, y - b) <= 2.1),
    hopper: (x: number, y: number) => {
      const half = y >= 3 && y <= 7 ? 6 : y >= 8 && y <= 10 ? 4 : y >= 11 && y <= 13 ? 2 : 0;
      return Math.abs(x - 7.5) < half;
    },
  }[kind];
  return png((x, y) => (inside(x, y) ? mark : CLEAR));
}
