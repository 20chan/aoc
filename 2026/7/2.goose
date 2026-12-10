import dictionary;
import math;
import vec;
import lib from "../../lib";

enum Location {
  At { x: i32, y: i32 },
  From { dx: i32, dy: i32, from: const u8[:] },
  Between { a: const u8[:], b: const u8[:] },
}

struct Entry {
  name: const u8[:],
  location: Location,
}

enum Reverse {
  From { dx: i64, dy: i64, from: const u8[:] },
  Between { other: const u8[:], dest: const u8[:] },
}

fn get_unwrap<K, V>(dict: dictionary<K, V>&, key: K) -> V {
  const result = dict.get(key);
  guard result else { abort(str("null: ", key)); }
  return result;
}

fn solve(input: u8[:]) -> u8[] {
  let ids: (const u8[:])[>..] = [];
  let idDict = dictionary<const u8[:], bool> {};
  let entries: Entry[>..] = [];

  input.each_split('\n') {
    const name, location = parse(it);

    entries.push(Entry { name, location });
    idDict.insert(name, true);

    match location {
      At at => {},
      From from => {
        idDict.insert(from.from, true);
      },
      Between between => {
        idDict.insert(between.a, true);
        idDict.insert(between.b, true);
      }
    };
  };

  idDict.each() {
    name, _ => ids.push(name);
  };

  let matrix: f32[>..] = [];
  let results: float2[>..] = [];
  let width = ids.len;
  let height = entries.len;

  matrix.push_n(0, width * height);
  results.push_n(float2_0, height);

  for entry, i in entries {
    const id = ids.position(entry.name);

    match entry.location {
      At at => {
        matrix[i * width + id] = 1;
        results[i] = float2 { x: at.x, y: at.y };
      },
      From from => {
        matrix[i * width + id] = 1;

        let fromId = ids.position(from.from);
        matrix[i * width + fromId] = -1;
        results[i] = float2 { x: from.dx, y: from.dy };
      },
      Between between => {
        let aId = ids.position(between.a);
        let bId = ids.position(between.b);

        matrix[i * width + id] = 2;
        matrix[i * width + aId] = -1;
        matrix[i * width + bId] = -1;
      }
    };
  }

  var h = 0;
  var k = 0;
  let buffer: f32[>..] = [];
  buffer.push_n(0, width);

  fn max_pivot() -> i64 {
    var index = h;
    var value = abs(matrix[h * width + k]);

    for i in h..height {
      if abs(matrix[i * width + k]) > value {
        value = abs(matrix[i * width + k]);
        index = i;
      }
    }

    return index;
  }

  while h < height && k < width {
    const i_max = max_pivot();

    if matrix[i_max * width + k] == 0 {
      k += 1;
    } else {
      copy_into(buffer, matrix[i_max * width..(i_max + 1) * width]);
      copy_into(matrix[i_max * width..(i_max + 1) * width], matrix[h * width..(h + 1) * width]);
      copy_into(matrix[h * width..(h + 1) * width], buffer);
      results.swap_at(h, i_max);

      for i in height {
        if i == h { continue }

        let f = matrix[i * width + k] / matrix[h * width + k];
        matrix[i * width + k] = 0;
        for j in k + 1..width {
          matrix[i * width + j] -= matrix[h * width + j] * f;
        }
        results[i] -= results[h] * f;
      }

      h += 1;
      k += 1;
    }
  }

  const xId = ids.position("X");
  for y in height {
    var pass = true;
    for x in width {
      if x != xId && matrix[y * width + x] != 0 {
        pass = false;
        break;
      }
      if x == xId && matrix[y * width + x] == 0 {
        pass = false;
        break;
      }
    }

    if pass {
      const result = results[y] / matrix[y * width + xId];
      return str(result.x as i64, ",", result.y as i64);
    }
  }

  return "";
}

fn dump(ids: (const u8[:])[>..]&, matrix: f32[:], results: float2[:], w: i64, h: i64) {
  let size = 4;
  let line: u8[>..] = "";

  for id in ids {
    format(line, id, "\t");
  }
  print(line);
  line.clear();

  for y in h {
    for x in w {
      format(line, matrix[y * w + x], "\t");
    }

    format(line, results[y]);

    print(line);
    line.clear();
  }

  print();
}

 fn parse(input: u8[:]) -> u8[:], Location {
  const parts = input.split(' ');
  const name = parts[0];

  if parts[2] == "at" {
    const coords = parts[3].split(',').map() { parse_int(it) as i32 };
    return name, Location.At { x: coords[0], y: coords[1] };
  } else if parts[2] == "between" {
    return name, Location.Between { a: parts[3], b: parts[5] };
  } else {
    const coords = parts[2].split(',').map() { parse_int(it) as i32 };
    return name, Location.From { dx: coords[0], dy: coords[1], from: parts[4] };
  }
}

fn main() {
  test();
  print(solve(input()));
}

fn test() {
  expect("""
KDQ is between JRK and JNNTK
KDQ is between X and JNNTK
JRK is at 4,6
""", "4,6", solve);

  expect("""
A is at 10,20
A is +2,-4 from B
M is at 6,30
M is between B and D
P is between D and Q
P is between E and Q
U is between E and V
U is between W and Y
Z is between Y and K
Z is between V and K
W is +3,+3 from X
""", "1,33", solve);
}
