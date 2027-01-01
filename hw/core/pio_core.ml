open Base
open Hardcaml

module I = struct
    type 'a t = {
        clock : 'a;
        clear : 'a;
        run : 'a;
        write_enable : 'a;
        write_addr : 'a; [@bits 5]
        write_data : 'a; [@bits 16]
        tx_data : 'a; [@bits 32]
        tx_valid : 'a;
        div : 'a; [@bits 16]
        wrap_top : 'a; [@bits 5]
        wrap_bottom : 'a; [@bits 5]
    } [@@deriving sexp_of, hardcaml]
end

module O = struct
    type 'a t = {
        pc : 'a; [@bits 5] (* debugging *)
        instr : 'a; [@bits 16] (* debugging *)
        count : 'a; [@bits 3] (* debugging *)
        x : 'a; [@bits 32] (* debugging *)
        tx_ack : 'a;
        osr : 'a; [@bits 32] (* debugging *)
        tx : 'a;
   } [@@deriving sexp_of, hardcaml]
end

let create (inputs : Signal.t I.t) =
    let open Signal in
    let { I.clock; clear; run; write_enable; write_addr; write_data; tx_data; tx_valid; div; wrap_top; wrap_bottom } = inputs in
    let spec = Reg_spec.create ~clock () in
    let pc_spec = Reg_spec.create ~clock ~clear () in

    let depth = 32 in

    (* instruction memory *)
    let inst =
        List.init depth ~f:(fun i ->
            let enable = write_enable &: (write_addr ==:. i) in
            reg spec ~enable write_data)
    in

    let pc = wire 5 in

    let instr = mux pc inst in

    let opcode = select instr 15 13 in
    (*let delay_side = select instr 12 8 in*)

    let dest = select instr 7 5 in (* SET, OUT *)
    let data = select instr 4 0 in (* SET value, OUT bit count *)

    let is_jmp = opcode ==:. 0 in
    let is_out = opcode ==:. 3 in
    let is_pull = opcode ==:. 4 in
    let is_set = opcode ==:. 7 in

    let is_jmp_x_dec = is_jmp &: (dest ==:. 2) in

    let is_out_pins = is_out &: (dest ==:. 0) in
    let is_set_pins = is_set &: (dest ==:. 0) in

    let side_en = select instr 12 12 in
    let side_val = select instr 11 11 in

    let stall = is_pull &: ~:tx_valid in

    let divider_count = reg_fb pc_spec ~enable:run ~width:16 ~f:(fun d ->
        mux2 (d ==: (div -:. 1))
            (zero 16)
            (d +:. 1)
    ) in

    let tick = divider_count ==:. 0 in

    let count = reg_fb pc_spec ~enable:(run &: tick) ~width:3 ~f:(fun d ->
        mux2 (d ==:. 0)
            (mux2 stall
                (zero 3)
                (select instr 10 8))
            (d -:. 1)
        )
    in

    let execute = run &: tick &: (count ==:. 0) in
    let complete = execute &: ~:stall in

    let tx_ack = execute &: is_pull &: tx_valid in

    let x = reg_fb pc_spec ~enable:(execute &: (is_jmp_x_dec |: (is_set &: (dest ==:. 1)))) ~width:32 ~f:(fun d ->
        mux2 is_jmp_x_dec
            (d -:. 1)
            (uresize data 32))
    in

    pc <== reg_fb pc_spec ~enable:complete ~width:5 ~f:(fun d ->
        let take_jump = (is_jmp &: (dest ==:. 0)) |: (is_jmp_x_dec &: (x <>:. 0)) in

        mux2 take_jump
            data
            (mux2 (d ==: wrap_top)
                wrap_bottom
                (d +:. 1))
    );

    let osr = reg_fb pc_spec ~enable:(execute &: ((is_pull &: tx_valid) |: is_out)) ~width:32 ~f:(fun d ->
        mux2 is_pull
            tx_data
            (concat_msb [ gnd ; select d 31 1 ]))
    in

    let tx = reg_fb pc_spec ~enable:(execute &: (side_en |: is_out_pins |: is_set_pins)) ~width:1 ~f:(fun _ ->
        mux2 side_en
            side_val
            (mux2 is_out_pins
                (select osr 0 0)
                (select data 0 0)))
    in

    { O.pc = pc; O.instr = mux pc inst; O.count = count; O.x = x; O.tx_ack = tx_ack; O.osr = osr; O.tx = tx }
