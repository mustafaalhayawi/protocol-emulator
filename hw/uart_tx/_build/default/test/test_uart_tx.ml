open Core
open Hardcaml
open Hardcaml_waveterm
open Uart_tx

module Sim = Cyclesim.With_interface (I) (O)

let%expect_test "uart tx waveform" =
    let sim = Sim.create (create ~bit_time:4) in
    let waves, sim = Waveform.create sim in
    let inputs = Cyclesim.inputs sim in
    inputs.I.clear := Bits.vdd;
    Cyclesim.cycle sim;
    inputs.I.clear := Bits.gnd;
    Cyclesim.cycle sim;

    inputs.I.data := Bits.of_int ~width:8 0xA3;
    inputs.I.start := Bits.vdd;
    Cyclesim.cycle sim;
    inputs.I.start := Bits.gnd;
    for _ = 1 to 50 do
        Cyclesim.cycle sim;
    done;
    Waveform.print ~display_width:200 ~display_height:30 ~wave_width:1 waves;

