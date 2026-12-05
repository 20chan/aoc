import math;
import lib from "../../lib";

fn solve(input: u8[:]) -> i64 {
  var result = 0;
  input.each_split('\n') {
    result += calc(it);
  }

  return result;
}

fn calc(input: u8[:]) -> i64 {
  if input.len == 1 {
    return 1;
  }

  for len in 1..input.len {
    if check_part(input, len) {
      return len;
    }
  }

  return input.len;
}

fn check_part(input: u8[:], len: i64) -> bool {
  let pattern: u8[>..] = [];
  for c in input[0..len] {
    pattern.push(c);
  }

  const parts = ceil(input.len as f64 / len) as i64;
  for i in 1..parts {
    const start = i * len;
    const end = min((i + 1) * len, input.len);

    const curr = input[start..end];
    for j in curr.len {
      if curr[j] == '?' {
        continue;
      }

      if pattern[j] == '?' {
        pattern[j] = curr[j];
      } else if pattern[j] != curr[j] {
        return false;
      }
    }
  }

  return true;
}

fn main() {
  test();
  print(solve(input()));
}

fn test() {
  expect("rgbrgbrgbr", 3, solve);
  expect("?rv", 2, solve);
  expect("o??v???y", 5, solve);
  expect("??bg?v??", 4, solve);
  expect("??b?????", 1, solve);
  expect("???", 1, solve);
  expect("r", 1, solve);
  expect("rr", 1, solve);
  expect("rb", 2, solve);

  expect("""
rgbrgbrgbr
?rv
o??v???y
??bg?v??
??b?????
???
""", 16, solve);
}
