open Hardcaml
open Uart_tx

module Uart_circuit = Circuit.With_interface (I) (O)

let circuit = Uart_circuit.create_exn ~name:"uart_tx" (create ~bit_time:521)

let () = Rtl.print Verilog circuit
