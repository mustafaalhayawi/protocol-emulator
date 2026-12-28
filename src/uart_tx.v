module uart_tx (
    data,
    clear,
    clock,
    start,
    tx,
    busy
);

    input [7:0] data;
    input clear;
    input clock;
    input start;
    output tx;
    output busy;

    wire [9:0] _52;
    wire [9:0] _51;
    wire [7:0] _3;
    wire [9:0] _57;
    wire [8:0] _54;
    wire [9:0] _55;
    wire _50;
    wire [9:0] _56;
    wire _16;
    wire vdd;
    wire gnd;
    wire [3:0] _42;
    wire _26;
    wire [3:0] _20;
    wire [3:0] _30;
    wire [3:0] _31;
    wire _29;
    wire [3:0] _33;
    wire [3:0] _4;
    reg [3:0] _27;
    wire _43;
    wire [9:0] _24;
    wire _6;
    wire _8;
    wire [9:0] _36;
    wire [9:0] _37;
    wire _35;
    wire [9:0] _39;
    wire [9:0] _9;
    reg [9:0] _23;
    wire _25;
    wire _44;
    wire _46;
    wire _40;
    wire _41;
    wire _47;
    wire _10;
    reg _18;
    wire _48;
    wire _12;
    wire _49;
    wire [9:0] _58;
    wire [9:0] _13;
    reg [9:0] _53;
    wire _59;
    assign _52 = 10'b1111111111;
    assign _51 = 10'b0000000000;
    assign _3 = data;
    assign _57 = { vdd,
                   _3,
                   gnd };
    assign _54 = _53[9:1];
    assign _55 = { vdd,
                   _54 };
    assign _50 = _25 & _18;
    assign _56 = _50 ? _55 : _53;
    assign _16 = 1'b0;
    assign vdd = 1'b1;
    assign gnd = 1'b0;
    assign _42 = 4'b1001;
    assign _26 = _18 & _25;
    assign _20 = 4'b0000;
    assign _30 = 4'b0001;
    assign _31 = _27 + _30;
    assign _29 = _27 == _42;
    assign _33 = _29 ? _20 : _31;
    assign _4 = _33;
    always @(posedge _8) begin
        if (_6)
            _27 <= _20;
        else
            if (_26)
                _27 <= _4;
    end
    assign _43 = _27 == _42;
    assign _24 = 10'b1000001000;
    assign _6 = clear;
    assign _8 = clock;
    assign _36 = 10'b0000000001;
    assign _37 = _23 + _36;
    assign _35 = _23 == _24;
    assign _39 = _35 ? _51 : _37;
    assign _9 = _39;
    always @(posedge _8) begin
        if (_6)
            _23 <= _51;
        else
            if (_18)
                _23 <= _9;
    end
    assign _25 = _23 == _24;
    assign _44 = _25 & _43;
    assign _46 = _44 ? gnd : _18;
    assign _40 = ~ _18;
    assign _41 = _12 & _40;
    assign _47 = _41 ? vdd : _46;
    assign _10 = _47;
    always @(posedge _8) begin
        if (_6)
            _18 <= _16;
        else
            _18 <= _10;
    end
    assign _48 = ~ _18;
    assign _12 = start;
    assign _49 = _12 & _48;
    assign _58 = _49 ? _57 : _56;
    assign _13 = _58;
    always @(posedge _8) begin
        if (_6)
            _53 <= _52;
        else
            _53 <= _13;
    end
    assign _59 = _53[0:0];
    assign tx = _59;
    assign busy = _18;

endmodule
