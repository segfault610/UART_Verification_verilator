#include <iostream>
#include <deque>
#include <ctime>
#include "Vuart_top.h"
#include "verilated.h"

vluint64_t main_time = 0;

double sc_time_stamp() { return main_time; }

void tick(Vuart_top* top) {
    top->clk = 0;
    top->eval();
    main_time++;

    top->clk = 1;
    top->eval();
    main_time++;
}

int main(int argc, char** argv) {
    Verilated::commandArgs(argc, argv);
    Vuart_top* top = new Vuart_top;

    unsigned int seed = (argc > 1) ? std::stoul(argv[1]) : time(NULL);
    srand(seed);
    printf("--- Running Verilator Seed: %u ---\n", seed);

    // RESET
    top->rst_n = 0;
    top->tx_start = 0;
    for (int i = 0; i < 10; i++) tick(top);
    top->rst_n = 1;

    std::deque<uint8_t> scoreboard;
    int pass = 0, fail = 0;

    bool prev_rx_ready = 0;

    for (int i = 0; i < 50; i++) {

        uint8_t val = rand() % 256;
        printf("Sending: 0x%02X\n", val);

        while (top->tx_busy) tick(top);

        top->tx_data = val;
        top->tx_start = 1;
        tick(top);
        top->tx_start = 0;

        scoreboard.push_back(val);

        bool received = false;
        int timeout = 0;

        while (!received && timeout < 200000) {

            tick(top);

            // 🔥 EDGE DETECTION (FIX)
            if (top->rx_ready && !prev_rx_ready) {

                uint8_t rx = top->rx_data;

                if (rx == scoreboard.front()) {
                    printf("[PASS] Sent 0x%02X\n", rx);
                    pass++;
                } else {
                    printf("[FAIL] Expected 0x%02X, Got 0x%02X\n",
                           scoreboard.front(), rx);
                    fail++;
                }

                scoreboard.pop_front();
                received = true;
            }

            prev_rx_ready = top->rx_ready;
            timeout++;
        }

        if (!received) {
            printf("[TIMEOUT] Expected 0x%02X\n", scoreboard.front());
            scoreboard.pop_front();
            fail++;
        }
    }

    printf("\nSUMMARY: PASS=%d FAIL=%d\n", pass, fail);

    delete top;
    return 0;
}

