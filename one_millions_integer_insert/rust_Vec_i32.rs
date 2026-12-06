use std::io::{self, BufWriter, Write};

/// rust_test_vector pushing and popping 1 million integers to and from a Vec
fn main() -> io::Result<()> {
    let stdout = io::stdout();
    let mut out = BufWriter::new(stdout.lock());

    let mut test_vec: Vec<i32> = Vec::with_capacity(1_000_000);

    writeln!(out, "Adding 1 million integers to the vector...")?;
    for i in 0..1_000_000 {
        test_vec.push(i);
    }
    writeln!(out, "Finished adding integers to the vector.")?;

    writeln!(out, "Removing 1 million integers from the vector...")?;
    for _ in 0..1_000_000 {
        test_vec.pop();
    }
    writeln!(out, "Finished removing integers from the vector.")?;

    out.flush()?;
    Ok(())
}