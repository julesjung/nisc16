#[repr(C)]
struct Vsim_top {
    _private: [u8; 0],
}

unsafe extern "C" {
    fn sim_new() -> *mut Vsim_top;
    fn sim_tick(sim: *mut Vsim_top);
    fn sim_get_registers(sim: *mut Vsim_top) -> u16;
    fn sim_destroy(sim: *mut Vsim_top);
}

pub struct Emulator {
    sim: *mut Vsim_top,
}

impl Emulator {
    pub fn new() -> Self {
        Self {
            sim: unsafe { sim_new() },
        }
    }

    pub fn tick(&mut self) {
        unsafe {
            sim_tick(self.sim);
        }
    }

    pub fn get_registers(&self) -> u16 {
        unsafe { sim_get_registers(self.sim) }
    }
}

impl Drop for Emulator {
    fn drop(&mut self) {
        unsafe {
            sim_destroy(self.sim);
        }
    }
}
