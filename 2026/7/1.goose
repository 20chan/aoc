import dictionary;
import lib from "../../lib";

enum Location {
  At { x: i64, y: i64 },
  From { dx: i64, dy: i64, from: const u8[:] },
  Between { a: const u8[:], b: const u8[:] },
}

fn get_unwrap<K, V>(dict: dictionary<K, V>&, key: K) -> V {
  const result = dict.get(key);
  guard result else { abort(str("null: ", key)); }
  return result;
}

fn solve(input: u8[:]) -> u8[] {
  let locations = dictionary<const u8[:], Location> {};
  let cache = dictionary<const u8[:], Location.At> {};

  input.each_split('\n') {
    const name, location = parse(it);
    locations.insert(name, location);
  };

  const result = find(locations, cache, "SHOVEL");
  return str(result.x, ",", result.y);
}

 fn parse(input: u8[:]) -> u8[:], Location {
  const parts = input.split(' ');
  const name = parts[0];

  if parts[2] == "at" {
    const coords = parts[3].split(',').map() { parse_int(it) };
    return name, Location.At { x: coords[0], y: coords[1] };
  } else if parts[2] == "between" {
    return name, Location.Between { a: parts[3], b: parts[5] };
  } else {
    const coords = parts[2].split(',').map() { parse_int(it) };
    return name, Location.From { dx: coords[0], dy: coords[1], from: parts[4] };
  }
}

recursive fn find(locations: dictionary<const u8[:], Location>&, cache: dictionary<const u8[:], Location.At>&, id: u8[:]) -> Location.At {
  if cache.contains(id) {
    return cache.get_unwrap(id);
  }

  const result = match locations.get_unwrap(id) {
    At at => {
      cache.insert(id, at);
      at
    },
    From from => {
      const src = find(locations, cache, from.from);
      Location.At { x: src.x + from.dx, y: src.y + from.dy }
    },
    Between between => {
      const a = find(locations, cache, between.a);
      const b = find(locations, cache, between.b);

      Location.At { x: (a.x + b.x) / 2, y: (a.y + b.y) / 2 }
    },
  };

  cache.insert(id, result);
  return result;
}

fn main() {
  test();
  print(solve(input()));
}

fn test() {
  expect("""
A is at 10606,13707
B is +17,-161 from A
C is -91,+60 from D
E is at 10379,13888
G is +0,-0 from H
SHOVEL is between F and C
F is at 9960,13817
D is between E and B
""", "10185,13797", solve);
}
