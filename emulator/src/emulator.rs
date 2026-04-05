use crate::ffi;

#[derive(Debug)]
pub struct Emulator {
    sim: *mut ffi::Vtop,
}

impl Emulator {
    pub fn new() -> Self {
        Self {
            sim: unsafe { ffi::sim_new() },
        }
    }

    pub fn tick(&mut self) {
        unsafe {
            ffi::tick(self.sim);
        }
    }

    pub fn load_memory(&self, data: Vec<u8>) {
        unsafe {
            ffi::load_memory(self.sim, data.as_ptr(), data.len());
        }
    }

    pub fn get_framebuffer(&self) -> &[u8] {
        unsafe { std::slice::from_raw_parts(ffi::get_video_memory(self.sim), 0x6540) }
    }

    pub fn get_registers(&self) -> Vec<u16> {
        unsafe {
            let mut registers = Vec::new();
            let ptr = ffi::get_registers(self.sim);
            for index in 0..8 {
                registers.push(*ptr.offset(index));
            }
            registers
        }
    }

    pub fn is_finished(&self) -> bool {
        unsafe { ffi::is_finished(self.sim) }
    }
}

impl Drop for Emulator {
    fn drop(&mut self) {
        unsafe {
            ffi::sim_destroy(self.sim);
        }
    }
}
