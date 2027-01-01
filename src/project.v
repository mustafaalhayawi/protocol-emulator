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

    // shift bytes in to drive the wide inputs
    reg [63:0] sh;
    always @(posedge clk) sh <= {sh[55:0], uio_in};


    wire tx, tx_ack;
    wire [4:0] pc;
    wire [15:0] instr;

    pio_core core (
        .clock (clk),
        .clear (~rst_n),
        .run (ui_in[0]),
        .write_enable (ui_in[1]),
        .tx_valid (ui_in[2]),
        .write_addr (ui_in[7:3]),
        .write_data (sh[15:0]),
        .tx_data (sh[31:0]),
        .div (sh[47:32]),
        .wrap_top (sh[52:48]),
        .wrap_bottom (sh[57:53]),
        .tx (tx),
        .tx_ack (tx_ack),
        .pc (pc),
        .instr (instr)
    );

    assign uo_out[0] = tx;
    assign uo_out[1] = tx_ack;
    assign uo_out[7:2] = instr[5:0] ^ instr[11:6] ^ {2'b0, instr[15:12]} ^ {1'b0, pc};

    assign uio_out = 8'b0;
    assign uio_oe = 8'b0;

    wire _unused = &{ena, 1'b0};
endmodule
