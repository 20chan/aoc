import dictionary;
import os;

struct Entry {
    value: i64,
    count: u64,
}

fn main() {
    var items: Entry[>..] = [];

    var indices = dictionary<i64, i64> {};

    var file: u8[>..] = [];
    if !read_file("input", file) {
        return;
    }

    each_split(file, '\n') {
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

    print(result);
}
