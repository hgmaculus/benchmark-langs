use std::env;
use std::fs::File;
use std::io::{self, Read, Write};
use std::process;

const BUF_SIZE: usize = 8192;

fn run() -> io::Result<()> {
    let path = env::args()
        .nth(1)
        .unwrap_or_else(|| String::from("input.txt"));

    let mut file = File::open(&path)?;
    let stdout = io::stdout();
    let mut out = stdout.lock();

    let mut buf = [0u8; BUF_SIZE];

    loop {
        let n = file.read(&mut buf)?;
        if n == 0 {
            break;
        }
        out.write_all(&buf[..n])?;
    }

    out.flush()?;
    Ok(())
}

fn main() {
    if let Err(err) = run() {
        eprintln!("Error: {err}");
        process::exit(1);
    }
}