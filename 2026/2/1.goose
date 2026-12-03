import lib from "../../lib";

const COLORS: u8[6] = ['r', 'o', 'y', 'g', 'b', 'v'];

fn solve(input: u8[:]) -> i64 {
  var result = 0;
  var curr = 0;
  for x in trim(input) {
    let next = COLORS.position(x);
    result += if next == curr { 6 } else if next > curr { next - curr } else { 6 + next - curr };
    curr = next;
  }

  return result;
}

fn main() {
  test();
  print(solve(input()));
}

fn test() {
  expect("obbvb", 16, solve);
  expect("roygbv", 11, solve);
  expect("vbgyor", 30, solve);
  expect("vvvvvv", 35, solve);
}
