#[repr(C)]
pub struct Vtop {
    _private: [u8; 0],
}

unsafe extern "C" {
    pub fn sim_new() -> *mut Vtop;
    pub fn load_memory(sim: *mut Vtop, data: *const u8, len: usize);
    pub fn get_video_memory(sim: *mut Vtop) -> *mut u8;
    pub fn tick(sim: *mut Vtop);
    pub fn get_registers(sim: *mut Vtop) -> *mut u16;
    pub fn is_finished(sim: *mut Vtop) -> bool;
    pub fn sim_destroy(sim: *mut Vtop);
}
