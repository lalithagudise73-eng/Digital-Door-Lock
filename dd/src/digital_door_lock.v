`timescale 1ns/1ps

module digital_door_lock (
    input  wire       clk,
    input  wire       reset,
    input  wire       enter,
    input  wire [3:0] password,

    output reg        unlock,
    output reg        alarm,
    output reg        wrong_attempt,
    output reg        locked
);

    // Stored password
    parameter [3:0] STORED_PASSWORD = 4'b1010;

    // Attempt counter
    reg [1:0] attempt_count;

    // FSM states
    localparam IDLE   = 3'b000;
    localparam CHECK  = 3'b001;
    localparam UNLOCK = 3'b010;
    localparam ERROR  = 3'b011;
    localparam ALARM  = 3'b100;

    reg [2:0] current_state;
    reg [2:0] next_state;

    // State register
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            current_state <= IDLE;
            attempt_count <= 2'b00;
        end
        else begin
            current_state <= next_state;

            // Count incorrect attempts
            if (current_state == ERROR) begin
                if (attempt_count < 3)
                    attempt_count <= attempt_count + 1'b1;
            end

            // Reset attempt counter after successful unlock
            if (current_state == UNLOCK)
                attempt_count <= 2'b00;
        end
    end

    // Next-state logic
    always @(*) begin

        next_state = current_state;

        case (current_state)

            IDLE: begin
                if (enter)
                    next_state = CHECK;
            end

            CHECK: begin
                if (password == STORED_PASSWORD)
                    next_state = UNLOCK;
                else if (attempt_count >= 2)
                    next_state = ALARM;
                else
                    next_state = ERROR;
            end

            UNLOCK: begin
                next_state = IDLE;
            end

            ERROR: begin
                next_state = IDLE;
            end

            ALARM: begin
                next_state = ALARM;
            end

            default: begin
                next_state = IDLE;
            end

        endcase
    end

    // Output logic
    always @(*) begin

        unlock        = 1'b0;
        alarm         = 1'b0;
        wrong_attempt = 1'b0;
        locked        = 1'b1;

        case (current_state)

            IDLE: begin
                locked = 1'b1;
            end

            CHECK: begin
                locked = 1'b1;
            end

            UNLOCK: begin
                unlock = 1'b1;
                locked = 1'b0;
            end

            ERROR: begin
                wrong_attempt = 1'b1;
                locked = 1'b1;
            end

            ALARM: begin
                alarm  = 1'b1;
                locked = 1'b1;
            end

            default: begin
                locked = 1'b1;
            end

        endcase

    end

endmodule