`default_nettype none
module tt_um_emu (
    input  wire [7:0] ui_in,
    output wire [7:0] uo_out,
    input  wire [7:0] uio_in,
    output wire [7:0] uio_out,
    output wire [7:0] uio_oe,
    input  wire       ena,
    input  wire       clk,
    input  wire       rst_n
);
    wire tx, busy;

    uart_tx core (
        .clock(clk),
        .clear(~rst_n),      // template reset is active-low
        .start(ui_in[0]),
        .data(uio_in),       // the bidirectional pins are inputs (uio_oe = 0)
        .tx(tx),
        .busy(busy)
    );

    assign uo_out  = {6'b0, busy, tx};
    assign uio_out = 8'b0;
    assign uio_oe  = 8'b0;

    wire _unused = &{ena, ui_in[7:1], 1'b0};
endmodule
