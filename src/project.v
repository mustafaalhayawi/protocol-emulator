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

    reg [7:0] hi;
    always @(posedge clk) hi <= uio_in;

    wire [5:0] pc;
    wire [15:0] instr;

    pio_core core (
        .clock (clk),
        .clear (~rst_n),
        .run (ui_in[0]),
        .write_enable (ui_in[1]),
        .write_addr (ui_in[7:2]),
        .write_data ({hi, uio_in}),
        .pc (pc),
        .instr (instr)
    );

    assign uo_out = instr[15:8] ^ instr[7:0] ^ {2'b00, pc};
    assign uio_out = 8'b0;
    assign uio_oe = 8'b0;

    wire _unused = &{ena, 1'b0};
endmodule
