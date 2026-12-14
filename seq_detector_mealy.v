module seq_detector_mealy (
    input  wire clk,
    input  wire rst_n,   // Active-low synchronous reset
    input  wire din,     // Serial input bit
    output reg  z        // Output goes high when 1011 is detected
);

    // State encoding
    parameter S0 = 2'b00, // Idle / no match
              S1 = 2'b01, // Matched "1"
              S2 = 2'b10, // Matched "10"
              S3 = 2'b11; // Matched "101"

    reg [1:0] state, next_state;

    // 1. State Register (Sequential)
    always @(posedge clk) begin
        if (!rst_n)
            state <= S0;
        else
            state <= next_state;
    end

    // 2. Next-State & Output Logic (Combinational - Mealy)
    always @(*) begin
        next_state = state;
        z = 1'b0;
        case (state)
            S0: begin
                next_state = din ? S1 : S0;
            end
            S1: begin
                next_state = din ? S1 : S2;
            end
            S2: begin
                next_state = din ? S3 : S0;
            end
            S3: begin
                if (din) begin
                    z = 1'b1;          // Detected "1011"!
                    next_state = S1;   // Overlap: trailing '1' starts next match
                end else begin
                    next_state = S2;   // "1010" overlaps into "10"
                end
            end
            default: next_state = S0;
        endcase
    end

endmodule
