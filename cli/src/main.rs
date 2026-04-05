use anyhow::Result;
use clap::{Parser, Subcommand};

use assembler::assemble_to_file;
use emulator::{EmulatorOptions, emulate};

#[derive(Parser)]
#[command(version, name = "nisc16")]
struct Cli {
    #[command(subcommand)]
    command: Command,
}

#[derive(Subcommand)]
enum Command {
    Asm {
        input: String,
        output: String,
    },
    Emu {
        input: String,
        #[arg(short = 'r', long, default_value_t = false)]
        show_registers: bool,
        #[arg(short = 'v', long, default_value_t = false)]
        video_output: bool,
    },
}

fn main() -> Result<()> {
    let cli = Cli::parse();

    match cli.command {
        Command::Asm { input, output } => assemble_to_file(input, output)?,
        Command::Emu {
            input,
            show_registers,
            video_output,
        } => emulate(
            input.as_str(),
            EmulatorOptions::new(show_registers, video_output),
        )?,
    }

    Ok(())
}
