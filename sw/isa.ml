(* RP2040 PIO instructions as OCaml types, and encoding and decoding to 16 bit words *)

(* Raised by decode for non valid operations *)
exception Decode_error of string

let bad fmt = Printf.ksprintf (fun msg -> raise (Decode_error msg)) fmt

(* All the different types that for something like Condition (for JMP), are packaged in a module, 
   so names like X and Y can be reused across different modules. 
   code turns a value into its bits (for encode), of_code does the reverse (for decode). *)

module Cond = struct
  type t = Always | Not_x | X_dec | Not_y | Y_dec | X_ne_y | Pin | Not_osre
  let code = function
    | Always -> 0 | Not_x -> 1 | X_dec -> 2 | Not_y -> 3
    | Y_dec -> 4 | X_ne_y -> 5 | Pin -> 6 | Not_osre -> 7
  let of_code = function
    | 0 -> Always | 1 -> Not_x | 2 -> X_dec | 3 -> Not_y
    | 4 -> Y_dec | 5 -> X_ne_y | 6 -> Pin | 7 -> Not_osre
    | n -> bad "bad JMP condition %d" n
end

module Wait_src = struct
  type t =
    | Gpio of int                          (* absolute GPIO number *)
    | Pin of int                           (* input pin, relative to IN_BASE *)
    | Irq of { flag : int; rel : bool }    (* IRQ flag 0-7 *)
end

module In_src = struct
  type t = Pins | X | Y | Null | Isr | Osr
  let code = function Pins -> 0 | X -> 1 | Y -> 2 | Null -> 3 | Isr -> 6 | Osr -> 7
  let of_code = function
    | 0 -> Pins | 1 -> X | 2 -> Y | 3 -> Null | 6 -> Isr | 7 -> Osr
    | n -> bad "reserved IN source %d" n
end

module Out_dst = struct
  type t = Pins | X | Y | Null | Pindirs | Pc | Isr | Exec
  let code = function
    | Pins -> 0 | X -> 1 | Y -> 2 | Null -> 3 | Pindirs -> 4 | Pc -> 5 | Isr -> 6 | Exec -> 7
  let of_code = function
    | 0 -> Pins | 1 -> X | 2 -> Y | 3 -> Null | 4 -> Pindirs | 5 -> Pc | 6 -> Isr | 7 -> Exec
    | n -> bad "bad OUT destination %d" n
end

module Mov_dst = struct
  type t = Pins | X | Y | Exec | Pc | Isr | Osr
  let code = function Pins -> 0 | X -> 1 | Y -> 2 | Exec -> 4 | Pc -> 5 | Isr -> 6 | Osr -> 7
  let of_code = function
    | 0 -> Pins | 1 -> X | 2 -> Y | 4 -> Exec | 5 -> Pc | 6 -> Isr | 7 -> Osr
    | n -> bad "reserved MOV destination %d" n
end

module Mov_op = struct
  type t = Plain | Invert | Reverse
  let code = function Plain -> 0 | Invert -> 1 | Reverse -> 2
  let of_code = function
    | 0 -> Plain | 1 -> Invert | 2 -> Reverse
    | n -> bad "reserved MOV op %d" n
end

module Mov_src = struct
  type t = Pins | X | Y | Null | Status | Isr | Osr
  let code = function
    | Pins -> 0 | X -> 1 | Y -> 2 | Null -> 3 | Status -> 5 | Isr -> 6 | Osr -> 7
  let of_code = function
    | 0 -> Pins | 1 -> X | 2 -> Y | 3 -> Null | 5 -> Status | 6 -> Isr | 7 -> Osr
    | n -> bad "reserved MOV source %d" n
end

module Set_dst = struct
  type t = Pins | X | Y | Pindirs
  let code = function Pins -> 0 | X -> 1 | Y -> 2 | Pindirs -> 4
  let of_code = function
    | 0 -> Pins | 1 -> X | 2 -> Y | 4 -> Pindirs
    | n -> bad "reserved SET destination %d" n
end

type irq_action = Set_flag | Set_and_wait | Clear

(* The instruction *)

type op =
  | Jmp of { cond : Cond.t; addr : int }                       (* addr 0-31 *)
  | Wait of { pol : bool; src : Wait_src.t }
  | In of { src : In_src.t; count : int }                      (* count 1-32 *)
  | Out of { dst : Out_dst.t; count : int }                    (* count 1-32 *)
  | Push of { if_full : bool; block : bool }
  | Pull of { if_empty : bool; block : bool }
  | Mov of { dst : Mov_dst.t; op : Mov_op.t; src : Mov_src.t }
  | Irq of { action : irq_action; flag : int; rel : bool }     (* flag 0-7 *)
  | Set of { dst : Set_dst.t; data : int }                     (* data 0-31 *)

(* Delay and side-set are on every instruction so are outside [op]. *)
type instr = { op : op; side : int option; delay : int }

(* From the .side_set directive: number of side-set pins and opt. *)
type sideset_config = { pins : int; opt : bool }

(* Encoding *)

let check name v lo hi =
  if v < lo || v > hi then invalid_arg (Printf.sprintf "%s = %d, must be %d-%d" name v lo hi)

let bit b = if b then 1 else 0

(* Returns (opcode bits 15-13, low byte bits 7-0). *)
let encode_op = function
  | Jmp { cond; addr } ->
      check "jmp address" addr 0 31;
      (0b000, (Cond.code cond lsl 5) lor addr)
  | Wait { pol; src } ->
      let src_code, index =
        match src with
        | Wait_src.Gpio n -> check "wait gpio" n 0 31; (0, n)
        | Wait_src.Pin n -> check "wait pin" n 0 31; (1, n)
        | Wait_src.Irq { flag; rel } -> check "irq flag" flag 0 7; (2, flag lor (bit rel lsl 4))
      in
      (0b001, (bit pol lsl 7) lor (src_code lsl 5) lor index)
  | In { src; count } ->
      check "in bit count" count 1 32;
      (0b010, (In_src.code src lsl 5) lor (count land 31))   (* 32 encodes as 0 *)
  | Out { dst; count } ->
      check "out bit count" count 1 32;
      (0b011, (Out_dst.code dst lsl 5) lor (count land 31))
  | Push { if_full; block } -> (0b100, (0 lsl 7) lor (bit if_full lsl 6) lor (bit block lsl 5))
  | Pull { if_empty; block } -> (0b100, (1 lsl 7) lor (bit if_empty lsl 6) lor (bit block lsl 5))
  | Mov { dst; op; src } ->
      (0b101, (Mov_dst.code dst lsl 5) lor (Mov_op.code op lsl 3) lor Mov_src.code src)
  | Irq { action; flag; rel } ->
      check "irq flag" flag 0 7;
      let clr, wait = match action with Set_flag -> (0, 0) | Set_and_wait -> (0, 1) | Clear -> (1, 0) in
      (0b110, (clr lsl 6) lor (wait lsl 5) lor flag lor (bit rel lsl 4))
  | Set { dst; data } ->
      check "set data" data 0 31;
      (0b111, (Set_dst.code dst lsl 5) lor data)

let encode (cfg : sideset_config) (i : instr) : int =
  let opcode, low = encode_op i.op in
  let ss_bits = cfg.pins + bit cfg.opt in              (* enable bit counts too *)
  check "side-set bits" ss_bits 0 5;
  let delay_bits = 5 - ss_bits in
  check "delay" i.delay 0 ((1 lsl delay_bits) - 1);
  let side_field =
    match i.side with
    | Some s ->
        check "side value" s 0 ((1 lsl cfg.pins) - 1);
        if cfg.opt then (1 lsl cfg.pins) lor s else s   (* enable bit on top *)
    | None ->
        if cfg.pins > 0 && not cfg.opt then invalid_arg "side value required (side-set is not opt)";
        0
  in
  let field = (side_field lsl delay_bits) lor i.delay in
  (opcode lsl 13) lor (field lsl 8) lor low

(* Decoding, encode (decode w) = w should always be true *)

let decode (cfg : sideset_config) (w : int) : instr =
  if w < 0 || w > 0xFFFF then bad "not a 16-bit word: %d" w;
  (* bits hi lo = the value of bits hi..lo of w, e.g. bits 15 13 = the opcode *)
  let bits hi lo = (w lsr lo) land ((1 lsl (hi - lo + 1)) - 1) in
  let flag n = bits n n = 1 in
  let count_of n = if n = 0 then 32 else n in            (* bit count 0 means 32 *)

  (* Delay/side-set field, reverse of steps 2-4 of encode *)
  let field = bits 12 8 in
  let ss_bits = cfg.pins + bit cfg.opt in
  if ss_bits > 5 then bad "side-set config uses %d bits, max 5" ss_bits;
  let delay_bits = 5 - ss_bits in
  let delay = field land ((1 lsl delay_bits) - 1) in     (* low bits *)
  let side_field = field lsr delay_bits in               (* high bits *)
  let side =
    if cfg.opt then
      if side_field lsr cfg.pins = 1 then                (* enable bit set *)
        Some (side_field land ((1 lsl cfg.pins) - 1))
      else if side_field = 0 then None
      else bad "side-set enable is 0 but side-set value bits are not"
    else if cfg.pins > 0 then Some side_field
    else None
  in

  let op =
    match bits 15 13 with
    | 0b000 -> Jmp { cond = Cond.of_code (bits 7 5); addr = bits 4 0 }
    | 0b001 ->
        let index = bits 4 0 in
        let src =
          match bits 6 5 with
          | 0 -> Wait_src.Gpio index
          | 1 -> Wait_src.Pin index
          | 2 ->
              if flag 3 then bad "WAIT IRQ: bit 3 must be 0";
              Wait_src.Irq { flag = bits 2 0; rel = flag 4 }
          | _ -> bad "reserved WAIT source 3"
        in
        Wait { pol = flag 7; src }
    | 0b010 -> In { src = In_src.of_code (bits 7 5); count = count_of (bits 4 0) }
    | 0b011 -> Out { dst = Out_dst.of_code (bits 7 5); count = count_of (bits 4 0) }
    | 0b100 ->
        if bits 4 0 <> 0 then bad "PUSH/PULL: bits 4-0 must be 0";
        if flag 7 then Pull { if_empty = flag 6; block = flag 5 }
        else Push { if_full = flag 6; block = flag 5 }
    | 0b101 ->
        Mov { dst = Mov_dst.of_code (bits 7 5); op = Mov_op.of_code (bits 4 3);
              src = Mov_src.of_code (bits 2 0) }
    | 0b110 ->
        if flag 7 then bad "IRQ: bit 7 must be 0";
        if flag 3 then bad "IRQ: bit 3 must be 0";
        let action =
          match (flag 6, flag 5) with
          | false, false -> Set_flag
          | false, true -> Set_and_wait
          | true, false -> Clear
          | true, true -> bad "IRQ: Clr and Wait both set"
        in
        Irq { action; flag = bits 2 0; rel = flag 4 }
    | 0b111 -> Set { dst = Set_dst.of_code (bits 7 5); data = bits 4 0 }
    | _ -> assert false (* 3 bits can only be 0-7 *)
  in
  { op; side; delay }