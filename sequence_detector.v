module seq_detector_1010 (
    input wire clk,
    input wire rst_n,
    input wire x,
    output wire z
);

    // FSM state encoding
    parameter A = 2'b00,
              B = 2'b01,
              C = 2'b10,
              D = 2'b11;

    reg [1:0] state, next_state;

    // Sequential state transition
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n)
            state <= A;
        else
            state <= next_state;
    end

    // Next-state logic
    always @(*) begin
        case (state)
            A: next_state = (x == 1) ? B : A;
            B: next_state = (x == 0) ? C : B;
            C: next_state = (x == 1) ? D : A;
            D: next_state = (x == 0) ? A : B; // Reset for non-overlapping
            default: next_state = A;
        endcase
    end

    // Mealy output: assert when in D and x == 0
    assign z = (state == D && x == 0);

endmodule
