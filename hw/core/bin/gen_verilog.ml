open Hardcaml
open Emu_hw

module Emu_circuit = Circuit.With_interface (Pio_core.I) (Pio_core.O)

let circuit = Emu_circuit.create_exn ~name:"pio_core" Pio_core.create

let () = Rtl.print Verilog circuit
