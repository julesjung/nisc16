mod emulator;
mod ffi;

use std::{fs, io};

use emulator::Emulator;

pub fn emulate(input_path: &str) -> io::Result<()> {
    let mut emulator = Emulator::new();

    let data = fs::read(input_path)?;

    emulator.load_memory(data);

    emulator.tick();

    println!("{:?}", emulator.get_registers());

    Ok(())
}
