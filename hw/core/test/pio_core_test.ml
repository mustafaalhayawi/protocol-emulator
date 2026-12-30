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

    inputs.run := Bits.gnd;
    inputs.write_enable := Bits.vdd;

    for i = 0 to 63 do
        inputs.write_data :=
            (match i with
            | 1 -> Bits.of_int ~width:16 0xE600   (* delay 3 *)
            | 3 -> Bits.of_int ~width:16 0x0001   (* jmp 1 *)
            | _ -> Bits.of_int ~width:16 0xE000); (* no delay *)
        inputs.write_addr := Bits.of_int ~width:6 i;
        Cyclesim.cycle sim;
    done;

    inputs.write_enable := Bits.gnd;
    inputs.run := Bits.vdd;

    for _ = 1 to 20 do
        Cyclesim.cycle sim
    done;

    Waveform.print ~start_cycle:60 ~display_width:200 ~display_height:30 ~wave_width:1 waves;

