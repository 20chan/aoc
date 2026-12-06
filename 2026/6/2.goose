import dictionary;
import slice_pool;
import lib from "../../lib";

struct Node { nodes: i64[4] = [0, 0, 0, 0], count: i64 = 0 }
let pool = slice_pool<i64> {};

fn push(node: Node&, value: i64) {
  node.nodes[node.count] = value;
  node.count += 1;
}

fn at<K, V>(dict: dictionary<K, V>&, key: K) -> V {
  const result = dict.get(key);
  guard result else { abort(str("null: ", key)); }
  return result;
}

fn solve(input: u8[:]) -> u8[] {
  let conns = dictionary<i64, Node> {};

  fn add(a: i64, b: i64) {
    conns.update(a, Node {}) { it.push(b) };
    conns.update(b, Node {}) { it.push(a) };
  }

  input.each_split('\n') {
    const parts = it.split('-');
    const left = parse_int(parts[0]);
    const rightParts = parts[1].split(',');

    for right in rightParts {
      add(left, parse_int(right));
    }
  }

  var cornerLeftTop: i64 = -1;
  var cornerRightTop: i64 = -1;
  var cornerRightBottom: i64 = -1;

  var prev: i64 = -1;
  var width, height = -1, -1;

  conns.each() { k, v => if v.count == 2 { cornerLeftTop = k; } }
  prev = conns.at(cornerLeftTop).nodes[0];

  cornerRightTop, prev, width = search_edge(conns, cornerLeftTop, prev);
  cornerRightBottom, prev, height = search_edge(conns, cornerRightTop, prev);

  let board: i64[:] = pool.alloc_slice(width * height);
  board.fill(0);

  board[0] = cornerLeftTop;
  board[width - 1] = cornerRightTop;
  var prev = cornerLeftTop;
  var curr = conns.at(cornerLeftTop).nodes[1];
  for i in 1..width - 1 {
    board[i] = curr;

    let currNode = conns.at(curr);
    for j in currNode.count {
      let nextNode = conns.at(currNode.nodes[j]);
      if currNode.nodes[j] != prev && nextNode.count <= 3 {
        prev = curr;
        curr = currNode.nodes[j];
        break;
      }
    }
  }

  // last row board is broken, but doesn't matter
  for y in 1..height {
    fill_row(conns, board, width, height, y);
  }

  each_orients(board, width, height) {
    // 47, 30
    const x0, y0 = find_coord(it, width, height, 1);
    // 29, 59
    const x1, y1 = find_coord(it, width, height, 2);
    // 56, 35
    const x2, y2 = find_coord(it, width, height, 3);
    const x, y = find_coord(it, width, height, 2026);

    if x1 - x0 == 29 - 47 && y1 - y0 == 59 - 30
      && x2 - x1 == 56 - 29 && y2 - y1 == 35 - 59 {
      return str(x - x0 + 47, ",", y - y0 + 30);
    }
  };

  // print_board(board, width, height);

  return "";
}

fn print_board(board: i64[:], width: i64, height: i64) {
  for y in height {
    var line: u8[>..] = "";
    for x in width {
      format_int(line, board[y * width + x], 10, 2, ' ');
    }
    print(line);
  }
}

fn search_edge(conns: dictionary<i64, Node>&, edge: i64, prevEdge: i64) -> i64, i64, i64 {
  var prev = edge;
  var curr = -1;

  const firstNode = conns.at(edge);
  for i in firstNode.count {
    if firstNode.nodes[i] != prevEdge {
      curr = firstNode.nodes[i];
    }
  }

  var size = 1;
  loop {
    size += 1;
    let node = conns.at(curr);

    for i in node.count {
      if node.nodes[i] == prev {
        continue;
      }

      let n = conns.at(node.nodes[i]);
      if n.count == 2 {
        return node.nodes[i], curr, size + 1;
      } else if n.count == 3 {
        prev = curr;
        curr = node.nodes[i];
        break;
      }
    }
  }

  return 0, 0, 0;
}

fn find_next_edge(conns: dictionary<i64, Node>&, edge: i64, except: i64) -> i64 {
  const node = conns.at(edge);
  for i in node.count {
    const n = conns.at(node.nodes[i]);
    if n.count <= 3 && node.nodes[i] != except {
      return node.nodes[i];
    }
  }

  return -1;
}

fn find_next_center(conns: dictionary<i64, Node>&, adj0: i64, adj1: i64, except: i64) -> i64 {
  const node0 = conns.at(adj0);
  const node1 = conns.at(adj1);

  for i in node0.count {
    for j in node1.count {
      if node0.nodes[i] == node1.nodes[j] && node0.nodes[i] != except {
        return node0.nodes[i];
      }
    }
  }

  return -1;
}

fn fill_row(conns: dictionary<i64, Node>&, board: i64[:]&, w: i64, h: i64, y: i64) {
  board[y * w] = find_next_edge(conns, board[(y - 1) * w], if y >= 2 { board[(y - 2) * w] } else { -1 });

  for x in 1..w-1 {
    board[y * w + x] = find_next_center(conns, board[y * w + x - 1], board[(y - 1) * w + x], board[(y - 1) * w + x - 1]);
  }

  board[y * w + w - 1] = find_next_edge(conns, board[(y - 1) * w + w - 1], if y >= 2 { board[(y - 2) * w + w - 1] } else { -1 });
}

fn each_orients<F>(board: i64[:], w: i64, h: i64) {
  let board0 = pool.alloc_copy(board);
  let board1 = pool.alloc_slice(w * h);

  fn rotate() {
    for y in h {
      for x in w {
        board1[(w - x - 1) * w + y] = board0[y * w + x];
      }
    }
  }

  fn flipX() {
    for y in h {
      for x in w {
        board1[y * w + (w - x - 1)] = board0[y * w + x];
      }
    }
  }

  for _ in 4 {
    rotate();
    F(board1);
    swap(board0, board1);
  }

  flipX();
  swap(board0, board1);
  for _ in 4 {
    rotate();
    F(board1);
    swap(board0, board1);
  }
}

fn find_coord(board: i64[:], w: i64, h: i64, value: i64) -> i64, i64 {
  for y in h {
    for x in w {
      if board[y * w + x] == value {
        return x, y;
      }
    }
  }

  return -1, -1;
}

fn main() {
  // test();
  print(solve(input()));
}

fn test() {
  expect("""
7-8
6-9,8
1-4,6
5-7,6,2
9-2,4
3-1
8-3
""", "", solve);
}
