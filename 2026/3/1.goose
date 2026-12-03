import lib from "../../lib";

const COLORS: u8[6] = ['r', 'o', 'y', 'g', 'b', 'v'];

fn solve(input: u8[:]) -> i64 {
  const lines = input.split('\n');

  const width = lines[0].len;
  const height = lines.len;

  let map: bool[>..] = [];
  for y in 0..height {
    for x in 0..width {
      map.push(lines[y][x] == '#');
    }
  }

  fn at(x: i64, y: i64) -> bool {
    return map[y * width + x];
  }

  var result = 0;
  for y in 0..height {
    for x in 0..width {
      if at(x, y) {
        const maxSize = min(width - x, height - y);
        for size in 1..maxSize {
          const valid = at(x + size, y) && at(x, y + size) && at(x + size, y + size);
          if valid {
            result += 1;
          }
        }
      }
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
#...#
.....
.....
.....
#...#
""", 1, solve);
  expect("""
.#..#
.....
.....
.#..#
.....
""", 1, solve);
  expect("""
.....
.....
.##..
.##..
.....
""", 1, solve);
  expect("""
#.###
.##.#
##.##
.#.#.
.##.#
""", 1, solve);

  expect("""
#..#
.##.
.##.
#..#
""", 2, solve);
  expect("""
#...#
.....
..#.#
.....
#.#.#
""", 2, solve);
  expect("""
#...#..
.......
..#...#
.......
#...#..
.......
..#...#
""", 2, solve);
  expect("""
.##..
.##.#
.....
#.##.
..##.
""", 2, solve);

  expect("""
#.#.#
.....
#.#.#
.....
#.#.#
""", 5, solve);

  expect("""
#####
#####
#####
#####
#####
""", 30, solve);
}
