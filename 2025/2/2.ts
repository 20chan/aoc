import { readInput } from '../../lib/lib';

function solve(input: string): number {
  const lines = input.toString().trim().split(',');
  const ranges = lines.map(line => line.split('-').map(x => parseInt(x, 10)));

  function isInvalid(x: number): boolean {
    const s = x.toString();
    let invalid = false;

    for (let count = 1; count <= s.length / 2; count++) {
      if (s.length % count !== 0) {
        continue;
      }

      let valid = false;
      for (let offset = 0; offset < s.length - count; offset += count) {
        const a = s.slice(offset, offset + count);
        const b = s.slice(offset + count, offset + 2 * count);
        if (a !== b) {
          valid = true;
          break;
        }
      }

      if (!valid) {
        invalid = true;
        break;
      }
    }

    return invalid;
  }

  let total = 0;
  for (const [start, end] of ranges) {
    for (let i = start; i <= end; i++) {
      if (isInvalid(i)) {
        total += i;
      }
    }
  }

  return total;
}

console.log(solve(readInput()));
