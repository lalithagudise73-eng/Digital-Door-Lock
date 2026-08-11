`timescale 1ns/1ps

module tb_digital_door_lock;

    reg clk;
    reg reset;
    reg enter;
    reg [3:0] password;

    wire unlock;
    wire alarm;
    wire wrong_attempt;
    wire locked;

    // Instantiate DUT
    digital_door_lock DUT (
        .clk(clk),
        .reset(reset),
        .enter(enter),
        .password(password),
        .unlock(unlock),
        .alarm(alarm),
        .wrong_attempt(wrong_attempt),
        .locked(locked)
    );

    // Clock generation
    always #5 clk = ~clk;

    // Monitor
    initial begin
        $monitor(
            "Time=%0t | Reset=%b | Enter=%b | Password=%b | Unlock=%b | Wrong=%b | Alarm=%b | Locked=%b",
            $time,
            reset,
            enter,
            password,
            unlock,
            wrong_attempt,
            alarm,
            locked
        );
    end

    // Waveform
    initial begin
        $dumpfile("waveform.vcd");
        $dumpvars(0, tb_digital_door_lock);
    end

    // Test sequence
    initial begin

        // Initial conditions
        clk = 0;
        reset = 1;
        enter = 0;
        password = 4'b0000;

        // Reset
        #12;
        reset = 0;

        // ---------------------------------
        // TEST 1: Correct password
        // ---------------------------------
        #10;
        password = 4'b1010;
        enter = 1;

        #10;
        enter = 0;

        // ---------------------------------
        // TEST 2: First wrong password
        // ---------------------------------
        #20;
        password = 4'b0000;
        enter = 1;

        #10;
        enter = 0;

        // ---------------------------------
        // TEST 3: Second wrong password
        // ---------------------------------
        #20;
        password = 4'b1111;
        enter = 1;

        #10;
        enter = 0;

        // ---------------------------------
        // TEST 4: Third wrong password
        // ---------------------------------
        #20;
        password = 4'b0101;
        enter = 1;

        #10;
        enter = 0;

        // Wait
        #20;

        // ---------------------------------
        // TEST 5: Reset alarm
        // ---------------------------------
        reset = 1;

        #10;
        reset = 0;

        // ---------------------------------
        // TEST 6: Correct password again
        // ---------------------------------
        #10;
        password = 4'b1010;
        enter = 1;

        #10;
        enter = 0;

        #20;

        $display("--------------------------------------");
        $display("DIGITAL DOOR LOCK SIMULATION COMPLETE");
        $display("--------------------------------------");

        $finish;

    end

endmodule