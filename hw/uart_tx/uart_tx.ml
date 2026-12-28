open Hardcaml

module I = struct
    type 'a t = {
        clock : 'a;
        clear : 'a; (* reset *)
        start : 'a;
        data : 'a [@bits 8];
    } [@@deriving sexp_of, hardcaml]
end

module O = struct
    type 'a t = {
        tx : 'a;
        busy : 'a;
    } [@@deriving sexp_of, hardcaml]
end 

let create ~bit_time (inputs : _ I.t) =
    let open Signal in
    let zero_spec ~width =
        Reg_spec.create ~clock:inputs.I.clock ~clear:inputs.I.clear ()
        |> Reg_spec.override ~clear_to:(zero width) in

    let busy_next = wire 1 in
    let busy = Signal.reg (zero_spec ~width:1) ~enable:vdd busy_next in

    let baud_count = reg_fb (zero_spec ~width:10) ~enable:busy ~width:10 ~f:(fun d ->
        mux2 (d ==:. (bit_time - 1)) (zero 10) (d +:. 1))
    in
    let tick = (baud_count ==:. (bit_time - 1)) in

    let bit_count = reg_fb (zero_spec ~width:4) ~enable:(busy &: tick) ~width:4 ~f:(fun d ->
        mux2 (d ==:. 9) (zero 4) (d +:. 1))
    in

    let busy_logic =
        mux2 (inputs.I.start &: ~: busy)
            vdd
            (mux2 (tick &: (bit_count ==:. 9))
                gnd
                busy)
    in

    let sr_spec =
        Reg_spec.create ~clock:inputs.I.clock ~clear:inputs.I.clear ()
        |> Reg_spec.override ~clear_to:(ones 10) in

    let sr = Signal.reg_fb sr_spec ~enable:vdd ~width:10 ~f:(fun d ->
        mux2 (inputs.I.start &: ~: busy)
            (concat_msb [ vdd ; inputs.I.data ; gnd ])
            (mux2 (tick &: busy)
                (concat_msb [vdd ; select d 9 1 ])
                d)
    ) in

    busy_next <== busy_logic;

    { O.tx = bit sr 0; O.busy = busy }
