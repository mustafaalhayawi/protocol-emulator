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
        (*busy : 'a;*)
    } [@@deriving sexp_of, hardcaml]
end 

let create (inputs : _ I.t) =
    let open Signal in
    let spec = Reg_spec.create ~clock:inputs.I.clock ~clear:inputs.I.clear () in
    (*let busy_next = Signal.wire 1 in
    let busy = Signal.reg spec ~enable:vdd busy_next in*)
    let count =
        reg_fb spec ~enable:vdd ~width:10 ~f:(fun d ->
            mux2 (d ==:. 520) (zero 10) (d +:. 1))
    in
    let tick = (count ==:. 520) in
    { O.tx = tick }
