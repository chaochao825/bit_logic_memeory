`timescale 1ns/1ps
`default_nettype none
// method=cb_width_aware_signed_cse
// codebook_sha256_16=b37fd62862edddd7
module cb_width_cse_l10_down_proj_d16_k64_hb37fd62862edddd7 #(
    parameter integer XW = 8,
    parameter integer PW = 13
) (
    input  wire signed [16*XW-1:0] i_x_flat,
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
  wire signed [XW-1:0] x_8 = $signed(i_x_flat[8*XW +: XW]);
  wire signed [XW-1:0] x_9 = $signed(i_x_flat[9*XW +: XW]);
  wire signed [XW-1:0] x_10 = $signed(i_x_flat[10*XW +: XW]);
  wire signed [XW-1:0] x_11 = $signed(i_x_flat[11*XW +: XW]);
  wire signed [XW-1:0] x_12 = $signed(i_x_flat[12*XW +: XW]);
  wire signed [XW-1:0] x_13 = $signed(i_x_flat[13*XW +: XW]);
  wire signed [XW-1:0] x_14 = $signed(i_x_flat[14*XW +: XW]);
  wire signed [XW-1:0] x_15 = $signed(i_x_flat[15*XW +: XW]);

  wire signed [8:0] z_0 = $signed({x_2[XW-1], x_2}) - $signed({x_6[XW-1], x_6});
  wire signed [8:0] z_1 = $signed({x_6[XW-1], x_6}) - $signed({x_10[XW-1], x_10});
  wire signed [8:0] z_2 = $signed({x_6[XW-1], x_6}) + $signed({x_12[XW-1], x_12});
  wire signed [8:0] z_3 = $signed({x_3[XW-1], x_3}) + $signed({x_12[XW-1], x_12});
  wire signed [8:0] z_4 = $signed({x_1[XW-1], x_1}) + $signed({x_2[XW-1], x_2});
  wire signed [8:0] z_5 = $signed({x_3[XW-1], x_3}) + $signed({x_6[XW-1], x_6});
  wire signed [8:0] z_6 = $signed({x_4[XW-1], x_4}) + $signed({x_7[XW-1], x_7});
  wire signed [8:0] z_7 = $signed({x_7[XW-1], x_7}) - $signed({x_12[XW-1], x_12});
  wire signed [8:0] z_8 = $signed({x_3[XW-1], x_3}) + $signed({x_10[XW-1], x_10});
  wire signed [8:0] z_9 = $signed({x_0[XW-1], x_0}) - $signed({x_12[XW-1], x_12});
  wire signed [8:0] z_10 = $signed({x_3[XW-1], x_3}) - $signed({x_15[XW-1], x_15});
  wire signed [8:0] z_11 = $signed({x_10[XW-1], x_10}) - $signed({x_13[XW-1], x_13});
  wire signed [8:0] z_12 = $signed({x_2[XW-1], x_2}) - $signed({x_7[XW-1], x_7});
  wire signed [8:0] z_13 = $signed({x_7[XW-1], x_7}) + $signed({x_12[XW-1], x_12});
  wire signed [8:0] z_14 = $signed({x_0[XW-1], x_0}) - $signed({x_6[XW-1], x_6});
  wire signed [8:0] z_15 = $signed({x_0[XW-1], x_0}) + $signed({x_7[XW-1], x_7});
  wire signed [8:0] z_16 = $signed({x_1[XW-1], x_1}) - $signed({x_9[XW-1], x_9});
  wire signed [8:0] z_17 = $signed({x_1[XW-1], x_1}) - $signed({x_10[XW-1], x_10});
  wire signed [8:0] z_18 = $signed({x_2[XW-1], x_2}) + $signed({x_11[XW-1], x_11});
  wire signed [8:0] z_19 = $signed({x_1[XW-1], x_1}) - $signed({x_11[XW-1], x_11});
  wire signed [8:0] z_20 = $signed({x_0[XW-1], x_0}) + $signed({x_11[XW-1], x_11});
  wire signed [8:0] z_21 = $signed({x_2[XW-1], x_2}) + $signed({x_15[XW-1], x_15});
  wire signed [8:0] z_22 = $signed({x_8[XW-1], x_8}) - $signed({x_9[XW-1], x_9});
  wire signed [8:0] z_23 = $signed({x_7[XW-1], x_7}) + $signed({x_9[XW-1], x_9});
  wire signed [8:0] z_24 = $signed({x_13[XW-1], x_13}) - $signed({x_15[XW-1], x_15});
  wire signed [8:0] z_25 = $signed({x_1[XW-1], x_1}) - $signed({x_4[XW-1], x_4});
  wire signed [8:0] z_26 = $signed({x_4[XW-1], x_4}) - $signed({x_9[XW-1], x_9});
  wire signed [8:0] z_27 = $signed({x_7[XW-1], x_7}) + $signed({x_13[XW-1], x_13});
  wire signed [8:0] z_28 = $signed({x_0[XW-1], x_0}) + $signed({x_8[XW-1], x_8});
  wire signed [8:0] z_29 = $signed({x_3[XW-1], x_3}) + $signed({x_13[XW-1], x_13});
  wire signed [8:0] z_30 = $signed({x_2[XW-1], x_2}) - $signed({x_13[XW-1], x_13});
  wire signed [8:0] z_31 = $signed({x_10[XW-1], x_10}) + $signed({x_11[XW-1], x_11});
  wire signed [8:0] z_32 = $signed({x_1[XW-1], x_1}) + $signed({x_4[XW-1], x_4});
  wire signed [8:0] z_33 = $signed({x_7[XW-1], x_7}) + $signed({x_11[XW-1], x_11});
  wire signed [8:0] z_34 = $signed({x_1[XW-1], x_1}) + $signed({x_9[XW-1], x_9});
  wire signed [8:0] z_35 = $signed({x_3[XW-1], x_3}) + $signed({x_11[XW-1], x_11});
  wire signed [8:0] z_36 = $signed({x_4[XW-1], x_4}) + $signed({x_15[XW-1], x_15});
  wire signed [8:0] z_37 = $signed({x_11[XW-1], x_11}) + $signed({x_13[XW-1], x_13});
  wire signed [8:0] z_38 = $signed({x_0[XW-1], x_0}) + $signed({x_4[XW-1], x_4});
  wire signed [8:0] z_39 = $signed({x_8[XW-1], x_8}) + $signed({x_13[XW-1], x_13});
  wire signed [8:0] z_40 = $signed({x_4[XW-1], x_4}) + $signed({x_10[XW-1], x_10});
  wire signed [8:0] z_41 = $signed({x_9[XW-1], x_9}) - $signed({x_11[XW-1], x_11});
  wire signed [8:0] z_42 = $signed({x_14[XW-1], x_14}) - $signed({x_15[XW-1], x_15});
  wire signed [8:0] z_43 = $signed({x_8[XW-1], x_8}) - $signed({x_10[XW-1], x_10});
  wire signed [8:0] z_44 = $signed({x_13[XW-1], x_13}) + $signed({x_15[XW-1], x_15});
  wire signed [8:0] z_45 = $signed({x_2[XW-1], x_2}) + $signed({x_5[XW-1], x_5});
  wire signed [8:0] z_46 = $signed({x_4[XW-1], x_4}) + $signed({x_11[XW-1], x_11});
  wire signed [8:0] z_47 = $signed({x_5[XW-1], x_5}) - $signed({x_12[XW-1], x_12});
  wire signed [8:0] z_48 = $signed({x_8[XW-1], x_8}) - $signed({x_15[XW-1], x_15});
  wire signed [8:0] z_49 = $signed({x_0[XW-1], x_0}) + $signed({x_15[XW-1], x_15});
  wire signed [8:0] z_50 = $signed({x_5[XW-1], x_5}) - $signed({x_14[XW-1], x_14});
  wire signed [8:0] z_51 = $signed({x_5[XW-1], x_5}) - $signed({x_13[XW-1], x_13});
  wire signed [8:0] z_52 = $signed({x_3[XW-1], x_3}) - $signed({x_14[XW-1], x_14});
  wire signed [8:0] z_53 = $signed({x_4[XW-1], x_4}) - $signed({x_8[XW-1], x_8});
  wire signed [8:0] z_54 = $signed({x_5[XW-1], x_5}) + $signed({x_14[XW-1], x_14});

  wire signed [9:0] wc_r0_z44_neg = -($signed({{1{z_44[8]}}, z_44}));
  wire signed [8:0] wc_r0_c14 = -($signed({{1{x_14[7]}}, x_14}));
  wire signed [9:0] wc_sum_r0_l0_0 = $signed(wc_r0_z44_neg) + $signed({{1{wc_r0_c14[8]}}, wc_r0_c14});
  assign o_partial_flat[0*PW +: PW] = $unsigned($signed({{3{wc_sum_r0_l0_0[9]}}, wc_sum_r0_l0_0}));

  wire signed [9:0] wc_sum_r1_l0_0 = $signed({{1{z_1[8]}}, z_1}) + $signed({{1{z_22[8]}}, z_22});
  wire signed [10:0] wc_sum_r1_l1_0 = $signed({{1{wc_sum_r1_l0_0[9]}}, wc_sum_r1_l0_0}) + $signed({{2{z_51[8]}}, z_51});
  assign o_partial_flat[1*PW +: PW] = $unsigned($signed({{2{wc_sum_r1_l1_0[10]}}, wc_sum_r1_l1_0}));

  wire signed [8:0] wc_r2_z16_neg = -($signed(z_16));
  wire signed [9:0] wc_r2_z40_neg = -($signed({{1{z_40[8]}}, z_40}));
  wire signed [8:0] wc_r2_z50_neg = -($signed(z_50));
  wire signed [9:0] wc_sum_r2_l0_0 = $signed({{1{wc_r2_z16_neg[8]}}, wc_r2_z16_neg}) + $signed(wc_r2_z40_neg);
  wire signed [10:0] wc_sum_r2_l1_0 = $signed({{1{wc_sum_r2_l0_0[9]}}, wc_sum_r2_l0_0}) + $signed({{2{wc_r2_z50_neg[8]}}, wc_r2_z50_neg});
  assign o_partial_flat[2*PW +: PW] = $unsigned($signed({{2{wc_sum_r2_l1_0[10]}}, wc_sum_r2_l1_0}));

  wire signed [8:0] wc_r3_c8 = -($signed({{1{x_8[7]}}, x_8}));
  wire signed [8:0] wc_r3_c14 = -($signed({{1{x_14[7]}}, x_14}));
  wire signed [9:0] wc_sum_r3_l0_0 = $signed({{1{z_14[8]}}, z_14}) + $signed({{1{z_36[8]}}, z_36});
  wire signed [9:0] wc_sum_r3_l0_1 = $signed({{1{wc_r3_c8[8]}}, wc_r3_c8}) + $signed({{1{wc_r3_c14[8]}}, wc_r3_c14});
  wire signed [10:0] wc_sum_r3_l1_0 = $signed({{1{wc_sum_r3_l0_0[9]}}, wc_sum_r3_l0_0}) + $signed({{1{wc_sum_r3_l0_1[9]}}, wc_sum_r3_l0_1});
  assign o_partial_flat[3*PW +: PW] = $unsigned($signed({{2{wc_sum_r3_l1_0[10]}}, wc_sum_r3_l1_0}));

  wire signed [9:0] wc_r4_z32_neg = -($signed({{1{z_32[8]}}, z_32}));
  wire signed [7:0] wc_r4_c5 = $signed(x_5);
  wire signed [7:0] wc_r4_c15 = $signed(x_15);
  wire signed [9:0] wc_sum_r4_l0_0 = $signed({{1{z_7[8]}}, z_7}) + $signed(wc_r4_z32_neg);
  wire signed [8:0] wc_sum_r4_l0_1 = $signed({{1{wc_r4_c5[7]}}, wc_r4_c5}) + $signed({{1{wc_r4_c15[7]}}, wc_r4_c15});
  wire signed [10:0] wc_sum_r4_l1_0 = $signed({{1{wc_sum_r4_l0_0[9]}}, wc_sum_r4_l0_0}) + $signed({{2{wc_sum_r4_l0_1[8]}}, wc_sum_r4_l0_1});
  assign o_partial_flat[4*PW +: PW] = $unsigned($signed({{2{wc_sum_r4_l1_0[10]}}, wc_sum_r4_l1_0}));

  wire signed [9:0] wc_r5_z38_neg = -($signed({{1{z_38[8]}}, z_38}));
  wire signed [8:0] wc_r5_c9 = -($signed({{1{x_9[7]}}, x_9}));
  wire signed [8:0] wc_r5_c10 = -($signed({{1{x_10[7]}}, x_10}));
  wire signed [7:0] wc_r5_c14 = $signed(x_14);
  wire signed [9:0] wc_sum_r5_l0_0 = $signed({{1{z_4[8]}}, z_4}) + $signed(wc_r5_z38_neg);
  wire signed [9:0] wc_sum_r5_l0_1 = $signed({{1{wc_r5_c9[8]}}, wc_r5_c9}) + $signed({{1{wc_r5_c10[8]}}, wc_r5_c10});
  wire signed [10:0] wc_sum_r5_l1_0 = $signed({{1{wc_sum_r5_l0_0[9]}}, wc_sum_r5_l0_0}) + $signed({{1{wc_sum_r5_l0_1[9]}}, wc_sum_r5_l0_1});
  wire signed [10:0] wc_sum_r5_l2_0 = $signed(wc_sum_r5_l1_0) + $signed({{3{wc_r5_c14[7]}}, wc_r5_c14});
  assign o_partial_flat[5*PW +: PW] = $unsigned($signed({{2{wc_sum_r5_l2_0[10]}}, wc_sum_r5_l2_0}));

  wire signed [9:0] wc_r6_z4_neg = -($signed({{1{z_4[8]}}, z_4}));
  wire signed [8:0] wc_r6_c5 = -($signed({{1{x_5[7]}}, x_5}));
  wire signed [9:0] wc_sum_r6_l0_0 = $signed(wc_r6_z4_neg) + $signed({{1{z_9[8]}}, z_9});
  wire signed [9:0] wc_sum_r6_l0_1 = $signed({{1{z_42[8]}}, z_42}) + $signed({{1{wc_r6_c5[8]}}, wc_r6_c5});
  wire signed [10:0] wc_sum_r6_l1_0 = $signed({{1{wc_sum_r6_l0_0[9]}}, wc_sum_r6_l0_0}) + $signed({{1{wc_sum_r6_l0_1[9]}}, wc_sum_r6_l0_1});
  assign o_partial_flat[6*PW +: PW] = $unsigned($signed({{2{wc_sum_r6_l1_0[10]}}, wc_sum_r6_l1_0}));

  wire signed [9:0] wc_r7_z45_neg = -($signed({{1{z_45[8]}}, z_45}));
  wire signed [8:0] wc_r7_c0 = -($signed({{1{x_0[7]}}, x_0}));
  wire signed [7:0] wc_r7_c3 = $signed(x_3);
  wire signed [8:0] wc_r7_c12 = -($signed({{1{x_12[7]}}, x_12}));
  wire signed [9:0] wc_sum_r7_l0_0 = $signed({{1{z_6[8]}}, z_6}) + $signed(wc_r7_z45_neg);
  wire signed [8:0] wc_sum_r7_l0_1 = $signed(wc_r7_c0) + $signed({{1{wc_r7_c3[7]}}, wc_r7_c3});
  wire signed [10:0] wc_sum_r7_l1_0 = $signed({{1{wc_sum_r7_l0_0[9]}}, wc_sum_r7_l0_0}) + $signed({{2{wc_sum_r7_l0_1[8]}}, wc_sum_r7_l0_1});
  wire signed [10:0] wc_sum_r7_l2_0 = $signed(wc_sum_r7_l1_0) + $signed({{2{wc_r7_c12[8]}}, wc_r7_c12});
  assign o_partial_flat[7*PW +: PW] = $unsigned($signed({{2{wc_sum_r7_l2_0[10]}}, wc_sum_r7_l2_0}));

  wire signed [8:0] wc_r8_z7_neg = -($signed(z_7));
  wire signed [9:0] wc_r8_z45_neg = -($signed({{1{z_45[8]}}, z_45}));
  wire signed [8:0] wc_r8_z52_neg = -($signed(z_52));
  wire signed [7:0] wc_r8_c4 = $signed(x_4);
  wire signed [9:0] wc_sum_r8_l0_0 = $signed({{1{wc_r8_z7_neg[8]}}, wc_r8_z7_neg}) + $signed(wc_r8_z45_neg);
  wire signed [9:0] wc_sum_r8_l0_1 = $signed({{1{wc_r8_z52_neg[8]}}, wc_r8_z52_neg}) + $signed({{2{wc_r8_c4[7]}}, wc_r8_c4});
  wire signed [10:0] wc_sum_r8_l1_0 = $signed({{1{wc_sum_r8_l0_0[9]}}, wc_sum_r8_l0_0}) + $signed({{1{wc_sum_r8_l0_1[9]}}, wc_sum_r8_l0_1});
  assign o_partial_flat[8*PW +: PW] = $unsigned($signed({{2{wc_sum_r8_l1_0[10]}}, wc_sum_r8_l1_0}));

  wire signed [8:0] wc_r9_z30_neg = -($signed(z_30));
  wire signed [7:0] wc_r9_c8 = $signed(x_8);
  wire signed [9:0] wc_sum_r9_l0_0 = $signed({{1{z_8[8]}}, z_8}) + $signed({{1{wc_r9_z30_neg[8]}}, wc_r9_z30_neg});
  wire signed [9:0] wc_sum_r9_l0_1 = $signed({{1{z_46[8]}}, z_46}) + $signed({{2{wc_r9_c8[7]}}, wc_r9_c8});
  wire signed [10:0] wc_sum_r9_l1_0 = $signed({{1{wc_sum_r9_l0_0[9]}}, wc_sum_r9_l0_0}) + $signed({{1{wc_sum_r9_l0_1[9]}}, wc_sum_r9_l0_1});
  assign o_partial_flat[9*PW +: PW] = $unsigned($signed({{2{wc_sum_r9_l1_0[10]}}, wc_sum_r9_l1_0}));

  wire signed [9:0] wc_r10_z33_neg = -($signed({{1{z_33[8]}}, z_33}));
  wire signed [9:0] wc_sum_r10_l0_0 = $signed({{1{z_3[8]}}, z_3}) + $signed({{1{z_14[8]}}, z_14});
  wire signed [9:0] wc_sum_r10_l0_1 = $signed(wc_r10_z33_neg) + $signed({{1{z_39[8]}}, z_39});
  wire signed [10:0] wc_sum_r10_l1_0 = $signed({{1{wc_sum_r10_l0_0[9]}}, wc_sum_r10_l0_0}) + $signed({{1{wc_sum_r10_l0_1[9]}}, wc_sum_r10_l0_1});
  assign o_partial_flat[10*PW +: PW] = $unsigned($signed({{2{wc_sum_r10_l1_0[10]}}, wc_sum_r10_l1_0}));

  wire signed [9:0] wc_r11_z37_neg = -($signed({{1{z_37[8]}}, z_37}));
  wire signed [8:0] wc_r11_c8 = -($signed({{1{x_8[7]}}, x_8}));
  wire signed [7:0] wc_r11_c12 = $signed(x_12);
  wire signed [9:0] wc_sum_r11_l0_0 = $signed({{1{z_1[8]}}, z_1}) + $signed({{1{z_4[8]}}, z_4});
  wire signed [9:0] wc_sum_r11_l0_1 = $signed(wc_r11_z37_neg) + $signed({{1{wc_r11_c8[8]}}, wc_r11_c8});
  wire signed [10:0] wc_sum_r11_l1_0 = $signed({{1{wc_sum_r11_l0_0[9]}}, wc_sum_r11_l0_0}) + $signed({{1{wc_sum_r11_l0_1[9]}}, wc_sum_r11_l0_1});
  wire signed [10:0] wc_sum_r11_l2_0 = $signed(wc_sum_r11_l1_0) + $signed({{3{wc_r11_c12[7]}}, wc_r11_c12});
  assign o_partial_flat[11*PW +: PW] = $unsigned($signed({{2{wc_sum_r11_l2_0[10]}}, wc_sum_r11_l2_0}));

  wire signed [9:0] wc_r12_z20_neg = -($signed({{1{z_20[8]}}, z_20}));
  wire signed [7:0] wc_r12_c2 = $signed(x_2);
  wire signed [8:0] wc_r12_c12 = -($signed({{1{x_12[7]}}, x_12}));
  wire signed [9:0] wc_sum_r12_l0_0 = $signed({{1{z_6[8]}}, z_6}) + $signed(wc_r12_z20_neg);
  wire signed [8:0] wc_sum_r12_l0_1 = $signed({{1{wc_r12_c2[7]}}, wc_r12_c2}) + $signed(wc_r12_c12);
  wire signed [10:0] wc_sum_r12_l1_0 = $signed({{1{wc_sum_r12_l0_0[9]}}, wc_sum_r12_l0_0}) + $signed({{2{wc_sum_r12_l0_1[8]}}, wc_sum_r12_l0_1});
  assign o_partial_flat[12*PW +: PW] = $unsigned($signed({{2{wc_sum_r12_l1_0[10]}}, wc_sum_r12_l1_0}));

  wire signed [8:0] wc_r13_z0_neg = -($signed(z_0));
  wire signed [8:0] wc_r13_z7_neg = -($signed(z_7));
  wire signed [8:0] wc_r13_z25_neg = -($signed(z_25));
  wire signed [9:0] wc_sum_r13_l0_0 = $signed({{1{wc_r13_z0_neg[8]}}, wc_r13_z0_neg}) + $signed({{1{wc_r13_z7_neg[8]}}, wc_r13_z7_neg});
  wire signed [9:0] wc_sum_r13_l0_1 = $signed({{1{wc_r13_z25_neg[8]}}, wc_r13_z25_neg}) + $signed({{1{z_49[8]}}, z_49});
  wire signed [10:0] wc_sum_r13_l1_0 = $signed({{1{wc_sum_r13_l0_0[9]}}, wc_sum_r13_l0_0}) + $signed({{1{wc_sum_r13_l0_1[9]}}, wc_sum_r13_l0_1});
  assign o_partial_flat[13*PW +: PW] = $unsigned($signed({{2{wc_sum_r13_l1_0[10]}}, wc_sum_r13_l1_0}));

  wire signed [9:0] wc_r14_z35_neg = -($signed({{1{z_35[8]}}, z_35}));
  wire signed [9:0] wc_sum_r14_l0_0 = $signed({{1{z_1[8]}}, z_1}) + $signed({{1{z_4[8]}}, z_4});
  wire signed [9:0] wc_sum_r14_l0_1 = $signed({{1{z_24[8]}}, z_24}) + $signed(wc_r14_z35_neg);
  wire signed [10:0] wc_sum_r14_l1_0 = $signed({{1{wc_sum_r14_l0_0[9]}}, wc_sum_r14_l0_0}) + $signed({{1{wc_sum_r14_l0_1[9]}}, wc_sum_r14_l0_1});
  assign o_partial_flat[14*PW +: PW] = $unsigned($signed({{2{wc_sum_r14_l1_0[10]}}, wc_sum_r14_l1_0}));

  wire signed [8:0] wc_r15_c5 = -($signed({{1{x_5[7]}}, x_5}));
  wire signed [9:0] wc_sum_r15_l0_0 = $signed({{1{z_0[8]}}, z_0}) + $signed({{1{z_17[8]}}, z_17});
  wire signed [9:0] wc_sum_r15_l0_1 = $signed({{1{z_49[8]}}, z_49}) + $signed({{1{wc_r15_c5[8]}}, wc_r15_c5});
  wire signed [10:0] wc_sum_r15_l1_0 = $signed({{1{wc_sum_r15_l0_0[9]}}, wc_sum_r15_l0_0}) + $signed({{1{wc_sum_r15_l0_1[9]}}, wc_sum_r15_l0_1});
  assign o_partial_flat[15*PW +: PW] = $unsigned($signed({{2{wc_sum_r15_l1_0[10]}}, wc_sum_r15_l1_0}));

  wire signed [8:0] wc_r16_z1_neg = -($signed(z_1));
  wire signed [9:0] wc_r16_z29_neg = -($signed({{1{z_29[8]}}, z_29}));
  wire signed [7:0] wc_r16_c1 = $signed(x_1);
  wire signed [7:0] wc_r16_c8 = $signed(x_8);
  wire signed [9:0] wc_sum_r16_l0_0 = $signed({{1{wc_r16_z1_neg[8]}}, wc_r16_z1_neg}) + $signed({{1{z_15[8]}}, z_15});
  wire signed [9:0] wc_sum_r16_l0_1 = $signed(wc_r16_z29_neg) + $signed({{2{wc_r16_c1[7]}}, wc_r16_c1});
  wire signed [10:0] wc_sum_r16_l1_0 = $signed({{1{wc_sum_r16_l0_0[9]}}, wc_sum_r16_l0_0}) + $signed({{1{wc_sum_r16_l0_1[9]}}, wc_sum_r16_l0_1});
  wire signed [10:0] wc_sum_r16_l2_0 = $signed(wc_sum_r16_l1_0) + $signed({{3{wc_r16_c8[7]}}, wc_r16_c8});
  assign o_partial_flat[16*PW +: PW] = $unsigned($signed({{2{wc_sum_r16_l2_0[10]}}, wc_sum_r16_l2_0}));

  wire signed [9:0] wc_r17_z3_neg = -($signed({{1{z_3[8]}}, z_3}));
  wire signed [8:0] wc_r17_z48_neg = -($signed(z_48));
  wire signed [9:0] wc_sum_r17_l0_0 = $signed({{1{z_0[8]}}, z_0}) + $signed(wc_r17_z3_neg);
  wire signed [9:0] wc_sum_r17_l0_1 = $signed({{1{z_11[8]}}, z_11}) + $signed({{1{wc_r17_z48_neg[8]}}, wc_r17_z48_neg});
  wire signed [10:0] wc_sum_r17_l1_0 = $signed({{1{wc_sum_r17_l0_0[9]}}, wc_sum_r17_l0_0}) + $signed({{1{wc_sum_r17_l0_1[9]}}, wc_sum_r17_l0_1});
  assign o_partial_flat[17*PW +: PW] = $unsigned($signed({{2{wc_sum_r17_l1_0[10]}}, wc_sum_r17_l1_0}));

  wire signed [9:0] wc_r18_z6_neg = -($signed({{1{z_6[8]}}, z_6}));
  wire signed [7:0] wc_r18_c10 = $signed(x_10);
  wire signed [8:0] wc_r18_c12 = -($signed({{1{x_12[7]}}, x_12}));
  wire signed [7:0] wc_r18_c15 = $signed(x_15);
  wire signed [9:0] wc_sum_r18_l0_0 = $signed({{1{z_5[8]}}, z_5}) + $signed(wc_r18_z6_neg);
  wire signed [9:0] wc_sum_r18_l0_1 = $signed({{1{z_22[8]}}, z_22}) + $signed({{2{wc_r18_c10[7]}}, wc_r18_c10});
  wire signed [8:0] wc_sum_r18_l0_2 = $signed(wc_r18_c12) + $signed({{1{wc_r18_c15[7]}}, wc_r18_c15});
  wire signed [10:0] wc_sum_r18_l1_0 = $signed({{1{wc_sum_r18_l0_0[9]}}, wc_sum_r18_l0_0}) + $signed({{1{wc_sum_r18_l0_1[9]}}, wc_sum_r18_l0_1});
  wire signed [11:0] wc_sum_r18_l2_0 = $signed({{1{wc_sum_r18_l1_0[10]}}, wc_sum_r18_l1_0}) + $signed({{3{wc_sum_r18_l0_2[8]}}, wc_sum_r18_l0_2});
  assign o_partial_flat[18*PW +: PW] = $unsigned($signed({{1{wc_sum_r18_l2_0[11]}}, wc_sum_r18_l2_0}));

  wire signed [9:0] wc_r19_z6_neg = -($signed({{1{z_6[8]}}, z_6}));
  wire signed [9:0] wc_r19_z8_neg = -($signed({{1{z_8[8]}}, z_8}));
  wire signed [8:0] wc_r19_z30_neg = -($signed(z_30));
  wire signed [10:0] wc_sum_r19_l0_0 = $signed({{1{wc_r19_z6_neg[9]}}, wc_r19_z6_neg}) + $signed({{1{wc_r19_z8_neg[9]}}, wc_r19_z8_neg});
  wire signed [9:0] wc_sum_r19_l0_1 = $signed({{1{z_16[8]}}, z_16}) + $signed({{1{wc_r19_z30_neg[8]}}, wc_r19_z30_neg});
  wire signed [10:0] wc_sum_r19_l1_0 = $signed(wc_sum_r19_l0_0) + $signed({{1{wc_sum_r19_l0_1[9]}}, wc_sum_r19_l0_1});
  assign o_partial_flat[19*PW +: PW] = $unsigned($signed({{2{wc_sum_r19_l1_0[10]}}, wc_sum_r19_l1_0}));

  wire signed [8:0] wc_r20_z12_neg = -($signed(z_12));
  wire signed [9:0] wc_r20_z54_neg = -($signed({{1{z_54[8]}}, z_54}));
  wire signed [9:0] wc_sum_r20_l0_0 = $signed({{1{wc_r20_z12_neg[8]}}, wc_r20_z12_neg}) + $signed({{1{z_19[8]}}, z_19});
  wire signed [9:0] wc_sum_r20_l0_1 = $signed({{1{z_39[8]}}, z_39}) + $signed(wc_r20_z54_neg);
  wire signed [10:0] wc_sum_r20_l1_0 = $signed({{1{wc_sum_r20_l0_0[9]}}, wc_sum_r20_l0_0}) + $signed({{1{wc_sum_r20_l0_1[9]}}, wc_sum_r20_l0_1});
  assign o_partial_flat[20*PW +: PW] = $unsigned($signed({{2{wc_sum_r20_l1_0[10]}}, wc_sum_r20_l1_0}));

  wire signed [8:0] wc_r21_z0_neg = -($signed(z_0));
  wire signed [8:0] wc_r21_z11_neg = -($signed(z_11));
  wire signed [8:0] wc_r21_z22_neg = -($signed(z_22));
  wire signed [7:0] wc_r21_c1 = $signed(x_1);
  wire signed [8:0] wc_r21_c12 = -($signed({{1{x_12[7]}}, x_12}));
  wire signed [9:0] wc_sum_r21_l0_0 = $signed({{1{wc_r21_z0_neg[8]}}, wc_r21_z0_neg}) + $signed({{1{z_10[8]}}, z_10});
  wire signed [9:0] wc_sum_r21_l0_1 = $signed({{1{wc_r21_z11_neg[8]}}, wc_r21_z11_neg}) + $signed({{1{wc_r21_z22_neg[8]}}, wc_r21_z22_neg});
  wire signed [8:0] wc_sum_r21_l0_2 = $signed({{1{wc_r21_c1[7]}}, wc_r21_c1}) + $signed(wc_r21_c12);
  wire signed [10:0] wc_sum_r21_l1_0 = $signed({{1{wc_sum_r21_l0_0[9]}}, wc_sum_r21_l0_0}) + $signed({{1{wc_sum_r21_l0_1[9]}}, wc_sum_r21_l0_1});
  wire signed [11:0] wc_sum_r21_l2_0 = $signed({{1{wc_sum_r21_l1_0[10]}}, wc_sum_r21_l1_0}) + $signed({{3{wc_sum_r21_l0_2[8]}}, wc_sum_r21_l0_2});
  assign o_partial_flat[21*PW +: PW] = $unsigned($signed({{1{wc_sum_r21_l2_0[11]}}, wc_sum_r21_l2_0}));

  wire signed [7:0] wc_r22_c3 = $signed(x_3);
  wire signed [8:0] wc_r22_c5 = -($signed({{1{x_5[7]}}, x_5}));
  wire signed [8:0] wc_r22_c9 = -($signed({{1{x_9[7]}}, x_9}));
  wire signed [7:0] wc_r22_c15 = $signed(x_15);
  wire signed [9:0] wc_sum_r22_l0_0 = $signed({{1{z_1[8]}}, z_1}) + $signed({{1{z_6[8]}}, z_6});
  wire signed [8:0] wc_sum_r22_l0_1 = $signed({{1{wc_r22_c3[7]}}, wc_r22_c3}) + $signed(wc_r22_c5);
  wire signed [8:0] wc_sum_r22_l0_2 = $signed(wc_r22_c9) + $signed({{1{wc_r22_c15[7]}}, wc_r22_c15});
  wire signed [10:0] wc_sum_r22_l1_0 = $signed({{1{wc_sum_r22_l0_0[9]}}, wc_sum_r22_l0_0}) + $signed({{2{wc_sum_r22_l0_1[8]}}, wc_sum_r22_l0_1});
  wire signed [10:0] wc_sum_r22_l2_0 = $signed(wc_sum_r22_l1_0) + $signed({{2{wc_sum_r22_l0_2[8]}}, wc_sum_r22_l0_2});
  assign o_partial_flat[22*PW +: PW] = $unsigned($signed({{2{wc_sum_r22_l2_0[10]}}, wc_sum_r22_l2_0}));

  wire signed [9:0] wc_r23_z6_neg = -($signed({{1{z_6[8]}}, z_6}));
  wire signed [8:0] wc_r23_z16_neg = -($signed(z_16));
  wire signed [8:0] wc_r23_z43_neg = -($signed(z_43));
  wire signed [8:0] wc_r23_c14 = -($signed({{1{x_14[7]}}, x_14}));
  wire signed [9:0] wc_sum_r23_l0_0 = $signed(wc_r23_z6_neg) + $signed({{1{wc_r23_z16_neg[8]}}, wc_r23_z16_neg});
  wire signed [9:0] wc_sum_r23_l0_1 = $signed({{1{z_21[8]}}, z_21}) + $signed({{1{wc_r23_z43_neg[8]}}, wc_r23_z43_neg});
  wire signed [10:0] wc_sum_r23_l1_0 = $signed({{1{wc_sum_r23_l0_0[9]}}, wc_sum_r23_l0_0}) + $signed({{1{wc_sum_r23_l0_1[9]}}, wc_sum_r23_l0_1});
  wire signed [11:0] wc_sum_r23_l2_0 = $signed({{1{wc_sum_r23_l1_0[10]}}, wc_sum_r23_l1_0}) + $signed({{3{wc_r23_c14[8]}}, wc_r23_c14});
  assign o_partial_flat[23*PW +: PW] = $unsigned($signed({{1{wc_sum_r23_l2_0[11]}}, wc_sum_r23_l2_0}));

  wire signed [9:0] wc_r24_z28_neg = -($signed({{1{z_28[8]}}, z_28}));
  wire signed [8:0] wc_r24_c1 = -($signed({{1{x_1[7]}}, x_1}));
  wire signed [8:0] wc_r24_c5 = -($signed({{1{x_5[7]}}, x_5}));
  wire signed [9:0] wc_sum_r24_l0_0 = $signed({{1{z_2[8]}}, z_2}) + $signed({{1{z_24[8]}}, z_24});
  wire signed [9:0] wc_sum_r24_l0_1 = $signed(wc_r24_z28_neg) + $signed({{1{wc_r24_c1[8]}}, wc_r24_c1});
  wire signed [10:0] wc_sum_r24_l1_0 = $signed({{1{wc_sum_r24_l0_0[9]}}, wc_sum_r24_l0_0}) + $signed({{1{wc_sum_r24_l0_1[9]}}, wc_sum_r24_l0_1});
  wire signed [10:0] wc_sum_r24_l2_0 = $signed(wc_sum_r24_l1_0) + $signed({{2{wc_r24_c5[8]}}, wc_r24_c5});
  assign o_partial_flat[24*PW +: PW] = $unsigned($signed({{2{wc_sum_r24_l2_0[10]}}, wc_sum_r24_l2_0}));

  wire signed [9:0] wc_sum_r25_l0_0 = $signed({{1{z_4[8]}}, z_4}) + $signed({{1{z_26[8]}}, z_26});
  wire signed [9:0] wc_sum_r25_l0_1 = $signed({{1{z_31[8]}}, z_31}) + $signed({{1{z_42[8]}}, z_42});
  wire signed [10:0] wc_sum_r25_l1_0 = $signed({{1{wc_sum_r25_l0_0[9]}}, wc_sum_r25_l0_0}) + $signed({{1{wc_sum_r25_l0_1[9]}}, wc_sum_r25_l0_1});
  assign o_partial_flat[25*PW +: PW] = $unsigned($signed({{2{wc_sum_r25_l1_0[10]}}, wc_sum_r25_l1_0}));

  wire signed [8:0] wc_r26_z22_neg = -($signed(z_22));
  wire signed [9:0] wc_sum_r26_l0_0 = $signed({{1{z_4[8]}}, z_4}) + $signed({{1{z_15[8]}}, z_15});
  wire signed [9:0] wc_sum_r26_l0_1 = $signed({{1{wc_r26_z22_neg[8]}}, wc_r26_z22_neg}) + $signed({{1{z_44[8]}}, z_44});
  wire signed [10:0] wc_sum_r26_l1_0 = $signed({{1{wc_sum_r26_l0_0[9]}}, wc_sum_r26_l0_0}) + $signed({{1{wc_sum_r26_l0_1[9]}}, wc_sum_r26_l0_1});
  assign o_partial_flat[26*PW +: PW] = $unsigned($signed({{2{wc_sum_r26_l1_0[10]}}, wc_sum_r26_l1_0}));

  wire signed [8:0] wc_r27_c8 = -($signed({{1{x_8[7]}}, x_8}));
  wire signed [7:0] wc_r27_c11 = $signed(x_11);
  wire signed [8:0] wc_r27_c15 = -($signed({{1{x_15[7]}}, x_15}));
  wire signed [9:0] wc_sum_r27_l0_0 = $signed({{1{z_0[8]}}, z_0}) + $signed({{1{z_3[8]}}, z_3});
  wire signed [9:0] wc_sum_r27_l0_1 = $signed({{1{z_15[8]}}, z_15}) + $signed({{1{wc_r27_c8[8]}}, wc_r27_c8});
  wire signed [8:0] wc_sum_r27_l0_2 = $signed({{1{wc_r27_c11[7]}}, wc_r27_c11}) + $signed(wc_r27_c15);
  wire signed [10:0] wc_sum_r27_l1_0 = $signed({{1{wc_sum_r27_l0_0[9]}}, wc_sum_r27_l0_0}) + $signed({{1{wc_sum_r27_l0_1[9]}}, wc_sum_r27_l0_1});
  wire signed [11:0] wc_sum_r27_l2_0 = $signed({{1{wc_sum_r27_l1_0[10]}}, wc_sum_r27_l1_0}) + $signed({{3{wc_sum_r27_l0_2[8]}}, wc_sum_r27_l0_2});
  assign o_partial_flat[27*PW +: PW] = $unsigned($signed({{1{wc_sum_r27_l2_0[11]}}, wc_sum_r27_l2_0}));

  wire signed [7:0] wc_r28_c8 = $signed(x_8);
  wire signed [8:0] wc_r28_c13 = -($signed({{1{x_13[7]}}, x_13}));
  wire signed [9:0] wc_sum_r28_l0_0 = $signed({{1{z_8[8]}}, z_8}) + $signed({{1{z_9[8]}}, z_9});
  wire signed [9:0] wc_sum_r28_l0_1 = $signed({{1{z_21[8]}}, z_21}) + $signed({{2{wc_r28_c8[7]}}, wc_r28_c8});
  wire signed [10:0] wc_sum_r28_l1_0 = $signed({{1{wc_sum_r28_l0_0[9]}}, wc_sum_r28_l0_0}) + $signed({{1{wc_sum_r28_l0_1[9]}}, wc_sum_r28_l0_1});
  wire signed [10:0] wc_sum_r28_l2_0 = $signed(wc_sum_r28_l1_0) + $signed({{2{wc_r28_c13[8]}}, wc_r28_c13});
  assign o_partial_flat[28*PW +: PW] = $unsigned($signed({{2{wc_sum_r28_l2_0[10]}}, wc_sum_r28_l2_0}));

  wire signed [9:0] wc_r29_z3_neg = -($signed({{1{z_3[8]}}, z_3}));
  wire signed [9:0] wc_r29_z6_neg = -($signed({{1{z_6[8]}}, z_6}));
  wire signed [7:0] wc_r29_c13 = $signed(x_13);
  wire signed [10:0] wc_sum_r29_l0_0 = $signed({{1{wc_r29_z3_neg[9]}}, wc_r29_z3_neg}) + $signed({{1{wc_r29_z6_neg[9]}}, wc_r29_z6_neg});
  wire signed [9:0] wc_sum_r29_l0_1 = $signed({{1{z_20[8]}}, z_20}) + $signed({{1{z_34[8]}}, z_34});
  wire signed [10:0] wc_sum_r29_l1_0 = $signed(wc_sum_r29_l0_0) + $signed({{1{wc_sum_r29_l0_1[9]}}, wc_sum_r29_l0_1});
  wire signed [11:0] wc_sum_r29_l2_0 = $signed({{1{wc_sum_r29_l1_0[10]}}, wc_sum_r29_l1_0}) + $signed({{4{wc_r29_c13[7]}}, wc_r29_c13});
  assign o_partial_flat[29*PW +: PW] = $unsigned($signed({{1{wc_sum_r29_l2_0[11]}}, wc_sum_r29_l2_0}));

  wire signed [8:0] wc_r30_z19_neg = -($signed(z_19));
  wire signed [8:0] wc_r30_c0 = -($signed({{1{x_0[7]}}, x_0}));
  wire signed [8:0] wc_r30_c6 = -($signed({{1{x_6[7]}}, x_6}));
  wire signed [7:0] wc_r30_c8 = $signed(x_8);
  wire signed [8:0] wc_r30_c14 = -($signed({{1{x_14[7]}}, x_14}));
  wire signed [9:0] wc_sum_r30_l0_0 = $signed({{1{z_3[8]}}, z_3}) + $signed({{1{wc_r30_z19_neg[8]}}, wc_r30_z19_neg});
  wire signed [9:0] wc_sum_r30_l0_1 = $signed({{1{z_27[8]}}, z_27}) + $signed({{1{wc_r30_c0[8]}}, wc_r30_c0});
  wire signed [8:0] wc_sum_r30_l0_2 = $signed(wc_r30_c6) + $signed({{1{wc_r30_c8[7]}}, wc_r30_c8});
  wire signed [10:0] wc_sum_r30_l1_0 = $signed({{1{wc_sum_r30_l0_0[9]}}, wc_sum_r30_l0_0}) + $signed({{1{wc_sum_r30_l0_1[9]}}, wc_sum_r30_l0_1});
  wire signed [9:0] wc_sum_r30_l1_1 = $signed({{1{wc_sum_r30_l0_2[8]}}, wc_sum_r30_l0_2}) + $signed({{1{wc_r30_c14[8]}}, wc_r30_c14});
  wire signed [11:0] wc_sum_r30_l2_0 = $signed({{1{wc_sum_r30_l1_0[10]}}, wc_sum_r30_l1_0}) + $signed({{2{wc_sum_r30_l1_1[9]}}, wc_sum_r30_l1_1});
  assign o_partial_flat[30*PW +: PW] = $unsigned($signed({{1{wc_sum_r30_l2_0[11]}}, wc_sum_r30_l2_0}));

  wire signed [9:0] wc_r31_z15_neg = -($signed({{1{z_15[8]}}, z_15}));
  wire signed [9:0] wc_r31_z18_neg = -($signed({{1{z_18[8]}}, z_18}));
  wire signed [8:0] wc_r31_z48_neg = -($signed(z_48));
  wire signed [7:0] wc_r31_c5 = $signed(x_5);
  wire signed [8:0] wc_r31_c10 = -($signed({{1{x_10[7]}}, x_10}));
  wire signed [9:0] wc_sum_r31_l0_0 = $signed({{1{z_3[8]}}, z_3}) + $signed(wc_r31_z15_neg);
  wire signed [9:0] wc_sum_r31_l0_1 = $signed(wc_r31_z18_neg) + $signed({{1{wc_r31_z48_neg[8]}}, wc_r31_z48_neg});
  wire signed [8:0] wc_sum_r31_l0_2 = $signed({{1{wc_r31_c5[7]}}, wc_r31_c5}) + $signed(wc_r31_c10);
  wire signed [10:0] wc_sum_r31_l1_0 = $signed({{1{wc_sum_r31_l0_0[9]}}, wc_sum_r31_l0_0}) + $signed({{1{wc_sum_r31_l0_1[9]}}, wc_sum_r31_l0_1});
  wire signed [11:0] wc_sum_r31_l2_0 = $signed({{1{wc_sum_r31_l1_0[10]}}, wc_sum_r31_l1_0}) + $signed({{3{wc_sum_r31_l0_2[8]}}, wc_sum_r31_l0_2});
  assign o_partial_flat[31*PW +: PW] = $unsigned($signed({{1{wc_sum_r31_l2_0[11]}}, wc_sum_r31_l2_0}));

  wire signed [9:0] wc_sum_r32_l0_0 = $signed({{1{z_0[8]}}, z_0}) + $signed({{1{z_19[8]}}, z_19});
  wire signed [9:0] wc_sum_r32_l0_1 = $signed({{1{z_40[8]}}, z_40}) + $signed({{1{z_47[8]}}, z_47});
  wire signed [10:0] wc_sum_r32_l1_0 = $signed({{1{wc_sum_r32_l0_0[9]}}, wc_sum_r32_l0_0}) + $signed({{1{wc_sum_r32_l0_1[9]}}, wc_sum_r32_l0_1});
  assign o_partial_flat[32*PW +: PW] = $unsigned($signed({{2{wc_sum_r32_l1_0[10]}}, wc_sum_r32_l1_0}));

  wire signed [9:0] wc_r33_z20_neg = -($signed({{1{z_20[8]}}, z_20}));
  wire signed [8:0] wc_r33_z52_neg = -($signed(z_52));
  wire signed [8:0] wc_r33_c4 = -($signed({{1{x_4[7]}}, x_4}));
  wire signed [9:0] wc_sum_r33_l0_0 = $signed({{1{z_0[8]}}, z_0}) + $signed(wc_r33_z20_neg);
  wire signed [9:0] wc_sum_r33_l0_1 = $signed({{1{z_27[8]}}, z_27}) + $signed({{1{wc_r33_z52_neg[8]}}, wc_r33_z52_neg});
  wire signed [10:0] wc_sum_r33_l1_0 = $signed({{1{wc_sum_r33_l0_0[9]}}, wc_sum_r33_l0_0}) + $signed({{1{wc_sum_r33_l0_1[9]}}, wc_sum_r33_l0_1});
  wire signed [11:0] wc_sum_r33_l2_0 = $signed({{1{wc_sum_r33_l1_0[10]}}, wc_sum_r33_l1_0}) + $signed({{3{wc_r33_c4[8]}}, wc_r33_c4});
  assign o_partial_flat[33*PW +: PW] = $unsigned($signed({{1{wc_sum_r33_l2_0[11]}}, wc_sum_r33_l2_0}));

  wire signed [8:0] wc_r34_z0_neg = -($signed(z_0));
  wire signed [8:0] wc_r34_c0 = -($signed({{1{x_0[7]}}, x_0}));
  wire signed [8:0] wc_r34_c3 = -($signed({{1{x_3[7]}}, x_3}));
  wire signed [7:0] wc_r34_c11 = $signed(x_11);
  wire signed [9:0] wc_sum_r34_l0_0 = $signed({{1{wc_r34_z0_neg[8]}}, wc_r34_z0_neg}) + $signed({{1{z_11[8]}}, z_11});
  wire signed [9:0] wc_sum_r34_l0_1 = $signed({{1{z_23[8]}}, z_23}) + $signed({{1{wc_r34_c0[8]}}, wc_r34_c0});
  wire signed [8:0] wc_sum_r34_l0_2 = $signed(wc_r34_c3) + $signed({{1{wc_r34_c11[7]}}, wc_r34_c11});
  wire signed [10:0] wc_sum_r34_l1_0 = $signed({{1{wc_sum_r34_l0_0[9]}}, wc_sum_r34_l0_0}) + $signed({{1{wc_sum_r34_l0_1[9]}}, wc_sum_r34_l0_1});
  wire signed [11:0] wc_sum_r34_l2_0 = $signed({{1{wc_sum_r34_l1_0[10]}}, wc_sum_r34_l1_0}) + $signed({{3{wc_sum_r34_l0_2[8]}}, wc_sum_r34_l0_2});
  assign o_partial_flat[34*PW +: PW] = $unsigned($signed({{1{wc_sum_r34_l2_0[11]}}, wc_sum_r34_l2_0}));

  wire signed [8:0] wc_r35_z1_neg = -($signed(z_1));
  wire signed [8:0] wc_r35_z22_neg = -($signed(z_22));
  wire signed [8:0] wc_r35_c3 = -($signed({{1{x_3[7]}}, x_3}));
  wire signed [9:0] wc_sum_r35_l0_0 = $signed({{1{wc_r35_z1_neg[8]}}, wc_r35_z1_neg}) + $signed({{1{z_19[8]}}, z_19});
  wire signed [9:0] wc_sum_r35_l0_1 = $signed({{1{wc_r35_z22_neg[8]}}, wc_r35_z22_neg}) + $signed({{1{z_50[8]}}, z_50});
  wire signed [10:0] wc_sum_r35_l1_0 = $signed({{1{wc_sum_r35_l0_0[9]}}, wc_sum_r35_l0_0}) + $signed({{1{wc_sum_r35_l0_1[9]}}, wc_sum_r35_l0_1});
  wire signed [11:0] wc_sum_r35_l2_0 = $signed({{1{wc_sum_r35_l1_0[10]}}, wc_sum_r35_l1_0}) + $signed({{3{wc_r35_c3[8]}}, wc_r35_c3});
  assign o_partial_flat[35*PW +: PW] = $unsigned($signed({{1{wc_sum_r35_l2_0[11]}}, wc_sum_r35_l2_0}));

  wire signed [8:0] wc_r36_z24_neg = -($signed(z_24));
  wire signed [8:0] wc_r36_z41_neg = -($signed(z_41));
  wire signed [7:0] wc_r36_c14 = $signed(x_14);
  wire signed [9:0] wc_sum_r36_l0_0 = $signed({{1{z_0[8]}}, z_0}) + $signed({{1{z_13[8]}}, z_13});
  wire signed [9:0] wc_sum_r36_l0_1 = $signed({{1{wc_r36_z24_neg[8]}}, wc_r36_z24_neg}) + $signed({{1{wc_r36_z41_neg[8]}}, wc_r36_z41_neg});
  wire signed [10:0] wc_sum_r36_l1_0 = $signed({{1{wc_sum_r36_l0_0[9]}}, wc_sum_r36_l0_0}) + $signed({{1{wc_sum_r36_l0_1[9]}}, wc_sum_r36_l0_1});
  wire signed [11:0] wc_sum_r36_l2_0 = $signed({{1{wc_sum_r36_l1_0[10]}}, wc_sum_r36_l1_0}) + $signed({{4{wc_r36_c14[7]}}, wc_r36_c14});
  assign o_partial_flat[36*PW +: PW] = $unsigned($signed({{1{wc_sum_r36_l2_0[11]}}, wc_sum_r36_l2_0}));

  wire signed [8:0] wc_r37_z0_neg = -($signed(z_0));
  wire signed [9:0] wc_sum_r37_l0_0 = $signed({{1{wc_r37_z0_neg[8]}}, wc_r37_z0_neg}) + $signed({{1{z_3[8]}}, z_3});
  wire signed [9:0] wc_sum_r37_l0_1 = $signed({{1{z_15[8]}}, z_15}) + $signed({{1{z_31[8]}}, z_31});
  wire signed [10:0] wc_sum_r37_l1_0 = $signed({{1{wc_sum_r37_l0_0[9]}}, wc_sum_r37_l0_0}) + $signed({{1{wc_sum_r37_l0_1[9]}}, wc_sum_r37_l0_1});
  assign o_partial_flat[37*PW +: PW] = $unsigned($signed({{2{wc_sum_r37_l1_0[10]}}, wc_sum_r37_l1_0}));

  wire signed [8:0] wc_r38_z1_neg = -($signed(z_1));
  wire signed [9:0] wc_r38_z6_neg = -($signed({{1{z_6[8]}}, z_6}));
  wire signed [8:0] wc_r38_z9_neg = -($signed(z_9));
  wire signed [8:0] wc_r38_z41_neg = -($signed(z_41));
  wire signed [8:0] wc_r38_c8 = -($signed({{1{x_8[7]}}, x_8}));
  wire signed [9:0] wc_sum_r38_l0_0 = $signed({{1{wc_r38_z1_neg[8]}}, wc_r38_z1_neg}) + $signed(wc_r38_z6_neg);
  wire signed [9:0] wc_sum_r38_l0_1 = $signed({{1{wc_r38_z9_neg[8]}}, wc_r38_z9_neg}) + $signed({{1{wc_r38_z41_neg[8]}}, wc_r38_z41_neg});
  wire signed [10:0] wc_sum_r38_l1_0 = $signed({{1{wc_sum_r38_l0_0[9]}}, wc_sum_r38_l0_0}) + $signed({{1{wc_sum_r38_l0_1[9]}}, wc_sum_r38_l0_1});
  wire signed [11:0] wc_sum_r38_l2_0 = $signed({{1{wc_sum_r38_l1_0[10]}}, wc_sum_r38_l1_0}) + $signed({{3{wc_r38_c8[8]}}, wc_r38_c8});
  assign o_partial_flat[38*PW +: PW] = $unsigned($signed({{1{wc_sum_r38_l2_0[11]}}, wc_sum_r38_l2_0}));

  wire signed [9:0] wc_r39_z32_neg = -($signed({{1{z_32[8]}}, z_32}));
  wire signed [7:0] wc_r39_c13 = $signed(x_13);
  wire signed [9:0] wc_sum_r39_l0_0 = $signed({{1{z_2[8]}}, z_2}) + $signed({{1{z_18[8]}}, z_18});
  wire signed [9:0] wc_sum_r39_l0_1 = $signed({{1{z_28[8]}}, z_28}) + $signed(wc_r39_z32_neg);
  wire signed [10:0] wc_sum_r39_l1_0 = $signed({{1{wc_sum_r39_l0_0[9]}}, wc_sum_r39_l0_0}) + $signed({{1{wc_sum_r39_l0_1[9]}}, wc_sum_r39_l0_1});
  wire signed [11:0] wc_sum_r39_l2_0 = $signed({{1{wc_sum_r39_l1_0[10]}}, wc_sum_r39_l1_0}) + $signed({{4{wc_r39_c13[7]}}, wc_r39_c13});
  assign o_partial_flat[39*PW +: PW] = $unsigned($signed({{1{wc_sum_r39_l2_0[11]}}, wc_sum_r39_l2_0}));

  wire signed [9:0] wc_r40_z13_neg = -($signed({{1{z_13[8]}}, z_13}));
  wire signed [8:0] wc_r40_z22_neg = -($signed(z_22));
  wire signed [9:0] wc_sum_r40_l0_0 = $signed({{1{z_0[8]}}, z_0}) + $signed(wc_r40_z13_neg);
  wire signed [9:0] wc_sum_r40_l0_1 = $signed({{1{wc_r40_z22_neg[8]}}, wc_r40_z22_neg}) + $signed({{1{z_35[8]}}, z_35});
  wire signed [10:0] wc_sum_r40_l1_0 = $signed({{1{wc_sum_r40_l0_0[9]}}, wc_sum_r40_l0_0}) + $signed({{1{wc_sum_r40_l0_1[9]}}, wc_sum_r40_l0_1});
  wire signed [11:0] wc_sum_r40_l2_0 = $signed({{1{wc_sum_r40_l1_0[10]}}, wc_sum_r40_l1_0}) + $signed({{3{z_54[8]}}, z_54});
  assign o_partial_flat[40*PW +: PW] = $unsigned($signed({{1{wc_sum_r40_l2_0[11]}}, wc_sum_r40_l2_0}));

  wire signed [9:0] wc_r41_z3_neg = -($signed({{1{z_3[8]}}, z_3}));
  wire signed [8:0] wc_r41_z16_neg = -($signed(z_16));
  wire signed [8:0] wc_r41_c10 = -($signed({{1{x_10[7]}}, x_10}));
  wire signed [9:0] wc_sum_r41_l0_0 = $signed({{1{z_0[8]}}, z_0}) + $signed(wc_r41_z3_neg);
  wire signed [9:0] wc_sum_r41_l0_1 = $signed({{1{wc_r41_z16_neg[8]}}, wc_r41_z16_neg}) + $signed({{1{z_46[8]}}, z_46});
  wire signed [10:0] wc_sum_r41_l1_0 = $signed({{1{wc_sum_r41_l0_0[9]}}, wc_sum_r41_l0_0}) + $signed({{1{wc_sum_r41_l0_1[9]}}, wc_sum_r41_l0_1});
  wire signed [11:0] wc_sum_r41_l2_0 = $signed({{1{wc_sum_r41_l1_0[10]}}, wc_sum_r41_l1_0}) + $signed({{3{wc_r41_c10[8]}}, wc_r41_c10});
  assign o_partial_flat[41*PW +: PW] = $unsigned($signed({{1{wc_sum_r41_l2_0[11]}}, wc_sum_r41_l2_0}));

  wire signed [9:0] wc_r42_z3_neg = -($signed({{1{z_3[8]}}, z_3}));
  wire signed [8:0] wc_r42_z11_neg = -($signed(z_11));
  wire signed [8:0] wc_r42_z25_neg = -($signed(z_25));
  wire signed [9:0] wc_r42_z33_neg = -($signed({{1{z_33[8]}}, z_33}));
  wire signed [7:0] wc_r42_c15 = $signed(x_15);
  wire signed [9:0] wc_sum_r42_l0_0 = $signed(wc_r42_z3_neg) + $signed({{1{wc_r42_z11_neg[8]}}, wc_r42_z11_neg});
  wire signed [9:0] wc_sum_r42_l0_1 = $signed({{1{z_22[8]}}, z_22}) + $signed({{1{wc_r42_z25_neg[8]}}, wc_r42_z25_neg});
  wire signed [9:0] wc_sum_r42_l0_2 = $signed(wc_r42_z33_neg) + $signed({{2{wc_r42_c15[7]}}, wc_r42_c15});
  wire signed [10:0] wc_sum_r42_l1_0 = $signed({{1{wc_sum_r42_l0_0[9]}}, wc_sum_r42_l0_0}) + $signed({{1{wc_sum_r42_l0_1[9]}}, wc_sum_r42_l0_1});
  wire signed [11:0] wc_sum_r42_l2_0 = $signed({{1{wc_sum_r42_l1_0[10]}}, wc_sum_r42_l1_0}) + $signed({{2{wc_sum_r42_l0_2[9]}}, wc_sum_r42_l0_2});
  assign o_partial_flat[42*PW +: PW] = $unsigned($signed({{1{wc_sum_r42_l2_0[11]}}, wc_sum_r42_l2_0}));

  wire signed [9:0] wc_r43_z6_neg = -($signed({{1{z_6[8]}}, z_6}));
  wire signed [8:0] wc_r43_z24_neg = -($signed(z_24));
  wire signed [8:0] wc_r43_z47_neg = -($signed(z_47));
  wire signed [7:0] wc_r43_c14 = $signed(x_14);
  wire signed [9:0] wc_sum_r43_l0_0 = $signed(wc_r43_z6_neg) + $signed({{1{wc_r43_z24_neg[8]}}, wc_r43_z24_neg});
  wire signed [9:0] wc_sum_r43_l0_1 = $signed({{1{z_34[8]}}, z_34}) + $signed({{1{wc_r43_z47_neg[8]}}, wc_r43_z47_neg});
  wire signed [10:0] wc_sum_r43_l1_0 = $signed({{1{wc_sum_r43_l0_0[9]}}, wc_sum_r43_l0_0}) + $signed({{1{wc_sum_r43_l0_1[9]}}, wc_sum_r43_l0_1});
  wire signed [11:0] wc_sum_r43_l2_0 = $signed({{1{wc_sum_r43_l1_0[10]}}, wc_sum_r43_l1_0}) + $signed({{4{wc_r43_c14[7]}}, wc_r43_c14});
  assign o_partial_flat[43*PW +: PW] = $unsigned($signed({{1{wc_sum_r43_l2_0[11]}}, wc_sum_r43_l2_0}));

  wire signed [8:0] wc_r44_z17_neg = -($signed(z_17));
  wire signed [7:0] wc_r44_c2 = $signed(x_2);
  wire signed [9:0] wc_sum_r44_l0_0 = $signed({{1{z_5[8]}}, z_5}) + $signed({{1{wc_r44_z17_neg[8]}}, wc_r44_z17_neg});
  wire signed [9:0] wc_sum_r44_l0_1 = $signed({{1{z_24[8]}}, z_24}) + $signed({{1{z_26[8]}}, z_26});
  wire signed [10:0] wc_sum_r44_l1_0 = $signed({{1{wc_sum_r44_l0_0[9]}}, wc_sum_r44_l0_0}) + $signed({{1{wc_sum_r44_l0_1[9]}}, wc_sum_r44_l0_1});
  wire signed [11:0] wc_sum_r44_l2_0 = $signed({{1{wc_sum_r44_l1_0[10]}}, wc_sum_r44_l1_0}) + $signed({{4{wc_r44_c2[7]}}, wc_r44_c2});
  assign o_partial_flat[44*PW +: PW] = $unsigned($signed({{1{wc_sum_r44_l2_0[11]}}, wc_sum_r44_l2_0}));

  wire signed [8:0] wc_r45_z12_neg = -($signed(z_12));
  wire signed [9:0] wc_r45_z20_neg = -($signed({{1{z_20[8]}}, z_20}));
  wire signed [8:0] wc_r45_z43_neg = -($signed(z_43));
  wire signed [8:0] wc_r45_c14 = -($signed({{1{x_14[7]}}, x_14}));
  wire signed [9:0] wc_sum_r45_l0_0 = $signed({{1{wc_r45_z12_neg[8]}}, wc_r45_z12_neg}) + $signed({{1{z_16[8]}}, z_16});
  wire signed [9:0] wc_sum_r45_l0_1 = $signed(wc_r45_z20_neg) + $signed({{1{wc_r45_z43_neg[8]}}, wc_r45_z43_neg});
  wire signed [10:0] wc_sum_r45_l1_0 = $signed({{1{wc_sum_r45_l0_0[9]}}, wc_sum_r45_l0_0}) + $signed({{1{wc_sum_r45_l0_1[9]}}, wc_sum_r45_l0_1});
  wire signed [11:0] wc_sum_r45_l2_0 = $signed({{1{wc_sum_r45_l1_0[10]}}, wc_sum_r45_l1_0}) + $signed({{3{wc_r45_c14[8]}}, wc_r45_c14});
  assign o_partial_flat[45*PW +: PW] = $unsigned($signed({{1{wc_sum_r45_l2_0[11]}}, wc_sum_r45_l2_0}));

  wire signed [8:0] wc_r46_c0 = -($signed({{1{x_0[7]}}, x_0}));
  wire signed [7:0] wc_r46_c9 = $signed(x_9);
  wire signed [9:0] wc_sum_r46_l0_0 = $signed({{1{z_3[8]}}, z_3}) + $signed({{1{z_12[8]}}, z_12});
  wire signed [9:0] wc_sum_r46_l0_1 = $signed({{1{z_36[8]}}, z_36}) + $signed({{1{z_39[8]}}, z_39});
  wire signed [8:0] wc_sum_r46_l0_2 = $signed(wc_r46_c0) + $signed({{1{wc_r46_c9[7]}}, wc_r46_c9});
  wire signed [10:0] wc_sum_r46_l1_0 = $signed({{1{wc_sum_r46_l0_0[9]}}, wc_sum_r46_l0_0}) + $signed({{1{wc_sum_r46_l0_1[9]}}, wc_sum_r46_l0_1});
  wire signed [11:0] wc_sum_r46_l2_0 = $signed({{1{wc_sum_r46_l1_0[10]}}, wc_sum_r46_l1_0}) + $signed({{3{wc_sum_r46_l0_2[8]}}, wc_sum_r46_l0_2});
  assign o_partial_flat[46*PW +: PW] = $unsigned($signed({{1{wc_sum_r46_l2_0[11]}}, wc_sum_r46_l2_0}));

  wire signed [9:0] wc_sum_r47_l0_0 = $signed({{1{z_2[8]}}, z_2}) + $signed({{1{z_6[8]}}, z_6});
  wire signed [9:0] wc_sum_r47_l0_1 = $signed({{1{z_16[8]}}, z_16}) + $signed({{1{z_44[8]}}, z_44});
  wire signed [10:0] wc_sum_r47_l1_0 = $signed({{1{wc_sum_r47_l0_0[9]}}, wc_sum_r47_l0_0}) + $signed({{1{wc_sum_r47_l0_1[9]}}, wc_sum_r47_l0_1});
  assign o_partial_flat[47*PW +: PW] = $unsigned($signed({{2{wc_sum_r47_l1_0[10]}}, wc_sum_r47_l1_0}));

  wire signed [8:0] wc_r48_z1_neg = -($signed(z_1));
  wire signed [8:0] wc_r48_z19_neg = -($signed(z_19));
  wire signed [9:0] wc_r48_z29_neg = -($signed({{1{z_29[8]}}, z_29}));
  wire signed [8:0] wc_r48_c15 = -($signed({{1{x_15[7]}}, x_15}));
  wire signed [9:0] wc_sum_r48_l0_0 = $signed({{1{wc_r48_z1_neg[8]}}, wc_r48_z1_neg}) + $signed({{1{wc_r48_z19_neg[8]}}, wc_r48_z19_neg});
  wire signed [9:0] wc_sum_r48_l0_1 = $signed(wc_r48_z29_neg) + $signed({{1{z_38[8]}}, z_38});
  wire signed [10:0] wc_sum_r48_l1_0 = $signed({{1{wc_sum_r48_l0_0[9]}}, wc_sum_r48_l0_0}) + $signed({{1{wc_sum_r48_l0_1[9]}}, wc_sum_r48_l0_1});
  wire signed [11:0] wc_sum_r48_l2_0 = $signed({{1{wc_sum_r48_l1_0[10]}}, wc_sum_r48_l1_0}) + $signed({{3{wc_r48_c15[8]}}, wc_r48_c15});
  assign o_partial_flat[48*PW +: PW] = $unsigned($signed({{1{wc_sum_r48_l2_0[11]}}, wc_sum_r48_l2_0}));

  wire signed [8:0] wc_r49_z51_neg = -($signed(z_51));
  wire signed [8:0] wc_r49_c14 = -($signed({{1{x_14[7]}}, x_14}));
  wire signed [9:0] wc_sum_r49_l0_0 = $signed({{1{z_4[8]}}, z_4}) + $signed({{1{z_6[8]}}, z_6});
  wire signed [9:0] wc_sum_r49_l0_1 = $signed({{1{z_9[8]}}, z_9}) + $signed({{1{wc_r49_z51_neg[8]}}, wc_r49_z51_neg});
  wire signed [10:0] wc_sum_r49_l1_0 = $signed({{1{wc_sum_r49_l0_0[9]}}, wc_sum_r49_l0_0}) + $signed({{1{wc_sum_r49_l0_1[9]}}, wc_sum_r49_l0_1});
  wire signed [11:0] wc_sum_r49_l2_0 = $signed({{1{wc_sum_r49_l1_0[10]}}, wc_sum_r49_l1_0}) + $signed({{3{wc_r49_c14[8]}}, wc_r49_c14});
  assign o_partial_flat[49*PW +: PW] = $unsigned($signed({{1{wc_sum_r49_l2_0[11]}}, wc_sum_r49_l2_0}));

  wire signed [8:0] wc_r50_z10_neg = -($signed(z_10));
  wire signed [8:0] wc_r50_z16_neg = -($signed(z_16));
  wire signed [7:0] wc_r50_c10 = $signed(x_10);
  wire signed [7:0] wc_r50_c13 = $signed(x_13);
  wire signed [9:0] wc_sum_r50_l0_0 = $signed({{1{z_2[8]}}, z_2}) + $signed({{1{z_6[8]}}, z_6});
  wire signed [9:0] wc_sum_r50_l0_1 = $signed({{1{wc_r50_z10_neg[8]}}, wc_r50_z10_neg}) + $signed({{1{wc_r50_z16_neg[8]}}, wc_r50_z16_neg});
  wire signed [8:0] wc_sum_r50_l0_2 = $signed({{1{wc_r50_c10[7]}}, wc_r50_c10}) + $signed({{1{wc_r50_c13[7]}}, wc_r50_c13});
  wire signed [10:0] wc_sum_r50_l1_0 = $signed({{1{wc_sum_r50_l0_0[9]}}, wc_sum_r50_l0_0}) + $signed({{1{wc_sum_r50_l0_1[9]}}, wc_sum_r50_l0_1});
  wire signed [11:0] wc_sum_r50_l2_0 = $signed({{1{wc_sum_r50_l1_0[10]}}, wc_sum_r50_l1_0}) + $signed({{3{wc_sum_r50_l0_2[8]}}, wc_sum_r50_l0_2});
  assign o_partial_flat[50*PW +: PW] = $unsigned($signed({{1{wc_sum_r50_l2_0[11]}}, wc_sum_r50_l2_0}));

  wire signed [9:0] wc_r51_z2_neg = -($signed({{1{z_2[8]}}, z_2}));
  wire signed [9:0] wc_r51_z8_neg = -($signed({{1{z_8[8]}}, z_8}));
  wire signed [9:0] wc_r51_z21_neg = -($signed({{1{z_21[8]}}, z_21}));
  wire signed [7:0] wc_r51_c13 = $signed(x_13);
  wire signed [9:0] wc_sum_r51_l0_0 = $signed(wc_r51_z2_neg) + $signed({{1{z_6[8]}}, z_6});
  wire signed [9:0] wc_sum_r51_l0_1 = $signed(wc_r51_z8_neg) + $signed({{1{z_20[8]}}, z_20});
  wire signed [9:0] wc_sum_r51_l0_2 = $signed(wc_r51_z21_neg) + $signed({{2{wc_r51_c13[7]}}, wc_r51_c13});
  wire signed [10:0] wc_sum_r51_l1_0 = $signed({{1{wc_sum_r51_l0_0[9]}}, wc_sum_r51_l0_0}) + $signed({{1{wc_sum_r51_l0_1[9]}}, wc_sum_r51_l0_1});
  wire signed [11:0] wc_sum_r51_l2_0 = $signed({{1{wc_sum_r51_l1_0[10]}}, wc_sum_r51_l1_0}) + $signed({{2{wc_sum_r51_l0_2[9]}}, wc_sum_r51_l0_2});
  assign o_partial_flat[51*PW +: PW] = $unsigned($signed({{1{wc_sum_r51_l2_0[11]}}, wc_sum_r51_l2_0}));

  wire signed [8:0] wc_r52_z0_neg = -($signed(z_0));
  wire signed [8:0] wc_r52_z17_neg = -($signed(z_17));
  wire signed [8:0] wc_r52_c9 = -($signed({{1{x_9[7]}}, x_9}));
  wire signed [9:0] wc_sum_r52_l0_0 = $signed({{1{wc_r52_z0_neg[8]}}, wc_r52_z0_neg}) + $signed({{1{z_15[8]}}, z_15});
  wire signed [9:0] wc_sum_r52_l0_1 = $signed({{1{wc_r52_z17_neg[8]}}, wc_r52_z17_neg}) + $signed({{1{z_37[8]}}, z_37});
  wire signed [10:0] wc_sum_r52_l1_0 = $signed({{1{wc_sum_r52_l0_0[9]}}, wc_sum_r52_l0_0}) + $signed({{1{wc_sum_r52_l0_1[9]}}, wc_sum_r52_l0_1});
  wire signed [11:0] wc_sum_r52_l2_0 = $signed({{1{wc_sum_r52_l1_0[10]}}, wc_sum_r52_l1_0}) + $signed({{3{wc_r52_c9[8]}}, wc_r52_c9});
  assign o_partial_flat[52*PW +: PW] = $unsigned($signed({{1{wc_sum_r52_l2_0[11]}}, wc_sum_r52_l2_0}));

  wire signed [9:0] wc_r53_z8_neg = -($signed({{1{z_8[8]}}, z_8}));
  wire signed [9:0] wc_r53_z28_neg = -($signed({{1{z_28[8]}}, z_28}));
  wire signed [9:0] wc_r53_z34_neg = -($signed({{1{z_34[8]}}, z_34}));
  wire signed [8:0] wc_r53_z42_neg = -($signed(z_42));
  wire signed [9:0] wc_sum_r53_l0_0 = $signed(wc_r53_z8_neg) + $signed({{1{z_18[8]}}, z_18});
  wire signed [10:0] wc_sum_r53_l0_1 = $signed({{1{wc_r53_z28_neg[9]}}, wc_r53_z28_neg}) + $signed({{1{wc_r53_z34_neg[9]}}, wc_r53_z34_neg});
  wire signed [10:0] wc_sum_r53_l1_0 = $signed({{1{wc_sum_r53_l0_0[9]}}, wc_sum_r53_l0_0}) + $signed(wc_sum_r53_l0_1);
  wire signed [11:0] wc_sum_r53_l2_0 = $signed({{1{wc_sum_r53_l1_0[10]}}, wc_sum_r53_l1_0}) + $signed({{3{wc_r53_z42_neg[8]}}, wc_r53_z42_neg});
  assign o_partial_flat[53*PW +: PW] = $unsigned($signed({{1{wc_sum_r53_l2_0[11]}}, wc_sum_r53_l2_0}));

  wire signed [8:0] wc_r54_z0_neg = -($signed(z_0));
  wire signed [8:0] wc_r54_z22_neg = -($signed(z_22));
  wire signed [9:0] wc_r54_z37_neg = -($signed({{1{z_37[8]}}, z_37}));
  wire signed [7:0] wc_r54_c0 = $signed(x_0);
  wire signed [7:0] wc_r54_c5 = $signed(x_5);
  wire signed [9:0] wc_sum_r54_l0_0 = $signed({{1{wc_r54_z0_neg[8]}}, wc_r54_z0_neg}) + $signed({{1{z_7[8]}}, z_7});
  wire signed [9:0] wc_sum_r54_l0_1 = $signed({{1{wc_r54_z22_neg[8]}}, wc_r54_z22_neg}) + $signed(wc_r54_z37_neg);
  wire signed [8:0] wc_sum_r54_l0_2 = $signed({{1{wc_r54_c0[7]}}, wc_r54_c0}) + $signed({{1{wc_r54_c5[7]}}, wc_r54_c5});
  wire signed [10:0] wc_sum_r54_l1_0 = $signed({{1{wc_sum_r54_l0_0[9]}}, wc_sum_r54_l0_0}) + $signed({{1{wc_sum_r54_l0_1[9]}}, wc_sum_r54_l0_1});
  wire signed [11:0] wc_sum_r54_l2_0 = $signed({{1{wc_sum_r54_l1_0[10]}}, wc_sum_r54_l1_0}) + $signed({{3{wc_sum_r54_l0_2[8]}}, wc_sum_r54_l0_2});
  assign o_partial_flat[54*PW +: PW] = $unsigned($signed({{1{wc_sum_r54_l2_0[11]}}, wc_sum_r54_l2_0}));

  wire signed [8:0] wc_r55_z1_neg = -($signed(z_1));
  wire signed [9:0] wc_r55_z21_neg = -($signed({{1{z_21[8]}}, z_21}));
  wire signed [8:0] wc_r55_z26_neg = -($signed(z_26));
  wire signed [8:0] wc_r55_c0 = -($signed({{1{x_0[7]}}, x_0}));
  wire signed [7:0] wc_r55_c13 = $signed(x_13);
  wire signed [7:0] wc_r55_c14 = $signed(x_14);
  wire signed [9:0] wc_sum_r55_l0_0 = $signed({{1{wc_r55_z1_neg[8]}}, wc_r55_z1_neg}) + $signed({{1{z_3[8]}}, z_3});
  wire signed [9:0] wc_sum_r55_l0_1 = $signed(wc_r55_z21_neg) + $signed({{1{wc_r55_z26_neg[8]}}, wc_r55_z26_neg});
  wire signed [8:0] wc_sum_r55_l0_2 = $signed(wc_r55_c0) + $signed({{1{wc_r55_c13[7]}}, wc_r55_c13});
  wire signed [10:0] wc_sum_r55_l1_0 = $signed({{1{wc_sum_r55_l0_0[9]}}, wc_sum_r55_l0_0}) + $signed({{1{wc_sum_r55_l0_1[9]}}, wc_sum_r55_l0_1});
  wire signed [9:0] wc_sum_r55_l1_1 = $signed({{1{wc_sum_r55_l0_2[8]}}, wc_sum_r55_l0_2}) + $signed({{2{wc_r55_c14[7]}}, wc_r55_c14});
  wire signed [11:0] wc_sum_r55_l2_0 = $signed({{1{wc_sum_r55_l1_0[10]}}, wc_sum_r55_l1_0}) + $signed({{2{wc_sum_r55_l1_1[9]}}, wc_sum_r55_l1_1});
  assign o_partial_flat[55*PW +: PW] = $unsigned($signed({{1{wc_sum_r55_l2_0[11]}}, wc_sum_r55_l2_0}));

  wire signed [9:0] wc_r56_z4_neg = -($signed({{1{z_4[8]}}, z_4}));
  wire signed [8:0] wc_r56_c5 = -($signed({{1{x_5[7]}}, x_5}));
  wire signed [7:0] wc_r56_c7 = $signed(x_7);
  wire signed [8:0] wc_r56_c11 = -($signed({{1{x_11[7]}}, x_11}));
  wire signed [9:0] wc_sum_r56_l0_0 = $signed({{1{z_3[8]}}, z_3}) + $signed(wc_r56_z4_neg);
  wire signed [9:0] wc_sum_r56_l0_1 = $signed({{1{z_22[8]}}, z_22}) + $signed({{1{z_42[8]}}, z_42});
  wire signed [8:0] wc_sum_r56_l0_2 = $signed(wc_r56_c5) + $signed({{1{wc_r56_c7[7]}}, wc_r56_c7});
  wire signed [10:0] wc_sum_r56_l1_0 = $signed({{1{wc_sum_r56_l0_0[9]}}, wc_sum_r56_l0_0}) + $signed({{1{wc_sum_r56_l0_1[9]}}, wc_sum_r56_l0_1});
  wire signed [9:0] wc_sum_r56_l1_1 = $signed({{1{wc_sum_r56_l0_2[8]}}, wc_sum_r56_l0_2}) + $signed({{1{wc_r56_c11[8]}}, wc_r56_c11});
  wire signed [11:0] wc_sum_r56_l2_0 = $signed({{1{wc_sum_r56_l1_0[10]}}, wc_sum_r56_l1_0}) + $signed({{2{wc_sum_r56_l1_1[9]}}, wc_sum_r56_l1_1});
  assign o_partial_flat[56*PW +: PW] = $unsigned($signed({{1{wc_sum_r56_l2_0[11]}}, wc_sum_r56_l2_0}));

  wire signed [8:0] wc_r57_z0_neg = -($signed(z_0));
  wire signed [9:0] wc_r57_z8_neg = -($signed({{1{z_8[8]}}, z_8}));
  wire signed [8:0] wc_r57_z42_neg = -($signed(z_42));
  wire signed [9:0] wc_sum_r57_l0_0 = $signed({{1{wc_r57_z0_neg[8]}}, wc_r57_z0_neg}) + $signed(wc_r57_z8_neg);
  wire signed [9:0] wc_sum_r57_l0_1 = $signed({{1{z_23[8]}}, z_23}) + $signed({{1{z_37[8]}}, z_37});
  wire signed [10:0] wc_sum_r57_l1_0 = $signed({{1{wc_sum_r57_l0_0[9]}}, wc_sum_r57_l0_0}) + $signed({{1{wc_sum_r57_l0_1[9]}}, wc_sum_r57_l0_1});
  wire signed [11:0] wc_sum_r57_l2_0 = $signed({{1{wc_sum_r57_l1_0[10]}}, wc_sum_r57_l1_0}) + $signed({{3{wc_r57_z42_neg[8]}}, wc_r57_z42_neg});
  assign o_partial_flat[57*PW +: PW] = $unsigned($signed({{1{wc_sum_r57_l2_0[11]}}, wc_sum_r57_l2_0}));

  wire signed [8:0] wc_r58_z24_neg = -($signed(z_24));
  wire signed [7:0] wc_r58_c8 = $signed(x_8);
  wire signed [7:0] wc_r58_c12 = $signed(x_12);
  wire signed [9:0] wc_sum_r58_l0_0 = $signed({{1{z_1[8]}}, z_1}) + $signed({{1{z_6[8]}}, z_6});
  wire signed [9:0] wc_sum_r58_l0_1 = $signed({{1{wc_r58_z24_neg[8]}}, wc_r58_z24_neg}) + $signed({{1{z_34[8]}}, z_34});
  wire signed [8:0] wc_sum_r58_l0_2 = $signed({{1{wc_r58_c8[7]}}, wc_r58_c8}) + $signed({{1{wc_r58_c12[7]}}, wc_r58_c12});
  wire signed [10:0] wc_sum_r58_l1_0 = $signed({{1{wc_sum_r58_l0_0[9]}}, wc_sum_r58_l0_0}) + $signed({{1{wc_sum_r58_l0_1[9]}}, wc_sum_r58_l0_1});
  wire signed [11:0] wc_sum_r58_l2_0 = $signed({{1{wc_sum_r58_l1_0[10]}}, wc_sum_r58_l1_0}) + $signed({{3{wc_sum_r58_l0_2[8]}}, wc_sum_r58_l0_2});
  assign o_partial_flat[58*PW +: PW] = $unsigned($signed({{1{wc_sum_r58_l2_0[11]}}, wc_sum_r58_l2_0}));

  wire signed [9:0] wc_r59_z5_neg = -($signed({{1{z_5[8]}}, z_5}));
  wire signed [9:0] wc_r59_z38_neg = -($signed({{1{z_38[8]}}, z_38}));
  wire signed [7:0] wc_r59_c7 = $signed(x_7);
  wire signed [7:0] wc_r59_c14 = $signed(x_14);
  wire signed [7:0] wc_r59_c15 = $signed(x_15);
  wire signed [9:0] wc_sum_r59_l0_0 = $signed(wc_r59_z5_neg) + $signed({{1{z_19[8]}}, z_19});
  wire signed [9:0] wc_sum_r59_l0_1 = $signed(wc_r59_z38_neg) + $signed({{2{wc_r59_c7[7]}}, wc_r59_c7});
  wire signed [8:0] wc_sum_r59_l0_2 = $signed({{1{wc_r59_c14[7]}}, wc_r59_c14}) + $signed({{1{wc_r59_c15[7]}}, wc_r59_c15});
  wire signed [10:0] wc_sum_r59_l1_0 = $signed({{1{wc_sum_r59_l0_0[9]}}, wc_sum_r59_l0_0}) + $signed({{1{wc_sum_r59_l0_1[9]}}, wc_sum_r59_l0_1});
  wire signed [11:0] wc_sum_r59_l2_0 = $signed({{1{wc_sum_r59_l1_0[10]}}, wc_sum_r59_l1_0}) + $signed({{3{wc_sum_r59_l0_2[8]}}, wc_sum_r59_l0_2});
  assign o_partial_flat[59*PW +: PW] = $unsigned($signed({{1{wc_sum_r59_l2_0[11]}}, wc_sum_r59_l2_0}));

  wire signed [9:0] wc_r60_z28_neg = -($signed({{1{z_28[8]}}, z_28}));
  wire signed [8:0] wc_r60_c9 = -($signed({{1{x_9[7]}}, x_9}));
  wire signed [9:0] wc_sum_r60_l0_0 = $signed({{1{z_2[8]}}, z_2}) + $signed({{1{z_4[8]}}, z_4});
  wire signed [9:0] wc_sum_r60_l0_1 = $signed({{1{z_10[8]}}, z_10}) + $signed(wc_r60_z28_neg);
  wire signed [9:0] wc_sum_r60_l0_2 = $signed({{1{z_50[8]}}, z_50}) + $signed({{1{wc_r60_c9[8]}}, wc_r60_c9});
  wire signed [10:0] wc_sum_r60_l1_0 = $signed({{1{wc_sum_r60_l0_0[9]}}, wc_sum_r60_l0_0}) + $signed({{1{wc_sum_r60_l0_1[9]}}, wc_sum_r60_l0_1});
  wire signed [11:0] wc_sum_r60_l2_0 = $signed({{1{wc_sum_r60_l1_0[10]}}, wc_sum_r60_l1_0}) + $signed({{2{wc_sum_r60_l0_2[9]}}, wc_sum_r60_l0_2});
  assign o_partial_flat[60*PW +: PW] = $unsigned($signed({{1{wc_sum_r60_l2_0[11]}}, wc_sum_r60_l2_0}));

  wire signed [8:0] wc_r61_z10_neg = -($signed(z_10));
  wire signed [9:0] wc_r61_z15_neg = -($signed({{1{z_15[8]}}, z_15}));
  wire signed [7:0] wc_r61_c4 = $signed(x_4);
  wire signed [7:0] wc_r61_c8 = $signed(x_8);
  wire signed [9:0] wc_sum_r61_l0_0 = $signed({{1{z_2[8]}}, z_2}) + $signed({{1{wc_r61_z10_neg[8]}}, wc_r61_z10_neg});
  wire signed [9:0] wc_sum_r61_l0_1 = $signed({{1{z_11[8]}}, z_11}) + $signed(wc_r61_z15_neg);
  wire signed [9:0] wc_sum_r61_l0_2 = $signed({{1{z_16[8]}}, z_16}) + $signed({{2{wc_r61_c4[7]}}, wc_r61_c4});
  wire signed [10:0] wc_sum_r61_l1_0 = $signed({{1{wc_sum_r61_l0_0[9]}}, wc_sum_r61_l0_0}) + $signed({{1{wc_sum_r61_l0_1[9]}}, wc_sum_r61_l0_1});
  wire signed [9:0] wc_sum_r61_l1_1 = $signed(wc_sum_r61_l0_2) + $signed({{2{wc_r61_c8[7]}}, wc_r61_c8});
  wire signed [11:0] wc_sum_r61_l2_0 = $signed({{1{wc_sum_r61_l1_0[10]}}, wc_sum_r61_l1_0}) + $signed({{2{wc_sum_r61_l1_1[9]}}, wc_sum_r61_l1_1});
  assign o_partial_flat[61*PW +: PW] = $unsigned($signed({{1{wc_sum_r61_l2_0[11]}}, wc_sum_r61_l2_0}));

  wire signed [8:0] wc_r62_z53_neg = -($signed(z_53));
  wire signed [8:0] wc_r62_c14 = -($signed({{1{x_14[7]}}, x_14}));
  wire signed [9:0] wc_sum_r62_l0_0 = $signed({{1{z_0[8]}}, z_0}) + $signed({{1{z_10[8]}}, z_10});
  wire signed [9:0] wc_sum_r62_l0_1 = $signed({{1{z_16[8]}}, z_16}) + $signed({{1{z_20[8]}}, z_20});
  wire signed [9:0] wc_sum_r62_l0_2 = $signed({{1{wc_r62_z53_neg[8]}}, wc_r62_z53_neg}) + $signed({{1{wc_r62_c14[8]}}, wc_r62_c14});
  wire signed [10:0] wc_sum_r62_l1_0 = $signed({{1{wc_sum_r62_l0_0[9]}}, wc_sum_r62_l0_0}) + $signed({{1{wc_sum_r62_l0_1[9]}}, wc_sum_r62_l0_1});
  wire signed [11:0] wc_sum_r62_l2_0 = $signed({{1{wc_sum_r62_l1_0[10]}}, wc_sum_r62_l1_0}) + $signed({{2{wc_sum_r62_l0_2[9]}}, wc_sum_r62_l0_2});
  assign o_partial_flat[62*PW +: PW] = $unsigned($signed({{1{wc_sum_r62_l2_0[11]}}, wc_sum_r62_l2_0}));

  wire signed [8:0] wc_r63_z1_neg = -($signed(z_1));
  wire signed [8:0] wc_r63_z16_neg = -($signed(z_16));
  wire signed [9:0] wc_r63_z37_neg = -($signed({{1{z_37[8]}}, z_37}));
  wire signed [8:0] wc_r63_z53_neg = -($signed(z_53));
  wire signed [7:0] wc_r63_c5 = $signed(x_5);
  wire signed [9:0] wc_sum_r63_l0_0 = $signed({{1{wc_r63_z1_neg[8]}}, wc_r63_z1_neg}) + $signed({{1{z_3[8]}}, z_3});
  wire signed [9:0] wc_sum_r63_l0_1 = $signed({{1{z_15[8]}}, z_15}) + $signed({{1{wc_r63_z16_neg[8]}}, wc_r63_z16_neg});
  wire signed [9:0] wc_sum_r63_l0_2 = $signed(wc_r63_z37_neg) + $signed({{1{wc_r63_z53_neg[8]}}, wc_r63_z53_neg});
  wire signed [10:0] wc_sum_r63_l1_0 = $signed({{1{wc_sum_r63_l0_0[9]}}, wc_sum_r63_l0_0}) + $signed({{1{wc_sum_r63_l0_1[9]}}, wc_sum_r63_l0_1});
  wire signed [10:0] wc_sum_r63_l1_1 = $signed({{1{wc_sum_r63_l0_2[9]}}, wc_sum_r63_l0_2}) + $signed({{3{wc_r63_c5[7]}}, wc_r63_c5});
  wire signed [11:0] wc_sum_r63_l2_0 = $signed({{1{wc_sum_r63_l1_0[10]}}, wc_sum_r63_l1_0}) + $signed({{1{wc_sum_r63_l1_1[10]}}, wc_sum_r63_l1_1});
  assign o_partial_flat[63*PW +: PW] = $unsigned($signed({{1{wc_sum_r63_l2_0[11]}}, wc_sum_r63_l2_0}));

endmodule
`default_nettype wire
