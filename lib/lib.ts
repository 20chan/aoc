import { readFileSync } from 'fs';
import { dirname, join } from 'path';

export function readInput(filename = 'input'): string {
  const path = join(dirname(process.argv[1]), filename);
  return readFileSync(path).toString();
}
