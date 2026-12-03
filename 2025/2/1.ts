import { readInput } from '../../lib/lib';

function solve(input: string): number {
  const lines = input.toString().trim().split(',');
  const ranges = lines.map(line => line.split('-').map(x => parseInt(x, 10)));

  let total = 0;
  for (const [start, end] of ranges) {
    for (let i = start; i <= end; i++) {
      const s = i.toString();
      if (s.length % 2 === 1) {
        continue;
      }

      if (s.slice(0, s.length / 2) === s.slice(s.length / 2)) {
        total += i;
      }
    }
  }

  return total;
}

console.log(solve(readInput()));
