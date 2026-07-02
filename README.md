# UART TX/RX FPGA Project

This repository contains the UART transmitter/receiver FPGA design.

## Project structure

- `sources/`
  - `UART_RX.v`
  - `UART_TX.v`
  - `uart_tx_rx.v`
- `sim/`
  - `tb_tx.v`
  - `tb_uart.v`
- `constraints/`
  - `CONST.xdc`
- `uart_tx_rx.xpr`

## Notes

Only source files, constraints, and simulation files are included. Vivado-generated output directories are excluded by `.gitignore`.
