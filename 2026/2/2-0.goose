import lib from "../../lib";

const COLORS: u8[6] = ['r', 'o', 'y', 'g', 'b', 'v'];

fn solve(input: u8[:]) -> i64 {
  let counts: u16[6] = [0, 0, 0, 0, 0, 0];
  for x in trim(input) {
    let next = COLORS.position(x);
    counts[next] += 1;
  }

  var index: u8 = 0;
  var result = 0;
  print(input);
  for _ in 0..6 {
    const next = next_index(index, counts);

    if counts[next] == 0 {
      continue;
    }

    print([COLORS[index]], " -> ", [COLORS[next]], " distance=", distance(index, next), " steps=", (counts[next] - 1) * 6, " total=", distance(index, next) + (counts[next] - 1) * 6);

    result += distance(index, next);
    result += (counts[next] - 1) * 6;
    index = next;

    counts[next] = 0;
  }

  return result;
}

fn distance(curr: u8, next: u8) -> u8 {
  if next == curr {
    return 6;
  } else if next > curr {
    return next - curr;
  } else {
    return 6 + next - curr;
  }
}

fn next_index(curr: u8, counts: u16[6]) -> u8 {
  var max = 0;
  var next = curr;
  for i: u8 in 0..6 {
    if counts[i] == 0 {
      continue;
    }

    const dist = distance(curr, i);
    if dist > max {
      max = dist;
      next = i;
    }
  }

  return next;
}

fn main() {
  test();
  print(solve(input()));
}

fn test() {
  expect("rybryb", 32, solve);
  expect("vrvbvg", 33, solve);
  expect("groovyyoyo", 55, solve);
  expect("roygbvroygbvroygbv", 103, solve);
}
