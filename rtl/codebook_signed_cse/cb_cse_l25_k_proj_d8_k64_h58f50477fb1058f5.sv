`timescale 1ns/1ps
`default_nettype none
// method=cb_signed_cse
// codebook_sha256_16=58f50477fb1058f5
module cb_cse_l25_k_proj_d8_k64_h58f50477fb1058f5 #(
    parameter integer XW = 8,
    parameter integer PW = 12
) (
    input  wire signed [8*XW-1:0] i_x_flat,
    output wire signed [64*PW-1:0] o_partial_flat
);

  wire signed [XW-1:0] x_0 = $signed(i_x_flat[0*XW +: XW]);
  wire signed [XW-1:0] x_1 = $signed(i_x_flat[1*XW +: XW]);
  wire signed [XW-1:0] x_2 = $signed(i_x_flat[2*XW +: XW]);
  wire signed [XW-1:0] x_3 = $signed(i_x_flat[3*XW +: XW]);
  wire signed [XW-1:0] x_4 = $signed(i_x_flat[4*XW +: XW]);
  wire signed [XW-1:0] x_5 = $signed(i_x_flat[5*XW +: XW]);
  wire signed [XW-1:0] x_6 = $signed(i_x_flat[6*XW +: XW]);
  wire signed [XW-1:0] x_7 = $signed(i_x_flat[7*XW +: XW]);

  wire signed [8:0] z_0 = $signed({x_1[XW-1], x_1}) - $signed({x_5[XW-1], x_5});
  wire signed [8:0] z_1 = $signed({x_4[XW-1], x_4}) + $signed({x_6[XW-1], x_6});
  wire signed [8:0] z_2 = $signed({x_0[XW-1], x_0}) - $signed({x_1[XW-1], x_1});
  wire signed [8:0] z_3 = $signed({x_1[XW-1], x_1}) - $signed({x_2[XW-1], x_2});
  wire signed [8:0] z_4 = $signed({x_2[XW-1], x_2}) + $signed({x_3[XW-1], x_3});
  wire signed [8:0] z_5 = $signed({x_2[XW-1], x_2}) + $signed({x_4[XW-1], x_4});
  wire signed [8:0] z_6 = $signed({x_2[XW-1], x_2}) + $signed({x_7[XW-1], x_7});
  wire signed [8:0] z_7 = $signed({x_3[XW-1], x_3}) + $signed({x_6[XW-1], x_6});
  wire signed [8:0] z_8 = $signed({x_4[XW-1], x_4}) + $signed({x_7[XW-1], x_7});
  wire signed [8:0] z_9 = $signed({x_3[XW-1], x_3}) + $signed({x_4[XW-1], x_4});
  wire signed [8:0] z_10 = $signed({x_0[XW-1], x_0}) - $signed({x_3[XW-1], x_3});
  wire signed [8:0] z_11 = $signed({x_2[XW-1], x_2}) + $signed({x_5[XW-1], x_5});
  wire signed [8:0] z_12 = $signed({x_0[XW-1], x_0}) + $signed({x_4[XW-1], x_4});
  wire signed [8:0] z_13 = $signed({x_3[XW-1], x_3}) + $signed({x_7[XW-1], x_7});
  wire signed [8:0] z_14 = $signed({x_0[XW-1], x_0}) + $signed({x_6[XW-1], x_6});
  wire signed [8:0] z_15 = $signed({x_5[XW-1], x_5}) + $signed({x_6[XW-1], x_6});
  wire signed [8:0] z_16 = $signed({x_0[XW-1], x_0}) + $signed({x_1[XW-1], x_1});
  wire signed [8:0] z_17 = $signed({x_0[XW-1], x_0}) - $signed({x_2[XW-1], x_2});
  wire signed [8:0] z_18 = $signed({x_5[XW-1], x_5}) - $signed({x_7[XW-1], x_7});
  wire signed [8:0] z_19 = $signed({x_0[XW-1], x_0}) - $signed({x_4[XW-1], x_4});
  wire signed [8:0] z_20 = $signed({x_6[XW-1], x_6}) + $signed({x_7[XW-1], x_7});
  wire signed [8:0] z_21 = $signed({x_0[XW-1], x_0}) - $signed({x_7[XW-1], x_7});
  wire signed [8:0] z_22 = $signed({x_3[XW-1], x_3}) - $signed({x_7[XW-1], x_7});
  wire signed [8:0] z_23 = $signed({x_5[XW-1], x_5}) - $signed({x_6[XW-1], x_6});
  wire signed [8:0] z_24 = $signed({x_5[XW-1], x_5}) + $signed({x_7[XW-1], x_7});

  wire signed [PW-1:0] c_sum_r0_zero = '0;
  assign o_partial_flat[0*PW +: PW] = $unsigned(c_sum_r0_zero);

  wire signed [PW-1:0] c_r1_c2 = -($signed({{(PW-XW){x_2[XW-1]}}, x_2}));
  assign o_partial_flat[1*PW +: PW] = $unsigned(c_r1_c2);

  wire signed [PW-1:0] c_r2_z4 = $signed({{(PW-9){z_4[9-1]}}, z_4});
  assign o_partial_flat[2*PW +: PW] = $unsigned(c_r2_z4);

  wire signed [PW-1:0] c_r3_z7 = -($signed({{(PW-9){z_7[9-1]}}, z_7}));
  wire signed [PW-1:0] c_r3_z12 = $signed({{(PW-9){z_12[9-1]}}, z_12});
  wire signed [PW-1:0] c_r3_c5 = -($signed({{(PW-XW){x_5[XW-1]}}, x_5}));
  wire signed [PW-1:0] c_sum_r3_l0_0 = $signed(c_r3_z7) + $signed(c_r3_z12);
  wire signed [PW-1:0] c_sum_r3_l1_0 = $signed(c_sum_r3_l0_0) + $signed(c_r3_c5);
  assign o_partial_flat[3*PW +: PW] = $unsigned(c_sum_r3_l1_0);

  wire signed [PW-1:0] c_r4_z10 = $signed({{(PW-9){z_10[9-1]}}, z_10});
  wire signed [PW-1:0] c_r4_c1 = $signed({{(PW-XW){x_1[XW-1]}}, x_1});
  wire signed [PW-1:0] c_r4_c5 = $signed({{(PW-XW){x_5[XW-1]}}, x_5});
  wire signed [PW-1:0] c_sum_r4_l0_0 = $signed(c_r4_z10) + $signed(c_r4_c1);
  wire signed [PW-1:0] c_sum_r4_l1_0 = $signed(c_sum_r4_l0_0) + $signed(c_r4_c5);
  assign o_partial_flat[4*PW +: PW] = $unsigned(c_sum_r4_l1_0);

  wire signed [PW-1:0] c_r5_z6 = -($signed({{(PW-9){z_6[9-1]}}, z_6}));
  wire signed [PW-1:0] c_r5_z23 = -($signed({{(PW-9){z_23[9-1]}}, z_23}));
  wire signed [PW-1:0] c_sum_r5_l0_0 = $signed(c_r5_z6) + $signed(c_r5_z23);
  assign o_partial_flat[5*PW +: PW] = $unsigned(c_sum_r5_l0_0);

  wire signed [PW-1:0] c_r6_z6 = $signed({{(PW-9){z_6[9-1]}}, z_6});
  wire signed [PW-1:0] c_r6_z10 = $signed({{(PW-9){z_10[9-1]}}, z_10});
  wire signed [PW-1:0] c_r6_c1 = $signed({{(PW-XW){x_1[XW-1]}}, x_1});
  wire signed [PW-1:0] c_sum_r6_l0_0 = $signed(c_r6_z6) + $signed(c_r6_z10);
  wire signed [PW-1:0] c_sum_r6_l1_0 = $signed(c_sum_r6_l0_0) + $signed(c_r6_c1);
  assign o_partial_flat[6*PW +: PW] = $unsigned(c_sum_r6_l1_0);

  wire signed [PW-1:0] c_r7_z3 = $signed({{(PW-9){z_3[9-1]}}, z_3});
  wire signed [PW-1:0] c_r7_z9 = $signed({{(PW-9){z_9[9-1]}}, z_9});
  wire signed [PW-1:0] c_r7_z18 = $signed({{(PW-9){z_18[9-1]}}, z_18});
  wire signed [PW-1:0] c_r7_c6 = -($signed({{(PW-XW){x_6[XW-1]}}, x_6}));
  wire signed [PW-1:0] c_sum_r7_l0_0 = $signed(c_r7_z3) + $signed(c_r7_z9);
  wire signed [PW-1:0] c_sum_r7_l0_1 = $signed(c_r7_z18) + $signed(c_r7_c6);
  wire signed [PW-1:0] c_sum_r7_l1_0 = $signed(c_sum_r7_l0_0) + $signed(c_sum_r7_l0_1);
  assign o_partial_flat[7*PW +: PW] = $unsigned(c_sum_r7_l1_0);

  wire signed [PW-1:0] c_r8_z3 = -($signed({{(PW-9){z_3[9-1]}}, z_3}));
  wire signed [PW-1:0] c_r8_c0 = -($signed({{(PW-XW){x_0[XW-1]}}, x_0}));
  wire signed [PW-1:0] c_r8_c5 = -($signed({{(PW-XW){x_5[XW-1]}}, x_5}));
  wire signed [PW-1:0] c_sum_r8_l0_0 = $signed(c_r8_z3) + $signed(c_r8_c0);
  wire signed [PW-1:0] c_sum_r8_l1_0 = $signed(c_sum_r8_l0_0) + $signed(c_r8_c5);
  assign o_partial_flat[8*PW +: PW] = $unsigned(c_sum_r8_l1_0);

  wire signed [PW-1:0] c_r9_z0 = $signed({{(PW-9){z_0[9-1]}}, z_0});
  wire signed [PW-1:0] c_r9_z14 = -($signed({{(PW-9){z_14[9-1]}}, z_14}));
  wire signed [PW-1:0] c_sum_r9_l0_0 = $signed(c_r9_z0) + $signed(c_r9_z14);
  assign o_partial_flat[9*PW +: PW] = $unsigned(c_sum_r9_l0_0);

  wire signed [PW-1:0] c_r10_z1 = -($signed({{(PW-9){z_1[9-1]}}, z_1}));
  wire signed [PW-1:0] c_r10_z13 = $signed({{(PW-9){z_13[9-1]}}, z_13});
  wire signed [PW-1:0] c_r10_z16 = $signed({{(PW-9){z_16[9-1]}}, z_16});
  wire signed [PW-1:0] c_sum_r10_l0_0 = $signed(c_r10_z1) + $signed(c_r10_z13);
  wire signed [PW-1:0] c_sum_r10_l1_0 = $signed(c_sum_r10_l0_0) + $signed(c_r10_z16);
  assign o_partial_flat[10*PW +: PW] = $unsigned(c_sum_r10_l1_0);

  wire signed [PW-1:0] c_r11_z10 = -($signed({{(PW-9){z_10[9-1]}}, z_10}));
  wire signed [PW-1:0] c_r11_z11 = -($signed({{(PW-9){z_11[9-1]}}, z_11}));
  wire signed [PW-1:0] c_r11_c7 = $signed({{(PW-XW){x_7[XW-1]}}, x_7});
  wire signed [PW-1:0] c_sum_r11_l0_0 = $signed(c_r11_z10) + $signed(c_r11_z11);
  wire signed [PW-1:0] c_sum_r11_l1_0 = $signed(c_sum_r11_l0_0) + $signed(c_r11_c7);
  assign o_partial_flat[11*PW +: PW] = $unsigned(c_sum_r11_l1_0);

  wire signed [PW-1:0] c_r12_z0 = $signed({{(PW-9){z_0[9-1]}}, z_0});
  wire signed [PW-1:0] c_r12_z7 = $signed({{(PW-9){z_7[9-1]}}, z_7});
  wire signed [PW-1:0] c_r12_c4 = -($signed({{(PW-XW){x_4[XW-1]}}, x_4}));
  wire signed [PW-1:0] c_sum_r12_l0_0 = $signed(c_r12_z0) + $signed(c_r12_z7);
  wire signed [PW-1:0] c_sum_r12_l1_0 = $signed(c_sum_r12_l0_0) + $signed(c_r12_c4);
  assign o_partial_flat[12*PW +: PW] = $unsigned(c_sum_r12_l1_0);

  wire signed [PW-1:0] c_r13_z0 = $signed({{(PW-9){z_0[9-1]}}, z_0});
  wire signed [PW-1:0] c_r13_z19 = -($signed({{(PW-9){z_19[9-1]}}, z_19}));
  wire signed [PW-1:0] c_r13_c2 = -($signed({{(PW-XW){x_2[XW-1]}}, x_2}));
  wire signed [PW-1:0] c_sum_r13_l0_0 = $signed(c_r13_z0) + $signed(c_r13_z19);
  wire signed [PW-1:0] c_sum_r13_l1_0 = $signed(c_sum_r13_l0_0) + $signed(c_r13_c2);
  assign o_partial_flat[13*PW +: PW] = $unsigned(c_sum_r13_l1_0);

  wire signed [PW-1:0] c_r14_z1 = $signed({{(PW-9){z_1[9-1]}}, z_1});
  wire signed [PW-1:0] c_r14_c0 = $signed({{(PW-XW){x_0[XW-1]}}, x_0});
  wire signed [PW-1:0] c_r14_c7 = $signed({{(PW-XW){x_7[XW-1]}}, x_7});
  wire signed [PW-1:0] c_sum_r14_l0_0 = $signed(c_r14_z1) + $signed(c_r14_c0);
  wire signed [PW-1:0] c_sum_r14_l1_0 = $signed(c_sum_r14_l0_0) + $signed(c_r14_c7);
  assign o_partial_flat[14*PW +: PW] = $unsigned(c_sum_r14_l1_0);

  wire signed [PW-1:0] c_r15_z0 = -($signed({{(PW-9){z_0[9-1]}}, z_0}));
  wire signed [PW-1:0] c_r15_z19 = $signed({{(PW-9){z_19[9-1]}}, z_19});
  wire signed [PW-1:0] c_sum_r15_l0_0 = $signed(c_r15_z0) + $signed(c_r15_z19);
  assign o_partial_flat[15*PW +: PW] = $unsigned(c_sum_r15_l0_0);

  wire signed [PW-1:0] c_r16_z0 = $signed({{(PW-9){z_0[9-1]}}, z_0});
  wire signed [PW-1:0] c_r16_z8 = $signed({{(PW-9){z_8[9-1]}}, z_8});
  wire signed [PW-1:0] c_r16_c0 = $signed({{(PW-XW){x_0[XW-1]}}, x_0});
  wire signed [PW-1:0] c_sum_r16_l0_0 = $signed(c_r16_z0) + $signed(c_r16_z8);
  wire signed [PW-1:0] c_sum_r16_l1_0 = $signed(c_sum_r16_l0_0) + $signed(c_r16_c0);
  assign o_partial_flat[16*PW +: PW] = $unsigned(c_sum_r16_l1_0);

  wire signed [PW-1:0] c_r17_z1 = $signed({{(PW-9){z_1[9-1]}}, z_1});
  wire signed [PW-1:0] c_r17_z4 = $signed({{(PW-9){z_4[9-1]}}, z_4});
  wire signed [PW-1:0] c_r17_z24 = -($signed({{(PW-9){z_24[9-1]}}, z_24}));
  wire signed [PW-1:0] c_sum_r17_l0_0 = $signed(c_r17_z1) + $signed(c_r17_z4);
  wire signed [PW-1:0] c_sum_r17_l1_0 = $signed(c_sum_r17_l0_0) + $signed(c_r17_z24);
  assign o_partial_flat[17*PW +: PW] = $unsigned(c_sum_r17_l1_0);

  wire signed [PW-1:0] c_r18_z1 = -($signed({{(PW-9){z_1[9-1]}}, z_1}));
  wire signed [PW-1:0] c_r18_z2 = $signed({{(PW-9){z_2[9-1]}}, z_2});
  wire signed [PW-1:0] c_r18_z11 = -($signed({{(PW-9){z_11[9-1]}}, z_11}));
  wire signed [PW-1:0] c_sum_r18_l0_0 = $signed(c_r18_z1) + $signed(c_r18_z2);
  wire signed [PW-1:0] c_sum_r18_l1_0 = $signed(c_sum_r18_l0_0) + $signed(c_r18_z11);
  assign o_partial_flat[18*PW +: PW] = $unsigned(c_sum_r18_l1_0);

  wire signed [PW-1:0] c_r19_z9 = -($signed({{(PW-9){z_9[9-1]}}, z_9}));
  wire signed [PW-1:0] c_r19_z17 = -($signed({{(PW-9){z_17[9-1]}}, z_17}));
  wire signed [PW-1:0] c_sum_r19_l0_0 = $signed(c_r19_z9) + $signed(c_r19_z17);
  assign o_partial_flat[19*PW +: PW] = $unsigned(c_sum_r19_l0_0);

  wire signed [PW-1:0] c_r20_z1 = -($signed({{(PW-9){z_1[9-1]}}, z_1}));
  wire signed [PW-1:0] c_r20_z3 = -($signed({{(PW-9){z_3[9-1]}}, z_3}));
  wire signed [PW-1:0] c_r20_z22 = $signed({{(PW-9){z_22[9-1]}}, z_22});
  wire signed [PW-1:0] c_sum_r20_l0_0 = $signed(c_r20_z1) + $signed(c_r20_z3);
  wire signed [PW-1:0] c_sum_r20_l1_0 = $signed(c_sum_r20_l0_0) + $signed(c_r20_z22);
  assign o_partial_flat[20*PW +: PW] = $unsigned(c_sum_r20_l1_0);

  wire signed [PW-1:0] c_r21_z4 = -($signed({{(PW-9){z_4[9-1]}}, z_4}));
  wire signed [PW-1:0] c_r21_z20 = $signed({{(PW-9){z_20[9-1]}}, z_20});
  wire signed [PW-1:0] c_r21_c1 = -($signed({{(PW-XW){x_1[XW-1]}}, x_1}));
  wire signed [PW-1:0] c_r21_c4 = -($signed({{(PW-XW){x_4[XW-1]}}, x_4}));
  wire signed [PW-1:0] c_sum_r21_l0_0 = $signed(c_r21_z4) + $signed(c_r21_z20);
  wire signed [PW-1:0] c_sum_r21_l0_1 = $signed(c_r21_c1) + $signed(c_r21_c4);
  wire signed [PW-1:0] c_sum_r21_l1_0 = $signed(c_sum_r21_l0_0) + $signed(c_sum_r21_l0_1);
  assign o_partial_flat[21*PW +: PW] = $unsigned(c_sum_r21_l1_0);

  wire signed [PW-1:0] c_r22_z2 = -($signed({{(PW-9){z_2[9-1]}}, z_2}));
  wire signed [PW-1:0] c_r22_z4 = -($signed({{(PW-9){z_4[9-1]}}, z_4}));
  wire signed [PW-1:0] c_r22_z24 = $signed({{(PW-9){z_24[9-1]}}, z_24});
  wire signed [PW-1:0] c_sum_r22_l0_0 = $signed(c_r22_z2) + $signed(c_r22_z4);
  wire signed [PW-1:0] c_sum_r22_l1_0 = $signed(c_sum_r22_l0_0) + $signed(c_r22_z24);
  assign o_partial_flat[22*PW +: PW] = $unsigned(c_sum_r22_l1_0);

  wire signed [PW-1:0] c_r23_z1 = $signed({{(PW-9){z_1[9-1]}}, z_1});
  wire signed [PW-1:0] c_r23_z11 = -($signed({{(PW-9){z_11[9-1]}}, z_11}));
  wire signed [PW-1:0] c_r23_c0 = $signed({{(PW-XW){x_0[XW-1]}}, x_0});
  wire signed [PW-1:0] c_r23_c3 = $signed({{(PW-XW){x_3[XW-1]}}, x_3});
  wire signed [PW-1:0] c_sum_r23_l0_0 = $signed(c_r23_z1) + $signed(c_r23_z11);
  wire signed [PW-1:0] c_sum_r23_l0_1 = $signed(c_r23_c0) + $signed(c_r23_c3);
  wire signed [PW-1:0] c_sum_r23_l1_0 = $signed(c_sum_r23_l0_0) + $signed(c_sum_r23_l0_1);
  assign o_partial_flat[23*PW +: PW] = $unsigned(c_sum_r23_l1_0);

  wire signed [PW-1:0] c_r24_z0 = -($signed({{(PW-9){z_0[9-1]}}, z_0}));
  wire signed [PW-1:0] c_r24_c0 = -($signed({{(PW-XW){x_0[XW-1]}}, x_0}));
  wire signed [PW-1:0] c_r24_c2 = -($signed({{(PW-XW){x_2[XW-1]}}, x_2}));
  wire signed [PW-1:0] c_sum_r24_l0_0 = $signed(c_r24_z0) + $signed(c_r24_c0);
  wire signed [PW-1:0] c_sum_r24_l1_0 = $signed(c_sum_r24_l0_0) + $signed(c_r24_c2);
  assign o_partial_flat[24*PW +: PW] = $unsigned(c_sum_r24_l1_0);

  wire signed [PW-1:0] c_r25_z0 = -($signed({{(PW-9){z_0[9-1]}}, z_0}));
  wire signed [PW-1:0] c_r25_z6 = $signed({{(PW-9){z_6[9-1]}}, z_6});
  wire signed [PW-1:0] c_r25_c4 = -($signed({{(PW-XW){x_4[XW-1]}}, x_4}));
  wire signed [PW-1:0] c_sum_r25_l0_0 = $signed(c_r25_z0) + $signed(c_r25_z6);
  wire signed [PW-1:0] c_sum_r25_l1_0 = $signed(c_sum_r25_l0_0) + $signed(c_r25_c4);
  assign o_partial_flat[25*PW +: PW] = $unsigned(c_sum_r25_l1_0);

  wire signed [PW-1:0] c_r26_z2 = -($signed({{(PW-9){z_2[9-1]}}, z_2}));
  wire signed [PW-1:0] c_r26_z15 = $signed({{(PW-9){z_15[9-1]}}, z_15});
  wire signed [PW-1:0] c_r26_c4 = -($signed({{(PW-XW){x_4[XW-1]}}, x_4}));
  wire signed [PW-1:0] c_sum_r26_l0_0 = $signed(c_r26_z2) + $signed(c_r26_z15);
  wire signed [PW-1:0] c_sum_r26_l1_0 = $signed(c_sum_r26_l0_0) + $signed(c_r26_c4);
  assign o_partial_flat[26*PW +: PW] = $unsigned(c_sum_r26_l1_0);

  wire signed [PW-1:0] c_r27_z7 = -($signed({{(PW-9){z_7[9-1]}}, z_7}));
  wire signed [PW-1:0] c_r27_z16 = -($signed({{(PW-9){z_16[9-1]}}, z_16}));
  wire signed [PW-1:0] c_r27_c4 = $signed({{(PW-XW){x_4[XW-1]}}, x_4});
  wire signed [PW-1:0] c_r27_c5 = -($signed({{(PW-XW){x_5[XW-1]}}, x_5}));
  wire signed [PW-1:0] c_sum_r27_l0_0 = $signed(c_r27_z7) + $signed(c_r27_z16);
  wire signed [PW-1:0] c_sum_r27_l0_1 = $signed(c_r27_c4) + $signed(c_r27_c5);
  wire signed [PW-1:0] c_sum_r27_l1_0 = $signed(c_sum_r27_l0_0) + $signed(c_sum_r27_l0_1);
  assign o_partial_flat[27*PW +: PW] = $unsigned(c_sum_r27_l1_0);

  wire signed [PW-1:0] c_r28_z1 = -($signed({{(PW-9){z_1[9-1]}}, z_1}));
  wire signed [PW-1:0] c_r28_z2 = $signed({{(PW-9){z_2[9-1]}}, z_2});
  wire signed [PW-1:0] c_r28_z6 = $signed({{(PW-9){z_6[9-1]}}, z_6});
  wire signed [PW-1:0] c_r28_c5 = -($signed({{(PW-XW){x_5[XW-1]}}, x_5}));
  wire signed [PW-1:0] c_sum_r28_l0_0 = $signed(c_r28_z1) + $signed(c_r28_z2);
  wire signed [PW-1:0] c_sum_r28_l0_1 = $signed(c_r28_z6) + $signed(c_r28_c5);
  wire signed [PW-1:0] c_sum_r28_l1_0 = $signed(c_sum_r28_l0_0) + $signed(c_sum_r28_l0_1);
  assign o_partial_flat[28*PW +: PW] = $unsigned(c_sum_r28_l1_0);

  wire signed [PW-1:0] c_r29_z0 = $signed({{(PW-9){z_0[9-1]}}, z_0});
  wire signed [PW-1:0] c_r29_z8 = -($signed({{(PW-9){z_8[9-1]}}, z_8}));
  wire signed [PW-1:0] c_r29_z17 = -($signed({{(PW-9){z_17[9-1]}}, z_17}));
  wire signed [PW-1:0] c_sum_r29_l0_0 = $signed(c_r29_z0) + $signed(c_r29_z8);
  wire signed [PW-1:0] c_sum_r29_l1_0 = $signed(c_sum_r29_l0_0) + $signed(c_r29_z17);
  assign o_partial_flat[29*PW +: PW] = $unsigned(c_sum_r29_l1_0);

  wire signed [PW-1:0] c_r30_z3 = -($signed({{(PW-9){z_3[9-1]}}, z_3}));
  wire signed [PW-1:0] c_r30_z8 = $signed({{(PW-9){z_8[9-1]}}, z_8});
  wire signed [PW-1:0] c_r30_z15 = -($signed({{(PW-9){z_15[9-1]}}, z_15}));
  wire signed [PW-1:0] c_sum_r30_l0_0 = $signed(c_r30_z3) + $signed(c_r30_z8);
  wire signed [PW-1:0] c_sum_r30_l1_0 = $signed(c_sum_r30_l0_0) + $signed(c_r30_z15);
  assign o_partial_flat[30*PW +: PW] = $unsigned(c_sum_r30_l1_0);

  wire signed [PW-1:0] c_r31_z1 = $signed({{(PW-9){z_1[9-1]}}, z_1});
  wire signed [PW-1:0] c_r31_z2 = -($signed({{(PW-9){z_2[9-1]}}, z_2}));
  wire signed [PW-1:0] c_r31_z13 = $signed({{(PW-9){z_13[9-1]}}, z_13});
  wire signed [PW-1:0] c_sum_r31_l0_0 = $signed(c_r31_z1) + $signed(c_r31_z2);
  wire signed [PW-1:0] c_sum_r31_l1_0 = $signed(c_sum_r31_l0_0) + $signed(c_r31_z13);
  assign o_partial_flat[31*PW +: PW] = $unsigned(c_sum_r31_l1_0);

  wire signed [PW-1:0] c_r32_z9 = -($signed({{(PW-9){z_9[9-1]}}, z_9}));
  wire signed [PW-1:0] c_r32_z11 = $signed({{(PW-9){z_11[9-1]}}, z_11});
  wire signed [PW-1:0] c_r32_c6 = $signed({{(PW-XW){x_6[XW-1]}}, x_6});
  wire signed [PW-1:0] c_sum_r32_l0_0 = $signed(c_r32_z9) + $signed(c_r32_z11);
  wire signed [PW-1:0] c_sum_r32_l1_0 = $signed(c_sum_r32_l0_0) + $signed(c_r32_c6);
  assign o_partial_flat[32*PW +: PW] = $unsigned(c_sum_r32_l1_0);

  wire signed [PW-1:0] c_r33_z4 = $signed({{(PW-9){z_4[9-1]}}, z_4});
  wire signed [PW-1:0] c_r33_z14 = $signed({{(PW-9){z_14[9-1]}}, z_14});
  wire signed [PW-1:0] c_r33_c7 = $signed({{(PW-XW){x_7[XW-1]}}, x_7});
  wire signed [PW-1:0] c_sum_r33_l0_0 = $signed(c_r33_z4) + $signed(c_r33_z14);
  wire signed [PW-1:0] c_sum_r33_l1_0 = $signed(c_sum_r33_l0_0) + $signed(c_r33_c7);
  assign o_partial_flat[33*PW +: PW] = $unsigned(c_sum_r33_l1_0);

  wire signed [PW-1:0] c_r34_z5 = $signed({{(PW-9){z_5[9-1]}}, z_5});
  wire signed [PW-1:0] c_r34_z13 = -($signed({{(PW-9){z_13[9-1]}}, z_13}));
  wire signed [PW-1:0] c_r34_c0 = -($signed({{(PW-XW){x_0[XW-1]}}, x_0}));
  wire signed [PW-1:0] c_r34_c5 = $signed({{(PW-XW){x_5[XW-1]}}, x_5});
  wire signed [PW-1:0] c_sum_r34_l0_0 = $signed(c_r34_z5) + $signed(c_r34_z13);
  wire signed [PW-1:0] c_sum_r34_l0_1 = $signed(c_r34_c0) + $signed(c_r34_c5);
  wire signed [PW-1:0] c_sum_r34_l1_0 = $signed(c_sum_r34_l0_0) + $signed(c_sum_r34_l0_1);
  assign o_partial_flat[34*PW +: PW] = $unsigned(c_sum_r34_l1_0);

  wire signed [PW-1:0] c_r35_z0 = -($signed({{(PW-9){z_0[9-1]}}, z_0}));
  wire signed [PW-1:0] c_r35_z5 = $signed({{(PW-9){z_5[9-1]}}, z_5});
  wire signed [PW-1:0] c_sum_r35_l0_0 = $signed(c_r35_z0) + $signed(c_r35_z5);
  assign o_partial_flat[35*PW +: PW] = $unsigned(c_sum_r35_l0_0);

  wire signed [PW-1:0] c_r36_z0 = -($signed({{(PW-9){z_0[9-1]}}, z_0}));
  wire signed [PW-1:0] c_r36_z1 = -($signed({{(PW-9){z_1[9-1]}}, z_1}));
  wire signed [PW-1:0] c_r36_z6 = -($signed({{(PW-9){z_6[9-1]}}, z_6}));
  wire signed [PW-1:0] c_r36_c0 = -($signed({{(PW-XW){x_0[XW-1]}}, x_0}));
  wire signed [PW-1:0] c_sum_r36_l0_0 = $signed(c_r36_z0) + $signed(c_r36_z1);
  wire signed [PW-1:0] c_sum_r36_l0_1 = $signed(c_r36_z6) + $signed(c_r36_c0);
  wire signed [PW-1:0] c_sum_r36_l1_0 = $signed(c_sum_r36_l0_0) + $signed(c_sum_r36_l0_1);
  assign o_partial_flat[36*PW +: PW] = $unsigned(c_sum_r36_l1_0);

  wire signed [PW-1:0] c_r37_z1 = -($signed({{(PW-9){z_1[9-1]}}, z_1}));
  wire signed [PW-1:0] c_r37_z2 = -($signed({{(PW-9){z_2[9-1]}}, z_2}));
  wire signed [PW-1:0] c_r37_z13 = $signed({{(PW-9){z_13[9-1]}}, z_13});
  wire signed [PW-1:0] c_r37_c2 = -($signed({{(PW-XW){x_2[XW-1]}}, x_2}));
  wire signed [PW-1:0] c_sum_r37_l0_0 = $signed(c_r37_z1) + $signed(c_r37_z2);
  wire signed [PW-1:0] c_sum_r37_l0_1 = $signed(c_r37_z13) + $signed(c_r37_c2);
  wire signed [PW-1:0] c_sum_r37_l1_0 = $signed(c_sum_r37_l0_0) + $signed(c_sum_r37_l0_1);
  assign o_partial_flat[37*PW +: PW] = $unsigned(c_sum_r37_l1_0);

  wire signed [PW-1:0] c_r38_z3 = $signed({{(PW-9){z_3[9-1]}}, z_3});
  wire signed [PW-1:0] c_r38_z9 = -($signed({{(PW-9){z_9[9-1]}}, z_9}));
  wire signed [PW-1:0] c_r38_z14 = $signed({{(PW-9){z_14[9-1]}}, z_14});
  wire signed [PW-1:0] c_r38_c7 = $signed({{(PW-XW){x_7[XW-1]}}, x_7});
  wire signed [PW-1:0] c_sum_r38_l0_0 = $signed(c_r38_z3) + $signed(c_r38_z9);
  wire signed [PW-1:0] c_sum_r38_l0_1 = $signed(c_r38_z14) + $signed(c_r38_c7);
  wire signed [PW-1:0] c_sum_r38_l1_0 = $signed(c_sum_r38_l0_0) + $signed(c_sum_r38_l0_1);
  assign o_partial_flat[38*PW +: PW] = $unsigned(c_sum_r38_l1_0);

  wire signed [PW-1:0] c_r39_z0 = -($signed({{(PW-9){z_0[9-1]}}, z_0}));
  wire signed [PW-1:0] c_r39_z7 = -($signed({{(PW-9){z_7[9-1]}}, z_7}));
  wire signed [PW-1:0] c_r39_z21 = $signed({{(PW-9){z_21[9-1]}}, z_21});
  wire signed [PW-1:0] c_sum_r39_l0_0 = $signed(c_r39_z0) + $signed(c_r39_z7);
  wire signed [PW-1:0] c_sum_r39_l1_0 = $signed(c_sum_r39_l0_0) + $signed(c_r39_z21);
  assign o_partial_flat[39*PW +: PW] = $unsigned(c_sum_r39_l1_0);

  wire signed [PW-1:0] c_r40_z2 = $signed({{(PW-9){z_2[9-1]}}, z_2});
  wire signed [PW-1:0] c_r40_z7 = $signed({{(PW-9){z_7[9-1]}}, z_7});
  wire signed [PW-1:0] c_r40_z8 = -($signed({{(PW-9){z_8[9-1]}}, z_8}));
  wire signed [PW-1:0] c_sum_r40_l0_0 = $signed(c_r40_z2) + $signed(c_r40_z7);
  wire signed [PW-1:0] c_sum_r40_l1_0 = $signed(c_sum_r40_l0_0) + $signed(c_r40_z8);
  assign o_partial_flat[40*PW +: PW] = $unsigned(c_sum_r40_l1_0);

  wire signed [PW-1:0] c_r41_z2 = -($signed({{(PW-9){z_2[9-1]}}, z_2}));
  wire signed [PW-1:0] c_r41_z4 = $signed({{(PW-9){z_4[9-1]}}, z_4});
  wire signed [PW-1:0] c_r41_z8 = $signed({{(PW-9){z_8[9-1]}}, z_8});
  wire signed [PW-1:0] c_r41_z23 = $signed({{(PW-9){z_23[9-1]}}, z_23});
  wire signed [PW-1:0] c_sum_r41_l0_0 = $signed(c_r41_z2) + $signed(c_r41_z4);
  wire signed [PW-1:0] c_sum_r41_l0_1 = $signed(c_r41_z8) + $signed(c_r41_z23);
  wire signed [PW-1:0] c_sum_r41_l1_0 = $signed(c_sum_r41_l0_0) + $signed(c_sum_r41_l0_1);
  assign o_partial_flat[41*PW +: PW] = $unsigned(c_sum_r41_l1_0);

  wire signed [PW-1:0] c_r42_z4 = -($signed({{(PW-9){z_4[9-1]}}, z_4}));
  wire signed [PW-1:0] c_r42_z8 = -($signed({{(PW-9){z_8[9-1]}}, z_8}));
  wire signed [PW-1:0] c_sum_r42_l0_0 = $signed(c_r42_z4) + $signed(c_r42_z8);
  assign o_partial_flat[42*PW +: PW] = $unsigned(c_sum_r42_l0_0);

  wire signed [PW-1:0] c_r43_z0 = -($signed({{(PW-9){z_0[9-1]}}, z_0}));
  wire signed [PW-1:0] c_r43_z4 = -($signed({{(PW-9){z_4[9-1]}}, z_4}));
  wire signed [PW-1:0] c_r43_z19 = -($signed({{(PW-9){z_19[9-1]}}, z_19}));
  wire signed [PW-1:0] c_sum_r43_l0_0 = $signed(c_r43_z0) + $signed(c_r43_z4);
  wire signed [PW-1:0] c_sum_r43_l1_0 = $signed(c_sum_r43_l0_0) + $signed(c_r43_z19);
  assign o_partial_flat[43*PW +: PW] = $unsigned(c_sum_r43_l1_0);

  wire signed [PW-1:0] c_r44_z2 = -($signed({{(PW-9){z_2[9-1]}}, z_2}));
  wire signed [PW-1:0] c_r44_z7 = $signed({{(PW-9){z_7[9-1]}}, z_7});
  wire signed [PW-1:0] c_r44_z8 = -($signed({{(PW-9){z_8[9-1]}}, z_8}));
  wire signed [PW-1:0] c_sum_r44_l0_0 = $signed(c_r44_z2) + $signed(c_r44_z7);
  wire signed [PW-1:0] c_sum_r44_l1_0 = $signed(c_sum_r44_l0_0) + $signed(c_r44_z8);
  assign o_partial_flat[44*PW +: PW] = $unsigned(c_sum_r44_l1_0);

  wire signed [PW-1:0] c_r45_z0 = $signed({{(PW-9){z_0[9-1]}}, z_0});
  wire signed [PW-1:0] c_r45_z4 = -($signed({{(PW-9){z_4[9-1]}}, z_4}));
  wire signed [PW-1:0] c_r45_z12 = -($signed({{(PW-9){z_12[9-1]}}, z_12}));
  wire signed [PW-1:0] c_r45_c6 = $signed({{(PW-XW){x_6[XW-1]}}, x_6});
  wire signed [PW-1:0] c_sum_r45_l0_0 = $signed(c_r45_z0) + $signed(c_r45_z4);
  wire signed [PW-1:0] c_sum_r45_l0_1 = $signed(c_r45_z12) + $signed(c_r45_c6);
  wire signed [PW-1:0] c_sum_r45_l1_0 = $signed(c_sum_r45_l0_0) + $signed(c_sum_r45_l0_1);
  assign o_partial_flat[45*PW +: PW] = $unsigned(c_sum_r45_l1_0);

  wire signed [PW-1:0] c_r46_z1 = $signed({{(PW-9){z_1[9-1]}}, z_1});
  wire signed [PW-1:0] c_r46_z11 = $signed({{(PW-9){z_11[9-1]}}, z_11});
  wire signed [PW-1:0] c_r46_c1 = $signed({{(PW-XW){x_1[XW-1]}}, x_1});
  wire signed [PW-1:0] c_r46_c7 = -($signed({{(PW-XW){x_7[XW-1]}}, x_7}));
  wire signed [PW-1:0] c_sum_r46_l0_0 = $signed(c_r46_z1) + $signed(c_r46_z11);
  wire signed [PW-1:0] c_sum_r46_l0_1 = $signed(c_r46_c1) + $signed(c_r46_c7);
  wire signed [PW-1:0] c_sum_r46_l1_0 = $signed(c_sum_r46_l0_0) + $signed(c_sum_r46_l0_1);
  assign o_partial_flat[46*PW +: PW] = $unsigned(c_sum_r46_l1_0);

  wire signed [PW-1:0] c_r47_z3 = -($signed({{(PW-9){z_3[9-1]}}, z_3}));
  wire signed [PW-1:0] c_r47_z7 = -($signed({{(PW-9){z_7[9-1]}}, z_7}));
  wire signed [PW-1:0] c_r47_c0 = -($signed({{(PW-XW){x_0[XW-1]}}, x_0}));
  wire signed [PW-1:0] c_sum_r47_l0_0 = $signed(c_r47_z3) + $signed(c_r47_z7);
  wire signed [PW-1:0] c_sum_r47_l1_0 = $signed(c_sum_r47_l0_0) + $signed(c_r47_c0);
  assign o_partial_flat[47*PW +: PW] = $unsigned(c_sum_r47_l1_0);

  wire signed [PW-1:0] c_r48_z0 = -($signed({{(PW-9){z_0[9-1]}}, z_0}));
  wire signed [PW-1:0] c_r48_z4 = $signed({{(PW-9){z_4[9-1]}}, z_4});
  wire signed [PW-1:0] c_r48_z14 = -($signed({{(PW-9){z_14[9-1]}}, z_14}));
  wire signed [PW-1:0] c_r48_c7 = $signed({{(PW-XW){x_7[XW-1]}}, x_7});
  wire signed [PW-1:0] c_sum_r48_l0_0 = $signed(c_r48_z0) + $signed(c_r48_z4);
  wire signed [PW-1:0] c_sum_r48_l0_1 = $signed(c_r48_z14) + $signed(c_r48_c7);
  wire signed [PW-1:0] c_sum_r48_l1_0 = $signed(c_sum_r48_l0_0) + $signed(c_sum_r48_l0_1);
  assign o_partial_flat[48*PW +: PW] = $unsigned(c_sum_r48_l1_0);

  wire signed [PW-1:0] c_r49_z0 = -($signed({{(PW-9){z_0[9-1]}}, z_0}));
  wire signed [PW-1:0] c_r49_c2 = $signed({{(PW-XW){x_2[XW-1]}}, x_2});
  wire signed [PW-1:0] c_r49_c7 = -($signed({{(PW-XW){x_7[XW-1]}}, x_7}));
  wire signed [PW-1:0] c_sum_r49_l0_0 = $signed(c_r49_z0) + $signed(c_r49_c2);
  wire signed [PW-1:0] c_sum_r49_l1_0 = $signed(c_sum_r49_l0_0) + $signed(c_r49_c7);
  assign o_partial_flat[49*PW +: PW] = $unsigned(c_sum_r49_l1_0);

  wire signed [PW-1:0] c_r50_z1 = $signed({{(PW-9){z_1[9-1]}}, z_1});
  wire signed [PW-1:0] c_r50_z4 = -($signed({{(PW-9){z_4[9-1]}}, z_4}));
  wire signed [PW-1:0] c_r50_z18 = $signed({{(PW-9){z_18[9-1]}}, z_18});
  wire signed [PW-1:0] c_r50_c0 = -($signed({{(PW-XW){x_0[XW-1]}}, x_0}));
  wire signed [PW-1:0] c_sum_r50_l0_0 = $signed(c_r50_z1) + $signed(c_r50_z4);
  wire signed [PW-1:0] c_sum_r50_l0_1 = $signed(c_r50_z18) + $signed(c_r50_c0);
  wire signed [PW-1:0] c_sum_r50_l1_0 = $signed(c_sum_r50_l0_0) + $signed(c_sum_r50_l0_1);
  assign o_partial_flat[50*PW +: PW] = $unsigned(c_sum_r50_l1_0);

  wire signed [PW-1:0] c_r51_z0 = -($signed({{(PW-9){z_0[9-1]}}, z_0}));
  wire signed [PW-1:0] c_r51_z1 = $signed({{(PW-9){z_1[9-1]}}, z_1});
  wire signed [PW-1:0] c_r51_z22 = $signed({{(PW-9){z_22[9-1]}}, z_22});
  wire signed [PW-1:0] c_sum_r51_l0_0 = $signed(c_r51_z0) + $signed(c_r51_z1);
  wire signed [PW-1:0] c_sum_r51_l1_0 = $signed(c_sum_r51_l0_0) + $signed(c_r51_z22);
  assign o_partial_flat[51*PW +: PW] = $unsigned(c_sum_r51_l1_0);

  wire signed [PW-1:0] c_r52_z4 = -($signed({{(PW-9){z_4[9-1]}}, z_4}));
  wire signed [PW-1:0] c_r52_z20 = -($signed({{(PW-9){z_20[9-1]}}, z_20}));
  wire signed [PW-1:0] c_r52_c0 = $signed({{(PW-XW){x_0[XW-1]}}, x_0});
  wire signed [PW-1:0] c_sum_r52_l0_0 = $signed(c_r52_z4) + $signed(c_r52_z20);
  wire signed [PW-1:0] c_sum_r52_l1_0 = $signed(c_sum_r52_l0_0) + $signed(c_r52_c0);
  assign o_partial_flat[52*PW +: PW] = $unsigned(c_sum_r52_l1_0);

  wire signed [PW-1:0] c_r53_z0 = $signed({{(PW-9){z_0[9-1]}}, z_0});
  wire signed [PW-1:0] c_r53_z1 = -($signed({{(PW-9){z_1[9-1]}}, z_1}));
  wire signed [PW-1:0] c_r53_z4 = -($signed({{(PW-9){z_4[9-1]}}, z_4}));
  wire signed [PW-1:0] c_r53_c7 = -($signed({{(PW-XW){x_7[XW-1]}}, x_7}));
  wire signed [PW-1:0] c_sum_r53_l0_0 = $signed(c_r53_z0) + $signed(c_r53_z1);
  wire signed [PW-1:0] c_sum_r53_l0_1 = $signed(c_r53_z4) + $signed(c_r53_c7);
  wire signed [PW-1:0] c_sum_r53_l1_0 = $signed(c_sum_r53_l0_0) + $signed(c_sum_r53_l0_1);
  assign o_partial_flat[53*PW +: PW] = $unsigned(c_sum_r53_l1_0);

  wire signed [PW-1:0] c_r54_z0 = -($signed({{(PW-9){z_0[9-1]}}, z_0}));
  wire signed [PW-1:0] c_r54_z7 = $signed({{(PW-9){z_7[9-1]}}, z_7});
  wire signed [PW-1:0] c_r54_z8 = -($signed({{(PW-9){z_8[9-1]}}, z_8}));
  wire signed [PW-1:0] c_r54_c0 = -($signed({{(PW-XW){x_0[XW-1]}}, x_0}));
  wire signed [PW-1:0] c_sum_r54_l0_0 = $signed(c_r54_z0) + $signed(c_r54_z7);
  wire signed [PW-1:0] c_sum_r54_l0_1 = $signed(c_r54_z8) + $signed(c_r54_c0);
  wire signed [PW-1:0] c_sum_r54_l1_0 = $signed(c_sum_r54_l0_0) + $signed(c_sum_r54_l0_1);
  assign o_partial_flat[54*PW +: PW] = $unsigned(c_sum_r54_l1_0);

  wire signed [PW-1:0] c_r55_z2 = $signed({{(PW-9){z_2[9-1]}}, z_2});
  wire signed [PW-1:0] c_r55_z5 = -($signed({{(PW-9){z_5[9-1]}}, z_5}));
  wire signed [PW-1:0] c_r55_c6 = $signed({{(PW-XW){x_6[XW-1]}}, x_6});
  wire signed [PW-1:0] c_r55_c7 = -($signed({{(PW-XW){x_7[XW-1]}}, x_7}));
  wire signed [PW-1:0] c_sum_r55_l0_0 = $signed(c_r55_z2) + $signed(c_r55_z5);
  wire signed [PW-1:0] c_sum_r55_l0_1 = $signed(c_r55_c6) + $signed(c_r55_c7);
  wire signed [PW-1:0] c_sum_r55_l1_0 = $signed(c_sum_r55_l0_0) + $signed(c_sum_r55_l0_1);
  assign o_partial_flat[55*PW +: PW] = $unsigned(c_sum_r55_l1_0);

  wire signed [PW-1:0] c_r56_z1 = $signed({{(PW-9){z_1[9-1]}}, z_1});
  wire signed [PW-1:0] c_r56_z3 = -($signed({{(PW-9){z_3[9-1]}}, z_3}));
  wire signed [PW-1:0] c_r56_z10 = -($signed({{(PW-9){z_10[9-1]}}, z_10}));
  wire signed [PW-1:0] c_r56_c7 = $signed({{(PW-XW){x_7[XW-1]}}, x_7});
  wire signed [PW-1:0] c_sum_r56_l0_0 = $signed(c_r56_z1) + $signed(c_r56_z3);
  wire signed [PW-1:0] c_sum_r56_l0_1 = $signed(c_r56_z10) + $signed(c_r56_c7);
  wire signed [PW-1:0] c_sum_r56_l1_0 = $signed(c_sum_r56_l0_0) + $signed(c_sum_r56_l0_1);
  assign o_partial_flat[56*PW +: PW] = $unsigned(c_sum_r56_l1_0);

  wire signed [PW-1:0] c_r57_z1 = $signed({{(PW-9){z_1[9-1]}}, z_1});
  wire signed [PW-1:0] c_r57_z4 = $signed({{(PW-9){z_4[9-1]}}, z_4});
  wire signed [PW-1:0] c_r57_z16 = $signed({{(PW-9){z_16[9-1]}}, z_16});
  wire signed [PW-1:0] c_r57_z18 = $signed({{(PW-9){z_18[9-1]}}, z_18});
  wire signed [PW-1:0] c_sum_r57_l0_0 = $signed(c_r57_z1) + $signed(c_r57_z4);
  wire signed [PW-1:0] c_sum_r57_l0_1 = $signed(c_r57_z16) + $signed(c_r57_z18);
  wire signed [PW-1:0] c_sum_r57_l1_0 = $signed(c_sum_r57_l0_0) + $signed(c_sum_r57_l0_1);
  assign o_partial_flat[57*PW +: PW] = $unsigned(c_sum_r57_l1_0);

  wire signed [PW-1:0] c_r58_z1 = -($signed({{(PW-9){z_1[9-1]}}, z_1}));
  wire signed [PW-1:0] c_r58_z4 = -($signed({{(PW-9){z_4[9-1]}}, z_4}));
  wire signed [PW-1:0] c_r58_z21 = $signed({{(PW-9){z_21[9-1]}}, z_21});
  wire signed [PW-1:0] c_sum_r58_l0_0 = $signed(c_r58_z1) + $signed(c_r58_z4);
  wire signed [PW-1:0] c_sum_r58_l1_0 = $signed(c_sum_r58_l0_0) + $signed(c_r58_z21);
  assign o_partial_flat[58*PW +: PW] = $unsigned(c_sum_r58_l1_0);

  wire signed [PW-1:0] c_r59_z1 = $signed({{(PW-9){z_1[9-1]}}, z_1});
  wire signed [PW-1:0] c_r59_z2 = $signed({{(PW-9){z_2[9-1]}}, z_2});
  wire signed [PW-1:0] c_r59_z4 = $signed({{(PW-9){z_4[9-1]}}, z_4});
  wire signed [PW-1:0] c_r59_c7 = $signed({{(PW-XW){x_7[XW-1]}}, x_7});
  wire signed [PW-1:0] c_sum_r59_l0_0 = $signed(c_r59_z1) + $signed(c_r59_z2);
  wire signed [PW-1:0] c_sum_r59_l0_1 = $signed(c_r59_z4) + $signed(c_r59_c7);
  wire signed [PW-1:0] c_sum_r59_l1_0 = $signed(c_sum_r59_l0_0) + $signed(c_sum_r59_l0_1);
  assign o_partial_flat[59*PW +: PW] = $unsigned(c_sum_r59_l1_0);

  wire signed [PW-1:0] c_r60_z0 = -($signed({{(PW-9){z_0[9-1]}}, z_0}));
  wire signed [PW-1:0] c_r60_z1 = $signed({{(PW-9){z_1[9-1]}}, z_1});
  wire signed [PW-1:0] c_r60_z10 = $signed({{(PW-9){z_10[9-1]}}, z_10});
  wire signed [PW-1:0] c_sum_r60_l0_0 = $signed(c_r60_z0) + $signed(c_r60_z1);
  wire signed [PW-1:0] c_sum_r60_l1_0 = $signed(c_sum_r60_l0_0) + $signed(c_r60_z10);
  assign o_partial_flat[60*PW +: PW] = $unsigned(c_sum_r60_l1_0);

  wire signed [PW-1:0] c_r61_z0 = -($signed({{(PW-9){z_0[9-1]}}, z_0}));
  wire signed [PW-1:0] c_r61_z8 = -($signed({{(PW-9){z_8[9-1]}}, z_8}));
  wire signed [PW-1:0] c_r61_z17 = -($signed({{(PW-9){z_17[9-1]}}, z_17}));
  wire signed [PW-1:0] c_r61_c3 = -($signed({{(PW-XW){x_3[XW-1]}}, x_3}));
  wire signed [PW-1:0] c_sum_r61_l0_0 = $signed(c_r61_z0) + $signed(c_r61_z8);
  wire signed [PW-1:0] c_sum_r61_l0_1 = $signed(c_r61_z17) + $signed(c_r61_c3);
  wire signed [PW-1:0] c_sum_r61_l1_0 = $signed(c_sum_r61_l0_0) + $signed(c_sum_r61_l0_1);
  assign o_partial_flat[61*PW +: PW] = $unsigned(c_sum_r61_l1_0);

  wire signed [PW-1:0] c_r62_z0 = -($signed({{(PW-9){z_0[9-1]}}, z_0}));
  wire signed [PW-1:0] c_r62_z1 = $signed({{(PW-9){z_1[9-1]}}, z_1});
  wire signed [PW-1:0] c_r62_z6 = $signed({{(PW-9){z_6[9-1]}}, z_6});
  wire signed [PW-1:0] c_r62_z10 = $signed({{(PW-9){z_10[9-1]}}, z_10});
  wire signed [PW-1:0] c_sum_r62_l0_0 = $signed(c_r62_z0) + $signed(c_r62_z1);
  wire signed [PW-1:0] c_sum_r62_l0_1 = $signed(c_r62_z6) + $signed(c_r62_z10);
  wire signed [PW-1:0] c_sum_r62_l1_0 = $signed(c_sum_r62_l0_0) + $signed(c_sum_r62_l0_1);
  assign o_partial_flat[62*PW +: PW] = $unsigned(c_sum_r62_l1_0);

  wire signed [PW-1:0] c_r63_z0 = -($signed({{(PW-9){z_0[9-1]}}, z_0}));
  wire signed [PW-1:0] c_r63_z1 = $signed({{(PW-9){z_1[9-1]}}, z_1});
  wire signed [PW-1:0] c_r63_z4 = -($signed({{(PW-9){z_4[9-1]}}, z_4}));
  wire signed [PW-1:0] c_r63_z21 = $signed({{(PW-9){z_21[9-1]}}, z_21});
  wire signed [PW-1:0] c_sum_r63_l0_0 = $signed(c_r63_z0) + $signed(c_r63_z1);
  wire signed [PW-1:0] c_sum_r63_l0_1 = $signed(c_r63_z4) + $signed(c_r63_z21);
  wire signed [PW-1:0] c_sum_r63_l1_0 = $signed(c_sum_r63_l0_0) + $signed(c_sum_r63_l0_1);
  assign o_partial_flat[63*PW +: PW] = $unsigned(c_sum_r63_l1_0);

endmodule
`default_nettype wire
