`timescale 1ns/1ps
`default_nettype none
// method=scalar_runtime_ternary_dot_bank
// weight_encoding: 2'b00=0, 2'b01=+1, 2'b10=-1
module scalar_runtime_ternary_d8_r8_pw12 #(
    parameter integer XW = 8,
    parameter integer PW = 12
) (
    input  wire signed [8*XW-1:0] i_x_flat,
    input  wire [8*8*2-1:0] i_weight_flat,
    output wire signed [8*PW-1:0] o_partial_flat
);

  wire signed [XW-1:0] x_0 = $signed(i_x_flat[0*XW +: XW]);
  wire signed [XW-1:0] x_1 = $signed(i_x_flat[1*XW +: XW]);
  wire signed [XW-1:0] x_2 = $signed(i_x_flat[2*XW +: XW]);
  wire signed [XW-1:0] x_3 = $signed(i_x_flat[3*XW +: XW]);
  wire signed [XW-1:0] x_4 = $signed(i_x_flat[4*XW +: XW]);
  wire signed [XW-1:0] x_5 = $signed(i_x_flat[5*XW +: XW]);
  wire signed [XW-1:0] x_6 = $signed(i_x_flat[6*XW +: XW]);
  wire signed [XW-1:0] x_7 = $signed(i_x_flat[7*XW +: XW]);

  wire [1:0] w_r0_c0 = i_weight_flat[0 +: 2];
  wire signed [PW-1:0] s_r0_c0 = (w_r0_c0 == 2'b01) ? $signed({{(PW-XW){x_0[XW-1]}}, x_0}) : (w_r0_c0 == 2'b10) ? -($signed({{(PW-XW){x_0[XW-1]}}, x_0})) : '0;
  wire [1:0] w_r0_c1 = i_weight_flat[2 +: 2];
  wire signed [PW-1:0] s_r0_c1 = (w_r0_c1 == 2'b01) ? $signed({{(PW-XW){x_1[XW-1]}}, x_1}) : (w_r0_c1 == 2'b10) ? -($signed({{(PW-XW){x_1[XW-1]}}, x_1})) : '0;
  wire [1:0] w_r0_c2 = i_weight_flat[4 +: 2];
  wire signed [PW-1:0] s_r0_c2 = (w_r0_c2 == 2'b01) ? $signed({{(PW-XW){x_2[XW-1]}}, x_2}) : (w_r0_c2 == 2'b10) ? -($signed({{(PW-XW){x_2[XW-1]}}, x_2})) : '0;
  wire [1:0] w_r0_c3 = i_weight_flat[6 +: 2];
  wire signed [PW-1:0] s_r0_c3 = (w_r0_c3 == 2'b01) ? $signed({{(PW-XW){x_3[XW-1]}}, x_3}) : (w_r0_c3 == 2'b10) ? -($signed({{(PW-XW){x_3[XW-1]}}, x_3})) : '0;
  wire [1:0] w_r0_c4 = i_weight_flat[8 +: 2];
  wire signed [PW-1:0] s_r0_c4 = (w_r0_c4 == 2'b01) ? $signed({{(PW-XW){x_4[XW-1]}}, x_4}) : (w_r0_c4 == 2'b10) ? -($signed({{(PW-XW){x_4[XW-1]}}, x_4})) : '0;
  wire [1:0] w_r0_c5 = i_weight_flat[10 +: 2];
  wire signed [PW-1:0] s_r0_c5 = (w_r0_c5 == 2'b01) ? $signed({{(PW-XW){x_5[XW-1]}}, x_5}) : (w_r0_c5 == 2'b10) ? -($signed({{(PW-XW){x_5[XW-1]}}, x_5})) : '0;
  wire [1:0] w_r0_c6 = i_weight_flat[12 +: 2];
  wire signed [PW-1:0] s_r0_c6 = (w_r0_c6 == 2'b01) ? $signed({{(PW-XW){x_6[XW-1]}}, x_6}) : (w_r0_c6 == 2'b10) ? -($signed({{(PW-XW){x_6[XW-1]}}, x_6})) : '0;
  wire [1:0] w_r0_c7 = i_weight_flat[14 +: 2];
  wire signed [PW-1:0] s_r0_c7 = (w_r0_c7 == 2'b01) ? $signed({{(PW-XW){x_7[XW-1]}}, x_7}) : (w_r0_c7 == 2'b10) ? -($signed({{(PW-XW){x_7[XW-1]}}, x_7})) : '0;
  wire signed [PW-1:0] scalar_sum_r0_l0_0 = $signed(s_r0_c0) + $signed(s_r0_c1);
  wire signed [PW-1:0] scalar_sum_r0_l0_1 = $signed(s_r0_c2) + $signed(s_r0_c3);
  wire signed [PW-1:0] scalar_sum_r0_l0_2 = $signed(s_r0_c4) + $signed(s_r0_c5);
  wire signed [PW-1:0] scalar_sum_r0_l0_3 = $signed(s_r0_c6) + $signed(s_r0_c7);
  wire signed [PW-1:0] scalar_sum_r0_l1_0 = $signed(scalar_sum_r0_l0_0) + $signed(scalar_sum_r0_l0_1);
  wire signed [PW-1:0] scalar_sum_r0_l1_1 = $signed(scalar_sum_r0_l0_2) + $signed(scalar_sum_r0_l0_3);
  wire signed [PW-1:0] scalar_sum_r0_l2_0 = $signed(scalar_sum_r0_l1_0) + $signed(scalar_sum_r0_l1_1);
  assign o_partial_flat[0*PW +: PW] = $unsigned(scalar_sum_r0_l2_0);

  wire [1:0] w_r1_c0 = i_weight_flat[16 +: 2];
  wire signed [PW-1:0] s_r1_c0 = (w_r1_c0 == 2'b01) ? $signed({{(PW-XW){x_0[XW-1]}}, x_0}) : (w_r1_c0 == 2'b10) ? -($signed({{(PW-XW){x_0[XW-1]}}, x_0})) : '0;
  wire [1:0] w_r1_c1 = i_weight_flat[18 +: 2];
  wire signed [PW-1:0] s_r1_c1 = (w_r1_c1 == 2'b01) ? $signed({{(PW-XW){x_1[XW-1]}}, x_1}) : (w_r1_c1 == 2'b10) ? -($signed({{(PW-XW){x_1[XW-1]}}, x_1})) : '0;
  wire [1:0] w_r1_c2 = i_weight_flat[20 +: 2];
  wire signed [PW-1:0] s_r1_c2 = (w_r1_c2 == 2'b01) ? $signed({{(PW-XW){x_2[XW-1]}}, x_2}) : (w_r1_c2 == 2'b10) ? -($signed({{(PW-XW){x_2[XW-1]}}, x_2})) : '0;
  wire [1:0] w_r1_c3 = i_weight_flat[22 +: 2];
  wire signed [PW-1:0] s_r1_c3 = (w_r1_c3 == 2'b01) ? $signed({{(PW-XW){x_3[XW-1]}}, x_3}) : (w_r1_c3 == 2'b10) ? -($signed({{(PW-XW){x_3[XW-1]}}, x_3})) : '0;
  wire [1:0] w_r1_c4 = i_weight_flat[24 +: 2];
  wire signed [PW-1:0] s_r1_c4 = (w_r1_c4 == 2'b01) ? $signed({{(PW-XW){x_4[XW-1]}}, x_4}) : (w_r1_c4 == 2'b10) ? -($signed({{(PW-XW){x_4[XW-1]}}, x_4})) : '0;
  wire [1:0] w_r1_c5 = i_weight_flat[26 +: 2];
  wire signed [PW-1:0] s_r1_c5 = (w_r1_c5 == 2'b01) ? $signed({{(PW-XW){x_5[XW-1]}}, x_5}) : (w_r1_c5 == 2'b10) ? -($signed({{(PW-XW){x_5[XW-1]}}, x_5})) : '0;
  wire [1:0] w_r1_c6 = i_weight_flat[28 +: 2];
  wire signed [PW-1:0] s_r1_c6 = (w_r1_c6 == 2'b01) ? $signed({{(PW-XW){x_6[XW-1]}}, x_6}) : (w_r1_c6 == 2'b10) ? -($signed({{(PW-XW){x_6[XW-1]}}, x_6})) : '0;
  wire [1:0] w_r1_c7 = i_weight_flat[30 +: 2];
  wire signed [PW-1:0] s_r1_c7 = (w_r1_c7 == 2'b01) ? $signed({{(PW-XW){x_7[XW-1]}}, x_7}) : (w_r1_c7 == 2'b10) ? -($signed({{(PW-XW){x_7[XW-1]}}, x_7})) : '0;
  wire signed [PW-1:0] scalar_sum_r1_l0_0 = $signed(s_r1_c0) + $signed(s_r1_c1);
  wire signed [PW-1:0] scalar_sum_r1_l0_1 = $signed(s_r1_c2) + $signed(s_r1_c3);
  wire signed [PW-1:0] scalar_sum_r1_l0_2 = $signed(s_r1_c4) + $signed(s_r1_c5);
  wire signed [PW-1:0] scalar_sum_r1_l0_3 = $signed(s_r1_c6) + $signed(s_r1_c7);
  wire signed [PW-1:0] scalar_sum_r1_l1_0 = $signed(scalar_sum_r1_l0_0) + $signed(scalar_sum_r1_l0_1);
  wire signed [PW-1:0] scalar_sum_r1_l1_1 = $signed(scalar_sum_r1_l0_2) + $signed(scalar_sum_r1_l0_3);
  wire signed [PW-1:0] scalar_sum_r1_l2_0 = $signed(scalar_sum_r1_l1_0) + $signed(scalar_sum_r1_l1_1);
  assign o_partial_flat[1*PW +: PW] = $unsigned(scalar_sum_r1_l2_0);

  wire [1:0] w_r2_c0 = i_weight_flat[32 +: 2];
  wire signed [PW-1:0] s_r2_c0 = (w_r2_c0 == 2'b01) ? $signed({{(PW-XW){x_0[XW-1]}}, x_0}) : (w_r2_c0 == 2'b10) ? -($signed({{(PW-XW){x_0[XW-1]}}, x_0})) : '0;
  wire [1:0] w_r2_c1 = i_weight_flat[34 +: 2];
  wire signed [PW-1:0] s_r2_c1 = (w_r2_c1 == 2'b01) ? $signed({{(PW-XW){x_1[XW-1]}}, x_1}) : (w_r2_c1 == 2'b10) ? -($signed({{(PW-XW){x_1[XW-1]}}, x_1})) : '0;
  wire [1:0] w_r2_c2 = i_weight_flat[36 +: 2];
  wire signed [PW-1:0] s_r2_c2 = (w_r2_c2 == 2'b01) ? $signed({{(PW-XW){x_2[XW-1]}}, x_2}) : (w_r2_c2 == 2'b10) ? -($signed({{(PW-XW){x_2[XW-1]}}, x_2})) : '0;
  wire [1:0] w_r2_c3 = i_weight_flat[38 +: 2];
  wire signed [PW-1:0] s_r2_c3 = (w_r2_c3 == 2'b01) ? $signed({{(PW-XW){x_3[XW-1]}}, x_3}) : (w_r2_c3 == 2'b10) ? -($signed({{(PW-XW){x_3[XW-1]}}, x_3})) : '0;
  wire [1:0] w_r2_c4 = i_weight_flat[40 +: 2];
  wire signed [PW-1:0] s_r2_c4 = (w_r2_c4 == 2'b01) ? $signed({{(PW-XW){x_4[XW-1]}}, x_4}) : (w_r2_c4 == 2'b10) ? -($signed({{(PW-XW){x_4[XW-1]}}, x_4})) : '0;
  wire [1:0] w_r2_c5 = i_weight_flat[42 +: 2];
  wire signed [PW-1:0] s_r2_c5 = (w_r2_c5 == 2'b01) ? $signed({{(PW-XW){x_5[XW-1]}}, x_5}) : (w_r2_c5 == 2'b10) ? -($signed({{(PW-XW){x_5[XW-1]}}, x_5})) : '0;
  wire [1:0] w_r2_c6 = i_weight_flat[44 +: 2];
  wire signed [PW-1:0] s_r2_c6 = (w_r2_c6 == 2'b01) ? $signed({{(PW-XW){x_6[XW-1]}}, x_6}) : (w_r2_c6 == 2'b10) ? -($signed({{(PW-XW){x_6[XW-1]}}, x_6})) : '0;
  wire [1:0] w_r2_c7 = i_weight_flat[46 +: 2];
  wire signed [PW-1:0] s_r2_c7 = (w_r2_c7 == 2'b01) ? $signed({{(PW-XW){x_7[XW-1]}}, x_7}) : (w_r2_c7 == 2'b10) ? -($signed({{(PW-XW){x_7[XW-1]}}, x_7})) : '0;
  wire signed [PW-1:0] scalar_sum_r2_l0_0 = $signed(s_r2_c0) + $signed(s_r2_c1);
  wire signed [PW-1:0] scalar_sum_r2_l0_1 = $signed(s_r2_c2) + $signed(s_r2_c3);
  wire signed [PW-1:0] scalar_sum_r2_l0_2 = $signed(s_r2_c4) + $signed(s_r2_c5);
  wire signed [PW-1:0] scalar_sum_r2_l0_3 = $signed(s_r2_c6) + $signed(s_r2_c7);
  wire signed [PW-1:0] scalar_sum_r2_l1_0 = $signed(scalar_sum_r2_l0_0) + $signed(scalar_sum_r2_l0_1);
  wire signed [PW-1:0] scalar_sum_r2_l1_1 = $signed(scalar_sum_r2_l0_2) + $signed(scalar_sum_r2_l0_3);
  wire signed [PW-1:0] scalar_sum_r2_l2_0 = $signed(scalar_sum_r2_l1_0) + $signed(scalar_sum_r2_l1_1);
  assign o_partial_flat[2*PW +: PW] = $unsigned(scalar_sum_r2_l2_0);

  wire [1:0] w_r3_c0 = i_weight_flat[48 +: 2];
  wire signed [PW-1:0] s_r3_c0 = (w_r3_c0 == 2'b01) ? $signed({{(PW-XW){x_0[XW-1]}}, x_0}) : (w_r3_c0 == 2'b10) ? -($signed({{(PW-XW){x_0[XW-1]}}, x_0})) : '0;
  wire [1:0] w_r3_c1 = i_weight_flat[50 +: 2];
  wire signed [PW-1:0] s_r3_c1 = (w_r3_c1 == 2'b01) ? $signed({{(PW-XW){x_1[XW-1]}}, x_1}) : (w_r3_c1 == 2'b10) ? -($signed({{(PW-XW){x_1[XW-1]}}, x_1})) : '0;
  wire [1:0] w_r3_c2 = i_weight_flat[52 +: 2];
  wire signed [PW-1:0] s_r3_c2 = (w_r3_c2 == 2'b01) ? $signed({{(PW-XW){x_2[XW-1]}}, x_2}) : (w_r3_c2 == 2'b10) ? -($signed({{(PW-XW){x_2[XW-1]}}, x_2})) : '0;
  wire [1:0] w_r3_c3 = i_weight_flat[54 +: 2];
  wire signed [PW-1:0] s_r3_c3 = (w_r3_c3 == 2'b01) ? $signed({{(PW-XW){x_3[XW-1]}}, x_3}) : (w_r3_c3 == 2'b10) ? -($signed({{(PW-XW){x_3[XW-1]}}, x_3})) : '0;
  wire [1:0] w_r3_c4 = i_weight_flat[56 +: 2];
  wire signed [PW-1:0] s_r3_c4 = (w_r3_c4 == 2'b01) ? $signed({{(PW-XW){x_4[XW-1]}}, x_4}) : (w_r3_c4 == 2'b10) ? -($signed({{(PW-XW){x_4[XW-1]}}, x_4})) : '0;
  wire [1:0] w_r3_c5 = i_weight_flat[58 +: 2];
  wire signed [PW-1:0] s_r3_c5 = (w_r3_c5 == 2'b01) ? $signed({{(PW-XW){x_5[XW-1]}}, x_5}) : (w_r3_c5 == 2'b10) ? -($signed({{(PW-XW){x_5[XW-1]}}, x_5})) : '0;
  wire [1:0] w_r3_c6 = i_weight_flat[60 +: 2];
  wire signed [PW-1:0] s_r3_c6 = (w_r3_c6 == 2'b01) ? $signed({{(PW-XW){x_6[XW-1]}}, x_6}) : (w_r3_c6 == 2'b10) ? -($signed({{(PW-XW){x_6[XW-1]}}, x_6})) : '0;
  wire [1:0] w_r3_c7 = i_weight_flat[62 +: 2];
  wire signed [PW-1:0] s_r3_c7 = (w_r3_c7 == 2'b01) ? $signed({{(PW-XW){x_7[XW-1]}}, x_7}) : (w_r3_c7 == 2'b10) ? -($signed({{(PW-XW){x_7[XW-1]}}, x_7})) : '0;
  wire signed [PW-1:0] scalar_sum_r3_l0_0 = $signed(s_r3_c0) + $signed(s_r3_c1);
  wire signed [PW-1:0] scalar_sum_r3_l0_1 = $signed(s_r3_c2) + $signed(s_r3_c3);
  wire signed [PW-1:0] scalar_sum_r3_l0_2 = $signed(s_r3_c4) + $signed(s_r3_c5);
  wire signed [PW-1:0] scalar_sum_r3_l0_3 = $signed(s_r3_c6) + $signed(s_r3_c7);
  wire signed [PW-1:0] scalar_sum_r3_l1_0 = $signed(scalar_sum_r3_l0_0) + $signed(scalar_sum_r3_l0_1);
  wire signed [PW-1:0] scalar_sum_r3_l1_1 = $signed(scalar_sum_r3_l0_2) + $signed(scalar_sum_r3_l0_3);
  wire signed [PW-1:0] scalar_sum_r3_l2_0 = $signed(scalar_sum_r3_l1_0) + $signed(scalar_sum_r3_l1_1);
  assign o_partial_flat[3*PW +: PW] = $unsigned(scalar_sum_r3_l2_0);

  wire [1:0] w_r4_c0 = i_weight_flat[64 +: 2];
  wire signed [PW-1:0] s_r4_c0 = (w_r4_c0 == 2'b01) ? $signed({{(PW-XW){x_0[XW-1]}}, x_0}) : (w_r4_c0 == 2'b10) ? -($signed({{(PW-XW){x_0[XW-1]}}, x_0})) : '0;
  wire [1:0] w_r4_c1 = i_weight_flat[66 +: 2];
  wire signed [PW-1:0] s_r4_c1 = (w_r4_c1 == 2'b01) ? $signed({{(PW-XW){x_1[XW-1]}}, x_1}) : (w_r4_c1 == 2'b10) ? -($signed({{(PW-XW){x_1[XW-1]}}, x_1})) : '0;
  wire [1:0] w_r4_c2 = i_weight_flat[68 +: 2];
  wire signed [PW-1:0] s_r4_c2 = (w_r4_c2 == 2'b01) ? $signed({{(PW-XW){x_2[XW-1]}}, x_2}) : (w_r4_c2 == 2'b10) ? -($signed({{(PW-XW){x_2[XW-1]}}, x_2})) : '0;
  wire [1:0] w_r4_c3 = i_weight_flat[70 +: 2];
  wire signed [PW-1:0] s_r4_c3 = (w_r4_c3 == 2'b01) ? $signed({{(PW-XW){x_3[XW-1]}}, x_3}) : (w_r4_c3 == 2'b10) ? -($signed({{(PW-XW){x_3[XW-1]}}, x_3})) : '0;
  wire [1:0] w_r4_c4 = i_weight_flat[72 +: 2];
  wire signed [PW-1:0] s_r4_c4 = (w_r4_c4 == 2'b01) ? $signed({{(PW-XW){x_4[XW-1]}}, x_4}) : (w_r4_c4 == 2'b10) ? -($signed({{(PW-XW){x_4[XW-1]}}, x_4})) : '0;
  wire [1:0] w_r4_c5 = i_weight_flat[74 +: 2];
  wire signed [PW-1:0] s_r4_c5 = (w_r4_c5 == 2'b01) ? $signed({{(PW-XW){x_5[XW-1]}}, x_5}) : (w_r4_c5 == 2'b10) ? -($signed({{(PW-XW){x_5[XW-1]}}, x_5})) : '0;
  wire [1:0] w_r4_c6 = i_weight_flat[76 +: 2];
  wire signed [PW-1:0] s_r4_c6 = (w_r4_c6 == 2'b01) ? $signed({{(PW-XW){x_6[XW-1]}}, x_6}) : (w_r4_c6 == 2'b10) ? -($signed({{(PW-XW){x_6[XW-1]}}, x_6})) : '0;
  wire [1:0] w_r4_c7 = i_weight_flat[78 +: 2];
  wire signed [PW-1:0] s_r4_c7 = (w_r4_c7 == 2'b01) ? $signed({{(PW-XW){x_7[XW-1]}}, x_7}) : (w_r4_c7 == 2'b10) ? -($signed({{(PW-XW){x_7[XW-1]}}, x_7})) : '0;
  wire signed [PW-1:0] scalar_sum_r4_l0_0 = $signed(s_r4_c0) + $signed(s_r4_c1);
  wire signed [PW-1:0] scalar_sum_r4_l0_1 = $signed(s_r4_c2) + $signed(s_r4_c3);
  wire signed [PW-1:0] scalar_sum_r4_l0_2 = $signed(s_r4_c4) + $signed(s_r4_c5);
  wire signed [PW-1:0] scalar_sum_r4_l0_3 = $signed(s_r4_c6) + $signed(s_r4_c7);
  wire signed [PW-1:0] scalar_sum_r4_l1_0 = $signed(scalar_sum_r4_l0_0) + $signed(scalar_sum_r4_l0_1);
  wire signed [PW-1:0] scalar_sum_r4_l1_1 = $signed(scalar_sum_r4_l0_2) + $signed(scalar_sum_r4_l0_3);
  wire signed [PW-1:0] scalar_sum_r4_l2_0 = $signed(scalar_sum_r4_l1_0) + $signed(scalar_sum_r4_l1_1);
  assign o_partial_flat[4*PW +: PW] = $unsigned(scalar_sum_r4_l2_0);

  wire [1:0] w_r5_c0 = i_weight_flat[80 +: 2];
  wire signed [PW-1:0] s_r5_c0 = (w_r5_c0 == 2'b01) ? $signed({{(PW-XW){x_0[XW-1]}}, x_0}) : (w_r5_c0 == 2'b10) ? -($signed({{(PW-XW){x_0[XW-1]}}, x_0})) : '0;
  wire [1:0] w_r5_c1 = i_weight_flat[82 +: 2];
  wire signed [PW-1:0] s_r5_c1 = (w_r5_c1 == 2'b01) ? $signed({{(PW-XW){x_1[XW-1]}}, x_1}) : (w_r5_c1 == 2'b10) ? -($signed({{(PW-XW){x_1[XW-1]}}, x_1})) : '0;
  wire [1:0] w_r5_c2 = i_weight_flat[84 +: 2];
  wire signed [PW-1:0] s_r5_c2 = (w_r5_c2 == 2'b01) ? $signed({{(PW-XW){x_2[XW-1]}}, x_2}) : (w_r5_c2 == 2'b10) ? -($signed({{(PW-XW){x_2[XW-1]}}, x_2})) : '0;
  wire [1:0] w_r5_c3 = i_weight_flat[86 +: 2];
  wire signed [PW-1:0] s_r5_c3 = (w_r5_c3 == 2'b01) ? $signed({{(PW-XW){x_3[XW-1]}}, x_3}) : (w_r5_c3 == 2'b10) ? -($signed({{(PW-XW){x_3[XW-1]}}, x_3})) : '0;
  wire [1:0] w_r5_c4 = i_weight_flat[88 +: 2];
  wire signed [PW-1:0] s_r5_c4 = (w_r5_c4 == 2'b01) ? $signed({{(PW-XW){x_4[XW-1]}}, x_4}) : (w_r5_c4 == 2'b10) ? -($signed({{(PW-XW){x_4[XW-1]}}, x_4})) : '0;
  wire [1:0] w_r5_c5 = i_weight_flat[90 +: 2];
  wire signed [PW-1:0] s_r5_c5 = (w_r5_c5 == 2'b01) ? $signed({{(PW-XW){x_5[XW-1]}}, x_5}) : (w_r5_c5 == 2'b10) ? -($signed({{(PW-XW){x_5[XW-1]}}, x_5})) : '0;
  wire [1:0] w_r5_c6 = i_weight_flat[92 +: 2];
  wire signed [PW-1:0] s_r5_c6 = (w_r5_c6 == 2'b01) ? $signed({{(PW-XW){x_6[XW-1]}}, x_6}) : (w_r5_c6 == 2'b10) ? -($signed({{(PW-XW){x_6[XW-1]}}, x_6})) : '0;
  wire [1:0] w_r5_c7 = i_weight_flat[94 +: 2];
  wire signed [PW-1:0] s_r5_c7 = (w_r5_c7 == 2'b01) ? $signed({{(PW-XW){x_7[XW-1]}}, x_7}) : (w_r5_c7 == 2'b10) ? -($signed({{(PW-XW){x_7[XW-1]}}, x_7})) : '0;
  wire signed [PW-1:0] scalar_sum_r5_l0_0 = $signed(s_r5_c0) + $signed(s_r5_c1);
  wire signed [PW-1:0] scalar_sum_r5_l0_1 = $signed(s_r5_c2) + $signed(s_r5_c3);
  wire signed [PW-1:0] scalar_sum_r5_l0_2 = $signed(s_r5_c4) + $signed(s_r5_c5);
  wire signed [PW-1:0] scalar_sum_r5_l0_3 = $signed(s_r5_c6) + $signed(s_r5_c7);
  wire signed [PW-1:0] scalar_sum_r5_l1_0 = $signed(scalar_sum_r5_l0_0) + $signed(scalar_sum_r5_l0_1);
  wire signed [PW-1:0] scalar_sum_r5_l1_1 = $signed(scalar_sum_r5_l0_2) + $signed(scalar_sum_r5_l0_3);
  wire signed [PW-1:0] scalar_sum_r5_l2_0 = $signed(scalar_sum_r5_l1_0) + $signed(scalar_sum_r5_l1_1);
  assign o_partial_flat[5*PW +: PW] = $unsigned(scalar_sum_r5_l2_0);

  wire [1:0] w_r6_c0 = i_weight_flat[96 +: 2];
  wire signed [PW-1:0] s_r6_c0 = (w_r6_c0 == 2'b01) ? $signed({{(PW-XW){x_0[XW-1]}}, x_0}) : (w_r6_c0 == 2'b10) ? -($signed({{(PW-XW){x_0[XW-1]}}, x_0})) : '0;
  wire [1:0] w_r6_c1 = i_weight_flat[98 +: 2];
  wire signed [PW-1:0] s_r6_c1 = (w_r6_c1 == 2'b01) ? $signed({{(PW-XW){x_1[XW-1]}}, x_1}) : (w_r6_c1 == 2'b10) ? -($signed({{(PW-XW){x_1[XW-1]}}, x_1})) : '0;
  wire [1:0] w_r6_c2 = i_weight_flat[100 +: 2];
  wire signed [PW-1:0] s_r6_c2 = (w_r6_c2 == 2'b01) ? $signed({{(PW-XW){x_2[XW-1]}}, x_2}) : (w_r6_c2 == 2'b10) ? -($signed({{(PW-XW){x_2[XW-1]}}, x_2})) : '0;
  wire [1:0] w_r6_c3 = i_weight_flat[102 +: 2];
  wire signed [PW-1:0] s_r6_c3 = (w_r6_c3 == 2'b01) ? $signed({{(PW-XW){x_3[XW-1]}}, x_3}) : (w_r6_c3 == 2'b10) ? -($signed({{(PW-XW){x_3[XW-1]}}, x_3})) : '0;
  wire [1:0] w_r6_c4 = i_weight_flat[104 +: 2];
  wire signed [PW-1:0] s_r6_c4 = (w_r6_c4 == 2'b01) ? $signed({{(PW-XW){x_4[XW-1]}}, x_4}) : (w_r6_c4 == 2'b10) ? -($signed({{(PW-XW){x_4[XW-1]}}, x_4})) : '0;
  wire [1:0] w_r6_c5 = i_weight_flat[106 +: 2];
  wire signed [PW-1:0] s_r6_c5 = (w_r6_c5 == 2'b01) ? $signed({{(PW-XW){x_5[XW-1]}}, x_5}) : (w_r6_c5 == 2'b10) ? -($signed({{(PW-XW){x_5[XW-1]}}, x_5})) : '0;
  wire [1:0] w_r6_c6 = i_weight_flat[108 +: 2];
  wire signed [PW-1:0] s_r6_c6 = (w_r6_c6 == 2'b01) ? $signed({{(PW-XW){x_6[XW-1]}}, x_6}) : (w_r6_c6 == 2'b10) ? -($signed({{(PW-XW){x_6[XW-1]}}, x_6})) : '0;
  wire [1:0] w_r6_c7 = i_weight_flat[110 +: 2];
  wire signed [PW-1:0] s_r6_c7 = (w_r6_c7 == 2'b01) ? $signed({{(PW-XW){x_7[XW-1]}}, x_7}) : (w_r6_c7 == 2'b10) ? -($signed({{(PW-XW){x_7[XW-1]}}, x_7})) : '0;
  wire signed [PW-1:0] scalar_sum_r6_l0_0 = $signed(s_r6_c0) + $signed(s_r6_c1);
  wire signed [PW-1:0] scalar_sum_r6_l0_1 = $signed(s_r6_c2) + $signed(s_r6_c3);
  wire signed [PW-1:0] scalar_sum_r6_l0_2 = $signed(s_r6_c4) + $signed(s_r6_c5);
  wire signed [PW-1:0] scalar_sum_r6_l0_3 = $signed(s_r6_c6) + $signed(s_r6_c7);
  wire signed [PW-1:0] scalar_sum_r6_l1_0 = $signed(scalar_sum_r6_l0_0) + $signed(scalar_sum_r6_l0_1);
  wire signed [PW-1:0] scalar_sum_r6_l1_1 = $signed(scalar_sum_r6_l0_2) + $signed(scalar_sum_r6_l0_3);
  wire signed [PW-1:0] scalar_sum_r6_l2_0 = $signed(scalar_sum_r6_l1_0) + $signed(scalar_sum_r6_l1_1);
  assign o_partial_flat[6*PW +: PW] = $unsigned(scalar_sum_r6_l2_0);

  wire [1:0] w_r7_c0 = i_weight_flat[112 +: 2];
  wire signed [PW-1:0] s_r7_c0 = (w_r7_c0 == 2'b01) ? $signed({{(PW-XW){x_0[XW-1]}}, x_0}) : (w_r7_c0 == 2'b10) ? -($signed({{(PW-XW){x_0[XW-1]}}, x_0})) : '0;
  wire [1:0] w_r7_c1 = i_weight_flat[114 +: 2];
  wire signed [PW-1:0] s_r7_c1 = (w_r7_c1 == 2'b01) ? $signed({{(PW-XW){x_1[XW-1]}}, x_1}) : (w_r7_c1 == 2'b10) ? -($signed({{(PW-XW){x_1[XW-1]}}, x_1})) : '0;
  wire [1:0] w_r7_c2 = i_weight_flat[116 +: 2];
  wire signed [PW-1:0] s_r7_c2 = (w_r7_c2 == 2'b01) ? $signed({{(PW-XW){x_2[XW-1]}}, x_2}) : (w_r7_c2 == 2'b10) ? -($signed({{(PW-XW){x_2[XW-1]}}, x_2})) : '0;
  wire [1:0] w_r7_c3 = i_weight_flat[118 +: 2];
  wire signed [PW-1:0] s_r7_c3 = (w_r7_c3 == 2'b01) ? $signed({{(PW-XW){x_3[XW-1]}}, x_3}) : (w_r7_c3 == 2'b10) ? -($signed({{(PW-XW){x_3[XW-1]}}, x_3})) : '0;
  wire [1:0] w_r7_c4 = i_weight_flat[120 +: 2];
  wire signed [PW-1:0] s_r7_c4 = (w_r7_c4 == 2'b01) ? $signed({{(PW-XW){x_4[XW-1]}}, x_4}) : (w_r7_c4 == 2'b10) ? -($signed({{(PW-XW){x_4[XW-1]}}, x_4})) : '0;
  wire [1:0] w_r7_c5 = i_weight_flat[122 +: 2];
  wire signed [PW-1:0] s_r7_c5 = (w_r7_c5 == 2'b01) ? $signed({{(PW-XW){x_5[XW-1]}}, x_5}) : (w_r7_c5 == 2'b10) ? -($signed({{(PW-XW){x_5[XW-1]}}, x_5})) : '0;
  wire [1:0] w_r7_c6 = i_weight_flat[124 +: 2];
  wire signed [PW-1:0] s_r7_c6 = (w_r7_c6 == 2'b01) ? $signed({{(PW-XW){x_6[XW-1]}}, x_6}) : (w_r7_c6 == 2'b10) ? -($signed({{(PW-XW){x_6[XW-1]}}, x_6})) : '0;
  wire [1:0] w_r7_c7 = i_weight_flat[126 +: 2];
  wire signed [PW-1:0] s_r7_c7 = (w_r7_c7 == 2'b01) ? $signed({{(PW-XW){x_7[XW-1]}}, x_7}) : (w_r7_c7 == 2'b10) ? -($signed({{(PW-XW){x_7[XW-1]}}, x_7})) : '0;
  wire signed [PW-1:0] scalar_sum_r7_l0_0 = $signed(s_r7_c0) + $signed(s_r7_c1);
  wire signed [PW-1:0] scalar_sum_r7_l0_1 = $signed(s_r7_c2) + $signed(s_r7_c3);
  wire signed [PW-1:0] scalar_sum_r7_l0_2 = $signed(s_r7_c4) + $signed(s_r7_c5);
  wire signed [PW-1:0] scalar_sum_r7_l0_3 = $signed(s_r7_c6) + $signed(s_r7_c7);
  wire signed [PW-1:0] scalar_sum_r7_l1_0 = $signed(scalar_sum_r7_l0_0) + $signed(scalar_sum_r7_l0_1);
  wire signed [PW-1:0] scalar_sum_r7_l1_1 = $signed(scalar_sum_r7_l0_2) + $signed(scalar_sum_r7_l0_3);
  wire signed [PW-1:0] scalar_sum_r7_l2_0 = $signed(scalar_sum_r7_l1_0) + $signed(scalar_sum_r7_l1_1);
  assign o_partial_flat[7*PW +: PW] = $unsigned(scalar_sum_r7_l2_0);

endmodule
`default_nettype wire
