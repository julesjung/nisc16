#include <cstddef>
#include <cstdint>
#include <cstring>
#include "verilated.h"
#include "Vtop.h"
#include "Vtop___024root.h"

extern "C" {
    struct Sim {
        VerilatedContext* context;
        Vtop* top;
    };

    Sim* sim_new() {
        VerilatedContext* context = new VerilatedContext;
        Vtop* top = new Vtop{context};

        return new Sim{context, top};
    }

    void load_memory(Sim* sim, const uint8_t* data, size_t len) {
        uint8_t *ram = sim->top->rootp->top__DOT__memory_inst__DOT__ram.m_storage;
        memcpy(ram, data, len);
    }

    void tick(Sim* sim) {
        sim->top->clk = 0;
        sim->top->eval();
        sim->top->clk = 1;
        sim->top->eval();
    }

    uint16_t* get_registers(Sim* sim) {
        return sim->top->rootp->top__DOT__regfile_inst__DOT__regs.m_storage;
    }

    uint8_t* get_video_memory(Sim* sim) {
        return sim->top->rootp->top__DOT__memory_inst__DOT__ram.m_storage + 0x8000;
    }

    bool is_finished(Sim* sim) {
        return sim->context->gotFinish();
    }

    void sim_destroy(Sim* sim) {
        delete sim;
    }
}
