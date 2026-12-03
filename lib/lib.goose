import os;

fn input(filename: u8[:] = "input") -> u8[] {
  var program: u8[>..] = [];
  const path = str(resource_dir(), "/", filename);
  if !read_file(path, program) {
    abort("input file not found");
  }

  return program;
}

fn expect<T>(actual: T, expected: T) {
  if actual != expected {
    abort(str("expected=", expected, " actual=", actual));
  }
}

fn expect<TI, TO, F: fn(TI) -> TO>(input: TI, expected: TO) {
  let actual = F(input);
  if actual != expected {
    abort(str(input, " expected=", expected, " actual=", actual));
  }
}
