use anyhow::Result;
use clap::Parser;

use assembler::assemble_to_file;
use emulator::Emulator;

#[derive(Parser)]
#[command(version)]
struct Args {
    input: String,
    output: String,
}

fn main() -> Result<()> {
    let cli = Args::parse();

    //assemble_to_file(cli.input, cli.output)?;

    let mut emulator = Emulator::new();

    emulator.tick();

    let register = emulator.get_registers();

    println!("{}", register);

    Ok(())
}
