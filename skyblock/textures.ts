/** Draws the 16x16 leaf and sapling textures. Nothing is copied from the game. */
import { deflateSync } from "node:zlib";

type Pixel = [number, number, number, number];
const CLEAR: Pixel = [0, 0, 0, 0];
const LEAF = "4c7a34";
const BARK = "6b4f2e";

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

/** A fixed pseudo-random value from 0 to 1, so every run draws the same picture. */
function noise(x: number, y: number, salt: number): number {
  let n = Math.imul(x + 1, 374761393) ^ Math.imul(y + 1, 668265263) ^ Math.imul(salt + 1, 1442695041);
  n = Math.imul(n ^ (n >>> 13), 1274126177);
  return ((n ^ (n >>> 16)) >>> 0) / 2 ** 32;
}

function shade(hex: string, k: number): Pixel {
  const [r, g, b] = [0, 2, 4].map((i) => Math.min(255, Math.round(parseInt(hex.slice(i, i + 2), 16) * k)));
  return [r, g, b, 255];
}

/** The leaf green, pulled towards the tree's colour so trees differ from far away. */
function foliage(color: string): string {
  const part = (hex: string, i: number) => parseInt(hex.slice(i, i + 2), 16);
  return [0, 2, 4].map((i) => Math.round(part(LEAF, i) * 0.55 + part(color, i) * 0.45).toString(16).padStart(2, "0")).join("");
}

/** Specks are two pixels wide, so they stay visible from a distance. */
export function leavesTexture(color: string, salt: number): Buffer {
  return png((x, y) => {
    if (noise(x >> 1, y >> 1, salt) > 0.55) return shade(color, 0.85 + 0.3 * noise(x, y, salt + 50));
    if (noise(x, y, salt + 100) < 0.14) return CLEAR;
    return shade(foliage(color), 0.65 + 0.5 * noise(x, y, salt + 150));
  });
}

export function saplingTexture(color: string, salt: number): Buffer {
  return png((x, y) => {
    if (y >= 9 && (x === 7 || x === 8)) return shade(BARK, x === 7 ? 1 : 0.8);
    const far = Math.hypot(x - 7.5, (y - 6) * 1.1);
    if (far > 5.4 || (far > 4 && noise(x, y, salt) < 0.4)) return CLEAR;
    if (noise(x >> 1, y >> 1, salt + 7) > 0.55) return shade(color, 1);
    return shade(LEAF, 0.7 + 0.5 * noise(x, y, salt + 9));
  });
}

export function dustTexture(): Buffer {
  return png((x, y) => shade("cfc6b4", 0.82 + 0.22 * noise(x, y, 400)));
}

/** Threads with holes between them. */
export function meshTexture(): Buffer {
  return png((x, y) => (x % 3 === 0 || y % 3 === 0 ? shade("e6e0d0", 0.8 + 0.2 * noise(x, y, 401)) : CLEAR));
}

/** A handle from the lower left to the upper right, with the head of the tool on top. */
export function toolTexture(kind: "crook" | "hammer", color: string): Buffer {
  return png((x, y) => {
    const along = (x + 15 - y) / 2;
    const across = x - (15 - y);
    if (kind === "hammer" && along >= 9 && along <= 13 && Math.abs(across) <= 7) {
      return shade(color, along >= 12.5 || Math.abs(across) >= 6 ? 0.65 : 0.85 + 0.2 * noise(x, y, 402));
    }
    if (kind === "crook" && ((y === 2 && x >= 6 && x <= 12) || (y === 3 && x >= 5 && x <= 12) || (x >= 4 && x <= 5 && y >= 3 && y <= 6))) {
      return shade(color, y === 3 ? 0.75 : 1);
    }
    if (Math.abs(across) <= 1 && along >= 1 && along <= 12) return shade(kind === "crook" ? color : BARK, across > 0 ? 0.75 : 1);
    return CLEAR;
  });
}

/** A small heap, for the soils. */
export function heapTexture(color: string): Buffer {
  return png((x, y) => (y >= 5 + Math.abs(x - 7.5) * 0.9 && y <= 13 && x >= 1 && x <= 14 ? shade(color, 0.7 + 0.5 * noise(x, y, 403)) : CLEAR));
}

/** A lit ball, for the cores and the final block. */
export function orbTexture(color: string, solid = false): Buffer {
  return png((x, y) => {
    const far = Math.hypot(x - 7.5, y - 7.5);
    if (far > 6.5) return solid ? shade("2a2438", 0.8 + 0.3 * noise(x, y, 404)) : CLEAR;
    return shade(color, far > 5.4 ? 0.55 : 1.25 - 0.09 * Math.hypot(x - 5.5, y - 5));
  });
}

/** A round medal with a bright rim and a star. */
export function sealTexture(color: string): Buffer {
  return png((x, y) => {
    const [dx, dy] = [Math.abs(x - 7.5), Math.abs(y - 7.5)];
    const far = Math.hypot(dx, dy);
    if (far > 7) return CLEAR;
    if (far > 5.6) return shade("e6c65a", x + y < 15 ? 1.1 : 0.7);
    if (dx + dy < 2 || (Math.min(dx, dy) < 1 && far < 4.6)) return shade("ffffff", 1 - 0.04 * far);
    return shade(color, 1.15 - 0.03 * (x + y));
  });
}

/** Three points with a stone each. The colours are those of the seals. */
export function crownTexture(colors: string[]): Buffer {
  const stones: [number, number][] = [[2, 3], [7, 1], [13, 3], [3, 11], [6, 11], [9, 11], [12, 11], [8, 7]];
  return png((x, y) => {
    const stone = stones.findIndex(([sx, sy]) => (x === sx || x === sx + 1) && (y === sy || y === sy + 1));
    if (stone >= 0) return shade(colors[stone % colors.length], y === stones[stone][1] ? 1.2 : 0.85);
    const edge = 5 + 5 * Math.abs(Math.sin(((x - 2.5) / 11) * 2 * Math.PI + Math.PI / 2) - 1) / 2;
    if (x < 2 || x > 14 || y > 13 || y < edge) return CLEAR;
    return shade("f2c84b", y >= 13 || x === 14 ? 0.65 : 1.05 - 0.02 * y);
  });
}
