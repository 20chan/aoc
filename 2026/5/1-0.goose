import dictionary;
import math;
import lib from "../../lib";

type hashmap = dictionary<i64, bool>;

enum Inst {
  Number { value: i64 },
  Mult { value: i64 },
  Div { value: i64 },
  Replace { src: i64, dst: i64 },
  Oct,
  Bksp,
}

fn solve(input: u8[:]) -> i64 {
  const parts = parse(input);

  let out = hashmap {};
  out.insert(0, true);

  let depths: Inst[>..] = [];
  for cnt: u8 in 0..4 {
    search(0, cnt, parts, out, depths);
  }

  var result = 0;
  out.each() {
    k, v => result += k;
  };
  return result;
}

fn parse(input: u8[:]) -> Inst[] {
  var result: Inst[>..] = [];

  input.each_split(' ') {
    const x = it[1..^1];
    if x == "oct" {
      result.push(Inst.Oct);
    } else if x == "bksp" {
      result.push(Inst.Bksp);
    } else if x[0] == '*' {
      result.push(Inst.Mult { value: parse_int([x[1]]) });
    } else if x[0] == '/' {
      result.push(Inst.Div { value: parse_int([x[1]]) });
    } else if x.len == 1 {
      result.push(Inst.Number { value: parse_int(x) });
    } else {
      result.push(Inst.Replace {
        src: parse_int([x[0]]),
        dst: parse_int([x[3]])
      });
    }
  }

  return result;
}

recursive fn search(value: i64, depth: u8, parts: Inst[:], out: hashmap&, depths: Inst[>..]&) {
  if depth == 0 {
    if out.insert(value, true) {
      print(value, ": ", depths.map(format));
    }
    return;
  }

  for p in parts {
    depths.push(p);
    search(execute(value, p), depth - 1, parts, out, depths);
    depths.pop();
  }
}

fn execute(value: i64, inst: Inst) -> i64 {
  match inst {
    Number n => value * 10 + n.value,
    Mult m => value * m.value,
    Div d => value / d.value,
    Replace r => replace_digits(value, r.src, r.dst),
    Oct => octal(value),
    Bksp => value / 10,
  }
}

fn replace_digits(value: i64, src: i64, dst: i64) -> i64 {
  let buffer: u8[>..] = "";
  buffer.format_replaced(str(value), str(src), str(dst));
  const result, ok = parse_int(buffer);
  return result;
}

fn octal(value: i64) -> i64 {
  var curr = value;
  var result = 0;
  var p = 0;

  while (curr > 0) {
    result += (curr % 8) * pow(10 as f64,  p) as i64;
    curr /= 8;
    p += 1;
  }

  return result;
}

fn format(inst: Inst) -> u8[] {
  match inst {
    Number n => str("[", n.value, "]"),
    Mult m => str("[*", m.value, "]"),
    Div d => str("[/", d.value, "]"),
    Replace r => str("[", r.src, "->", r.dst, "]"),
    Oct => "[oct]",
    Bksp => "[bksp]",
  }
}

fn main() {
  // test();
  print(solve(input()));
}

fn test() {
  expect("[9] [*9] [/2] [1->9] [oct] [bksp]", 4268, solve);
}
