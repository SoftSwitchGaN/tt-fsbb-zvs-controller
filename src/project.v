/*
 * FSBB ZVS controller prototype - analog tile, black box for Tiny Tapeout
 * SPDX-License-Identifier: Apache-2.0
 */
`default_nettype none

module tt_um_powcoma_fsbb (
    input  wire       VGND,
    input  wire       VDPWR,    // 1.8 V supply
    input  wire       VAPWR,    // 3.3 V supply
    input  wire [7:0] ui_in,
    output wire [7:0] uo_out,
    input  wire [7:0] uio_in,
    output wire [7:0] uio_out,
    output wire [7:0] uio_oe,
    inout  wire [7:0] ua,
    input  wire       ena,
    input  wire       clk,
    input  wire       rst_n
);

endmodule
