#[repr(C)]
pub struct VTop {
    _private: [u8; 0],
}

unsafe extern "C" {
    pub fn sim_new() -> *mut VTop;
    pub fn load_memory(sim: *mut VTop, data: *const u8, len: usize);
    pub fn tick(sim: *mut VTop);
    pub fn get_registers(sim: *mut VTop) -> *mut u16;
    pub fn sim_destroy(sim: *mut VTop);
}
