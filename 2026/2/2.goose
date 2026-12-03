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
  result += jump(index, 0, counts[0]);
  result += jump(index, 5, counts[5]);
  result += jump(index, 4, counts[4]);
  result += jump(index, 3, counts[3]);
  result += jump(index, 2, counts[2]);
  result += jump(index, 1, counts[1]);

  return result;
}

fn jump(index: u8&, current: u8, count: u16) -> i64 {
  if count == 0 {
    return 0;
  }

  let result = (6 + current - index - 1) % 6 + 1 + (count - 1) * 6;
  index = current;

  return result;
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
