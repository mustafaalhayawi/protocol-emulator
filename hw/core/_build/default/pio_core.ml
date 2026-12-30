open Base
open Hardcaml

module I = struct
    type 'a t = {
        clock : 'a;
        clear : 'a;
        run : 'a;
        write_enable : 'a;
        write_addr : 'a; [@bits 6]
        write_data : 'a; [@bits 16]
    } [@@deriving sexp_of, hardcaml]
end

module O = struct
    type 'a t = {
        pc : 'a; [@bits 6]
        instr : 'a; [@bits 16]
        count : 'a; [@bits 2]
    } [@@deriving sexp_of, hardcaml]
end

let create (inputs : Signal.t I.t) =
    let open Signal in
    let { I.clock; clear; run; write_enable; write_addr; write_data } = inputs in
    let spec = Reg_spec.create ~clock () in
    let pc_spec = Reg_spec.create ~clock ~clear () in

    let depth = 64 in

    (* instruction memory *)
    let inst =
        List.init depth ~f:(fun i ->
            let enable = write_enable &: (write_addr ==:. i) in
            reg spec ~enable write_data)
    in

    let pc = wire 6 in

    let instr = mux pc inst in

    let count = reg_fb pc_spec ~enable:run ~width:2 ~f:(fun d ->
        mux2 (d ==:. 0)
            (select instr 10 9)
            (d -:. 1)
        )
    in

    let execute = run &: (count ==:. 0) in

    pc <== reg_fb pc_spec ~enable:execute ~width:6 ~f:(fun d ->
        let take_jump = ((select instr 15 13) ==: (zero 3)) &: ((select instr 8 6) ==: (zero 3)) in
        let target = (select instr 5 0) in
        mux2 take_jump
            target
            (d +:. 1)
    );

    { O.pc = pc; O.instr = mux pc inst; O.count = count }

