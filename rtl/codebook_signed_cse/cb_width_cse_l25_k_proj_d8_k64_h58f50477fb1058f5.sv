`timescale 1ns/1ps
`default_nettype none
// method=cb_width_aware_signed_cse
// codebook_sha256_16=58f50477fb1058f5
module cb_width_cse_l25_k_proj_d8_k64_h58f50477fb1058f5 #(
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

  wire signed [11:0] wc_sum_r0_zero = '0;
  assign o_partial_flat[0*PW +: PW] = $unsigned($signed(wc_sum_r0_zero));

  wire signed [8:0] wc_r1_c2 = -($signed({{1{x_2[7]}}, x_2}));
  assign o_partial_flat[1*PW +: PW] = $unsigned($signed({{3{wc_r1_c2[8]}}, wc_r1_c2}));

  assign o_partial_flat[2*PW +: PW] = $unsigned($signed({{3{z_4[8]}}, z_4}));

  wire signed [9:0] wc_r3_z7_neg = -($signed({{1{z_7[8]}}, z_7}));
  wire signed [8:0] wc_r3_c5 = -($signed({{1{x_5[7]}}, x_5}));
  wire signed [9:0] wc_sum_r3_l0_0 = $signed(wc_r3_z7_neg) + $signed({{1{z_12[8]}}, z_12});
  wire signed [10:0] wc_sum_r3_l1_0 = $signed({{1{wc_sum_r3_l0_0[9]}}, wc_sum_r3_l0_0}) + $signed({{2{wc_r3_c5[8]}}, wc_r3_c5});
  assign o_partial_flat[3*PW +: PW] = $unsigned($signed({{1{wc_sum_r3_l1_0[10]}}, wc_sum_r3_l1_0}));

  wire signed [7:0] wc_r4_c1 = $signed(x_1);
  wire signed [7:0] wc_r4_c5 = $signed(x_5);
  wire signed [9:0] wc_sum_r4_l0_0 = $signed({{1{z_10[8]}}, z_10}) + $signed({{2{wc_r4_c1[7]}}, wc_r4_c1});
  wire signed [9:0] wc_sum_r4_l1_0 = $signed(wc_sum_r4_l0_0) + $signed({{2{wc_r4_c5[7]}}, wc_r4_c5});
  assign o_partial_flat[4*PW +: PW] = $unsigned($signed({{2{wc_sum_r4_l1_0[9]}}, wc_sum_r4_l1_0}));

  wire signed [9:0] wc_r5_z6_neg = -($signed({{1{z_6[8]}}, z_6}));
  wire signed [8:0] wc_r5_z23_neg = -($signed(z_23));
  wire signed [9:0] wc_sum_r5_l0_0 = $signed(wc_r5_z6_neg) + $signed({{1{wc_r5_z23_neg[8]}}, wc_r5_z23_neg});
  assign o_partial_flat[5*PW +: PW] = $unsigned($signed({{2{wc_sum_r5_l0_0[9]}}, wc_sum_r5_l0_0}));

  wire signed [7:0] wc_r6_c1 = $signed(x_1);
  wire signed [9:0] wc_sum_r6_l0_0 = $signed({{1{z_6[8]}}, z_6}) + $signed({{1{z_10[8]}}, z_10});
  wire signed [10:0] wc_sum_r6_l1_0 = $signed({{1{wc_sum_r6_l0_0[9]}}, wc_sum_r6_l0_0}) + $signed({{3{wc_r6_c1[7]}}, wc_r6_c1});
  assign o_partial_flat[6*PW +: PW] = $unsigned($signed({{1{wc_sum_r6_l1_0[10]}}, wc_sum_r6_l1_0}));

  wire signed [8:0] wc_r7_c6 = -($signed({{1{x_6[7]}}, x_6}));
  wire signed [9:0] wc_sum_r7_l0_0 = $signed({{1{z_3[8]}}, z_3}) + $signed({{1{z_9[8]}}, z_9});
  wire signed [9:0] wc_sum_r7_l0_1 = $signed({{1{z_18[8]}}, z_18}) + $signed({{1{wc_r7_c6[8]}}, wc_r7_c6});
  wire signed [10:0] wc_sum_r7_l1_0 = $signed({{1{wc_sum_r7_l0_0[9]}}, wc_sum_r7_l0_0}) + $signed({{1{wc_sum_r7_l0_1[9]}}, wc_sum_r7_l0_1});
  assign o_partial_flat[7*PW +: PW] = $unsigned($signed({{1{wc_sum_r7_l1_0[10]}}, wc_sum_r7_l1_0}));

  wire signed [8:0] wc_r8_z3_neg = -($signed(z_3));
  wire signed [8:0] wc_r8_c0 = -($signed({{1{x_0[7]}}, x_0}));
  wire signed [8:0] wc_r8_c5 = -($signed({{1{x_5[7]}}, x_5}));
  wire signed [9:0] wc_sum_r8_l0_0 = $signed({{1{wc_r8_z3_neg[8]}}, wc_r8_z3_neg}) + $signed({{1{wc_r8_c0[8]}}, wc_r8_c0});
  wire signed [9:0] wc_sum_r8_l1_0 = $signed(wc_sum_r8_l0_0) + $signed({{1{wc_r8_c5[8]}}, wc_r8_c5});
  assign o_partial_flat[8*PW +: PW] = $unsigned($signed({{2{wc_sum_r8_l1_0[9]}}, wc_sum_r8_l1_0}));

  wire signed [9:0] wc_r9_z14_neg = -($signed({{1{z_14[8]}}, z_14}));
  wire signed [9:0] wc_sum_r9_l0_0 = $signed({{1{z_0[8]}}, z_0}) + $signed(wc_r9_z14_neg);
  assign o_partial_flat[9*PW +: PW] = $unsigned($signed({{2{wc_sum_r9_l0_0[9]}}, wc_sum_r9_l0_0}));

  wire signed [9:0] wc_r10_z1_neg = -($signed({{1{z_1[8]}}, z_1}));
  wire signed [9:0] wc_sum_r10_l0_0 = $signed(wc_r10_z1_neg) + $signed({{1{z_13[8]}}, z_13});
  wire signed [10:0] wc_sum_r10_l1_0 = $signed({{1{wc_sum_r10_l0_0[9]}}, wc_sum_r10_l0_0}) + $signed({{2{z_16[8]}}, z_16});
  assign o_partial_flat[10*PW +: PW] = $unsigned($signed({{1{wc_sum_r10_l1_0[10]}}, wc_sum_r10_l1_0}));

  wire signed [8:0] wc_r11_z10_neg = -($signed(z_10));
  wire signed [9:0] wc_r11_z11_neg = -($signed({{1{z_11[8]}}, z_11}));
  wire signed [7:0] wc_r11_c7 = $signed(x_7);
  wire signed [9:0] wc_sum_r11_l0_0 = $signed({{1{wc_r11_z10_neg[8]}}, wc_r11_z10_neg}) + $signed(wc_r11_z11_neg);
  wire signed [10:0] wc_sum_r11_l1_0 = $signed({{1{wc_sum_r11_l0_0[9]}}, wc_sum_r11_l0_0}) + $signed({{3{wc_r11_c7[7]}}, wc_r11_c7});
  assign o_partial_flat[11*PW +: PW] = $unsigned($signed({{1{wc_sum_r11_l1_0[10]}}, wc_sum_r11_l1_0}));

  wire signed [8:0] wc_r12_c4 = -($signed({{1{x_4[7]}}, x_4}));
  wire signed [9:0] wc_sum_r12_l0_0 = $signed({{1{z_0[8]}}, z_0}) + $signed({{1{z_7[8]}}, z_7});
  wire signed [10:0] wc_sum_r12_l1_0 = $signed({{1{wc_sum_r12_l0_0[9]}}, wc_sum_r12_l0_0}) + $signed({{2{wc_r12_c4[8]}}, wc_r12_c4});
  assign o_partial_flat[12*PW +: PW] = $unsigned($signed({{1{wc_sum_r12_l1_0[10]}}, wc_sum_r12_l1_0}));

  wire signed [8:0] wc_r13_z19_neg = -($signed(z_19));
  wire signed [8:0] wc_r13_c2 = -($signed({{1{x_2[7]}}, x_2}));
  wire signed [9:0] wc_sum_r13_l0_0 = $signed({{1{z_0[8]}}, z_0}) + $signed({{1{wc_r13_z19_neg[8]}}, wc_r13_z19_neg});
  wire signed [10:0] wc_sum_r13_l1_0 = $signed({{1{wc_sum_r13_l0_0[9]}}, wc_sum_r13_l0_0}) + $signed({{2{wc_r13_c2[8]}}, wc_r13_c2});
  assign o_partial_flat[13*PW +: PW] = $unsigned($signed({{1{wc_sum_r13_l1_0[10]}}, wc_sum_r13_l1_0}));

  wire signed [7:0] wc_r14_c0 = $signed(x_0);
  wire signed [7:0] wc_r14_c7 = $signed(x_7);
  wire signed [9:0] wc_sum_r14_l0_0 = $signed({{1{z_1[8]}}, z_1}) + $signed({{2{wc_r14_c0[7]}}, wc_r14_c0});
  wire signed [9:0] wc_sum_r14_l1_0 = $signed(wc_sum_r14_l0_0) + $signed({{2{wc_r14_c7[7]}}, wc_r14_c7});
  assign o_partial_flat[14*PW +: PW] = $unsigned($signed({{2{wc_sum_r14_l1_0[9]}}, wc_sum_r14_l1_0}));

  wire signed [8:0] wc_r15_z0_neg = -($signed(z_0));
  wire signed [9:0] wc_sum_r15_l0_0 = $signed({{1{wc_r15_z0_neg[8]}}, wc_r15_z0_neg}) + $signed({{1{z_19[8]}}, z_19});
  assign o_partial_flat[15*PW +: PW] = $unsigned($signed({{2{wc_sum_r15_l0_0[9]}}, wc_sum_r15_l0_0}));

  wire signed [7:0] wc_r16_c0 = $signed(x_0);
  wire signed [9:0] wc_sum_r16_l0_0 = $signed({{1{z_0[8]}}, z_0}) + $signed({{1{z_8[8]}}, z_8});
  wire signed [10:0] wc_sum_r16_l1_0 = $signed({{1{wc_sum_r16_l0_0[9]}}, wc_sum_r16_l0_0}) + $signed({{3{wc_r16_c0[7]}}, wc_r16_c0});
  assign o_partial_flat[16*PW +: PW] = $unsigned($signed({{1{wc_sum_r16_l1_0[10]}}, wc_sum_r16_l1_0}));

  wire signed [9:0] wc_r17_z24_neg = -($signed({{1{z_24[8]}}, z_24}));
  wire signed [9:0] wc_sum_r17_l0_0 = $signed({{1{z_1[8]}}, z_1}) + $signed({{1{z_4[8]}}, z_4});
  wire signed [10:0] wc_sum_r17_l1_0 = $signed({{1{wc_sum_r17_l0_0[9]}}, wc_sum_r17_l0_0}) + $signed({{1{wc_r17_z24_neg[9]}}, wc_r17_z24_neg});
  assign o_partial_flat[17*PW +: PW] = $unsigned($signed({{1{wc_sum_r17_l1_0[10]}}, wc_sum_r17_l1_0}));

  wire signed [9:0] wc_r18_z1_neg = -($signed({{1{z_1[8]}}, z_1}));
  wire signed [9:0] wc_r18_z11_neg = -($signed({{1{z_11[8]}}, z_11}));
  wire signed [9:0] wc_sum_r18_l0_0 = $signed(wc_r18_z1_neg) + $signed({{1{z_2[8]}}, z_2});
  wire signed [10:0] wc_sum_r18_l1_0 = $signed({{1{wc_sum_r18_l0_0[9]}}, wc_sum_r18_l0_0}) + $signed({{1{wc_r18_z11_neg[9]}}, wc_r18_z11_neg});
  assign o_partial_flat[18*PW +: PW] = $unsigned($signed({{1{wc_sum_r18_l1_0[10]}}, wc_sum_r18_l1_0}));

  wire signed [9:0] wc_r19_z9_neg = -($signed({{1{z_9[8]}}, z_9}));
  wire signed [8:0] wc_r19_z17_neg = -($signed(z_17));
  wire signed [9:0] wc_sum_r19_l0_0 = $signed(wc_r19_z9_neg) + $signed({{1{wc_r19_z17_neg[8]}}, wc_r19_z17_neg});
  assign o_partial_flat[19*PW +: PW] = $unsigned($signed({{2{wc_sum_r19_l0_0[9]}}, wc_sum_r19_l0_0}));

  wire signed [9:0] wc_r20_z1_neg = -($signed({{1{z_1[8]}}, z_1}));
  wire signed [8:0] wc_r20_z3_neg = -($signed(z_3));
  wire signed [9:0] wc_sum_r20_l0_0 = $signed(wc_r20_z1_neg) + $signed({{1{wc_r20_z3_neg[8]}}, wc_r20_z3_neg});
  wire signed [10:0] wc_sum_r20_l1_0 = $signed({{1{wc_sum_r20_l0_0[9]}}, wc_sum_r20_l0_0}) + $signed({{2{z_22[8]}}, z_22});
  assign o_partial_flat[20*PW +: PW] = $unsigned($signed({{1{wc_sum_r20_l1_0[10]}}, wc_sum_r20_l1_0}));

  wire signed [9:0] wc_r21_z4_neg = -($signed({{1{z_4[8]}}, z_4}));
  wire signed [8:0] wc_r21_c1 = -($signed({{1{x_1[7]}}, x_1}));
  wire signed [8:0] wc_r21_c4 = -($signed({{1{x_4[7]}}, x_4}));
  wire signed [9:0] wc_sum_r21_l0_0 = $signed(wc_r21_z4_neg) + $signed({{1{z_20[8]}}, z_20});
  wire signed [9:0] wc_sum_r21_l0_1 = $signed({{1{wc_r21_c1[8]}}, wc_r21_c1}) + $signed({{1{wc_r21_c4[8]}}, wc_r21_c4});
  wire signed [10:0] wc_sum_r21_l1_0 = $signed({{1{wc_sum_r21_l0_0[9]}}, wc_sum_r21_l0_0}) + $signed({{1{wc_sum_r21_l0_1[9]}}, wc_sum_r21_l0_1});
  assign o_partial_flat[21*PW +: PW] = $unsigned($signed({{1{wc_sum_r21_l1_0[10]}}, wc_sum_r21_l1_0}));

  wire signed [8:0] wc_r22_z2_neg = -($signed(z_2));
  wire signed [9:0] wc_r22_z4_neg = -($signed({{1{z_4[8]}}, z_4}));
  wire signed [9:0] wc_sum_r22_l0_0 = $signed({{1{wc_r22_z2_neg[8]}}, wc_r22_z2_neg}) + $signed(wc_r22_z4_neg);
  wire signed [10:0] wc_sum_r22_l1_0 = $signed({{1{wc_sum_r22_l0_0[9]}}, wc_sum_r22_l0_0}) + $signed({{2{z_24[8]}}, z_24});
  assign o_partial_flat[22*PW +: PW] = $unsigned($signed({{1{wc_sum_r22_l1_0[10]}}, wc_sum_r22_l1_0}));

  wire signed [9:0] wc_r23_z11_neg = -($signed({{1{z_11[8]}}, z_11}));
  wire signed [7:0] wc_r23_c0 = $signed(x_0);
  wire signed [7:0] wc_r23_c3 = $signed(x_3);
  wire signed [9:0] wc_sum_r23_l0_0 = $signed({{1{z_1[8]}}, z_1}) + $signed(wc_r23_z11_neg);
  wire signed [8:0] wc_sum_r23_l0_1 = $signed({{1{wc_r23_c0[7]}}, wc_r23_c0}) + $signed({{1{wc_r23_c3[7]}}, wc_r23_c3});
  wire signed [10:0] wc_sum_r23_l1_0 = $signed({{1{wc_sum_r23_l0_0[9]}}, wc_sum_r23_l0_0}) + $signed({{2{wc_sum_r23_l0_1[8]}}, wc_sum_r23_l0_1});
  assign o_partial_flat[23*PW +: PW] = $unsigned($signed({{1{wc_sum_r23_l1_0[10]}}, wc_sum_r23_l1_0}));

  wire signed [8:0] wc_r24_z0_neg = -($signed(z_0));
  wire signed [8:0] wc_r24_c0 = -($signed({{1{x_0[7]}}, x_0}));
  wire signed [8:0] wc_r24_c2 = -($signed({{1{x_2[7]}}, x_2}));
  wire signed [9:0] wc_sum_r24_l0_0 = $signed({{1{wc_r24_z0_neg[8]}}, wc_r24_z0_neg}) + $signed({{1{wc_r24_c0[8]}}, wc_r24_c0});
  wire signed [9:0] wc_sum_r24_l1_0 = $signed(wc_sum_r24_l0_0) + $signed({{1{wc_r24_c2[8]}}, wc_r24_c2});
  assign o_partial_flat[24*PW +: PW] = $unsigned($signed({{2{wc_sum_r24_l1_0[9]}}, wc_sum_r24_l1_0}));

  wire signed [8:0] wc_r25_z0_neg = -($signed(z_0));
  wire signed [8:0] wc_r25_c4 = -($signed({{1{x_4[7]}}, x_4}));
  wire signed [9:0] wc_sum_r25_l0_0 = $signed({{1{wc_r25_z0_neg[8]}}, wc_r25_z0_neg}) + $signed({{1{z_6[8]}}, z_6});
  wire signed [10:0] wc_sum_r25_l1_0 = $signed({{1{wc_sum_r25_l0_0[9]}}, wc_sum_r25_l0_0}) + $signed({{2{wc_r25_c4[8]}}, wc_r25_c4});
  assign o_partial_flat[25*PW +: PW] = $unsigned($signed({{1{wc_sum_r25_l1_0[10]}}, wc_sum_r25_l1_0}));

  wire signed [8:0] wc_r26_z2_neg = -($signed(z_2));
  wire signed [8:0] wc_r26_c4 = -($signed({{1{x_4[7]}}, x_4}));
  wire signed [9:0] wc_sum_r26_l0_0 = $signed({{1{wc_r26_z2_neg[8]}}, wc_r26_z2_neg}) + $signed({{1{z_15[8]}}, z_15});
  wire signed [10:0] wc_sum_r26_l1_0 = $signed({{1{wc_sum_r26_l0_0[9]}}, wc_sum_r26_l0_0}) + $signed({{2{wc_r26_c4[8]}}, wc_r26_c4});
  assign o_partial_flat[26*PW +: PW] = $unsigned($signed({{1{wc_sum_r26_l1_0[10]}}, wc_sum_r26_l1_0}));

  wire signed [9:0] wc_r27_z7_neg = -($signed({{1{z_7[8]}}, z_7}));
  wire signed [9:0] wc_r27_z16_neg = -($signed({{1{z_16[8]}}, z_16}));
  wire signed [7:0] wc_r27_c4 = $signed(x_4);
  wire signed [8:0] wc_r27_c5 = -($signed({{1{x_5[7]}}, x_5}));
  wire signed [10:0] wc_sum_r27_l0_0 = $signed({{1{wc_r27_z7_neg[9]}}, wc_r27_z7_neg}) + $signed({{1{wc_r27_z16_neg[9]}}, wc_r27_z16_neg});
  wire signed [8:0] wc_sum_r27_l0_1 = $signed({{1{wc_r27_c4[7]}}, wc_r27_c4}) + $signed(wc_r27_c5);
  wire signed [10:0] wc_sum_r27_l1_0 = $signed(wc_sum_r27_l0_0) + $signed({{2{wc_sum_r27_l0_1[8]}}, wc_sum_r27_l0_1});
  assign o_partial_flat[27*PW +: PW] = $unsigned($signed({{1{wc_sum_r27_l1_0[10]}}, wc_sum_r27_l1_0}));

  wire signed [9:0] wc_r28_z1_neg = -($signed({{1{z_1[8]}}, z_1}));
  wire signed [8:0] wc_r28_c5 = -($signed({{1{x_5[7]}}, x_5}));
  wire signed [9:0] wc_sum_r28_l0_0 = $signed(wc_r28_z1_neg) + $signed({{1{z_2[8]}}, z_2});
  wire signed [9:0] wc_sum_r28_l0_1 = $signed({{1{z_6[8]}}, z_6}) + $signed({{1{wc_r28_c5[8]}}, wc_r28_c5});
  wire signed [10:0] wc_sum_r28_l1_0 = $signed({{1{wc_sum_r28_l0_0[9]}}, wc_sum_r28_l0_0}) + $signed({{1{wc_sum_r28_l0_1[9]}}, wc_sum_r28_l0_1});
  assign o_partial_flat[28*PW +: PW] = $unsigned($signed({{1{wc_sum_r28_l1_0[10]}}, wc_sum_r28_l1_0}));

  wire signed [9:0] wc_r29_z8_neg = -($signed({{1{z_8[8]}}, z_8}));
  wire signed [8:0] wc_r29_z17_neg = -($signed(z_17));
  wire signed [9:0] wc_sum_r29_l0_0 = $signed({{1{z_0[8]}}, z_0}) + $signed(wc_r29_z8_neg);
  wire signed [10:0] wc_sum_r29_l1_0 = $signed({{1{wc_sum_r29_l0_0[9]}}, wc_sum_r29_l0_0}) + $signed({{2{wc_r29_z17_neg[8]}}, wc_r29_z17_neg});
  assign o_partial_flat[29*PW +: PW] = $unsigned($signed({{1{wc_sum_r29_l1_0[10]}}, wc_sum_r29_l1_0}));

  wire signed [8:0] wc_r30_z3_neg = -($signed(z_3));
  wire signed [9:0] wc_r30_z15_neg = -($signed({{1{z_15[8]}}, z_15}));
  wire signed [9:0] wc_sum_r30_l0_0 = $signed({{1{wc_r30_z3_neg[8]}}, wc_r30_z3_neg}) + $signed({{1{z_8[8]}}, z_8});
  wire signed [10:0] wc_sum_r30_l1_0 = $signed({{1{wc_sum_r30_l0_0[9]}}, wc_sum_r30_l0_0}) + $signed({{1{wc_r30_z15_neg[9]}}, wc_r30_z15_neg});
  assign o_partial_flat[30*PW +: PW] = $unsigned($signed({{1{wc_sum_r30_l1_0[10]}}, wc_sum_r30_l1_0}));

  wire signed [8:0] wc_r31_z2_neg = -($signed(z_2));
  wire signed [9:0] wc_sum_r31_l0_0 = $signed({{1{z_1[8]}}, z_1}) + $signed({{1{wc_r31_z2_neg[8]}}, wc_r31_z2_neg});
  wire signed [10:0] wc_sum_r31_l1_0 = $signed({{1{wc_sum_r31_l0_0[9]}}, wc_sum_r31_l0_0}) + $signed({{2{z_13[8]}}, z_13});
  assign o_partial_flat[31*PW +: PW] = $unsigned($signed({{1{wc_sum_r31_l1_0[10]}}, wc_sum_r31_l1_0}));

  wire signed [9:0] wc_r32_z9_neg = -($signed({{1{z_9[8]}}, z_9}));
  wire signed [7:0] wc_r32_c6 = $signed(x_6);
  wire signed [9:0] wc_sum_r32_l0_0 = $signed(wc_r32_z9_neg) + $signed({{1{z_11[8]}}, z_11});
  wire signed [10:0] wc_sum_r32_l1_0 = $signed({{1{wc_sum_r32_l0_0[9]}}, wc_sum_r32_l0_0}) + $signed({{3{wc_r32_c6[7]}}, wc_r32_c6});
  assign o_partial_flat[32*PW +: PW] = $unsigned($signed({{1{wc_sum_r32_l1_0[10]}}, wc_sum_r32_l1_0}));

  wire signed [7:0] wc_r33_c7 = $signed(x_7);
  wire signed [9:0] wc_sum_r33_l0_0 = $signed({{1{z_4[8]}}, z_4}) + $signed({{1{z_14[8]}}, z_14});
  wire signed [10:0] wc_sum_r33_l1_0 = $signed({{1{wc_sum_r33_l0_0[9]}}, wc_sum_r33_l0_0}) + $signed({{3{wc_r33_c7[7]}}, wc_r33_c7});
  assign o_partial_flat[33*PW +: PW] = $unsigned($signed({{1{wc_sum_r33_l1_0[10]}}, wc_sum_r33_l1_0}));

  wire signed [9:0] wc_r34_z13_neg = -($signed({{1{z_13[8]}}, z_13}));
  wire signed [8:0] wc_r34_c0 = -($signed({{1{x_0[7]}}, x_0}));
  wire signed [7:0] wc_r34_c5 = $signed(x_5);
  wire signed [9:0] wc_sum_r34_l0_0 = $signed({{1{z_5[8]}}, z_5}) + $signed(wc_r34_z13_neg);
  wire signed [8:0] wc_sum_r34_l0_1 = $signed(wc_r34_c0) + $signed({{1{wc_r34_c5[7]}}, wc_r34_c5});
  wire signed [10:0] wc_sum_r34_l1_0 = $signed({{1{wc_sum_r34_l0_0[9]}}, wc_sum_r34_l0_0}) + $signed({{2{wc_sum_r34_l0_1[8]}}, wc_sum_r34_l0_1});
  assign o_partial_flat[34*PW +: PW] = $unsigned($signed({{1{wc_sum_r34_l1_0[10]}}, wc_sum_r34_l1_0}));

  wire signed [8:0] wc_r35_z0_neg = -($signed(z_0));
  wire signed [9:0] wc_sum_r35_l0_0 = $signed({{1{wc_r35_z0_neg[8]}}, wc_r35_z0_neg}) + $signed({{1{z_5[8]}}, z_5});
  assign o_partial_flat[35*PW +: PW] = $unsigned($signed({{2{wc_sum_r35_l0_0[9]}}, wc_sum_r35_l0_0}));

  wire signed [8:0] wc_r36_z0_neg = -($signed(z_0));
  wire signed [9:0] wc_r36_z1_neg = -($signed({{1{z_1[8]}}, z_1}));
  wire signed [9:0] wc_r36_z6_neg = -($signed({{1{z_6[8]}}, z_6}));
  wire signed [8:0] wc_r36_c0 = -($signed({{1{x_0[7]}}, x_0}));
  wire signed [9:0] wc_sum_r36_l0_0 = $signed({{1{wc_r36_z0_neg[8]}}, wc_r36_z0_neg}) + $signed(wc_r36_z1_neg);
  wire signed [9:0] wc_sum_r36_l0_1 = $signed(wc_r36_z6_neg) + $signed({{1{wc_r36_c0[8]}}, wc_r36_c0});
  wire signed [10:0] wc_sum_r36_l1_0 = $signed({{1{wc_sum_r36_l0_0[9]}}, wc_sum_r36_l0_0}) + $signed({{1{wc_sum_r36_l0_1[9]}}, wc_sum_r36_l0_1});
  assign o_partial_flat[36*PW +: PW] = $unsigned($signed({{1{wc_sum_r36_l1_0[10]}}, wc_sum_r36_l1_0}));

  wire signed [9:0] wc_r37_z1_neg = -($signed({{1{z_1[8]}}, z_1}));
  wire signed [8:0] wc_r37_z2_neg = -($signed(z_2));
  wire signed [8:0] wc_r37_c2 = -($signed({{1{x_2[7]}}, x_2}));
  wire signed [9:0] wc_sum_r37_l0_0 = $signed(wc_r37_z1_neg) + $signed({{1{wc_r37_z2_neg[8]}}, wc_r37_z2_neg});
  wire signed [9:0] wc_sum_r37_l0_1 = $signed({{1{z_13[8]}}, z_13}) + $signed({{1{wc_r37_c2[8]}}, wc_r37_c2});
  wire signed [10:0] wc_sum_r37_l1_0 = $signed({{1{wc_sum_r37_l0_0[9]}}, wc_sum_r37_l0_0}) + $signed({{1{wc_sum_r37_l0_1[9]}}, wc_sum_r37_l0_1});
  assign o_partial_flat[37*PW +: PW] = $unsigned($signed({{1{wc_sum_r37_l1_0[10]}}, wc_sum_r37_l1_0}));

  wire signed [9:0] wc_r38_z9_neg = -($signed({{1{z_9[8]}}, z_9}));
  wire signed [7:0] wc_r38_c7 = $signed(x_7);
  wire signed [9:0] wc_sum_r38_l0_0 = $signed({{1{z_3[8]}}, z_3}) + $signed(wc_r38_z9_neg);
  wire signed [9:0] wc_sum_r38_l0_1 = $signed({{1{z_14[8]}}, z_14}) + $signed({{2{wc_r38_c7[7]}}, wc_r38_c7});
  wire signed [10:0] wc_sum_r38_l1_0 = $signed({{1{wc_sum_r38_l0_0[9]}}, wc_sum_r38_l0_0}) + $signed({{1{wc_sum_r38_l0_1[9]}}, wc_sum_r38_l0_1});
  assign o_partial_flat[38*PW +: PW] = $unsigned($signed({{1{wc_sum_r38_l1_0[10]}}, wc_sum_r38_l1_0}));

  wire signed [8:0] wc_r39_z0_neg = -($signed(z_0));
  wire signed [9:0] wc_r39_z7_neg = -($signed({{1{z_7[8]}}, z_7}));
  wire signed [9:0] wc_sum_r39_l0_0 = $signed({{1{wc_r39_z0_neg[8]}}, wc_r39_z0_neg}) + $signed(wc_r39_z7_neg);
  wire signed [10:0] wc_sum_r39_l1_0 = $signed({{1{wc_sum_r39_l0_0[9]}}, wc_sum_r39_l0_0}) + $signed({{2{z_21[8]}}, z_21});
  assign o_partial_flat[39*PW +: PW] = $unsigned($signed({{1{wc_sum_r39_l1_0[10]}}, wc_sum_r39_l1_0}));

  wire signed [9:0] wc_r40_z8_neg = -($signed({{1{z_8[8]}}, z_8}));
  wire signed [9:0] wc_sum_r40_l0_0 = $signed({{1{z_2[8]}}, z_2}) + $signed({{1{z_7[8]}}, z_7});
  wire signed [10:0] wc_sum_r40_l1_0 = $signed({{1{wc_sum_r40_l0_0[9]}}, wc_sum_r40_l0_0}) + $signed({{1{wc_r40_z8_neg[9]}}, wc_r40_z8_neg});
  assign o_partial_flat[40*PW +: PW] = $unsigned($signed({{1{wc_sum_r40_l1_0[10]}}, wc_sum_r40_l1_0}));

  wire signed [8:0] wc_r41_z2_neg = -($signed(z_2));
  wire signed [9:0] wc_sum_r41_l0_0 = $signed({{1{wc_r41_z2_neg[8]}}, wc_r41_z2_neg}) + $signed({{1{z_4[8]}}, z_4});
  wire signed [9:0] wc_sum_r41_l0_1 = $signed({{1{z_8[8]}}, z_8}) + $signed({{1{z_23[8]}}, z_23});
  wire signed [10:0] wc_sum_r41_l1_0 = $signed({{1{wc_sum_r41_l0_0[9]}}, wc_sum_r41_l0_0}) + $signed({{1{wc_sum_r41_l0_1[9]}}, wc_sum_r41_l0_1});
  assign o_partial_flat[41*PW +: PW] = $unsigned($signed({{1{wc_sum_r41_l1_0[10]}}, wc_sum_r41_l1_0}));

  wire signed [9:0] wc_r42_z4_neg = -($signed({{1{z_4[8]}}, z_4}));
  wire signed [9:0] wc_r42_z8_neg = -($signed({{1{z_8[8]}}, z_8}));
  wire signed [10:0] wc_sum_r42_l0_0 = $signed({{1{wc_r42_z4_neg[9]}}, wc_r42_z4_neg}) + $signed({{1{wc_r42_z8_neg[9]}}, wc_r42_z8_neg});
  assign o_partial_flat[42*PW +: PW] = $unsigned($signed({{1{wc_sum_r42_l0_0[10]}}, wc_sum_r42_l0_0}));

  wire signed [8:0] wc_r43_z0_neg = -($signed(z_0));
  wire signed [9:0] wc_r43_z4_neg = -($signed({{1{z_4[8]}}, z_4}));
  wire signed [8:0] wc_r43_z19_neg = -($signed(z_19));
  wire signed [9:0] wc_sum_r43_l0_0 = $signed({{1{wc_r43_z0_neg[8]}}, wc_r43_z0_neg}) + $signed(wc_r43_z4_neg);
  wire signed [10:0] wc_sum_r43_l1_0 = $signed({{1{wc_sum_r43_l0_0[9]}}, wc_sum_r43_l0_0}) + $signed({{2{wc_r43_z19_neg[8]}}, wc_r43_z19_neg});
  assign o_partial_flat[43*PW +: PW] = $unsigned($signed({{1{wc_sum_r43_l1_0[10]}}, wc_sum_r43_l1_0}));

  wire signed [8:0] wc_r44_z2_neg = -($signed(z_2));
  wire signed [9:0] wc_r44_z8_neg = -($signed({{1{z_8[8]}}, z_8}));
  wire signed [9:0] wc_sum_r44_l0_0 = $signed({{1{wc_r44_z2_neg[8]}}, wc_r44_z2_neg}) + $signed({{1{z_7[8]}}, z_7});
  wire signed [10:0] wc_sum_r44_l1_0 = $signed({{1{wc_sum_r44_l0_0[9]}}, wc_sum_r44_l0_0}) + $signed({{1{wc_r44_z8_neg[9]}}, wc_r44_z8_neg});
  assign o_partial_flat[44*PW +: PW] = $unsigned($signed({{1{wc_sum_r44_l1_0[10]}}, wc_sum_r44_l1_0}));

  wire signed [9:0] wc_r45_z4_neg = -($signed({{1{z_4[8]}}, z_4}));
  wire signed [9:0] wc_r45_z12_neg = -($signed({{1{z_12[8]}}, z_12}));
  wire signed [7:0] wc_r45_c6 = $signed(x_6);
  wire signed [9:0] wc_sum_r45_l0_0 = $signed({{1{z_0[8]}}, z_0}) + $signed(wc_r45_z4_neg);
  wire signed [9:0] wc_sum_r45_l0_1 = $signed(wc_r45_z12_neg) + $signed({{2{wc_r45_c6[7]}}, wc_r45_c6});
  wire signed [10:0] wc_sum_r45_l1_0 = $signed({{1{wc_sum_r45_l0_0[9]}}, wc_sum_r45_l0_0}) + $signed({{1{wc_sum_r45_l0_1[9]}}, wc_sum_r45_l0_1});
  assign o_partial_flat[45*PW +: PW] = $unsigned($signed({{1{wc_sum_r45_l1_0[10]}}, wc_sum_r45_l1_0}));

  wire signed [7:0] wc_r46_c1 = $signed(x_1);
  wire signed [8:0] wc_r46_c7 = -($signed({{1{x_7[7]}}, x_7}));
  wire signed [9:0] wc_sum_r46_l0_0 = $signed({{1{z_1[8]}}, z_1}) + $signed({{1{z_11[8]}}, z_11});
  wire signed [8:0] wc_sum_r46_l0_1 = $signed({{1{wc_r46_c1[7]}}, wc_r46_c1}) + $signed(wc_r46_c7);
  wire signed [10:0] wc_sum_r46_l1_0 = $signed({{1{wc_sum_r46_l0_0[9]}}, wc_sum_r46_l0_0}) + $signed({{2{wc_sum_r46_l0_1[8]}}, wc_sum_r46_l0_1});
  assign o_partial_flat[46*PW +: PW] = $unsigned($signed({{1{wc_sum_r46_l1_0[10]}}, wc_sum_r46_l1_0}));

  wire signed [8:0] wc_r47_z3_neg = -($signed(z_3));
  wire signed [9:0] wc_r47_z7_neg = -($signed({{1{z_7[8]}}, z_7}));
  wire signed [8:0] wc_r47_c0 = -($signed({{1{x_0[7]}}, x_0}));
  wire signed [9:0] wc_sum_r47_l0_0 = $signed({{1{wc_r47_z3_neg[8]}}, wc_r47_z3_neg}) + $signed(wc_r47_z7_neg);
  wire signed [10:0] wc_sum_r47_l1_0 = $signed({{1{wc_sum_r47_l0_0[9]}}, wc_sum_r47_l0_0}) + $signed({{2{wc_r47_c0[8]}}, wc_r47_c0});
  assign o_partial_flat[47*PW +: PW] = $unsigned($signed({{1{wc_sum_r47_l1_0[10]}}, wc_sum_r47_l1_0}));

  wire signed [8:0] wc_r48_z0_neg = -($signed(z_0));
  wire signed [9:0] wc_r48_z14_neg = -($signed({{1{z_14[8]}}, z_14}));
  wire signed [7:0] wc_r48_c7 = $signed(x_7);
  wire signed [9:0] wc_sum_r48_l0_0 = $signed({{1{wc_r48_z0_neg[8]}}, wc_r48_z0_neg}) + $signed({{1{z_4[8]}}, z_4});
  wire signed [9:0] wc_sum_r48_l0_1 = $signed(wc_r48_z14_neg) + $signed({{2{wc_r48_c7[7]}}, wc_r48_c7});
  wire signed [10:0] wc_sum_r48_l1_0 = $signed({{1{wc_sum_r48_l0_0[9]}}, wc_sum_r48_l0_0}) + $signed({{1{wc_sum_r48_l0_1[9]}}, wc_sum_r48_l0_1});
  assign o_partial_flat[48*PW +: PW] = $unsigned($signed({{1{wc_sum_r48_l1_0[10]}}, wc_sum_r48_l1_0}));

  wire signed [8:0] wc_r49_z0_neg = -($signed(z_0));
  wire signed [7:0] wc_r49_c2 = $signed(x_2);
  wire signed [8:0] wc_r49_c7 = -($signed({{1{x_7[7]}}, x_7}));
  wire signed [9:0] wc_sum_r49_l0_0 = $signed({{1{wc_r49_z0_neg[8]}}, wc_r49_z0_neg}) + $signed({{2{wc_r49_c2[7]}}, wc_r49_c2});
  wire signed [9:0] wc_sum_r49_l1_0 = $signed(wc_sum_r49_l0_0) + $signed({{1{wc_r49_c7[8]}}, wc_r49_c7});
  assign o_partial_flat[49*PW +: PW] = $unsigned($signed({{2{wc_sum_r49_l1_0[9]}}, wc_sum_r49_l1_0}));

  wire signed [9:0] wc_r50_z4_neg = -($signed({{1{z_4[8]}}, z_4}));
  wire signed [8:0] wc_r50_c0 = -($signed({{1{x_0[7]}}, x_0}));
  wire signed [9:0] wc_sum_r50_l0_0 = $signed({{1{z_1[8]}}, z_1}) + $signed(wc_r50_z4_neg);
  wire signed [9:0] wc_sum_r50_l0_1 = $signed({{1{z_18[8]}}, z_18}) + $signed({{1{wc_r50_c0[8]}}, wc_r50_c0});
  wire signed [10:0] wc_sum_r50_l1_0 = $signed({{1{wc_sum_r50_l0_0[9]}}, wc_sum_r50_l0_0}) + $signed({{1{wc_sum_r50_l0_1[9]}}, wc_sum_r50_l0_1});
  assign o_partial_flat[50*PW +: PW] = $unsigned($signed({{1{wc_sum_r50_l1_0[10]}}, wc_sum_r50_l1_0}));

  wire signed [8:0] wc_r51_z0_neg = -($signed(z_0));
  wire signed [9:0] wc_sum_r51_l0_0 = $signed({{1{wc_r51_z0_neg[8]}}, wc_r51_z0_neg}) + $signed({{1{z_1[8]}}, z_1});
  wire signed [10:0] wc_sum_r51_l1_0 = $signed({{1{wc_sum_r51_l0_0[9]}}, wc_sum_r51_l0_0}) + $signed({{2{z_22[8]}}, z_22});
  assign o_partial_flat[51*PW +: PW] = $unsigned($signed({{1{wc_sum_r51_l1_0[10]}}, wc_sum_r51_l1_0}));

  wire signed [9:0] wc_r52_z4_neg = -($signed({{1{z_4[8]}}, z_4}));
  wire signed [9:0] wc_r52_z20_neg = -($signed({{1{z_20[8]}}, z_20}));
  wire signed [7:0] wc_r52_c0 = $signed(x_0);
  wire signed [10:0] wc_sum_r52_l0_0 = $signed({{1{wc_r52_z4_neg[9]}}, wc_r52_z4_neg}) + $signed({{1{wc_r52_z20_neg[9]}}, wc_r52_z20_neg});
  wire signed [10:0] wc_sum_r52_l1_0 = $signed(wc_sum_r52_l0_0) + $signed({{3{wc_r52_c0[7]}}, wc_r52_c0});
  assign o_partial_flat[52*PW +: PW] = $unsigned($signed({{1{wc_sum_r52_l1_0[10]}}, wc_sum_r52_l1_0}));

  wire signed [9:0] wc_r53_z1_neg = -($signed({{1{z_1[8]}}, z_1}));
  wire signed [9:0] wc_r53_z4_neg = -($signed({{1{z_4[8]}}, z_4}));
  wire signed [8:0] wc_r53_c7 = -($signed({{1{x_7[7]}}, x_7}));
  wire signed [9:0] wc_sum_r53_l0_0 = $signed({{1{z_0[8]}}, z_0}) + $signed(wc_r53_z1_neg);
  wire signed [9:0] wc_sum_r53_l0_1 = $signed(wc_r53_z4_neg) + $signed({{1{wc_r53_c7[8]}}, wc_r53_c7});
  wire signed [10:0] wc_sum_r53_l1_0 = $signed({{1{wc_sum_r53_l0_0[9]}}, wc_sum_r53_l0_0}) + $signed({{1{wc_sum_r53_l0_1[9]}}, wc_sum_r53_l0_1});
  assign o_partial_flat[53*PW +: PW] = $unsigned($signed({{1{wc_sum_r53_l1_0[10]}}, wc_sum_r53_l1_0}));

  wire signed [8:0] wc_r54_z0_neg = -($signed(z_0));
  wire signed [9:0] wc_r54_z8_neg = -($signed({{1{z_8[8]}}, z_8}));
  wire signed [8:0] wc_r54_c0 = -($signed({{1{x_0[7]}}, x_0}));
  wire signed [9:0] wc_sum_r54_l0_0 = $signed({{1{wc_r54_z0_neg[8]}}, wc_r54_z0_neg}) + $signed({{1{z_7[8]}}, z_7});
  wire signed [9:0] wc_sum_r54_l0_1 = $signed(wc_r54_z8_neg) + $signed({{1{wc_r54_c0[8]}}, wc_r54_c0});
  wire signed [10:0] wc_sum_r54_l1_0 = $signed({{1{wc_sum_r54_l0_0[9]}}, wc_sum_r54_l0_0}) + $signed({{1{wc_sum_r54_l0_1[9]}}, wc_sum_r54_l0_1});
  assign o_partial_flat[54*PW +: PW] = $unsigned($signed({{1{wc_sum_r54_l1_0[10]}}, wc_sum_r54_l1_0}));

  wire signed [9:0] wc_r55_z5_neg = -($signed({{1{z_5[8]}}, z_5}));
  wire signed [7:0] wc_r55_c6 = $signed(x_6);
  wire signed [8:0] wc_r55_c7 = -($signed({{1{x_7[7]}}, x_7}));
  wire signed [9:0] wc_sum_r55_l0_0 = $signed({{1{z_2[8]}}, z_2}) + $signed(wc_r55_z5_neg);
  wire signed [8:0] wc_sum_r55_l0_1 = $signed({{1{wc_r55_c6[7]}}, wc_r55_c6}) + $signed(wc_r55_c7);
  wire signed [10:0] wc_sum_r55_l1_0 = $signed({{1{wc_sum_r55_l0_0[9]}}, wc_sum_r55_l0_0}) + $signed({{2{wc_sum_r55_l0_1[8]}}, wc_sum_r55_l0_1});
  assign o_partial_flat[55*PW +: PW] = $unsigned($signed({{1{wc_sum_r55_l1_0[10]}}, wc_sum_r55_l1_0}));

  wire signed [8:0] wc_r56_z3_neg = -($signed(z_3));
  wire signed [8:0] wc_r56_z10_neg = -($signed(z_10));
  wire signed [7:0] wc_r56_c7 = $signed(x_7);
  wire signed [9:0] wc_sum_r56_l0_0 = $signed({{1{z_1[8]}}, z_1}) + $signed({{1{wc_r56_z3_neg[8]}}, wc_r56_z3_neg});
  wire signed [9:0] wc_sum_r56_l0_1 = $signed({{1{wc_r56_z10_neg[8]}}, wc_r56_z10_neg}) + $signed({{2{wc_r56_c7[7]}}, wc_r56_c7});
  wire signed [10:0] wc_sum_r56_l1_0 = $signed({{1{wc_sum_r56_l0_0[9]}}, wc_sum_r56_l0_0}) + $signed({{1{wc_sum_r56_l0_1[9]}}, wc_sum_r56_l0_1});
  assign o_partial_flat[56*PW +: PW] = $unsigned($signed({{1{wc_sum_r56_l1_0[10]}}, wc_sum_r56_l1_0}));

  wire signed [9:0] wc_sum_r57_l0_0 = $signed({{1{z_1[8]}}, z_1}) + $signed({{1{z_4[8]}}, z_4});
  wire signed [9:0] wc_sum_r57_l0_1 = $signed({{1{z_16[8]}}, z_16}) + $signed({{1{z_18[8]}}, z_18});
  wire signed [10:0] wc_sum_r57_l1_0 = $signed({{1{wc_sum_r57_l0_0[9]}}, wc_sum_r57_l0_0}) + $signed({{1{wc_sum_r57_l0_1[9]}}, wc_sum_r57_l0_1});
  assign o_partial_flat[57*PW +: PW] = $unsigned($signed({{1{wc_sum_r57_l1_0[10]}}, wc_sum_r57_l1_0}));

  wire signed [9:0] wc_r58_z1_neg = -($signed({{1{z_1[8]}}, z_1}));
  wire signed [9:0] wc_r58_z4_neg = -($signed({{1{z_4[8]}}, z_4}));
  wire signed [10:0] wc_sum_r58_l0_0 = $signed({{1{wc_r58_z1_neg[9]}}, wc_r58_z1_neg}) + $signed({{1{wc_r58_z4_neg[9]}}, wc_r58_z4_neg});
  wire signed [10:0] wc_sum_r58_l1_0 = $signed(wc_sum_r58_l0_0) + $signed({{2{z_21[8]}}, z_21});
  assign o_partial_flat[58*PW +: PW] = $unsigned($signed({{1{wc_sum_r58_l1_0[10]}}, wc_sum_r58_l1_0}));

  wire signed [7:0] wc_r59_c7 = $signed(x_7);
  wire signed [9:0] wc_sum_r59_l0_0 = $signed({{1{z_1[8]}}, z_1}) + $signed({{1{z_2[8]}}, z_2});
  wire signed [9:0] wc_sum_r59_l0_1 = $signed({{1{z_4[8]}}, z_4}) + $signed({{2{wc_r59_c7[7]}}, wc_r59_c7});
  wire signed [10:0] wc_sum_r59_l1_0 = $signed({{1{wc_sum_r59_l0_0[9]}}, wc_sum_r59_l0_0}) + $signed({{1{wc_sum_r59_l0_1[9]}}, wc_sum_r59_l0_1});
  assign o_partial_flat[59*PW +: PW] = $unsigned($signed({{1{wc_sum_r59_l1_0[10]}}, wc_sum_r59_l1_0}));

  wire signed [8:0] wc_r60_z0_neg = -($signed(z_0));
  wire signed [9:0] wc_sum_r60_l0_0 = $signed({{1{wc_r60_z0_neg[8]}}, wc_r60_z0_neg}) + $signed({{1{z_1[8]}}, z_1});
  wire signed [10:0] wc_sum_r60_l1_0 = $signed({{1{wc_sum_r60_l0_0[9]}}, wc_sum_r60_l0_0}) + $signed({{2{z_10[8]}}, z_10});
  assign o_partial_flat[60*PW +: PW] = $unsigned($signed({{1{wc_sum_r60_l1_0[10]}}, wc_sum_r60_l1_0}));

  wire signed [8:0] wc_r61_z0_neg = -($signed(z_0));
  wire signed [9:0] wc_r61_z8_neg = -($signed({{1{z_8[8]}}, z_8}));
  wire signed [8:0] wc_r61_z17_neg = -($signed(z_17));
  wire signed [8:0] wc_r61_c3 = -($signed({{1{x_3[7]}}, x_3}));
  wire signed [9:0] wc_sum_r61_l0_0 = $signed({{1{wc_r61_z0_neg[8]}}, wc_r61_z0_neg}) + $signed(wc_r61_z8_neg);
  wire signed [9:0] wc_sum_r61_l0_1 = $signed({{1{wc_r61_z17_neg[8]}}, wc_r61_z17_neg}) + $signed({{1{wc_r61_c3[8]}}, wc_r61_c3});
  wire signed [10:0] wc_sum_r61_l1_0 = $signed({{1{wc_sum_r61_l0_0[9]}}, wc_sum_r61_l0_0}) + $signed({{1{wc_sum_r61_l0_1[9]}}, wc_sum_r61_l0_1});
  assign o_partial_flat[61*PW +: PW] = $unsigned($signed({{1{wc_sum_r61_l1_0[10]}}, wc_sum_r61_l1_0}));

  wire signed [8:0] wc_r62_z0_neg = -($signed(z_0));
  wire signed [9:0] wc_sum_r62_l0_0 = $signed({{1{wc_r62_z0_neg[8]}}, wc_r62_z0_neg}) + $signed({{1{z_1[8]}}, z_1});
  wire signed [9:0] wc_sum_r62_l0_1 = $signed({{1{z_6[8]}}, z_6}) + $signed({{1{z_10[8]}}, z_10});
  wire signed [10:0] wc_sum_r62_l1_0 = $signed({{1{wc_sum_r62_l0_0[9]}}, wc_sum_r62_l0_0}) + $signed({{1{wc_sum_r62_l0_1[9]}}, wc_sum_r62_l0_1});
  assign o_partial_flat[62*PW +: PW] = $unsigned($signed({{1{wc_sum_r62_l1_0[10]}}, wc_sum_r62_l1_0}));

  wire signed [8:0] wc_r63_z0_neg = -($signed(z_0));
  wire signed [9:0] wc_r63_z4_neg = -($signed({{1{z_4[8]}}, z_4}));
  wire signed [9:0] wc_sum_r63_l0_0 = $signed({{1{wc_r63_z0_neg[8]}}, wc_r63_z0_neg}) + $signed({{1{z_1[8]}}, z_1});
  wire signed [9:0] wc_sum_r63_l0_1 = $signed(wc_r63_z4_neg) + $signed({{1{z_21[8]}}, z_21});
  wire signed [10:0] wc_sum_r63_l1_0 = $signed({{1{wc_sum_r63_l0_0[9]}}, wc_sum_r63_l0_0}) + $signed({{1{wc_sum_r63_l0_1[9]}}, wc_sum_r63_l0_1});
  assign o_partial_flat[63*PW +: PW] = $unsigned($signed({{1{wc_sum_r63_l1_0[10]}}, wc_sum_r63_l1_0}));

endmodule
`default_nettype wire
