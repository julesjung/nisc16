use anyhow::Result;
use clap::Parser;

use risc16::assembler::assemble_to_file;

#[derive(Parser)]
#[command(version)]
struct Args {
    input: String,
    output: String,
}

fn main() -> Result<()> {
    let cli = Args::parse();

    assemble_to_file(cli.input, cli.output)?;

    Ok(())
}
