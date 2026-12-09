use std::env;
use std::fs::File;
use std::io::{self, BufReader, BufWriter, Write};
use std::process;

fn run() -> io::Result<()> {
    let path = env::args()
        .nth(1)
        .unwrap_or_else(|| String::from("input.txt"));

    let file = File::open(&path)?;
    let mut reader = BufReader::new(file);

    let stdout = io::stdout();
    let mut writer = BufWriter::new(stdout.lock());

    io::copy(&mut reader, &mut writer)?;
    writer.flush()?;

    Ok(())
}

fn main() {
    if let Err(err) = run() {
        eprintln!("Error: {err}");
        process::exit(1);
    }
}