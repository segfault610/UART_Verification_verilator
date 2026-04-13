`timescale 1ns/1ps

module tb_uart_directed;

    logic clk;

    initial begin
        $display("HELLO: Simulation started at time %0t", $time);
    end

    initial begin
        clk = 0;
        forever begin
            #5 clk = ~clk;
            $display("CLK TOGGLE at %0t", $time);
        end
    end

    initial begin
        #100;
        $display("FINISHING SIM");
        $finish;
    end

endmodule

