module tb_seq_detector_mealy;

    reg  clk;
    reg  rst_n;
    reg  din;
    wire z;

    // Instantiate the Design Under Test (DUT)
    seq_detector_mealy dut (
        .clk(clk),
        .rst_n(rst_n),
        .din(din),
        .z(z)
    );

    // Generate 10ns clock
    always #5 clk = ~clk;

    // Overlapping test bitstream: 1 0 1 1 0 1 1 (should detect '1011' TWICE)
    reg [6:0] test_stream = 7'b1011011;
    integer i;

    initial begin
        // Required for EPWave waveform viewing
        $dumpfile("dump.vcd");
        $dumpvars(0, tb_seq_detector_mealy);

        // Initialize signals
        clk = 0;
        rst_n = 0;
        din = 0;

        // Release reset
        #12 rst_n = 1;

        // Feed bits on negative clock edge so setup time is clean
        for (i = 6; i >= 0; i = i - 1) begin
            @(negedge clk);
            din = test_stream[i];
        end

        @(negedge clk);
        din = 0;
        #20 $finish;
    end

    // Monitor values in the console
    initial begin
        $monitor("Time=%0t | rst_n=%b | din=%b | state=%b | z=%b", 
                 $time, rst_n, din, dut.state, z);
    end

endmodule
