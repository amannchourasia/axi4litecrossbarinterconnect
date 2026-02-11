`timescale 1ns/1ps

module tb_fifo;

    reg  [7:0] data_in;
    wire [7:0] data_out;
    reg wr, rd, clk, rst;
    wire full, empty;

    // DUT
   fifo dut(
        .data_in(data_in),
        .data_out(data_out),
        .wr(wr),
        .rd(rd),
        .clk(clk),
        .rst(rst),
        .full(full),
        .empty(empty)
    );

    // Clock
    initial clk = 0;
    always #5 clk = ~clk;

    // Task: single write
    task do_write(input [7:0] din);
    begin
        @(posedge clk);
        wr     = 1;
        rd     = 0;
        data_in = din;
    end
    endtask

    // Task: single read
    task do_read;
    begin
        @(posedge clk);
        wr = 0;
        rd = 1;
    end
    endtask

    // Task: simultaneous read & write
    task do_simul(input [7:0] din);
    begin
        @(posedge clk);
        wr = 1;
        rd = 1;
        data_in = din;
    end
    endtask

    // Task: idle cycle
    task idle;
    begin
        @(posedge clk);
        wr = 0;
        rd = 0;
    end
    endtask

    initial begin

        // Initialize
        wr = 0;
        rd = 0;
        data_in = 0;

        // Reset
        rst = 1;
        repeat(3) @(posedge clk);
        rst = 0;

        // -----------------------------
        // 1. Fill FIFO until almost full
        // -----------------------------
        do_write(8'h11);
        do_write(8'h22);
        do_write(8'h33);
        do_write(8'h44);
        do_write(8'h55);
        do_write(8'h66);
        do_write(8'h77);
        do_write(8'h88);
        do_write(8'h99);
        do_write(8'hAA);

        // hold
        idle;

        // -----------------------------
        // 2. Read some data
        // -----------------------------
        do_read;
        do_read;
        do_read;

        idle;

        // -----------------------------
        // 3. Simultaneous read + write
        // -----------------------------
        do_simul(8'hF1);
        do_simul(8'hF2);
        do_simul(8'hF3);

        idle;

        // -----------------------------
        // 4. Write until full
        // -----------------------------
        repeat(10) do_write($random);

        idle;

        // -----------------------------
        // 5. Read until empty
        // -----------------------------
        repeat(15) do_read;

        idle;

        // -----------------------------
        // 6. Random stress pattern
        // -----------------------------
        repeat(20) begin
            case ($urandom % 3)
                0: do_write($random);
                1: do_read;
                2: do_simul($random);
            endcase
        end

        idle;
        $stop;
    end

endmodule
