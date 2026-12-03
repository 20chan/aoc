import lib from "../../lib";

fn solve(input: u8[:]) -> i64 {
  var result = 0;

  each_split(input, ',') {
    const parts = split(it, '-');
    const start = parse_int(parts[0]);
    const end = parse_int(parts[1]);

    for i in start..end+1 {
      const s = str(i);

      for c in 1..s.len / 2 + 1 {
        if s.len % c != 0 {
          continue;
        }

        var failed = false;
        for j in 1..s.len / c {
          if s[j*c..(j+1)*c] != s[0..c] {
            failed = true;
            break;
          }
        }

        if !failed {
          result += i;
          break;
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
  expect("11-22,95-115,998-1012,1188511880-1188511890,222220-222224,1698522-1698528,446443-446449,38593856-38593862,565653-565659,824824821-824824827,2121212118-2121212124", 4174379265, solve);
}
