#!/usr/bin/env bun
// Parse each file separately. jq treats multiple input paths as one stream.
import { readFileSync } from "node:fs";

for (const path of process.argv.slice(2)) {
  try {
    JSON.parse(readFileSync(path, "utf8"));
  } catch (error) {
    console.error(`${path}: ${error}`);
    process.exit(1);
  }
}
