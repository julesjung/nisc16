use anyhow::Result;
use clap::{Parser, Subcommand};

use assembler::assemble_to_file;
use emulator::emulate;

#[derive(Parser)]
#[command(version)]
struct Cli {
    #[command(subcommand)]
    command: Command,
}

#[derive(Subcommand)]
enum Command {
    Asm { input: String, output: String },
    Emu { input: String },
}

fn main() -> Result<()> {
    let cli = Cli::parse();

    match cli.command {
        Command::Asm { input, output } => assemble_to_file(input, output)?,
        Command::Emu { input } => emulate(input.as_str())?,
    }

    Ok(())
}
