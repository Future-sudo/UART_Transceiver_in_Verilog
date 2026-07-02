`timescale 1ns/1ps

module uart_tx_tb;

    // =====================================================
    // Parameters
    // =====================================================
    localparam CLK_FREQ  = 100_000_000;
    localparam BAUD_RATE = 9600;

    // =====================================================
    // DUT Signals
    // =====================================================
    reg clk;
    reg rst;
    reg start;
    reg [7:0] data;

    wire tx;
    wire busy;

    // =====================================================
    // DUT
    // =====================================================
    uart_tx #(
        .CLK_FREQ(CLK_FREQ),
        .BAUD_RATE(BAUD_RATE)
    ) uut (
        .clk(clk),
        .rst(rst),
        .start(start),
        .data(data),
        .tx(tx),
        .busy(busy)
    );

    // =====================================================
    // Clock Generation (100 MHz)
    // =====================================================
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    // =====================================================
    // Task: Send Byte
    // =====================================================
    task send_byte;
        input [7:0] tx_data;
        begin
            @(posedge clk);
            data  <= tx_data;
            start <= 1'b1;

            @(posedge clk);
            start <= 1'b0;

            wait(busy);

            wait(!busy);

            $display("[%0t] Sent byte = 0x%02h", $time, tx_data);
        end
    endtask

    // =====================================================
    // Test Sequence
    // =====================================================
    initial begin

        // waveform dump
//        $dumpfile("uart_tx_tb.vcd");
//        $dumpvars(0, uart_tx_tb);

        // init
        rst   = 1;
        start = 0;
        data  = 8'h00;

        // reset
        #100;
        rst = 0;

        #100;

        // transmit bytes
        send_byte(8'h55); // 01010101
        #100000;

        send_byte(8'hA3); // 10100011
        #100000;

        send_byte(8'hF0);

        #1000000;

        $display("Simulation Finished");
        $finish;
    end

endmodule