import dictionary;
import lib from "../../lib";

struct Entry {
  value: i64,
  count: u64,
}

fn solve(input: u8[:]) {
  var items: Entry[>..] = [];
  var indices = dictionary<i64, i64> {};

  each_split(input, '\n') {
    let x, result = parse_int(it);
    if result {
      var index = indices.get(x);
      if (index == null) {
        var index = items.len;
        indices.insert(x, index);
        items.push(Entry { value: x, count: 1 });
      } else {
        items[index].count += 1;
      }
    }
  }

  sort(items) { a, b => a.count < b.count };

  var result = 1;
  for x in items[0..3] {
    result *= x.value;
  }

  return result;
}

fn main() {
  test();
  print(solve(input()));
}

fn test() {
  let input: u8[>..] = "";
  join(input, "57 57 55 57 76 78 57 45 43 78 43 76 43 78 57 45 57 76 43 43 76".split(' '), "\n");
  expect(input, 193050, solve);
}
