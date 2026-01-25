#include "Vsim_top.h"

extern "C" {
    Vsim_top* sim_new() {
        return new Vsim_top();
    }

    void sim_tick(Vsim_top* sim) {
        sim->clk = 0;
        sim->eval();
        sim->clk = 1;
        sim->eval();
    }

    short sim_get_registers(Vsim_top* sim) {
        return sim->regs[1];
    }

    void sim_destroy(Vsim_top* sim) {
        delete sim;
    }
}
