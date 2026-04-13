`timescale 1ns/1ps

module tb_uart_random;

    parameter SIM_SPEED = 1;

    logic clk, rst_n;
    logic tx_start, tx_busy, rx_ready, parity_err;
    logic [7:0] tx_data, rx_data, rand_byte;

    int pass_count = 0, fail_count = 0;

    uart_top #(.SIM_SPEED(SIM_SPEED)) dut (
        .clk(clk),
        .rst_n(rst_n),
        .tx_start(tx_start),
        .tx_data(tx_data),
        .rx_data(rx_data),
        .rx_ready(rx_ready),
        .parity_err(parity_err),
        .tx_busy(tx_busy)
    );

    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    initial begin
        rst_n = 0; tx_start = 0;
        #100 rst_n = 1;

        for (int i = 0; i < 50; i++) begin
            rand_byte = $urandom_range(0,255);

            @(posedge clk);
            tx_data = rand_byte;
            tx_start = 1;
            @(posedge clk);
            tx_start = 0;

            @(posedge rx_ready);

            if (rx_data == rand_byte && !parity_err)
                pass_count++;
            else
                fail_count++;

            repeat(10) @(posedge clk);
        end

        $display("SEED SUMMARY: PASS=%0d FAIL=%0d", pass_count, fail_count);
        $finish;
    end
endmodule

