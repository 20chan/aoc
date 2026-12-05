import math;
import lib from "../../lib";

fn solve(input: u8[:]) -> i64 {
  let input0: u8[>..] = [];
  for c in input {
    if c != '\n' {
      input0.push(c);
    }
  }

  return calc(input0);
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
  expect("""
rro??
?g
?g???
??r?????
??g?
??
yy?v?o
???v
b?g??
?y??v?or
????r?o
??
?????
?r??v?r
""", 16, solve);
}
