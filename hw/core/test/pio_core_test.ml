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

    for i = 0 to 31 do
        inputs.write_data :=
            (match i with
            | 0 -> Bits.of_int ~width:16 0x83A0   (* pull block *)
            | 1 -> Bits.of_int ~width:16 0b0110000000000001   (* out pins, 1 *)
            | 2 -> Bits.of_int ~width:16 0b0110000000000001   (* out pins, 1 *)
            | _ -> Bits.of_int ~width:16 0x0003); (* no delay *)
        inputs.write_addr := Bits.of_int ~width:5 i;
        Cyclesim.cycle sim;
    done;

    inputs.write_enable := Bits.gnd;
    inputs.run := Bits.vdd;

    for _ = 1 to 5 do Cyclesim.cycle sim done;
    inputs.tx_data := Bits.of_int ~width:32 0x55;
    inputs.tx_valid := Bits.vdd;
    for _ = 1 to 10 do Cyclesim.cycle sim done;

    Waveform.print ~start_cycle:30 ~display_width:200 ~display_height:45 ~wave_width:4 waves;

