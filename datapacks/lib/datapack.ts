import { mkdir, rm, writeFile } from "node:fs/promises";
import { dirname, join } from "node:path";

export const MC_DATA_MAJOR = 129;
export const MC_DATA_MINOR = 0;

export interface PackMCMeta {
  pack: {
    description: string;
    max_format: number;
    min_format: [number, number];
  };
}

/**
 * Creates standard 26.4.1 pack.mcmeta JSON structure.
 */
export function createPackMeta(description: string): PackMCMeta {
  return {
    pack: {
      description,
      max_format: MC_DATA_MAJOR,
      min_format: [MC_DATA_MAJOR, MC_DATA_MINOR]
    }
  };
}

/**
 * Helper to manage emitting files into a pack's `data/` folder.
 */
export function createEmitter(rootDir: string) {
  const dataDir = join(rootDir, "data");

  async function clean() {
    await rm(dataDir, { recursive: true, force: true });
  }

  async function emit(relPath: string, content: string | unknown) {
    const full = join(dataDir, relPath);
    await mkdir(dirname(full), { recursive: true });
    const body = typeof content === "string" ? content : JSON.stringify(content, null, 2);
    await writeFile(full, body.endsWith("\n") ? body : `${body}\n`);
  }

  return { clean, emit, dataDir };
}

/**
 * The command that runs `fn` again after `ticks` ticks. Put it first in `fn` and in the pack's
 * load function, instead of adding `fn` to the tick tag.
 * Horizon parses every command line again each time the line runs (nightly 2026-12-20,
 * `game/administration/functions.rs`). A tick-tag line therefore costs parse time on every tick,
 * even when its selector matches nothing. A scheduled loop costs nothing between its runs.
 * Keep only work that must react within one tick in a tick function.
 */
export function every(fn: string, ticks: number): string {
  return `schedule function ${fn} ${ticks}t replace`;
}

/**
 * Helper to build styled text components.
 */
export function styledText(text: string, color: string = "gold", italic: boolean = false) {
  return { text, color, italic };
}
