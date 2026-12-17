open Core
open Hardcaml
open Hardcaml_waveterm
open Uart_tx

module Sim = Cyclesim.With_interface (I) (O)

let%expect_test "counter waveform" =
    let sim = Sim.create create in
    let waves, sim = Waveform.create sim in
    let inputs = Cyclesim.inputs sim in
    inputs.I.clear := Bits.vdd;
    Cyclesim.cycle sim;
    inputs.I.clear := Bits.gnd;
    for _ = 1 to 1100 do
        Cyclesim.cycle sim
    done;
    Waveform.print ~display_width:80 ~display_height:12 ~start_cycle:515 waves;
    [%expect {|
      ┌Signals───────────┐┌Waves─────────────────────────────────────────────────────┐
      │clock             ││┌───┐   ┌───┐   ┌───┐   ┌───┐   ┌───┐   ┌───┐   ┌───┐   ┌─│
      │                  ││    └───┘   └───┘   └───┘   └───┘   └───┘   └───┘   └───┘ │
      │clear             ││                                                          │
      │                  ││──────────────────────────────────────────────────────────│
      │tx                ││                                                ┌───────┐ │
      │                  ││────────────────────────────────────────────────┘       └─│
      │                  ││                                                          │
      │                  ││                                                          │
      │                  ││                                                          │
      │                  ││                                                          │
      └──────────────────┘└──────────────────────────────────────────────────────────┘
      |}]

let%expect_test "tick spacing" =
    let sim = Sim.create create in
    let inputs = Cyclesim.inputs sim in
    let outputs = Cyclesim.outputs sim in
    inputs.I.clear := Bits.vdd;
    Cyclesim.cycle sim;
    inputs.I.clear := Bits.gnd;
    let ticks = ref [] in
    for i = 0 to 1599 do
        Cyclesim.cycle sim;
        if Bits.to_bool !(outputs.O.tx) then ticks := i :: !ticks
    done;
    print_s [%sexp (List.rev !ticks : int list)];
    [%expect {| (519 1040 1561) |}]
