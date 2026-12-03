import lib from "../../lib";

fn solve(input: u8[:]) -> i64 {
  var result = 0;
  var value = 50;

  each_split(input, '\n') {
    const direction = if it[0] == 'L' { -1 } else { 1 };
    const amount = parse_int(it[1..]);

    value += direction * amount;
    value = value % 100;

    if value == 0 {
      result += 1;
    }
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
""", 3, solve);
}
