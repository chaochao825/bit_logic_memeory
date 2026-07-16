`timescale 1ns/1ps
`default_nettype none
module tb_chisel_hvq_l0_q_proj_d8_r16_g8_h16_e0_125_mfb0e4989_6d549163;
  localparam integer XW = 8;
  localparam integer ACCW = 15;
  localparam integer ROWS = 16;
  localparam integer GROUPS = 8;
  localparam integer D = 8;
  localparam integer TESTS = 25;
  reg gg_clk;
  reg gg_rst_n;
  reg i_w_start;
  reg i_w_valid;
  reg [D*XW-1:0] i_w_x_flat;
  wire direct_valid;
  wire hybrid_valid;
  wire [ROWS*ACCW-1:0] direct_y_flat;
  wire [ROWS*ACCW-1:0] hybrid_y_flat;
  integer comparisons;

  ChiselHvqDirect_l0_q_proj_d8_r16_g8_h16_e0_125_mfb0e4989_6d549163 u_direct (
      .gg_clk(gg_clk),
      .gg_rst_n(gg_rst_n),
      .i_w_start(i_w_start),
      .i_w_valid(i_w_valid),
      .i_w_x_flat(i_w_x_flat),
      .o_r_valid(direct_valid),
      .o_r_y_flat(direct_y_flat)
  );
  ChiselHvqHybrid_l0_q_proj_d8_r16_g8_h16_e0_125_mfb0e4989_6d549163 u_hybrid (
      .gg_clk(gg_clk),
      .gg_rst_n(gg_rst_n),
      .i_w_start(i_w_start),
      .i_w_valid(i_w_valid),
      .i_w_x_flat(i_w_x_flat),
      .o_r_valid(hybrid_valid),
      .o_r_y_flat(hybrid_y_flat)
  );

  always #5 gg_clk = ~gg_clk;

  task automatic load_group(input integer test_id, input integer group_id);
    begin
      i_w_x_flat = {D*XW{1'b0}};
      case (test_id)
        0: begin
          if (group_id == 0) begin
            i_w_x_flat[0*XW +: XW] = 8'sd0;
            i_w_x_flat[1*XW +: XW] = 8'sd0;
            i_w_x_flat[2*XW +: XW] = 8'sd0;
            i_w_x_flat[3*XW +: XW] = 8'sd0;
            i_w_x_flat[4*XW +: XW] = 8'sd0;
            i_w_x_flat[5*XW +: XW] = 8'sd0;
            i_w_x_flat[6*XW +: XW] = 8'sd0;
            i_w_x_flat[7*XW +: XW] = 8'sd0;
          end
          if (group_id == 1) begin
            i_w_x_flat[0*XW +: XW] = 8'sd0;
            i_w_x_flat[1*XW +: XW] = 8'sd0;
            i_w_x_flat[2*XW +: XW] = 8'sd0;
            i_w_x_flat[3*XW +: XW] = 8'sd0;
            i_w_x_flat[4*XW +: XW] = 8'sd0;
            i_w_x_flat[5*XW +: XW] = 8'sd0;
            i_w_x_flat[6*XW +: XW] = 8'sd0;
            i_w_x_flat[7*XW +: XW] = 8'sd0;
          end
          if (group_id == 2) begin
            i_w_x_flat[0*XW +: XW] = 8'sd0;
            i_w_x_flat[1*XW +: XW] = 8'sd0;
            i_w_x_flat[2*XW +: XW] = 8'sd0;
            i_w_x_flat[3*XW +: XW] = 8'sd0;
            i_w_x_flat[4*XW +: XW] = 8'sd0;
            i_w_x_flat[5*XW +: XW] = 8'sd0;
            i_w_x_flat[6*XW +: XW] = 8'sd0;
            i_w_x_flat[7*XW +: XW] = 8'sd0;
          end
          if (group_id == 3) begin
            i_w_x_flat[0*XW +: XW] = 8'sd0;
            i_w_x_flat[1*XW +: XW] = 8'sd0;
            i_w_x_flat[2*XW +: XW] = 8'sd0;
            i_w_x_flat[3*XW +: XW] = 8'sd0;
            i_w_x_flat[4*XW +: XW] = 8'sd0;
            i_w_x_flat[5*XW +: XW] = 8'sd0;
            i_w_x_flat[6*XW +: XW] = 8'sd0;
            i_w_x_flat[7*XW +: XW] = 8'sd0;
          end
          if (group_id == 4) begin
            i_w_x_flat[0*XW +: XW] = 8'sd0;
            i_w_x_flat[1*XW +: XW] = 8'sd0;
            i_w_x_flat[2*XW +: XW] = 8'sd0;
            i_w_x_flat[3*XW +: XW] = 8'sd0;
            i_w_x_flat[4*XW +: XW] = 8'sd0;
            i_w_x_flat[5*XW +: XW] = 8'sd0;
            i_w_x_flat[6*XW +: XW] = 8'sd0;
            i_w_x_flat[7*XW +: XW] = 8'sd0;
          end
          if (group_id == 5) begin
            i_w_x_flat[0*XW +: XW] = 8'sd0;
            i_w_x_flat[1*XW +: XW] = 8'sd0;
            i_w_x_flat[2*XW +: XW] = 8'sd0;
            i_w_x_flat[3*XW +: XW] = 8'sd0;
            i_w_x_flat[4*XW +: XW] = 8'sd0;
            i_w_x_flat[5*XW +: XW] = 8'sd0;
            i_w_x_flat[6*XW +: XW] = 8'sd0;
            i_w_x_flat[7*XW +: XW] = 8'sd0;
          end
          if (group_id == 6) begin
            i_w_x_flat[0*XW +: XW] = 8'sd0;
            i_w_x_flat[1*XW +: XW] = 8'sd0;
            i_w_x_flat[2*XW +: XW] = 8'sd0;
            i_w_x_flat[3*XW +: XW] = 8'sd0;
            i_w_x_flat[4*XW +: XW] = 8'sd0;
            i_w_x_flat[5*XW +: XW] = 8'sd0;
            i_w_x_flat[6*XW +: XW] = 8'sd0;
            i_w_x_flat[7*XW +: XW] = 8'sd0;
          end
          if (group_id == 7) begin
            i_w_x_flat[0*XW +: XW] = 8'sd0;
            i_w_x_flat[1*XW +: XW] = 8'sd0;
            i_w_x_flat[2*XW +: XW] = 8'sd0;
            i_w_x_flat[3*XW +: XW] = 8'sd0;
            i_w_x_flat[4*XW +: XW] = 8'sd0;
            i_w_x_flat[5*XW +: XW] = 8'sd0;
            i_w_x_flat[6*XW +: XW] = 8'sd0;
            i_w_x_flat[7*XW +: XW] = 8'sd0;
          end
        end
        1: begin
          if (group_id == 0) begin
            i_w_x_flat[0*XW +: XW] = 8'sd127;
            i_w_x_flat[1*XW +: XW] = 8'sd127;
            i_w_x_flat[2*XW +: XW] = 8'sd127;
            i_w_x_flat[3*XW +: XW] = 8'sd127;
            i_w_x_flat[4*XW +: XW] = 8'sd127;
            i_w_x_flat[5*XW +: XW] = 8'sd127;
            i_w_x_flat[6*XW +: XW] = 8'sd127;
            i_w_x_flat[7*XW +: XW] = 8'sd127;
          end
          if (group_id == 1) begin
            i_w_x_flat[0*XW +: XW] = 8'sd127;
            i_w_x_flat[1*XW +: XW] = 8'sd127;
            i_w_x_flat[2*XW +: XW] = 8'sd127;
            i_w_x_flat[3*XW +: XW] = 8'sd127;
            i_w_x_flat[4*XW +: XW] = 8'sd127;
            i_w_x_flat[5*XW +: XW] = 8'sd127;
            i_w_x_flat[6*XW +: XW] = 8'sd127;
            i_w_x_flat[7*XW +: XW] = 8'sd127;
          end
          if (group_id == 2) begin
            i_w_x_flat[0*XW +: XW] = 8'sd127;
            i_w_x_flat[1*XW +: XW] = 8'sd127;
            i_w_x_flat[2*XW +: XW] = 8'sd127;
            i_w_x_flat[3*XW +: XW] = 8'sd127;
            i_w_x_flat[4*XW +: XW] = 8'sd127;
            i_w_x_flat[5*XW +: XW] = 8'sd127;
            i_w_x_flat[6*XW +: XW] = 8'sd127;
            i_w_x_flat[7*XW +: XW] = 8'sd127;
          end
          if (group_id == 3) begin
            i_w_x_flat[0*XW +: XW] = 8'sd127;
            i_w_x_flat[1*XW +: XW] = 8'sd127;
            i_w_x_flat[2*XW +: XW] = 8'sd127;
            i_w_x_flat[3*XW +: XW] = 8'sd127;
            i_w_x_flat[4*XW +: XW] = 8'sd127;
            i_w_x_flat[5*XW +: XW] = 8'sd127;
            i_w_x_flat[6*XW +: XW] = 8'sd127;
            i_w_x_flat[7*XW +: XW] = 8'sd127;
          end
          if (group_id == 4) begin
            i_w_x_flat[0*XW +: XW] = 8'sd127;
            i_w_x_flat[1*XW +: XW] = 8'sd127;
            i_w_x_flat[2*XW +: XW] = 8'sd127;
            i_w_x_flat[3*XW +: XW] = 8'sd127;
            i_w_x_flat[4*XW +: XW] = 8'sd127;
            i_w_x_flat[5*XW +: XW] = 8'sd127;
            i_w_x_flat[6*XW +: XW] = 8'sd127;
            i_w_x_flat[7*XW +: XW] = 8'sd127;
          end
          if (group_id == 5) begin
            i_w_x_flat[0*XW +: XW] = 8'sd127;
            i_w_x_flat[1*XW +: XW] = 8'sd127;
            i_w_x_flat[2*XW +: XW] = 8'sd127;
            i_w_x_flat[3*XW +: XW] = 8'sd127;
            i_w_x_flat[4*XW +: XW] = 8'sd127;
            i_w_x_flat[5*XW +: XW] = 8'sd127;
            i_w_x_flat[6*XW +: XW] = 8'sd127;
            i_w_x_flat[7*XW +: XW] = 8'sd127;
          end
          if (group_id == 6) begin
            i_w_x_flat[0*XW +: XW] = 8'sd127;
            i_w_x_flat[1*XW +: XW] = 8'sd127;
            i_w_x_flat[2*XW +: XW] = 8'sd127;
            i_w_x_flat[3*XW +: XW] = 8'sd127;
            i_w_x_flat[4*XW +: XW] = 8'sd127;
            i_w_x_flat[5*XW +: XW] = 8'sd127;
            i_w_x_flat[6*XW +: XW] = 8'sd127;
            i_w_x_flat[7*XW +: XW] = 8'sd127;
          end
          if (group_id == 7) begin
            i_w_x_flat[0*XW +: XW] = 8'sd127;
            i_w_x_flat[1*XW +: XW] = 8'sd127;
            i_w_x_flat[2*XW +: XW] = 8'sd127;
            i_w_x_flat[3*XW +: XW] = 8'sd127;
            i_w_x_flat[4*XW +: XW] = 8'sd127;
            i_w_x_flat[5*XW +: XW] = 8'sd127;
            i_w_x_flat[6*XW +: XW] = 8'sd127;
            i_w_x_flat[7*XW +: XW] = 8'sd127;
          end
        end
        2: begin
          if (group_id == 0) begin
            i_w_x_flat[0*XW +: XW] = -8'sd128;
            i_w_x_flat[1*XW +: XW] = -8'sd128;
            i_w_x_flat[2*XW +: XW] = -8'sd128;
            i_w_x_flat[3*XW +: XW] = -8'sd128;
            i_w_x_flat[4*XW +: XW] = -8'sd128;
            i_w_x_flat[5*XW +: XW] = -8'sd128;
            i_w_x_flat[6*XW +: XW] = -8'sd128;
            i_w_x_flat[7*XW +: XW] = -8'sd128;
          end
          if (group_id == 1) begin
            i_w_x_flat[0*XW +: XW] = -8'sd128;
            i_w_x_flat[1*XW +: XW] = -8'sd128;
            i_w_x_flat[2*XW +: XW] = -8'sd128;
            i_w_x_flat[3*XW +: XW] = -8'sd128;
            i_w_x_flat[4*XW +: XW] = -8'sd128;
            i_w_x_flat[5*XW +: XW] = -8'sd128;
            i_w_x_flat[6*XW +: XW] = -8'sd128;
            i_w_x_flat[7*XW +: XW] = -8'sd128;
          end
          if (group_id == 2) begin
            i_w_x_flat[0*XW +: XW] = -8'sd128;
            i_w_x_flat[1*XW +: XW] = -8'sd128;
            i_w_x_flat[2*XW +: XW] = -8'sd128;
            i_w_x_flat[3*XW +: XW] = -8'sd128;
            i_w_x_flat[4*XW +: XW] = -8'sd128;
            i_w_x_flat[5*XW +: XW] = -8'sd128;
            i_w_x_flat[6*XW +: XW] = -8'sd128;
            i_w_x_flat[7*XW +: XW] = -8'sd128;
          end
          if (group_id == 3) begin
            i_w_x_flat[0*XW +: XW] = -8'sd128;
            i_w_x_flat[1*XW +: XW] = -8'sd128;
            i_w_x_flat[2*XW +: XW] = -8'sd128;
            i_w_x_flat[3*XW +: XW] = -8'sd128;
            i_w_x_flat[4*XW +: XW] = -8'sd128;
            i_w_x_flat[5*XW +: XW] = -8'sd128;
            i_w_x_flat[6*XW +: XW] = -8'sd128;
            i_w_x_flat[7*XW +: XW] = -8'sd128;
          end
          if (group_id == 4) begin
            i_w_x_flat[0*XW +: XW] = -8'sd128;
            i_w_x_flat[1*XW +: XW] = -8'sd128;
            i_w_x_flat[2*XW +: XW] = -8'sd128;
            i_w_x_flat[3*XW +: XW] = -8'sd128;
            i_w_x_flat[4*XW +: XW] = -8'sd128;
            i_w_x_flat[5*XW +: XW] = -8'sd128;
            i_w_x_flat[6*XW +: XW] = -8'sd128;
            i_w_x_flat[7*XW +: XW] = -8'sd128;
          end
          if (group_id == 5) begin
            i_w_x_flat[0*XW +: XW] = -8'sd128;
            i_w_x_flat[1*XW +: XW] = -8'sd128;
            i_w_x_flat[2*XW +: XW] = -8'sd128;
            i_w_x_flat[3*XW +: XW] = -8'sd128;
            i_w_x_flat[4*XW +: XW] = -8'sd128;
            i_w_x_flat[5*XW +: XW] = -8'sd128;
            i_w_x_flat[6*XW +: XW] = -8'sd128;
            i_w_x_flat[7*XW +: XW] = -8'sd128;
          end
          if (group_id == 6) begin
            i_w_x_flat[0*XW +: XW] = -8'sd128;
            i_w_x_flat[1*XW +: XW] = -8'sd128;
            i_w_x_flat[2*XW +: XW] = -8'sd128;
            i_w_x_flat[3*XW +: XW] = -8'sd128;
            i_w_x_flat[4*XW +: XW] = -8'sd128;
            i_w_x_flat[5*XW +: XW] = -8'sd128;
            i_w_x_flat[6*XW +: XW] = -8'sd128;
            i_w_x_flat[7*XW +: XW] = -8'sd128;
          end
          if (group_id == 7) begin
            i_w_x_flat[0*XW +: XW] = -8'sd128;
            i_w_x_flat[1*XW +: XW] = -8'sd128;
            i_w_x_flat[2*XW +: XW] = -8'sd128;
            i_w_x_flat[3*XW +: XW] = -8'sd128;
            i_w_x_flat[4*XW +: XW] = -8'sd128;
            i_w_x_flat[5*XW +: XW] = -8'sd128;
            i_w_x_flat[6*XW +: XW] = -8'sd128;
            i_w_x_flat[7*XW +: XW] = -8'sd128;
          end
        end
        3: begin
          if (group_id == 0) begin
            i_w_x_flat[0*XW +: XW] = 8'sd127;
            i_w_x_flat[1*XW +: XW] = -8'sd128;
            i_w_x_flat[2*XW +: XW] = 8'sd127;
            i_w_x_flat[3*XW +: XW] = -8'sd128;
            i_w_x_flat[4*XW +: XW] = 8'sd127;
            i_w_x_flat[5*XW +: XW] = -8'sd128;
            i_w_x_flat[6*XW +: XW] = 8'sd127;
            i_w_x_flat[7*XW +: XW] = -8'sd128;
          end
          if (group_id == 1) begin
            i_w_x_flat[0*XW +: XW] = 8'sd127;
            i_w_x_flat[1*XW +: XW] = -8'sd128;
            i_w_x_flat[2*XW +: XW] = 8'sd127;
            i_w_x_flat[3*XW +: XW] = -8'sd128;
            i_w_x_flat[4*XW +: XW] = 8'sd127;
            i_w_x_flat[5*XW +: XW] = -8'sd128;
            i_w_x_flat[6*XW +: XW] = 8'sd127;
            i_w_x_flat[7*XW +: XW] = -8'sd128;
          end
          if (group_id == 2) begin
            i_w_x_flat[0*XW +: XW] = 8'sd127;
            i_w_x_flat[1*XW +: XW] = -8'sd128;
            i_w_x_flat[2*XW +: XW] = 8'sd127;
            i_w_x_flat[3*XW +: XW] = -8'sd128;
            i_w_x_flat[4*XW +: XW] = 8'sd127;
            i_w_x_flat[5*XW +: XW] = -8'sd128;
            i_w_x_flat[6*XW +: XW] = 8'sd127;
            i_w_x_flat[7*XW +: XW] = -8'sd128;
          end
          if (group_id == 3) begin
            i_w_x_flat[0*XW +: XW] = 8'sd127;
            i_w_x_flat[1*XW +: XW] = -8'sd128;
            i_w_x_flat[2*XW +: XW] = 8'sd127;
            i_w_x_flat[3*XW +: XW] = -8'sd128;
            i_w_x_flat[4*XW +: XW] = 8'sd127;
            i_w_x_flat[5*XW +: XW] = -8'sd128;
            i_w_x_flat[6*XW +: XW] = 8'sd127;
            i_w_x_flat[7*XW +: XW] = -8'sd128;
          end
          if (group_id == 4) begin
            i_w_x_flat[0*XW +: XW] = 8'sd127;
            i_w_x_flat[1*XW +: XW] = -8'sd128;
            i_w_x_flat[2*XW +: XW] = 8'sd127;
            i_w_x_flat[3*XW +: XW] = -8'sd128;
            i_w_x_flat[4*XW +: XW] = 8'sd127;
            i_w_x_flat[5*XW +: XW] = -8'sd128;
            i_w_x_flat[6*XW +: XW] = 8'sd127;
            i_w_x_flat[7*XW +: XW] = -8'sd128;
          end
          if (group_id == 5) begin
            i_w_x_flat[0*XW +: XW] = 8'sd127;
            i_w_x_flat[1*XW +: XW] = -8'sd128;
            i_w_x_flat[2*XW +: XW] = 8'sd127;
            i_w_x_flat[3*XW +: XW] = -8'sd128;
            i_w_x_flat[4*XW +: XW] = 8'sd127;
            i_w_x_flat[5*XW +: XW] = -8'sd128;
            i_w_x_flat[6*XW +: XW] = 8'sd127;
            i_w_x_flat[7*XW +: XW] = -8'sd128;
          end
          if (group_id == 6) begin
            i_w_x_flat[0*XW +: XW] = 8'sd127;
            i_w_x_flat[1*XW +: XW] = -8'sd128;
            i_w_x_flat[2*XW +: XW] = 8'sd127;
            i_w_x_flat[3*XW +: XW] = -8'sd128;
            i_w_x_flat[4*XW +: XW] = 8'sd127;
            i_w_x_flat[5*XW +: XW] = -8'sd128;
            i_w_x_flat[6*XW +: XW] = 8'sd127;
            i_w_x_flat[7*XW +: XW] = -8'sd128;
          end
          if (group_id == 7) begin
            i_w_x_flat[0*XW +: XW] = 8'sd127;
            i_w_x_flat[1*XW +: XW] = -8'sd128;
            i_w_x_flat[2*XW +: XW] = 8'sd127;
            i_w_x_flat[3*XW +: XW] = -8'sd128;
            i_w_x_flat[4*XW +: XW] = 8'sd127;
            i_w_x_flat[5*XW +: XW] = -8'sd128;
            i_w_x_flat[6*XW +: XW] = 8'sd127;
            i_w_x_flat[7*XW +: XW] = -8'sd128;
          end
        end
        4: begin
          if (group_id == 0) begin
            i_w_x_flat[0*XW +: XW] = 8'sd127;
            i_w_x_flat[1*XW +: XW] = 8'sd0;
            i_w_x_flat[2*XW +: XW] = 8'sd0;
            i_w_x_flat[3*XW +: XW] = 8'sd0;
            i_w_x_flat[4*XW +: XW] = 8'sd127;
            i_w_x_flat[5*XW +: XW] = 8'sd0;
            i_w_x_flat[6*XW +: XW] = 8'sd0;
            i_w_x_flat[7*XW +: XW] = 8'sd0;
          end
          if (group_id == 1) begin
            i_w_x_flat[0*XW +: XW] = 8'sd127;
            i_w_x_flat[1*XW +: XW] = 8'sd0;
            i_w_x_flat[2*XW +: XW] = 8'sd0;
            i_w_x_flat[3*XW +: XW] = 8'sd0;
            i_w_x_flat[4*XW +: XW] = 8'sd127;
            i_w_x_flat[5*XW +: XW] = 8'sd0;
            i_w_x_flat[6*XW +: XW] = 8'sd0;
            i_w_x_flat[7*XW +: XW] = 8'sd0;
          end
          if (group_id == 2) begin
            i_w_x_flat[0*XW +: XW] = 8'sd127;
            i_w_x_flat[1*XW +: XW] = 8'sd0;
            i_w_x_flat[2*XW +: XW] = 8'sd0;
            i_w_x_flat[3*XW +: XW] = 8'sd0;
            i_w_x_flat[4*XW +: XW] = 8'sd127;
            i_w_x_flat[5*XW +: XW] = 8'sd0;
            i_w_x_flat[6*XW +: XW] = 8'sd0;
            i_w_x_flat[7*XW +: XW] = 8'sd0;
          end
          if (group_id == 3) begin
            i_w_x_flat[0*XW +: XW] = 8'sd127;
            i_w_x_flat[1*XW +: XW] = 8'sd0;
            i_w_x_flat[2*XW +: XW] = 8'sd0;
            i_w_x_flat[3*XW +: XW] = 8'sd0;
            i_w_x_flat[4*XW +: XW] = 8'sd127;
            i_w_x_flat[5*XW +: XW] = 8'sd0;
            i_w_x_flat[6*XW +: XW] = 8'sd0;
            i_w_x_flat[7*XW +: XW] = 8'sd0;
          end
          if (group_id == 4) begin
            i_w_x_flat[0*XW +: XW] = 8'sd127;
            i_w_x_flat[1*XW +: XW] = 8'sd0;
            i_w_x_flat[2*XW +: XW] = 8'sd0;
            i_w_x_flat[3*XW +: XW] = 8'sd0;
            i_w_x_flat[4*XW +: XW] = 8'sd127;
            i_w_x_flat[5*XW +: XW] = 8'sd0;
            i_w_x_flat[6*XW +: XW] = 8'sd0;
            i_w_x_flat[7*XW +: XW] = 8'sd0;
          end
          if (group_id == 5) begin
            i_w_x_flat[0*XW +: XW] = 8'sd127;
            i_w_x_flat[1*XW +: XW] = 8'sd0;
            i_w_x_flat[2*XW +: XW] = 8'sd0;
            i_w_x_flat[3*XW +: XW] = 8'sd0;
            i_w_x_flat[4*XW +: XW] = 8'sd127;
            i_w_x_flat[5*XW +: XW] = 8'sd0;
            i_w_x_flat[6*XW +: XW] = 8'sd0;
            i_w_x_flat[7*XW +: XW] = 8'sd0;
          end
          if (group_id == 6) begin
            i_w_x_flat[0*XW +: XW] = 8'sd127;
            i_w_x_flat[1*XW +: XW] = 8'sd0;
            i_w_x_flat[2*XW +: XW] = 8'sd0;
            i_w_x_flat[3*XW +: XW] = 8'sd0;
            i_w_x_flat[4*XW +: XW] = 8'sd127;
            i_w_x_flat[5*XW +: XW] = 8'sd0;
            i_w_x_flat[6*XW +: XW] = 8'sd0;
            i_w_x_flat[7*XW +: XW] = 8'sd0;
          end
          if (group_id == 7) begin
            i_w_x_flat[0*XW +: XW] = 8'sd127;
            i_w_x_flat[1*XW +: XW] = 8'sd0;
            i_w_x_flat[2*XW +: XW] = 8'sd0;
            i_w_x_flat[3*XW +: XW] = 8'sd0;
            i_w_x_flat[4*XW +: XW] = 8'sd127;
            i_w_x_flat[5*XW +: XW] = 8'sd0;
            i_w_x_flat[6*XW +: XW] = 8'sd0;
            i_w_x_flat[7*XW +: XW] = 8'sd0;
          end
        end
        5: begin
          if (group_id == 0) begin
            i_w_x_flat[0*XW +: XW] = -8'sd105;
            i_w_x_flat[1*XW +: XW] = -8'sd16;
            i_w_x_flat[2*XW +: XW] = -8'sd112;
            i_w_x_flat[3*XW +: XW] = -8'sd85;
            i_w_x_flat[4*XW +: XW] = -8'sd93;
            i_w_x_flat[5*XW +: XW] = -8'sd17;
            i_w_x_flat[6*XW +: XW] = 8'sd6;
            i_w_x_flat[7*XW +: XW] = -8'sd128;
          end
          if (group_id == 1) begin
            i_w_x_flat[0*XW +: XW] = 8'sd82;
            i_w_x_flat[1*XW +: XW] = -8'sd90;
            i_w_x_flat[2*XW +: XW] = 8'sd44;
            i_w_x_flat[3*XW +: XW] = 8'sd14;
            i_w_x_flat[4*XW +: XW] = -8'sd20;
            i_w_x_flat[5*XW +: XW] = -8'sd3;
            i_w_x_flat[6*XW +: XW] = 8'sd85;
            i_w_x_flat[7*XW +: XW] = -8'sd62;
          end
          if (group_id == 2) begin
            i_w_x_flat[0*XW +: XW] = -8'sd48;
            i_w_x_flat[1*XW +: XW] = 8'sd61;
            i_w_x_flat[2*XW +: XW] = 8'sd85;
            i_w_x_flat[3*XW +: XW] = -8'sd22;
            i_w_x_flat[4*XW +: XW] = 8'sd49;
            i_w_x_flat[5*XW +: XW] = -8'sd6;
            i_w_x_flat[6*XW +: XW] = 8'sd102;
            i_w_x_flat[7*XW +: XW] = 8'sd33;
          end
          if (group_id == 3) begin
            i_w_x_flat[0*XW +: XW] = 8'sd93;
            i_w_x_flat[1*XW +: XW] = 8'sd85;
            i_w_x_flat[2*XW +: XW] = -8'sd90;
            i_w_x_flat[3*XW +: XW] = -8'sd34;
            i_w_x_flat[4*XW +: XW] = 8'sd108;
            i_w_x_flat[5*XW +: XW] = -8'sd96;
            i_w_x_flat[6*XW +: XW] = -8'sd112;
            i_w_x_flat[7*XW +: XW] = 8'sd30;
          end
          if (group_id == 4) begin
            i_w_x_flat[0*XW +: XW] = -8'sd23;
            i_w_x_flat[1*XW +: XW] = -8'sd116;
            i_w_x_flat[2*XW +: XW] = 8'sd39;
            i_w_x_flat[3*XW +: XW] = 8'sd20;
            i_w_x_flat[4*XW +: XW] = -8'sd78;
            i_w_x_flat[5*XW +: XW] = -8'sd78;
            i_w_x_flat[6*XW +: XW] = -8'sd46;
            i_w_x_flat[7*XW +: XW] = -8'sd119;
          end
          if (group_id == 5) begin
            i_w_x_flat[0*XW +: XW] = -8'sd115;
            i_w_x_flat[1*XW +: XW] = 8'sd124;
            i_w_x_flat[2*XW +: XW] = 8'sd103;
            i_w_x_flat[3*XW +: XW] = 8'sd123;
            i_w_x_flat[4*XW +: XW] = 8'sd32;
            i_w_x_flat[5*XW +: XW] = -8'sd73;
            i_w_x_flat[6*XW +: XW] = 8'sd0;
            i_w_x_flat[7*XW +: XW] = -8'sd5;
          end
          if (group_id == 6) begin
            i_w_x_flat[0*XW +: XW] = 8'sd79;
            i_w_x_flat[1*XW +: XW] = -8'sd81;
            i_w_x_flat[2*XW +: XW] = 8'sd102;
            i_w_x_flat[3*XW +: XW] = 8'sd83;
            i_w_x_flat[4*XW +: XW] = 8'sd124;
            i_w_x_flat[5*XW +: XW] = 8'sd57;
            i_w_x_flat[6*XW +: XW] = -8'sd119;
            i_w_x_flat[7*XW +: XW] = -8'sd17;
          end
          if (group_id == 7) begin
            i_w_x_flat[0*XW +: XW] = 8'sd69;
            i_w_x_flat[1*XW +: XW] = 8'sd38;
            i_w_x_flat[2*XW +: XW] = -8'sd17;
            i_w_x_flat[3*XW +: XW] = 8'sd40;
            i_w_x_flat[4*XW +: XW] = -8'sd112;
            i_w_x_flat[5*XW +: XW] = 8'sd95;
            i_w_x_flat[6*XW +: XW] = -8'sd85;
            i_w_x_flat[7*XW +: XW] = -8'sd111;
          end
        end
        6: begin
          if (group_id == 0) begin
            i_w_x_flat[0*XW +: XW] = -8'sd6;
            i_w_x_flat[1*XW +: XW] = -8'sd83;
            i_w_x_flat[2*XW +: XW] = 8'sd70;
            i_w_x_flat[3*XW +: XW] = -8'sd22;
            i_w_x_flat[4*XW +: XW] = -8'sd108;
            i_w_x_flat[5*XW +: XW] = -8'sd27;
            i_w_x_flat[6*XW +: XW] = 8'sd78;
            i_w_x_flat[7*XW +: XW] = -8'sd106;
          end
          if (group_id == 1) begin
            i_w_x_flat[0*XW +: XW] = 8'sd101;
            i_w_x_flat[1*XW +: XW] = 8'sd1;
            i_w_x_flat[2*XW +: XW] = -8'sd44;
            i_w_x_flat[3*XW +: XW] = 8'sd70;
            i_w_x_flat[4*XW +: XW] = -8'sd30;
            i_w_x_flat[5*XW +: XW] = -8'sd90;
            i_w_x_flat[6*XW +: XW] = -8'sd61;
            i_w_x_flat[7*XW +: XW] = 8'sd69;
          end
          if (group_id == 2) begin
            i_w_x_flat[0*XW +: XW] = -8'sd88;
            i_w_x_flat[1*XW +: XW] = 8'sd7;
            i_w_x_flat[2*XW +: XW] = -8'sd25;
            i_w_x_flat[3*XW +: XW] = 8'sd74;
            i_w_x_flat[4*XW +: XW] = 8'sd32;
            i_w_x_flat[5*XW +: XW] = 8'sd20;
            i_w_x_flat[6*XW +: XW] = 8'sd5;
            i_w_x_flat[7*XW +: XW] = 8'sd42;
          end
          if (group_id == 3) begin
            i_w_x_flat[0*XW +: XW] = -8'sd9;
            i_w_x_flat[1*XW +: XW] = 8'sd45;
            i_w_x_flat[2*XW +: XW] = -8'sd57;
            i_w_x_flat[3*XW +: XW] = -8'sd50;
            i_w_x_flat[4*XW +: XW] = 8'sd32;
            i_w_x_flat[5*XW +: XW] = -8'sd2;
            i_w_x_flat[6*XW +: XW] = 8'sd72;
            i_w_x_flat[7*XW +: XW] = 8'sd103;
          end
          if (group_id == 4) begin
            i_w_x_flat[0*XW +: XW] = -8'sd111;
            i_w_x_flat[1*XW +: XW] = -8'sd59;
            i_w_x_flat[2*XW +: XW] = -8'sd77;
            i_w_x_flat[3*XW +: XW] = -8'sd60;
            i_w_x_flat[4*XW +: XW] = 8'sd112;
            i_w_x_flat[5*XW +: XW] = -8'sd84;
            i_w_x_flat[6*XW +: XW] = -8'sd25;
            i_w_x_flat[7*XW +: XW] = 8'sd78;
          end
          if (group_id == 5) begin
            i_w_x_flat[0*XW +: XW] = -8'sd74;
            i_w_x_flat[1*XW +: XW] = -8'sd70;
            i_w_x_flat[2*XW +: XW] = 8'sd39;
            i_w_x_flat[3*XW +: XW] = 8'sd15;
            i_w_x_flat[4*XW +: XW] = 8'sd69;
            i_w_x_flat[5*XW +: XW] = 8'sd32;
            i_w_x_flat[6*XW +: XW] = 8'sd50;
            i_w_x_flat[7*XW +: XW] = 8'sd105;
          end
          if (group_id == 6) begin
            i_w_x_flat[0*XW +: XW] = -8'sd60;
            i_w_x_flat[1*XW +: XW] = 8'sd11;
            i_w_x_flat[2*XW +: XW] = -8'sd76;
            i_w_x_flat[3*XW +: XW] = -8'sd97;
            i_w_x_flat[4*XW +: XW] = -8'sd88;
            i_w_x_flat[5*XW +: XW] = -8'sd27;
            i_w_x_flat[6*XW +: XW] = -8'sd98;
            i_w_x_flat[7*XW +: XW] = 8'sd116;
          end
          if (group_id == 7) begin
            i_w_x_flat[0*XW +: XW] = 8'sd1;
            i_w_x_flat[1*XW +: XW] = 8'sd91;
            i_w_x_flat[2*XW +: XW] = -8'sd2;
            i_w_x_flat[3*XW +: XW] = -8'sd50;
            i_w_x_flat[4*XW +: XW] = 8'sd52;
            i_w_x_flat[5*XW +: XW] = -8'sd15;
            i_w_x_flat[6*XW +: XW] = -8'sd44;
            i_w_x_flat[7*XW +: XW] = 8'sd76;
          end
        end
        7: begin
          if (group_id == 0) begin
            i_w_x_flat[0*XW +: XW] = -8'sd75;
            i_w_x_flat[1*XW +: XW] = 8'sd1;
            i_w_x_flat[2*XW +: XW] = 8'sd121;
            i_w_x_flat[3*XW +: XW] = -8'sd89;
            i_w_x_flat[4*XW +: XW] = 8'sd71;
            i_w_x_flat[5*XW +: XW] = 8'sd92;
            i_w_x_flat[6*XW +: XW] = -8'sd98;
            i_w_x_flat[7*XW +: XW] = 8'sd44;
          end
          if (group_id == 1) begin
            i_w_x_flat[0*XW +: XW] = 8'sd33;
            i_w_x_flat[1*XW +: XW] = 8'sd73;
            i_w_x_flat[2*XW +: XW] = -8'sd72;
            i_w_x_flat[3*XW +: XW] = 8'sd108;
            i_w_x_flat[4*XW +: XW] = -8'sd111;
            i_w_x_flat[5*XW +: XW] = -8'sd42;
            i_w_x_flat[6*XW +: XW] = 8'sd50;
            i_w_x_flat[7*XW +: XW] = -8'sd120;
          end
          if (group_id == 2) begin
            i_w_x_flat[0*XW +: XW] = -8'sd60;
            i_w_x_flat[1*XW +: XW] = -8'sd53;
            i_w_x_flat[2*XW +: XW] = -8'sd65;
            i_w_x_flat[3*XW +: XW] = -8'sd31;
            i_w_x_flat[4*XW +: XW] = -8'sd32;
            i_w_x_flat[5*XW +: XW] = -8'sd98;
            i_w_x_flat[6*XW +: XW] = 8'sd14;
            i_w_x_flat[7*XW +: XW] = 8'sd32;
          end
          if (group_id == 3) begin
            i_w_x_flat[0*XW +: XW] = -8'sd87;
            i_w_x_flat[1*XW +: XW] = 8'sd42;
            i_w_x_flat[2*XW +: XW] = 8'sd87;
            i_w_x_flat[3*XW +: XW] = -8'sd37;
            i_w_x_flat[4*XW +: XW] = -8'sd8;
            i_w_x_flat[5*XW +: XW] = -8'sd55;
            i_w_x_flat[6*XW +: XW] = 8'sd66;
            i_w_x_flat[7*XW +: XW] = -8'sd93;
          end
          if (group_id == 4) begin
            i_w_x_flat[0*XW +: XW] = -8'sd107;
            i_w_x_flat[1*XW +: XW] = -8'sd58;
            i_w_x_flat[2*XW +: XW] = 8'sd94;
            i_w_x_flat[3*XW +: XW] = 8'sd38;
            i_w_x_flat[4*XW +: XW] = 8'sd21;
            i_w_x_flat[5*XW +: XW] = 8'sd51;
            i_w_x_flat[6*XW +: XW] = -8'sd7;
            i_w_x_flat[7*XW +: XW] = 8'sd64;
          end
          if (group_id == 5) begin
            i_w_x_flat[0*XW +: XW] = 8'sd115;
            i_w_x_flat[1*XW +: XW] = -8'sd111;
            i_w_x_flat[2*XW +: XW] = 8'sd29;
            i_w_x_flat[3*XW +: XW] = -8'sd63;
            i_w_x_flat[4*XW +: XW] = 8'sd101;
            i_w_x_flat[5*XW +: XW] = -8'sd77;
            i_w_x_flat[6*XW +: XW] = 8'sd110;
            i_w_x_flat[7*XW +: XW] = -8'sd40;
          end
          if (group_id == 6) begin
            i_w_x_flat[0*XW +: XW] = -8'sd12;
            i_w_x_flat[1*XW +: XW] = -8'sd109;
            i_w_x_flat[2*XW +: XW] = -8'sd105;
            i_w_x_flat[3*XW +: XW] = -8'sd125;
            i_w_x_flat[4*XW +: XW] = 8'sd79;
            i_w_x_flat[5*XW +: XW] = 8'sd108;
            i_w_x_flat[6*XW +: XW] = -8'sd100;
            i_w_x_flat[7*XW +: XW] = 8'sd19;
          end
          if (group_id == 7) begin
            i_w_x_flat[0*XW +: XW] = -8'sd31;
            i_w_x_flat[1*XW +: XW] = -8'sd22;
            i_w_x_flat[2*XW +: XW] = 8'sd90;
            i_w_x_flat[3*XW +: XW] = 8'sd85;
            i_w_x_flat[4*XW +: XW] = 8'sd114;
            i_w_x_flat[5*XW +: XW] = -8'sd70;
            i_w_x_flat[6*XW +: XW] = -8'sd124;
            i_w_x_flat[7*XW +: XW] = 8'sd36;
          end
        end
        8: begin
          if (group_id == 0) begin
            i_w_x_flat[0*XW +: XW] = 8'sd74;
            i_w_x_flat[1*XW +: XW] = -8'sd44;
            i_w_x_flat[2*XW +: XW] = 8'sd86;
            i_w_x_flat[3*XW +: XW] = -8'sd118;
            i_w_x_flat[4*XW +: XW] = -8'sd97;
            i_w_x_flat[5*XW +: XW] = 8'sd17;
            i_w_x_flat[6*XW +: XW] = 8'sd63;
            i_w_x_flat[7*XW +: XW] = 8'sd122;
          end
          if (group_id == 1) begin
            i_w_x_flat[0*XW +: XW] = -8'sd127;
            i_w_x_flat[1*XW +: XW] = -8'sd59;
            i_w_x_flat[2*XW +: XW] = 8'sd58;
            i_w_x_flat[3*XW +: XW] = 8'sd4;
            i_w_x_flat[4*XW +: XW] = -8'sd24;
            i_w_x_flat[5*XW +: XW] = -8'sd25;
            i_w_x_flat[6*XW +: XW] = -8'sd113;
            i_w_x_flat[7*XW +: XW] = 8'sd49;
          end
          if (group_id == 2) begin
            i_w_x_flat[0*XW +: XW] = -8'sd19;
            i_w_x_flat[1*XW +: XW] = -8'sd9;
            i_w_x_flat[2*XW +: XW] = 8'sd18;
            i_w_x_flat[3*XW +: XW] = 8'sd123;
            i_w_x_flat[4*XW +: XW] = -8'sd29;
            i_w_x_flat[5*XW +: XW] = -8'sd128;
            i_w_x_flat[6*XW +: XW] = -8'sd10;
            i_w_x_flat[7*XW +: XW] = 8'sd81;
          end
          if (group_id == 3) begin
            i_w_x_flat[0*XW +: XW] = -8'sd90;
            i_w_x_flat[1*XW +: XW] = 8'sd124;
            i_w_x_flat[2*XW +: XW] = -8'sd24;
            i_w_x_flat[3*XW +: XW] = 8'sd77;
            i_w_x_flat[4*XW +: XW] = -8'sd93;
            i_w_x_flat[5*XW +: XW] = 8'sd124;
            i_w_x_flat[6*XW +: XW] = -8'sd26;
            i_w_x_flat[7*XW +: XW] = -8'sd24;
          end
          if (group_id == 4) begin
            i_w_x_flat[0*XW +: XW] = -8'sd76;
            i_w_x_flat[1*XW +: XW] = -8'sd121;
            i_w_x_flat[2*XW +: XW] = 8'sd41;
            i_w_x_flat[3*XW +: XW] = 8'sd49;
            i_w_x_flat[4*XW +: XW] = -8'sd31;
            i_w_x_flat[5*XW +: XW] = -8'sd97;
            i_w_x_flat[6*XW +: XW] = 8'sd12;
            i_w_x_flat[7*XW +: XW] = 8'sd31;
          end
          if (group_id == 5) begin
            i_w_x_flat[0*XW +: XW] = -8'sd108;
            i_w_x_flat[1*XW +: XW] = -8'sd95;
            i_w_x_flat[2*XW +: XW] = 8'sd58;
            i_w_x_flat[3*XW +: XW] = 8'sd72;
            i_w_x_flat[4*XW +: XW] = 8'sd39;
            i_w_x_flat[5*XW +: XW] = -8'sd32;
            i_w_x_flat[6*XW +: XW] = 8'sd47;
            i_w_x_flat[7*XW +: XW] = -8'sd46;
          end
          if (group_id == 6) begin
            i_w_x_flat[0*XW +: XW] = 8'sd21;
            i_w_x_flat[1*XW +: XW] = 8'sd118;
            i_w_x_flat[2*XW +: XW] = -8'sd30;
            i_w_x_flat[3*XW +: XW] = 8'sd97;
            i_w_x_flat[4*XW +: XW] = -8'sd115;
            i_w_x_flat[5*XW +: XW] = -8'sd111;
            i_w_x_flat[6*XW +: XW] = 8'sd59;
            i_w_x_flat[7*XW +: XW] = 8'sd114;
          end
          if (group_id == 7) begin
            i_w_x_flat[0*XW +: XW] = 8'sd70;
            i_w_x_flat[1*XW +: XW] = 8'sd30;
            i_w_x_flat[2*XW +: XW] = -8'sd105;
            i_w_x_flat[3*XW +: XW] = 8'sd112;
            i_w_x_flat[4*XW +: XW] = -8'sd128;
            i_w_x_flat[5*XW +: XW] = 8'sd69;
            i_w_x_flat[6*XW +: XW] = 8'sd105;
            i_w_x_flat[7*XW +: XW] = 8'sd105;
          end
        end
        9: begin
          if (group_id == 0) begin
            i_w_x_flat[0*XW +: XW] = -8'sd72;
            i_w_x_flat[1*XW +: XW] = 8'sd33;
            i_w_x_flat[2*XW +: XW] = -8'sd40;
            i_w_x_flat[3*XW +: XW] = 8'sd36;
            i_w_x_flat[4*XW +: XW] = -8'sd6;
            i_w_x_flat[5*XW +: XW] = 8'sd104;
            i_w_x_flat[6*XW +: XW] = 8'sd61;
            i_w_x_flat[7*XW +: XW] = -8'sd92;
          end
          if (group_id == 1) begin
            i_w_x_flat[0*XW +: XW] = 8'sd65;
            i_w_x_flat[1*XW +: XW] = -8'sd117;
            i_w_x_flat[2*XW +: XW] = -8'sd37;
            i_w_x_flat[3*XW +: XW] = 8'sd39;
            i_w_x_flat[4*XW +: XW] = 8'sd53;
            i_w_x_flat[5*XW +: XW] = 8'sd59;
            i_w_x_flat[6*XW +: XW] = -8'sd24;
            i_w_x_flat[7*XW +: XW] = 8'sd86;
          end
          if (group_id == 2) begin
            i_w_x_flat[0*XW +: XW] = 8'sd98;
            i_w_x_flat[1*XW +: XW] = 8'sd3;
            i_w_x_flat[2*XW +: XW] = -8'sd123;
            i_w_x_flat[3*XW +: XW] = -8'sd126;
            i_w_x_flat[4*XW +: XW] = -8'sd126;
            i_w_x_flat[5*XW +: XW] = 8'sd24;
            i_w_x_flat[6*XW +: XW] = 8'sd48;
            i_w_x_flat[7*XW +: XW] = -8'sd67;
          end
          if (group_id == 3) begin
            i_w_x_flat[0*XW +: XW] = 8'sd30;
            i_w_x_flat[1*XW +: XW] = -8'sd36;
            i_w_x_flat[2*XW +: XW] = 8'sd75;
            i_w_x_flat[3*XW +: XW] = 8'sd43;
            i_w_x_flat[4*XW +: XW] = -8'sd75;
            i_w_x_flat[5*XW +: XW] = 8'sd23;
            i_w_x_flat[6*XW +: XW] = 8'sd92;
            i_w_x_flat[7*XW +: XW] = -8'sd77;
          end
          if (group_id == 4) begin
            i_w_x_flat[0*XW +: XW] = -8'sd85;
            i_w_x_flat[1*XW +: XW] = 8'sd99;
            i_w_x_flat[2*XW +: XW] = 8'sd97;
            i_w_x_flat[3*XW +: XW] = 8'sd94;
            i_w_x_flat[4*XW +: XW] = 8'sd54;
            i_w_x_flat[5*XW +: XW] = -8'sd55;
            i_w_x_flat[6*XW +: XW] = -8'sd14;
            i_w_x_flat[7*XW +: XW] = -8'sd127;
          end
          if (group_id == 5) begin
            i_w_x_flat[0*XW +: XW] = 8'sd40;
            i_w_x_flat[1*XW +: XW] = 8'sd68;
            i_w_x_flat[2*XW +: XW] = 8'sd40;
            i_w_x_flat[3*XW +: XW] = -8'sd49;
            i_w_x_flat[4*XW +: XW] = 8'sd122;
            i_w_x_flat[5*XW +: XW] = 8'sd117;
            i_w_x_flat[6*XW +: XW] = 8'sd109;
            i_w_x_flat[7*XW +: XW] = -8'sd122;
          end
          if (group_id == 6) begin
            i_w_x_flat[0*XW +: XW] = 8'sd40;
            i_w_x_flat[1*XW +: XW] = -8'sd8;
            i_w_x_flat[2*XW +: XW] = -8'sd43;
            i_w_x_flat[3*XW +: XW] = 8'sd123;
            i_w_x_flat[4*XW +: XW] = 8'sd93;
            i_w_x_flat[5*XW +: XW] = -8'sd12;
            i_w_x_flat[6*XW +: XW] = -8'sd26;
            i_w_x_flat[7*XW +: XW] = 8'sd87;
          end
          if (group_id == 7) begin
            i_w_x_flat[0*XW +: XW] = 8'sd49;
            i_w_x_flat[1*XW +: XW] = 8'sd65;
            i_w_x_flat[2*XW +: XW] = 8'sd63;
            i_w_x_flat[3*XW +: XW] = -8'sd81;
            i_w_x_flat[4*XW +: XW] = 8'sd53;
            i_w_x_flat[5*XW +: XW] = 8'sd53;
            i_w_x_flat[6*XW +: XW] = -8'sd35;
            i_w_x_flat[7*XW +: XW] = 8'sd0;
          end
        end
        10: begin
          if (group_id == 0) begin
            i_w_x_flat[0*XW +: XW] = 8'sd118;
            i_w_x_flat[1*XW +: XW] = 8'sd64;
            i_w_x_flat[2*XW +: XW] = -8'sd62;
            i_w_x_flat[3*XW +: XW] = -8'sd95;
            i_w_x_flat[4*XW +: XW] = 8'sd17;
            i_w_x_flat[5*XW +: XW] = -8'sd108;
            i_w_x_flat[6*XW +: XW] = -8'sd7;
            i_w_x_flat[7*XW +: XW] = -8'sd82;
          end
          if (group_id == 1) begin
            i_w_x_flat[0*XW +: XW] = 8'sd10;
            i_w_x_flat[1*XW +: XW] = 8'sd116;
            i_w_x_flat[2*XW +: XW] = 8'sd125;
            i_w_x_flat[3*XW +: XW] = -8'sd119;
            i_w_x_flat[4*XW +: XW] = 8'sd88;
            i_w_x_flat[5*XW +: XW] = -8'sd2;
            i_w_x_flat[6*XW +: XW] = 8'sd40;
            i_w_x_flat[7*XW +: XW] = -8'sd29;
          end
          if (group_id == 2) begin
            i_w_x_flat[0*XW +: XW] = 8'sd90;
            i_w_x_flat[1*XW +: XW] = 8'sd114;
            i_w_x_flat[2*XW +: XW] = -8'sd23;
            i_w_x_flat[3*XW +: XW] = 8'sd121;
            i_w_x_flat[4*XW +: XW] = -8'sd76;
            i_w_x_flat[5*XW +: XW] = 8'sd60;
            i_w_x_flat[6*XW +: XW] = -8'sd87;
            i_w_x_flat[7*XW +: XW] = 8'sd5;
          end
          if (group_id == 3) begin
            i_w_x_flat[0*XW +: XW] = 8'sd75;
            i_w_x_flat[1*XW +: XW] = -8'sd38;
            i_w_x_flat[2*XW +: XW] = 8'sd99;
            i_w_x_flat[3*XW +: XW] = 8'sd36;
            i_w_x_flat[4*XW +: XW] = 8'sd93;
            i_w_x_flat[5*XW +: XW] = 8'sd114;
            i_w_x_flat[6*XW +: XW] = -8'sd67;
            i_w_x_flat[7*XW +: XW] = -8'sd96;
          end
          if (group_id == 4) begin
            i_w_x_flat[0*XW +: XW] = -8'sd89;
            i_w_x_flat[1*XW +: XW] = -8'sd125;
            i_w_x_flat[2*XW +: XW] = -8'sd126;
            i_w_x_flat[3*XW +: XW] = 8'sd6;
            i_w_x_flat[4*XW +: XW] = -8'sd118;
            i_w_x_flat[5*XW +: XW] = 8'sd114;
            i_w_x_flat[6*XW +: XW] = 8'sd79;
            i_w_x_flat[7*XW +: XW] = 8'sd105;
          end
          if (group_id == 5) begin
            i_w_x_flat[0*XW +: XW] = 8'sd64;
            i_w_x_flat[1*XW +: XW] = 8'sd101;
            i_w_x_flat[2*XW +: XW] = -8'sd77;
            i_w_x_flat[3*XW +: XW] = -8'sd73;
            i_w_x_flat[4*XW +: XW] = 8'sd85;
            i_w_x_flat[5*XW +: XW] = -8'sd94;
            i_w_x_flat[6*XW +: XW] = 8'sd72;
            i_w_x_flat[7*XW +: XW] = -8'sd104;
          end
          if (group_id == 6) begin
            i_w_x_flat[0*XW +: XW] = -8'sd117;
            i_w_x_flat[1*XW +: XW] = 8'sd120;
            i_w_x_flat[2*XW +: XW] = -8'sd68;
            i_w_x_flat[3*XW +: XW] = 8'sd4;
            i_w_x_flat[4*XW +: XW] = 8'sd1;
            i_w_x_flat[5*XW +: XW] = -8'sd13;
            i_w_x_flat[6*XW +: XW] = 8'sd120;
            i_w_x_flat[7*XW +: XW] = 8'sd6;
          end
          if (group_id == 7) begin
            i_w_x_flat[0*XW +: XW] = -8'sd81;
            i_w_x_flat[1*XW +: XW] = -8'sd75;
            i_w_x_flat[2*XW +: XW] = 8'sd107;
            i_w_x_flat[3*XW +: XW] = 8'sd120;
            i_w_x_flat[4*XW +: XW] = 8'sd100;
            i_w_x_flat[5*XW +: XW] = 8'sd72;
            i_w_x_flat[6*XW +: XW] = 8'sd92;
            i_w_x_flat[7*XW +: XW] = -8'sd27;
          end
        end
        11: begin
          if (group_id == 0) begin
            i_w_x_flat[0*XW +: XW] = 8'sd96;
            i_w_x_flat[1*XW +: XW] = 8'sd17;
            i_w_x_flat[2*XW +: XW] = -8'sd123;
            i_w_x_flat[3*XW +: XW] = 8'sd97;
            i_w_x_flat[4*XW +: XW] = 8'sd69;
            i_w_x_flat[5*XW +: XW] = 8'sd9;
            i_w_x_flat[6*XW +: XW] = 8'sd109;
            i_w_x_flat[7*XW +: XW] = -8'sd105;
          end
          if (group_id == 1) begin
            i_w_x_flat[0*XW +: XW] = -8'sd119;
            i_w_x_flat[1*XW +: XW] = -8'sd118;
            i_w_x_flat[2*XW +: XW] = 8'sd86;
            i_w_x_flat[3*XW +: XW] = -8'sd23;
            i_w_x_flat[4*XW +: XW] = -8'sd8;
            i_w_x_flat[5*XW +: XW] = 8'sd30;
            i_w_x_flat[6*XW +: XW] = -8'sd80;
            i_w_x_flat[7*XW +: XW] = -8'sd40;
          end
          if (group_id == 2) begin
            i_w_x_flat[0*XW +: XW] = 8'sd91;
            i_w_x_flat[1*XW +: XW] = -8'sd60;
            i_w_x_flat[2*XW +: XW] = 8'sd31;
            i_w_x_flat[3*XW +: XW] = -8'sd10;
            i_w_x_flat[4*XW +: XW] = -8'sd64;
            i_w_x_flat[5*XW +: XW] = 8'sd58;
            i_w_x_flat[6*XW +: XW] = 8'sd52;
            i_w_x_flat[7*XW +: XW] = 8'sd33;
          end
          if (group_id == 3) begin
            i_w_x_flat[0*XW +: XW] = 8'sd115;
            i_w_x_flat[1*XW +: XW] = -8'sd92;
            i_w_x_flat[2*XW +: XW] = -8'sd100;
            i_w_x_flat[3*XW +: XW] = -8'sd101;
            i_w_x_flat[4*XW +: XW] = -8'sd31;
            i_w_x_flat[5*XW +: XW] = 8'sd56;
            i_w_x_flat[6*XW +: XW] = -8'sd60;
            i_w_x_flat[7*XW +: XW] = 8'sd22;
          end
          if (group_id == 4) begin
            i_w_x_flat[0*XW +: XW] = -8'sd59;
            i_w_x_flat[1*XW +: XW] = 8'sd90;
            i_w_x_flat[2*XW +: XW] = -8'sd108;
            i_w_x_flat[3*XW +: XW] = -8'sd61;
            i_w_x_flat[4*XW +: XW] = -8'sd98;
            i_w_x_flat[5*XW +: XW] = -8'sd46;
            i_w_x_flat[6*XW +: XW] = -8'sd67;
            i_w_x_flat[7*XW +: XW] = 8'sd102;
          end
          if (group_id == 5) begin
            i_w_x_flat[0*XW +: XW] = 8'sd117;
            i_w_x_flat[1*XW +: XW] = -8'sd67;
            i_w_x_flat[2*XW +: XW] = 8'sd95;
            i_w_x_flat[3*XW +: XW] = 8'sd54;
            i_w_x_flat[4*XW +: XW] = -8'sd17;
            i_w_x_flat[5*XW +: XW] = -8'sd123;
            i_w_x_flat[6*XW +: XW] = -8'sd1;
            i_w_x_flat[7*XW +: XW] = -8'sd127;
          end
          if (group_id == 6) begin
            i_w_x_flat[0*XW +: XW] = 8'sd28;
            i_w_x_flat[1*XW +: XW] = -8'sd68;
            i_w_x_flat[2*XW +: XW] = 8'sd116;
            i_w_x_flat[3*XW +: XW] = 8'sd49;
            i_w_x_flat[4*XW +: XW] = -8'sd52;
            i_w_x_flat[5*XW +: XW] = -8'sd45;
            i_w_x_flat[6*XW +: XW] = -8'sd122;
            i_w_x_flat[7*XW +: XW] = 8'sd26;
          end
          if (group_id == 7) begin
            i_w_x_flat[0*XW +: XW] = -8'sd112;
            i_w_x_flat[1*XW +: XW] = 8'sd35;
            i_w_x_flat[2*XW +: XW] = -8'sd64;
            i_w_x_flat[3*XW +: XW] = -8'sd15;
            i_w_x_flat[4*XW +: XW] = -8'sd87;
            i_w_x_flat[5*XW +: XW] = 8'sd67;
            i_w_x_flat[6*XW +: XW] = -8'sd18;
            i_w_x_flat[7*XW +: XW] = 8'sd0;
          end
        end
        12: begin
          if (group_id == 0) begin
            i_w_x_flat[0*XW +: XW] = -8'sd57;
            i_w_x_flat[1*XW +: XW] = -8'sd44;
            i_w_x_flat[2*XW +: XW] = 8'sd9;
            i_w_x_flat[3*XW +: XW] = 8'sd114;
            i_w_x_flat[4*XW +: XW] = 8'sd10;
            i_w_x_flat[5*XW +: XW] = -8'sd98;
            i_w_x_flat[6*XW +: XW] = -8'sd68;
            i_w_x_flat[7*XW +: XW] = 8'sd107;
          end
          if (group_id == 1) begin
            i_w_x_flat[0*XW +: XW] = 8'sd15;
            i_w_x_flat[1*XW +: XW] = -8'sd102;
            i_w_x_flat[2*XW +: XW] = -8'sd17;
            i_w_x_flat[3*XW +: XW] = -8'sd31;
            i_w_x_flat[4*XW +: XW] = 8'sd9;
            i_w_x_flat[5*XW +: XW] = 8'sd24;
            i_w_x_flat[6*XW +: XW] = 8'sd82;
            i_w_x_flat[7*XW +: XW] = 8'sd8;
          end
          if (group_id == 2) begin
            i_w_x_flat[0*XW +: XW] = -8'sd2;
            i_w_x_flat[1*XW +: XW] = 8'sd25;
            i_w_x_flat[2*XW +: XW] = -8'sd119;
            i_w_x_flat[3*XW +: XW] = -8'sd86;
            i_w_x_flat[4*XW +: XW] = -8'sd75;
            i_w_x_flat[5*XW +: XW] = -8'sd26;
            i_w_x_flat[6*XW +: XW] = -8'sd17;
            i_w_x_flat[7*XW +: XW] = -8'sd121;
          end
          if (group_id == 3) begin
            i_w_x_flat[0*XW +: XW] = -8'sd121;
            i_w_x_flat[1*XW +: XW] = -8'sd37;
            i_w_x_flat[2*XW +: XW] = -8'sd6;
            i_w_x_flat[3*XW +: XW] = -8'sd125;
            i_w_x_flat[4*XW +: XW] = -8'sd39;
            i_w_x_flat[5*XW +: XW] = -8'sd40;
            i_w_x_flat[6*XW +: XW] = 8'sd41;
            i_w_x_flat[7*XW +: XW] = -8'sd39;
          end
          if (group_id == 4) begin
            i_w_x_flat[0*XW +: XW] = -8'sd101;
            i_w_x_flat[1*XW +: XW] = 8'sd80;
            i_w_x_flat[2*XW +: XW] = 8'sd95;
            i_w_x_flat[3*XW +: XW] = 8'sd17;
            i_w_x_flat[4*XW +: XW] = -8'sd87;
            i_w_x_flat[5*XW +: XW] = -8'sd88;
            i_w_x_flat[6*XW +: XW] = -8'sd25;
            i_w_x_flat[7*XW +: XW] = -8'sd98;
          end
          if (group_id == 5) begin
            i_w_x_flat[0*XW +: XW] = 8'sd34;
            i_w_x_flat[1*XW +: XW] = -8'sd42;
            i_w_x_flat[2*XW +: XW] = 8'sd11;
            i_w_x_flat[3*XW +: XW] = -8'sd39;
            i_w_x_flat[4*XW +: XW] = -8'sd18;
            i_w_x_flat[5*XW +: XW] = -8'sd122;
            i_w_x_flat[6*XW +: XW] = 8'sd11;
            i_w_x_flat[7*XW +: XW] = 8'sd57;
          end
          if (group_id == 6) begin
            i_w_x_flat[0*XW +: XW] = -8'sd92;
            i_w_x_flat[1*XW +: XW] = -8'sd108;
            i_w_x_flat[2*XW +: XW] = 8'sd28;
            i_w_x_flat[3*XW +: XW] = -8'sd57;
            i_w_x_flat[4*XW +: XW] = 8'sd1;
            i_w_x_flat[5*XW +: XW] = 8'sd68;
            i_w_x_flat[6*XW +: XW] = 8'sd4;
            i_w_x_flat[7*XW +: XW] = -8'sd92;
          end
          if (group_id == 7) begin
            i_w_x_flat[0*XW +: XW] = -8'sd7;
            i_w_x_flat[1*XW +: XW] = -8'sd30;
            i_w_x_flat[2*XW +: XW] = -8'sd67;
            i_w_x_flat[3*XW +: XW] = 8'sd42;
            i_w_x_flat[4*XW +: XW] = -8'sd59;
            i_w_x_flat[5*XW +: XW] = -8'sd110;
            i_w_x_flat[6*XW +: XW] = -8'sd6;
            i_w_x_flat[7*XW +: XW] = 8'sd103;
          end
        end
        13: begin
          if (group_id == 0) begin
            i_w_x_flat[0*XW +: XW] = 8'sd14;
            i_w_x_flat[1*XW +: XW] = -8'sd97;
            i_w_x_flat[2*XW +: XW] = 8'sd102;
            i_w_x_flat[3*XW +: XW] = 8'sd28;
            i_w_x_flat[4*XW +: XW] = 8'sd95;
            i_w_x_flat[5*XW +: XW] = -8'sd37;
            i_w_x_flat[6*XW +: XW] = -8'sd56;
            i_w_x_flat[7*XW +: XW] = -8'sd92;
          end
          if (group_id == 1) begin
            i_w_x_flat[0*XW +: XW] = 8'sd87;
            i_w_x_flat[1*XW +: XW] = -8'sd75;
            i_w_x_flat[2*XW +: XW] = 8'sd103;
            i_w_x_flat[3*XW +: XW] = 8'sd43;
            i_w_x_flat[4*XW +: XW] = 8'sd80;
            i_w_x_flat[5*XW +: XW] = 8'sd27;
            i_w_x_flat[6*XW +: XW] = -8'sd122;
            i_w_x_flat[7*XW +: XW] = -8'sd113;
          end
          if (group_id == 2) begin
            i_w_x_flat[0*XW +: XW] = -8'sd86;
            i_w_x_flat[1*XW +: XW] = -8'sd52;
            i_w_x_flat[2*XW +: XW] = 8'sd17;
            i_w_x_flat[3*XW +: XW] = 8'sd6;
            i_w_x_flat[4*XW +: XW] = -8'sd62;
            i_w_x_flat[5*XW +: XW] = 8'sd112;
            i_w_x_flat[6*XW +: XW] = 8'sd83;
            i_w_x_flat[7*XW +: XW] = 8'sd33;
          end
          if (group_id == 3) begin
            i_w_x_flat[0*XW +: XW] = 8'sd83;
            i_w_x_flat[1*XW +: XW] = 8'sd64;
            i_w_x_flat[2*XW +: XW] = -8'sd34;
            i_w_x_flat[3*XW +: XW] = 8'sd29;
            i_w_x_flat[4*XW +: XW] = -8'sd46;
            i_w_x_flat[5*XW +: XW] = -8'sd33;
            i_w_x_flat[6*XW +: XW] = -8'sd13;
            i_w_x_flat[7*XW +: XW] = -8'sd127;
          end
          if (group_id == 4) begin
            i_w_x_flat[0*XW +: XW] = 8'sd61;
            i_w_x_flat[1*XW +: XW] = 8'sd82;
            i_w_x_flat[2*XW +: XW] = -8'sd61;
            i_w_x_flat[3*XW +: XW] = 8'sd95;
            i_w_x_flat[4*XW +: XW] = -8'sd89;
            i_w_x_flat[5*XW +: XW] = 8'sd57;
            i_w_x_flat[6*XW +: XW] = -8'sd64;
            i_w_x_flat[7*XW +: XW] = -8'sd103;
          end
          if (group_id == 5) begin
            i_w_x_flat[0*XW +: XW] = 8'sd10;
            i_w_x_flat[1*XW +: XW] = 8'sd24;
            i_w_x_flat[2*XW +: XW] = -8'sd12;
            i_w_x_flat[3*XW +: XW] = -8'sd3;
            i_w_x_flat[4*XW +: XW] = 8'sd10;
            i_w_x_flat[5*XW +: XW] = -8'sd19;
            i_w_x_flat[6*XW +: XW] = -8'sd36;
            i_w_x_flat[7*XW +: XW] = 8'sd95;
          end
          if (group_id == 6) begin
            i_w_x_flat[0*XW +: XW] = -8'sd90;
            i_w_x_flat[1*XW +: XW] = -8'sd126;
            i_w_x_flat[2*XW +: XW] = 8'sd9;
            i_w_x_flat[3*XW +: XW] = 8'sd94;
            i_w_x_flat[4*XW +: XW] = 8'sd31;
            i_w_x_flat[5*XW +: XW] = 8'sd19;
            i_w_x_flat[6*XW +: XW] = -8'sd114;
            i_w_x_flat[7*XW +: XW] = -8'sd25;
          end
          if (group_id == 7) begin
            i_w_x_flat[0*XW +: XW] = 8'sd108;
            i_w_x_flat[1*XW +: XW] = -8'sd94;
            i_w_x_flat[2*XW +: XW] = -8'sd85;
            i_w_x_flat[3*XW +: XW] = -8'sd16;
            i_w_x_flat[4*XW +: XW] = -8'sd10;
            i_w_x_flat[5*XW +: XW] = 8'sd87;
            i_w_x_flat[6*XW +: XW] = 8'sd58;
            i_w_x_flat[7*XW +: XW] = 8'sd108;
          end
        end
        14: begin
          if (group_id == 0) begin
            i_w_x_flat[0*XW +: XW] = 8'sd0;
            i_w_x_flat[1*XW +: XW] = -8'sd58;
            i_w_x_flat[2*XW +: XW] = -8'sd80;
            i_w_x_flat[3*XW +: XW] = -8'sd34;
            i_w_x_flat[4*XW +: XW] = 8'sd80;
            i_w_x_flat[5*XW +: XW] = -8'sd94;
            i_w_x_flat[6*XW +: XW] = 8'sd53;
            i_w_x_flat[7*XW +: XW] = -8'sd8;
          end
          if (group_id == 1) begin
            i_w_x_flat[0*XW +: XW] = 8'sd49;
            i_w_x_flat[1*XW +: XW] = -8'sd27;
            i_w_x_flat[2*XW +: XW] = 8'sd25;
            i_w_x_flat[3*XW +: XW] = -8'sd11;
            i_w_x_flat[4*XW +: XW] = -8'sd97;
            i_w_x_flat[5*XW +: XW] = -8'sd109;
            i_w_x_flat[6*XW +: XW] = 8'sd84;
            i_w_x_flat[7*XW +: XW] = 8'sd10;
          end
          if (group_id == 2) begin
            i_w_x_flat[0*XW +: XW] = 8'sd68;
            i_w_x_flat[1*XW +: XW] = 8'sd109;
            i_w_x_flat[2*XW +: XW] = 8'sd108;
            i_w_x_flat[3*XW +: XW] = 8'sd125;
            i_w_x_flat[4*XW +: XW] = 8'sd104;
            i_w_x_flat[5*XW +: XW] = 8'sd86;
            i_w_x_flat[6*XW +: XW] = -8'sd114;
            i_w_x_flat[7*XW +: XW] = 8'sd103;
          end
          if (group_id == 3) begin
            i_w_x_flat[0*XW +: XW] = -8'sd103;
            i_w_x_flat[1*XW +: XW] = 8'sd25;
            i_w_x_flat[2*XW +: XW] = -8'sd94;
            i_w_x_flat[3*XW +: XW] = 8'sd24;
            i_w_x_flat[4*XW +: XW] = 8'sd78;
            i_w_x_flat[5*XW +: XW] = -8'sd37;
            i_w_x_flat[6*XW +: XW] = 8'sd82;
            i_w_x_flat[7*XW +: XW] = -8'sd37;
          end
          if (group_id == 4) begin
            i_w_x_flat[0*XW +: XW] = 8'sd48;
            i_w_x_flat[1*XW +: XW] = 8'sd42;
            i_w_x_flat[2*XW +: XW] = -8'sd38;
            i_w_x_flat[3*XW +: XW] = -8'sd21;
            i_w_x_flat[4*XW +: XW] = 8'sd10;
            i_w_x_flat[5*XW +: XW] = -8'sd125;
            i_w_x_flat[6*XW +: XW] = -8'sd58;
            i_w_x_flat[7*XW +: XW] = 8'sd96;
          end
          if (group_id == 5) begin
            i_w_x_flat[0*XW +: XW] = -8'sd119;
            i_w_x_flat[1*XW +: XW] = 8'sd72;
            i_w_x_flat[2*XW +: XW] = 8'sd80;
            i_w_x_flat[3*XW +: XW] = 8'sd62;
            i_w_x_flat[4*XW +: XW] = -8'sd101;
            i_w_x_flat[5*XW +: XW] = 8'sd3;
            i_w_x_flat[6*XW +: XW] = -8'sd4;
            i_w_x_flat[7*XW +: XW] = -8'sd70;
          end
          if (group_id == 6) begin
            i_w_x_flat[0*XW +: XW] = 8'sd64;
            i_w_x_flat[1*XW +: XW] = -8'sd89;
            i_w_x_flat[2*XW +: XW] = 8'sd61;
            i_w_x_flat[3*XW +: XW] = 8'sd115;
            i_w_x_flat[4*XW +: XW] = -8'sd38;
            i_w_x_flat[5*XW +: XW] = -8'sd19;
            i_w_x_flat[6*XW +: XW] = 8'sd52;
            i_w_x_flat[7*XW +: XW] = -8'sd31;
          end
          if (group_id == 7) begin
            i_w_x_flat[0*XW +: XW] = -8'sd78;
            i_w_x_flat[1*XW +: XW] = 8'sd44;
            i_w_x_flat[2*XW +: XW] = -8'sd60;
            i_w_x_flat[3*XW +: XW] = -8'sd26;
            i_w_x_flat[4*XW +: XW] = -8'sd99;
            i_w_x_flat[5*XW +: XW] = 8'sd61;
            i_w_x_flat[6*XW +: XW] = -8'sd38;
            i_w_x_flat[7*XW +: XW] = 8'sd121;
          end
        end
        15: begin
          if (group_id == 0) begin
            i_w_x_flat[0*XW +: XW] = -8'sd120;
            i_w_x_flat[1*XW +: XW] = 8'sd47;
            i_w_x_flat[2*XW +: XW] = -8'sd62;
            i_w_x_flat[3*XW +: XW] = 8'sd118;
            i_w_x_flat[4*XW +: XW] = -8'sd82;
            i_w_x_flat[5*XW +: XW] = -8'sd58;
            i_w_x_flat[6*XW +: XW] = -8'sd114;
            i_w_x_flat[7*XW +: XW] = 8'sd36;
          end
          if (group_id == 1) begin
            i_w_x_flat[0*XW +: XW] = 8'sd60;
            i_w_x_flat[1*XW +: XW] = 8'sd26;
            i_w_x_flat[2*XW +: XW] = -8'sd15;
            i_w_x_flat[3*XW +: XW] = -8'sd121;
            i_w_x_flat[4*XW +: XW] = 8'sd44;
            i_w_x_flat[5*XW +: XW] = 8'sd50;
            i_w_x_flat[6*XW +: XW] = 8'sd44;
            i_w_x_flat[7*XW +: XW] = -8'sd48;
          end
          if (group_id == 2) begin
            i_w_x_flat[0*XW +: XW] = 8'sd110;
            i_w_x_flat[1*XW +: XW] = 8'sd63;
            i_w_x_flat[2*XW +: XW] = 8'sd56;
            i_w_x_flat[3*XW +: XW] = -8'sd116;
            i_w_x_flat[4*XW +: XW] = 8'sd32;
            i_w_x_flat[5*XW +: XW] = 8'sd90;
            i_w_x_flat[6*XW +: XW] = 8'sd89;
            i_w_x_flat[7*XW +: XW] = 8'sd47;
          end
          if (group_id == 3) begin
            i_w_x_flat[0*XW +: XW] = -8'sd90;
            i_w_x_flat[1*XW +: XW] = 8'sd24;
            i_w_x_flat[2*XW +: XW] = 8'sd0;
            i_w_x_flat[3*XW +: XW] = 8'sd95;
            i_w_x_flat[4*XW +: XW] = -8'sd118;
            i_w_x_flat[5*XW +: XW] = 8'sd33;
            i_w_x_flat[6*XW +: XW] = -8'sd90;
            i_w_x_flat[7*XW +: XW] = -8'sd114;
          end
          if (group_id == 4) begin
            i_w_x_flat[0*XW +: XW] = -8'sd47;
            i_w_x_flat[1*XW +: XW] = 8'sd78;
            i_w_x_flat[2*XW +: XW] = 8'sd74;
            i_w_x_flat[3*XW +: XW] = -8'sd71;
            i_w_x_flat[4*XW +: XW] = 8'sd84;
            i_w_x_flat[5*XW +: XW] = 8'sd95;
            i_w_x_flat[6*XW +: XW] = -8'sd112;
            i_w_x_flat[7*XW +: XW] = -8'sd84;
          end
          if (group_id == 5) begin
            i_w_x_flat[0*XW +: XW] = 8'sd99;
            i_w_x_flat[1*XW +: XW] = -8'sd68;
            i_w_x_flat[2*XW +: XW] = -8'sd123;
            i_w_x_flat[3*XW +: XW] = 8'sd82;
            i_w_x_flat[4*XW +: XW] = 8'sd6;
            i_w_x_flat[5*XW +: XW] = 8'sd110;
            i_w_x_flat[6*XW +: XW] = -8'sd68;
            i_w_x_flat[7*XW +: XW] = 8'sd61;
          end
          if (group_id == 6) begin
            i_w_x_flat[0*XW +: XW] = 8'sd13;
            i_w_x_flat[1*XW +: XW] = 8'sd39;
            i_w_x_flat[2*XW +: XW] = 8'sd40;
            i_w_x_flat[3*XW +: XW] = -8'sd61;
            i_w_x_flat[4*XW +: XW] = 8'sd56;
            i_w_x_flat[5*XW +: XW] = 8'sd44;
            i_w_x_flat[6*XW +: XW] = 8'sd60;
            i_w_x_flat[7*XW +: XW] = 8'sd5;
          end
          if (group_id == 7) begin
            i_w_x_flat[0*XW +: XW] = 8'sd88;
            i_w_x_flat[1*XW +: XW] = 8'sd36;
            i_w_x_flat[2*XW +: XW] = 8'sd106;
            i_w_x_flat[3*XW +: XW] = -8'sd27;
            i_w_x_flat[4*XW +: XW] = 8'sd53;
            i_w_x_flat[5*XW +: XW] = 8'sd46;
            i_w_x_flat[6*XW +: XW] = -8'sd82;
            i_w_x_flat[7*XW +: XW] = 8'sd113;
          end
        end
        16: begin
          if (group_id == 0) begin
            i_w_x_flat[0*XW +: XW] = 8'sd61;
            i_w_x_flat[1*XW +: XW] = 8'sd58;
            i_w_x_flat[2*XW +: XW] = -8'sd123;
            i_w_x_flat[3*XW +: XW] = 8'sd60;
            i_w_x_flat[4*XW +: XW] = -8'sd88;
            i_w_x_flat[5*XW +: XW] = 8'sd34;
            i_w_x_flat[6*XW +: XW] = 8'sd64;
            i_w_x_flat[7*XW +: XW] = 8'sd2;
          end
          if (group_id == 1) begin
            i_w_x_flat[0*XW +: XW] = -8'sd38;
            i_w_x_flat[1*XW +: XW] = 8'sd42;
            i_w_x_flat[2*XW +: XW] = -8'sd19;
            i_w_x_flat[3*XW +: XW] = 8'sd53;
            i_w_x_flat[4*XW +: XW] = -8'sd5;
            i_w_x_flat[5*XW +: XW] = 8'sd29;
            i_w_x_flat[6*XW +: XW] = 8'sd49;
            i_w_x_flat[7*XW +: XW] = -8'sd110;
          end
          if (group_id == 2) begin
            i_w_x_flat[0*XW +: XW] = -8'sd11;
            i_w_x_flat[1*XW +: XW] = 8'sd35;
            i_w_x_flat[2*XW +: XW] = -8'sd67;
            i_w_x_flat[3*XW +: XW] = 8'sd63;
            i_w_x_flat[4*XW +: XW] = -8'sd11;
            i_w_x_flat[5*XW +: XW] = 8'sd50;
            i_w_x_flat[6*XW +: XW] = 8'sd112;
            i_w_x_flat[7*XW +: XW] = 8'sd84;
          end
          if (group_id == 3) begin
            i_w_x_flat[0*XW +: XW] = 8'sd64;
            i_w_x_flat[1*XW +: XW] = 8'sd124;
            i_w_x_flat[2*XW +: XW] = 8'sd109;
            i_w_x_flat[3*XW +: XW] = 8'sd97;
            i_w_x_flat[4*XW +: XW] = 8'sd90;
            i_w_x_flat[5*XW +: XW] = -8'sd82;
            i_w_x_flat[6*XW +: XW] = 8'sd35;
            i_w_x_flat[7*XW +: XW] = -8'sd47;
          end
          if (group_id == 4) begin
            i_w_x_flat[0*XW +: XW] = 8'sd37;
            i_w_x_flat[1*XW +: XW] = 8'sd68;
            i_w_x_flat[2*XW +: XW] = -8'sd118;
            i_w_x_flat[3*XW +: XW] = 8'sd36;
            i_w_x_flat[4*XW +: XW] = 8'sd70;
            i_w_x_flat[5*XW +: XW] = -8'sd103;
            i_w_x_flat[6*XW +: XW] = -8'sd17;
            i_w_x_flat[7*XW +: XW] = -8'sd5;
          end
          if (group_id == 5) begin
            i_w_x_flat[0*XW +: XW] = -8'sd105;
            i_w_x_flat[1*XW +: XW] = -8'sd110;
            i_w_x_flat[2*XW +: XW] = 8'sd80;
            i_w_x_flat[3*XW +: XW] = 8'sd124;
            i_w_x_flat[4*XW +: XW] = 8'sd94;
            i_w_x_flat[5*XW +: XW] = -8'sd85;
            i_w_x_flat[6*XW +: XW] = 8'sd80;
            i_w_x_flat[7*XW +: XW] = 8'sd51;
          end
          if (group_id == 6) begin
            i_w_x_flat[0*XW +: XW] = -8'sd85;
            i_w_x_flat[1*XW +: XW] = 8'sd115;
            i_w_x_flat[2*XW +: XW] = 8'sd74;
            i_w_x_flat[3*XW +: XW] = -8'sd22;
            i_w_x_flat[4*XW +: XW] = 8'sd58;
            i_w_x_flat[5*XW +: XW] = 8'sd57;
            i_w_x_flat[6*XW +: XW] = 8'sd92;
            i_w_x_flat[7*XW +: XW] = 8'sd20;
          end
          if (group_id == 7) begin
            i_w_x_flat[0*XW +: XW] = 8'sd83;
            i_w_x_flat[1*XW +: XW] = -8'sd105;
            i_w_x_flat[2*XW +: XW] = -8'sd101;
            i_w_x_flat[3*XW +: XW] = 8'sd40;
            i_w_x_flat[4*XW +: XW] = 8'sd121;
            i_w_x_flat[5*XW +: XW] = -8'sd72;
            i_w_x_flat[6*XW +: XW] = 8'sd110;
            i_w_x_flat[7*XW +: XW] = -8'sd103;
          end
        end
        17: begin
          if (group_id == 0) begin
            i_w_x_flat[0*XW +: XW] = -8'sd97;
            i_w_x_flat[1*XW +: XW] = 8'sd25;
            i_w_x_flat[2*XW +: XW] = -8'sd73;
            i_w_x_flat[3*XW +: XW] = -8'sd94;
            i_w_x_flat[4*XW +: XW] = -8'sd99;
            i_w_x_flat[5*XW +: XW] = 8'sd61;
            i_w_x_flat[6*XW +: XW] = 8'sd103;
            i_w_x_flat[7*XW +: XW] = -8'sd86;
          end
          if (group_id == 1) begin
            i_w_x_flat[0*XW +: XW] = -8'sd87;
            i_w_x_flat[1*XW +: XW] = -8'sd9;
            i_w_x_flat[2*XW +: XW] = 8'sd27;
            i_w_x_flat[3*XW +: XW] = 8'sd28;
            i_w_x_flat[4*XW +: XW] = -8'sd1;
            i_w_x_flat[5*XW +: XW] = -8'sd9;
            i_w_x_flat[6*XW +: XW] = -8'sd116;
            i_w_x_flat[7*XW +: XW] = -8'sd32;
          end
          if (group_id == 2) begin
            i_w_x_flat[0*XW +: XW] = 8'sd95;
            i_w_x_flat[1*XW +: XW] = 8'sd48;
            i_w_x_flat[2*XW +: XW] = 8'sd112;
            i_w_x_flat[3*XW +: XW] = 8'sd104;
            i_w_x_flat[4*XW +: XW] = -8'sd55;
            i_w_x_flat[5*XW +: XW] = -8'sd14;
            i_w_x_flat[6*XW +: XW] = -8'sd120;
            i_w_x_flat[7*XW +: XW] = 8'sd90;
          end
          if (group_id == 3) begin
            i_w_x_flat[0*XW +: XW] = 8'sd111;
            i_w_x_flat[1*XW +: XW] = -8'sd62;
            i_w_x_flat[2*XW +: XW] = 8'sd36;
            i_w_x_flat[3*XW +: XW] = -8'sd36;
            i_w_x_flat[4*XW +: XW] = -8'sd23;
            i_w_x_flat[5*XW +: XW] = -8'sd85;
            i_w_x_flat[6*XW +: XW] = -8'sd35;
            i_w_x_flat[7*XW +: XW] = 8'sd45;
          end
          if (group_id == 4) begin
            i_w_x_flat[0*XW +: XW] = -8'sd13;
            i_w_x_flat[1*XW +: XW] = 8'sd10;
            i_w_x_flat[2*XW +: XW] = 8'sd52;
            i_w_x_flat[3*XW +: XW] = -8'sd6;
            i_w_x_flat[4*XW +: XW] = -8'sd80;
            i_w_x_flat[5*XW +: XW] = 8'sd61;
            i_w_x_flat[6*XW +: XW] = -8'sd62;
            i_w_x_flat[7*XW +: XW] = 8'sd100;
          end
          if (group_id == 5) begin
            i_w_x_flat[0*XW +: XW] = -8'sd57;
            i_w_x_flat[1*XW +: XW] = 8'sd93;
            i_w_x_flat[2*XW +: XW] = 8'sd21;
            i_w_x_flat[3*XW +: XW] = 8'sd41;
            i_w_x_flat[4*XW +: XW] = -8'sd32;
            i_w_x_flat[5*XW +: XW] = 8'sd90;
            i_w_x_flat[6*XW +: XW] = -8'sd111;
            i_w_x_flat[7*XW +: XW] = -8'sd25;
          end
          if (group_id == 6) begin
            i_w_x_flat[0*XW +: XW] = -8'sd39;
            i_w_x_flat[1*XW +: XW] = -8'sd108;
            i_w_x_flat[2*XW +: XW] = 8'sd46;
            i_w_x_flat[3*XW +: XW] = -8'sd128;
            i_w_x_flat[4*XW +: XW] = -8'sd104;
            i_w_x_flat[5*XW +: XW] = -8'sd18;
            i_w_x_flat[6*XW +: XW] = -8'sd34;
            i_w_x_flat[7*XW +: XW] = -8'sd103;
          end
          if (group_id == 7) begin
            i_w_x_flat[0*XW +: XW] = -8'sd87;
            i_w_x_flat[1*XW +: XW] = 8'sd23;
            i_w_x_flat[2*XW +: XW] = -8'sd111;
            i_w_x_flat[3*XW +: XW] = 8'sd66;
            i_w_x_flat[4*XW +: XW] = 8'sd31;
            i_w_x_flat[5*XW +: XW] = 8'sd20;
            i_w_x_flat[6*XW +: XW] = 8'sd47;
            i_w_x_flat[7*XW +: XW] = 8'sd49;
          end
        end
        18: begin
          if (group_id == 0) begin
            i_w_x_flat[0*XW +: XW] = 8'sd96;
            i_w_x_flat[1*XW +: XW] = 8'sd90;
            i_w_x_flat[2*XW +: XW] = 8'sd1;
            i_w_x_flat[3*XW +: XW] = 8'sd111;
            i_w_x_flat[4*XW +: XW] = -8'sd125;
            i_w_x_flat[5*XW +: XW] = 8'sd61;
            i_w_x_flat[6*XW +: XW] = -8'sd48;
            i_w_x_flat[7*XW +: XW] = 8'sd55;
          end
          if (group_id == 1) begin
            i_w_x_flat[0*XW +: XW] = -8'sd46;
            i_w_x_flat[1*XW +: XW] = -8'sd93;
            i_w_x_flat[2*XW +: XW] = 8'sd72;
            i_w_x_flat[3*XW +: XW] = 8'sd122;
            i_w_x_flat[4*XW +: XW] = 8'sd5;
            i_w_x_flat[5*XW +: XW] = 8'sd13;
            i_w_x_flat[6*XW +: XW] = -8'sd128;
            i_w_x_flat[7*XW +: XW] = 8'sd30;
          end
          if (group_id == 2) begin
            i_w_x_flat[0*XW +: XW] = -8'sd58;
            i_w_x_flat[1*XW +: XW] = -8'sd102;
            i_w_x_flat[2*XW +: XW] = -8'sd67;
            i_w_x_flat[3*XW +: XW] = -8'sd88;
            i_w_x_flat[4*XW +: XW] = -8'sd67;
            i_w_x_flat[5*XW +: XW] = 8'sd105;
            i_w_x_flat[6*XW +: XW] = 8'sd8;
            i_w_x_flat[7*XW +: XW] = 8'sd55;
          end
          if (group_id == 3) begin
            i_w_x_flat[0*XW +: XW] = -8'sd126;
            i_w_x_flat[1*XW +: XW] = 8'sd24;
            i_w_x_flat[2*XW +: XW] = -8'sd112;
            i_w_x_flat[3*XW +: XW] = -8'sd17;
            i_w_x_flat[4*XW +: XW] = 8'sd82;
            i_w_x_flat[5*XW +: XW] = -8'sd92;
            i_w_x_flat[6*XW +: XW] = -8'sd93;
            i_w_x_flat[7*XW +: XW] = 8'sd117;
          end
          if (group_id == 4) begin
            i_w_x_flat[0*XW +: XW] = 8'sd53;
            i_w_x_flat[1*XW +: XW] = 8'sd105;
            i_w_x_flat[2*XW +: XW] = -8'sd84;
            i_w_x_flat[3*XW +: XW] = 8'sd17;
            i_w_x_flat[4*XW +: XW] = 8'sd77;
            i_w_x_flat[5*XW +: XW] = 8'sd75;
            i_w_x_flat[6*XW +: XW] = 8'sd40;
            i_w_x_flat[7*XW +: XW] = -8'sd41;
          end
          if (group_id == 5) begin
            i_w_x_flat[0*XW +: XW] = -8'sd103;
            i_w_x_flat[1*XW +: XW] = 8'sd50;
            i_w_x_flat[2*XW +: XW] = 8'sd64;
            i_w_x_flat[3*XW +: XW] = -8'sd77;
            i_w_x_flat[4*XW +: XW] = -8'sd49;
            i_w_x_flat[5*XW +: XW] = -8'sd111;
            i_w_x_flat[6*XW +: XW] = 8'sd109;
            i_w_x_flat[7*XW +: XW] = -8'sd15;
          end
          if (group_id == 6) begin
            i_w_x_flat[0*XW +: XW] = 8'sd62;
            i_w_x_flat[1*XW +: XW] = -8'sd80;
            i_w_x_flat[2*XW +: XW] = -8'sd82;
            i_w_x_flat[3*XW +: XW] = -8'sd117;
            i_w_x_flat[4*XW +: XW] = -8'sd105;
            i_w_x_flat[5*XW +: XW] = 8'sd34;
            i_w_x_flat[6*XW +: XW] = 8'sd111;
            i_w_x_flat[7*XW +: XW] = 8'sd98;
          end
          if (group_id == 7) begin
            i_w_x_flat[0*XW +: XW] = -8'sd49;
            i_w_x_flat[1*XW +: XW] = -8'sd57;
            i_w_x_flat[2*XW +: XW] = 8'sd9;
            i_w_x_flat[3*XW +: XW] = -8'sd60;
            i_w_x_flat[4*XW +: XW] = -8'sd10;
            i_w_x_flat[5*XW +: XW] = -8'sd52;
            i_w_x_flat[6*XW +: XW] = 8'sd2;
            i_w_x_flat[7*XW +: XW] = -8'sd18;
          end
        end
        19: begin
          if (group_id == 0) begin
            i_w_x_flat[0*XW +: XW] = 8'sd37;
            i_w_x_flat[1*XW +: XW] = -8'sd1;
            i_w_x_flat[2*XW +: XW] = -8'sd35;
            i_w_x_flat[3*XW +: XW] = -8'sd8;
            i_w_x_flat[4*XW +: XW] = 8'sd122;
            i_w_x_flat[5*XW +: XW] = 8'sd94;
            i_w_x_flat[6*XW +: XW] = 8'sd65;
            i_w_x_flat[7*XW +: XW] = -8'sd78;
          end
          if (group_id == 1) begin
            i_w_x_flat[0*XW +: XW] = 8'sd30;
            i_w_x_flat[1*XW +: XW] = 8'sd116;
            i_w_x_flat[2*XW +: XW] = 8'sd27;
            i_w_x_flat[3*XW +: XW] = -8'sd29;
            i_w_x_flat[4*XW +: XW] = 8'sd41;
            i_w_x_flat[5*XW +: XW] = -8'sd64;
            i_w_x_flat[6*XW +: XW] = 8'sd54;
            i_w_x_flat[7*XW +: XW] = 8'sd59;
          end
          if (group_id == 2) begin
            i_w_x_flat[0*XW +: XW] = 8'sd41;
            i_w_x_flat[1*XW +: XW] = -8'sd109;
            i_w_x_flat[2*XW +: XW] = -8'sd11;
            i_w_x_flat[3*XW +: XW] = -8'sd44;
            i_w_x_flat[4*XW +: XW] = -8'sd8;
            i_w_x_flat[5*XW +: XW] = 8'sd28;
            i_w_x_flat[6*XW +: XW] = -8'sd53;
            i_w_x_flat[7*XW +: XW] = -8'sd29;
          end
          if (group_id == 3) begin
            i_w_x_flat[0*XW +: XW] = 8'sd92;
            i_w_x_flat[1*XW +: XW] = 8'sd40;
            i_w_x_flat[2*XW +: XW] = 8'sd54;
            i_w_x_flat[3*XW +: XW] = 8'sd36;
            i_w_x_flat[4*XW +: XW] = 8'sd115;
            i_w_x_flat[5*XW +: XW] = 8'sd50;
            i_w_x_flat[6*XW +: XW] = 8'sd113;
            i_w_x_flat[7*XW +: XW] = -8'sd83;
          end
          if (group_id == 4) begin
            i_w_x_flat[0*XW +: XW] = 8'sd93;
            i_w_x_flat[1*XW +: XW] = -8'sd67;
            i_w_x_flat[2*XW +: XW] = 8'sd31;
            i_w_x_flat[3*XW +: XW] = -8'sd2;
            i_w_x_flat[4*XW +: XW] = -8'sd63;
            i_w_x_flat[5*XW +: XW] = -8'sd104;
            i_w_x_flat[6*XW +: XW] = -8'sd59;
            i_w_x_flat[7*XW +: XW] = 8'sd36;
          end
          if (group_id == 5) begin
            i_w_x_flat[0*XW +: XW] = -8'sd37;
            i_w_x_flat[1*XW +: XW] = -8'sd123;
            i_w_x_flat[2*XW +: XW] = -8'sd107;
            i_w_x_flat[3*XW +: XW] = 8'sd86;
            i_w_x_flat[4*XW +: XW] = -8'sd59;
            i_w_x_flat[5*XW +: XW] = 8'sd14;
            i_w_x_flat[6*XW +: XW] = -8'sd76;
            i_w_x_flat[7*XW +: XW] = -8'sd57;
          end
          if (group_id == 6) begin
            i_w_x_flat[0*XW +: XW] = 8'sd20;
            i_w_x_flat[1*XW +: XW] = 8'sd17;
            i_w_x_flat[2*XW +: XW] = 8'sd12;
            i_w_x_flat[3*XW +: XW] = -8'sd71;
            i_w_x_flat[4*XW +: XW] = -8'sd4;
            i_w_x_flat[5*XW +: XW] = 8'sd57;
            i_w_x_flat[6*XW +: XW] = -8'sd105;
            i_w_x_flat[7*XW +: XW] = -8'sd95;
          end
          if (group_id == 7) begin
            i_w_x_flat[0*XW +: XW] = 8'sd19;
            i_w_x_flat[1*XW +: XW] = -8'sd26;
            i_w_x_flat[2*XW +: XW] = 8'sd118;
            i_w_x_flat[3*XW +: XW] = 8'sd109;
            i_w_x_flat[4*XW +: XW] = -8'sd43;
            i_w_x_flat[5*XW +: XW] = -8'sd85;
            i_w_x_flat[6*XW +: XW] = -8'sd5;
            i_w_x_flat[7*XW +: XW] = -8'sd125;
          end
        end
        20: begin
          if (group_id == 0) begin
            i_w_x_flat[0*XW +: XW] = 8'sd60;
            i_w_x_flat[1*XW +: XW] = -8'sd34;
            i_w_x_flat[2*XW +: XW] = -8'sd27;
            i_w_x_flat[3*XW +: XW] = -8'sd68;
            i_w_x_flat[4*XW +: XW] = -8'sd115;
            i_w_x_flat[5*XW +: XW] = -8'sd103;
            i_w_x_flat[6*XW +: XW] = 8'sd123;
            i_w_x_flat[7*XW +: XW] = 8'sd73;
          end
          if (group_id == 1) begin
            i_w_x_flat[0*XW +: XW] = 8'sd65;
            i_w_x_flat[1*XW +: XW] = -8'sd121;
            i_w_x_flat[2*XW +: XW] = 8'sd126;
            i_w_x_flat[3*XW +: XW] = -8'sd59;
            i_w_x_flat[4*XW +: XW] = -8'sd14;
            i_w_x_flat[5*XW +: XW] = 8'sd59;
            i_w_x_flat[6*XW +: XW] = 8'sd5;
            i_w_x_flat[7*XW +: XW] = 8'sd69;
          end
          if (group_id == 2) begin
            i_w_x_flat[0*XW +: XW] = 8'sd19;
            i_w_x_flat[1*XW +: XW] = 8'sd36;
            i_w_x_flat[2*XW +: XW] = -8'sd53;
            i_w_x_flat[3*XW +: XW] = -8'sd90;
            i_w_x_flat[4*XW +: XW] = 8'sd14;
            i_w_x_flat[5*XW +: XW] = -8'sd105;
            i_w_x_flat[6*XW +: XW] = 8'sd17;
            i_w_x_flat[7*XW +: XW] = 8'sd73;
          end
          if (group_id == 3) begin
            i_w_x_flat[0*XW +: XW] = -8'sd119;
            i_w_x_flat[1*XW +: XW] = 8'sd67;
            i_w_x_flat[2*XW +: XW] = 8'sd88;
            i_w_x_flat[3*XW +: XW] = 8'sd34;
            i_w_x_flat[4*XW +: XW] = -8'sd74;
            i_w_x_flat[5*XW +: XW] = 8'sd40;
            i_w_x_flat[6*XW +: XW] = 8'sd44;
            i_w_x_flat[7*XW +: XW] = -8'sd114;
          end
          if (group_id == 4) begin
            i_w_x_flat[0*XW +: XW] = 8'sd6;
            i_w_x_flat[1*XW +: XW] = 8'sd44;
            i_w_x_flat[2*XW +: XW] = 8'sd61;
            i_w_x_flat[3*XW +: XW] = -8'sd87;
            i_w_x_flat[4*XW +: XW] = -8'sd107;
            i_w_x_flat[5*XW +: XW] = 8'sd54;
            i_w_x_flat[6*XW +: XW] = -8'sd79;
            i_w_x_flat[7*XW +: XW] = 8'sd7;
          end
          if (group_id == 5) begin
            i_w_x_flat[0*XW +: XW] = 8'sd107;
            i_w_x_flat[1*XW +: XW] = 8'sd82;
            i_w_x_flat[2*XW +: XW] = 8'sd73;
            i_w_x_flat[3*XW +: XW] = -8'sd76;
            i_w_x_flat[4*XW +: XW] = 8'sd98;
            i_w_x_flat[5*XW +: XW] = -8'sd15;
            i_w_x_flat[6*XW +: XW] = 8'sd8;
            i_w_x_flat[7*XW +: XW] = 8'sd119;
          end
          if (group_id == 6) begin
            i_w_x_flat[0*XW +: XW] = 8'sd34;
            i_w_x_flat[1*XW +: XW] = -8'sd60;
            i_w_x_flat[2*XW +: XW] = 8'sd35;
            i_w_x_flat[3*XW +: XW] = -8'sd22;
            i_w_x_flat[4*XW +: XW] = 8'sd90;
            i_w_x_flat[5*XW +: XW] = 8'sd44;
            i_w_x_flat[6*XW +: XW] = 8'sd61;
            i_w_x_flat[7*XW +: XW] = 8'sd112;
          end
          if (group_id == 7) begin
            i_w_x_flat[0*XW +: XW] = 8'sd6;
            i_w_x_flat[1*XW +: XW] = 8'sd19;
            i_w_x_flat[2*XW +: XW] = 8'sd114;
            i_w_x_flat[3*XW +: XW] = 8'sd83;
            i_w_x_flat[4*XW +: XW] = 8'sd62;
            i_w_x_flat[5*XW +: XW] = 8'sd10;
            i_w_x_flat[6*XW +: XW] = -8'sd2;
            i_w_x_flat[7*XW +: XW] = 8'sd78;
          end
        end
        21: begin
          if (group_id == 0) begin
            i_w_x_flat[0*XW +: XW] = 8'sd69;
            i_w_x_flat[1*XW +: XW] = 8'sd102;
            i_w_x_flat[2*XW +: XW] = -8'sd82;
            i_w_x_flat[3*XW +: XW] = 8'sd127;
            i_w_x_flat[4*XW +: XW] = -8'sd105;
            i_w_x_flat[5*XW +: XW] = 8'sd71;
            i_w_x_flat[6*XW +: XW] = 8'sd121;
            i_w_x_flat[7*XW +: XW] = 8'sd76;
          end
          if (group_id == 1) begin
            i_w_x_flat[0*XW +: XW] = -8'sd88;
            i_w_x_flat[1*XW +: XW] = -8'sd51;
            i_w_x_flat[2*XW +: XW] = 8'sd39;
            i_w_x_flat[3*XW +: XW] = -8'sd79;
            i_w_x_flat[4*XW +: XW] = -8'sd89;
            i_w_x_flat[5*XW +: XW] = 8'sd90;
            i_w_x_flat[6*XW +: XW] = 8'sd60;
            i_w_x_flat[7*XW +: XW] = -8'sd123;
          end
          if (group_id == 2) begin
            i_w_x_flat[0*XW +: XW] = 8'sd14;
            i_w_x_flat[1*XW +: XW] = 8'sd84;
            i_w_x_flat[2*XW +: XW] = -8'sd4;
            i_w_x_flat[3*XW +: XW] = -8'sd74;
            i_w_x_flat[4*XW +: XW] = 8'sd24;
            i_w_x_flat[5*XW +: XW] = 8'sd60;
            i_w_x_flat[6*XW +: XW] = -8'sd76;
            i_w_x_flat[7*XW +: XW] = -8'sd116;
          end
          if (group_id == 3) begin
            i_w_x_flat[0*XW +: XW] = -8'sd57;
            i_w_x_flat[1*XW +: XW] = 8'sd73;
            i_w_x_flat[2*XW +: XW] = 8'sd111;
            i_w_x_flat[3*XW +: XW] = -8'sd61;
            i_w_x_flat[4*XW +: XW] = -8'sd68;
            i_w_x_flat[5*XW +: XW] = 8'sd89;
            i_w_x_flat[6*XW +: XW] = -8'sd110;
            i_w_x_flat[7*XW +: XW] = -8'sd54;
          end
          if (group_id == 4) begin
            i_w_x_flat[0*XW +: XW] = -8'sd46;
            i_w_x_flat[1*XW +: XW] = -8'sd32;
            i_w_x_flat[2*XW +: XW] = 8'sd115;
            i_w_x_flat[3*XW +: XW] = -8'sd96;
            i_w_x_flat[4*XW +: XW] = -8'sd117;
            i_w_x_flat[5*XW +: XW] = 8'sd41;
            i_w_x_flat[6*XW +: XW] = -8'sd103;
            i_w_x_flat[7*XW +: XW] = 8'sd97;
          end
          if (group_id == 5) begin
            i_w_x_flat[0*XW +: XW] = -8'sd16;
            i_w_x_flat[1*XW +: XW] = -8'sd125;
            i_w_x_flat[2*XW +: XW] = -8'sd77;
            i_w_x_flat[3*XW +: XW] = 8'sd15;
            i_w_x_flat[4*XW +: XW] = 8'sd104;
            i_w_x_flat[5*XW +: XW] = -8'sd119;
            i_w_x_flat[6*XW +: XW] = -8'sd68;
            i_w_x_flat[7*XW +: XW] = -8'sd28;
          end
          if (group_id == 6) begin
            i_w_x_flat[0*XW +: XW] = -8'sd26;
            i_w_x_flat[1*XW +: XW] = -8'sd113;
            i_w_x_flat[2*XW +: XW] = 8'sd118;
            i_w_x_flat[3*XW +: XW] = -8'sd126;
            i_w_x_flat[4*XW +: XW] = -8'sd73;
            i_w_x_flat[5*XW +: XW] = -8'sd39;
            i_w_x_flat[6*XW +: XW] = 8'sd2;
            i_w_x_flat[7*XW +: XW] = 8'sd68;
          end
          if (group_id == 7) begin
            i_w_x_flat[0*XW +: XW] = -8'sd75;
            i_w_x_flat[1*XW +: XW] = -8'sd58;
            i_w_x_flat[2*XW +: XW] = 8'sd31;
            i_w_x_flat[3*XW +: XW] = -8'sd103;
            i_w_x_flat[4*XW +: XW] = -8'sd4;
            i_w_x_flat[5*XW +: XW] = 8'sd106;
            i_w_x_flat[6*XW +: XW] = 8'sd50;
            i_w_x_flat[7*XW +: XW] = -8'sd7;
          end
        end
        22: begin
          if (group_id == 0) begin
            i_w_x_flat[0*XW +: XW] = -8'sd50;
            i_w_x_flat[1*XW +: XW] = 8'sd51;
            i_w_x_flat[2*XW +: XW] = 8'sd74;
            i_w_x_flat[3*XW +: XW] = -8'sd56;
            i_w_x_flat[4*XW +: XW] = 8'sd54;
            i_w_x_flat[5*XW +: XW] = 8'sd11;
            i_w_x_flat[6*XW +: XW] = 8'sd81;
            i_w_x_flat[7*XW +: XW] = 8'sd61;
          end
          if (group_id == 1) begin
            i_w_x_flat[0*XW +: XW] = 8'sd103;
            i_w_x_flat[1*XW +: XW] = 8'sd112;
            i_w_x_flat[2*XW +: XW] = 8'sd34;
            i_w_x_flat[3*XW +: XW] = 8'sd80;
            i_w_x_flat[4*XW +: XW] = 8'sd0;
            i_w_x_flat[5*XW +: XW] = 8'sd71;
            i_w_x_flat[6*XW +: XW] = -8'sd26;
            i_w_x_flat[7*XW +: XW] = 8'sd109;
          end
          if (group_id == 2) begin
            i_w_x_flat[0*XW +: XW] = -8'sd10;
            i_w_x_flat[1*XW +: XW] = 8'sd37;
            i_w_x_flat[2*XW +: XW] = 8'sd39;
            i_w_x_flat[3*XW +: XW] = 8'sd61;
            i_w_x_flat[4*XW +: XW] = 8'sd19;
            i_w_x_flat[5*XW +: XW] = -8'sd125;
            i_w_x_flat[6*XW +: XW] = 8'sd103;
            i_w_x_flat[7*XW +: XW] = 8'sd56;
          end
          if (group_id == 3) begin
            i_w_x_flat[0*XW +: XW] = 8'sd33;
            i_w_x_flat[1*XW +: XW] = -8'sd33;
            i_w_x_flat[2*XW +: XW] = 8'sd56;
            i_w_x_flat[3*XW +: XW] = -8'sd121;
            i_w_x_flat[4*XW +: XW] = 8'sd31;
            i_w_x_flat[5*XW +: XW] = 8'sd111;
            i_w_x_flat[6*XW +: XW] = -8'sd19;
            i_w_x_flat[7*XW +: XW] = -8'sd95;
          end
          if (group_id == 4) begin
            i_w_x_flat[0*XW +: XW] = -8'sd76;
            i_w_x_flat[1*XW +: XW] = -8'sd15;
            i_w_x_flat[2*XW +: XW] = 8'sd102;
            i_w_x_flat[3*XW +: XW] = 8'sd122;
            i_w_x_flat[4*XW +: XW] = -8'sd98;
            i_w_x_flat[5*XW +: XW] = 8'sd28;
            i_w_x_flat[6*XW +: XW] = -8'sd26;
            i_w_x_flat[7*XW +: XW] = 8'sd117;
          end
          if (group_id == 5) begin
            i_w_x_flat[0*XW +: XW] = 8'sd116;
            i_w_x_flat[1*XW +: XW] = -8'sd35;
            i_w_x_flat[2*XW +: XW] = 8'sd76;
            i_w_x_flat[3*XW +: XW] = -8'sd27;
            i_w_x_flat[4*XW +: XW] = 8'sd12;
            i_w_x_flat[5*XW +: XW] = 8'sd122;
            i_w_x_flat[6*XW +: XW] = 8'sd118;
            i_w_x_flat[7*XW +: XW] = 8'sd62;
          end
          if (group_id == 6) begin
            i_w_x_flat[0*XW +: XW] = -8'sd13;
            i_w_x_flat[1*XW +: XW] = 8'sd112;
            i_w_x_flat[2*XW +: XW] = -8'sd92;
            i_w_x_flat[3*XW +: XW] = 8'sd63;
            i_w_x_flat[4*XW +: XW] = 8'sd106;
            i_w_x_flat[5*XW +: XW] = -8'sd124;
            i_w_x_flat[6*XW +: XW] = 8'sd28;
            i_w_x_flat[7*XW +: XW] = -8'sd57;
          end
          if (group_id == 7) begin
            i_w_x_flat[0*XW +: XW] = 8'sd100;
            i_w_x_flat[1*XW +: XW] = 8'sd39;
            i_w_x_flat[2*XW +: XW] = -8'sd103;
            i_w_x_flat[3*XW +: XW] = -8'sd114;
            i_w_x_flat[4*XW +: XW] = -8'sd54;
            i_w_x_flat[5*XW +: XW] = -8'sd61;
            i_w_x_flat[6*XW +: XW] = 8'sd109;
            i_w_x_flat[7*XW +: XW] = -8'sd96;
          end
        end
        23: begin
          if (group_id == 0) begin
            i_w_x_flat[0*XW +: XW] = 8'sd86;
            i_w_x_flat[1*XW +: XW] = 8'sd109;
            i_w_x_flat[2*XW +: XW] = -8'sd11;
            i_w_x_flat[3*XW +: XW] = 8'sd38;
            i_w_x_flat[4*XW +: XW] = -8'sd71;
            i_w_x_flat[5*XW +: XW] = -8'sd85;
            i_w_x_flat[6*XW +: XW] = -8'sd116;
            i_w_x_flat[7*XW +: XW] = 8'sd86;
          end
          if (group_id == 1) begin
            i_w_x_flat[0*XW +: XW] = 8'sd18;
            i_w_x_flat[1*XW +: XW] = 8'sd58;
            i_w_x_flat[2*XW +: XW] = -8'sd44;
            i_w_x_flat[3*XW +: XW] = -8'sd48;
            i_w_x_flat[4*XW +: XW] = 8'sd7;
            i_w_x_flat[5*XW +: XW] = -8'sd25;
            i_w_x_flat[6*XW +: XW] = 8'sd71;
            i_w_x_flat[7*XW +: XW] = -8'sd101;
          end
          if (group_id == 2) begin
            i_w_x_flat[0*XW +: XW] = -8'sd123;
            i_w_x_flat[1*XW +: XW] = -8'sd107;
            i_w_x_flat[2*XW +: XW] = -8'sd77;
            i_w_x_flat[3*XW +: XW] = -8'sd7;
            i_w_x_flat[4*XW +: XW] = -8'sd63;
            i_w_x_flat[5*XW +: XW] = -8'sd125;
            i_w_x_flat[6*XW +: XW] = 8'sd88;
            i_w_x_flat[7*XW +: XW] = -8'sd19;
          end
          if (group_id == 3) begin
            i_w_x_flat[0*XW +: XW] = -8'sd21;
            i_w_x_flat[1*XW +: XW] = 8'sd99;
            i_w_x_flat[2*XW +: XW] = -8'sd75;
            i_w_x_flat[3*XW +: XW] = 8'sd18;
            i_w_x_flat[4*XW +: XW] = 8'sd79;
            i_w_x_flat[5*XW +: XW] = -8'sd19;
            i_w_x_flat[6*XW +: XW] = 8'sd18;
            i_w_x_flat[7*XW +: XW] = 8'sd38;
          end
          if (group_id == 4) begin
            i_w_x_flat[0*XW +: XW] = -8'sd80;
            i_w_x_flat[1*XW +: XW] = 8'sd56;
            i_w_x_flat[2*XW +: XW] = 8'sd81;
            i_w_x_flat[3*XW +: XW] = -8'sd89;
            i_w_x_flat[4*XW +: XW] = 8'sd37;
            i_w_x_flat[5*XW +: XW] = -8'sd88;
            i_w_x_flat[6*XW +: XW] = -8'sd3;
            i_w_x_flat[7*XW +: XW] = 8'sd94;
          end
          if (group_id == 5) begin
            i_w_x_flat[0*XW +: XW] = -8'sd123;
            i_w_x_flat[1*XW +: XW] = 8'sd4;
            i_w_x_flat[2*XW +: XW] = -8'sd60;
            i_w_x_flat[3*XW +: XW] = -8'sd105;
            i_w_x_flat[4*XW +: XW] = 8'sd102;
            i_w_x_flat[5*XW +: XW] = -8'sd63;
            i_w_x_flat[6*XW +: XW] = 8'sd45;
            i_w_x_flat[7*XW +: XW] = 8'sd1;
          end
          if (group_id == 6) begin
            i_w_x_flat[0*XW +: XW] = -8'sd42;
            i_w_x_flat[1*XW +: XW] = -8'sd69;
            i_w_x_flat[2*XW +: XW] = -8'sd125;
            i_w_x_flat[3*XW +: XW] = -8'sd23;
            i_w_x_flat[4*XW +: XW] = 8'sd65;
            i_w_x_flat[5*XW +: XW] = -8'sd77;
            i_w_x_flat[6*XW +: XW] = -8'sd119;
            i_w_x_flat[7*XW +: XW] = 8'sd77;
          end
          if (group_id == 7) begin
            i_w_x_flat[0*XW +: XW] = -8'sd57;
            i_w_x_flat[1*XW +: XW] = -8'sd114;
            i_w_x_flat[2*XW +: XW] = 8'sd43;
            i_w_x_flat[3*XW +: XW] = 8'sd65;
            i_w_x_flat[4*XW +: XW] = 8'sd44;
            i_w_x_flat[5*XW +: XW] = 8'sd72;
            i_w_x_flat[6*XW +: XW] = 8'sd119;
            i_w_x_flat[7*XW +: XW] = -8'sd40;
          end
        end
        24: begin
          if (group_id == 0) begin
            i_w_x_flat[0*XW +: XW] = 8'sd78;
            i_w_x_flat[1*XW +: XW] = 8'sd86;
            i_w_x_flat[2*XW +: XW] = 8'sd38;
            i_w_x_flat[3*XW +: XW] = 8'sd35;
            i_w_x_flat[4*XW +: XW] = 8'sd116;
            i_w_x_flat[5*XW +: XW] = 8'sd89;
            i_w_x_flat[6*XW +: XW] = -8'sd59;
            i_w_x_flat[7*XW +: XW] = 8'sd40;
          end
          if (group_id == 1) begin
            i_w_x_flat[0*XW +: XW] = -8'sd72;
            i_w_x_flat[1*XW +: XW] = 8'sd18;
            i_w_x_flat[2*XW +: XW] = -8'sd110;
            i_w_x_flat[3*XW +: XW] = 8'sd52;
            i_w_x_flat[4*XW +: XW] = -8'sd56;
            i_w_x_flat[5*XW +: XW] = -8'sd109;
            i_w_x_flat[6*XW +: XW] = -8'sd12;
            i_w_x_flat[7*XW +: XW] = -8'sd42;
          end
          if (group_id == 2) begin
            i_w_x_flat[0*XW +: XW] = 8'sd41;
            i_w_x_flat[1*XW +: XW] = -8'sd85;
            i_w_x_flat[2*XW +: XW] = -8'sd115;
            i_w_x_flat[3*XW +: XW] = 8'sd22;
            i_w_x_flat[4*XW +: XW] = -8'sd42;
            i_w_x_flat[5*XW +: XW] = -8'sd36;
            i_w_x_flat[6*XW +: XW] = 8'sd59;
            i_w_x_flat[7*XW +: XW] = -8'sd33;
          end
          if (group_id == 3) begin
            i_w_x_flat[0*XW +: XW] = 8'sd23;
            i_w_x_flat[1*XW +: XW] = -8'sd103;
            i_w_x_flat[2*XW +: XW] = 8'sd43;
            i_w_x_flat[3*XW +: XW] = -8'sd16;
            i_w_x_flat[4*XW +: XW] = -8'sd32;
            i_w_x_flat[5*XW +: XW] = -8'sd92;
            i_w_x_flat[6*XW +: XW] = 8'sd6;
            i_w_x_flat[7*XW +: XW] = -8'sd4;
          end
          if (group_id == 4) begin
            i_w_x_flat[0*XW +: XW] = -8'sd64;
            i_w_x_flat[1*XW +: XW] = -8'sd2;
            i_w_x_flat[2*XW +: XW] = -8'sd45;
            i_w_x_flat[3*XW +: XW] = -8'sd59;
            i_w_x_flat[4*XW +: XW] = 8'sd35;
            i_w_x_flat[5*XW +: XW] = -8'sd27;
            i_w_x_flat[6*XW +: XW] = 8'sd56;
            i_w_x_flat[7*XW +: XW] = 8'sd66;
          end
          if (group_id == 5) begin
            i_w_x_flat[0*XW +: XW] = 8'sd18;
            i_w_x_flat[1*XW +: XW] = 8'sd118;
            i_w_x_flat[2*XW +: XW] = 8'sd10;
            i_w_x_flat[3*XW +: XW] = 8'sd85;
            i_w_x_flat[4*XW +: XW] = -8'sd30;
            i_w_x_flat[5*XW +: XW] = -8'sd28;
            i_w_x_flat[6*XW +: XW] = 8'sd19;
            i_w_x_flat[7*XW +: XW] = 8'sd17;
          end
          if (group_id == 6) begin
            i_w_x_flat[0*XW +: XW] = -8'sd108;
            i_w_x_flat[1*XW +: XW] = 8'sd51;
            i_w_x_flat[2*XW +: XW] = -8'sd97;
            i_w_x_flat[3*XW +: XW] = 8'sd127;
            i_w_x_flat[4*XW +: XW] = 8'sd1;
            i_w_x_flat[5*XW +: XW] = -8'sd58;
            i_w_x_flat[6*XW +: XW] = -8'sd82;
            i_w_x_flat[7*XW +: XW] = 8'sd87;
          end
          if (group_id == 7) begin
            i_w_x_flat[0*XW +: XW] = -8'sd48;
            i_w_x_flat[1*XW +: XW] = 8'sd51;
            i_w_x_flat[2*XW +: XW] = 8'sd81;
            i_w_x_flat[3*XW +: XW] = 8'sd1;
            i_w_x_flat[4*XW +: XW] = -8'sd15;
            i_w_x_flat[5*XW +: XW] = -8'sd128;
            i_w_x_flat[6*XW +: XW] = -8'sd68;
            i_w_x_flat[7*XW +: XW] = 8'sd104;
          end
        end
        default: i_w_x_flat = {D*XW{1'b0}};
      endcase
    end
  endtask

  task automatic check_result(input integer test_id);
    begin
      if (direct_valid !== 1'b1 || hybrid_valid !== 1'b1) begin
        $display("VALID_MISMATCH test=%0d direct=%b hybrid=%b", test_id, direct_valid, hybrid_valid);
        $fatal(1);
      end
      case (test_id)
        0: begin
          if ($signed(direct_y_flat[0*ACCW +: ACCW]) !== 15'sd0) begin
            $display("DIRECT_MISMATCH test=0 row=0 expected=0 actual=%0d", $signed(direct_y_flat[0*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[0*ACCW +: ACCW]) !== 15'sd0) begin
            $display("HYBRID_MISMATCH test=0 row=0 expected=0 actual=%0d", $signed(hybrid_y_flat[0*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[1*ACCW +: ACCW]) !== 15'sd0) begin
            $display("DIRECT_MISMATCH test=0 row=1 expected=0 actual=%0d", $signed(direct_y_flat[1*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[1*ACCW +: ACCW]) !== 15'sd0) begin
            $display("HYBRID_MISMATCH test=0 row=1 expected=0 actual=%0d", $signed(hybrid_y_flat[1*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[2*ACCW +: ACCW]) !== 15'sd0) begin
            $display("DIRECT_MISMATCH test=0 row=2 expected=0 actual=%0d", $signed(direct_y_flat[2*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[2*ACCW +: ACCW]) !== 15'sd0) begin
            $display("HYBRID_MISMATCH test=0 row=2 expected=0 actual=%0d", $signed(hybrid_y_flat[2*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[3*ACCW +: ACCW]) !== 15'sd0) begin
            $display("DIRECT_MISMATCH test=0 row=3 expected=0 actual=%0d", $signed(direct_y_flat[3*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[3*ACCW +: ACCW]) !== 15'sd0) begin
            $display("HYBRID_MISMATCH test=0 row=3 expected=0 actual=%0d", $signed(hybrid_y_flat[3*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[4*ACCW +: ACCW]) !== 15'sd0) begin
            $display("DIRECT_MISMATCH test=0 row=4 expected=0 actual=%0d", $signed(direct_y_flat[4*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[4*ACCW +: ACCW]) !== 15'sd0) begin
            $display("HYBRID_MISMATCH test=0 row=4 expected=0 actual=%0d", $signed(hybrid_y_flat[4*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[5*ACCW +: ACCW]) !== 15'sd0) begin
            $display("DIRECT_MISMATCH test=0 row=5 expected=0 actual=%0d", $signed(direct_y_flat[5*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[5*ACCW +: ACCW]) !== 15'sd0) begin
            $display("HYBRID_MISMATCH test=0 row=5 expected=0 actual=%0d", $signed(hybrid_y_flat[5*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[6*ACCW +: ACCW]) !== 15'sd0) begin
            $display("DIRECT_MISMATCH test=0 row=6 expected=0 actual=%0d", $signed(direct_y_flat[6*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[6*ACCW +: ACCW]) !== 15'sd0) begin
            $display("HYBRID_MISMATCH test=0 row=6 expected=0 actual=%0d", $signed(hybrid_y_flat[6*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[7*ACCW +: ACCW]) !== 15'sd0) begin
            $display("DIRECT_MISMATCH test=0 row=7 expected=0 actual=%0d", $signed(direct_y_flat[7*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[7*ACCW +: ACCW]) !== 15'sd0) begin
            $display("HYBRID_MISMATCH test=0 row=7 expected=0 actual=%0d", $signed(hybrid_y_flat[7*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[8*ACCW +: ACCW]) !== 15'sd0) begin
            $display("DIRECT_MISMATCH test=0 row=8 expected=0 actual=%0d", $signed(direct_y_flat[8*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[8*ACCW +: ACCW]) !== 15'sd0) begin
            $display("HYBRID_MISMATCH test=0 row=8 expected=0 actual=%0d", $signed(hybrid_y_flat[8*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[9*ACCW +: ACCW]) !== 15'sd0) begin
            $display("DIRECT_MISMATCH test=0 row=9 expected=0 actual=%0d", $signed(direct_y_flat[9*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[9*ACCW +: ACCW]) !== 15'sd0) begin
            $display("HYBRID_MISMATCH test=0 row=9 expected=0 actual=%0d", $signed(hybrid_y_flat[9*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[10*ACCW +: ACCW]) !== 15'sd0) begin
            $display("DIRECT_MISMATCH test=0 row=10 expected=0 actual=%0d", $signed(direct_y_flat[10*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[10*ACCW +: ACCW]) !== 15'sd0) begin
            $display("HYBRID_MISMATCH test=0 row=10 expected=0 actual=%0d", $signed(hybrid_y_flat[10*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[11*ACCW +: ACCW]) !== 15'sd0) begin
            $display("DIRECT_MISMATCH test=0 row=11 expected=0 actual=%0d", $signed(direct_y_flat[11*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[11*ACCW +: ACCW]) !== 15'sd0) begin
            $display("HYBRID_MISMATCH test=0 row=11 expected=0 actual=%0d", $signed(hybrid_y_flat[11*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[12*ACCW +: ACCW]) !== 15'sd0) begin
            $display("DIRECT_MISMATCH test=0 row=12 expected=0 actual=%0d", $signed(direct_y_flat[12*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[12*ACCW +: ACCW]) !== 15'sd0) begin
            $display("HYBRID_MISMATCH test=0 row=12 expected=0 actual=%0d", $signed(hybrid_y_flat[12*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[13*ACCW +: ACCW]) !== 15'sd0) begin
            $display("DIRECT_MISMATCH test=0 row=13 expected=0 actual=%0d", $signed(direct_y_flat[13*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[13*ACCW +: ACCW]) !== 15'sd0) begin
            $display("HYBRID_MISMATCH test=0 row=13 expected=0 actual=%0d", $signed(hybrid_y_flat[13*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[14*ACCW +: ACCW]) !== 15'sd0) begin
            $display("DIRECT_MISMATCH test=0 row=14 expected=0 actual=%0d", $signed(direct_y_flat[14*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[14*ACCW +: ACCW]) !== 15'sd0) begin
            $display("HYBRID_MISMATCH test=0 row=14 expected=0 actual=%0d", $signed(hybrid_y_flat[14*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[15*ACCW +: ACCW]) !== 15'sd0) begin
            $display("DIRECT_MISMATCH test=0 row=15 expected=0 actual=%0d", $signed(direct_y_flat[15*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[15*ACCW +: ACCW]) !== 15'sd0) begin
            $display("HYBRID_MISMATCH test=0 row=15 expected=0 actual=%0d", $signed(hybrid_y_flat[15*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
        end
        1: begin
          if ($signed(direct_y_flat[0*ACCW +: ACCW]) !== -15'sd635) begin
            $display("DIRECT_MISMATCH test=1 row=0 expected=-635 actual=%0d", $signed(direct_y_flat[0*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[0*ACCW +: ACCW]) !== -15'sd762) begin
            $display("HYBRID_MISMATCH test=1 row=0 expected=-762 actual=%0d", $signed(hybrid_y_flat[0*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[1*ACCW +: ACCW]) !== 15'sd0) begin
            $display("DIRECT_MISMATCH test=1 row=1 expected=0 actual=%0d", $signed(direct_y_flat[1*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[1*ACCW +: ACCW]) !== 15'sd127) begin
            $display("HYBRID_MISMATCH test=1 row=1 expected=127 actual=%0d", $signed(hybrid_y_flat[1*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[2*ACCW +: ACCW]) !== -15'sd381) begin
            $display("DIRECT_MISMATCH test=1 row=2 expected=-381 actual=%0d", $signed(direct_y_flat[2*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[2*ACCW +: ACCW]) !== -15'sd254) begin
            $display("HYBRID_MISMATCH test=1 row=2 expected=-254 actual=%0d", $signed(hybrid_y_flat[2*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[3*ACCW +: ACCW]) !== -15'sd1143) begin
            $display("DIRECT_MISMATCH test=1 row=3 expected=-1143 actual=%0d", $signed(direct_y_flat[3*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[3*ACCW +: ACCW]) !== -15'sd1143) begin
            $display("HYBRID_MISMATCH test=1 row=3 expected=-1143 actual=%0d", $signed(hybrid_y_flat[3*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[4*ACCW +: ACCW]) !== 15'sd381) begin
            $display("DIRECT_MISMATCH test=1 row=4 expected=381 actual=%0d", $signed(direct_y_flat[4*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[4*ACCW +: ACCW]) !== 15'sd381) begin
            $display("HYBRID_MISMATCH test=1 row=4 expected=381 actual=%0d", $signed(hybrid_y_flat[4*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[5*ACCW +: ACCW]) !== 15'sd1651) begin
            $display("DIRECT_MISMATCH test=1 row=5 expected=1651 actual=%0d", $signed(direct_y_flat[5*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[5*ACCW +: ACCW]) !== 15'sd1651) begin
            $display("HYBRID_MISMATCH test=1 row=5 expected=1651 actual=%0d", $signed(hybrid_y_flat[5*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[6*ACCW +: ACCW]) !== 15'sd1016) begin
            $display("DIRECT_MISMATCH test=1 row=6 expected=1016 actual=%0d", $signed(direct_y_flat[6*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[6*ACCW +: ACCW]) !== 15'sd1016) begin
            $display("HYBRID_MISMATCH test=1 row=6 expected=1016 actual=%0d", $signed(hybrid_y_flat[6*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[7*ACCW +: ACCW]) !== -15'sd127) begin
            $display("DIRECT_MISMATCH test=1 row=7 expected=-127 actual=%0d", $signed(direct_y_flat[7*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[7*ACCW +: ACCW]) !== 15'sd0) begin
            $display("HYBRID_MISMATCH test=1 row=7 expected=0 actual=%0d", $signed(hybrid_y_flat[7*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[8*ACCW +: ACCW]) !== -15'sd254) begin
            $display("DIRECT_MISMATCH test=1 row=8 expected=-254 actual=%0d", $signed(direct_y_flat[8*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[8*ACCW +: ACCW]) !== 15'sd0) begin
            $display("HYBRID_MISMATCH test=1 row=8 expected=0 actual=%0d", $signed(hybrid_y_flat[8*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[9*ACCW +: ACCW]) !== -15'sd635) begin
            $display("DIRECT_MISMATCH test=1 row=9 expected=-635 actual=%0d", $signed(direct_y_flat[9*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[9*ACCW +: ACCW]) !== -15'sd635) begin
            $display("HYBRID_MISMATCH test=1 row=9 expected=-635 actual=%0d", $signed(hybrid_y_flat[9*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[10*ACCW +: ACCW]) !== 15'sd0) begin
            $display("DIRECT_MISMATCH test=1 row=10 expected=0 actual=%0d", $signed(direct_y_flat[10*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[10*ACCW +: ACCW]) !== 15'sd762) begin
            $display("HYBRID_MISMATCH test=1 row=10 expected=762 actual=%0d", $signed(hybrid_y_flat[10*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[11*ACCW +: ACCW]) !== -15'sd381) begin
            $display("DIRECT_MISMATCH test=1 row=11 expected=-381 actual=%0d", $signed(direct_y_flat[11*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[11*ACCW +: ACCW]) !== -15'sd381) begin
            $display("HYBRID_MISMATCH test=1 row=11 expected=-381 actual=%0d", $signed(hybrid_y_flat[11*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[12*ACCW +: ACCW]) !== -15'sd889) begin
            $display("DIRECT_MISMATCH test=1 row=12 expected=-889 actual=%0d", $signed(direct_y_flat[12*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[12*ACCW +: ACCW]) !== -15'sd762) begin
            $display("HYBRID_MISMATCH test=1 row=12 expected=-762 actual=%0d", $signed(hybrid_y_flat[12*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[13*ACCW +: ACCW]) !== -15'sd127) begin
            $display("DIRECT_MISMATCH test=1 row=13 expected=-127 actual=%0d", $signed(direct_y_flat[13*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[13*ACCW +: ACCW]) !== 15'sd635) begin
            $display("HYBRID_MISMATCH test=1 row=13 expected=635 actual=%0d", $signed(hybrid_y_flat[13*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[14*ACCW +: ACCW]) !== -15'sd508) begin
            $display("DIRECT_MISMATCH test=1 row=14 expected=-508 actual=%0d", $signed(direct_y_flat[14*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[14*ACCW +: ACCW]) !== -15'sd254) begin
            $display("HYBRID_MISMATCH test=1 row=14 expected=-254 actual=%0d", $signed(hybrid_y_flat[14*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[15*ACCW +: ACCW]) !== 15'sd254) begin
            $display("DIRECT_MISMATCH test=1 row=15 expected=254 actual=%0d", $signed(direct_y_flat[15*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[15*ACCW +: ACCW]) !== 15'sd254) begin
            $display("HYBRID_MISMATCH test=1 row=15 expected=254 actual=%0d", $signed(hybrid_y_flat[15*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
        end
        2: begin
          if ($signed(direct_y_flat[0*ACCW +: ACCW]) !== 15'sd640) begin
            $display("DIRECT_MISMATCH test=2 row=0 expected=640 actual=%0d", $signed(direct_y_flat[0*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[0*ACCW +: ACCW]) !== 15'sd768) begin
            $display("HYBRID_MISMATCH test=2 row=0 expected=768 actual=%0d", $signed(hybrid_y_flat[0*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[1*ACCW +: ACCW]) !== 15'sd0) begin
            $display("DIRECT_MISMATCH test=2 row=1 expected=0 actual=%0d", $signed(direct_y_flat[1*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[1*ACCW +: ACCW]) !== -15'sd128) begin
            $display("HYBRID_MISMATCH test=2 row=1 expected=-128 actual=%0d", $signed(hybrid_y_flat[1*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[2*ACCW +: ACCW]) !== 15'sd384) begin
            $display("DIRECT_MISMATCH test=2 row=2 expected=384 actual=%0d", $signed(direct_y_flat[2*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[2*ACCW +: ACCW]) !== 15'sd256) begin
            $display("HYBRID_MISMATCH test=2 row=2 expected=256 actual=%0d", $signed(hybrid_y_flat[2*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[3*ACCW +: ACCW]) !== 15'sd1152) begin
            $display("DIRECT_MISMATCH test=2 row=3 expected=1152 actual=%0d", $signed(direct_y_flat[3*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[3*ACCW +: ACCW]) !== 15'sd1152) begin
            $display("HYBRID_MISMATCH test=2 row=3 expected=1152 actual=%0d", $signed(hybrid_y_flat[3*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[4*ACCW +: ACCW]) !== -15'sd384) begin
            $display("DIRECT_MISMATCH test=2 row=4 expected=-384 actual=%0d", $signed(direct_y_flat[4*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[4*ACCW +: ACCW]) !== -15'sd384) begin
            $display("HYBRID_MISMATCH test=2 row=4 expected=-384 actual=%0d", $signed(hybrid_y_flat[4*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[5*ACCW +: ACCW]) !== -15'sd1664) begin
            $display("DIRECT_MISMATCH test=2 row=5 expected=-1664 actual=%0d", $signed(direct_y_flat[5*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[5*ACCW +: ACCW]) !== -15'sd1664) begin
            $display("HYBRID_MISMATCH test=2 row=5 expected=-1664 actual=%0d", $signed(hybrid_y_flat[5*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[6*ACCW +: ACCW]) !== -15'sd1024) begin
            $display("DIRECT_MISMATCH test=2 row=6 expected=-1024 actual=%0d", $signed(direct_y_flat[6*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[6*ACCW +: ACCW]) !== -15'sd1024) begin
            $display("HYBRID_MISMATCH test=2 row=6 expected=-1024 actual=%0d", $signed(hybrid_y_flat[6*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[7*ACCW +: ACCW]) !== 15'sd128) begin
            $display("DIRECT_MISMATCH test=2 row=7 expected=128 actual=%0d", $signed(direct_y_flat[7*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[7*ACCW +: ACCW]) !== 15'sd0) begin
            $display("HYBRID_MISMATCH test=2 row=7 expected=0 actual=%0d", $signed(hybrid_y_flat[7*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[8*ACCW +: ACCW]) !== 15'sd256) begin
            $display("DIRECT_MISMATCH test=2 row=8 expected=256 actual=%0d", $signed(direct_y_flat[8*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[8*ACCW +: ACCW]) !== 15'sd0) begin
            $display("HYBRID_MISMATCH test=2 row=8 expected=0 actual=%0d", $signed(hybrid_y_flat[8*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[9*ACCW +: ACCW]) !== 15'sd640) begin
            $display("DIRECT_MISMATCH test=2 row=9 expected=640 actual=%0d", $signed(direct_y_flat[9*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[9*ACCW +: ACCW]) !== 15'sd640) begin
            $display("HYBRID_MISMATCH test=2 row=9 expected=640 actual=%0d", $signed(hybrid_y_flat[9*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[10*ACCW +: ACCW]) !== 15'sd0) begin
            $display("DIRECT_MISMATCH test=2 row=10 expected=0 actual=%0d", $signed(direct_y_flat[10*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[10*ACCW +: ACCW]) !== -15'sd768) begin
            $display("HYBRID_MISMATCH test=2 row=10 expected=-768 actual=%0d", $signed(hybrid_y_flat[10*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[11*ACCW +: ACCW]) !== 15'sd384) begin
            $display("DIRECT_MISMATCH test=2 row=11 expected=384 actual=%0d", $signed(direct_y_flat[11*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[11*ACCW +: ACCW]) !== 15'sd384) begin
            $display("HYBRID_MISMATCH test=2 row=11 expected=384 actual=%0d", $signed(hybrid_y_flat[11*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[12*ACCW +: ACCW]) !== 15'sd896) begin
            $display("DIRECT_MISMATCH test=2 row=12 expected=896 actual=%0d", $signed(direct_y_flat[12*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[12*ACCW +: ACCW]) !== 15'sd768) begin
            $display("HYBRID_MISMATCH test=2 row=12 expected=768 actual=%0d", $signed(hybrid_y_flat[12*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[13*ACCW +: ACCW]) !== 15'sd128) begin
            $display("DIRECT_MISMATCH test=2 row=13 expected=128 actual=%0d", $signed(direct_y_flat[13*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[13*ACCW +: ACCW]) !== -15'sd640) begin
            $display("HYBRID_MISMATCH test=2 row=13 expected=-640 actual=%0d", $signed(hybrid_y_flat[13*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[14*ACCW +: ACCW]) !== 15'sd512) begin
            $display("DIRECT_MISMATCH test=2 row=14 expected=512 actual=%0d", $signed(direct_y_flat[14*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[14*ACCW +: ACCW]) !== 15'sd256) begin
            $display("HYBRID_MISMATCH test=2 row=14 expected=256 actual=%0d", $signed(hybrid_y_flat[14*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[15*ACCW +: ACCW]) !== -15'sd256) begin
            $display("DIRECT_MISMATCH test=2 row=15 expected=-256 actual=%0d", $signed(direct_y_flat[15*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[15*ACCW +: ACCW]) !== -15'sd256) begin
            $display("HYBRID_MISMATCH test=2 row=15 expected=-256 actual=%0d", $signed(hybrid_y_flat[15*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
        end
        3: begin
          if ($signed(direct_y_flat[0*ACCW +: ACCW]) !== -15'sd380) begin
            $display("DIRECT_MISMATCH test=3 row=0 expected=-380 actual=%0d", $signed(direct_y_flat[0*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[0*ACCW +: ACCW]) !== -15'sd252) begin
            $display("HYBRID_MISMATCH test=3 row=0 expected=-252 actual=%0d", $signed(hybrid_y_flat[0*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[1*ACCW +: ACCW]) !== 15'sd0) begin
            $display("DIRECT_MISMATCH test=3 row=1 expected=0 actual=%0d", $signed(direct_y_flat[1*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[1*ACCW +: ACCW]) !== -15'sd128) begin
            $display("HYBRID_MISMATCH test=3 row=1 expected=-128 actual=%0d", $signed(hybrid_y_flat[1*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[2*ACCW +: ACCW]) !== -15'sd381) begin
            $display("DIRECT_MISMATCH test=3 row=2 expected=-381 actual=%0d", $signed(direct_y_flat[2*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[2*ACCW +: ACCW]) !== -15'sd509) begin
            $display("HYBRID_MISMATCH test=3 row=2 expected=-509 actual=%0d", $signed(hybrid_y_flat[2*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[3*ACCW +: ACCW]) !== 15'sd2172) begin
            $display("DIRECT_MISMATCH test=3 row=3 expected=2172 actual=%0d", $signed(direct_y_flat[3*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[3*ACCW +: ACCW]) !== 15'sd2172) begin
            $display("HYBRID_MISMATCH test=3 row=3 expected=2172 actual=%0d", $signed(hybrid_y_flat[3*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[4*ACCW +: ACCW]) !== -15'sd384) begin
            $display("DIRECT_MISMATCH test=3 row=4 expected=-384 actual=%0d", $signed(direct_y_flat[4*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[4*ACCW +: ACCW]) !== -15'sd384) begin
            $display("HYBRID_MISMATCH test=3 row=4 expected=-384 actual=%0d", $signed(hybrid_y_flat[4*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[5*ACCW +: ACCW]) !== 15'sd376) begin
            $display("DIRECT_MISMATCH test=3 row=5 expected=376 actual=%0d", $signed(direct_y_flat[5*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[5*ACCW +: ACCW]) !== 15'sd376) begin
            $display("HYBRID_MISMATCH test=3 row=5 expected=376 actual=%0d", $signed(hybrid_y_flat[5*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[6*ACCW +: ACCW]) !== -15'sd514) begin
            $display("DIRECT_MISMATCH test=3 row=6 expected=-514 actual=%0d", $signed(direct_y_flat[6*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[6*ACCW +: ACCW]) !== -15'sd514) begin
            $display("HYBRID_MISMATCH test=3 row=6 expected=-514 actual=%0d", $signed(hybrid_y_flat[6*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[7*ACCW +: ACCW]) !== -15'sd127) begin
            $display("DIRECT_MISMATCH test=3 row=7 expected=-127 actual=%0d", $signed(direct_y_flat[7*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[7*ACCW +: ACCW]) !== -15'sd255) begin
            $display("HYBRID_MISMATCH test=3 row=7 expected=-255 actual=%0d", $signed(hybrid_y_flat[7*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[8*ACCW +: ACCW]) !== 15'sd256) begin
            $display("DIRECT_MISMATCH test=3 row=8 expected=256 actual=%0d", $signed(direct_y_flat[8*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[8*ACCW +: ACCW]) !== 15'sd765) begin
            $display("HYBRID_MISMATCH test=3 row=8 expected=765 actual=%0d", $signed(hybrid_y_flat[8*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[9*ACCW +: ACCW]) !== 15'sd1405) begin
            $display("DIRECT_MISMATCH test=3 row=9 expected=1405 actual=%0d", $signed(direct_y_flat[9*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[9*ACCW +: ACCW]) !== 15'sd1405) begin
            $display("HYBRID_MISMATCH test=3 row=9 expected=1405 actual=%0d", $signed(hybrid_y_flat[9*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[10*ACCW +: ACCW]) !== 15'sd0) begin
            $display("DIRECT_MISMATCH test=3 row=10 expected=0 actual=%0d", $signed(direct_y_flat[10*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[10*ACCW +: ACCW]) !== 15'sd762) begin
            $display("HYBRID_MISMATCH test=3 row=10 expected=762 actual=%0d", $signed(hybrid_y_flat[10*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[11*ACCW +: ACCW]) !== 15'sd1404) begin
            $display("DIRECT_MISMATCH test=3 row=11 expected=1404 actual=%0d", $signed(direct_y_flat[11*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[11*ACCW +: ACCW]) !== 15'sd1404) begin
            $display("HYBRID_MISMATCH test=3 row=11 expected=1404 actual=%0d", $signed(hybrid_y_flat[11*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[12*ACCW +: ACCW]) !== 15'sd641) begin
            $display("DIRECT_MISMATCH test=3 row=12 expected=641 actual=%0d", $signed(direct_y_flat[12*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[12*ACCW +: ACCW]) !== 15'sd768) begin
            $display("HYBRID_MISMATCH test=3 row=12 expected=768 actual=%0d", $signed(hybrid_y_flat[12*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[13*ACCW +: ACCW]) !== 15'sd128) begin
            $display("DIRECT_MISMATCH test=3 row=13 expected=128 actual=%0d", $signed(direct_y_flat[13*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[13*ACCW +: ACCW]) !== 15'sd890) begin
            $display("HYBRID_MISMATCH test=3 row=13 expected=890 actual=%0d", $signed(hybrid_y_flat[13*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[14*ACCW +: ACCW]) !== 15'sd2) begin
            $display("DIRECT_MISMATCH test=3 row=14 expected=2 actual=%0d", $signed(direct_y_flat[14*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[14*ACCW +: ACCW]) !== -15'sd254) begin
            $display("HYBRID_MISMATCH test=3 row=14 expected=-254 actual=%0d", $signed(hybrid_y_flat[14*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[15*ACCW +: ACCW]) !== 15'sd254) begin
            $display("DIRECT_MISMATCH test=3 row=15 expected=254 actual=%0d", $signed(direct_y_flat[15*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[15*ACCW +: ACCW]) !== 15'sd254) begin
            $display("HYBRID_MISMATCH test=3 row=15 expected=254 actual=%0d", $signed(hybrid_y_flat[15*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
        end
        4: begin
          if ($signed(direct_y_flat[0*ACCW +: ACCW]) !== -15'sd381) begin
            $display("DIRECT_MISMATCH test=4 row=0 expected=-381 actual=%0d", $signed(direct_y_flat[0*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[0*ACCW +: ACCW]) !== -15'sd381) begin
            $display("HYBRID_MISMATCH test=4 row=0 expected=-381 actual=%0d", $signed(hybrid_y_flat[0*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[1*ACCW +: ACCW]) !== 15'sd127) begin
            $display("DIRECT_MISMATCH test=4 row=1 expected=127 actual=%0d", $signed(direct_y_flat[1*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[1*ACCW +: ACCW]) !== 15'sd127) begin
            $display("HYBRID_MISMATCH test=4 row=1 expected=127 actual=%0d", $signed(hybrid_y_flat[1*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[2*ACCW +: ACCW]) !== 15'sd254) begin
            $display("DIRECT_MISMATCH test=4 row=2 expected=254 actual=%0d", $signed(direct_y_flat[2*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[2*ACCW +: ACCW]) !== 15'sd254) begin
            $display("HYBRID_MISMATCH test=4 row=2 expected=254 actual=%0d", $signed(hybrid_y_flat[2*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[3*ACCW +: ACCW]) !== 15'sd127) begin
            $display("DIRECT_MISMATCH test=4 row=3 expected=127 actual=%0d", $signed(direct_y_flat[3*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[3*ACCW +: ACCW]) !== 15'sd127) begin
            $display("HYBRID_MISMATCH test=4 row=3 expected=127 actual=%0d", $signed(hybrid_y_flat[3*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[4*ACCW +: ACCW]) !== -15'sd127) begin
            $display("DIRECT_MISMATCH test=4 row=4 expected=-127 actual=%0d", $signed(direct_y_flat[4*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[4*ACCW +: ACCW]) !== -15'sd127) begin
            $display("HYBRID_MISMATCH test=4 row=4 expected=-127 actual=%0d", $signed(hybrid_y_flat[4*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[5*ACCW +: ACCW]) !== 15'sd0) begin
            $display("DIRECT_MISMATCH test=4 row=5 expected=0 actual=%0d", $signed(direct_y_flat[5*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[5*ACCW +: ACCW]) !== 15'sd0) begin
            $display("HYBRID_MISMATCH test=4 row=5 expected=0 actual=%0d", $signed(hybrid_y_flat[5*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[6*ACCW +: ACCW]) !== 15'sd635) begin
            $display("DIRECT_MISMATCH test=4 row=6 expected=635 actual=%0d", $signed(direct_y_flat[6*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[6*ACCW +: ACCW]) !== 15'sd635) begin
            $display("HYBRID_MISMATCH test=4 row=6 expected=635 actual=%0d", $signed(hybrid_y_flat[6*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[7*ACCW +: ACCW]) !== -15'sd381) begin
            $display("DIRECT_MISMATCH test=4 row=7 expected=-381 actual=%0d", $signed(direct_y_flat[7*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[7*ACCW +: ACCW]) !== -15'sd381) begin
            $display("HYBRID_MISMATCH test=4 row=7 expected=-381 actual=%0d", $signed(hybrid_y_flat[7*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[8*ACCW +: ACCW]) !== -15'sd254) begin
            $display("DIRECT_MISMATCH test=4 row=8 expected=-254 actual=%0d", $signed(direct_y_flat[8*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[8*ACCW +: ACCW]) !== -15'sd254) begin
            $display("HYBRID_MISMATCH test=4 row=8 expected=-254 actual=%0d", $signed(hybrid_y_flat[8*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[9*ACCW +: ACCW]) !== -15'sd127) begin
            $display("DIRECT_MISMATCH test=4 row=9 expected=-127 actual=%0d", $signed(direct_y_flat[9*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[9*ACCW +: ACCW]) !== -15'sd127) begin
            $display("HYBRID_MISMATCH test=4 row=9 expected=-127 actual=%0d", $signed(hybrid_y_flat[9*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[10*ACCW +: ACCW]) !== 15'sd0) begin
            $display("DIRECT_MISMATCH test=4 row=10 expected=0 actual=%0d", $signed(direct_y_flat[10*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[10*ACCW +: ACCW]) !== 15'sd0) begin
            $display("HYBRID_MISMATCH test=4 row=10 expected=0 actual=%0d", $signed(hybrid_y_flat[10*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[11*ACCW +: ACCW]) !== 15'sd254) begin
            $display("DIRECT_MISMATCH test=4 row=11 expected=254 actual=%0d", $signed(direct_y_flat[11*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[11*ACCW +: ACCW]) !== 15'sd254) begin
            $display("HYBRID_MISMATCH test=4 row=11 expected=254 actual=%0d", $signed(hybrid_y_flat[11*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[12*ACCW +: ACCW]) !== -15'sd254) begin
            $display("DIRECT_MISMATCH test=4 row=12 expected=-254 actual=%0d", $signed(direct_y_flat[12*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[12*ACCW +: ACCW]) !== -15'sd254) begin
            $display("HYBRID_MISMATCH test=4 row=12 expected=-254 actual=%0d", $signed(hybrid_y_flat[12*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[13*ACCW +: ACCW]) !== 15'sd0) begin
            $display("DIRECT_MISMATCH test=4 row=13 expected=0 actual=%0d", $signed(direct_y_flat[13*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[13*ACCW +: ACCW]) !== 15'sd0) begin
            $display("HYBRID_MISMATCH test=4 row=13 expected=0 actual=%0d", $signed(hybrid_y_flat[13*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[14*ACCW +: ACCW]) !== -15'sd381) begin
            $display("DIRECT_MISMATCH test=4 row=14 expected=-381 actual=%0d", $signed(direct_y_flat[14*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[14*ACCW +: ACCW]) !== -15'sd381) begin
            $display("HYBRID_MISMATCH test=4 row=14 expected=-381 actual=%0d", $signed(hybrid_y_flat[14*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[15*ACCW +: ACCW]) !== -15'sd254) begin
            $display("DIRECT_MISMATCH test=4 row=15 expected=-254 actual=%0d", $signed(direct_y_flat[15*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[15*ACCW +: ACCW]) !== -15'sd254) begin
            $display("HYBRID_MISMATCH test=4 row=15 expected=-254 actual=%0d", $signed(hybrid_y_flat[15*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
        end
        5: begin
          if ($signed(direct_y_flat[0*ACCW +: ACCW]) !== 15'sd60) begin
            $display("DIRECT_MISMATCH test=5 row=0 expected=60 actual=%0d", $signed(direct_y_flat[0*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[0*ACCW +: ACCW]) !== 15'sd82) begin
            $display("HYBRID_MISMATCH test=5 row=0 expected=82 actual=%0d", $signed(hybrid_y_flat[0*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[1*ACCW +: ACCW]) !== -15'sd145) begin
            $display("DIRECT_MISMATCH test=5 row=1 expected=-145 actual=%0d", $signed(direct_y_flat[1*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[1*ACCW +: ACCW]) !== -15'sd264) begin
            $display("HYBRID_MISMATCH test=5 row=1 expected=-264 actual=%0d", $signed(hybrid_y_flat[1*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[2*ACCW +: ACCW]) !== -15'sd900) begin
            $display("DIRECT_MISMATCH test=5 row=2 expected=-900 actual=%0d", $signed(direct_y_flat[2*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[2*ACCW +: ACCW]) !== -15'sd1019) begin
            $display("HYBRID_MISMATCH test=5 row=2 expected=-1019 actual=%0d", $signed(hybrid_y_flat[2*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[3*ACCW +: ACCW]) !== -15'sd675) begin
            $display("DIRECT_MISMATCH test=5 row=3 expected=-675 actual=%0d", $signed(direct_y_flat[3*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[3*ACCW +: ACCW]) !== -15'sd675) begin
            $display("HYBRID_MISMATCH test=5 row=3 expected=-675 actual=%0d", $signed(hybrid_y_flat[3*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[4*ACCW +: ACCW]) !== -15'sd434) begin
            $display("DIRECT_MISMATCH test=5 row=4 expected=-434 actual=%0d", $signed(direct_y_flat[4*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[4*ACCW +: ACCW]) !== -15'sd434) begin
            $display("HYBRID_MISMATCH test=5 row=4 expected=-434 actual=%0d", $signed(hybrid_y_flat[4*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[5*ACCW +: ACCW]) !== 15'sd404) begin
            $display("DIRECT_MISMATCH test=5 row=5 expected=404 actual=%0d", $signed(direct_y_flat[5*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[5*ACCW +: ACCW]) !== 15'sd404) begin
            $display("HYBRID_MISMATCH test=5 row=5 expected=404 actual=%0d", $signed(hybrid_y_flat[5*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[6*ACCW +: ACCW]) !== -15'sd464) begin
            $display("DIRECT_MISMATCH test=5 row=6 expected=-464 actual=%0d", $signed(direct_y_flat[6*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[6*ACCW +: ACCW]) !== -15'sd464) begin
            $display("HYBRID_MISMATCH test=5 row=6 expected=-464 actual=%0d", $signed(hybrid_y_flat[6*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[7*ACCW +: ACCW]) !== 15'sd112) begin
            $display("DIRECT_MISMATCH test=5 row=7 expected=112 actual=%0d", $signed(direct_y_flat[7*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[7*ACCW +: ACCW]) !== 15'sd34) begin
            $display("HYBRID_MISMATCH test=5 row=7 expected=34 actual=%0d", $signed(hybrid_y_flat[7*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[8*ACCW +: ACCW]) !== -15'sd94) begin
            $display("DIRECT_MISMATCH test=5 row=8 expected=-94 actual=%0d", $signed(direct_y_flat[8*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[8*ACCW +: ACCW]) !== -15'sd12) begin
            $display("HYBRID_MISMATCH test=5 row=8 expected=-12 actual=%0d", $signed(hybrid_y_flat[8*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[9*ACCW +: ACCW]) !== 15'sd1468) begin
            $display("DIRECT_MISMATCH test=5 row=9 expected=1468 actual=%0d", $signed(direct_y_flat[9*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[9*ACCW +: ACCW]) !== 15'sd1468) begin
            $display("HYBRID_MISMATCH test=5 row=9 expected=1468 actual=%0d", $signed(hybrid_y_flat[9*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[10*ACCW +: ACCW]) !== 15'sd0) begin
            $display("DIRECT_MISMATCH test=5 row=10 expected=0 actual=%0d", $signed(direct_y_flat[10*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[10*ACCW +: ACCW]) !== 15'sd142) begin
            $display("HYBRID_MISMATCH test=5 row=10 expected=142 actual=%0d", $signed(hybrid_y_flat[10*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[11*ACCW +: ACCW]) !== -15'sd457) begin
            $display("DIRECT_MISMATCH test=5 row=11 expected=-457 actual=%0d", $signed(direct_y_flat[11*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[11*ACCW +: ACCW]) !== -15'sd457) begin
            $display("HYBRID_MISMATCH test=5 row=11 expected=-457 actual=%0d", $signed(hybrid_y_flat[11*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[12*ACCW +: ACCW]) !== -15'sd115) begin
            $display("DIRECT_MISMATCH test=5 row=12 expected=-115 actual=%0d", $signed(direct_y_flat[12*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[12*ACCW +: ACCW]) !== -15'sd13) begin
            $display("HYBRID_MISMATCH test=5 row=12 expected=-13 actual=%0d", $signed(hybrid_y_flat[12*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[13*ACCW +: ACCW]) !== 15'sd34) begin
            $display("DIRECT_MISMATCH test=5 row=13 expected=34 actual=%0d", $signed(direct_y_flat[13*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[13*ACCW +: ACCW]) !== 15'sd176) begin
            $display("HYBRID_MISMATCH test=5 row=13 expected=176 actual=%0d", $signed(hybrid_y_flat[13*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[14*ACCW +: ACCW]) !== 15'sd356) begin
            $display("DIRECT_MISMATCH test=5 row=14 expected=356 actual=%0d", $signed(direct_y_flat[14*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[14*ACCW +: ACCW]) !== 15'sd177) begin
            $display("HYBRID_MISMATCH test=5 row=14 expected=177 actual=%0d", $signed(hybrid_y_flat[14*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[15*ACCW +: ACCW]) !== -15'sd427) begin
            $display("DIRECT_MISMATCH test=5 row=15 expected=-427 actual=%0d", $signed(direct_y_flat[15*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[15*ACCW +: ACCW]) !== -15'sd427) begin
            $display("HYBRID_MISMATCH test=5 row=15 expected=-427 actual=%0d", $signed(hybrid_y_flat[15*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
        end
        6: begin
          if ($signed(direct_y_flat[0*ACCW +: ACCW]) !== 15'sd24) begin
            $display("DIRECT_MISMATCH test=6 row=0 expected=24 actual=%0d", $signed(direct_y_flat[0*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[0*ACCW +: ACCW]) !== -15'sd50) begin
            $display("HYBRID_MISMATCH test=6 row=0 expected=-50 actual=%0d", $signed(hybrid_y_flat[0*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[1*ACCW +: ACCW]) !== 15'sd307) begin
            $display("DIRECT_MISMATCH test=6 row=1 expected=307 actual=%0d", $signed(direct_y_flat[1*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[1*ACCW +: ACCW]) !== 15'sd385) begin
            $display("HYBRID_MISMATCH test=6 row=1 expected=385 actual=%0d", $signed(hybrid_y_flat[1*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[2*ACCW +: ACCW]) !== -15'sd17) begin
            $display("DIRECT_MISMATCH test=6 row=2 expected=-17 actual=%0d", $signed(direct_y_flat[2*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[2*ACCW +: ACCW]) !== 15'sd61) begin
            $display("HYBRID_MISMATCH test=6 row=2 expected=61 actual=%0d", $signed(hybrid_y_flat[2*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[3*ACCW +: ACCW]) !== -15'sd122) begin
            $display("DIRECT_MISMATCH test=6 row=3 expected=-122 actual=%0d", $signed(direct_y_flat[3*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[3*ACCW +: ACCW]) !== -15'sd122) begin
            $display("HYBRID_MISMATCH test=6 row=3 expected=-122 actual=%0d", $signed(hybrid_y_flat[3*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[4*ACCW +: ACCW]) !== -15'sd569) begin
            $display("DIRECT_MISMATCH test=6 row=4 expected=-569 actual=%0d", $signed(direct_y_flat[4*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[4*ACCW +: ACCW]) !== -15'sd569) begin
            $display("HYBRID_MISMATCH test=6 row=4 expected=-569 actual=%0d", $signed(hybrid_y_flat[4*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[5*ACCW +: ACCW]) !== -15'sd40) begin
            $display("DIRECT_MISMATCH test=6 row=5 expected=-40 actual=%0d", $signed(direct_y_flat[5*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[5*ACCW +: ACCW]) !== -15'sd40) begin
            $display("HYBRID_MISMATCH test=6 row=5 expected=-40 actual=%0d", $signed(hybrid_y_flat[5*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[6*ACCW +: ACCW]) !== 15'sd1763) begin
            $display("DIRECT_MISMATCH test=6 row=6 expected=1763 actual=%0d", $signed(direct_y_flat[6*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[6*ACCW +: ACCW]) !== 15'sd1763) begin
            $display("HYBRID_MISMATCH test=6 row=6 expected=1763 actual=%0d", $signed(hybrid_y_flat[6*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[7*ACCW +: ACCW]) !== -15'sd890) begin
            $display("DIRECT_MISMATCH test=6 row=7 expected=-890 actual=%0d", $signed(direct_y_flat[7*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[7*ACCW +: ACCW]) !== -15'sd974) begin
            $display("HYBRID_MISMATCH test=6 row=7 expected=-974 actual=%0d", $signed(hybrid_y_flat[7*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[8*ACCW +: ACCW]) !== 15'sd190) begin
            $display("DIRECT_MISMATCH test=6 row=8 expected=190 actual=%0d", $signed(direct_y_flat[8*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[8*ACCW +: ACCW]) !== 15'sd150) begin
            $display("HYBRID_MISMATCH test=6 row=8 expected=150 actual=%0d", $signed(hybrid_y_flat[8*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[9*ACCW +: ACCW]) !== -15'sd340) begin
            $display("DIRECT_MISMATCH test=6 row=9 expected=-340 actual=%0d", $signed(direct_y_flat[9*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[9*ACCW +: ACCW]) !== -15'sd340) begin
            $display("HYBRID_MISMATCH test=6 row=9 expected=-340 actual=%0d", $signed(hybrid_y_flat[9*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[10*ACCW +: ACCW]) !== 15'sd0) begin
            $display("DIRECT_MISMATCH test=6 row=10 expected=0 actual=%0d", $signed(direct_y_flat[10*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[10*ACCW +: ACCW]) !== -15'sd39) begin
            $display("HYBRID_MISMATCH test=6 row=10 expected=-39 actual=%0d", $signed(hybrid_y_flat[10*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[11*ACCW +: ACCW]) !== 15'sd141) begin
            $display("DIRECT_MISMATCH test=6 row=11 expected=141 actual=%0d", $signed(direct_y_flat[11*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[11*ACCW +: ACCW]) !== 15'sd141) begin
            $display("HYBRID_MISMATCH test=6 row=11 expected=141 actual=%0d", $signed(hybrid_y_flat[11*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[12*ACCW +: ACCW]) !== -15'sd592) begin
            $display("DIRECT_MISMATCH test=6 row=12 expected=-592 actual=%0d", $signed(direct_y_flat[12*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[12*ACCW +: ACCW]) !== -15'sd668) begin
            $display("HYBRID_MISMATCH test=6 row=12 expected=-668 actual=%0d", $signed(hybrid_y_flat[12*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[13*ACCW +: ACCW]) !== 15'sd50) begin
            $display("DIRECT_MISMATCH test=6 row=13 expected=50 actual=%0d", $signed(direct_y_flat[13*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[13*ACCW +: ACCW]) !== 15'sd11) begin
            $display("HYBRID_MISMATCH test=6 row=13 expected=11 actual=%0d", $signed(hybrid_y_flat[13*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[14*ACCW +: ACCW]) !== -15'sd82) begin
            $display("DIRECT_MISMATCH test=6 row=14 expected=-82 actual=%0d", $signed(direct_y_flat[14*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[14*ACCW +: ACCW]) !== -15'sd85) begin
            $display("HYBRID_MISMATCH test=6 row=14 expected=-85 actual=%0d", $signed(hybrid_y_flat[14*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[15*ACCW +: ACCW]) !== -15'sd530) begin
            $display("DIRECT_MISMATCH test=6 row=15 expected=-530 actual=%0d", $signed(direct_y_flat[15*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[15*ACCW +: ACCW]) !== -15'sd530) begin
            $display("HYBRID_MISMATCH test=6 row=15 expected=-530 actual=%0d", $signed(hybrid_y_flat[15*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
        end
        7: begin
          if ($signed(direct_y_flat[0*ACCW +: ACCW]) !== -15'sd635) begin
            $display("DIRECT_MISMATCH test=7 row=0 expected=-635 actual=%0d", $signed(direct_y_flat[0*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[0*ACCW +: ACCW]) !== -15'sd604) begin
            $display("HYBRID_MISMATCH test=7 row=0 expected=-604 actual=%0d", $signed(hybrid_y_flat[0*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[1*ACCW +: ACCW]) !== -15'sd151) begin
            $display("DIRECT_MISMATCH test=7 row=1 expected=-151 actual=%0d", $signed(direct_y_flat[1*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[1*ACCW +: ACCW]) !== -15'sd87) begin
            $display("HYBRID_MISMATCH test=7 row=1 expected=-87 actual=%0d", $signed(hybrid_y_flat[1*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[2*ACCW +: ACCW]) !== -15'sd165) begin
            $display("DIRECT_MISMATCH test=7 row=2 expected=-165 actual=%0d", $signed(direct_y_flat[2*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[2*ACCW +: ACCW]) !== -15'sd101) begin
            $display("HYBRID_MISMATCH test=7 row=2 expected=-101 actual=%0d", $signed(hybrid_y_flat[2*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[3*ACCW +: ACCW]) !== 15'sd3) begin
            $display("DIRECT_MISMATCH test=7 row=3 expected=3 actual=%0d", $signed(direct_y_flat[3*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[3*ACCW +: ACCW]) !== 15'sd3) begin
            $display("HYBRID_MISMATCH test=7 row=3 expected=3 actual=%0d", $signed(hybrid_y_flat[3*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[4*ACCW +: ACCW]) !== 15'sd188) begin
            $display("DIRECT_MISMATCH test=7 row=4 expected=188 actual=%0d", $signed(direct_y_flat[4*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[4*ACCW +: ACCW]) !== 15'sd188) begin
            $display("HYBRID_MISMATCH test=7 row=4 expected=188 actual=%0d", $signed(hybrid_y_flat[4*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[5*ACCW +: ACCW]) !== -15'sd288) begin
            $display("DIRECT_MISMATCH test=7 row=5 expected=-288 actual=%0d", $signed(direct_y_flat[5*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[5*ACCW +: ACCW]) !== -15'sd288) begin
            $display("HYBRID_MISMATCH test=7 row=5 expected=-288 actual=%0d", $signed(hybrid_y_flat[5*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[6*ACCW +: ACCW]) !== 15'sd7) begin
            $display("DIRECT_MISMATCH test=7 row=6 expected=7 actual=%0d", $signed(direct_y_flat[6*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[6*ACCW +: ACCW]) !== 15'sd7) begin
            $display("HYBRID_MISMATCH test=7 row=6 expected=7 actual=%0d", $signed(hybrid_y_flat[6*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[7*ACCW +: ACCW]) !== 15'sd694) begin
            $display("DIRECT_MISMATCH test=7 row=7 expected=694 actual=%0d", $signed(direct_y_flat[7*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[7*ACCW +: ACCW]) !== 15'sd745) begin
            $display("HYBRID_MISMATCH test=7 row=7 expected=745 actual=%0d", $signed(hybrid_y_flat[7*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[8*ACCW +: ACCW]) !== 15'sd235) begin
            $display("DIRECT_MISMATCH test=7 row=8 expected=235 actual=%0d", $signed(direct_y_flat[8*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[8*ACCW +: ACCW]) !== 15'sd346) begin
            $display("HYBRID_MISMATCH test=7 row=8 expected=346 actual=%0d", $signed(hybrid_y_flat[8*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[9*ACCW +: ACCW]) !== 15'sd1188) begin
            $display("DIRECT_MISMATCH test=7 row=9 expected=1188 actual=%0d", $signed(direct_y_flat[9*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[9*ACCW +: ACCW]) !== 15'sd1188) begin
            $display("HYBRID_MISMATCH test=7 row=9 expected=1188 actual=%0d", $signed(hybrid_y_flat[9*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[10*ACCW +: ACCW]) !== 15'sd0) begin
            $display("DIRECT_MISMATCH test=7 row=10 expected=0 actual=%0d", $signed(direct_y_flat[10*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[10*ACCW +: ACCW]) !== 15'sd197) begin
            $display("HYBRID_MISMATCH test=7 row=10 expected=197 actual=%0d", $signed(hybrid_y_flat[10*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[11*ACCW +: ACCW]) !== 15'sd1398) begin
            $display("DIRECT_MISMATCH test=7 row=11 expected=1398 actual=%0d", $signed(direct_y_flat[11*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[11*ACCW +: ACCW]) !== 15'sd1398) begin
            $display("HYBRID_MISMATCH test=7 row=11 expected=1398 actual=%0d", $signed(hybrid_y_flat[11*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[12*ACCW +: ACCW]) !== 15'sd954) begin
            $display("DIRECT_MISMATCH test=7 row=12 expected=954 actual=%0d", $signed(direct_y_flat[12*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[12*ACCW +: ACCW]) !== 15'sd849) begin
            $display("HYBRID_MISMATCH test=7 row=12 expected=849 actual=%0d", $signed(hybrid_y_flat[12*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[13*ACCW +: ACCW]) !== 15'sd37) begin
            $display("DIRECT_MISMATCH test=7 row=13 expected=37 actual=%0d", $signed(direct_y_flat[13*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[13*ACCW +: ACCW]) !== 15'sd234) begin
            $display("HYBRID_MISMATCH test=7 row=13 expected=234 actual=%0d", $signed(hybrid_y_flat[13*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[14*ACCW +: ACCW]) !== 15'sd407) begin
            $display("DIRECT_MISMATCH test=7 row=14 expected=407 actual=%0d", $signed(direct_y_flat[14*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[14*ACCW +: ACCW]) !== 15'sd223) begin
            $display("HYBRID_MISMATCH test=7 row=14 expected=223 actual=%0d", $signed(hybrid_y_flat[14*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[15*ACCW +: ACCW]) !== 15'sd364) begin
            $display("DIRECT_MISMATCH test=7 row=15 expected=364 actual=%0d", $signed(direct_y_flat[15*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[15*ACCW +: ACCW]) !== 15'sd364) begin
            $display("HYBRID_MISMATCH test=7 row=15 expected=364 actual=%0d", $signed(hybrid_y_flat[15*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
        end
        8: begin
          if ($signed(direct_y_flat[0*ACCW +: ACCW]) !== 15'sd711) begin
            $display("DIRECT_MISMATCH test=8 row=0 expected=711 actual=%0d", $signed(direct_y_flat[0*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[0*ACCW +: ACCW]) !== 15'sd588) begin
            $display("HYBRID_MISMATCH test=8 row=0 expected=588 actual=%0d", $signed(hybrid_y_flat[0*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[1*ACCW +: ACCW]) !== -15'sd131) begin
            $display("DIRECT_MISMATCH test=8 row=1 expected=-131 actual=%0d", $signed(direct_y_flat[1*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[1*ACCW +: ACCW]) !== -15'sd100) begin
            $display("HYBRID_MISMATCH test=8 row=1 expected=-100 actual=%0d", $signed(hybrid_y_flat[1*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[2*ACCW +: ACCW]) !== -15'sd26) begin
            $display("DIRECT_MISMATCH test=8 row=2 expected=-26 actual=%0d", $signed(direct_y_flat[2*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[2*ACCW +: ACCW]) !== 15'sd5) begin
            $display("HYBRID_MISMATCH test=8 row=2 expected=5 actual=%0d", $signed(hybrid_y_flat[2*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[3*ACCW +: ACCW]) !== -15'sd51) begin
            $display("DIRECT_MISMATCH test=8 row=3 expected=-51 actual=%0d", $signed(direct_y_flat[3*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[3*ACCW +: ACCW]) !== -15'sd51) begin
            $display("HYBRID_MISMATCH test=8 row=3 expected=-51 actual=%0d", $signed(hybrid_y_flat[3*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[4*ACCW +: ACCW]) !== -15'sd111) begin
            $display("DIRECT_MISMATCH test=8 row=4 expected=-111 actual=%0d", $signed(direct_y_flat[4*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[4*ACCW +: ACCW]) !== -15'sd111) begin
            $display("HYBRID_MISMATCH test=8 row=4 expected=-111 actual=%0d", $signed(hybrid_y_flat[4*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[5*ACCW +: ACCW]) !== -15'sd786) begin
            $display("DIRECT_MISMATCH test=8 row=5 expected=-786 actual=%0d", $signed(direct_y_flat[5*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[5*ACCW +: ACCW]) !== -15'sd786) begin
            $display("HYBRID_MISMATCH test=8 row=5 expected=-786 actual=%0d", $signed(hybrid_y_flat[5*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[6*ACCW +: ACCW]) !== 15'sd701) begin
            $display("DIRECT_MISMATCH test=8 row=6 expected=701 actual=%0d", $signed(direct_y_flat[6*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[6*ACCW +: ACCW]) !== 15'sd701) begin
            $display("HYBRID_MISMATCH test=8 row=6 expected=701 actual=%0d", $signed(hybrid_y_flat[6*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[7*ACCW +: ACCW]) !== 15'sd227) begin
            $display("DIRECT_MISMATCH test=8 row=7 expected=227 actual=%0d", $signed(direct_y_flat[7*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[7*ACCW +: ACCW]) !== 15'sd130) begin
            $display("HYBRID_MISMATCH test=8 row=7 expected=130 actual=%0d", $signed(hybrid_y_flat[7*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[8*ACCW +: ACCW]) !== 15'sd204) begin
            $display("DIRECT_MISMATCH test=8 row=8 expected=204 actual=%0d", $signed(direct_y_flat[8*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[8*ACCW +: ACCW]) !== 15'sd242) begin
            $display("HYBRID_MISMATCH test=8 row=8 expected=242 actual=%0d", $signed(hybrid_y_flat[8*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[9*ACCW +: ACCW]) !== 15'sd221) begin
            $display("DIRECT_MISMATCH test=8 row=9 expected=221 actual=%0d", $signed(direct_y_flat[9*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[9*ACCW +: ACCW]) !== 15'sd221) begin
            $display("HYBRID_MISMATCH test=8 row=9 expected=221 actual=%0d", $signed(hybrid_y_flat[9*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[10*ACCW +: ACCW]) !== 15'sd0) begin
            $display("DIRECT_MISMATCH test=8 row=10 expected=0 actual=%0d", $signed(direct_y_flat[10*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[10*ACCW +: ACCW]) !== 15'sd156) begin
            $display("HYBRID_MISMATCH test=8 row=10 expected=156 actual=%0d", $signed(hybrid_y_flat[10*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[11*ACCW +: ACCW]) !== 15'sd583) begin
            $display("DIRECT_MISMATCH test=8 row=11 expected=583 actual=%0d", $signed(direct_y_flat[11*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[11*ACCW +: ACCW]) !== 15'sd583) begin
            $display("HYBRID_MISMATCH test=8 row=11 expected=583 actual=%0d", $signed(hybrid_y_flat[11*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[12*ACCW +: ACCW]) !== -15'sd112) begin
            $display("DIRECT_MISMATCH test=8 row=12 expected=-112 actual=%0d", $signed(direct_y_flat[12*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[12*ACCW +: ACCW]) !== -15'sd142) begin
            $display("HYBRID_MISMATCH test=8 row=12 expected=-142 actual=%0d", $signed(hybrid_y_flat[12*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[13*ACCW +: ACCW]) !== -15'sd77) begin
            $display("DIRECT_MISMATCH test=8 row=13 expected=-77 actual=%0d", $signed(direct_y_flat[13*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[13*ACCW +: ACCW]) !== 15'sd79) begin
            $display("HYBRID_MISMATCH test=8 row=13 expected=79 actual=%0d", $signed(hybrid_y_flat[13*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[14*ACCW +: ACCW]) !== 15'sd295) begin
            $display("DIRECT_MISMATCH test=8 row=14 expected=295 actual=%0d", $signed(direct_y_flat[14*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[14*ACCW +: ACCW]) !== 15'sd196) begin
            $display("HYBRID_MISMATCH test=8 row=14 expected=196 actual=%0d", $signed(hybrid_y_flat[14*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[15*ACCW +: ACCW]) !== 15'sd424) begin
            $display("DIRECT_MISMATCH test=8 row=15 expected=424 actual=%0d", $signed(direct_y_flat[15*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[15*ACCW +: ACCW]) !== 15'sd424) begin
            $display("HYBRID_MISMATCH test=8 row=15 expected=424 actual=%0d", $signed(hybrid_y_flat[15*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
        end
        9: begin
          if ($signed(direct_y_flat[0*ACCW +: ACCW]) !== -15'sd87) begin
            $display("DIRECT_MISMATCH test=9 row=0 expected=-87 actual=%0d", $signed(direct_y_flat[0*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[0*ACCW +: ACCW]) !== 15'sd39) begin
            $display("HYBRID_MISMATCH test=9 row=0 expected=39 actual=%0d", $signed(hybrid_y_flat[0*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[1*ACCW +: ACCW]) !== 15'sd376) begin
            $display("DIRECT_MISMATCH test=9 row=1 expected=376 actual=%0d", $signed(direct_y_flat[1*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[1*ACCW +: ACCW]) !== 15'sd249) begin
            $display("HYBRID_MISMATCH test=9 row=1 expected=249 actual=%0d", $signed(hybrid_y_flat[1*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[2*ACCW +: ACCW]) !== 15'sd560) begin
            $display("DIRECT_MISMATCH test=9 row=2 expected=560 actual=%0d", $signed(direct_y_flat[2*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[2*ACCW +: ACCW]) !== 15'sd433) begin
            $display("HYBRID_MISMATCH test=9 row=2 expected=433 actual=%0d", $signed(hybrid_y_flat[2*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[3*ACCW +: ACCW]) !== 15'sd472) begin
            $display("DIRECT_MISMATCH test=9 row=3 expected=472 actual=%0d", $signed(direct_y_flat[3*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[3*ACCW +: ACCW]) !== 15'sd472) begin
            $display("HYBRID_MISMATCH test=9 row=3 expected=472 actual=%0d", $signed(hybrid_y_flat[3*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[4*ACCW +: ACCW]) !== -15'sd571) begin
            $display("DIRECT_MISMATCH test=9 row=4 expected=-571 actual=%0d", $signed(direct_y_flat[4*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[4*ACCW +: ACCW]) !== -15'sd571) begin
            $display("HYBRID_MISMATCH test=9 row=4 expected=-571 actual=%0d", $signed(hybrid_y_flat[4*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[5*ACCW +: ACCW]) !== 15'sd164) begin
            $display("DIRECT_MISMATCH test=9 row=5 expected=164 actual=%0d", $signed(direct_y_flat[5*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[5*ACCW +: ACCW]) !== 15'sd164) begin
            $display("HYBRID_MISMATCH test=9 row=5 expected=164 actual=%0d", $signed(hybrid_y_flat[5*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[6*ACCW +: ACCW]) !== 15'sd141) begin
            $display("DIRECT_MISMATCH test=9 row=6 expected=141 actual=%0d", $signed(direct_y_flat[6*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[6*ACCW +: ACCW]) !== 15'sd141) begin
            $display("HYBRID_MISMATCH test=9 row=6 expected=141 actual=%0d", $signed(hybrid_y_flat[6*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[7*ACCW +: ACCW]) !== 15'sd42) begin
            $display("DIRECT_MISMATCH test=9 row=7 expected=42 actual=%0d", $signed(direct_y_flat[7*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[7*ACCW +: ACCW]) !== -15'sd13) begin
            $display("HYBRID_MISMATCH test=9 row=7 expected=-13 actual=%0d", $signed(hybrid_y_flat[7*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[8*ACCW +: ACCW]) !== -15'sd158) begin
            $display("DIRECT_MISMATCH test=9 row=8 expected=-158 actual=%0d", $signed(direct_y_flat[8*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[8*ACCW +: ACCW]) !== -15'sd68) begin
            $display("HYBRID_MISMATCH test=9 row=8 expected=-68 actual=%0d", $signed(hybrid_y_flat[8*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[9*ACCW +: ACCW]) !== -15'sd365) begin
            $display("DIRECT_MISMATCH test=9 row=9 expected=-365 actual=%0d", $signed(direct_y_flat[9*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[9*ACCW +: ACCW]) !== -15'sd365) begin
            $display("HYBRID_MISMATCH test=9 row=9 expected=-365 actual=%0d", $signed(hybrid_y_flat[9*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[10*ACCW +: ACCW]) !== 15'sd0) begin
            $display("DIRECT_MISMATCH test=9 row=10 expected=0 actual=%0d", $signed(direct_y_flat[10*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[10*ACCW +: ACCW]) !== 15'sd0) begin
            $display("HYBRID_MISMATCH test=9 row=10 expected=0 actual=%0d", $signed(hybrid_y_flat[10*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[11*ACCW +: ACCW]) !== -15'sd7) begin
            $display("DIRECT_MISMATCH test=9 row=11 expected=-7 actual=%0d", $signed(direct_y_flat[11*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[11*ACCW +: ACCW]) !== -15'sd7) begin
            $display("HYBRID_MISMATCH test=9 row=11 expected=-7 actual=%0d", $signed(hybrid_y_flat[11*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[12*ACCW +: ACCW]) !== -15'sd1106) begin
            $display("DIRECT_MISMATCH test=9 row=12 expected=-1106 actual=%0d", $signed(direct_y_flat[12*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[12*ACCW +: ACCW]) !== -15'sd1149) begin
            $display("HYBRID_MISMATCH test=9 row=12 expected=-1149 actual=%0d", $signed(hybrid_y_flat[12*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[13*ACCW +: ACCW]) !== -15'sd43) begin
            $display("DIRECT_MISMATCH test=9 row=13 expected=-43 actual=%0d", $signed(direct_y_flat[13*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[13*ACCW +: ACCW]) !== -15'sd43) begin
            $display("HYBRID_MISMATCH test=9 row=13 expected=-43 actual=%0d", $signed(hybrid_y_flat[13*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[14*ACCW +: ACCW]) !== -15'sd370) begin
            $display("DIRECT_MISMATCH test=9 row=14 expected=-370 actual=%0d", $signed(direct_y_flat[14*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[14*ACCW +: ACCW]) !== -15'sd478) begin
            $display("HYBRID_MISMATCH test=9 row=14 expected=-478 actual=%0d", $signed(hybrid_y_flat[14*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[15*ACCW +: ACCW]) !== -15'sd498) begin
            $display("DIRECT_MISMATCH test=9 row=15 expected=-498 actual=%0d", $signed(direct_y_flat[15*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[15*ACCW +: ACCW]) !== -15'sd498) begin
            $display("HYBRID_MISMATCH test=9 row=15 expected=-498 actual=%0d", $signed(hybrid_y_flat[15*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
        end
        10: begin
          if ($signed(direct_y_flat[0*ACCW +: ACCW]) !== -15'sd840) begin
            $display("DIRECT_MISMATCH test=10 row=0 expected=-840 actual=%0d", $signed(direct_y_flat[0*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[0*ACCW +: ACCW]) !== -15'sd961) begin
            $display("HYBRID_MISMATCH test=10 row=0 expected=-961 actual=%0d", $signed(hybrid_y_flat[0*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[1*ACCW +: ACCW]) !== -15'sd506) begin
            $display("DIRECT_MISMATCH test=10 row=1 expected=-506 actual=%0d", $signed(direct_y_flat[1*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[1*ACCW +: ACCW]) !== -15'sd401) begin
            $display("HYBRID_MISMATCH test=10 row=1 expected=-401 actual=%0d", $signed(hybrid_y_flat[1*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[2*ACCW +: ACCW]) !== -15'sd113) begin
            $display("DIRECT_MISMATCH test=10 row=2 expected=-113 actual=%0d", $signed(direct_y_flat[2*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[2*ACCW +: ACCW]) !== -15'sd8) begin
            $display("HYBRID_MISMATCH test=10 row=2 expected=-8 actual=%0d", $signed(hybrid_y_flat[2*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[3*ACCW +: ACCW]) !== 15'sd58) begin
            $display("DIRECT_MISMATCH test=10 row=3 expected=58 actual=%0d", $signed(direct_y_flat[3*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[3*ACCW +: ACCW]) !== 15'sd58) begin
            $display("HYBRID_MISMATCH test=10 row=3 expected=58 actual=%0d", $signed(hybrid_y_flat[3*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[4*ACCW +: ACCW]) !== 15'sd363) begin
            $display("DIRECT_MISMATCH test=10 row=4 expected=363 actual=%0d", $signed(direct_y_flat[4*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[4*ACCW +: ACCW]) !== 15'sd363) begin
            $display("HYBRID_MISMATCH test=10 row=4 expected=363 actual=%0d", $signed(hybrid_y_flat[4*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[5*ACCW +: ACCW]) !== 15'sd811) begin
            $display("DIRECT_MISMATCH test=10 row=5 expected=811 actual=%0d", $signed(direct_y_flat[5*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[5*ACCW +: ACCW]) !== 15'sd811) begin
            $display("HYBRID_MISMATCH test=10 row=5 expected=811 actual=%0d", $signed(hybrid_y_flat[5*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[6*ACCW +: ACCW]) !== 15'sd259) begin
            $display("DIRECT_MISMATCH test=10 row=6 expected=259 actual=%0d", $signed(direct_y_flat[6*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[6*ACCW +: ACCW]) !== 15'sd259) begin
            $display("HYBRID_MISMATCH test=10 row=6 expected=259 actual=%0d", $signed(hybrid_y_flat[6*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[7*ACCW +: ACCW]) !== 15'sd496) begin
            $display("DIRECT_MISMATCH test=10 row=7 expected=496 actual=%0d", $signed(direct_y_flat[7*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[7*ACCW +: ACCW]) !== 15'sd610) begin
            $display("HYBRID_MISMATCH test=10 row=7 expected=610 actual=%0d", $signed(hybrid_y_flat[7*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[8*ACCW +: ACCW]) !== -15'sd267) begin
            $display("DIRECT_MISMATCH test=10 row=8 expected=-267 actual=%0d", $signed(direct_y_flat[8*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[8*ACCW +: ACCW]) !== -15'sd225) begin
            $display("HYBRID_MISMATCH test=10 row=8 expected=-225 actual=%0d", $signed(hybrid_y_flat[8*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[9*ACCW +: ACCW]) !== 15'sd610) begin
            $display("DIRECT_MISMATCH test=10 row=9 expected=610 actual=%0d", $signed(direct_y_flat[9*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[9*ACCW +: ACCW]) !== 15'sd610) begin
            $display("HYBRID_MISMATCH test=10 row=9 expected=610 actual=%0d", $signed(hybrid_y_flat[9*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[10*ACCW +: ACCW]) !== 15'sd0) begin
            $display("DIRECT_MISMATCH test=10 row=10 expected=0 actual=%0d", $signed(direct_y_flat[10*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[10*ACCW +: ACCW]) !== -15'sd56) begin
            $display("HYBRID_MISMATCH test=10 row=10 expected=-56 actual=%0d", $signed(hybrid_y_flat[10*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[11*ACCW +: ACCW]) !== 15'sd307) begin
            $display("DIRECT_MISMATCH test=10 row=11 expected=307 actual=%0d", $signed(direct_y_flat[11*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[11*ACCW +: ACCW]) !== 15'sd307) begin
            $display("HYBRID_MISMATCH test=10 row=11 expected=307 actual=%0d", $signed(hybrid_y_flat[11*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[12*ACCW +: ACCW]) !== 15'sd962) begin
            $display("DIRECT_MISMATCH test=10 row=12 expected=962 actual=%0d", $signed(direct_y_flat[12*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[12*ACCW +: ACCW]) !== 15'sd894) begin
            $display("HYBRID_MISMATCH test=10 row=12 expected=894 actual=%0d", $signed(hybrid_y_flat[12*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[13*ACCW +: ACCW]) !== -15'sd36) begin
            $display("DIRECT_MISMATCH test=10 row=13 expected=-36 actual=%0d", $signed(direct_y_flat[13*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[13*ACCW +: ACCW]) !== -15'sd92) begin
            $display("HYBRID_MISMATCH test=10 row=13 expected=-92 actual=%0d", $signed(hybrid_y_flat[13*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[14*ACCW +: ACCW]) !== -15'sd58) begin
            $display("DIRECT_MISMATCH test=10 row=14 expected=-58 actual=%0d", $signed(direct_y_flat[14*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[14*ACCW +: ACCW]) !== -15'sd75) begin
            $display("HYBRID_MISMATCH test=10 row=14 expected=-75 actual=%0d", $signed(hybrid_y_flat[14*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[15*ACCW +: ACCW]) !== 15'sd321) begin
            $display("DIRECT_MISMATCH test=10 row=15 expected=321 actual=%0d", $signed(direct_y_flat[15*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[15*ACCW +: ACCW]) !== 15'sd321) begin
            $display("HYBRID_MISMATCH test=10 row=15 expected=321 actual=%0d", $signed(hybrid_y_flat[15*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
        end
        11: begin
          if ($signed(direct_y_flat[0*ACCW +: ACCW]) !== 15'sd73) begin
            $display("DIRECT_MISMATCH test=11 row=0 expected=73 actual=%0d", $signed(direct_y_flat[0*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[0*ACCW +: ACCW]) !== 15'sd83) begin
            $display("HYBRID_MISMATCH test=11 row=0 expected=83 actual=%0d", $signed(hybrid_y_flat[0*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[1*ACCW +: ACCW]) !== 15'sd115) begin
            $display("DIRECT_MISMATCH test=11 row=1 expected=115 actual=%0d", $signed(direct_y_flat[1*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[1*ACCW +: ACCW]) !== 15'sd217) begin
            $display("HYBRID_MISMATCH test=11 row=1 expected=217 actual=%0d", $signed(hybrid_y_flat[1*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[2*ACCW +: ACCW]) !== -15'sd894) begin
            $display("DIRECT_MISMATCH test=11 row=2 expected=-894 actual=%0d", $signed(direct_y_flat[2*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[2*ACCW +: ACCW]) !== -15'sd792) begin
            $display("HYBRID_MISMATCH test=11 row=2 expected=-792 actual=%0d", $signed(hybrid_y_flat[2*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[3*ACCW +: ACCW]) !== -15'sd550) begin
            $display("DIRECT_MISMATCH test=11 row=3 expected=-550 actual=%0d", $signed(direct_y_flat[3*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[3*ACCW +: ACCW]) !== -15'sd550) begin
            $display("HYBRID_MISMATCH test=11 row=3 expected=-550 actual=%0d", $signed(hybrid_y_flat[3*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[4*ACCW +: ACCW]) !== -15'sd404) begin
            $display("DIRECT_MISMATCH test=11 row=4 expected=-404 actual=%0d", $signed(direct_y_flat[4*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[4*ACCW +: ACCW]) !== -15'sd404) begin
            $display("HYBRID_MISMATCH test=11 row=4 expected=-404 actual=%0d", $signed(hybrid_y_flat[4*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[5*ACCW +: ACCW]) !== 15'sd5) begin
            $display("DIRECT_MISMATCH test=11 row=5 expected=5 actual=%0d", $signed(direct_y_flat[5*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[5*ACCW +: ACCW]) !== 15'sd5) begin
            $display("HYBRID_MISMATCH test=11 row=5 expected=5 actual=%0d", $signed(hybrid_y_flat[5*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[6*ACCW +: ACCW]) !== -15'sd369) begin
            $display("DIRECT_MISMATCH test=11 row=6 expected=-369 actual=%0d", $signed(direct_y_flat[6*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[6*ACCW +: ACCW]) !== -15'sd369) begin
            $display("HYBRID_MISMATCH test=11 row=6 expected=-369 actual=%0d", $signed(hybrid_y_flat[6*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[7*ACCW +: ACCW]) !== -15'sd480) begin
            $display("DIRECT_MISMATCH test=11 row=7 expected=-480 actual=%0d", $signed(direct_y_flat[7*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[7*ACCW +: ACCW]) !== -15'sd526) begin
            $display("HYBRID_MISMATCH test=11 row=7 expected=-526 actual=%0d", $signed(hybrid_y_flat[7*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[8*ACCW +: ACCW]) !== -15'sd40) begin
            $display("DIRECT_MISMATCH test=11 row=8 expected=-40 actual=%0d", $signed(direct_y_flat[8*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[8*ACCW +: ACCW]) !== -15'sd143) begin
            $display("HYBRID_MISMATCH test=11 row=8 expected=-143 actual=%0d", $signed(hybrid_y_flat[8*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[9*ACCW +: ACCW]) !== -15'sd92) begin
            $display("DIRECT_MISMATCH test=11 row=9 expected=-92 actual=%0d", $signed(direct_y_flat[9*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[9*ACCW +: ACCW]) !== -15'sd92) begin
            $display("HYBRID_MISMATCH test=11 row=9 expected=-92 actual=%0d", $signed(hybrid_y_flat[9*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[10*ACCW +: ACCW]) !== 15'sd0) begin
            $display("DIRECT_MISMATCH test=11 row=10 expected=0 actual=%0d", $signed(direct_y_flat[10*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[10*ACCW +: ACCW]) !== -15'sd83) begin
            $display("HYBRID_MISMATCH test=11 row=10 expected=-83 actual=%0d", $signed(hybrid_y_flat[10*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[11*ACCW +: ACCW]) !== -15'sd498) begin
            $display("DIRECT_MISMATCH test=11 row=11 expected=-498 actual=%0d", $signed(direct_y_flat[11*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[11*ACCW +: ACCW]) !== -15'sd498) begin
            $display("HYBRID_MISMATCH test=11 row=11 expected=-498 actual=%0d", $signed(hybrid_y_flat[11*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[12*ACCW +: ACCW]) !== -15'sd335) begin
            $display("DIRECT_MISMATCH test=11 row=12 expected=-335 actual=%0d", $signed(direct_y_flat[12*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[12*ACCW +: ACCW]) !== -15'sd219) begin
            $display("HYBRID_MISMATCH test=11 row=12 expected=-219 actual=%0d", $signed(hybrid_y_flat[12*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[13*ACCW +: ACCW]) !== 15'sd101) begin
            $display("DIRECT_MISMATCH test=11 row=13 expected=101 actual=%0d", $signed(direct_y_flat[13*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[13*ACCW +: ACCW]) !== 15'sd18) begin
            $display("HYBRID_MISMATCH test=11 row=13 expected=18 actual=%0d", $signed(hybrid_y_flat[13*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[14*ACCW +: ACCW]) !== -15'sd260) begin
            $display("DIRECT_MISMATCH test=11 row=14 expected=-260 actual=%0d", $signed(direct_y_flat[14*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[14*ACCW +: ACCW]) !== -15'sd263) begin
            $display("HYBRID_MISMATCH test=11 row=14 expected=-263 actual=%0d", $signed(hybrid_y_flat[14*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[15*ACCW +: ACCW]) !== -15'sd616) begin
            $display("DIRECT_MISMATCH test=11 row=15 expected=-616 actual=%0d", $signed(direct_y_flat[15*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[15*ACCW +: ACCW]) !== -15'sd616) begin
            $display("HYBRID_MISMATCH test=11 row=15 expected=-616 actual=%0d", $signed(hybrid_y_flat[15*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
        end
        12: begin
          if ($signed(direct_y_flat[0*ACCW +: ACCW]) !== 15'sd506) begin
            $display("DIRECT_MISMATCH test=12 row=0 expected=506 actual=%0d", $signed(direct_y_flat[0*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[0*ACCW +: ACCW]) !== 15'sd592) begin
            $display("HYBRID_MISMATCH test=12 row=0 expected=592 actual=%0d", $signed(hybrid_y_flat[0*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[1*ACCW +: ACCW]) !== -15'sd397) begin
            $display("DIRECT_MISMATCH test=12 row=1 expected=-397 actual=%0d", $signed(direct_y_flat[1*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[1*ACCW +: ACCW]) !== -15'sd495) begin
            $display("HYBRID_MISMATCH test=12 row=1 expected=-495 actual=%0d", $signed(hybrid_y_flat[1*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[2*ACCW +: ACCW]) !== 15'sd484) begin
            $display("DIRECT_MISMATCH test=12 row=2 expected=484 actual=%0d", $signed(direct_y_flat[2*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[2*ACCW +: ACCW]) !== 15'sd386) begin
            $display("HYBRID_MISMATCH test=12 row=2 expected=386 actual=%0d", $signed(hybrid_y_flat[2*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[3*ACCW +: ACCW]) !== 15'sd12) begin
            $display("DIRECT_MISMATCH test=12 row=3 expected=12 actual=%0d", $signed(direct_y_flat[3*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[3*ACCW +: ACCW]) !== 15'sd12) begin
            $display("HYBRID_MISMATCH test=12 row=3 expected=12 actual=%0d", $signed(hybrid_y_flat[3*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[4*ACCW +: ACCW]) !== 15'sd68) begin
            $display("DIRECT_MISMATCH test=12 row=4 expected=68 actual=%0d", $signed(direct_y_flat[4*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[4*ACCW +: ACCW]) !== 15'sd68) begin
            $display("HYBRID_MISMATCH test=12 row=4 expected=68 actual=%0d", $signed(hybrid_y_flat[4*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[5*ACCW +: ACCW]) !== 15'sd333) begin
            $display("DIRECT_MISMATCH test=12 row=5 expected=333 actual=%0d", $signed(direct_y_flat[5*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[5*ACCW +: ACCW]) !== 15'sd333) begin
            $display("HYBRID_MISMATCH test=12 row=5 expected=333 actual=%0d", $signed(hybrid_y_flat[5*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[6*ACCW +: ACCW]) !== -15'sd1145) begin
            $display("DIRECT_MISMATCH test=12 row=6 expected=-1145 actual=%0d", $signed(direct_y_flat[6*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[6*ACCW +: ACCW]) !== -15'sd1145) begin
            $display("HYBRID_MISMATCH test=12 row=6 expected=-1145 actual=%0d", $signed(hybrid_y_flat[6*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[7*ACCW +: ACCW]) !== -15'sd267) begin
            $display("DIRECT_MISMATCH test=12 row=7 expected=-267 actual=%0d", $signed(direct_y_flat[7*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[7*ACCW +: ACCW]) !== -15'sd355) begin
            $display("HYBRID_MISMATCH test=12 row=7 expected=-355 actual=%0d", $signed(hybrid_y_flat[7*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[8*ACCW +: ACCW]) !== 15'sd249) begin
            $display("DIRECT_MISMATCH test=12 row=8 expected=249 actual=%0d", $signed(direct_y_flat[8*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[8*ACCW +: ACCW]) !== 15'sd304) begin
            $display("HYBRID_MISMATCH test=12 row=8 expected=304 actual=%0d", $signed(hybrid_y_flat[8*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[9*ACCW +: ACCW]) !== 15'sd629) begin
            $display("DIRECT_MISMATCH test=12 row=9 expected=629 actual=%0d", $signed(direct_y_flat[9*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[9*ACCW +: ACCW]) !== 15'sd629) begin
            $display("HYBRID_MISMATCH test=12 row=9 expected=629 actual=%0d", $signed(hybrid_y_flat[9*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[10*ACCW +: ACCW]) !== 15'sd0) begin
            $display("DIRECT_MISMATCH test=12 row=10 expected=0 actual=%0d", $signed(direct_y_flat[10*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[10*ACCW +: ACCW]) !== -15'sd88) begin
            $display("HYBRID_MISMATCH test=12 row=10 expected=-88 actual=%0d", $signed(hybrid_y_flat[10*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[11*ACCW +: ACCW]) !== 15'sd108) begin
            $display("DIRECT_MISMATCH test=12 row=11 expected=108 actual=%0d", $signed(direct_y_flat[11*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[11*ACCW +: ACCW]) !== 15'sd108) begin
            $display("HYBRID_MISMATCH test=12 row=11 expected=108 actual=%0d", $signed(hybrid_y_flat[11*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[12*ACCW +: ACCW]) !== 15'sd1115) begin
            $display("DIRECT_MISMATCH test=12 row=12 expected=1115 actual=%0d", $signed(direct_y_flat[12*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[12*ACCW +: ACCW]) !== 15'sd1143) begin
            $display("HYBRID_MISMATCH test=12 row=12 expected=1143 actual=%0d", $signed(hybrid_y_flat[12*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[13*ACCW +: ACCW]) !== 15'sd125) begin
            $display("DIRECT_MISMATCH test=12 row=13 expected=125 actual=%0d", $signed(direct_y_flat[13*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[13*ACCW +: ACCW]) !== 15'sd37) begin
            $display("HYBRID_MISMATCH test=12 row=13 expected=37 actual=%0d", $signed(hybrid_y_flat[13*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[14*ACCW +: ACCW]) !== 15'sd206) begin
            $display("DIRECT_MISMATCH test=12 row=14 expected=206 actual=%0d", $signed(direct_y_flat[14*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[14*ACCW +: ACCW]) !== 15'sd343) begin
            $display("HYBRID_MISMATCH test=12 row=14 expected=343 actual=%0d", $signed(hybrid_y_flat[14*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[15*ACCW +: ACCW]) !== 15'sd140) begin
            $display("DIRECT_MISMATCH test=12 row=15 expected=140 actual=%0d", $signed(direct_y_flat[15*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[15*ACCW +: ACCW]) !== 15'sd140) begin
            $display("HYBRID_MISMATCH test=12 row=15 expected=140 actual=%0d", $signed(hybrid_y_flat[15*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
        end
        13: begin
          if ($signed(direct_y_flat[0*ACCW +: ACCW]) !== 15'sd507) begin
            $display("DIRECT_MISMATCH test=13 row=0 expected=507 actual=%0d", $signed(direct_y_flat[0*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[0*ACCW +: ACCW]) !== 15'sd501) begin
            $display("HYBRID_MISMATCH test=13 row=0 expected=501 actual=%0d", $signed(hybrid_y_flat[0*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[1*ACCW +: ACCW]) !== -15'sd828) begin
            $display("DIRECT_MISMATCH test=13 row=1 expected=-828 actual=%0d", $signed(direct_y_flat[1*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[1*ACCW +: ACCW]) !== -15'sd931) begin
            $display("HYBRID_MISMATCH test=13 row=1 expected=-931 actual=%0d", $signed(hybrid_y_flat[1*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[2*ACCW +: ACCW]) !== 15'sd186) begin
            $display("DIRECT_MISMATCH test=13 row=2 expected=186 actual=%0d", $signed(direct_y_flat[2*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[2*ACCW +: ACCW]) !== 15'sd83) begin
            $display("HYBRID_MISMATCH test=13 row=2 expected=83 actual=%0d", $signed(hybrid_y_flat[2*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[3*ACCW +: ACCW]) !== 15'sd224) begin
            $display("DIRECT_MISMATCH test=13 row=3 expected=224 actual=%0d", $signed(direct_y_flat[3*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[3*ACCW +: ACCW]) !== 15'sd224) begin
            $display("HYBRID_MISMATCH test=13 row=3 expected=224 actual=%0d", $signed(hybrid_y_flat[3*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[4*ACCW +: ACCW]) !== 15'sd463) begin
            $display("DIRECT_MISMATCH test=13 row=4 expected=463 actual=%0d", $signed(direct_y_flat[4*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[4*ACCW +: ACCW]) !== 15'sd463) begin
            $display("HYBRID_MISMATCH test=13 row=4 expected=463 actual=%0d", $signed(hybrid_y_flat[4*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[5*ACCW +: ACCW]) !== -15'sd361) begin
            $display("DIRECT_MISMATCH test=13 row=5 expected=-361 actual=%0d", $signed(direct_y_flat[5*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[5*ACCW +: ACCW]) !== -15'sd361) begin
            $display("HYBRID_MISMATCH test=13 row=5 expected=-361 actual=%0d", $signed(hybrid_y_flat[5*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[6*ACCW +: ACCW]) !== -15'sd332) begin
            $display("DIRECT_MISMATCH test=13 row=6 expected=-332 actual=%0d", $signed(direct_y_flat[6*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[6*ACCW +: ACCW]) !== -15'sd332) begin
            $display("HYBRID_MISMATCH test=13 row=6 expected=-332 actual=%0d", $signed(hybrid_y_flat[6*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[7*ACCW +: ACCW]) !== -15'sd292) begin
            $display("DIRECT_MISMATCH test=13 row=7 expected=-292 actual=%0d", $signed(direct_y_flat[7*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[7*ACCW +: ACCW]) !== -15'sd235) begin
            $display("HYBRID_MISMATCH test=13 row=7 expected=-235 actual=%0d", $signed(hybrid_y_flat[7*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[8*ACCW +: ACCW]) !== -15'sd126) begin
            $display("DIRECT_MISMATCH test=13 row=8 expected=-126 actual=%0d", $signed(direct_y_flat[8*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[8*ACCW +: ACCW]) !== -15'sd72) begin
            $display("HYBRID_MISMATCH test=13 row=8 expected=-72 actual=%0d", $signed(hybrid_y_flat[8*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[9*ACCW +: ACCW]) !== -15'sd595) begin
            $display("DIRECT_MISMATCH test=13 row=9 expected=-595 actual=%0d", $signed(direct_y_flat[9*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[9*ACCW +: ACCW]) !== -15'sd595) begin
            $display("HYBRID_MISMATCH test=13 row=9 expected=-595 actual=%0d", $signed(hybrid_y_flat[9*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[10*ACCW +: ACCW]) !== 15'sd0) begin
            $display("DIRECT_MISMATCH test=13 row=10 expected=0 actual=%0d", $signed(direct_y_flat[10*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[10*ACCW +: ACCW]) !== 15'sd64) begin
            $display("HYBRID_MISMATCH test=13 row=10 expected=64 actual=%0d", $signed(hybrid_y_flat[10*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[11*ACCW +: ACCW]) !== -15'sd85) begin
            $display("DIRECT_MISMATCH test=13 row=11 expected=-85 actual=%0d", $signed(direct_y_flat[11*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[11*ACCW +: ACCW]) !== -15'sd85) begin
            $display("HYBRID_MISMATCH test=13 row=11 expected=-85 actual=%0d", $signed(hybrid_y_flat[11*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[12*ACCW +: ACCW]) !== -15'sd595) begin
            $display("DIRECT_MISMATCH test=13 row=12 expected=-595 actual=%0d", $signed(direct_y_flat[12*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[12*ACCW +: ACCW]) !== -15'sd586) begin
            $display("HYBRID_MISMATCH test=13 row=12 expected=-586 actual=%0d", $signed(hybrid_y_flat[12*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[13*ACCW +: ACCW]) !== -15'sd29) begin
            $display("DIRECT_MISMATCH test=13 row=13 expected=-29 actual=%0d", $signed(direct_y_flat[13*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[13*ACCW +: ACCW]) !== 15'sd35) begin
            $display("HYBRID_MISMATCH test=13 row=13 expected=35 actual=%0d", $signed(hybrid_y_flat[13*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[14*ACCW +: ACCW]) !== -15'sd215) begin
            $display("DIRECT_MISMATCH test=13 row=14 expected=-215 actual=%0d", $signed(direct_y_flat[14*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[14*ACCW +: ACCW]) !== -15'sd18) begin
            $display("HYBRID_MISMATCH test=13 row=14 expected=-18 actual=%0d", $signed(hybrid_y_flat[14*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[15*ACCW +: ACCW]) !== -15'sd246) begin
            $display("DIRECT_MISMATCH test=13 row=15 expected=-246 actual=%0d", $signed(direct_y_flat[15*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[15*ACCW +: ACCW]) !== -15'sd246) begin
            $display("HYBRID_MISMATCH test=13 row=15 expected=-246 actual=%0d", $signed(hybrid_y_flat[15*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
        end
        14: begin
          if ($signed(direct_y_flat[0*ACCW +: ACCW]) !== 15'sd575) begin
            $display("DIRECT_MISMATCH test=14 row=0 expected=575 actual=%0d", $signed(direct_y_flat[0*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[0*ACCW +: ACCW]) !== 15'sd450) begin
            $display("HYBRID_MISMATCH test=14 row=0 expected=450 actual=%0d", $signed(hybrid_y_flat[0*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[1*ACCW +: ACCW]) !== 15'sd155) begin
            $display("DIRECT_MISMATCH test=14 row=1 expected=155 actual=%0d", $signed(direct_y_flat[1*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[1*ACCW +: ACCW]) !== 15'sd251) begin
            $display("HYBRID_MISMATCH test=14 row=1 expected=251 actual=%0d", $signed(hybrid_y_flat[1*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[2*ACCW +: ACCW]) !== -15'sd631) begin
            $display("DIRECT_MISMATCH test=14 row=2 expected=-631 actual=%0d", $signed(direct_y_flat[2*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[2*ACCW +: ACCW]) !== -15'sd535) begin
            $display("HYBRID_MISMATCH test=14 row=2 expected=-535 actual=%0d", $signed(hybrid_y_flat[2*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[3*ACCW +: ACCW]) !== -15'sd427) begin
            $display("DIRECT_MISMATCH test=14 row=3 expected=-427 actual=%0d", $signed(direct_y_flat[3*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[3*ACCW +: ACCW]) !== -15'sd427) begin
            $display("HYBRID_MISMATCH test=14 row=3 expected=-427 actual=%0d", $signed(hybrid_y_flat[3*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[4*ACCW +: ACCW]) !== -15'sd501) begin
            $display("DIRECT_MISMATCH test=14 row=4 expected=-501 actual=%0d", $signed(direct_y_flat[4*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[4*ACCW +: ACCW]) !== -15'sd501) begin
            $display("HYBRID_MISMATCH test=14 row=4 expected=-501 actual=%0d", $signed(hybrid_y_flat[4*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[5*ACCW +: ACCW]) !== 15'sd287) begin
            $display("DIRECT_MISMATCH test=14 row=5 expected=287 actual=%0d", $signed(direct_y_flat[5*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[5*ACCW +: ACCW]) !== 15'sd287) begin
            $display("HYBRID_MISMATCH test=14 row=5 expected=287 actual=%0d", $signed(hybrid_y_flat[5*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[6*ACCW +: ACCW]) !== 15'sd2) begin
            $display("DIRECT_MISMATCH test=14 row=6 expected=2 actual=%0d", $signed(direct_y_flat[6*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[6*ACCW +: ACCW]) !== 15'sd2) begin
            $display("HYBRID_MISMATCH test=14 row=6 expected=2 actual=%0d", $signed(hybrid_y_flat[6*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[7*ACCW +: ACCW]) !== -15'sd36) begin
            $display("DIRECT_MISMATCH test=14 row=7 expected=-36 actual=%0d", $signed(direct_y_flat[7*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[7*ACCW +: ACCW]) !== -15'sd161) begin
            $display("HYBRID_MISMATCH test=14 row=7 expected=-161 actual=%0d", $signed(hybrid_y_flat[7*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[8*ACCW +: ACCW]) !== -15'sd301) begin
            $display("DIRECT_MISMATCH test=14 row=8 expected=-301 actual=%0d", $signed(direct_y_flat[8*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[8*ACCW +: ACCW]) !== -15'sd316) begin
            $display("HYBRID_MISMATCH test=14 row=8 expected=-316 actual=%0d", $signed(hybrid_y_flat[8*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[9*ACCW +: ACCW]) !== 15'sd639) begin
            $display("DIRECT_MISMATCH test=14 row=9 expected=639 actual=%0d", $signed(direct_y_flat[9*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[9*ACCW +: ACCW]) !== 15'sd639) begin
            $display("HYBRID_MISMATCH test=14 row=9 expected=639 actual=%0d", $signed(hybrid_y_flat[9*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[10*ACCW +: ACCW]) !== 15'sd0) begin
            $display("DIRECT_MISMATCH test=14 row=10 expected=0 actual=%0d", $signed(direct_y_flat[10*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[10*ACCW +: ACCW]) !== 15'sd35) begin
            $display("HYBRID_MISMATCH test=14 row=10 expected=35 actual=%0d", $signed(hybrid_y_flat[10*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[11*ACCW +: ACCW]) !== -15'sd456) begin
            $display("DIRECT_MISMATCH test=14 row=11 expected=-456 actual=%0d", $signed(direct_y_flat[11*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[11*ACCW +: ACCW]) !== -15'sd456) begin
            $display("HYBRID_MISMATCH test=14 row=11 expected=-456 actual=%0d", $signed(hybrid_y_flat[11*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[12*ACCW +: ACCW]) !== -15'sd326) begin
            $display("DIRECT_MISMATCH test=14 row=12 expected=-326 actual=%0d", $signed(direct_y_flat[12*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[12*ACCW +: ACCW]) !== -15'sd265) begin
            $display("HYBRID_MISMATCH test=14 row=12 expected=-265 actual=%0d", $signed(hybrid_y_flat[12*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[13*ACCW +: ACCW]) !== -15'sd24) begin
            $display("DIRECT_MISMATCH test=14 row=13 expected=-24 actual=%0d", $signed(direct_y_flat[13*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[13*ACCW +: ACCW]) !== 15'sd11) begin
            $display("HYBRID_MISMATCH test=14 row=13 expected=11 actual=%0d", $signed(hybrid_y_flat[13*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[14*ACCW +: ACCW]) !== -15'sd299) begin
            $display("DIRECT_MISMATCH test=14 row=14 expected=-299 actual=%0d", $signed(direct_y_flat[14*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[14*ACCW +: ACCW]) !== -15'sd188) begin
            $display("HYBRID_MISMATCH test=14 row=14 expected=-188 actual=%0d", $signed(hybrid_y_flat[14*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[15*ACCW +: ACCW]) !== -15'sd234) begin
            $display("DIRECT_MISMATCH test=14 row=15 expected=-234 actual=%0d", $signed(direct_y_flat[15*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[15*ACCW +: ACCW]) !== -15'sd234) begin
            $display("HYBRID_MISMATCH test=14 row=15 expected=-234 actual=%0d", $signed(hybrid_y_flat[15*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
        end
        15: begin
          if ($signed(direct_y_flat[0*ACCW +: ACCW]) !== 15'sd382) begin
            $display("DIRECT_MISMATCH test=15 row=0 expected=382 actual=%0d", $signed(direct_y_flat[0*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[0*ACCW +: ACCW]) !== 15'sd498) begin
            $display("HYBRID_MISMATCH test=15 row=0 expected=498 actual=%0d", $signed(hybrid_y_flat[0*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[1*ACCW +: ACCW]) !== 15'sd424) begin
            $display("DIRECT_MISMATCH test=15 row=1 expected=424 actual=%0d", $signed(direct_y_flat[1*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[1*ACCW +: ACCW]) !== 15'sd340) begin
            $display("HYBRID_MISMATCH test=15 row=1 expected=340 actual=%0d", $signed(hybrid_y_flat[1*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[2*ACCW +: ACCW]) !== -15'sd243) begin
            $display("DIRECT_MISMATCH test=15 row=2 expected=-243 actual=%0d", $signed(direct_y_flat[2*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[2*ACCW +: ACCW]) !== -15'sd327) begin
            $display("HYBRID_MISMATCH test=15 row=2 expected=-327 actual=%0d", $signed(hybrid_y_flat[2*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[3*ACCW +: ACCW]) !== -15'sd627) begin
            $display("DIRECT_MISMATCH test=15 row=3 expected=-627 actual=%0d", $signed(direct_y_flat[3*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[3*ACCW +: ACCW]) !== -15'sd627) begin
            $display("HYBRID_MISMATCH test=15 row=3 expected=-627 actual=%0d", $signed(hybrid_y_flat[3*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[4*ACCW +: ACCW]) !== 15'sd988) begin
            $display("DIRECT_MISMATCH test=15 row=4 expected=988 actual=%0d", $signed(direct_y_flat[4*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[4*ACCW +: ACCW]) !== 15'sd988) begin
            $display("HYBRID_MISMATCH test=15 row=4 expected=988 actual=%0d", $signed(hybrid_y_flat[4*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[5*ACCW +: ACCW]) !== -15'sd597) begin
            $display("DIRECT_MISMATCH test=15 row=5 expected=-597 actual=%0d", $signed(direct_y_flat[5*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[5*ACCW +: ACCW]) !== -15'sd597) begin
            $display("HYBRID_MISMATCH test=15 row=5 expected=-597 actual=%0d", $signed(hybrid_y_flat[5*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[6*ACCW +: ACCW]) !== -15'sd436) begin
            $display("DIRECT_MISMATCH test=15 row=6 expected=-436 actual=%0d", $signed(direct_y_flat[6*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[6*ACCW +: ACCW]) !== -15'sd436) begin
            $display("HYBRID_MISMATCH test=15 row=6 expected=-436 actual=%0d", $signed(hybrid_y_flat[6*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[7*ACCW +: ACCW]) !== 15'sd260) begin
            $display("DIRECT_MISMATCH test=15 row=7 expected=260 actual=%0d", $signed(direct_y_flat[7*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[7*ACCW +: ACCW]) !== 15'sd355) begin
            $display("HYBRID_MISMATCH test=15 row=7 expected=355 actual=%0d", $signed(hybrid_y_flat[7*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[8*ACCW +: ACCW]) !== -15'sd536) begin
            $display("DIRECT_MISMATCH test=15 row=8 expected=-536 actual=%0d", $signed(direct_y_flat[8*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[8*ACCW +: ACCW]) !== -15'sd418) begin
            $display("HYBRID_MISMATCH test=15 row=8 expected=-418 actual=%0d", $signed(hybrid_y_flat[8*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[9*ACCW +: ACCW]) !== 15'sd331) begin
            $display("DIRECT_MISMATCH test=15 row=9 expected=331 actual=%0d", $signed(direct_y_flat[9*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[9*ACCW +: ACCW]) !== 15'sd331) begin
            $display("HYBRID_MISMATCH test=15 row=9 expected=331 actual=%0d", $signed(hybrid_y_flat[9*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[10*ACCW +: ACCW]) !== 15'sd0) begin
            $display("DIRECT_MISMATCH test=15 row=10 expected=0 actual=%0d", $signed(direct_y_flat[10*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[10*ACCW +: ACCW]) !== 15'sd36) begin
            $display("HYBRID_MISMATCH test=15 row=10 expected=36 actual=%0d", $signed(hybrid_y_flat[10*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[11*ACCW +: ACCW]) !== -15'sd400) begin
            $display("DIRECT_MISMATCH test=15 row=11 expected=-400 actual=%0d", $signed(direct_y_flat[11*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[11*ACCW +: ACCW]) !== -15'sd400) begin
            $display("HYBRID_MISMATCH test=15 row=11 expected=-400 actual=%0d", $signed(hybrid_y_flat[11*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[12*ACCW +: ACCW]) !== 15'sd713) begin
            $display("DIRECT_MISMATCH test=15 row=12 expected=713 actual=%0d", $signed(direct_y_flat[12*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[12*ACCW +: ACCW]) !== 15'sd753) begin
            $display("HYBRID_MISMATCH test=15 row=12 expected=753 actual=%0d", $signed(hybrid_y_flat[12*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[13*ACCW +: ACCW]) !== -15'sd95) begin
            $display("DIRECT_MISMATCH test=15 row=13 expected=-95 actual=%0d", $signed(direct_y_flat[13*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[13*ACCW +: ACCW]) !== -15'sd59) begin
            $display("HYBRID_MISMATCH test=15 row=13 expected=-59 actual=%0d", $signed(hybrid_y_flat[13*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[14*ACCW +: ACCW]) !== 15'sd204) begin
            $display("DIRECT_MISMATCH test=15 row=14 expected=204 actual=%0d", $signed(direct_y_flat[14*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[14*ACCW +: ACCW]) !== 15'sd239) begin
            $display("HYBRID_MISMATCH test=15 row=14 expected=239 actual=%0d", $signed(hybrid_y_flat[14*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[15*ACCW +: ACCW]) !== 15'sd632) begin
            $display("DIRECT_MISMATCH test=15 row=15 expected=632 actual=%0d", $signed(direct_y_flat[15*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[15*ACCW +: ACCW]) !== 15'sd632) begin
            $display("HYBRID_MISMATCH test=15 row=15 expected=632 actual=%0d", $signed(hybrid_y_flat[15*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
        end
        16: begin
          if ($signed(direct_y_flat[0*ACCW +: ACCW]) !== -15'sd455) begin
            $display("DIRECT_MISMATCH test=16 row=0 expected=-455 actual=%0d", $signed(direct_y_flat[0*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[0*ACCW +: ACCW]) !== -15'sd518) begin
            $display("HYBRID_MISMATCH test=16 row=0 expected=-518 actual=%0d", $signed(hybrid_y_flat[0*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[1*ACCW +: ACCW]) !== -15'sd446) begin
            $display("DIRECT_MISMATCH test=16 row=1 expected=-446 actual=%0d", $signed(direct_y_flat[1*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[1*ACCW +: ACCW]) !== -15'sd451) begin
            $display("HYBRID_MISMATCH test=16 row=1 expected=-451 actual=%0d", $signed(hybrid_y_flat[1*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[2*ACCW +: ACCW]) !== -15'sd1123) begin
            $display("DIRECT_MISMATCH test=16 row=2 expected=-1123 actual=%0d", $signed(direct_y_flat[2*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[2*ACCW +: ACCW]) !== -15'sd1128) begin
            $display("HYBRID_MISMATCH test=16 row=2 expected=-1128 actual=%0d", $signed(hybrid_y_flat[2*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[3*ACCW +: ACCW]) !== 15'sd28) begin
            $display("DIRECT_MISMATCH test=16 row=3 expected=28 actual=%0d", $signed(direct_y_flat[3*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[3*ACCW +: ACCW]) !== 15'sd28) begin
            $display("HYBRID_MISMATCH test=16 row=3 expected=28 actual=%0d", $signed(hybrid_y_flat[3*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[4*ACCW +: ACCW]) !== 15'sd363) begin
            $display("DIRECT_MISMATCH test=16 row=4 expected=363 actual=%0d", $signed(direct_y_flat[4*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[4*ACCW +: ACCW]) !== 15'sd363) begin
            $display("HYBRID_MISMATCH test=16 row=4 expected=363 actual=%0d", $signed(hybrid_y_flat[4*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[5*ACCW +: ACCW]) !== 15'sd1979) begin
            $display("DIRECT_MISMATCH test=16 row=5 expected=1979 actual=%0d", $signed(direct_y_flat[5*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[5*ACCW +: ACCW]) !== 15'sd1979) begin
            $display("HYBRID_MISMATCH test=16 row=5 expected=1979 actual=%0d", $signed(hybrid_y_flat[5*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[6*ACCW +: ACCW]) !== -15'sd1005) begin
            $display("DIRECT_MISMATCH test=16 row=6 expected=-1005 actual=%0d", $signed(direct_y_flat[6*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[6*ACCW +: ACCW]) !== -15'sd1005) begin
            $display("HYBRID_MISMATCH test=16 row=6 expected=-1005 actual=%0d", $signed(hybrid_y_flat[6*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[7*ACCW +: ACCW]) !== -15'sd798) begin
            $display("DIRECT_MISMATCH test=16 row=7 expected=-798 actual=%0d", $signed(direct_y_flat[7*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[7*ACCW +: ACCW]) !== -15'sd901) begin
            $display("HYBRID_MISMATCH test=16 row=7 expected=-901 actual=%0d", $signed(hybrid_y_flat[7*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[8*ACCW +: ACCW]) !== -15'sd263) begin
            $display("DIRECT_MISMATCH test=16 row=8 expected=-263 actual=%0d", $signed(direct_y_flat[8*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[8*ACCW +: ACCW]) !== -15'sd559) begin
            $display("HYBRID_MISMATCH test=16 row=8 expected=-559 actual=%0d", $signed(hybrid_y_flat[8*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[9*ACCW +: ACCW]) !== -15'sd319) begin
            $display("DIRECT_MISMATCH test=16 row=9 expected=-319 actual=%0d", $signed(direct_y_flat[9*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[9*ACCW +: ACCW]) !== -15'sd319) begin
            $display("HYBRID_MISMATCH test=16 row=9 expected=-319 actual=%0d", $signed(hybrid_y_flat[9*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[10*ACCW +: ACCW]) !== 15'sd0) begin
            $display("DIRECT_MISMATCH test=16 row=10 expected=0 actual=%0d", $signed(direct_y_flat[10*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[10*ACCW +: ACCW]) !== -15'sd348) begin
            $display("HYBRID_MISMATCH test=16 row=10 expected=-348 actual=%0d", $signed(hybrid_y_flat[10*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[11*ACCW +: ACCW]) !== -15'sd22) begin
            $display("DIRECT_MISMATCH test=16 row=11 expected=-22 actual=%0d", $signed(direct_y_flat[11*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[11*ACCW +: ACCW]) !== -15'sd22) begin
            $display("HYBRID_MISMATCH test=16 row=11 expected=-22 actual=%0d", $signed(hybrid_y_flat[11*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[12*ACCW +: ACCW]) !== -15'sd690) begin
            $display("DIRECT_MISMATCH test=16 row=12 expected=-690 actual=%0d", $signed(direct_y_flat[12*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[12*ACCW +: ACCW]) !== -15'sd616) begin
            $display("HYBRID_MISMATCH test=16 row=12 expected=-616 actual=%0d", $signed(hybrid_y_flat[12*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[13*ACCW +: ACCW]) !== -15'sd97) begin
            $display("DIRECT_MISMATCH test=16 row=13 expected=-97 actual=%0d", $signed(direct_y_flat[13*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[13*ACCW +: ACCW]) !== -15'sd445) begin
            $display("HYBRID_MISMATCH test=16 row=13 expected=-445 actual=%0d", $signed(hybrid_y_flat[13*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[14*ACCW +: ACCW]) !== 15'sd233) begin
            $display("DIRECT_MISMATCH test=16 row=14 expected=233 actual=%0d", $signed(direct_y_flat[14*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[14*ACCW +: ACCW]) !== 15'sd221) begin
            $display("HYBRID_MISMATCH test=16 row=14 expected=221 actual=%0d", $signed(hybrid_y_flat[14*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[15*ACCW +: ACCW]) !== -15'sd338) begin
            $display("DIRECT_MISMATCH test=16 row=15 expected=-338 actual=%0d", $signed(direct_y_flat[15*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[15*ACCW +: ACCW]) !== -15'sd338) begin
            $display("HYBRID_MISMATCH test=16 row=15 expected=-338 actual=%0d", $signed(hybrid_y_flat[15*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
        end
        17: begin
          if ($signed(direct_y_flat[0*ACCW +: ACCW]) !== -15'sd207) begin
            $display("DIRECT_MISMATCH test=17 row=0 expected=-207 actual=%0d", $signed(direct_y_flat[0*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[0*ACCW +: ACCW]) !== -15'sd311) begin
            $display("HYBRID_MISMATCH test=17 row=0 expected=-311 actual=%0d", $signed(hybrid_y_flat[0*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[1*ACCW +: ACCW]) !== -15'sd470) begin
            $display("DIRECT_MISMATCH test=17 row=1 expected=-470 actual=%0d", $signed(direct_y_flat[1*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[1*ACCW +: ACCW]) !== -15'sd370) begin
            $display("HYBRID_MISMATCH test=17 row=1 expected=-370 actual=%0d", $signed(hybrid_y_flat[1*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[2*ACCW +: ACCW]) !== -15'sd511) begin
            $display("DIRECT_MISMATCH test=17 row=2 expected=-511 actual=%0d", $signed(direct_y_flat[2*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[2*ACCW +: ACCW]) !== -15'sd411) begin
            $display("HYBRID_MISMATCH test=17 row=2 expected=-411 actual=%0d", $signed(hybrid_y_flat[2*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[3*ACCW +: ACCW]) !== -15'sd914) begin
            $display("DIRECT_MISMATCH test=17 row=3 expected=-914 actual=%0d", $signed(direct_y_flat[3*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[3*ACCW +: ACCW]) !== -15'sd914) begin
            $display("HYBRID_MISMATCH test=17 row=3 expected=-914 actual=%0d", $signed(hybrid_y_flat[3*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[4*ACCW +: ACCW]) !== 15'sd254) begin
            $display("DIRECT_MISMATCH test=17 row=4 expected=254 actual=%0d", $signed(direct_y_flat[4*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[4*ACCW +: ACCW]) !== 15'sd254) begin
            $display("HYBRID_MISMATCH test=17 row=4 expected=254 actual=%0d", $signed(hybrid_y_flat[4*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[5*ACCW +: ACCW]) !== -15'sd435) begin
            $display("DIRECT_MISMATCH test=17 row=5 expected=-435 actual=%0d", $signed(direct_y_flat[5*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[5*ACCW +: ACCW]) !== -15'sd435) begin
            $display("HYBRID_MISMATCH test=17 row=5 expected=-435 actual=%0d", $signed(hybrid_y_flat[5*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[6*ACCW +: ACCW]) !== -15'sd221) begin
            $display("DIRECT_MISMATCH test=17 row=6 expected=-221 actual=%0d", $signed(direct_y_flat[6*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[6*ACCW +: ACCW]) !== -15'sd221) begin
            $display("HYBRID_MISMATCH test=17 row=6 expected=-221 actual=%0d", $signed(hybrid_y_flat[6*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[7*ACCW +: ACCW]) !== 15'sd18) begin
            $display("DIRECT_MISMATCH test=17 row=7 expected=18 actual=%0d", $signed(direct_y_flat[7*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[7*ACCW +: ACCW]) !== 15'sd79) begin
            $display("HYBRID_MISMATCH test=17 row=7 expected=79 actual=%0d", $signed(hybrid_y_flat[7*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[8*ACCW +: ACCW]) !== -15'sd58) begin
            $display("DIRECT_MISMATCH test=17 row=8 expected=-58 actual=%0d", $signed(direct_y_flat[8*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[8*ACCW +: ACCW]) !== -15'sd115) begin
            $display("HYBRID_MISMATCH test=17 row=8 expected=-115 actual=%0d", $signed(hybrid_y_flat[8*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[9*ACCW +: ACCW]) !== -15'sd317) begin
            $display("DIRECT_MISMATCH test=17 row=9 expected=-317 actual=%0d", $signed(direct_y_flat[9*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[9*ACCW +: ACCW]) !== -15'sd317) begin
            $display("HYBRID_MISMATCH test=17 row=9 expected=-317 actual=%0d", $signed(hybrid_y_flat[9*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[10*ACCW +: ACCW]) !== 15'sd0) begin
            $display("DIRECT_MISMATCH test=17 row=10 expected=0 actual=%0d", $signed(direct_y_flat[10*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[10*ACCW +: ACCW]) !== 15'sd28) begin
            $display("HYBRID_MISMATCH test=17 row=10 expected=28 actual=%0d", $signed(hybrid_y_flat[10*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[11*ACCW +: ACCW]) !== -15'sd162) begin
            $display("DIRECT_MISMATCH test=17 row=11 expected=-162 actual=%0d", $signed(direct_y_flat[11*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[11*ACCW +: ACCW]) !== -15'sd162) begin
            $display("HYBRID_MISMATCH test=17 row=11 expected=-162 actual=%0d", $signed(hybrid_y_flat[11*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[12*ACCW +: ACCW]) !== -15'sd897) begin
            $display("DIRECT_MISMATCH test=17 row=12 expected=-897 actual=%0d", $signed(direct_y_flat[12*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[12*ACCW +: ACCW]) !== -15'sd851) begin
            $display("HYBRID_MISMATCH test=17 row=12 expected=-851 actual=%0d", $signed(hybrid_y_flat[12*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[13*ACCW +: ACCW]) !== 15'sd36) begin
            $display("DIRECT_MISMATCH test=17 row=13 expected=36 actual=%0d", $signed(direct_y_flat[13*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[13*ACCW +: ACCW]) !== 15'sd64) begin
            $display("HYBRID_MISMATCH test=17 row=13 expected=64 actual=%0d", $signed(hybrid_y_flat[13*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[14*ACCW +: ACCW]) !== -15'sd24) begin
            $display("DIRECT_MISMATCH test=17 row=14 expected=-24 actual=%0d", $signed(direct_y_flat[14*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[14*ACCW +: ACCW]) !== 15'sd108) begin
            $display("HYBRID_MISMATCH test=17 row=14 expected=108 actual=%0d", $signed(hybrid_y_flat[14*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[15*ACCW +: ACCW]) !== 15'sd47) begin
            $display("DIRECT_MISMATCH test=17 row=15 expected=47 actual=%0d", $signed(direct_y_flat[15*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[15*ACCW +: ACCW]) !== 15'sd47) begin
            $display("HYBRID_MISMATCH test=17 row=15 expected=47 actual=%0d", $signed(hybrid_y_flat[15*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
        end
        18: begin
          if ($signed(direct_y_flat[0*ACCW +: ACCW]) !== -15'sd91) begin
            $display("DIRECT_MISMATCH test=18 row=0 expected=-91 actual=%0d", $signed(direct_y_flat[0*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[0*ACCW +: ACCW]) !== -15'sd3) begin
            $display("HYBRID_MISMATCH test=18 row=0 expected=-3 actual=%0d", $signed(hybrid_y_flat[0*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[1*ACCW +: ACCW]) !== 15'sd630) begin
            $display("DIRECT_MISMATCH test=18 row=1 expected=630 actual=%0d", $signed(direct_y_flat[1*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[1*ACCW +: ACCW]) !== 15'sd589) begin
            $display("HYBRID_MISMATCH test=18 row=1 expected=589 actual=%0d", $signed(hybrid_y_flat[1*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[2*ACCW +: ACCW]) !== -15'sd302) begin
            $display("DIRECT_MISMATCH test=18 row=2 expected=-302 actual=%0d", $signed(direct_y_flat[2*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[2*ACCW +: ACCW]) !== -15'sd343) begin
            $display("HYBRID_MISMATCH test=18 row=2 expected=-343 actual=%0d", $signed(hybrid_y_flat[2*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[3*ACCW +: ACCW]) !== 15'sd391) begin
            $display("DIRECT_MISMATCH test=18 row=3 expected=391 actual=%0d", $signed(direct_y_flat[3*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[3*ACCW +: ACCW]) !== 15'sd391) begin
            $display("HYBRID_MISMATCH test=18 row=3 expected=391 actual=%0d", $signed(hybrid_y_flat[3*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[4*ACCW +: ACCW]) !== -15'sd474) begin
            $display("DIRECT_MISMATCH test=18 row=4 expected=-474 actual=%0d", $signed(direct_y_flat[4*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[4*ACCW +: ACCW]) !== -15'sd474) begin
            $display("HYBRID_MISMATCH test=18 row=4 expected=-474 actual=%0d", $signed(hybrid_y_flat[4*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[5*ACCW +: ACCW]) !== 15'sd205) begin
            $display("DIRECT_MISMATCH test=18 row=5 expected=205 actual=%0d", $signed(direct_y_flat[5*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[5*ACCW +: ACCW]) !== 15'sd205) begin
            $display("HYBRID_MISMATCH test=18 row=5 expected=205 actual=%0d", $signed(hybrid_y_flat[5*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[6*ACCW +: ACCW]) !== -15'sd614) begin
            $display("DIRECT_MISMATCH test=18 row=6 expected=-614 actual=%0d", $signed(direct_y_flat[6*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[6*ACCW +: ACCW]) !== -15'sd614) begin
            $display("HYBRID_MISMATCH test=18 row=6 expected=-614 actual=%0d", $signed(hybrid_y_flat[6*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[7*ACCW +: ACCW]) !== -15'sd68) begin
            $display("DIRECT_MISMATCH test=18 row=7 expected=-68 actual=%0d", $signed(direct_y_flat[7*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[7*ACCW +: ACCW]) !== 15'sd7) begin
            $display("HYBRID_MISMATCH test=18 row=7 expected=7 actual=%0d", $signed(hybrid_y_flat[7*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[8*ACCW +: ACCW]) !== 15'sd175) begin
            $display("DIRECT_MISMATCH test=18 row=8 expected=175 actual=%0d", $signed(direct_y_flat[8*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[8*ACCW +: ACCW]) !== 15'sd82) begin
            $display("HYBRID_MISMATCH test=18 row=8 expected=82 actual=%0d", $signed(hybrid_y_flat[8*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[9*ACCW +: ACCW]) !== -15'sd3) begin
            $display("DIRECT_MISMATCH test=18 row=9 expected=-3 actual=%0d", $signed(direct_y_flat[9*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[9*ACCW +: ACCW]) !== -15'sd3) begin
            $display("HYBRID_MISMATCH test=18 row=9 expected=-3 actual=%0d", $signed(hybrid_y_flat[9*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[10*ACCW +: ACCW]) !== 15'sd0) begin
            $display("DIRECT_MISMATCH test=18 row=10 expected=0 actual=%0d", $signed(direct_y_flat[10*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[10*ACCW +: ACCW]) !== -15'sd5) begin
            $display("HYBRID_MISMATCH test=18 row=10 expected=-5 actual=%0d", $signed(hybrid_y_flat[10*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[11*ACCW +: ACCW]) !== -15'sd129) begin
            $display("DIRECT_MISMATCH test=18 row=11 expected=-129 actual=%0d", $signed(direct_y_flat[11*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[11*ACCW +: ACCW]) !== -15'sd129) begin
            $display("HYBRID_MISMATCH test=18 row=11 expected=-129 actual=%0d", $signed(hybrid_y_flat[11*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[12*ACCW +: ACCW]) !== 15'sd166) begin
            $display("DIRECT_MISMATCH test=18 row=12 expected=166 actual=%0d", $signed(direct_y_flat[12*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[12*ACCW +: ACCW]) !== 15'sd84) begin
            $display("HYBRID_MISMATCH test=18 row=12 expected=84 actual=%0d", $signed(hybrid_y_flat[12*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[13*ACCW +: ACCW]) !== 15'sd17) begin
            $display("DIRECT_MISMATCH test=18 row=13 expected=17 actual=%0d", $signed(direct_y_flat[13*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[13*ACCW +: ACCW]) !== 15'sd12) begin
            $display("HYBRID_MISMATCH test=18 row=13 expected=12 actual=%0d", $signed(hybrid_y_flat[13*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[14*ACCW +: ACCW]) !== -15'sd168) begin
            $display("DIRECT_MISMATCH test=18 row=14 expected=-168 actual=%0d", $signed(direct_y_flat[14*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[14*ACCW +: ACCW]) !== -15'sd14) begin
            $display("HYBRID_MISMATCH test=18 row=14 expected=-14 actual=%0d", $signed(hybrid_y_flat[14*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[15*ACCW +: ACCW]) !== -15'sd1095) begin
            $display("DIRECT_MISMATCH test=18 row=15 expected=-1095 actual=%0d", $signed(direct_y_flat[15*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[15*ACCW +: ACCW]) !== -15'sd1095) begin
            $display("HYBRID_MISMATCH test=18 row=15 expected=-1095 actual=%0d", $signed(hybrid_y_flat[15*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
        end
        19: begin
          if ($signed(direct_y_flat[0*ACCW +: ACCW]) !== -15'sd371) begin
            $display("DIRECT_MISMATCH test=19 row=0 expected=-371 actual=%0d", $signed(direct_y_flat[0*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[0*ACCW +: ACCW]) !== -15'sd327) begin
            $display("HYBRID_MISMATCH test=19 row=0 expected=-327 actual=%0d", $signed(hybrid_y_flat[0*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[1*ACCW +: ACCW]) !== -15'sd542) begin
            $display("DIRECT_MISMATCH test=19 row=1 expected=-542 actual=%0d", $signed(direct_y_flat[1*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[1*ACCW +: ACCW]) !== -15'sd506) begin
            $display("HYBRID_MISMATCH test=19 row=1 expected=-506 actual=%0d", $signed(hybrid_y_flat[1*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[2*ACCW +: ACCW]) !== -15'sd94) begin
            $display("DIRECT_MISMATCH test=19 row=2 expected=-94 actual=%0d", $signed(direct_y_flat[2*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[2*ACCW +: ACCW]) !== -15'sd58) begin
            $display("HYBRID_MISMATCH test=19 row=2 expected=-58 actual=%0d", $signed(hybrid_y_flat[2*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[3*ACCW +: ACCW]) !== -15'sd723) begin
            $display("DIRECT_MISMATCH test=19 row=3 expected=-723 actual=%0d", $signed(direct_y_flat[3*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[3*ACCW +: ACCW]) !== -15'sd723) begin
            $display("HYBRID_MISMATCH test=19 row=3 expected=-723 actual=%0d", $signed(hybrid_y_flat[3*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[4*ACCW +: ACCW]) !== 15'sd251) begin
            $display("DIRECT_MISMATCH test=19 row=4 expected=251 actual=%0d", $signed(direct_y_flat[4*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[4*ACCW +: ACCW]) !== 15'sd251) begin
            $display("HYBRID_MISMATCH test=19 row=4 expected=251 actual=%0d", $signed(hybrid_y_flat[4*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[5*ACCW +: ACCW]) !== 15'sd32) begin
            $display("DIRECT_MISMATCH test=19 row=5 expected=32 actual=%0d", $signed(direct_y_flat[5*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[5*ACCW +: ACCW]) !== 15'sd32) begin
            $display("HYBRID_MISMATCH test=19 row=5 expected=32 actual=%0d", $signed(hybrid_y_flat[5*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[6*ACCW +: ACCW]) !== -15'sd387) begin
            $display("DIRECT_MISMATCH test=19 row=6 expected=-387 actual=%0d", $signed(direct_y_flat[6*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[6*ACCW +: ACCW]) !== -15'sd387) begin
            $display("HYBRID_MISMATCH test=19 row=6 expected=-387 actual=%0d", $signed(hybrid_y_flat[6*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[7*ACCW +: ACCW]) !== -15'sd250) begin
            $display("DIRECT_MISMATCH test=19 row=7 expected=-250 actual=%0d", $signed(direct_y_flat[7*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[7*ACCW +: ACCW]) !== -15'sd354) begin
            $display("HYBRID_MISMATCH test=19 row=7 expected=-354 actual=%0d", $signed(hybrid_y_flat[7*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[8*ACCW +: ACCW]) !== -15'sd215) begin
            $display("DIRECT_MISMATCH test=19 row=8 expected=-215 actual=%0d", $signed(direct_y_flat[8*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[8*ACCW +: ACCW]) !== -15'sd38) begin
            $display("HYBRID_MISMATCH test=19 row=8 expected=-38 actual=%0d", $signed(hybrid_y_flat[8*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[9*ACCW +: ACCW]) !== -15'sd313) begin
            $display("DIRECT_MISMATCH test=19 row=9 expected=-313 actual=%0d", $signed(direct_y_flat[9*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[9*ACCW +: ACCW]) !== -15'sd313) begin
            $display("HYBRID_MISMATCH test=19 row=9 expected=-313 actual=%0d", $signed(hybrid_y_flat[9*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[10*ACCW +: ACCW]) !== 15'sd0) begin
            $display("DIRECT_MISMATCH test=19 row=10 expected=0 actual=%0d", $signed(direct_y_flat[10*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[10*ACCW +: ACCW]) !== 15'sd23) begin
            $display("HYBRID_MISMATCH test=19 row=10 expected=23 actual=%0d", $signed(hybrid_y_flat[10*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[11*ACCW +: ACCW]) !== 15'sd310) begin
            $display("DIRECT_MISMATCH test=19 row=11 expected=310 actual=%0d", $signed(direct_y_flat[11*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[11*ACCW +: ACCW]) !== 15'sd310) begin
            $display("HYBRID_MISMATCH test=19 row=11 expected=310 actual=%0d", $signed(hybrid_y_flat[11*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[12*ACCW +: ACCW]) !== 15'sd351) begin
            $display("DIRECT_MISMATCH test=19 row=12 expected=351 actual=%0d", $signed(direct_y_flat[12*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[12*ACCW +: ACCW]) !== 15'sd363) begin
            $display("HYBRID_MISMATCH test=19 row=12 expected=363 actual=%0d", $signed(hybrid_y_flat[12*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[13*ACCW +: ACCW]) !== -15'sd36) begin
            $display("DIRECT_MISMATCH test=19 row=13 expected=-36 actual=%0d", $signed(direct_y_flat[13*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[13*ACCW +: ACCW]) !== -15'sd13) begin
            $display("HYBRID_MISMATCH test=19 row=13 expected=-13 actual=%0d", $signed(hybrid_y_flat[13*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[14*ACCW +: ACCW]) !== -15'sd49) begin
            $display("DIRECT_MISMATCH test=19 row=14 expected=-49 actual=%0d", $signed(direct_y_flat[14*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[14*ACCW +: ACCW]) !== -15'sd93) begin
            $display("HYBRID_MISMATCH test=19 row=14 expected=-93 actual=%0d", $signed(hybrid_y_flat[14*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[15*ACCW +: ACCW]) !== -15'sd482) begin
            $display("DIRECT_MISMATCH test=19 row=15 expected=-482 actual=%0d", $signed(direct_y_flat[15*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[15*ACCW +: ACCW]) !== -15'sd482) begin
            $display("HYBRID_MISMATCH test=19 row=15 expected=-482 actual=%0d", $signed(hybrid_y_flat[15*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
        end
        20: begin
          if ($signed(direct_y_flat[0*ACCW +: ACCW]) !== 15'sd14) begin
            $display("DIRECT_MISMATCH test=20 row=0 expected=14 actual=%0d", $signed(direct_y_flat[0*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[0*ACCW +: ACCW]) !== 15'sd104) begin
            $display("HYBRID_MISMATCH test=20 row=0 expected=104 actual=%0d", $signed(hybrid_y_flat[0*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[1*ACCW +: ACCW]) !== -15'sd197) begin
            $display("DIRECT_MISMATCH test=20 row=1 expected=-197 actual=%0d", $signed(direct_y_flat[1*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[1*ACCW +: ACCW]) !== -15'sd190) begin
            $display("HYBRID_MISMATCH test=20 row=1 expected=-190 actual=%0d", $signed(hybrid_y_flat[1*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[2*ACCW +: ACCW]) !== 15'sd228) begin
            $display("DIRECT_MISMATCH test=20 row=2 expected=228 actual=%0d", $signed(direct_y_flat[2*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[2*ACCW +: ACCW]) !== 15'sd235) begin
            $display("HYBRID_MISMATCH test=20 row=2 expected=235 actual=%0d", $signed(hybrid_y_flat[2*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[3*ACCW +: ACCW]) !== -15'sd164) begin
            $display("DIRECT_MISMATCH test=20 row=3 expected=-164 actual=%0d", $signed(direct_y_flat[3*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[3*ACCW +: ACCW]) !== -15'sd164) begin
            $display("HYBRID_MISMATCH test=20 row=3 expected=-164 actual=%0d", $signed(hybrid_y_flat[3*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[4*ACCW +: ACCW]) !== 15'sd64) begin
            $display("DIRECT_MISMATCH test=20 row=4 expected=64 actual=%0d", $signed(direct_y_flat[4*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[4*ACCW +: ACCW]) !== 15'sd64) begin
            $display("HYBRID_MISMATCH test=20 row=4 expected=64 actual=%0d", $signed(hybrid_y_flat[4*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[5*ACCW +: ACCW]) !== -15'sd441) begin
            $display("DIRECT_MISMATCH test=20 row=5 expected=-441 actual=%0d", $signed(direct_y_flat[5*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[5*ACCW +: ACCW]) !== -15'sd441) begin
            $display("HYBRID_MISMATCH test=20 row=5 expected=-441 actual=%0d", $signed(hybrid_y_flat[5*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[6*ACCW +: ACCW]) !== -15'sd5) begin
            $display("DIRECT_MISMATCH test=20 row=6 expected=-5 actual=%0d", $signed(direct_y_flat[6*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[6*ACCW +: ACCW]) !== -15'sd5) begin
            $display("HYBRID_MISMATCH test=20 row=6 expected=-5 actual=%0d", $signed(hybrid_y_flat[6*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[7*ACCW +: ACCW]) !== 15'sd327) begin
            $display("DIRECT_MISMATCH test=20 row=7 expected=327 actual=%0d", $signed(direct_y_flat[7*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[7*ACCW +: ACCW]) !== 15'sd381) begin
            $display("HYBRID_MISMATCH test=20 row=7 expected=381 actual=%0d", $signed(hybrid_y_flat[7*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[8*ACCW +: ACCW]) !== -15'sd99) begin
            $display("DIRECT_MISMATCH test=20 row=8 expected=-99 actual=%0d", $signed(direct_y_flat[8*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[8*ACCW +: ACCW]) !== 15'sd236) begin
            $display("HYBRID_MISMATCH test=20 row=8 expected=236 actual=%0d", $signed(hybrid_y_flat[8*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[9*ACCW +: ACCW]) !== 15'sd1154) begin
            $display("DIRECT_MISMATCH test=20 row=9 expected=1154 actual=%0d", $signed(direct_y_flat[9*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[9*ACCW +: ACCW]) !== 15'sd1154) begin
            $display("HYBRID_MISMATCH test=20 row=9 expected=1154 actual=%0d", $signed(hybrid_y_flat[9*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[10*ACCW +: ACCW]) !== 15'sd0) begin
            $display("DIRECT_MISMATCH test=20 row=10 expected=0 actual=%0d", $signed(direct_y_flat[10*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[10*ACCW +: ACCW]) !== 15'sd294) begin
            $display("HYBRID_MISMATCH test=20 row=10 expected=294 actual=%0d", $signed(hybrid_y_flat[10*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[11*ACCW +: ACCW]) !== 15'sd746) begin
            $display("DIRECT_MISMATCH test=20 row=11 expected=746 actual=%0d", $signed(direct_y_flat[11*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[11*ACCW +: ACCW]) !== 15'sd746) begin
            $display("HYBRID_MISMATCH test=20 row=11 expected=746 actual=%0d", $signed(hybrid_y_flat[11*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[12*ACCW +: ACCW]) !== 15'sd126) begin
            $display("DIRECT_MISMATCH test=20 row=12 expected=126 actual=%0d", $signed(direct_y_flat[12*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[12*ACCW +: ACCW]) !== 15'sd161) begin
            $display("HYBRID_MISMATCH test=20 row=12 expected=161 actual=%0d", $signed(hybrid_y_flat[12*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[13*ACCW +: ACCW]) !== -15'sd34) begin
            $display("DIRECT_MISMATCH test=20 row=13 expected=-34 actual=%0d", $signed(direct_y_flat[13*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[13*ACCW +: ACCW]) !== 15'sd260) begin
            $display("HYBRID_MISMATCH test=20 row=13 expected=260 actual=%0d", $signed(hybrid_y_flat[13*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[14*ACCW +: ACCW]) !== -15'sd49) begin
            $display("DIRECT_MISMATCH test=20 row=14 expected=-49 actual=%0d", $signed(direct_y_flat[14*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[14*ACCW +: ACCW]) !== 15'sd223) begin
            $display("HYBRID_MISMATCH test=20 row=14 expected=223 actual=%0d", $signed(hybrid_y_flat[14*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[15*ACCW +: ACCW]) !== 15'sd757) begin
            $display("DIRECT_MISMATCH test=20 row=15 expected=757 actual=%0d", $signed(direct_y_flat[15*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[15*ACCW +: ACCW]) !== 15'sd757) begin
            $display("HYBRID_MISMATCH test=20 row=15 expected=757 actual=%0d", $signed(hybrid_y_flat[15*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
        end
        21: begin
          if ($signed(direct_y_flat[0*ACCW +: ACCW]) !== -15'sd661) begin
            $display("DIRECT_MISMATCH test=21 row=0 expected=-661 actual=%0d", $signed(direct_y_flat[0*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[0*ACCW +: ACCW]) !== -15'sd587) begin
            $display("HYBRID_MISMATCH test=21 row=0 expected=-587 actual=%0d", $signed(hybrid_y_flat[0*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[1*ACCW +: ACCW]) !== 15'sd1010) begin
            $display("DIRECT_MISMATCH test=21 row=1 expected=1010 actual=%0d", $signed(direct_y_flat[1*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[1*ACCW +: ACCW]) !== 15'sd1107) begin
            $display("HYBRID_MISMATCH test=21 row=1 expected=1107 actual=%0d", $signed(hybrid_y_flat[1*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[2*ACCW +: ACCW]) !== -15'sd1493) begin
            $display("DIRECT_MISMATCH test=21 row=2 expected=-1493 actual=%0d", $signed(direct_y_flat[2*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[2*ACCW +: ACCW]) !== -15'sd1396) begin
            $display("HYBRID_MISMATCH test=21 row=2 expected=-1396 actual=%0d", $signed(hybrid_y_flat[2*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[3*ACCW +: ACCW]) !== -15'sd421) begin
            $display("DIRECT_MISMATCH test=21 row=3 expected=-421 actual=%0d", $signed(direct_y_flat[3*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[3*ACCW +: ACCW]) !== -15'sd421) begin
            $display("HYBRID_MISMATCH test=21 row=3 expected=-421 actual=%0d", $signed(hybrid_y_flat[3*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[4*ACCW +: ACCW]) !== 15'sd100) begin
            $display("DIRECT_MISMATCH test=21 row=4 expected=100 actual=%0d", $signed(direct_y_flat[4*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[4*ACCW +: ACCW]) !== 15'sd100) begin
            $display("HYBRID_MISMATCH test=21 row=4 expected=100 actual=%0d", $signed(hybrid_y_flat[4*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[5*ACCW +: ACCW]) !== 15'sd642) begin
            $display("DIRECT_MISMATCH test=21 row=5 expected=642 actual=%0d", $signed(direct_y_flat[5*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[5*ACCW +: ACCW]) !== 15'sd642) begin
            $display("HYBRID_MISMATCH test=21 row=5 expected=642 actual=%0d", $signed(hybrid_y_flat[5*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[6*ACCW +: ACCW]) !== -15'sd927) begin
            $display("DIRECT_MISMATCH test=21 row=6 expected=-927 actual=%0d", $signed(direct_y_flat[6*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[6*ACCW +: ACCW]) !== -15'sd927) begin
            $display("HYBRID_MISMATCH test=21 row=6 expected=-927 actual=%0d", $signed(hybrid_y_flat[6*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[7*ACCW +: ACCW]) !== -15'sd82) begin
            $display("DIRECT_MISMATCH test=21 row=7 expected=-82 actual=%0d", $signed(direct_y_flat[7*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[7*ACCW +: ACCW]) !== -15'sd41) begin
            $display("HYBRID_MISMATCH test=21 row=7 expected=-41 actual=%0d", $signed(hybrid_y_flat[7*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[8*ACCW +: ACCW]) !== 15'sd119) begin
            $display("DIRECT_MISMATCH test=21 row=8 expected=119 actual=%0d", $signed(direct_y_flat[8*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[8*ACCW +: ACCW]) !== 15'sd202) begin
            $display("HYBRID_MISMATCH test=21 row=8 expected=202 actual=%0d", $signed(hybrid_y_flat[8*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[9*ACCW +: ACCW]) !== 15'sd1143) begin
            $display("DIRECT_MISMATCH test=21 row=9 expected=1143 actual=%0d", $signed(direct_y_flat[9*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[9*ACCW +: ACCW]) !== 15'sd1143) begin
            $display("HYBRID_MISMATCH test=21 row=9 expected=1143 actual=%0d", $signed(hybrid_y_flat[9*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[10*ACCW +: ACCW]) !== 15'sd0) begin
            $display("DIRECT_MISMATCH test=21 row=10 expected=0 actual=%0d", $signed(direct_y_flat[10*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[10*ACCW +: ACCW]) !== 15'sd22) begin
            $display("HYBRID_MISMATCH test=21 row=10 expected=22 actual=%0d", $signed(hybrid_y_flat[10*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[11*ACCW +: ACCW]) !== 15'sd176) begin
            $display("DIRECT_MISMATCH test=21 row=11 expected=176 actual=%0d", $signed(direct_y_flat[11*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[11*ACCW +: ACCW]) !== 15'sd176) begin
            $display("HYBRID_MISMATCH test=21 row=11 expected=176 actual=%0d", $signed(hybrid_y_flat[11*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[12*ACCW +: ACCW]) !== 15'sd1483) begin
            $display("DIRECT_MISMATCH test=21 row=12 expected=1483 actual=%0d", $signed(direct_y_flat[12*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[12*ACCW +: ACCW]) !== 15'sd1601) begin
            $display("HYBRID_MISMATCH test=21 row=12 expected=1601 actual=%0d", $signed(hybrid_y_flat[12*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[13*ACCW +: ACCW]) !== 15'sd61) begin
            $display("DIRECT_MISMATCH test=21 row=13 expected=61 actual=%0d", $signed(direct_y_flat[13*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[13*ACCW +: ACCW]) !== 15'sd83) begin
            $display("HYBRID_MISMATCH test=21 row=13 expected=83 actual=%0d", $signed(hybrid_y_flat[13*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[14*ACCW +: ACCW]) !== 15'sd134) begin
            $display("DIRECT_MISMATCH test=21 row=14 expected=134 actual=%0d", $signed(direct_y_flat[14*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[14*ACCW +: ACCW]) !== 15'sd189) begin
            $display("HYBRID_MISMATCH test=21 row=14 expected=189 actual=%0d", $signed(hybrid_y_flat[14*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[15*ACCW +: ACCW]) !== 15'sd911) begin
            $display("DIRECT_MISMATCH test=21 row=15 expected=911 actual=%0d", $signed(direct_y_flat[15*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[15*ACCW +: ACCW]) !== 15'sd911) begin
            $display("HYBRID_MISMATCH test=21 row=15 expected=911 actual=%0d", $signed(hybrid_y_flat[15*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
        end
        22: begin
          if ($signed(direct_y_flat[0*ACCW +: ACCW]) !== 15'sd227) begin
            $display("DIRECT_MISMATCH test=22 row=0 expected=227 actual=%0d", $signed(direct_y_flat[0*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[0*ACCW +: ACCW]) !== 15'sd166) begin
            $display("HYBRID_MISMATCH test=22 row=0 expected=166 actual=%0d", $signed(hybrid_y_flat[0*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[1*ACCW +: ACCW]) !== -15'sd1128) begin
            $display("DIRECT_MISMATCH test=22 row=1 expected=-1128 actual=%0d", $signed(direct_y_flat[1*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[1*ACCW +: ACCW]) !== -15'sd1011) begin
            $display("HYBRID_MISMATCH test=22 row=1 expected=-1011 actual=%0d", $signed(hybrid_y_flat[1*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[2*ACCW +: ACCW]) !== 15'sd479) begin
            $display("DIRECT_MISMATCH test=22 row=2 expected=479 actual=%0d", $signed(direct_y_flat[2*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[2*ACCW +: ACCW]) !== 15'sd596) begin
            $display("HYBRID_MISMATCH test=22 row=2 expected=596 actual=%0d", $signed(hybrid_y_flat[2*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[3*ACCW +: ACCW]) !== 15'sd103) begin
            $display("DIRECT_MISMATCH test=22 row=3 expected=103 actual=%0d", $signed(direct_y_flat[3*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[3*ACCW +: ACCW]) !== 15'sd103) begin
            $display("HYBRID_MISMATCH test=22 row=3 expected=103 actual=%0d", $signed(hybrid_y_flat[3*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[4*ACCW +: ACCW]) !== 15'sd540) begin
            $display("DIRECT_MISMATCH test=22 row=4 expected=540 actual=%0d", $signed(direct_y_flat[4*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[4*ACCW +: ACCW]) !== 15'sd540) begin
            $display("HYBRID_MISMATCH test=22 row=4 expected=540 actual=%0d", $signed(hybrid_y_flat[4*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[5*ACCW +: ACCW]) !== 15'sd314) begin
            $display("DIRECT_MISMATCH test=22 row=5 expected=314 actual=%0d", $signed(direct_y_flat[5*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[5*ACCW +: ACCW]) !== 15'sd314) begin
            $display("HYBRID_MISMATCH test=22 row=5 expected=314 actual=%0d", $signed(hybrid_y_flat[5*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[6*ACCW +: ACCW]) !== 15'sd56) begin
            $display("DIRECT_MISMATCH test=22 row=6 expected=56 actual=%0d", $signed(direct_y_flat[6*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[6*ACCW +: ACCW]) !== 15'sd56) begin
            $display("HYBRID_MISMATCH test=22 row=6 expected=56 actual=%0d", $signed(hybrid_y_flat[6*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[7*ACCW +: ACCW]) !== 15'sd723) begin
            $display("DIRECT_MISMATCH test=22 row=7 expected=723 actual=%0d", $signed(direct_y_flat[7*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[7*ACCW +: ACCW]) !== 15'sd751) begin
            $display("HYBRID_MISMATCH test=22 row=7 expected=751 actual=%0d", $signed(hybrid_y_flat[7*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[8*ACCW +: ACCW]) !== 15'sd295) begin
            $display("DIRECT_MISMATCH test=22 row=8 expected=295 actual=%0d", $signed(direct_y_flat[8*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[8*ACCW +: ACCW]) !== 15'sd277) begin
            $display("HYBRID_MISMATCH test=22 row=8 expected=277 actual=%0d", $signed(hybrid_y_flat[8*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[9*ACCW +: ACCW]) !== 15'sd92) begin
            $display("DIRECT_MISMATCH test=22 row=9 expected=92 actual=%0d", $signed(direct_y_flat[9*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[9*ACCW +: ACCW]) !== 15'sd92) begin
            $display("HYBRID_MISMATCH test=22 row=9 expected=92 actual=%0d", $signed(hybrid_y_flat[9*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[10*ACCW +: ACCW]) !== 15'sd0) begin
            $display("DIRECT_MISMATCH test=22 row=10 expected=0 actual=%0d", $signed(direct_y_flat[10*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[10*ACCW +: ACCW]) !== 15'sd222) begin
            $display("HYBRID_MISMATCH test=22 row=10 expected=222 actual=%0d", $signed(hybrid_y_flat[10*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[11*ACCW +: ACCW]) !== 15'sd485) begin
            $display("DIRECT_MISMATCH test=22 row=11 expected=485 actual=%0d", $signed(direct_y_flat[11*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[11*ACCW +: ACCW]) !== 15'sd485) begin
            $display("HYBRID_MISMATCH test=22 row=11 expected=485 actual=%0d", $signed(hybrid_y_flat[11*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[12*ACCW +: ACCW]) !== -15'sd461) begin
            $display("DIRECT_MISMATCH test=22 row=12 expected=-461 actual=%0d", $signed(direct_y_flat[12*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[12*ACCW +: ACCW]) !== -15'sd553) begin
            $display("HYBRID_MISMATCH test=22 row=12 expected=-553 actual=%0d", $signed(hybrid_y_flat[12*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[13*ACCW +: ACCW]) !== 15'sd121) begin
            $display("DIRECT_MISMATCH test=22 row=13 expected=121 actual=%0d", $signed(direct_y_flat[13*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[13*ACCW +: ACCW]) !== 15'sd343) begin
            $display("HYBRID_MISMATCH test=22 row=13 expected=343 actual=%0d", $signed(hybrid_y_flat[13*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[14*ACCW +: ACCW]) !== 15'sd230) begin
            $display("DIRECT_MISMATCH test=22 row=14 expected=230 actual=%0d", $signed(direct_y_flat[14*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[14*ACCW +: ACCW]) !== 15'sd208) begin
            $display("HYBRID_MISMATCH test=22 row=14 expected=208 actual=%0d", $signed(hybrid_y_flat[14*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[15*ACCW +: ACCW]) !== 15'sd657) begin
            $display("DIRECT_MISMATCH test=22 row=15 expected=657 actual=%0d", $signed(direct_y_flat[15*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[15*ACCW +: ACCW]) !== 15'sd657) begin
            $display("HYBRID_MISMATCH test=22 row=15 expected=657 actual=%0d", $signed(hybrid_y_flat[15*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
        end
        23: begin
          if ($signed(direct_y_flat[0*ACCW +: ACCW]) !== -15'sd21) begin
            $display("DIRECT_MISMATCH test=23 row=0 expected=-21 actual=%0d", $signed(direct_y_flat[0*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[0*ACCW +: ACCW]) !== -15'sd14) begin
            $display("HYBRID_MISMATCH test=23 row=0 expected=-14 actual=%0d", $signed(hybrid_y_flat[0*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[1*ACCW +: ACCW]) !== 15'sd51) begin
            $display("DIRECT_MISMATCH test=23 row=1 expected=51 actual=%0d", $signed(direct_y_flat[1*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[1*ACCW +: ACCW]) !== 15'sd145) begin
            $display("HYBRID_MISMATCH test=23 row=1 expected=145 actual=%0d", $signed(hybrid_y_flat[1*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[2*ACCW +: ACCW]) !== -15'sd451) begin
            $display("DIRECT_MISMATCH test=23 row=2 expected=-451 actual=%0d", $signed(direct_y_flat[2*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[2*ACCW +: ACCW]) !== -15'sd357) begin
            $display("HYBRID_MISMATCH test=23 row=2 expected=-357 actual=%0d", $signed(hybrid_y_flat[2*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[3*ACCW +: ACCW]) !== -15'sd164) begin
            $display("DIRECT_MISMATCH test=23 row=3 expected=-164 actual=%0d", $signed(direct_y_flat[3*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[3*ACCW +: ACCW]) !== -15'sd164) begin
            $display("HYBRID_MISMATCH test=23 row=3 expected=-164 actual=%0d", $signed(hybrid_y_flat[3*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[4*ACCW +: ACCW]) !== -15'sd974) begin
            $display("DIRECT_MISMATCH test=23 row=4 expected=-974 actual=%0d", $signed(direct_y_flat[4*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[4*ACCW +: ACCW]) !== -15'sd974) begin
            $display("HYBRID_MISMATCH test=23 row=4 expected=-974 actual=%0d", $signed(hybrid_y_flat[4*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[5*ACCW +: ACCW]) !== -15'sd50) begin
            $display("DIRECT_MISMATCH test=23 row=5 expected=-50 actual=%0d", $signed(direct_y_flat[5*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[5*ACCW +: ACCW]) !== -15'sd50) begin
            $display("HYBRID_MISMATCH test=23 row=5 expected=-50 actual=%0d", $signed(hybrid_y_flat[5*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[6*ACCW +: ACCW]) !== -15'sd77) begin
            $display("DIRECT_MISMATCH test=23 row=6 expected=-77 actual=%0d", $signed(direct_y_flat[6*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[6*ACCW +: ACCW]) !== -15'sd77) begin
            $display("HYBRID_MISMATCH test=23 row=6 expected=-77 actual=%0d", $signed(hybrid_y_flat[6*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[7*ACCW +: ACCW]) !== 15'sd360) begin
            $display("DIRECT_MISMATCH test=23 row=7 expected=360 actual=%0d", $signed(direct_y_flat[7*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[7*ACCW +: ACCW]) !== 15'sd272) begin
            $display("HYBRID_MISMATCH test=23 row=7 expected=272 actual=%0d", $signed(hybrid_y_flat[7*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[8*ACCW +: ACCW]) !== 15'sd222) begin
            $display("DIRECT_MISMATCH test=23 row=8 expected=222 actual=%0d", $signed(direct_y_flat[8*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[8*ACCW +: ACCW]) !== 15'sd193) begin
            $display("HYBRID_MISMATCH test=23 row=8 expected=193 actual=%0d", $signed(hybrid_y_flat[8*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[9*ACCW +: ACCW]) !== 15'sd1387) begin
            $display("DIRECT_MISMATCH test=23 row=9 expected=1387 actual=%0d", $signed(direct_y_flat[9*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[9*ACCW +: ACCW]) !== 15'sd1387) begin
            $display("HYBRID_MISMATCH test=23 row=9 expected=1387 actual=%0d", $signed(hybrid_y_flat[9*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[10*ACCW +: ACCW]) !== 15'sd0) begin
            $display("DIRECT_MISMATCH test=23 row=10 expected=0 actual=%0d", $signed(direct_y_flat[10*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[10*ACCW +: ACCW]) !== -15'sd68) begin
            $display("HYBRID_MISMATCH test=23 row=10 expected=-68 actual=%0d", $signed(hybrid_y_flat[10*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[11*ACCW +: ACCW]) !== 15'sd433) begin
            $display("DIRECT_MISMATCH test=23 row=11 expected=433 actual=%0d", $signed(direct_y_flat[11*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[11*ACCW +: ACCW]) !== 15'sd433) begin
            $display("HYBRID_MISMATCH test=23 row=11 expected=433 actual=%0d", $signed(hybrid_y_flat[11*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[12*ACCW +: ACCW]) !== 15'sd1161) begin
            $display("DIRECT_MISMATCH test=23 row=12 expected=1161 actual=%0d", $signed(direct_y_flat[12*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[12*ACCW +: ACCW]) !== 15'sd1036) begin
            $display("HYBRID_MISMATCH test=23 row=12 expected=1036 actual=%0d", $signed(hybrid_y_flat[12*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[13*ACCW +: ACCW]) !== -15'sd18) begin
            $display("DIRECT_MISMATCH test=23 row=13 expected=-18 actual=%0d", $signed(direct_y_flat[13*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[13*ACCW +: ACCW]) !== -15'sd86) begin
            $display("HYBRID_MISMATCH test=23 row=13 expected=-86 actual=%0d", $signed(hybrid_y_flat[13*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[14*ACCW +: ACCW]) !== 15'sd466) begin
            $display("DIRECT_MISMATCH test=23 row=14 expected=466 actual=%0d", $signed(direct_y_flat[14*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[14*ACCW +: ACCW]) !== 15'sd391) begin
            $display("HYBRID_MISMATCH test=23 row=14 expected=391 actual=%0d", $signed(hybrid_y_flat[14*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[15*ACCW +: ACCW]) !== 15'sd742) begin
            $display("DIRECT_MISMATCH test=23 row=15 expected=742 actual=%0d", $signed(direct_y_flat[15*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[15*ACCW +: ACCW]) !== 15'sd742) begin
            $display("HYBRID_MISMATCH test=23 row=15 expected=742 actual=%0d", $signed(hybrid_y_flat[15*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
        end
        24: begin
          if ($signed(direct_y_flat[0*ACCW +: ACCW]) !== 15'sd30) begin
            $display("DIRECT_MISMATCH test=24 row=0 expected=30 actual=%0d", $signed(direct_y_flat[0*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[0*ACCW +: ACCW]) !== 15'sd8) begin
            $display("HYBRID_MISMATCH test=24 row=0 expected=8 actual=%0d", $signed(hybrid_y_flat[0*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[1*ACCW +: ACCW]) !== 15'sd83) begin
            $display("DIRECT_MISMATCH test=24 row=1 expected=83 actual=%0d", $signed(direct_y_flat[1*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[1*ACCW +: ACCW]) !== 15'sd149) begin
            $display("HYBRID_MISMATCH test=24 row=1 expected=149 actual=%0d", $signed(hybrid_y_flat[1*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[2*ACCW +: ACCW]) !== 15'sd663) begin
            $display("DIRECT_MISMATCH test=24 row=2 expected=663 actual=%0d", $signed(direct_y_flat[2*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[2*ACCW +: ACCW]) !== 15'sd729) begin
            $display("HYBRID_MISMATCH test=24 row=2 expected=729 actual=%0d", $signed(hybrid_y_flat[2*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[3*ACCW +: ACCW]) !== -15'sd59) begin
            $display("DIRECT_MISMATCH test=24 row=3 expected=-59 actual=%0d", $signed(direct_y_flat[3*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[3*ACCW +: ACCW]) !== -15'sd59) begin
            $display("HYBRID_MISMATCH test=24 row=3 expected=-59 actual=%0d", $signed(hybrid_y_flat[3*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[4*ACCW +: ACCW]) !== -15'sd432) begin
            $display("DIRECT_MISMATCH test=24 row=4 expected=-432 actual=%0d", $signed(direct_y_flat[4*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[4*ACCW +: ACCW]) !== -15'sd432) begin
            $display("HYBRID_MISMATCH test=24 row=4 expected=-432 actual=%0d", $signed(hybrid_y_flat[4*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[5*ACCW +: ACCW]) !== 15'sd257) begin
            $display("DIRECT_MISMATCH test=24 row=5 expected=257 actual=%0d", $signed(direct_y_flat[5*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[5*ACCW +: ACCW]) !== 15'sd257) begin
            $display("HYBRID_MISMATCH test=24 row=5 expected=257 actual=%0d", $signed(hybrid_y_flat[5*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[6*ACCW +: ACCW]) !== 15'sd444) begin
            $display("DIRECT_MISMATCH test=24 row=6 expected=444 actual=%0d", $signed(direct_y_flat[6*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[6*ACCW +: ACCW]) !== 15'sd444) begin
            $display("HYBRID_MISMATCH test=24 row=6 expected=444 actual=%0d", $signed(hybrid_y_flat[6*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[7*ACCW +: ACCW]) !== 15'sd154) begin
            $display("DIRECT_MISMATCH test=24 row=7 expected=154 actual=%0d", $signed(direct_y_flat[7*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[7*ACCW +: ACCW]) !== 15'sd127) begin
            $display("HYBRID_MISMATCH test=24 row=7 expected=127 actual=%0d", $signed(hybrid_y_flat[7*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[8*ACCW +: ACCW]) !== 15'sd177) begin
            $display("DIRECT_MISMATCH test=24 row=8 expected=177 actual=%0d", $signed(direct_y_flat[8*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[8*ACCW +: ACCW]) !== 15'sd17) begin
            $display("HYBRID_MISMATCH test=24 row=8 expected=17 actual=%0d", $signed(hybrid_y_flat[8*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[9*ACCW +: ACCW]) !== 15'sd274) begin
            $display("DIRECT_MISMATCH test=24 row=9 expected=274 actual=%0d", $signed(direct_y_flat[9*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[9*ACCW +: ACCW]) !== 15'sd274) begin
            $display("HYBRID_MISMATCH test=24 row=9 expected=274 actual=%0d", $signed(hybrid_y_flat[9*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[10*ACCW +: ACCW]) !== 15'sd0) begin
            $display("DIRECT_MISMATCH test=24 row=10 expected=0 actual=%0d", $signed(direct_y_flat[10*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[10*ACCW +: ACCW]) !== -15'sd141) begin
            $display("HYBRID_MISMATCH test=24 row=10 expected=-141 actual=%0d", $signed(hybrid_y_flat[10*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[11*ACCW +: ACCW]) !== 15'sd172) begin
            $display("DIRECT_MISMATCH test=24 row=11 expected=172 actual=%0d", $signed(direct_y_flat[11*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[11*ACCW +: ACCW]) !== 15'sd172) begin
            $display("HYBRID_MISMATCH test=24 row=11 expected=172 actual=%0d", $signed(hybrid_y_flat[11*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[12*ACCW +: ACCW]) !== -15'sd199) begin
            $display("DIRECT_MISMATCH test=24 row=12 expected=-199 actual=%0d", $signed(direct_y_flat[12*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[12*ACCW +: ACCW]) !== -15'sd296) begin
            $display("HYBRID_MISMATCH test=24 row=12 expected=-296 actual=%0d", $signed(hybrid_y_flat[12*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[13*ACCW +: ACCW]) !== 15'sd16) begin
            $display("DIRECT_MISMATCH test=24 row=13 expected=16 actual=%0d", $signed(direct_y_flat[13*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[13*ACCW +: ACCW]) !== -15'sd125) begin
            $display("HYBRID_MISMATCH test=24 row=13 expected=-125 actual=%0d", $signed(hybrid_y_flat[13*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[14*ACCW +: ACCW]) !== -15'sd324) begin
            $display("DIRECT_MISMATCH test=24 row=14 expected=-324 actual=%0d", $signed(direct_y_flat[14*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[14*ACCW +: ACCW]) !== -15'sd478) begin
            $display("HYBRID_MISMATCH test=24 row=14 expected=-478 actual=%0d", $signed(hybrid_y_flat[14*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(direct_y_flat[15*ACCW +: ACCW]) !== -15'sd441) begin
            $display("DIRECT_MISMATCH test=24 row=15 expected=-441 actual=%0d", $signed(direct_y_flat[15*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
          if ($signed(hybrid_y_flat[15*ACCW +: ACCW]) !== -15'sd441) begin
            $display("HYBRID_MISMATCH test=24 row=15 expected=-441 actual=%0d", $signed(hybrid_y_flat[15*ACCW +: ACCW]));
            $fatal(1);
          end
          comparisons = comparisons + 1;
        end
        default: $fatal(1, "invalid test id");
      endcase
    end
  endtask

  integer test_id;
  integer group_id;
  initial begin
    gg_clk = 1'b0;
    gg_rst_n = 1'b0;
    i_w_start = 1'b0;
    i_w_valid = 1'b0;
    i_w_x_flat = {D*XW{1'b0}};
    comparisons = 0;
    repeat (3) @(posedge gg_clk);
    #1 gg_rst_n = 1'b1;
    for (test_id = 0; test_id < TESTS; test_id = test_id + 1) begin
      for (group_id = 0; group_id < GROUPS; group_id = group_id + 1) begin
        @(negedge gg_clk);
        i_w_start = (group_id == 0);
        i_w_valid = 1'b1;
        load_group(test_id, group_id);
        @(posedge gg_clk);
        #1;
        if (group_id + 1 < GROUPS) begin
          if (direct_valid !== 1'b0 || hybrid_valid !== 1'b0) begin
            $display("EARLY_VALID test=%0d group=%0d", test_id, group_id);
            $fatal(1);
          end
        end else begin
          check_result(test_id);
        end
      end
      @(negedge gg_clk);
      i_w_start = 1'b0;
      i_w_valid = 1'b0;
      i_w_x_flat = {D*XW{1'b0}};
      @(posedge gg_clk);
      #1;
      if (direct_valid !== 1'b0 || hybrid_valid !== 1'b0) begin
        $display("VALID_NOT_PULSE test=%0d", test_id);
        $fatal(1);
      end
    end
    $display("SIM_SUMMARY PASS tests=%0d comparisons=%0d", TESTS, comparisons);
    $finish;
  end
endmodule
`default_nettype wire
