`timescale 1ns/1ps

module tb_uart_verilator;

    parameter SIM_SPEED = 2;

    logic clk;
    logic rst_n;
    logic tx_start, tx_busy, rx_ready, parity_err;
    logic [7:0] tx_data, rx_data;

    int pass_count;
    int fail_count;
    int timeout;
    int i;
    logic [7:0] val;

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

    task tick;
        begin
            clk = 0;
            #1;
            clk = 1;
            #1;
        end
    endtask

    initial begin
        clk = 0;
        rst_n = 0;
        tx_start = 0;

        pass_count = 0;
        fail_count = 0;

        repeat (5) tick();
        rst_n = 1;

        for (i = 0; i < 50; i = i + 1) begin

            val = 8'($urandom);
            $display("Sending: 0x%02X", val);

            while (tx_busy) begin
                tick();
            end

            tx_data = val;
            tx_start = 1;
            tick();
            tx_start = 0;

            timeout = 0;

            while (!rx_ready && timeout < 10000) begin
                tick();
                timeout = timeout + 1;
            end

            if (rx_ready && rx_data == val && !parity_err) begin
                $display("[PASS] 0x%02X", val);
                pass_count = pass_count + 1;
            end else begin
                $display("[FAIL] Sent=0x%02X Got=0x%02X", val, rx_data);
                fail_count = fail_count + 1;
            end

            repeat (10) tick();
        end

        $display("FINAL: PASS=%0d FAIL=%0d", pass_count, fail_count);
        $finish;
    end

endmodule

