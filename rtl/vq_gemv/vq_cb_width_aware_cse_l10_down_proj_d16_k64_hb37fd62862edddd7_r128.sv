`timescale 1ns/1ps
`default_nettype none
module vq_cb_width_aware_cse_l10_down_proj_d16_k64_hb37fd62862edddd7_r128 #(
    parameter integer XW = 8,
    parameter integer PW = 13,
    parameter integer IW = 6
) (
    input  wire signed [16*XW-1:0] i_x_flat,
    input  wire [128*IW-1:0] i_code_idx_flat,
    output wire signed [128*PW-1:0] o_selected_flat
);
  wire signed [64*PW-1:0] partial_flat;
  cb_width_cse_l10_down_proj_d16_k64_hb37fd62862edddd7 #(.XW(XW), .PW(PW)) u_engine (
      .i_x_flat(i_x_flat),
      .o_partial_flat(partial_flat)
  );
  cb_selector_k64_r128_pw13 #(.PW(PW), .IW(IW)) u_selector (
      .i_partial_flat(partial_flat),
      .i_code_idx_flat(i_code_idx_flat),
      .o_selected_flat(o_selected_flat)
  );
endmodule
`default_nettype wire
