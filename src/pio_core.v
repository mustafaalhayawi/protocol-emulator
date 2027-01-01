module pio_core (
    tx_data,
    wrap_bottom,
    wrap_top,
    tx_valid,
    div,
    run,
    clear,
    write_addr,
    write_enable,
    clock,
    write_data,
    pc,
    instr,
    count,
    x,
    tx_ack,
    osr,
    tx
);

    input [31:0] tx_data;
    input [4:0] wrap_bottom;
    input [4:0] wrap_top;
    input tx_valid;
    input [15:0] div;
    input run;
    input clear;
    input [4:0] write_addr;
    input write_enable;
    input clock;
    input [15:0] write_data;
    output [4:0] pc;
    output [15:0] instr;
    output [2:0] count;
    output [31:0] x;
    output tx_ack;
    output [31:0] osr;
    output tx;

    wire [2:0] _270;
    wire _271;
    wire _272;
    wire _267;
    wire _273;
    wire _274;
    wire _266;
    wire _263;
    wire _261;
    wire _239;
    wire _236;
    wire _237;
    wire _262;
    wire _230;
    wire _264;
    wire _1;
    reg _275;
    wire [2:0] _232;
    wire _233;
    wire _257;
    wire _258;
    wire _259;
    wire [31:0] _241;
    wire [31:0] _4;
    wire [30:0] _277;
    wire gnd;
    wire [31:0] _278;
    wire [31:0] _279;
    wire [31:0] _5;
    reg [31:0] _260;
    wire _280;
    wire _281;
    reg [15:0] _295;
    wire _328;
    wire _329;
    wire [4:0] _327;
    wire [4:0] _12;
    wire [4:0] _332;
    wire [4:0] _333;
    wire [4:0] _14;
    wire _331;
    wire [4:0] _334;
    wire [2:0] _289;
    wire _290;
    wire [2:0] _268;
    wire _269;
    wire _291;
    wire _292;
    wire _250;
    wire [2:0] _302;
    wire _16;
    wire _300;
    wire [2:0] _255;
    wire _256;
    wire _301;
    wire [2:0] _304;
    wire [2:0] _299;
    wire _297;
    wire [2:0] _305;
    wire [2:0] _17;
    reg [2:0] _251;
    wire _253;
    wire [15:0] _245;
    wire [15:0] _309;
    wire [15:0] _310;
    wire [15:0] _19;
    wire [15:0] _307;
    wire _308;
    wire [15:0] _312;
    wire [15:0] _20;
    reg [15:0] _244;
    wire _246;
    wire _22;
    wire _247;
    wire _254;
    wire _293;
    wire _24;
    wire [31:0] _315;
    wire [31:0] _316;
    wire [4:0] _238;
    wire [26:0] _313;
    wire [31:0] _314;
    wire [31:0] _317;
    wire [31:0] _25;
    reg [31:0] _294;
    wire _322;
    wire _323;
    wire [2:0] _286;
    wire _287;
    wire _288;
    wire _324;
    wire [2:0] _234;
    wire _319;
    wire [4:0] _225;
    wire _226;
    wire _227;
    reg [15:0] _228;
    wire [4:0] _219;
    wire _220;
    wire _221;
    reg [15:0] _222;
    wire [4:0] _213;
    wire _214;
    wire _215;
    reg [15:0] _216;
    wire [4:0] _207;
    wire _208;
    wire _209;
    reg [15:0] _210;
    wire [4:0] _201;
    wire _202;
    wire _203;
    reg [15:0] _204;
    wire [4:0] _195;
    wire _196;
    wire _197;
    reg [15:0] _198;
    wire [4:0] _189;
    wire _190;
    wire _191;
    reg [15:0] _192;
    wire [4:0] _183;
    wire _184;
    wire _185;
    reg [15:0] _186;
    wire [4:0] _177;
    wire _178;
    wire _179;
    reg [15:0] _180;
    wire [4:0] _171;
    wire _172;
    wire _173;
    reg [15:0] _174;
    wire [4:0] _165;
    wire _166;
    wire _167;
    reg [15:0] _168;
    wire [4:0] _159;
    wire _160;
    wire _161;
    reg [15:0] _162;
    wire [4:0] _153;
    wire _154;
    wire _155;
    reg [15:0] _156;
    wire [4:0] _147;
    wire _148;
    wire _149;
    reg [15:0] _150;
    wire [4:0] _141;
    wire _142;
    wire _143;
    reg [15:0] _144;
    wire [4:0] _135;
    wire _136;
    wire _137;
    reg [15:0] _138;
    wire [4:0] _129;
    wire _130;
    wire _131;
    reg [15:0] _132;
    wire [4:0] _123;
    wire _124;
    wire _125;
    reg [15:0] _126;
    wire [4:0] _117;
    wire _118;
    wire _119;
    reg [15:0] _120;
    wire [4:0] _111;
    wire _112;
    wire _113;
    reg [15:0] _114;
    wire [4:0] _105;
    wire _106;
    wire _107;
    reg [15:0] _108;
    wire [4:0] _99;
    wire _100;
    wire _101;
    reg [15:0] _102;
    wire [4:0] _93;
    wire _94;
    wire _95;
    reg [15:0] _96;
    wire [4:0] _87;
    wire _88;
    wire _89;
    reg [15:0] _90;
    wire [4:0] _81;
    wire _82;
    wire _83;
    reg [15:0] _84;
    wire [4:0] _75;
    wire _76;
    wire _77;
    reg [15:0] _78;
    wire [4:0] _69;
    wire _70;
    wire _71;
    reg [15:0] _72;
    wire [4:0] _63;
    wire _64;
    wire _65;
    reg [15:0] _66;
    wire [4:0] _57;
    wire _58;
    wire _59;
    reg [15:0] _60;
    wire [4:0] _51;
    wire _52;
    wire _53;
    reg [15:0] _54;
    wire _46;
    wire _47;
    reg [15:0] _48;
    wire [4:0] _27;
    wire _40;
    wire _29;
    wire _41;
    wire _31;
    wire [15:0] _33;
    reg [15:0] _42;
    reg [15:0] _229;
    wire [2:0] _231;
    wire _285;
    wire _320;
    wire _325;
    wire [4:0] _335;
    wire [4:0] _34;
    reg [4:0] _330;
    wire [4:0] _35;
    assign _270 = 3'b000;
    assign _271 = _234 == _270;
    assign _272 = _269 & _271;
    assign _267 = _230 | _237;
    assign _273 = _267 | _272;
    assign _274 = _254 & _273;
    assign _266 = 1'b0;
    assign _263 = _229[11:11];
    assign _261 = _260[0:0];
    assign _239 = _238[0:0];
    assign _236 = _234 == _270;
    assign _237 = _233 & _236;
    assign _262 = _237 ? _261 : _239;
    assign _230 = _229[12:12];
    assign _264 = _230 ? _263 : _262;
    assign _1 = _264;
    always @(posedge _31) begin
        if (_24)
            _275 <= _266;
        else
            if (_274)
                _275 <= _1;
    end
    assign _232 = 3'b011;
    assign _233 = _231 == _232;
    assign _257 = _256 & _16;
    assign _258 = _257 | _233;
    assign _259 = _254 & _258;
    assign _241 = 32'b00000000000000000000000000000000;
    assign _4 = tx_data;
    assign _277 = _260[31:1];
    assign gnd = 1'b0;
    assign _278 = { gnd,
                    _277 };
    assign _279 = _256 ? _4 : _278;
    assign _5 = _279;
    always @(posedge _31) begin
        if (_24)
            _260 <= _241;
        else
            if (_259)
                _260 <= _5;
    end
    assign _280 = _254 & _256;
    assign _281 = _280 & _16;
    always @* begin
        case (_35)
        0:
            _295 <= _42;
        1:
            _295 <= _48;
        2:
            _295 <= _54;
        3:
            _295 <= _60;
        4:
            _295 <= _66;
        5:
            _295 <= _72;
        6:
            _295 <= _78;
        7:
            _295 <= _84;
        8:
            _295 <= _90;
        9:
            _295 <= _96;
        10:
            _295 <= _102;
        11:
            _295 <= _108;
        12:
            _295 <= _114;
        13:
            _295 <= _120;
        14:
            _295 <= _126;
        15:
            _295 <= _132;
        16:
            _295 <= _138;
        17:
            _295 <= _144;
        18:
            _295 <= _150;
        19:
            _295 <= _156;
        20:
            _295 <= _162;
        21:
            _295 <= _168;
        22:
            _295 <= _174;
        23:
            _295 <= _180;
        24:
            _295 <= _186;
        25:
            _295 <= _192;
        26:
            _295 <= _198;
        27:
            _295 <= _204;
        28:
            _295 <= _210;
        29:
            _295 <= _216;
        30:
            _295 <= _222;
        default:
            _295 <= _228;
        endcase
    end
    assign _328 = ~ _301;
    assign _329 = _254 & _328;
    assign _327 = 5'b00000;
    assign _12 = wrap_bottom;
    assign _332 = 5'b00001;
    assign _333 = _330 + _332;
    assign _14 = wrap_top;
    assign _331 = _330 == _14;
    assign _334 = _331 ? _12 : _333;
    assign _289 = 3'b001;
    assign _290 = _234 == _289;
    assign _268 = 3'b111;
    assign _269 = _231 == _268;
    assign _291 = _269 & _290;
    assign _292 = _288 | _291;
    assign _250 = _22 & _246;
    assign _302 = _229[10:8];
    assign _16 = tx_valid;
    assign _300 = ~ _16;
    assign _255 = 3'b100;
    assign _256 = _231 == _255;
    assign _301 = _256 & _300;
    assign _304 = _301 ? _270 : _302;
    assign _299 = _251 - _289;
    assign _297 = _251 == _270;
    assign _305 = _297 ? _304 : _299;
    assign _17 = _305;
    always @(posedge _31) begin
        if (_24)
            _251 <= _270;
        else
            if (_250)
                _251 <= _17;
    end
    assign _253 = _251 == _270;
    assign _245 = 16'b0000000000000000;
    assign _309 = 16'b0000000000000001;
    assign _310 = _244 + _309;
    assign _19 = div;
    assign _307 = _19 - _309;
    assign _308 = _244 == _307;
    assign _312 = _308 ? _245 : _310;
    assign _20 = _312;
    always @(posedge _31) begin
        if (_24)
            _244 <= _245;
        else
            if (_22)
                _244 <= _20;
    end
    assign _246 = _244 == _245;
    assign _22 = run;
    assign _247 = _22 & _246;
    assign _254 = _247 & _253;
    assign _293 = _254 & _292;
    assign _24 = clear;
    assign _315 = 32'b00000000000000000000000000000001;
    assign _316 = _294 - _315;
    assign _238 = _229[4:0];
    assign _313 = 27'b000000000000000000000000000;
    assign _314 = { _313,
                    _238 };
    assign _317 = _288 ? _316 : _314;
    assign _25 = _317;
    always @(posedge _31) begin
        if (_24)
            _294 <= _241;
        else
            if (_293)
                _294 <= _25;
    end
    assign _322 = _294 == _241;
    assign _323 = ~ _322;
    assign _286 = 3'b010;
    assign _287 = _234 == _286;
    assign _288 = _285 & _287;
    assign _324 = _288 & _323;
    assign _234 = _229[7:5];
    assign _319 = _234 == _270;
    assign _225 = 5'b11111;
    assign _226 = _27 == _225;
    assign _227 = _29 & _226;
    always @(posedge _31) begin
        if (_227)
            _228 <= _33;
    end
    assign _219 = 5'b11110;
    assign _220 = _27 == _219;
    assign _221 = _29 & _220;
    always @(posedge _31) begin
        if (_221)
            _222 <= _33;
    end
    assign _213 = 5'b11101;
    assign _214 = _27 == _213;
    assign _215 = _29 & _214;
    always @(posedge _31) begin
        if (_215)
            _216 <= _33;
    end
    assign _207 = 5'b11100;
    assign _208 = _27 == _207;
    assign _209 = _29 & _208;
    always @(posedge _31) begin
        if (_209)
            _210 <= _33;
    end
    assign _201 = 5'b11011;
    assign _202 = _27 == _201;
    assign _203 = _29 & _202;
    always @(posedge _31) begin
        if (_203)
            _204 <= _33;
    end
    assign _195 = 5'b11010;
    assign _196 = _27 == _195;
    assign _197 = _29 & _196;
    always @(posedge _31) begin
        if (_197)
            _198 <= _33;
    end
    assign _189 = 5'b11001;
    assign _190 = _27 == _189;
    assign _191 = _29 & _190;
    always @(posedge _31) begin
        if (_191)
            _192 <= _33;
    end
    assign _183 = 5'b11000;
    assign _184 = _27 == _183;
    assign _185 = _29 & _184;
    always @(posedge _31) begin
        if (_185)
            _186 <= _33;
    end
    assign _177 = 5'b10111;
    assign _178 = _27 == _177;
    assign _179 = _29 & _178;
    always @(posedge _31) begin
        if (_179)
            _180 <= _33;
    end
    assign _171 = 5'b10110;
    assign _172 = _27 == _171;
    assign _173 = _29 & _172;
    always @(posedge _31) begin
        if (_173)
            _174 <= _33;
    end
    assign _165 = 5'b10101;
    assign _166 = _27 == _165;
    assign _167 = _29 & _166;
    always @(posedge _31) begin
        if (_167)
            _168 <= _33;
    end
    assign _159 = 5'b10100;
    assign _160 = _27 == _159;
    assign _161 = _29 & _160;
    always @(posedge _31) begin
        if (_161)
            _162 <= _33;
    end
    assign _153 = 5'b10011;
    assign _154 = _27 == _153;
    assign _155 = _29 & _154;
    always @(posedge _31) begin
        if (_155)
            _156 <= _33;
    end
    assign _147 = 5'b10010;
    assign _148 = _27 == _147;
    assign _149 = _29 & _148;
    always @(posedge _31) begin
        if (_149)
            _150 <= _33;
    end
    assign _141 = 5'b10001;
    assign _142 = _27 == _141;
    assign _143 = _29 & _142;
    always @(posedge _31) begin
        if (_143)
            _144 <= _33;
    end
    assign _135 = 5'b10000;
    assign _136 = _27 == _135;
    assign _137 = _29 & _136;
    always @(posedge _31) begin
        if (_137)
            _138 <= _33;
    end
    assign _129 = 5'b01111;
    assign _130 = _27 == _129;
    assign _131 = _29 & _130;
    always @(posedge _31) begin
        if (_131)
            _132 <= _33;
    end
    assign _123 = 5'b01110;
    assign _124 = _27 == _123;
    assign _125 = _29 & _124;
    always @(posedge _31) begin
        if (_125)
            _126 <= _33;
    end
    assign _117 = 5'b01101;
    assign _118 = _27 == _117;
    assign _119 = _29 & _118;
    always @(posedge _31) begin
        if (_119)
            _120 <= _33;
    end
    assign _111 = 5'b01100;
    assign _112 = _27 == _111;
    assign _113 = _29 & _112;
    always @(posedge _31) begin
        if (_113)
            _114 <= _33;
    end
    assign _105 = 5'b01011;
    assign _106 = _27 == _105;
    assign _107 = _29 & _106;
    always @(posedge _31) begin
        if (_107)
            _108 <= _33;
    end
    assign _99 = 5'b01010;
    assign _100 = _27 == _99;
    assign _101 = _29 & _100;
    always @(posedge _31) begin
        if (_101)
            _102 <= _33;
    end
    assign _93 = 5'b01001;
    assign _94 = _27 == _93;
    assign _95 = _29 & _94;
    always @(posedge _31) begin
        if (_95)
            _96 <= _33;
    end
    assign _87 = 5'b01000;
    assign _88 = _27 == _87;
    assign _89 = _29 & _88;
    always @(posedge _31) begin
        if (_89)
            _90 <= _33;
    end
    assign _81 = 5'b00111;
    assign _82 = _27 == _81;
    assign _83 = _29 & _82;
    always @(posedge _31) begin
        if (_83)
            _84 <= _33;
    end
    assign _75 = 5'b00110;
    assign _76 = _27 == _75;
    assign _77 = _29 & _76;
    always @(posedge _31) begin
        if (_77)
            _78 <= _33;
    end
    assign _69 = 5'b00101;
    assign _70 = _27 == _69;
    assign _71 = _29 & _70;
    always @(posedge _31) begin
        if (_71)
            _72 <= _33;
    end
    assign _63 = 5'b00100;
    assign _64 = _27 == _63;
    assign _65 = _29 & _64;
    always @(posedge _31) begin
        if (_65)
            _66 <= _33;
    end
    assign _57 = 5'b00011;
    assign _58 = _27 == _57;
    assign _59 = _29 & _58;
    always @(posedge _31) begin
        if (_59)
            _60 <= _33;
    end
    assign _51 = 5'b00010;
    assign _52 = _27 == _51;
    assign _53 = _29 & _52;
    always @(posedge _31) begin
        if (_53)
            _54 <= _33;
    end
    assign _46 = _27 == _332;
    assign _47 = _29 & _46;
    always @(posedge _31) begin
        if (_47)
            _48 <= _33;
    end
    assign _27 = write_addr;
    assign _40 = _27 == _327;
    assign _29 = write_enable;
    assign _41 = _29 & _40;
    assign _31 = clock;
    assign _33 = write_data;
    always @(posedge _31) begin
        if (_41)
            _42 <= _33;
    end
    always @* begin
        case (_35)
        0:
            _229 <= _42;
        1:
            _229 <= _48;
        2:
            _229 <= _54;
        3:
            _229 <= _60;
        4:
            _229 <= _66;
        5:
            _229 <= _72;
        6:
            _229 <= _78;
        7:
            _229 <= _84;
        8:
            _229 <= _90;
        9:
            _229 <= _96;
        10:
            _229 <= _102;
        11:
            _229 <= _108;
        12:
            _229 <= _114;
        13:
            _229 <= _120;
        14:
            _229 <= _126;
        15:
            _229 <= _132;
        16:
            _229 <= _138;
        17:
            _229 <= _144;
        18:
            _229 <= _150;
        19:
            _229 <= _156;
        20:
            _229 <= _162;
        21:
            _229 <= _168;
        22:
            _229 <= _174;
        23:
            _229 <= _180;
        24:
            _229 <= _186;
        25:
            _229 <= _192;
        26:
            _229 <= _198;
        27:
            _229 <= _204;
        28:
            _229 <= _210;
        29:
            _229 <= _216;
        30:
            _229 <= _222;
        default:
            _229 <= _228;
        endcase
    end
    assign _231 = _229[15:13];
    assign _285 = _231 == _270;
    assign _320 = _285 & _319;
    assign _325 = _320 | _324;
    assign _335 = _325 ? _238 : _334;
    assign _34 = _335;
    always @(posedge _31) begin
        if (_24)
            _330 <= _327;
        else
            if (_329)
                _330 <= _34;
    end
    assign _35 = _330;
    assign pc = _35;
    assign instr = _295;
    assign count = _251;
    assign x = _294;
    assign tx_ack = _281;
    assign osr = _260;
    assign tx = _275;

endmodule
