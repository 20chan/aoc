import { readInput } from '../../lib/lib';

function solve(input: string): number {
  const lines = input.toString().split('\n');

  let value = 50;
  let password = 0;
  for (const line of lines) {
    if (line.length === 0) {
      continue;
    }

    if (line[0] === 'L') {
      value -= parseInt(line.slice(1), 10);
    } else {
      value += parseInt(line.slice(1), 10);
    }

    value = (value + 100) % 100;

    if (value === 0) {
      password += 1;
    }
  }

  return password;
}

console.log(solve(readInput()));
