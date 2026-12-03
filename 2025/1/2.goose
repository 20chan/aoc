import lib from "../../lib";
import math;

fn solve(input: u8[:]) -> i64 {
  var result = 0;
  var value = 50;

  each_split(input, '\n') {
    const direction = if it[0] == 'L' { -1 } else { 1 };
    const amount = parse_int(it[1..]);

    if direction == -1 {
      result += floor((100 - value + amount) / 100.0) as i64;
      if value == 0 {
        result -= 1;
      }
    } else {
      result += floor((value + amount) / 100.0) as i64;
    }

    value = (value + direction * amount) % 100;
  }

  return result;
}

fn main() {
  test();
  print(solve(input()));
}

fn test() {
  expect("""
L68
L30
R48
L5
R60
L55
L1
L99
R14
L82
""", 6, solve);

  expect("""
R50
""", 1, solve);

  expect("""
R250
""", 3, solve);

  expect("""
L50
""", 1, solve);

  expect("""
L250
""", 3, solve);

  expect("""
R10000
""", 100, solve);
}
