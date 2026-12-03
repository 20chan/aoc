import lib from "../../lib";

const COLORS: u8[6] = ['r', 'o', 'y', 'g', 'b', 'v'];

fn solve(input: u8[:]) -> i64 {
  const lines = input.split('\n');

  // print(input);

  const width = lines[0].len;
  const height = lines.len;

  let map: bool[>..] = [];
  for y in 0..height {
    for x in 0..width {
      map.push(lines[y][x] == '#');
    }
  }

  inline fn at(x: i64, y: i64) -> bool {
    return map[y * width + x];
  }

  var result = 0;
  for y in 0..height {
    for x in 0..width {
      if at(x, y) {
        const maxSize = min(width - x - 1, height - y - 1);
        for size in 1..maxSize + 1 {
          const maxD = min(height - y - size - 1, x);
          // print("x=", x, " y=", y, " maxSize=", maxSize, " size=", size, " maxD=", maxD);
          for d in 0..maxD+1 {
            // print("d=", d, "(", x + size, ",", y + d, ") (", x - d, ",", y + size, ") (", x + size - d, ",", y + size + d, ")");
            const valid = at(x + size, y + d) && at(x - d, y + size) && at(x + size - d, y + size + d);
            if valid {
              result += 1;
            }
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
.#...
....#
.....
#....
...#.
""", 1, solve);
  expect("""
..#..
.....
#...#
.....
..#..
""", 1, solve);
  expect("""
....#..
.......
#......
.......
......#
.......
..#....
""", 1, solve);

  expect("""
#..#..#
.......
.......
#..#..#
.......
.......
#..#..#
""", 6, solve);
  expect("""
..#....
....#..
.#....#
...#...
#....#.
..#....
....#..
""", 6, solve);

  expect("""
#######
#######
#######
#######
#######
#######
#######
""", 196, solve);
}
