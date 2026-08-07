`timescale 1ns / 1ps

module demux_tb;

reg data_in;
reg [2:0] sel;
wire [7:0] data_out;

// Instantiate DUT
demux_1to8 uut (
    .data_in(data_in),
    .sel(sel),
    .data_out(data_out)
);

initial begin

    $display("Time\tData\tSel\tOutput");
    $monitor("%0t\t%b\t%b\t%b", $time, data_in, sel, data_out);

    // Input LOW
    data_in = 0;
    sel = 3'b000;
    #10;

    // Input HIGH
    data_in = 1;

    sel = 3'b000; #10;
    sel = 3'b001; #10;
    sel = 3'b010; #10;
    sel = 3'b011; #10;
    sel = 3'b100; #10;
    sel = 3'b101; #10;
    sel = 3'b110; #10;
    sel = 3'b111; #10;

    // Input LOW again
    data_in = 0;
    #10;

    $finish;

end

endmodule