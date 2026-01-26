#include <cstddef>
#include <cstdint>
#include "Vtop.h"
#include "Vtop___024root.h"
#include "verilated.h"
#include "verilated_vpi.h"
#include <iostream>

extern "C" {
    Vtop* sim_new() {
        return new Vtop();
    }

    void load_memory(Vtop* sim, const uint8_t* data, size_t len) {
        uint8_t *ram = sim->rootp->top__DOT__memory_inst__DOT__ram.m_storage;
        memcpy(ram, data, len);
    }

    void tick(Vtop* sim) {
        sim->clk = 0;
        sim->eval();
        sim->clk = 1;
        sim->eval();
    }

    uint16_t* get_registers(Vtop* sim) {
        return sim->rootp->top__DOT__regfile_inst__DOT__regs.m_storage;
    }

    bool is_finished(Vtop* sim) {
        return sim->contextp()->gotFinish();
    }

    void sim_destroy(Vtop* sim) {
        delete sim;
    }
}
