# UART Transmitter (SystemVerilog)

A SystemVerilog implementation of a configurable Universal Asynchronous Receiver-Transmitter (UART) transmitter finite-state machine (FSM) with an accompanying testbench for simulation and verification.

---

## 📌 Features
* **Configurable Baud Rate:** Driven by a configurable baud period counter (`baud_period`).
* **Standard Frame Format:** Transmits data in standard 8-N-1 format (1 Start Bit, 8 Data Bits, 1 Stop Bit, No Parity).
* **LSB-First Transmission:** Serializes 8-bit parallel input data starting from the least significant bit (LSB).
* **FSM Control Architecture:** Uses a four-state machine (`IDLE`, `START`, `DATA`, `STOP`) with registered outputs to ensure glitch-free transmission.
* EDA Playground Link: https://www.edaplayground.com/x/TjrS
---

## 🏗️ FSM State Machine

```text
              +--------------+
              |     IDLE     | <--------------+
              +--------------+                |
                     |                        |
             enable_data == 1                 |
                     v                        |
              +--------------+                |
              |    START     |                |
              +--------------+                |
                     |                        |
                 one_cycle                    |
                     v                        |
              +--------------+            one_cycle
              |     DATA     |                |
              +--------------+                |
                     |                        |
       index == 7 && one_cycle                |
                     v                        |
              +--------------+                |
              |     STOP     | --------------- +
              +--------------+
