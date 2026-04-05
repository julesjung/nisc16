mod emulator;
mod ffi;
mod video;

use crate::video::render;
use anyhow::{Result, anyhow};
use emulator::Emulator;
use sdl2::{event::Event, pixels::PixelFormatEnum};
use std::{
    fs, io,
    time::{Duration, Instant},
};

const FRAME_DURATION: Duration = Duration::new(0, 1_000_000_000u32 / 50);

pub struct EmulatorOptions {
    show_registers: bool,
    video_output: bool,
}

impl EmulatorOptions {
    pub fn new(show_registers: bool, video_output: bool) -> Self {
        Self {
            show_registers,
            video_output,
        }
    }
}

pub fn emulate(input_path: &str, options: EmulatorOptions) -> Result<()> {
    let mut emulator = Emulator::new();

    let data = fs::read(input_path)?;
    emulator.load_memory(data);

    if options.video_output {
        emulate_graphics(&mut emulator)?;
    } else {
        loop {
            emulator.tick();

            if emulator.is_finished() {
                break;
            };
        }
    }

    if options.show_registers {
        println!("{:?}", emulator.get_registers());
    }

    Ok(())
}

pub fn emulate_graphics(emulator: &mut Emulator) -> Result<()> {
    let sdl_context = sdl2::init().map_err(|error| io::Error::new(io::ErrorKind::Other, error))?;
    let video_subsystem = sdl_context.video().map_err(|error| anyhow!(error))?;

    let window = video_subsystem
        .window("NISC16 Emulator", 720, 576)
        .position_centered()
        .opengl()
        .build()?;

    let mut canvas = window.into_canvas().build()?;
    canvas.set_scale(4.0, 4.0).unwrap();

    let texture_creator = canvas.texture_creator();
    let mut texture =
        texture_creator.create_texture_streaming(PixelFormatEnum::RGB332, 180, 144)?;

    let mut event_pump = sdl_context
        .event_pump()
        .map_err(|error| io::Error::new(io::ErrorKind::Other, error))?;

    'running: loop {
        let frame_start = Instant::now();

        for event in event_pump.poll_iter() {
            match event {
                Event::Quit { .. } => break 'running,
                _ => {}
            }
        }

        render(&mut canvas, &mut texture, emulator.get_framebuffer())?;

        while frame_start.elapsed() < FRAME_DURATION {
            emulator.tick();

            if emulator.is_finished() {
                break 'running;
            };
        }
    }

    Ok(())
}
