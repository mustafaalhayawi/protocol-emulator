open Core
open Hardcaml
open Hardcaml_waveterm
open Emu_hw

module Sim = Cyclesim.With_interface (Pio_core.I) (Pio_core.O)

let%expect_test "pio core waveform" =
    let sim = Sim.create Pio_core.create in
    let waves, sim = Waveform.create sim in
    let inputs = Cyclesim.inputs sim in
    inputs.clear := Bits.vdd;
    Cyclesim.cycle sim;
    inputs.clear := Bits.gnd;
    Cyclesim.cycle sim;

    inputs.div := Bits.of_int ~width:16 1;

    inputs.wrap_top := Bits.of_int ~width:5 3;
    inputs.wrap_bottom := Bits.of_int ~width:5 0;

    inputs.run := Bits.gnd;
    inputs.write_enable := Bits.vdd;

    for i = 0 to 31 do
        inputs.write_data :=
            (match i with
            | 0 -> Bits.of_int ~width:16 0x9FA0   (* pull side 1 [7] *)
            | 1 -> Bits.of_int ~width:16 0xF727   (* set x, 7 side 0 [7] *)
            | 2 -> Bits.of_int ~width:16 0x6001   (* out pins, 1 *)
            | 3 -> Bits.of_int ~width:16 0x0642 (* jmp x-- 2 [6] *)
            | _ -> Bits.of_int ~width:16 0x0000); (* jmp 0 *)
        inputs.write_addr := Bits.of_int ~width:5 i;
        Cyclesim.cycle sim;
    done;

    inputs.write_enable := Bits.gnd;
    inputs.run := Bits.vdd;

    for _ = 1 to 5 do Cyclesim.cycle sim done;

    inputs.tx_data := Bits.of_int ~width:32 0x55;
    inputs.tx_valid := Bits.vdd;
    Cyclesim.cycle sim;
    inputs.tx_valid := Bits.gnd;
    for _ = 1 to 120 do Cyclesim.cycle sim done;

    Waveform.print ~start_cycle:85 ~display_width:200 ~display_height:55 ~wave_width:1 waves;

