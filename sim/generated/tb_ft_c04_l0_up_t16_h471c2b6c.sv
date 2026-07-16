`timescale 1ns/1ps
module tb_ft_c04_l0_up_t16_h471c2b6c;
  localparam int XW = 8;
  localparam int ACCW = 32;
  localparam int N = 64;
  localparam int M = 16;
  logic signed [N*XW-1:0] i_x_flat;
  logic signed [M*ACCW-1:0] y_direct;
  logic signed [M*ACCW-1:0] y_pair;
  logic signed [M*ACCW-1:0] y_cse;

  ft_c04_l0_up_t16_h471c2b6c_direct u_direct (
      .i_x_flat(i_x_flat),
      .o_y_flat(y_direct)
  );
  ft_c04_l0_up_t16_h471c2b6c_copyneg u_pair (
      .i_x_flat(i_x_flat),
      .o_y_flat(y_pair)
  );
  ft_c04_l0_up_t16_h471c2b6c_signed_cse u_cse (
      .i_x_flat(i_x_flat),
      .o_y_flat(y_cse)
  );

  task automatic set_x(input integer index, input integer value);
    i_x_flat[index*XW +: XW] = value[XW-1:0];
  endtask

  function automatic signed [ACCW-1:0] expected_y(
      input integer test_case,
      input integer row
  );
    begin
      expected_y = '0;
      case (test_case)
        0: begin
          case (row)
            0: expected_y = 32'sd0;
            1: expected_y = 32'sd0;
            2: expected_y = 32'sd0;
            3: expected_y = 32'sd0;
            4: expected_y = 32'sd0;
            5: expected_y = 32'sd0;
            6: expected_y = 32'sd0;
            7: expected_y = 32'sd0;
            8: expected_y = 32'sd0;
            9: expected_y = 32'sd0;
            10: expected_y = 32'sd0;
            11: expected_y = 32'sd0;
            12: expected_y = 32'sd0;
            13: expected_y = 32'sd0;
            14: expected_y = 32'sd0;
            15: expected_y = 32'sd0;
            default: expected_y = '0;
          endcase
        end
        1: begin
          case (row)
            0: expected_y = 32'sd254;
            1: expected_y = 32'sd0;
            2: expected_y = 32'sd508;
            3: expected_y = 32'sd254;
            4: expected_y = 32'sd762;
            5: expected_y = -32'sd254;
            6: expected_y = 32'sd0;
            7: expected_y = 32'sd1524;
            8: expected_y = 32'sd0;
            9: expected_y = -32'sd635;
            10: expected_y = 32'sd762;
            11: expected_y = -32'sd1143;
            12: expected_y = 32'sd1143;
            13: expected_y = 32'sd127;
            14: expected_y = 32'sd381;
            15: expected_y = -32'sd254;
            default: expected_y = '0;
          endcase
        end
        2: begin
          case (row)
            0: expected_y = -32'sd256;
            1: expected_y = 32'sd0;
            2: expected_y = -32'sd512;
            3: expected_y = -32'sd256;
            4: expected_y = -32'sd768;
            5: expected_y = 32'sd256;
            6: expected_y = 32'sd0;
            7: expected_y = -32'sd1536;
            8: expected_y = 32'sd0;
            9: expected_y = 32'sd640;
            10: expected_y = -32'sd768;
            11: expected_y = 32'sd1152;
            12: expected_y = -32'sd1152;
            13: expected_y = -32'sd128;
            14: expected_y = -32'sd384;
            15: expected_y = 32'sd256;
            default: expected_y = '0;
          endcase
        end
        3: begin
          case (row)
            0: expected_y = -32'sd1021;
            1: expected_y = 32'sd510;
            2: expected_y = -32'sd1532;
            3: expected_y = -32'sd511;
            4: expected_y = 32'sd252;
            5: expected_y = -32'sd254;
            6: expected_y = 32'sd1020;
            7: expected_y = 32'sd1014;
            8: expected_y = 32'sd1020;
            9: expected_y = -32'sd125;
            10: expected_y = 32'sd1017;
            11: expected_y = 32'sd387;
            12: expected_y = 32'sd378;
            13: expected_y = -32'sd128;
            14: expected_y = 32'sd636;
            15: expected_y = -32'sd509;
            default: expected_y = '0;
          endcase
        end
        4: begin
          case (row)
            0: expected_y = -32'sd99;
            1: expected_y = -32'sd147;
            2: expected_y = -32'sd99;
            3: expected_y = 32'sd220;
            4: expected_y = -32'sd4;
            5: expected_y = 32'sd176;
            6: expected_y = 32'sd25;
            7: expected_y = -32'sd73;
            8: expected_y = 32'sd22;
            9: expected_y = 32'sd147;
            10: expected_y = -32'sd3;
            11: expected_y = 32'sd77;
            12: expected_y = -32'sd47;
            13: expected_y = 32'sd44;
            14: expected_y = 32'sd29;
            15: expected_y = -32'sd55;
            default: expected_y = '0;
          endcase
        end
        5: begin
          case (row)
            0: expected_y = -32'sd286;
            1: expected_y = -32'sd290;
            2: expected_y = -32'sd105;
            3: expected_y = 32'sd368;
            4: expected_y = 32'sd416;
            5: expected_y = 32'sd8;
            6: expected_y = 32'sd402;
            7: expected_y = -32'sd268;
            8: expected_y = 32'sd249;
            9: expected_y = 32'sd316;
            10: expected_y = -32'sd71;
            11: expected_y = -32'sd304;
            12: expected_y = -32'sd690;
            13: expected_y = -32'sd14;
            14: expected_y = 32'sd480;
            15: expected_y = 32'sd280;
            default: expected_y = '0;
          endcase
        end
        6: begin
          case (row)
            0: expected_y = -32'sd274;
            1: expected_y = 32'sd545;
            2: expected_y = -32'sd147;
            3: expected_y = -32'sd473;
            4: expected_y = 32'sd356;
            5: expected_y = 32'sd4;
            6: expected_y = 32'sd659;
            7: expected_y = -32'sd216;
            8: expected_y = -32'sd40;
            9: expected_y = -32'sd130;
            10: expected_y = -32'sd504;
            11: expected_y = 32'sd602;
            12: expected_y = 32'sd122;
            13: expected_y = 32'sd124;
            14: expected_y = -32'sd368;
            15: expected_y = 32'sd256;
            default: expected_y = '0;
          endcase
        end
        7: begin
          case (row)
            0: expected_y = 32'sd155;
            1: expected_y = -32'sd256;
            2: expected_y = 32'sd619;
            3: expected_y = 32'sd125;
            4: expected_y = 32'sd1071;
            5: expected_y = -32'sd398;
            6: expected_y = 32'sd357;
            7: expected_y = -32'sd146;
            8: expected_y = -32'sd447;
            9: expected_y = 32'sd174;
            10: expected_y = 32'sd425;
            11: expected_y = -32'sd37;
            12: expected_y = -32'sd546;
            13: expected_y = 32'sd1227;
            14: expected_y = -32'sd301;
            15: expected_y = 32'sd584;
            default: expected_y = '0;
          endcase
        end
        8: begin
          case (row)
            0: expected_y = -32'sd292;
            1: expected_y = -32'sd213;
            2: expected_y = 32'sd528;
            3: expected_y = 32'sd504;
            4: expected_y = 32'sd242;
            5: expected_y = 32'sd208;
            6: expected_y = -32'sd318;
            7: expected_y = 32'sd128;
            8: expected_y = -32'sd278;
            9: expected_y = 32'sd164;
            10: expected_y = 32'sd257;
            11: expected_y = -32'sd669;
            12: expected_y = 32'sd127;
            13: expected_y = -32'sd93;
            14: expected_y = 32'sd677;
            15: expected_y = 32'sd378;
            default: expected_y = '0;
          endcase
        end
        9: begin
          case (row)
            0: expected_y = 32'sd282;
            1: expected_y = 32'sd263;
            2: expected_y = 32'sd785;
            3: expected_y = 32'sd24;
            4: expected_y = 32'sd33;
            5: expected_y = -32'sd140;
            6: expected_y = -32'sd127;
            7: expected_y = -32'sd644;
            8: expected_y = -32'sd480;
            9: expected_y = 32'sd52;
            10: expected_y = -32'sd596;
            11: expected_y = 32'sd134;
            12: expected_y = 32'sd462;
            13: expected_y = -32'sd237;
            14: expected_y = -32'sd342;
            15: expected_y = -32'sd276;
            default: expected_y = '0;
          endcase
        end
        10: begin
          case (row)
            0: expected_y = -32'sd920;
            1: expected_y = 32'sd508;
            2: expected_y = -32'sd276;
            3: expected_y = -32'sd368;
            4: expected_y = 32'sd316;
            5: expected_y = 32'sd522;
            6: expected_y = 32'sd100;
            7: expected_y = -32'sd89;
            8: expected_y = -32'sd784;
            9: expected_y = 32'sd247;
            10: expected_y = 32'sd627;
            11: expected_y = -32'sd232;
            12: expected_y = -32'sd53;
            13: expected_y = -32'sd86;
            14: expected_y = 32'sd74;
            15: expected_y = 32'sd459;
            default: expected_y = '0;
          endcase
        end
        11: begin
          case (row)
            0: expected_y = 32'sd297;
            1: expected_y = 32'sd633;
            2: expected_y = -32'sd283;
            3: expected_y = -32'sd209;
            4: expected_y = -32'sd226;
            5: expected_y = -32'sd375;
            6: expected_y = 32'sd92;
            7: expected_y = -32'sd297;
            8: expected_y = 32'sd304;
            9: expected_y = -32'sd872;
            10: expected_y = 32'sd268;
            11: expected_y = 32'sd438;
            12: expected_y = 32'sd55;
            13: expected_y = 32'sd28;
            14: expected_y = -32'sd591;
            15: expected_y = -32'sd134;
            default: expected_y = '0;
          endcase
        end
        12: begin
          case (row)
            0: expected_y = -32'sd114;
            1: expected_y = -32'sd628;
            2: expected_y = 32'sd523;
            3: expected_y = -32'sd483;
            4: expected_y = 32'sd625;
            5: expected_y = 32'sd179;
            6: expected_y = 32'sd61;
            7: expected_y = -32'sd176;
            8: expected_y = -32'sd187;
            9: expected_y = 32'sd590;
            10: expected_y = -32'sd993;
            11: expected_y = 32'sd510;
            12: expected_y = 32'sd648;
            13: expected_y = -32'sd211;
            14: expected_y = -32'sd400;
            15: expected_y = 32'sd72;
            default: expected_y = '0;
          endcase
        end
        13: begin
          case (row)
            0: expected_y = 32'sd415;
            1: expected_y = 32'sd180;
            2: expected_y = 32'sd649;
            3: expected_y = -32'sd206;
            4: expected_y = -32'sd132;
            5: expected_y = 32'sd668;
            6: expected_y = -32'sd135;
            7: expected_y = -32'sd376;
            8: expected_y = -32'sd657;
            9: expected_y = -32'sd486;
            10: expected_y = -32'sd125;
            11: expected_y = -32'sd238;
            12: expected_y = 32'sd529;
            13: expected_y = 32'sd430;
            14: expected_y = -32'sd421;
            15: expected_y = -32'sd382;
            default: expected_y = '0;
          endcase
        end
        14: begin
          case (row)
            0: expected_y = -32'sd538;
            1: expected_y = 32'sd197;
            2: expected_y = -32'sd787;
            3: expected_y = -32'sd82;
            4: expected_y = -32'sd449;
            5: expected_y = 32'sd400;
            6: expected_y = 32'sd372;
            7: expected_y = -32'sd568;
            8: expected_y = -32'sd557;
            9: expected_y = 32'sd336;
            10: expected_y = -32'sd740;
            11: expected_y = 32'sd600;
            12: expected_y = -32'sd227;
            13: expected_y = -32'sd504;
            14: expected_y = -32'sd112;
            15: expected_y = -32'sd907;
            default: expected_y = '0;
          endcase
        end
        15: begin
          case (row)
            0: expected_y = 32'sd46;
            1: expected_y = -32'sd433;
            2: expected_y = 32'sd110;
            3: expected_y = 32'sd7;
            4: expected_y = 32'sd148;
            5: expected_y = 32'sd842;
            6: expected_y = -32'sd223;
            7: expected_y = -32'sd630;
            8: expected_y = 32'sd181;
            9: expected_y = -32'sd327;
            10: expected_y = 32'sd262;
            11: expected_y = -32'sd498;
            12: expected_y = -32'sd955;
            13: expected_y = 32'sd406;
            14: expected_y = 32'sd252;
            15: expected_y = 32'sd402;
            default: expected_y = '0;
          endcase
        end
        16: begin
          case (row)
            0: expected_y = -32'sd451;
            1: expected_y = 32'sd387;
            2: expected_y = 32'sd366;
            3: expected_y = -32'sd541;
            4: expected_y = -32'sd377;
            5: expected_y = 32'sd354;
            6: expected_y = 32'sd757;
            7: expected_y = 32'sd310;
            8: expected_y = -32'sd672;
            9: expected_y = 32'sd88;
            10: expected_y = -32'sd1242;
            11: expected_y = -32'sd176;
            12: expected_y = 32'sd380;
            13: expected_y = -32'sd807;
            14: expected_y = -32'sd582;
            15: expected_y = 32'sd120;
            default: expected_y = '0;
          endcase
        end
        17: begin
          case (row)
            0: expected_y = -32'sd253;
            1: expected_y = -32'sd483;
            2: expected_y = 32'sd563;
            3: expected_y = -32'sd538;
            4: expected_y = 32'sd189;
            5: expected_y = 32'sd71;
            6: expected_y = 32'sd625;
            7: expected_y = -32'sd579;
            8: expected_y = 32'sd139;
            9: expected_y = -32'sd101;
            10: expected_y = 32'sd484;
            11: expected_y = -32'sd195;
            12: expected_y = 32'sd296;
            13: expected_y = 32'sd151;
            14: expected_y = -32'sd440;
            15: expected_y = 32'sd605;
            default: expected_y = '0;
          endcase
        end
        18: begin
          case (row)
            0: expected_y = -32'sd163;
            1: expected_y = -32'sd185;
            2: expected_y = -32'sd121;
            3: expected_y = -32'sd20;
            4: expected_y = 32'sd739;
            5: expected_y = 32'sd656;
            6: expected_y = -32'sd170;
            7: expected_y = 32'sd298;
            8: expected_y = -32'sd222;
            9: expected_y = 32'sd272;
            10: expected_y = 32'sd0;
            11: expected_y = -32'sd404;
            12: expected_y = 32'sd263;
            13: expected_y = 32'sd154;
            14: expected_y = -32'sd678;
            15: expected_y = -32'sd200;
            default: expected_y = '0;
          endcase
        end
        19: begin
          case (row)
            0: expected_y = 32'sd342;
            1: expected_y = 32'sd734;
            2: expected_y = 32'sd607;
            3: expected_y = 32'sd223;
            4: expected_y = -32'sd97;
            5: expected_y = -32'sd500;
            6: expected_y = 32'sd394;
            7: expected_y = -32'sd349;
            8: expected_y = 32'sd537;
            9: expected_y = -32'sd75;
            10: expected_y = 32'sd152;
            11: expected_y = -32'sd183;
            12: expected_y = 32'sd238;
            13: expected_y = 32'sd1156;
            14: expected_y = -32'sd460;
            15: expected_y = -32'sd102;
            default: expected_y = '0;
          endcase
        end
        20: begin
          case (row)
            0: expected_y = 32'sd3;
            1: expected_y = -32'sd309;
            2: expected_y = -32'sd57;
            3: expected_y = -32'sd6;
            4: expected_y = 32'sd252;
            5: expected_y = -32'sd379;
            6: expected_y = -32'sd189;
            7: expected_y = 32'sd370;
            8: expected_y = -32'sd640;
            9: expected_y = -32'sd202;
            10: expected_y = -32'sd729;
            11: expected_y = -32'sd549;
            12: expected_y = 32'sd941;
            13: expected_y = 32'sd195;
            14: expected_y = 32'sd64;
            15: expected_y = -32'sd278;
            default: expected_y = '0;
          endcase
        end
        21: begin
          case (row)
            0: expected_y = 32'sd376;
            1: expected_y = 32'sd545;
            2: expected_y = 32'sd333;
            3: expected_y = -32'sd357;
            4: expected_y = 32'sd22;
            5: expected_y = -32'sd141;
            6: expected_y = -32'sd185;
            7: expected_y = -32'sd101;
            8: expected_y = -32'sd642;
            9: expected_y = -32'sd1203;
            10: expected_y = 32'sd92;
            11: expected_y = -32'sd366;
            12: expected_y = -32'sd392;
            13: expected_y = 32'sd267;
            14: expected_y = 32'sd719;
            15: expected_y = -32'sd577;
            default: expected_y = '0;
          endcase
        end
        22: begin
          case (row)
            0: expected_y = 32'sd252;
            1: expected_y = 32'sd151;
            2: expected_y = -32'sd77;
            3: expected_y = -32'sd1519;
            4: expected_y = -32'sd397;
            5: expected_y = 32'sd899;
            6: expected_y = -32'sd1020;
            7: expected_y = 32'sd251;
            8: expected_y = -32'sd604;
            9: expected_y = -32'sd31;
            10: expected_y = -32'sd408;
            11: expected_y = 32'sd644;
            12: expected_y = -32'sd748;
            13: expected_y = -32'sd137;
            14: expected_y = -32'sd85;
            15: expected_y = 32'sd265;
            default: expected_y = '0;
          endcase
        end
        23: begin
          case (row)
            0: expected_y = 32'sd159;
            1: expected_y = 32'sd181;
            2: expected_y = 32'sd509;
            3: expected_y = -32'sd8;
            4: expected_y = 32'sd132;
            5: expected_y = -32'sd289;
            6: expected_y = 32'sd211;
            7: expected_y = 32'sd182;
            8: expected_y = -32'sd1197;
            9: expected_y = -32'sd899;
            10: expected_y = 32'sd110;
            11: expected_y = 32'sd610;
            12: expected_y = 32'sd49;
            13: expected_y = -32'sd219;
            14: expected_y = -32'sd899;
            15: expected_y = 32'sd1041;
            default: expected_y = '0;
          endcase
        end
        24: begin
          case (row)
            0: expected_y = -32'sd55;
            1: expected_y = -32'sd352;
            2: expected_y = -32'sd159;
            3: expected_y = -32'sd931;
            4: expected_y = -32'sd450;
            5: expected_y = -32'sd134;
            6: expected_y = -32'sd229;
            7: expected_y = 32'sd435;
            8: expected_y = -32'sd142;
            9: expected_y = -32'sd674;
            10: expected_y = 32'sd255;
            11: expected_y = 32'sd451;
            12: expected_y = -32'sd1086;
            13: expected_y = 32'sd151;
            14: expected_y = 32'sd170;
            15: expected_y = 32'sd187;
            default: expected_y = '0;
          endcase
        end
        25: begin
          case (row)
            0: expected_y = 32'sd8;
            1: expected_y = 32'sd451;
            2: expected_y = -32'sd279;
            3: expected_y = -32'sd438;
            4: expected_y = 32'sd428;
            5: expected_y = -32'sd114;
            6: expected_y = -32'sd48;
            7: expected_y = -32'sd1252;
            8: expected_y = -32'sd196;
            9: expected_y = -32'sd92;
            10: expected_y = 32'sd575;
            11: expected_y = 32'sd470;
            12: expected_y = -32'sd239;
            13: expected_y = -32'sd518;
            14: expected_y = -32'sd280;
            15: expected_y = -32'sd501;
            default: expected_y = '0;
          endcase
        end
        26: begin
          case (row)
            0: expected_y = 32'sd1460;
            1: expected_y = 32'sd800;
            2: expected_y = 32'sd95;
            3: expected_y = -32'sd488;
            4: expected_y = 32'sd238;
            5: expected_y = -32'sd105;
            6: expected_y = -32'sd1122;
            7: expected_y = 32'sd85;
            8: expected_y = -32'sd3;
            9: expected_y = -32'sd91;
            10: expected_y = 32'sd232;
            11: expected_y = -32'sd101;
            12: expected_y = -32'sd1079;
            13: expected_y = 32'sd225;
            14: expected_y = -32'sd348;
            15: expected_y = 32'sd311;
            default: expected_y = '0;
          endcase
        end
        27: begin
          case (row)
            0: expected_y = -32'sd517;
            1: expected_y = -32'sd840;
            2: expected_y = -32'sd587;
            3: expected_y = -32'sd182;
            4: expected_y = 32'sd495;
            5: expected_y = 32'sd125;
            6: expected_y = 32'sd694;
            7: expected_y = 32'sd1004;
            8: expected_y = -32'sd321;
            9: expected_y = 32'sd972;
            10: expected_y = 32'sd322;
            11: expected_y = -32'sd867;
            12: expected_y = -32'sd793;
            13: expected_y = -32'sd330;
            14: expected_y = 32'sd84;
            15: expected_y = 32'sd1314;
            default: expected_y = '0;
          endcase
        end
        28: begin
          case (row)
            0: expected_y = -32'sd659;
            1: expected_y = -32'sd876;
            2: expected_y = 32'sd21;
            3: expected_y = 32'sd245;
            4: expected_y = -32'sd697;
            5: expected_y = -32'sd237;
            6: expected_y = 32'sd196;
            7: expected_y = -32'sd385;
            8: expected_y = 32'sd126;
            9: expected_y = -32'sd599;
            10: expected_y = -32'sd134;
            11: expected_y = -32'sd284;
            12: expected_y = -32'sd1135;
            13: expected_y = 32'sd394;
            14: expected_y = -32'sd467;
            15: expected_y = 32'sd709;
            default: expected_y = '0;
          endcase
        end
        29: begin
          case (row)
            0: expected_y = 32'sd575;
            1: expected_y = -32'sd303;
            2: expected_y = -32'sd1100;
            3: expected_y = -32'sd313;
            4: expected_y = 32'sd270;
            5: expected_y = 32'sd314;
            6: expected_y = -32'sd270;
            7: expected_y = -32'sd820;
            8: expected_y = 32'sd1409;
            9: expected_y = 32'sd140;
            10: expected_y = 32'sd57;
            11: expected_y = -32'sd365;
            12: expected_y = -32'sd212;
            13: expected_y = 32'sd212;
            14: expected_y = -32'sd251;
            15: expected_y = 32'sd194;
            default: expected_y = '0;
          endcase
        end
        30: begin
          case (row)
            0: expected_y = -32'sd70;
            1: expected_y = 32'sd460;
            2: expected_y = 32'sd23;
            3: expected_y = 32'sd181;
            4: expected_y = 32'sd74;
            5: expected_y = -32'sd705;
            6: expected_y = 32'sd399;
            7: expected_y = 32'sd162;
            8: expected_y = -32'sd552;
            9: expected_y = -32'sd133;
            10: expected_y = 32'sd419;
            11: expected_y = 32'sd115;
            12: expected_y = 32'sd680;
            13: expected_y = 32'sd20;
            14: expected_y = -32'sd610;
            15: expected_y = -32'sd1147;
            default: expected_y = '0;
          endcase
        end
        31: begin
          case (row)
            0: expected_y = 32'sd740;
            1: expected_y = 32'sd394;
            2: expected_y = 32'sd557;
            3: expected_y = 32'sd397;
            4: expected_y = 32'sd443;
            5: expected_y = -32'sd97;
            6: expected_y = 32'sd644;
            7: expected_y = 32'sd299;
            8: expected_y = -32'sd138;
            9: expected_y = -32'sd58;
            10: expected_y = 32'sd119;
            11: expected_y = -32'sd356;
            12: expected_y = 32'sd70;
            13: expected_y = 32'sd319;
            14: expected_y = 32'sd342;
            15: expected_y = 32'sd103;
            default: expected_y = '0;
          endcase
        end
        32: begin
          case (row)
            0: expected_y = -32'sd599;
            1: expected_y = -32'sd139;
            2: expected_y = -32'sd256;
            3: expected_y = -32'sd532;
            4: expected_y = 32'sd649;
            5: expected_y = 32'sd276;
            6: expected_y = -32'sd237;
            7: expected_y = 32'sd653;
            8: expected_y = 32'sd24;
            9: expected_y = -32'sd85;
            10: expected_y = 32'sd33;
            11: expected_y = -32'sd723;
            12: expected_y = 32'sd33;
            13: expected_y = -32'sd236;
            14: expected_y = -32'sd146;
            15: expected_y = 32'sd398;
            default: expected_y = '0;
          endcase
        end
        33: begin
          case (row)
            0: expected_y = -32'sd248;
            1: expected_y = -32'sd699;
            2: expected_y = 32'sd1028;
            3: expected_y = -32'sd543;
            4: expected_y = 32'sd739;
            5: expected_y = -32'sd29;
            6: expected_y = 32'sd62;
            7: expected_y = -32'sd88;
            8: expected_y = -32'sd1490;
            9: expected_y = -32'sd686;
            10: expected_y = -32'sd211;
            11: expected_y = -32'sd616;
            12: expected_y = -32'sd486;
            13: expected_y = 32'sd303;
            14: expected_y = 32'sd317;
            15: expected_y = -32'sd34;
            default: expected_y = '0;
          endcase
        end
        34: begin
          case (row)
            0: expected_y = 32'sd92;
            1: expected_y = 32'sd353;
            2: expected_y = -32'sd227;
            3: expected_y = 32'sd535;
            4: expected_y = -32'sd43;
            5: expected_y = 32'sd193;
            6: expected_y = 32'sd204;
            7: expected_y = -32'sd782;
            8: expected_y = 32'sd356;
            9: expected_y = 32'sd439;
            10: expected_y = -32'sd919;
            11: expected_y = 32'sd450;
            12: expected_y = 32'sd204;
            13: expected_y = -32'sd220;
            14: expected_y = -32'sd281;
            15: expected_y = -32'sd31;
            default: expected_y = '0;
          endcase
        end
        35: begin
          case (row)
            0: expected_y = -32'sd675;
            1: expected_y = -32'sd141;
            2: expected_y = -32'sd493;
            3: expected_y = 32'sd491;
            4: expected_y = -32'sd160;
            5: expected_y = -32'sd318;
            6: expected_y = 32'sd105;
            7: expected_y = 32'sd264;
            8: expected_y = 32'sd457;
            9: expected_y = -32'sd47;
            10: expected_y = 32'sd629;
            11: expected_y = -32'sd257;
            12: expected_y = 32'sd9;
            13: expected_y = -32'sd411;
            14: expected_y = 32'sd111;
            15: expected_y = 32'sd139;
            default: expected_y = '0;
          endcase
        end
        36: begin
          case (row)
            0: expected_y = 32'sd240;
            1: expected_y = 32'sd220;
            2: expected_y = 32'sd335;
            3: expected_y = -32'sd331;
            4: expected_y = 32'sd237;
            5: expected_y = 32'sd423;
            6: expected_y = -32'sd386;
            7: expected_y = -32'sd557;
            8: expected_y = 32'sd200;
            9: expected_y = -32'sd380;
            10: expected_y = 32'sd40;
            11: expected_y = -32'sd226;
            12: expected_y = 32'sd593;
            13: expected_y = 32'sd476;
            14: expected_y = -32'sd1091;
            15: expected_y = 32'sd181;
            default: expected_y = '0;
          endcase
        end
        default: expected_y = '0;
      endcase
    end
  endfunction

  initial begin : run_tests
    integer errors;
    integer checks;
    integer row;
    errors = 0;
    checks = 0;
    i_x_flat = '0;
    set_x(0, 0);
    set_x(1, 0);
    set_x(2, 0);
    set_x(3, 0);
    set_x(4, 0);
    set_x(5, 0);
    set_x(6, 0);
    set_x(7, 0);
    set_x(8, 0);
    set_x(9, 0);
    set_x(10, 0);
    set_x(11, 0);
    set_x(12, 0);
    set_x(13, 0);
    set_x(14, 0);
    set_x(15, 0);
    set_x(16, 0);
    set_x(17, 0);
    set_x(18, 0);
    set_x(19, 0);
    set_x(20, 0);
    set_x(21, 0);
    set_x(22, 0);
    set_x(23, 0);
    set_x(24, 0);
    set_x(25, 0);
    set_x(26, 0);
    set_x(27, 0);
    set_x(28, 0);
    set_x(29, 0);
    set_x(30, 0);
    set_x(31, 0);
    set_x(32, 0);
    set_x(33, 0);
    set_x(34, 0);
    set_x(35, 0);
    set_x(36, 0);
    set_x(37, 0);
    set_x(38, 0);
    set_x(39, 0);
    set_x(40, 0);
    set_x(41, 0);
    set_x(42, 0);
    set_x(43, 0);
    set_x(44, 0);
    set_x(45, 0);
    set_x(46, 0);
    set_x(47, 0);
    set_x(48, 0);
    set_x(49, 0);
    set_x(50, 0);
    set_x(51, 0);
    set_x(52, 0);
    set_x(53, 0);
    set_x(54, 0);
    set_x(55, 0);
    set_x(56, 0);
    set_x(57, 0);
    set_x(58, 0);
    set_x(59, 0);
    set_x(60, 0);
    set_x(61, 0);
    set_x(62, 0);
    set_x(63, 0);
    #1;
    for (row = 0; row < M; row = row + 1) begin
      if ($signed(y_direct[row*ACCW +: ACCW]) !== expected_y(0, row)) begin
        $display("DIRECT_FAIL tc=0 row=%0d got=%0d exp=%0d", row, $signed(y_direct[row*ACCW +: ACCW]), expected_y(0, row));
        errors = errors + 1;
      end else begin
        checks = checks + 1;
      end
      if ($signed(y_pair[row*ACCW +: ACCW]) !== expected_y(0, row)) begin
        $display("COPYNEG_FAIL tc=0 row=%0d got=%0d exp=%0d", row, $signed(y_pair[row*ACCW +: ACCW]), expected_y(0, row));
        errors = errors + 1;
      end else begin
        checks = checks + 1;
      end
      if ($signed(y_cse[row*ACCW +: ACCW]) !== expected_y(0, row)) begin
        $display("CSE_FAIL tc=0 row=%0d got=%0d exp=%0d", row, $signed(y_cse[row*ACCW +: ACCW]), expected_y(0, row));
        errors = errors + 1;
      end else begin
        checks = checks + 1;
      end
    end
    i_x_flat = '0;
    set_x(0, 127);
    set_x(1, 127);
    set_x(2, 127);
    set_x(3, 127);
    set_x(4, 127);
    set_x(5, 127);
    set_x(6, 127);
    set_x(7, 127);
    set_x(8, 127);
    set_x(9, 127);
    set_x(10, 127);
    set_x(11, 127);
    set_x(12, 127);
    set_x(13, 127);
    set_x(14, 127);
    set_x(15, 127);
    set_x(16, 127);
    set_x(17, 127);
    set_x(18, 127);
    set_x(19, 127);
    set_x(20, 127);
    set_x(21, 127);
    set_x(22, 127);
    set_x(23, 127);
    set_x(24, 127);
    set_x(25, 127);
    set_x(26, 127);
    set_x(27, 127);
    set_x(28, 127);
    set_x(29, 127);
    set_x(30, 127);
    set_x(31, 127);
    set_x(32, 127);
    set_x(33, 127);
    set_x(34, 127);
    set_x(35, 127);
    set_x(36, 127);
    set_x(37, 127);
    set_x(38, 127);
    set_x(39, 127);
    set_x(40, 127);
    set_x(41, 127);
    set_x(42, 127);
    set_x(43, 127);
    set_x(44, 127);
    set_x(45, 127);
    set_x(46, 127);
    set_x(47, 127);
    set_x(48, 127);
    set_x(49, 127);
    set_x(50, 127);
    set_x(51, 127);
    set_x(52, 127);
    set_x(53, 127);
    set_x(54, 127);
    set_x(55, 127);
    set_x(56, 127);
    set_x(57, 127);
    set_x(58, 127);
    set_x(59, 127);
    set_x(60, 127);
    set_x(61, 127);
    set_x(62, 127);
    set_x(63, 127);
    #1;
    for (row = 0; row < M; row = row + 1) begin
      if ($signed(y_direct[row*ACCW +: ACCW]) !== expected_y(1, row)) begin
        $display("DIRECT_FAIL tc=1 row=%0d got=%0d exp=%0d", row, $signed(y_direct[row*ACCW +: ACCW]), expected_y(1, row));
        errors = errors + 1;
      end else begin
        checks = checks + 1;
      end
      if ($signed(y_pair[row*ACCW +: ACCW]) !== expected_y(1, row)) begin
        $display("COPYNEG_FAIL tc=1 row=%0d got=%0d exp=%0d", row, $signed(y_pair[row*ACCW +: ACCW]), expected_y(1, row));
        errors = errors + 1;
      end else begin
        checks = checks + 1;
      end
      if ($signed(y_cse[row*ACCW +: ACCW]) !== expected_y(1, row)) begin
        $display("CSE_FAIL tc=1 row=%0d got=%0d exp=%0d", row, $signed(y_cse[row*ACCW +: ACCW]), expected_y(1, row));
        errors = errors + 1;
      end else begin
        checks = checks + 1;
      end
    end
    i_x_flat = '0;
    set_x(0, -128);
    set_x(1, -128);
    set_x(2, -128);
    set_x(3, -128);
    set_x(4, -128);
    set_x(5, -128);
    set_x(6, -128);
    set_x(7, -128);
    set_x(8, -128);
    set_x(9, -128);
    set_x(10, -128);
    set_x(11, -128);
    set_x(12, -128);
    set_x(13, -128);
    set_x(14, -128);
    set_x(15, -128);
    set_x(16, -128);
    set_x(17, -128);
    set_x(18, -128);
    set_x(19, -128);
    set_x(20, -128);
    set_x(21, -128);
    set_x(22, -128);
    set_x(23, -128);
    set_x(24, -128);
    set_x(25, -128);
    set_x(26, -128);
    set_x(27, -128);
    set_x(28, -128);
    set_x(29, -128);
    set_x(30, -128);
    set_x(31, -128);
    set_x(32, -128);
    set_x(33, -128);
    set_x(34, -128);
    set_x(35, -128);
    set_x(36, -128);
    set_x(37, -128);
    set_x(38, -128);
    set_x(39, -128);
    set_x(40, -128);
    set_x(41, -128);
    set_x(42, -128);
    set_x(43, -128);
    set_x(44, -128);
    set_x(45, -128);
    set_x(46, -128);
    set_x(47, -128);
    set_x(48, -128);
    set_x(49, -128);
    set_x(50, -128);
    set_x(51, -128);
    set_x(52, -128);
    set_x(53, -128);
    set_x(54, -128);
    set_x(55, -128);
    set_x(56, -128);
    set_x(57, -128);
    set_x(58, -128);
    set_x(59, -128);
    set_x(60, -128);
    set_x(61, -128);
    set_x(62, -128);
    set_x(63, -128);
    #1;
    for (row = 0; row < M; row = row + 1) begin
      if ($signed(y_direct[row*ACCW +: ACCW]) !== expected_y(2, row)) begin
        $display("DIRECT_FAIL tc=2 row=%0d got=%0d exp=%0d", row, $signed(y_direct[row*ACCW +: ACCW]), expected_y(2, row));
        errors = errors + 1;
      end else begin
        checks = checks + 1;
      end
      if ($signed(y_pair[row*ACCW +: ACCW]) !== expected_y(2, row)) begin
        $display("COPYNEG_FAIL tc=2 row=%0d got=%0d exp=%0d", row, $signed(y_pair[row*ACCW +: ACCW]), expected_y(2, row));
        errors = errors + 1;
      end else begin
        checks = checks + 1;
      end
      if ($signed(y_cse[row*ACCW +: ACCW]) !== expected_y(2, row)) begin
        $display("CSE_FAIL tc=2 row=%0d got=%0d exp=%0d", row, $signed(y_cse[row*ACCW +: ACCW]), expected_y(2, row));
        errors = errors + 1;
      end else begin
        checks = checks + 1;
      end
    end
    i_x_flat = '0;
    set_x(0, 127);
    set_x(1, -128);
    set_x(2, 127);
    set_x(3, -128);
    set_x(4, 127);
    set_x(5, -128);
    set_x(6, 127);
    set_x(7, -128);
    set_x(8, 127);
    set_x(9, -128);
    set_x(10, 127);
    set_x(11, -128);
    set_x(12, 127);
    set_x(13, -128);
    set_x(14, 127);
    set_x(15, -128);
    set_x(16, 127);
    set_x(17, -128);
    set_x(18, 127);
    set_x(19, -128);
    set_x(20, 127);
    set_x(21, -128);
    set_x(22, 127);
    set_x(23, -128);
    set_x(24, 127);
    set_x(25, -128);
    set_x(26, 127);
    set_x(27, -128);
    set_x(28, 127);
    set_x(29, -128);
    set_x(30, 127);
    set_x(31, -128);
    set_x(32, 127);
    set_x(33, -128);
    set_x(34, 127);
    set_x(35, -128);
    set_x(36, 127);
    set_x(37, -128);
    set_x(38, 127);
    set_x(39, -128);
    set_x(40, 127);
    set_x(41, -128);
    set_x(42, 127);
    set_x(43, -128);
    set_x(44, 127);
    set_x(45, -128);
    set_x(46, 127);
    set_x(47, -128);
    set_x(48, 127);
    set_x(49, -128);
    set_x(50, 127);
    set_x(51, -128);
    set_x(52, 127);
    set_x(53, -128);
    set_x(54, 127);
    set_x(55, -128);
    set_x(56, 127);
    set_x(57, -128);
    set_x(58, 127);
    set_x(59, -128);
    set_x(60, 127);
    set_x(61, -128);
    set_x(62, 127);
    set_x(63, -128);
    #1;
    for (row = 0; row < M; row = row + 1) begin
      if ($signed(y_direct[row*ACCW +: ACCW]) !== expected_y(3, row)) begin
        $display("DIRECT_FAIL tc=3 row=%0d got=%0d exp=%0d", row, $signed(y_direct[row*ACCW +: ACCW]), expected_y(3, row));
        errors = errors + 1;
      end else begin
        checks = checks + 1;
      end
      if ($signed(y_pair[row*ACCW +: ACCW]) !== expected_y(3, row)) begin
        $display("COPYNEG_FAIL tc=3 row=%0d got=%0d exp=%0d", row, $signed(y_pair[row*ACCW +: ACCW]), expected_y(3, row));
        errors = errors + 1;
      end else begin
        checks = checks + 1;
      end
      if ($signed(y_cse[row*ACCW +: ACCW]) !== expected_y(3, row)) begin
        $display("CSE_FAIL tc=3 row=%0d got=%0d exp=%0d", row, $signed(y_cse[row*ACCW +: ACCW]), expected_y(3, row));
        errors = errors + 1;
      end else begin
        checks = checks + 1;
      end
    end
    i_x_flat = '0;
    set_x(0, 0);
    set_x(1, 0);
    set_x(2, 0);
    set_x(3, 0);
    set_x(4, 0);
    set_x(5, 0);
    set_x(6, 0);
    set_x(7, 0);
    set_x(8, 0);
    set_x(9, 0);
    set_x(10, 0);
    set_x(11, 0);
    set_x(12, 0);
    set_x(13, 0);
    set_x(14, 0);
    set_x(15, 0);
    set_x(16, 0);
    set_x(17, 0);
    set_x(18, 0);
    set_x(19, -121);
    set_x(20, 0);
    set_x(21, 0);
    set_x(22, 0);
    set_x(23, 0);
    set_x(24, 0);
    set_x(25, 0);
    set_x(26, 0);
    set_x(27, 0);
    set_x(28, 0);
    set_x(29, 0);
    set_x(30, 0);
    set_x(31, 0);
    set_x(32, 0);
    set_x(33, 0);
    set_x(34, 0);
    set_x(35, 0);
    set_x(36, 0);
    set_x(37, 0);
    set_x(38, 0);
    set_x(39, 0);
    set_x(40, 26);
    set_x(41, 0);
    set_x(42, 0);
    set_x(43, 0);
    set_x(44, -99);
    set_x(45, 0);
    set_x(46, 0);
    set_x(47, 0);
    set_x(48, 0);
    set_x(49, 0);
    set_x(50, 0);
    set_x(51, 0);
    set_x(52, 0);
    set_x(53, 0);
    set_x(54, 0);
    set_x(55, -51);
    set_x(56, 0);
    set_x(57, 0);
    set_x(58, 0);
    set_x(59, 0);
    set_x(60, 0);
    set_x(61, 0);
    set_x(62, 0);
    set_x(63, 0);
    #1;
    for (row = 0; row < M; row = row + 1) begin
      if ($signed(y_direct[row*ACCW +: ACCW]) !== expected_y(4, row)) begin
        $display("DIRECT_FAIL tc=4 row=%0d got=%0d exp=%0d", row, $signed(y_direct[row*ACCW +: ACCW]), expected_y(4, row));
        errors = errors + 1;
      end else begin
        checks = checks + 1;
      end
      if ($signed(y_pair[row*ACCW +: ACCW]) !== expected_y(4, row)) begin
        $display("COPYNEG_FAIL tc=4 row=%0d got=%0d exp=%0d", row, $signed(y_pair[row*ACCW +: ACCW]), expected_y(4, row));
        errors = errors + 1;
      end else begin
        checks = checks + 1;
      end
      if ($signed(y_cse[row*ACCW +: ACCW]) !== expected_y(4, row)) begin
        $display("CSE_FAIL tc=4 row=%0d got=%0d exp=%0d", row, $signed(y_cse[row*ACCW +: ACCW]), expected_y(4, row));
        errors = errors + 1;
      end else begin
        checks = checks + 1;
      end
    end
    i_x_flat = '0;
    set_x(0, -33);
    set_x(1, 112);
    set_x(2, 63);
    set_x(3, 70);
    set_x(4, -92);
    set_x(5, 15);
    set_x(6, 118);
    set_x(7, -87);
    set_x(8, -70);
    set_x(9, -93);
    set_x(10, -91);
    set_x(11, 3);
    set_x(12, -82);
    set_x(13, 71);
    set_x(14, 14);
    set_x(15, 21);
    set_x(16, 124);
    set_x(17, -92);
    set_x(18, -7);
    set_x(19, -127);
    set_x(20, 77);
    set_x(21, 92);
    set_x(22, 9);
    set_x(23, 91);
    set_x(24, -28);
    set_x(25, -117);
    set_x(26, 20);
    set_x(27, 90);
    set_x(28, 121);
    set_x(29, -34);
    set_x(30, 88);
    set_x(31, -44);
    set_x(32, 58);
    set_x(33, 66);
    set_x(34, 62);
    set_x(35, -43);
    set_x(36, -126);
    set_x(37, 31);
    set_x(38, -18);
    set_x(39, -16);
    set_x(40, -63);
    set_x(41, 29);
    set_x(42, -16);
    set_x(43, 111);
    set_x(44, 11);
    set_x(45, 109);
    set_x(46, -64);
    set_x(47, 94);
    set_x(48, -75);
    set_x(49, 124);
    set_x(50, 16);
    set_x(51, 52);
    set_x(52, 87);
    set_x(53, -66);
    set_x(54, -112);
    set_x(55, -68);
    set_x(56, -32);
    set_x(57, -18);
    set_x(58, -21);
    set_x(59, -12);
    set_x(60, -114);
    set_x(61, 105);
    set_x(62, 117);
    set_x(63, 73);
    #1;
    for (row = 0; row < M; row = row + 1) begin
      if ($signed(y_direct[row*ACCW +: ACCW]) !== expected_y(5, row)) begin
        $display("DIRECT_FAIL tc=5 row=%0d got=%0d exp=%0d", row, $signed(y_direct[row*ACCW +: ACCW]), expected_y(5, row));
        errors = errors + 1;
      end else begin
        checks = checks + 1;
      end
      if ($signed(y_pair[row*ACCW +: ACCW]) !== expected_y(5, row)) begin
        $display("COPYNEG_FAIL tc=5 row=%0d got=%0d exp=%0d", row, $signed(y_pair[row*ACCW +: ACCW]), expected_y(5, row));
        errors = errors + 1;
      end else begin
        checks = checks + 1;
      end
      if ($signed(y_cse[row*ACCW +: ACCW]) !== expected_y(5, row)) begin
        $display("CSE_FAIL tc=5 row=%0d got=%0d exp=%0d", row, $signed(y_cse[row*ACCW +: ACCW]), expected_y(5, row));
        errors = errors + 1;
      end else begin
        checks = checks + 1;
      end
    end
    i_x_flat = '0;
    set_x(0, 67);
    set_x(1, -23);
    set_x(2, 66);
    set_x(3, -36);
    set_x(4, -36);
    set_x(5, 77);
    set_x(6, 32);
    set_x(7, -82);
    set_x(8, -18);
    set_x(9, 16);
    set_x(10, 122);
    set_x(11, -125);
    set_x(12, 122);
    set_x(13, -47);
    set_x(14, -84);
    set_x(15, 114);
    set_x(16, 116);
    set_x(17, -11);
    set_x(18, -11);
    set_x(19, 116);
    set_x(20, -79);
    set_x(21, 10);
    set_x(22, 67);
    set_x(23, 86);
    set_x(24, -37);
    set_x(25, -98);
    set_x(26, -126);
    set_x(27, -16);
    set_x(28, -125);
    set_x(29, 55);
    set_x(30, -65);
    set_x(31, -100);
    set_x(32, 124);
    set_x(33, -26);
    set_x(34, -90);
    set_x(35, 68);
    set_x(36, 100);
    set_x(37, -88);
    set_x(38, -81);
    set_x(39, -124);
    set_x(40, -101);
    set_x(41, 12);
    set_x(42, 11);
    set_x(43, -96);
    set_x(44, 86);
    set_x(45, -22);
    set_x(46, 50);
    set_x(47, -77);
    set_x(48, -8);
    set_x(49, 44);
    set_x(50, 90);
    set_x(51, 41);
    set_x(52, -50);
    set_x(53, 74);
    set_x(54, -127);
    set_x(55, 59);
    set_x(56, 54);
    set_x(57, 14);
    set_x(58, 82);
    set_x(59, -20);
    set_x(60, -42);
    set_x(61, 27);
    set_x(62, 17);
    set_x(63, 22);
    #1;
    for (row = 0; row < M; row = row + 1) begin
      if ($signed(y_direct[row*ACCW +: ACCW]) !== expected_y(6, row)) begin
        $display("DIRECT_FAIL tc=6 row=%0d got=%0d exp=%0d", row, $signed(y_direct[row*ACCW +: ACCW]), expected_y(6, row));
        errors = errors + 1;
      end else begin
        checks = checks + 1;
      end
      if ($signed(y_pair[row*ACCW +: ACCW]) !== expected_y(6, row)) begin
        $display("COPYNEG_FAIL tc=6 row=%0d got=%0d exp=%0d", row, $signed(y_pair[row*ACCW +: ACCW]), expected_y(6, row));
        errors = errors + 1;
      end else begin
        checks = checks + 1;
      end
      if ($signed(y_cse[row*ACCW +: ACCW]) !== expected_y(6, row)) begin
        $display("CSE_FAIL tc=6 row=%0d got=%0d exp=%0d", row, $signed(y_cse[row*ACCW +: ACCW]), expected_y(6, row));
        errors = errors + 1;
      end else begin
        checks = checks + 1;
      end
    end
    i_x_flat = '0;
    set_x(0, 9);
    set_x(1, -47);
    set_x(2, -78);
    set_x(3, -18);
    set_x(4, 42);
    set_x(5, 109);
    set_x(6, -103);
    set_x(7, -63);
    set_x(8, 34);
    set_x(9, -78);
    set_x(10, 108);
    set_x(11, -19);
    set_x(12, -18);
    set_x(13, -46);
    set_x(14, -67);
    set_x(15, -64);
    set_x(16, -116);
    set_x(17, -10);
    set_x(18, -66);
    set_x(19, -89);
    set_x(20, -51);
    set_x(21, -1);
    set_x(22, 21);
    set_x(23, 89);
    set_x(24, 61);
    set_x(25, -77);
    set_x(26, 46);
    set_x(27, 76);
    set_x(28, -96);
    set_x(29, 92);
    set_x(30, -61);
    set_x(31, 5);
    set_x(32, -105);
    set_x(33, 71);
    set_x(34, -1);
    set_x(35, 121);
    set_x(36, 59);
    set_x(37, 8);
    set_x(38, -112);
    set_x(39, -112);
    set_x(40, -59);
    set_x(41, 61);
    set_x(42, 87);
    set_x(43, 116);
    set_x(44, 67);
    set_x(45, 66);
    set_x(46, -110);
    set_x(47, 97);
    set_x(48, 25);
    set_x(49, -18);
    set_x(50, 52);
    set_x(51, 3);
    set_x(52, 76);
    set_x(53, -117);
    set_x(54, 76);
    set_x(55, 43);
    set_x(56, -34);
    set_x(57, 81);
    set_x(58, -103);
    set_x(59, 27);
    set_x(60, -91);
    set_x(61, -31);
    set_x(62, 64);
    set_x(63, 23);
    #1;
    for (row = 0; row < M; row = row + 1) begin
      if ($signed(y_direct[row*ACCW +: ACCW]) !== expected_y(7, row)) begin
        $display("DIRECT_FAIL tc=7 row=%0d got=%0d exp=%0d", row, $signed(y_direct[row*ACCW +: ACCW]), expected_y(7, row));
        errors = errors + 1;
      end else begin
        checks = checks + 1;
      end
      if ($signed(y_pair[row*ACCW +: ACCW]) !== expected_y(7, row)) begin
        $display("COPYNEG_FAIL tc=7 row=%0d got=%0d exp=%0d", row, $signed(y_pair[row*ACCW +: ACCW]), expected_y(7, row));
        errors = errors + 1;
      end else begin
        checks = checks + 1;
      end
      if ($signed(y_cse[row*ACCW +: ACCW]) !== expected_y(7, row)) begin
        $display("CSE_FAIL tc=7 row=%0d got=%0d exp=%0d", row, $signed(y_cse[row*ACCW +: ACCW]), expected_y(7, row));
        errors = errors + 1;
      end else begin
        checks = checks + 1;
      end
    end
    i_x_flat = '0;
    set_x(0, 106);
    set_x(1, -101);
    set_x(2, -22);
    set_x(3, -94);
    set_x(4, 45);
    set_x(5, 51);
    set_x(6, 52);
    set_x(7, -23);
    set_x(8, 126);
    set_x(9, 22);
    set_x(10, -54);
    set_x(11, 13);
    set_x(12, 103);
    set_x(13, -106);
    set_x(14, 63);
    set_x(15, -120);
    set_x(16, 40);
    set_x(17, 86);
    set_x(18, 35);
    set_x(19, -97);
    set_x(20, 42);
    set_x(21, -48);
    set_x(22, -13);
    set_x(23, 29);
    set_x(24, -113);
    set_x(25, -76);
    set_x(26, 24);
    set_x(27, -38);
    set_x(28, 102);
    set_x(29, 35);
    set_x(30, -64);
    set_x(31, 126);
    set_x(32, 125);
    set_x(33, -66);
    set_x(34, 44);
    set_x(35, -94);
    set_x(36, -125);
    set_x(37, 75);
    set_x(38, -22);
    set_x(39, -64);
    set_x(40, 15);
    set_x(41, 104);
    set_x(42, 60);
    set_x(43, 83);
    set_x(44, -74);
    set_x(45, -110);
    set_x(46, -35);
    set_x(47, -82);
    set_x(48, -10);
    set_x(49, -73);
    set_x(50, 67);
    set_x(51, 36);
    set_x(52, 70);
    set_x(53, 5);
    set_x(54, 90);
    set_x(55, -20);
    set_x(56, -51);
    set_x(57, 93);
    set_x(58, -20);
    set_x(59, -77);
    set_x(60, 102);
    set_x(61, 28);
    set_x(62, 73);
    set_x(63, 71);
    #1;
    for (row = 0; row < M; row = row + 1) begin
      if ($signed(y_direct[row*ACCW +: ACCW]) !== expected_y(8, row)) begin
        $display("DIRECT_FAIL tc=8 row=%0d got=%0d exp=%0d", row, $signed(y_direct[row*ACCW +: ACCW]), expected_y(8, row));
        errors = errors + 1;
      end else begin
        checks = checks + 1;
      end
      if ($signed(y_pair[row*ACCW +: ACCW]) !== expected_y(8, row)) begin
        $display("COPYNEG_FAIL tc=8 row=%0d got=%0d exp=%0d", row, $signed(y_pair[row*ACCW +: ACCW]), expected_y(8, row));
        errors = errors + 1;
      end else begin
        checks = checks + 1;
      end
      if ($signed(y_cse[row*ACCW +: ACCW]) !== expected_y(8, row)) begin
        $display("CSE_FAIL tc=8 row=%0d got=%0d exp=%0d", row, $signed(y_cse[row*ACCW +: ACCW]), expected_y(8, row));
        errors = errors + 1;
      end else begin
        checks = checks + 1;
      end
    end
    i_x_flat = '0;
    set_x(0, -24);
    set_x(1, 120);
    set_x(2, 62);
    set_x(3, -66);
    set_x(4, -121);
    set_x(5, -64);
    set_x(6, -85);
    set_x(7, 13);
    set_x(8, 65);
    set_x(9, -120);
    set_x(10, 9);
    set_x(11, 59);
    set_x(12, -77);
    set_x(13, -122);
    set_x(14, -116);
    set_x(15, 35);
    set_x(16, -12);
    set_x(17, 83);
    set_x(18, -103);
    set_x(19, 127);
    set_x(20, -40);
    set_x(21, 52);
    set_x(22, -9);
    set_x(23, -119);
    set_x(24, -95);
    set_x(25, -30);
    set_x(26, -49);
    set_x(27, -59);
    set_x(28, 40);
    set_x(29, 29);
    set_x(30, -7);
    set_x(31, 95);
    set_x(32, -26);
    set_x(33, -78);
    set_x(34, -27);
    set_x(35, 58);
    set_x(36, -16);
    set_x(37, 35);
    set_x(38, -28);
    set_x(39, -38);
    set_x(40, -26);
    set_x(41, -89);
    set_x(42, 9);
    set_x(43, -64);
    set_x(44, -6);
    set_x(45, 14);
    set_x(46, 64);
    set_x(47, 53);
    set_x(48, -116);
    set_x(49, 14);
    set_x(50, -59);
    set_x(51, 81);
    set_x(52, -45);
    set_x(53, -6);
    set_x(54, 50);
    set_x(55, 107);
    set_x(56, -93);
    set_x(57, -89);
    set_x(58, -110);
    set_x(59, 99);
    set_x(60, -55);
    set_x(61, -77);
    set_x(62, -51);
    set_x(63, 56);
    #1;
    for (row = 0; row < M; row = row + 1) begin
      if ($signed(y_direct[row*ACCW +: ACCW]) !== expected_y(9, row)) begin
        $display("DIRECT_FAIL tc=9 row=%0d got=%0d exp=%0d", row, $signed(y_direct[row*ACCW +: ACCW]), expected_y(9, row));
        errors = errors + 1;
      end else begin
        checks = checks + 1;
      end
      if ($signed(y_pair[row*ACCW +: ACCW]) !== expected_y(9, row)) begin
        $display("COPYNEG_FAIL tc=9 row=%0d got=%0d exp=%0d", row, $signed(y_pair[row*ACCW +: ACCW]), expected_y(9, row));
        errors = errors + 1;
      end else begin
        checks = checks + 1;
      end
      if ($signed(y_cse[row*ACCW +: ACCW]) !== expected_y(9, row)) begin
        $display("CSE_FAIL tc=9 row=%0d got=%0d exp=%0d", row, $signed(y_cse[row*ACCW +: ACCW]), expected_y(9, row));
        errors = errors + 1;
      end else begin
        checks = checks + 1;
      end
    end
    i_x_flat = '0;
    set_x(0, 100);
    set_x(1, -53);
    set_x(2, 76);
    set_x(3, 36);
    set_x(4, -51);
    set_x(5, -5);
    set_x(6, -87);
    set_x(7, -97);
    set_x(8, 88);
    set_x(9, 7);
    set_x(10, -22);
    set_x(11, -1);
    set_x(12, 64);
    set_x(13, 114);
    set_x(14, 77);
    set_x(15, -73);
    set_x(16, 68);
    set_x(17, -11);
    set_x(18, -104);
    set_x(19, 104);
    set_x(20, -78);
    set_x(21, -98);
    set_x(22, -116);
    set_x(23, 123);
    set_x(24, -45);
    set_x(25, 49);
    set_x(26, 118);
    set_x(27, 62);
    set_x(28, 49);
    set_x(29, -104);
    set_x(30, -88);
    set_x(31, 6);
    set_x(32, -35);
    set_x(33, 57);
    set_x(34, 28);
    set_x(35, 18);
    set_x(36, -81);
    set_x(37, -11);
    set_x(38, -127);
    set_x(39, -47);
    set_x(40, 85);
    set_x(41, 13);
    set_x(42, -117);
    set_x(43, -110);
    set_x(44, 84);
    set_x(45, 53);
    set_x(46, 20);
    set_x(47, -109);
    set_x(48, -77);
    set_x(49, -60);
    set_x(50, 3);
    set_x(51, 49);
    set_x(52, -51);
    set_x(53, -101);
    set_x(54, -21);
    set_x(55, 103);
    set_x(56, -36);
    set_x(57, 11);
    set_x(58, -29);
    set_x(59, 86);
    set_x(60, -55);
    set_x(61, 102);
    set_x(62, 105);
    set_x(63, 43);
    #1;
    for (row = 0; row < M; row = row + 1) begin
      if ($signed(y_direct[row*ACCW +: ACCW]) !== expected_y(10, row)) begin
        $display("DIRECT_FAIL tc=10 row=%0d got=%0d exp=%0d", row, $signed(y_direct[row*ACCW +: ACCW]), expected_y(10, row));
        errors = errors + 1;
      end else begin
        checks = checks + 1;
      end
      if ($signed(y_pair[row*ACCW +: ACCW]) !== expected_y(10, row)) begin
        $display("COPYNEG_FAIL tc=10 row=%0d got=%0d exp=%0d", row, $signed(y_pair[row*ACCW +: ACCW]), expected_y(10, row));
        errors = errors + 1;
      end else begin
        checks = checks + 1;
      end
      if ($signed(y_cse[row*ACCW +: ACCW]) !== expected_y(10, row)) begin
        $display("CSE_FAIL tc=10 row=%0d got=%0d exp=%0d", row, $signed(y_cse[row*ACCW +: ACCW]), expected_y(10, row));
        errors = errors + 1;
      end else begin
        checks = checks + 1;
      end
    end
    i_x_flat = '0;
    set_x(0, 95);
    set_x(1, 96);
    set_x(2, 109);
    set_x(3, -14);
    set_x(4, 5);
    set_x(5, -26);
    set_x(6, 60);
    set_x(7, 67);
    set_x(8, -47);
    set_x(9, 111);
    set_x(10, 41);
    set_x(11, -27);
    set_x(12, 47);
    set_x(13, -83);
    set_x(14, 10);
    set_x(15, -115);
    set_x(16, -75);
    set_x(17, 111);
    set_x(18, 64);
    set_x(19, -53);
    set_x(20, -73);
    set_x(21, 12);
    set_x(22, 87);
    set_x(23, -31);
    set_x(24, 32);
    set_x(25, -19);
    set_x(26, 122);
    set_x(27, -121);
    set_x(28, -6);
    set_x(29, 46);
    set_x(30, 17);
    set_x(31, 7);
    set_x(32, 115);
    set_x(33, -82);
    set_x(34, 68);
    set_x(35, -52);
    set_x(36, 41);
    set_x(37, -44);
    set_x(38, 82);
    set_x(39, 3);
    set_x(40, -96);
    set_x(41, 79);
    set_x(42, -116);
    set_x(43, -66);
    set_x(44, 75);
    set_x(45, 90);
    set_x(46, 72);
    set_x(47, 17);
    set_x(48, -91);
    set_x(49, -112);
    set_x(50, -76);
    set_x(51, -60);
    set_x(52, -97);
    set_x(53, -58);
    set_x(54, 60);
    set_x(55, 7);
    set_x(56, -128);
    set_x(57, -114);
    set_x(58, 57);
    set_x(59, -50);
    set_x(60, 88);
    set_x(61, 10);
    set_x(62, -124);
    set_x(63, 4);
    #1;
    for (row = 0; row < M; row = row + 1) begin
      if ($signed(y_direct[row*ACCW +: ACCW]) !== expected_y(11, row)) begin
        $display("DIRECT_FAIL tc=11 row=%0d got=%0d exp=%0d", row, $signed(y_direct[row*ACCW +: ACCW]), expected_y(11, row));
        errors = errors + 1;
      end else begin
        checks = checks + 1;
      end
      if ($signed(y_pair[row*ACCW +: ACCW]) !== expected_y(11, row)) begin
        $display("COPYNEG_FAIL tc=11 row=%0d got=%0d exp=%0d", row, $signed(y_pair[row*ACCW +: ACCW]), expected_y(11, row));
        errors = errors + 1;
      end else begin
        checks = checks + 1;
      end
      if ($signed(y_cse[row*ACCW +: ACCW]) !== expected_y(11, row)) begin
        $display("CSE_FAIL tc=11 row=%0d got=%0d exp=%0d", row, $signed(y_cse[row*ACCW +: ACCW]), expected_y(11, row));
        errors = errors + 1;
      end else begin
        checks = checks + 1;
      end
    end
    i_x_flat = '0;
    set_x(0, 59);
    set_x(1, 60);
    set_x(2, 115);
    set_x(3, 30);
    set_x(4, -107);
    set_x(5, 116);
    set_x(6, -40);
    set_x(7, -62);
    set_x(8, -90);
    set_x(9, -39);
    set_x(10, -55);
    set_x(11, -87);
    set_x(12, -53);
    set_x(13, -5);
    set_x(14, -97);
    set_x(15, 110);
    set_x(16, -68);
    set_x(17, -19);
    set_x(18, -117);
    set_x(19, 36);
    set_x(20, -105);
    set_x(21, -3);
    set_x(22, 4);
    set_x(23, -68);
    set_x(24, -79);
    set_x(25, -105);
    set_x(26, -84);
    set_x(27, -69);
    set_x(28, 57);
    set_x(29, 100);
    set_x(30, -123);
    set_x(31, 30);
    set_x(32, -78);
    set_x(33, -118);
    set_x(34, 116);
    set_x(35, 23);
    set_x(36, 23);
    set_x(37, -6);
    set_x(38, 47);
    set_x(39, 109);
    set_x(40, 31);
    set_x(41, 92);
    set_x(42, 70);
    set_x(43, 72);
    set_x(44, 38);
    set_x(45, 59);
    set_x(46, -59);
    set_x(47, -67);
    set_x(48, -112);
    set_x(49, 63);
    set_x(50, -108);
    set_x(51, -118);
    set_x(52, 98);
    set_x(53, -111);
    set_x(54, 19);
    set_x(55, 56);
    set_x(56, 115);
    set_x(57, -20);
    set_x(58, -10);
    set_x(59, -51);
    set_x(60, -32);
    set_x(61, 47);
    set_x(62, 116);
    set_x(63, 78);
    #1;
    for (row = 0; row < M; row = row + 1) begin
      if ($signed(y_direct[row*ACCW +: ACCW]) !== expected_y(12, row)) begin
        $display("DIRECT_FAIL tc=12 row=%0d got=%0d exp=%0d", row, $signed(y_direct[row*ACCW +: ACCW]), expected_y(12, row));
        errors = errors + 1;
      end else begin
        checks = checks + 1;
      end
      if ($signed(y_pair[row*ACCW +: ACCW]) !== expected_y(12, row)) begin
        $display("COPYNEG_FAIL tc=12 row=%0d got=%0d exp=%0d", row, $signed(y_pair[row*ACCW +: ACCW]), expected_y(12, row));
        errors = errors + 1;
      end else begin
        checks = checks + 1;
      end
      if ($signed(y_cse[row*ACCW +: ACCW]) !== expected_y(12, row)) begin
        $display("CSE_FAIL tc=12 row=%0d got=%0d exp=%0d", row, $signed(y_cse[row*ACCW +: ACCW]), expected_y(12, row));
        errors = errors + 1;
      end else begin
        checks = checks + 1;
      end
    end
    i_x_flat = '0;
    set_x(0, 112);
    set_x(1, 10);
    set_x(2, -19);
    set_x(3, 22);
    set_x(4, 115);
    set_x(5, -4);
    set_x(6, 111);
    set_x(7, 2);
    set_x(8, -51);
    set_x(9, 105);
    set_x(10, -24);
    set_x(11, -59);
    set_x(12, 26);
    set_x(13, 17);
    set_x(14, -101);
    set_x(15, -52);
    set_x(16, 3);
    set_x(17, 21);
    set_x(18, -71);
    set_x(19, 122);
    set_x(20, -1);
    set_x(21, -8);
    set_x(22, -30);
    set_x(23, 43);
    set_x(24, -94);
    set_x(25, 114);
    set_x(26, -65);
    set_x(27, -123);
    set_x(28, -4);
    set_x(29, 53);
    set_x(30, 87);
    set_x(31, -24);
    set_x(32, 41);
    set_x(33, -49);
    set_x(34, 121);
    set_x(35, 100);
    set_x(36, -100);
    set_x(37, -57);
    set_x(38, -40);
    set_x(39, 53);
    set_x(40, -7);
    set_x(41, -115);
    set_x(42, 92);
    set_x(43, 36);
    set_x(44, -95);
    set_x(45, 18);
    set_x(46, 90);
    set_x(47, 95);
    set_x(48, -18);
    set_x(49, -45);
    set_x(50, 16);
    set_x(51, 78);
    set_x(52, -62);
    set_x(53, 63);
    set_x(54, -1);
    set_x(55, -88);
    set_x(56, 123);
    set_x(57, 54);
    set_x(58, -114);
    set_x(59, 87);
    set_x(60, -17);
    set_x(61, -36);
    set_x(62, 81);
    set_x(63, 44);
    #1;
    for (row = 0; row < M; row = row + 1) begin
      if ($signed(y_direct[row*ACCW +: ACCW]) !== expected_y(13, row)) begin
        $display("DIRECT_FAIL tc=13 row=%0d got=%0d exp=%0d", row, $signed(y_direct[row*ACCW +: ACCW]), expected_y(13, row));
        errors = errors + 1;
      end else begin
        checks = checks + 1;
      end
      if ($signed(y_pair[row*ACCW +: ACCW]) !== expected_y(13, row)) begin
        $display("COPYNEG_FAIL tc=13 row=%0d got=%0d exp=%0d", row, $signed(y_pair[row*ACCW +: ACCW]), expected_y(13, row));
        errors = errors + 1;
      end else begin
        checks = checks + 1;
      end
      if ($signed(y_cse[row*ACCW +: ACCW]) !== expected_y(13, row)) begin
        $display("CSE_FAIL tc=13 row=%0d got=%0d exp=%0d", row, $signed(y_cse[row*ACCW +: ACCW]), expected_y(13, row));
        errors = errors + 1;
      end else begin
        checks = checks + 1;
      end
    end
    i_x_flat = '0;
    set_x(0, 47);
    set_x(1, 28);
    set_x(2, 24);
    set_x(3, 24);
    set_x(4, -14);
    set_x(5, 27);
    set_x(6, 127);
    set_x(7, 107);
    set_x(8, 68);
    set_x(9, -127);
    set_x(10, 111);
    set_x(11, 17);
    set_x(12, -44);
    set_x(13, 72);
    set_x(14, -49);
    set_x(15, -75);
    set_x(16, 12);
    set_x(17, -120);
    set_x(18, -102);
    set_x(19, 92);
    set_x(20, 25);
    set_x(21, -18);
    set_x(22, 59);
    set_x(23, 12);
    set_x(24, -64);
    set_x(25, 20);
    set_x(26, -86);
    set_x(27, -51);
    set_x(28, -30);
    set_x(29, 37);
    set_x(30, 114);
    set_x(31, -68);
    set_x(32, -87);
    set_x(33, 3);
    set_x(34, -20);
    set_x(35, 27);
    set_x(36, -26);
    set_x(37, -31);
    set_x(38, -13);
    set_x(39, -101);
    set_x(40, 97);
    set_x(41, 34);
    set_x(42, -99);
    set_x(43, -109);
    set_x(44, -20);
    set_x(45, -52);
    set_x(46, -61);
    set_x(47, -80);
    set_x(48, -27);
    set_x(49, 53);
    set_x(50, 7);
    set_x(51, -104);
    set_x(52, 115);
    set_x(53, -31);
    set_x(54, 82);
    set_x(55, -118);
    set_x(56, -53);
    set_x(57, -113);
    set_x(58, 80);
    set_x(59, 30);
    set_x(60, -55);
    set_x(61, -75);
    set_x(62, 23);
    set_x(63, 72);
    #1;
    for (row = 0; row < M; row = row + 1) begin
      if ($signed(y_direct[row*ACCW +: ACCW]) !== expected_y(14, row)) begin
        $display("DIRECT_FAIL tc=14 row=%0d got=%0d exp=%0d", row, $signed(y_direct[row*ACCW +: ACCW]), expected_y(14, row));
        errors = errors + 1;
      end else begin
        checks = checks + 1;
      end
      if ($signed(y_pair[row*ACCW +: ACCW]) !== expected_y(14, row)) begin
        $display("COPYNEG_FAIL tc=14 row=%0d got=%0d exp=%0d", row, $signed(y_pair[row*ACCW +: ACCW]), expected_y(14, row));
        errors = errors + 1;
      end else begin
        checks = checks + 1;
      end
      if ($signed(y_cse[row*ACCW +: ACCW]) !== expected_y(14, row)) begin
        $display("CSE_FAIL tc=14 row=%0d got=%0d exp=%0d", row, $signed(y_cse[row*ACCW +: ACCW]), expected_y(14, row));
        errors = errors + 1;
      end else begin
        checks = checks + 1;
      end
    end
    i_x_flat = '0;
    set_x(0, 18);
    set_x(1, 59);
    set_x(2, 44);
    set_x(3, 9);
    set_x(4, 16);
    set_x(5, 50);
    set_x(6, -94);
    set_x(7, -78);
    set_x(8, -115);
    set_x(9, 70);
    set_x(10, -31);
    set_x(11, 84);
    set_x(12, -104);
    set_x(13, 42);
    set_x(14, 106);
    set_x(15, -112);
    set_x(16, -62);
    set_x(17, 12);
    set_x(18, 28);
    set_x(19, -42);
    set_x(20, -42);
    set_x(21, 81);
    set_x(22, -75);
    set_x(23, 39);
    set_x(24, -37);
    set_x(25, -113);
    set_x(26, -19);
    set_x(27, -80);
    set_x(28, 38);
    set_x(29, 7);
    set_x(30, 84);
    set_x(31, 62);
    set_x(32, 19);
    set_x(33, -43);
    set_x(34, -25);
    set_x(35, -47);
    set_x(36, -84);
    set_x(37, -61);
    set_x(38, 123);
    set_x(39, 35);
    set_x(40, -38);
    set_x(41, -21);
    set_x(42, -28);
    set_x(43, 18);
    set_x(44, 34);
    set_x(45, 20);
    set_x(46, -121);
    set_x(47, -15);
    set_x(48, 5);
    set_x(49, -112);
    set_x(50, -34);
    set_x(51, 83);
    set_x(52, 89);
    set_x(53, 55);
    set_x(54, -94);
    set_x(55, 76);
    set_x(56, 78);
    set_x(57, -72);
    set_x(58, -67);
    set_x(59, 27);
    set_x(60, -72);
    set_x(61, 57);
    set_x(62, 8);
    set_x(63, 116);
    #1;
    for (row = 0; row < M; row = row + 1) begin
      if ($signed(y_direct[row*ACCW +: ACCW]) !== expected_y(15, row)) begin
        $display("DIRECT_FAIL tc=15 row=%0d got=%0d exp=%0d", row, $signed(y_direct[row*ACCW +: ACCW]), expected_y(15, row));
        errors = errors + 1;
      end else begin
        checks = checks + 1;
      end
      if ($signed(y_pair[row*ACCW +: ACCW]) !== expected_y(15, row)) begin
        $display("COPYNEG_FAIL tc=15 row=%0d got=%0d exp=%0d", row, $signed(y_pair[row*ACCW +: ACCW]), expected_y(15, row));
        errors = errors + 1;
      end else begin
        checks = checks + 1;
      end
      if ($signed(y_cse[row*ACCW +: ACCW]) !== expected_y(15, row)) begin
        $display("CSE_FAIL tc=15 row=%0d got=%0d exp=%0d", row, $signed(y_cse[row*ACCW +: ACCW]), expected_y(15, row));
        errors = errors + 1;
      end else begin
        checks = checks + 1;
      end
    end
    i_x_flat = '0;
    set_x(0, 127);
    set_x(1, 3);
    set_x(2, 91);
    set_x(3, 92);
    set_x(4, 21);
    set_x(5, 54);
    set_x(6, -28);
    set_x(7, -23);
    set_x(8, -52);
    set_x(9, -81);
    set_x(10, 71);
    set_x(11, -46);
    set_x(12, -24);
    set_x(13, 99);
    set_x(14, 48);
    set_x(15, -77);
    set_x(16, 9);
    set_x(17, -58);
    set_x(18, -104);
    set_x(19, 78);
    set_x(20, 17);
    set_x(21, -26);
    set_x(22, 99);
    set_x(23, -42);
    set_x(24, -20);
    set_x(25, 5);
    set_x(26, 23);
    set_x(27, -29);
    set_x(28, -8);
    set_x(29, -20);
    set_x(30, -127);
    set_x(31, -106);
    set_x(32, -53);
    set_x(33, 59);
    set_x(34, -6);
    set_x(35, -28);
    set_x(36, -125);
    set_x(37, 109);
    set_x(38, 103);
    set_x(39, 61);
    set_x(40, 20);
    set_x(41, 17);
    set_x(42, -116);
    set_x(43, -105);
    set_x(44, -7);
    set_x(45, -112);
    set_x(46, 33);
    set_x(47, 28);
    set_x(48, 55);
    set_x(49, -47);
    set_x(50, -76);
    set_x(51, -76);
    set_x(52, 1);
    set_x(53, 27);
    set_x(54, 39);
    set_x(55, -19);
    set_x(56, 34);
    set_x(57, 89);
    set_x(58, 108);
    set_x(59, -78);
    set_x(60, 5);
    set_x(61, -62);
    set_x(62, 43);
    set_x(63, -15);
    #1;
    for (row = 0; row < M; row = row + 1) begin
      if ($signed(y_direct[row*ACCW +: ACCW]) !== expected_y(16, row)) begin
        $display("DIRECT_FAIL tc=16 row=%0d got=%0d exp=%0d", row, $signed(y_direct[row*ACCW +: ACCW]), expected_y(16, row));
        errors = errors + 1;
      end else begin
        checks = checks + 1;
      end
      if ($signed(y_pair[row*ACCW +: ACCW]) !== expected_y(16, row)) begin
        $display("COPYNEG_FAIL tc=16 row=%0d got=%0d exp=%0d", row, $signed(y_pair[row*ACCW +: ACCW]), expected_y(16, row));
        errors = errors + 1;
      end else begin
        checks = checks + 1;
      end
      if ($signed(y_cse[row*ACCW +: ACCW]) !== expected_y(16, row)) begin
        $display("CSE_FAIL tc=16 row=%0d got=%0d exp=%0d", row, $signed(y_cse[row*ACCW +: ACCW]), expected_y(16, row));
        errors = errors + 1;
      end else begin
        checks = checks + 1;
      end
    end
    i_x_flat = '0;
    set_x(0, 105);
    set_x(1, -59);
    set_x(2, -103);
    set_x(3, 8);
    set_x(4, -5);
    set_x(5, -102);
    set_x(6, 62);
    set_x(7, -17);
    set_x(8, -33);
    set_x(9, 62);
    set_x(10, -16);
    set_x(11, -98);
    set_x(12, 33);
    set_x(13, -10);
    set_x(14, 92);
    set_x(15, -114);
    set_x(16, -18);
    set_x(17, 95);
    set_x(18, 83);
    set_x(19, -30);
    set_x(20, -92);
    set_x(21, 50);
    set_x(22, 91);
    set_x(23, 100);
    set_x(24, 70);
    set_x(25, 63);
    set_x(26, 99);
    set_x(27, -30);
    set_x(28, -51);
    set_x(29, -116);
    set_x(30, -16);
    set_x(31, 86);
    set_x(32, 8);
    set_x(33, -53);
    set_x(34, -117);
    set_x(35, -103);
    set_x(36, 123);
    set_x(37, -20);
    set_x(38, 46);
    set_x(39, 122);
    set_x(40, -128);
    set_x(41, 127);
    set_x(42, 102);
    set_x(43, 116);
    set_x(44, 16);
    set_x(45, -14);
    set_x(46, 87);
    set_x(47, -82);
    set_x(48, -50);
    set_x(49, -58);
    set_x(50, -73);
    set_x(51, -77);
    set_x(52, -12);
    set_x(53, -36);
    set_x(54, 84);
    set_x(55, -64);
    set_x(56, 106);
    set_x(57, 37);
    set_x(58, 61);
    set_x(59, 42);
    set_x(60, -114);
    set_x(61, 52);
    set_x(62, 109);
    set_x(63, -3);
    #1;
    for (row = 0; row < M; row = row + 1) begin
      if ($signed(y_direct[row*ACCW +: ACCW]) !== expected_y(17, row)) begin
        $display("DIRECT_FAIL tc=17 row=%0d got=%0d exp=%0d", row, $signed(y_direct[row*ACCW +: ACCW]), expected_y(17, row));
        errors = errors + 1;
      end else begin
        checks = checks + 1;
      end
      if ($signed(y_pair[row*ACCW +: ACCW]) !== expected_y(17, row)) begin
        $display("COPYNEG_FAIL tc=17 row=%0d got=%0d exp=%0d", row, $signed(y_pair[row*ACCW +: ACCW]), expected_y(17, row));
        errors = errors + 1;
      end else begin
        checks = checks + 1;
      end
      if ($signed(y_cse[row*ACCW +: ACCW]) !== expected_y(17, row)) begin
        $display("CSE_FAIL tc=17 row=%0d got=%0d exp=%0d", row, $signed(y_cse[row*ACCW +: ACCW]), expected_y(17, row));
        errors = errors + 1;
      end else begin
        checks = checks + 1;
      end
    end
    i_x_flat = '0;
    set_x(0, 124);
    set_x(1, 13);
    set_x(2, 18);
    set_x(3, -71);
    set_x(4, 69);
    set_x(5, 68);
    set_x(6, 30);
    set_x(7, -128);
    set_x(8, -29);
    set_x(9, -61);
    set_x(10, 86);
    set_x(11, 55);
    set_x(12, 58);
    set_x(13, -43);
    set_x(14, -24);
    set_x(15, -20);
    set_x(16, 46);
    set_x(17, 20);
    set_x(18, 22);
    set_x(19, -83);
    set_x(20, -12);
    set_x(21, -71);
    set_x(22, 7);
    set_x(23, 46);
    set_x(24, -61);
    set_x(25, -7);
    set_x(26, 12);
    set_x(27, -120);
    set_x(28, -10);
    set_x(29, -44);
    set_x(30, 106);
    set_x(31, -19);
    set_x(32, -100);
    set_x(33, -8);
    set_x(34, -5);
    set_x(35, 125);
    set_x(36, 108);
    set_x(37, 29);
    set_x(38, 16);
    set_x(39, 81);
    set_x(40, 87);
    set_x(41, 16);
    set_x(42, -67);
    set_x(43, 66);
    set_x(44, -78);
    set_x(45, -75);
    set_x(46, 56);
    set_x(47, -113);
    set_x(48, 34);
    set_x(49, 55);
    set_x(50, 17);
    set_x(51, -16);
    set_x(52, -83);
    set_x(53, 44);
    set_x(54, -32);
    set_x(55, 44);
    set_x(56, -78);
    set_x(57, -31);
    set_x(58, 106);
    set_x(59, 77);
    set_x(60, -7);
    set_x(61, -17);
    set_x(62, -41);
    set_x(63, 1);
    #1;
    for (row = 0; row < M; row = row + 1) begin
      if ($signed(y_direct[row*ACCW +: ACCW]) !== expected_y(18, row)) begin
        $display("DIRECT_FAIL tc=18 row=%0d got=%0d exp=%0d", row, $signed(y_direct[row*ACCW +: ACCW]), expected_y(18, row));
        errors = errors + 1;
      end else begin
        checks = checks + 1;
      end
      if ($signed(y_pair[row*ACCW +: ACCW]) !== expected_y(18, row)) begin
        $display("COPYNEG_FAIL tc=18 row=%0d got=%0d exp=%0d", row, $signed(y_pair[row*ACCW +: ACCW]), expected_y(18, row));
        errors = errors + 1;
      end else begin
        checks = checks + 1;
      end
      if ($signed(y_cse[row*ACCW +: ACCW]) !== expected_y(18, row)) begin
        $display("CSE_FAIL tc=18 row=%0d got=%0d exp=%0d", row, $signed(y_cse[row*ACCW +: ACCW]), expected_y(18, row));
        errors = errors + 1;
      end else begin
        checks = checks + 1;
      end
    end
    i_x_flat = '0;
    set_x(0, 74);
    set_x(1, 78);
    set_x(2, 21);
    set_x(3, -125);
    set_x(4, 89);
    set_x(5, -77);
    set_x(6, -119);
    set_x(7, -120);
    set_x(8, 89);
    set_x(9, -47);
    set_x(10, 107);
    set_x(11, -67);
    set_x(12, -36);
    set_x(13, -50);
    set_x(14, 9);
    set_x(15, 76);
    set_x(16, 113);
    set_x(17, 22);
    set_x(18, 116);
    set_x(19, -26);
    set_x(20, -3);
    set_x(21, 122);
    set_x(22, 124);
    set_x(23, -98);
    set_x(24, -26);
    set_x(25, -67);
    set_x(26, 23);
    set_x(27, 111);
    set_x(28, -13);
    set_x(29, -87);
    set_x(30, 57);
    set_x(31, 79);
    set_x(32, -78);
    set_x(33, 10);
    set_x(34, -70);
    set_x(35, 72);
    set_x(36, 33);
    set_x(37, -67);
    set_x(38, 90);
    set_x(39, -6);
    set_x(40, -55);
    set_x(41, 9);
    set_x(42, -73);
    set_x(43, 64);
    set_x(44, -82);
    set_x(45, 69);
    set_x(46, 60);
    set_x(47, 22);
    set_x(48, 99);
    set_x(49, -110);
    set_x(50, -119);
    set_x(51, -18);
    set_x(52, -92);
    set_x(53, 120);
    set_x(54, -8);
    set_x(55, 68);
    set_x(56, 2);
    set_x(57, -61);
    set_x(58, -82);
    set_x(59, 7);
    set_x(60, -78);
    set_x(61, -20);
    set_x(62, 74);
    set_x(63, 101);
    #1;
    for (row = 0; row < M; row = row + 1) begin
      if ($signed(y_direct[row*ACCW +: ACCW]) !== expected_y(19, row)) begin
        $display("DIRECT_FAIL tc=19 row=%0d got=%0d exp=%0d", row, $signed(y_direct[row*ACCW +: ACCW]), expected_y(19, row));
        errors = errors + 1;
      end else begin
        checks = checks + 1;
      end
      if ($signed(y_pair[row*ACCW +: ACCW]) !== expected_y(19, row)) begin
        $display("COPYNEG_FAIL tc=19 row=%0d got=%0d exp=%0d", row, $signed(y_pair[row*ACCW +: ACCW]), expected_y(19, row));
        errors = errors + 1;
      end else begin
        checks = checks + 1;
      end
      if ($signed(y_cse[row*ACCW +: ACCW]) !== expected_y(19, row)) begin
        $display("CSE_FAIL tc=19 row=%0d got=%0d exp=%0d", row, $signed(y_cse[row*ACCW +: ACCW]), expected_y(19, row));
        errors = errors + 1;
      end else begin
        checks = checks + 1;
      end
    end
    i_x_flat = '0;
    set_x(0, 48);
    set_x(1, -15);
    set_x(2, -21);
    set_x(3, 8);
    set_x(4, 42);
    set_x(5, 102);
    set_x(6, 94);
    set_x(7, -47);
    set_x(8, 91);
    set_x(9, -47);
    set_x(10, -110);
    set_x(11, 38);
    set_x(12, 113);
    set_x(13, 1);
    set_x(14, -53);
    set_x(15, 54);
    set_x(16, 20);
    set_x(17, 58);
    set_x(18, -104);
    set_x(19, -15);
    set_x(20, -14);
    set_x(21, -69);
    set_x(22, 8);
    set_x(23, -107);
    set_x(24, 109);
    set_x(25, -7);
    set_x(26, 71);
    set_x(27, -82);
    set_x(28, -66);
    set_x(29, 117);
    set_x(30, -7);
    set_x(31, 24);
    set_x(32, -125);
    set_x(33, -123);
    set_x(34, 77);
    set_x(35, 127);
    set_x(36, -55);
    set_x(37, -29);
    set_x(38, 120);
    set_x(39, 50);
    set_x(40, -49);
    set_x(41, 52);
    set_x(42, -101);
    set_x(43, -104);
    set_x(44, -62);
    set_x(45, -2);
    set_x(46, -127);
    set_x(47, -82);
    set_x(48, 8);
    set_x(49, 18);
    set_x(50, 76);
    set_x(51, 28);
    set_x(52, 8);
    set_x(53, 48);
    set_x(54, -70);
    set_x(55, 71);
    set_x(56, -46);
    set_x(57, 31);
    set_x(58, 38);
    set_x(59, 57);
    set_x(60, 126);
    set_x(61, 99);
    set_x(62, 8);
    set_x(63, -65);
    #1;
    for (row = 0; row < M; row = row + 1) begin
      if ($signed(y_direct[row*ACCW +: ACCW]) !== expected_y(20, row)) begin
        $display("DIRECT_FAIL tc=20 row=%0d got=%0d exp=%0d", row, $signed(y_direct[row*ACCW +: ACCW]), expected_y(20, row));
        errors = errors + 1;
      end else begin
        checks = checks + 1;
      end
      if ($signed(y_pair[row*ACCW +: ACCW]) !== expected_y(20, row)) begin
        $display("COPYNEG_FAIL tc=20 row=%0d got=%0d exp=%0d", row, $signed(y_pair[row*ACCW +: ACCW]), expected_y(20, row));
        errors = errors + 1;
      end else begin
        checks = checks + 1;
      end
      if ($signed(y_cse[row*ACCW +: ACCW]) !== expected_y(20, row)) begin
        $display("CSE_FAIL tc=20 row=%0d got=%0d exp=%0d", row, $signed(y_cse[row*ACCW +: ACCW]), expected_y(20, row));
        errors = errors + 1;
      end else begin
        checks = checks + 1;
      end
    end
    i_x_flat = '0;
    set_x(0, 92);
    set_x(1, -64);
    set_x(2, -127);
    set_x(3, 36);
    set_x(4, 58);
    set_x(5, 50);
    set_x(6, -23);
    set_x(7, 3);
    set_x(8, -29);
    set_x(9, 66);
    set_x(10, -103);
    set_x(11, 114);
    set_x(12, 104);
    set_x(13, 2);
    set_x(14, -52);
    set_x(15, -65);
    set_x(16, -46);
    set_x(17, -9);
    set_x(18, 30);
    set_x(19, 77);
    set_x(20, 118);
    set_x(21, -103);
    set_x(22, 39);
    set_x(23, -69);
    set_x(24, 83);
    set_x(25, 22);
    set_x(26, 125);
    set_x(27, -61);
    set_x(28, 96);
    set_x(29, 31);
    set_x(30, -28);
    set_x(31, 6);
    set_x(32, -46);
    set_x(33, -81);
    set_x(34, -116);
    set_x(35, -124);
    set_x(36, 64);
    set_x(37, 8);
    set_x(38, 99);
    set_x(39, 17);
    set_x(40, -128);
    set_x(41, -90);
    set_x(42, -85);
    set_x(43, -30);
    set_x(44, -53);
    set_x(45, 60);
    set_x(46, 119);
    set_x(47, -70);
    set_x(48, 16);
    set_x(49, -95);
    set_x(50, -4);
    set_x(51, -52);
    set_x(52, 126);
    set_x(53, 16);
    set_x(54, -20);
    set_x(55, -59);
    set_x(56, 37);
    set_x(57, -118);
    set_x(58, -6);
    set_x(59, -29);
    set_x(60, 85);
    set_x(61, -107);
    set_x(62, 119);
    set_x(63, -30);
    #1;
    for (row = 0; row < M; row = row + 1) begin
      if ($signed(y_direct[row*ACCW +: ACCW]) !== expected_y(21, row)) begin
        $display("DIRECT_FAIL tc=21 row=%0d got=%0d exp=%0d", row, $signed(y_direct[row*ACCW +: ACCW]), expected_y(21, row));
        errors = errors + 1;
      end else begin
        checks = checks + 1;
      end
      if ($signed(y_pair[row*ACCW +: ACCW]) !== expected_y(21, row)) begin
        $display("COPYNEG_FAIL tc=21 row=%0d got=%0d exp=%0d", row, $signed(y_pair[row*ACCW +: ACCW]), expected_y(21, row));
        errors = errors + 1;
      end else begin
        checks = checks + 1;
      end
      if ($signed(y_cse[row*ACCW +: ACCW]) !== expected_y(21, row)) begin
        $display("CSE_FAIL tc=21 row=%0d got=%0d exp=%0d", row, $signed(y_cse[row*ACCW +: ACCW]), expected_y(21, row));
        errors = errors + 1;
      end else begin
        checks = checks + 1;
      end
    end
    i_x_flat = '0;
    set_x(0, 92);
    set_x(1, -106);
    set_x(2, 35);
    set_x(3, 18);
    set_x(4, 70);
    set_x(5, -11);
    set_x(6, -9);
    set_x(7, -77);
    set_x(8, 120);
    set_x(9, 28);
    set_x(10, -1);
    set_x(11, -49);
    set_x(12, 101);
    set_x(13, 44);
    set_x(14, 6);
    set_x(15, -39);
    set_x(16, -77);
    set_x(17, -119);
    set_x(18, 108);
    set_x(19, 0);
    set_x(20, 46);
    set_x(21, -22);
    set_x(22, -38);
    set_x(23, 97);
    set_x(24, -46);
    set_x(25, 41);
    set_x(26, 19);
    set_x(27, -97);
    set_x(28, 101);
    set_x(29, -39);
    set_x(30, -15);
    set_x(31, -12);
    set_x(32, -83);
    set_x(33, -122);
    set_x(34, -105);
    set_x(35, 39);
    set_x(36, -126);
    set_x(37, 86);
    set_x(38, 101);
    set_x(39, 88);
    set_x(40, -116);
    set_x(41, -36);
    set_x(42, 59);
    set_x(43, 5);
    set_x(44, 92);
    set_x(45, 118);
    set_x(46, -51);
    set_x(47, -27);
    set_x(48, -74);
    set_x(49, -119);
    set_x(50, 22);
    set_x(51, -116);
    set_x(52, -36);
    set_x(53, -118);
    set_x(54, -47);
    set_x(55, -11);
    set_x(56, -31);
    set_x(57, -8);
    set_x(58, 50);
    set_x(59, -58);
    set_x(60, 48);
    set_x(61, -49);
    set_x(62, -127);
    set_x(63, 122);
    #1;
    for (row = 0; row < M; row = row + 1) begin
      if ($signed(y_direct[row*ACCW +: ACCW]) !== expected_y(22, row)) begin
        $display("DIRECT_FAIL tc=22 row=%0d got=%0d exp=%0d", row, $signed(y_direct[row*ACCW +: ACCW]), expected_y(22, row));
        errors = errors + 1;
      end else begin
        checks = checks + 1;
      end
      if ($signed(y_pair[row*ACCW +: ACCW]) !== expected_y(22, row)) begin
        $display("COPYNEG_FAIL tc=22 row=%0d got=%0d exp=%0d", row, $signed(y_pair[row*ACCW +: ACCW]), expected_y(22, row));
        errors = errors + 1;
      end else begin
        checks = checks + 1;
      end
      if ($signed(y_cse[row*ACCW +: ACCW]) !== expected_y(22, row)) begin
        $display("CSE_FAIL tc=22 row=%0d got=%0d exp=%0d", row, $signed(y_cse[row*ACCW +: ACCW]), expected_y(22, row));
        errors = errors + 1;
      end else begin
        checks = checks + 1;
      end
    end
    i_x_flat = '0;
    set_x(0, 79);
    set_x(1, 82);
    set_x(2, -71);
    set_x(3, 88);
    set_x(4, -84);
    set_x(5, 30);
    set_x(6, 125);
    set_x(7, 4);
    set_x(8, -81);
    set_x(9, -128);
    set_x(10, 26);
    set_x(11, 67);
    set_x(12, 13);
    set_x(13, -98);
    set_x(14, -57);
    set_x(15, -80);
    set_x(16, -71);
    set_x(17, -89);
    set_x(18, -121);
    set_x(19, -78);
    set_x(20, 0);
    set_x(21, 73);
    set_x(22, 106);
    set_x(23, 31);
    set_x(24, -94);
    set_x(25, 75);
    set_x(26, 107);
    set_x(27, 3);
    set_x(28, 124);
    set_x(29, 110);
    set_x(30, -111);
    set_x(31, 11);
    set_x(32, 124);
    set_x(33, 92);
    set_x(34, 74);
    set_x(35, 10);
    set_x(36, -124);
    set_x(37, -113);
    set_x(38, -96);
    set_x(39, -68);
    set_x(40, -47);
    set_x(41, 71);
    set_x(42, 116);
    set_x(43, -26);
    set_x(44, -69);
    set_x(45, -84);
    set_x(46, 39);
    set_x(47, 44);
    set_x(48, -51);
    set_x(49, -97);
    set_x(50, -61);
    set_x(51, -80);
    set_x(52, -118);
    set_x(53, -10);
    set_x(54, -115);
    set_x(55, -102);
    set_x(56, 75);
    set_x(57, 126);
    set_x(58, 24);
    set_x(59, -31);
    set_x(60, -38);
    set_x(61, 121);
    set_x(62, -106);
    set_x(63, 103);
    #1;
    for (row = 0; row < M; row = row + 1) begin
      if ($signed(y_direct[row*ACCW +: ACCW]) !== expected_y(23, row)) begin
        $display("DIRECT_FAIL tc=23 row=%0d got=%0d exp=%0d", row, $signed(y_direct[row*ACCW +: ACCW]), expected_y(23, row));
        errors = errors + 1;
      end else begin
        checks = checks + 1;
      end
      if ($signed(y_pair[row*ACCW +: ACCW]) !== expected_y(23, row)) begin
        $display("COPYNEG_FAIL tc=23 row=%0d got=%0d exp=%0d", row, $signed(y_pair[row*ACCW +: ACCW]), expected_y(23, row));
        errors = errors + 1;
      end else begin
        checks = checks + 1;
      end
      if ($signed(y_cse[row*ACCW +: ACCW]) !== expected_y(23, row)) begin
        $display("CSE_FAIL tc=23 row=%0d got=%0d exp=%0d", row, $signed(y_cse[row*ACCW +: ACCW]), expected_y(23, row));
        errors = errors + 1;
      end else begin
        checks = checks + 1;
      end
    end
    i_x_flat = '0;
    set_x(0, -89);
    set_x(1, -111);
    set_x(2, -70);
    set_x(3, 88);
    set_x(4, -54);
    set_x(5, -43);
    set_x(6, 81);
    set_x(7, -8);
    set_x(8, -99);
    set_x(9, 87);
    set_x(10, -21);
    set_x(11, -33);
    set_x(12, 63);
    set_x(13, -101);
    set_x(14, -84);
    set_x(15, -105);
    set_x(16, 57);
    set_x(17, -120);
    set_x(18, -55);
    set_x(19, 13);
    set_x(20, 43);
    set_x(21, 57);
    set_x(22, 82);
    set_x(23, 55);
    set_x(24, -83);
    set_x(25, 50);
    set_x(26, -100);
    set_x(27, -77);
    set_x(28, -14);
    set_x(29, 93);
    set_x(30, 82);
    set_x(31, -123);
    set_x(32, -23);
    set_x(33, -48);
    set_x(34, 33);
    set_x(35, 21);
    set_x(36, 111);
    set_x(37, -55);
    set_x(38, 15);
    set_x(39, -17);
    set_x(40, -116);
    set_x(41, -90);
    set_x(42, 81);
    set_x(43, 111);
    set_x(44, 34);
    set_x(45, 46);
    set_x(46, -21);
    set_x(47, -119);
    set_x(48, 126);
    set_x(49, 86);
    set_x(50, 48);
    set_x(51, 16);
    set_x(52, 64);
    set_x(53, -94);
    set_x(54, -104);
    set_x(55, -110);
    set_x(56, 50);
    set_x(57, -28);
    set_x(58, 35);
    set_x(59, -53);
    set_x(60, -11);
    set_x(61, -102);
    set_x(62, -93);
    set_x(63, 107);
    #1;
    for (row = 0; row < M; row = row + 1) begin
      if ($signed(y_direct[row*ACCW +: ACCW]) !== expected_y(24, row)) begin
        $display("DIRECT_FAIL tc=24 row=%0d got=%0d exp=%0d", row, $signed(y_direct[row*ACCW +: ACCW]), expected_y(24, row));
        errors = errors + 1;
      end else begin
        checks = checks + 1;
      end
      if ($signed(y_pair[row*ACCW +: ACCW]) !== expected_y(24, row)) begin
        $display("COPYNEG_FAIL tc=24 row=%0d got=%0d exp=%0d", row, $signed(y_pair[row*ACCW +: ACCW]), expected_y(24, row));
        errors = errors + 1;
      end else begin
        checks = checks + 1;
      end
      if ($signed(y_cse[row*ACCW +: ACCW]) !== expected_y(24, row)) begin
        $display("CSE_FAIL tc=24 row=%0d got=%0d exp=%0d", row, $signed(y_cse[row*ACCW +: ACCW]), expected_y(24, row));
        errors = errors + 1;
      end else begin
        checks = checks + 1;
      end
    end
    i_x_flat = '0;
    set_x(0, 37);
    set_x(1, -11);
    set_x(2, -90);
    set_x(3, 25);
    set_x(4, -16);
    set_x(5, 61);
    set_x(6, -90);
    set_x(7, 73);
    set_x(8, 10);
    set_x(9, -59);
    set_x(10, -43);
    set_x(11, 112);
    set_x(12, 23);
    set_x(13, 65);
    set_x(14, -105);
    set_x(15, -52);
    set_x(16, -46);
    set_x(17, 0);
    set_x(18, -124);
    set_x(19, -51);
    set_x(20, -35);
    set_x(21, 18);
    set_x(22, -26);
    set_x(23, -65);
    set_x(24, 115);
    set_x(25, -128);
    set_x(26, 0);
    set_x(27, -122);
    set_x(28, -119);
    set_x(29, -47);
    set_x(30, -81);
    set_x(31, 17);
    set_x(32, -65);
    set_x(33, 85);
    set_x(34, 109);
    set_x(35, -119);
    set_x(36, 85);
    set_x(37, -115);
    set_x(38, -77);
    set_x(39, 115);
    set_x(40, 61);
    set_x(41, -89);
    set_x(42, -92);
    set_x(43, -128);
    set_x(44, 115);
    set_x(45, -115);
    set_x(46, 102);
    set_x(47, 30);
    set_x(48, 18);
    set_x(49, -13);
    set_x(50, -74);
    set_x(51, 52);
    set_x(52, -51);
    set_x(53, -19);
    set_x(54, 26);
    set_x(55, -41);
    set_x(56, -24);
    set_x(57, -104);
    set_x(58, -105);
    set_x(59, 66);
    set_x(60, -75);
    set_x(61, -1);
    set_x(62, -126);
    set_x(63, 119);
    #1;
    for (row = 0; row < M; row = row + 1) begin
      if ($signed(y_direct[row*ACCW +: ACCW]) !== expected_y(25, row)) begin
        $display("DIRECT_FAIL tc=25 row=%0d got=%0d exp=%0d", row, $signed(y_direct[row*ACCW +: ACCW]), expected_y(25, row));
        errors = errors + 1;
      end else begin
        checks = checks + 1;
      end
      if ($signed(y_pair[row*ACCW +: ACCW]) !== expected_y(25, row)) begin
        $display("COPYNEG_FAIL tc=25 row=%0d got=%0d exp=%0d", row, $signed(y_pair[row*ACCW +: ACCW]), expected_y(25, row));
        errors = errors + 1;
      end else begin
        checks = checks + 1;
      end
      if ($signed(y_cse[row*ACCW +: ACCW]) !== expected_y(25, row)) begin
        $display("CSE_FAIL tc=25 row=%0d got=%0d exp=%0d", row, $signed(y_cse[row*ACCW +: ACCW]), expected_y(25, row));
        errors = errors + 1;
      end else begin
        checks = checks + 1;
      end
    end
    i_x_flat = '0;
    set_x(0, -89);
    set_x(1, 111);
    set_x(2, 30);
    set_x(3, 70);
    set_x(4, 99);
    set_x(5, 109);
    set_x(6, -19);
    set_x(7, -96);
    set_x(8, -60);
    set_x(9, -5);
    set_x(10, -60);
    set_x(11, 46);
    set_x(12, -119);
    set_x(13, -56);
    set_x(14, -46);
    set_x(15, -79);
    set_x(16, -20);
    set_x(17, -49);
    set_x(18, 28);
    set_x(19, -59);
    set_x(20, 88);
    set_x(21, 53);
    set_x(22, -73);
    set_x(23, 50);
    set_x(24, -30);
    set_x(25, 70);
    set_x(26, 127);
    set_x(27, -85);
    set_x(28, 82);
    set_x(29, -107);
    set_x(30, -109);
    set_x(31, -80);
    set_x(32, 112);
    set_x(33, 124);
    set_x(34, -97);
    set_x(35, 115);
    set_x(36, 51);
    set_x(37, -26);
    set_x(38, -4);
    set_x(39, 96);
    set_x(40, -118);
    set_x(41, -80);
    set_x(42, 106);
    set_x(43, 117);
    set_x(44, -47);
    set_x(45, -4);
    set_x(46, -80);
    set_x(47, 101);
    set_x(48, -117);
    set_x(49, -112);
    set_x(50, -85);
    set_x(51, 33);
    set_x(52, -92);
    set_x(53, -54);
    set_x(54, -59);
    set_x(55, -24);
    set_x(56, -89);
    set_x(57, 7);
    set_x(58, -95);
    set_x(59, -109);
    set_x(60, -79);
    set_x(61, 11);
    set_x(62, -43);
    set_x(63, 3);
    #1;
    for (row = 0; row < M; row = row + 1) begin
      if ($signed(y_direct[row*ACCW +: ACCW]) !== expected_y(26, row)) begin
        $display("DIRECT_FAIL tc=26 row=%0d got=%0d exp=%0d", row, $signed(y_direct[row*ACCW +: ACCW]), expected_y(26, row));
        errors = errors + 1;
      end else begin
        checks = checks + 1;
      end
      if ($signed(y_pair[row*ACCW +: ACCW]) !== expected_y(26, row)) begin
        $display("COPYNEG_FAIL tc=26 row=%0d got=%0d exp=%0d", row, $signed(y_pair[row*ACCW +: ACCW]), expected_y(26, row));
        errors = errors + 1;
      end else begin
        checks = checks + 1;
      end
      if ($signed(y_cse[row*ACCW +: ACCW]) !== expected_y(26, row)) begin
        $display("CSE_FAIL tc=26 row=%0d got=%0d exp=%0d", row, $signed(y_cse[row*ACCW +: ACCW]), expected_y(26, row));
        errors = errors + 1;
      end else begin
        checks = checks + 1;
      end
    end
    i_x_flat = '0;
    set_x(0, 87);
    set_x(1, 16);
    set_x(2, 50);
    set_x(3, 116);
    set_x(4, -1);
    set_x(5, -82);
    set_x(6, -44);
    set_x(7, -102);
    set_x(8, 49);
    set_x(9, -127);
    set_x(10, 120);
    set_x(11, 7);
    set_x(12, -13);
    set_x(13, -106);
    set_x(14, -9);
    set_x(15, 49);
    set_x(16, 109);
    set_x(17, -47);
    set_x(18, 112);
    set_x(19, -62);
    set_x(20, -112);
    set_x(21, -13);
    set_x(22, 12);
    set_x(23, -62);
    set_x(24, 57);
    set_x(25, 95);
    set_x(26, 64);
    set_x(27, -70);
    set_x(28, 104);
    set_x(29, 96);
    set_x(30, -72);
    set_x(31, -123);
    set_x(32, 118);
    set_x(33, 16);
    set_x(34, 111);
    set_x(35, -58);
    set_x(36, 81);
    set_x(37, 50);
    set_x(38, 109);
    set_x(39, -88);
    set_x(40, -79);
    set_x(41, -39);
    set_x(42, -99);
    set_x(43, 91);
    set_x(44, 25);
    set_x(45, 4);
    set_x(46, -1);
    set_x(47, -77);
    set_x(48, 71);
    set_x(49, -110);
    set_x(50, -25);
    set_x(51, 101);
    set_x(52, 99);
    set_x(53, 55);
    set_x(54, -29);
    set_x(55, -128);
    set_x(56, -75);
    set_x(57, 111);
    set_x(58, 10);
    set_x(59, 115);
    set_x(60, -90);
    set_x(61, 66);
    set_x(62, 90);
    set_x(63, -3);
    #1;
    for (row = 0; row < M; row = row + 1) begin
      if ($signed(y_direct[row*ACCW +: ACCW]) !== expected_y(27, row)) begin
        $display("DIRECT_FAIL tc=27 row=%0d got=%0d exp=%0d", row, $signed(y_direct[row*ACCW +: ACCW]), expected_y(27, row));
        errors = errors + 1;
      end else begin
        checks = checks + 1;
      end
      if ($signed(y_pair[row*ACCW +: ACCW]) !== expected_y(27, row)) begin
        $display("COPYNEG_FAIL tc=27 row=%0d got=%0d exp=%0d", row, $signed(y_pair[row*ACCW +: ACCW]), expected_y(27, row));
        errors = errors + 1;
      end else begin
        checks = checks + 1;
      end
      if ($signed(y_cse[row*ACCW +: ACCW]) !== expected_y(27, row)) begin
        $display("CSE_FAIL tc=27 row=%0d got=%0d exp=%0d", row, $signed(y_cse[row*ACCW +: ACCW]), expected_y(27, row));
        errors = errors + 1;
      end else begin
        checks = checks + 1;
      end
    end
    i_x_flat = '0;
    set_x(0, -82);
    set_x(1, 69);
    set_x(2, -63);
    set_x(3, -42);
    set_x(4, 21);
    set_x(5, -92);
    set_x(6, 61);
    set_x(7, 44);
    set_x(8, -109);
    set_x(9, 57);
    set_x(10, 10);
    set_x(11, -87);
    set_x(12, -112);
    set_x(13, -1);
    set_x(14, -48);
    set_x(15, -119);
    set_x(16, 92);
    set_x(17, 109);
    set_x(18, -50);
    set_x(19, -108);
    set_x(20, -103);
    set_x(21, 97);
    set_x(22, 76);
    set_x(23, 80);
    set_x(24, -119);
    set_x(25, 113);
    set_x(26, 84);
    set_x(27, 10);
    set_x(28, 80);
    set_x(29, 12);
    set_x(30, 65);
    set_x(31, 98);
    set_x(32, 64);
    set_x(33, 71);
    set_x(34, 76);
    set_x(35, -69);
    set_x(36, -125);
    set_x(37, -73);
    set_x(38, 82);
    set_x(39, -93);
    set_x(40, -98);
    set_x(41, -71);
    set_x(42, -65);
    set_x(43, 95);
    set_x(44, -35);
    set_x(45, 120);
    set_x(46, -64);
    set_x(47, -89);
    set_x(48, -71);
    set_x(49, 55);
    set_x(50, 15);
    set_x(51, 94);
    set_x(52, 108);
    set_x(53, 19);
    set_x(54, 96);
    set_x(55, -57);
    set_x(56, -39);
    set_x(57, -73);
    set_x(58, 30);
    set_x(59, 71);
    set_x(60, -118);
    set_x(61, -25);
    set_x(62, -108);
    set_x(63, 94);
    #1;
    for (row = 0; row < M; row = row + 1) begin
      if ($signed(y_direct[row*ACCW +: ACCW]) !== expected_y(28, row)) begin
        $display("DIRECT_FAIL tc=28 row=%0d got=%0d exp=%0d", row, $signed(y_direct[row*ACCW +: ACCW]), expected_y(28, row));
        errors = errors + 1;
      end else begin
        checks = checks + 1;
      end
      if ($signed(y_pair[row*ACCW +: ACCW]) !== expected_y(28, row)) begin
        $display("COPYNEG_FAIL tc=28 row=%0d got=%0d exp=%0d", row, $signed(y_pair[row*ACCW +: ACCW]), expected_y(28, row));
        errors = errors + 1;
      end else begin
        checks = checks + 1;
      end
      if ($signed(y_cse[row*ACCW +: ACCW]) !== expected_y(28, row)) begin
        $display("CSE_FAIL tc=28 row=%0d got=%0d exp=%0d", row, $signed(y_cse[row*ACCW +: ACCW]), expected_y(28, row));
        errors = errors + 1;
      end else begin
        checks = checks + 1;
      end
    end
    i_x_flat = '0;
    set_x(0, 113);
    set_x(1, 14);
    set_x(2, -62);
    set_x(3, -117);
    set_x(4, 97);
    set_x(5, 34);
    set_x(6, 89);
    set_x(7, -46);
    set_x(8, 97);
    set_x(9, -102);
    set_x(10, -33);
    set_x(11, -34);
    set_x(12, -113);
    set_x(13, -77);
    set_x(14, 117);
    set_x(15, -60);
    set_x(16, -128);
    set_x(17, -68);
    set_x(18, -35);
    set_x(19, 108);
    set_x(20, -48);
    set_x(21, -70);
    set_x(22, -22);
    set_x(23, -75);
    set_x(24, 81);
    set_x(25, -4);
    set_x(26, -103);
    set_x(27, -99);
    set_x(28, 86);
    set_x(29, -39);
    set_x(30, 103);
    set_x(31, -58);
    set_x(32, 16);
    set_x(33, 105);
    set_x(34, 32);
    set_x(35, -102);
    set_x(36, 6);
    set_x(37, -78);
    set_x(38, -22);
    set_x(39, 20);
    set_x(40, 90);
    set_x(41, -66);
    set_x(42, -56);
    set_x(43, 73);
    set_x(44, 8);
    set_x(45, 30);
    set_x(46, -82);
    set_x(47, 100);
    set_x(48, -105);
    set_x(49, 20);
    set_x(50, -24);
    set_x(51, 0);
    set_x(52, 43);
    set_x(53, 63);
    set_x(54, -125);
    set_x(55, 9);
    set_x(56, 25);
    set_x(57, -120);
    set_x(58, 44);
    set_x(59, 120);
    set_x(60, 59);
    set_x(61, 80);
    set_x(62, 112);
    set_x(63, -48);
    #1;
    for (row = 0; row < M; row = row + 1) begin
      if ($signed(y_direct[row*ACCW +: ACCW]) !== expected_y(29, row)) begin
        $display("DIRECT_FAIL tc=29 row=%0d got=%0d exp=%0d", row, $signed(y_direct[row*ACCW +: ACCW]), expected_y(29, row));
        errors = errors + 1;
      end else begin
        checks = checks + 1;
      end
      if ($signed(y_pair[row*ACCW +: ACCW]) !== expected_y(29, row)) begin
        $display("COPYNEG_FAIL tc=29 row=%0d got=%0d exp=%0d", row, $signed(y_pair[row*ACCW +: ACCW]), expected_y(29, row));
        errors = errors + 1;
      end else begin
        checks = checks + 1;
      end
      if ($signed(y_cse[row*ACCW +: ACCW]) !== expected_y(29, row)) begin
        $display("CSE_FAIL tc=29 row=%0d got=%0d exp=%0d", row, $signed(y_cse[row*ACCW +: ACCW]), expected_y(29, row));
        errors = errors + 1;
      end else begin
        checks = checks + 1;
      end
    end
    i_x_flat = '0;
    set_x(0, -37);
    set_x(1, 62);
    set_x(2, 122);
    set_x(3, 108);
    set_x(4, 22);
    set_x(5, 10);
    set_x(6, 63);
    set_x(7, 78);
    set_x(8, 28);
    set_x(9, 29);
    set_x(10, 71);
    set_x(11, 57);
    set_x(12, 30);
    set_x(13, -32);
    set_x(14, -58);
    set_x(15, -19);
    set_x(16, -8);
    set_x(17, 51);
    set_x(18, -2);
    set_x(19, 102);
    set_x(20, 62);
    set_x(21, -64);
    set_x(22, 99);
    set_x(23, -6);
    set_x(24, -1);
    set_x(25, 116);
    set_x(26, 44);
    set_x(27, 125);
    set_x(28, -38);
    set_x(29, 125);
    set_x(30, 2);
    set_x(31, 9);
    set_x(32, -78);
    set_x(33, -36);
    set_x(34, 24);
    set_x(35, 121);
    set_x(36, -56);
    set_x(37, -121);
    set_x(38, 100);
    set_x(39, 22);
    set_x(40, 62);
    set_x(41, -47);
    set_x(42, 0);
    set_x(43, -109);
    set_x(44, 32);
    set_x(45, -60);
    set_x(46, 108);
    set_x(47, 68);
    set_x(48, -39);
    set_x(49, 118);
    set_x(50, -117);
    set_x(51, -121);
    set_x(52, -43);
    set_x(53, -31);
    set_x(54, 56);
    set_x(55, 35);
    set_x(56, 68);
    set_x(57, -73);
    set_x(58, -4);
    set_x(59, 93);
    set_x(60, 12);
    set_x(61, 67);
    set_x(62, 123);
    set_x(63, 61);
    #1;
    for (row = 0; row < M; row = row + 1) begin
      if ($signed(y_direct[row*ACCW +: ACCW]) !== expected_y(30, row)) begin
        $display("DIRECT_FAIL tc=30 row=%0d got=%0d exp=%0d", row, $signed(y_direct[row*ACCW +: ACCW]), expected_y(30, row));
        errors = errors + 1;
      end else begin
        checks = checks + 1;
      end
      if ($signed(y_pair[row*ACCW +: ACCW]) !== expected_y(30, row)) begin
        $display("COPYNEG_FAIL tc=30 row=%0d got=%0d exp=%0d", row, $signed(y_pair[row*ACCW +: ACCW]), expected_y(30, row));
        errors = errors + 1;
      end else begin
        checks = checks + 1;
      end
      if ($signed(y_cse[row*ACCW +: ACCW]) !== expected_y(30, row)) begin
        $display("CSE_FAIL tc=30 row=%0d got=%0d exp=%0d", row, $signed(y_cse[row*ACCW +: ACCW]), expected_y(30, row));
        errors = errors + 1;
      end else begin
        checks = checks + 1;
      end
    end
    i_x_flat = '0;
    set_x(0, 17);
    set_x(1, 123);
    set_x(2, 12);
    set_x(3, -56);
    set_x(4, 16);
    set_x(5, -36);
    set_x(6, -52);
    set_x(7, 48);
    set_x(8, -64);
    set_x(9, -102);
    set_x(10, 118);
    set_x(11, 5);
    set_x(12, 49);
    set_x(13, -41);
    set_x(14, 102);
    set_x(15, -97);
    set_x(16, -91);
    set_x(17, -9);
    set_x(18, 2);
    set_x(19, 73);
    set_x(20, 77);
    set_x(21, 47);
    set_x(22, -108);
    set_x(23, -64);
    set_x(24, 81);
    set_x(25, 6);
    set_x(26, -61);
    set_x(27, -20);
    set_x(28, 123);
    set_x(29, 96);
    set_x(30, 70);
    set_x(31, -13);
    set_x(32, 31);
    set_x(33, 16);
    set_x(34, -116);
    set_x(35, 19);
    set_x(36, -123);
    set_x(37, 82);
    set_x(38, -56);
    set_x(39, 9);
    set_x(40, 91);
    set_x(41, -33);
    set_x(42, 118);
    set_x(43, -65);
    set_x(44, 40);
    set_x(45, -72);
    set_x(46, 78);
    set_x(47, 83);
    set_x(48, -35);
    set_x(49, -83);
    set_x(50, -127);
    set_x(51, 42);
    set_x(52, -32);
    set_x(53, 72);
    set_x(54, 58);
    set_x(55, -77);
    set_x(56, -43);
    set_x(57, -38);
    set_x(58, -40);
    set_x(59, 3);
    set_x(60, -12);
    set_x(61, -43);
    set_x(62, 83);
    set_x(63, -112);
    #1;
    for (row = 0; row < M; row = row + 1) begin
      if ($signed(y_direct[row*ACCW +: ACCW]) !== expected_y(31, row)) begin
        $display("DIRECT_FAIL tc=31 row=%0d got=%0d exp=%0d", row, $signed(y_direct[row*ACCW +: ACCW]), expected_y(31, row));
        errors = errors + 1;
      end else begin
        checks = checks + 1;
      end
      if ($signed(y_pair[row*ACCW +: ACCW]) !== expected_y(31, row)) begin
        $display("COPYNEG_FAIL tc=31 row=%0d got=%0d exp=%0d", row, $signed(y_pair[row*ACCW +: ACCW]), expected_y(31, row));
        errors = errors + 1;
      end else begin
        checks = checks + 1;
      end
      if ($signed(y_cse[row*ACCW +: ACCW]) !== expected_y(31, row)) begin
        $display("CSE_FAIL tc=31 row=%0d got=%0d exp=%0d", row, $signed(y_cse[row*ACCW +: ACCW]), expected_y(31, row));
        errors = errors + 1;
      end else begin
        checks = checks + 1;
      end
    end
    i_x_flat = '0;
    set_x(0, -53);
    set_x(1, -25);
    set_x(2, 45);
    set_x(3, -110);
    set_x(4, -86);
    set_x(5, -9);
    set_x(6, 109);
    set_x(7, -128);
    set_x(8, 125);
    set_x(9, 17);
    set_x(10, -90);
    set_x(11, 61);
    set_x(12, 107);
    set_x(13, -44);
    set_x(14, 80);
    set_x(15, 93);
    set_x(16, -26);
    set_x(17, -7);
    set_x(18, -31);
    set_x(19, 38);
    set_x(20, 3);
    set_x(21, -72);
    set_x(22, -52);
    set_x(23, 30);
    set_x(24, 63);
    set_x(25, 85);
    set_x(26, -111);
    set_x(27, 78);
    set_x(28, 25);
    set_x(29, -106);
    set_x(30, 39);
    set_x(31, 109);
    set_x(32, -45);
    set_x(33, 67);
    set_x(34, 12);
    set_x(35, 79);
    set_x(36, -12);
    set_x(37, 64);
    set_x(38, -42);
    set_x(39, 67);
    set_x(40, 27);
    set_x(41, -18);
    set_x(42, -98);
    set_x(43, 19);
    set_x(44, 48);
    set_x(45, -25);
    set_x(46, -119);
    set_x(47, -31);
    set_x(48, 47);
    set_x(49, -8);
    set_x(50, -115);
    set_x(51, 79);
    set_x(52, 74);
    set_x(53, 118);
    set_x(54, -1);
    set_x(55, -44);
    set_x(56, -58);
    set_x(57, 89);
    set_x(58, 125);
    set_x(59, -119);
    set_x(60, 72);
    set_x(61, -127);
    set_x(62, -44);
    set_x(63, -11);
    #1;
    for (row = 0; row < M; row = row + 1) begin
      if ($signed(y_direct[row*ACCW +: ACCW]) !== expected_y(32, row)) begin
        $display("DIRECT_FAIL tc=32 row=%0d got=%0d exp=%0d", row, $signed(y_direct[row*ACCW +: ACCW]), expected_y(32, row));
        errors = errors + 1;
      end else begin
        checks = checks + 1;
      end
      if ($signed(y_pair[row*ACCW +: ACCW]) !== expected_y(32, row)) begin
        $display("COPYNEG_FAIL tc=32 row=%0d got=%0d exp=%0d", row, $signed(y_pair[row*ACCW +: ACCW]), expected_y(32, row));
        errors = errors + 1;
      end else begin
        checks = checks + 1;
      end
      if ($signed(y_cse[row*ACCW +: ACCW]) !== expected_y(32, row)) begin
        $display("CSE_FAIL tc=32 row=%0d got=%0d exp=%0d", row, $signed(y_cse[row*ACCW +: ACCW]), expected_y(32, row));
        errors = errors + 1;
      end else begin
        checks = checks + 1;
      end
    end
    i_x_flat = '0;
    set_x(0, 48);
    set_x(1, -11);
    set_x(2, -32);
    set_x(3, 76);
    set_x(4, 106);
    set_x(5, 105);
    set_x(6, 66);
    set_x(7, -79);
    set_x(8, -104);
    set_x(9, -108);
    set_x(10, 46);
    set_x(11, 46);
    set_x(12, 31);
    set_x(13, 26);
    set_x(14, -45);
    set_x(15, -77);
    set_x(16, 77);
    set_x(17, 65);
    set_x(18, -98);
    set_x(19, -26);
    set_x(20, 122);
    set_x(21, -90);
    set_x(22, 1);
    set_x(23, 12);
    set_x(24, -27);
    set_x(25, -103);
    set_x(26, 107);
    set_x(27, -108);
    set_x(28, 75);
    set_x(29, 63);
    set_x(30, -63);
    set_x(31, 119);
    set_x(32, -116);
    set_x(33, -3);
    set_x(34, 117);
    set_x(35, -29);
    set_x(36, 31);
    set_x(37, 97);
    set_x(38, 31);
    set_x(39, -85);
    set_x(40, -113);
    set_x(41, 108);
    set_x(42, 64);
    set_x(43, -22);
    set_x(44, -28);
    set_x(45, -121);
    set_x(46, 19);
    set_x(47, -37);
    set_x(48, -82);
    set_x(49, -36);
    set_x(50, -48);
    set_x(51, 89);
    set_x(52, 40);
    set_x(53, -90);
    set_x(54, -83);
    set_x(55, 29);
    set_x(56, 39);
    set_x(57, 19);
    set_x(58, -95);
    set_x(59, 42);
    set_x(60, -64);
    set_x(61, -39);
    set_x(62, -91);
    set_x(63, 123);
    #1;
    for (row = 0; row < M; row = row + 1) begin
      if ($signed(y_direct[row*ACCW +: ACCW]) !== expected_y(33, row)) begin
        $display("DIRECT_FAIL tc=33 row=%0d got=%0d exp=%0d", row, $signed(y_direct[row*ACCW +: ACCW]), expected_y(33, row));
        errors = errors + 1;
      end else begin
        checks = checks + 1;
      end
      if ($signed(y_pair[row*ACCW +: ACCW]) !== expected_y(33, row)) begin
        $display("COPYNEG_FAIL tc=33 row=%0d got=%0d exp=%0d", row, $signed(y_pair[row*ACCW +: ACCW]), expected_y(33, row));
        errors = errors + 1;
      end else begin
        checks = checks + 1;
      end
      if ($signed(y_cse[row*ACCW +: ACCW]) !== expected_y(33, row)) begin
        $display("CSE_FAIL tc=33 row=%0d got=%0d exp=%0d", row, $signed(y_cse[row*ACCW +: ACCW]), expected_y(33, row));
        errors = errors + 1;
      end else begin
        checks = checks + 1;
      end
    end
    i_x_flat = '0;
    set_x(0, 40);
    set_x(1, 92);
    set_x(2, 66);
    set_x(3, 66);
    set_x(4, 100);
    set_x(5, -27);
    set_x(6, 33);
    set_x(7, 90);
    set_x(8, -112);
    set_x(9, -39);
    set_x(10, 116);
    set_x(11, -102);
    set_x(12, -109);
    set_x(13, 38);
    set_x(14, 33);
    set_x(15, -53);
    set_x(16, 91);
    set_x(17, -107);
    set_x(18, 32);
    set_x(19, -121);
    set_x(20, -29);
    set_x(21, 11);
    set_x(22, 36);
    set_x(23, -28);
    set_x(24, 1);
    set_x(25, 7);
    set_x(26, -32);
    set_x(27, 72);
    set_x(28, -85);
    set_x(29, 64);
    set_x(30, 53);
    set_x(31, 82);
    set_x(32, 41);
    set_x(33, 24);
    set_x(34, -127);
    set_x(35, -89);
    set_x(36, 62);
    set_x(37, 31);
    set_x(38, 56);
    set_x(39, 75);
    set_x(40, -90);
    set_x(41, 93);
    set_x(42, -122);
    set_x(43, -59);
    set_x(44, -17);
    set_x(45, 12);
    set_x(46, 78);
    set_x(47, 119);
    set_x(48, 46);
    set_x(49, 44);
    set_x(50, 84);
    set_x(51, -11);
    set_x(52, -15);
    set_x(53, 50);
    set_x(54, 80);
    set_x(55, -82);
    set_x(56, 64);
    set_x(57, -39);
    set_x(58, 13);
    set_x(59, -6);
    set_x(60, -19);
    set_x(61, -15);
    set_x(62, 74);
    set_x(63, -24);
    #1;
    for (row = 0; row < M; row = row + 1) begin
      if ($signed(y_direct[row*ACCW +: ACCW]) !== expected_y(34, row)) begin
        $display("DIRECT_FAIL tc=34 row=%0d got=%0d exp=%0d", row, $signed(y_direct[row*ACCW +: ACCW]), expected_y(34, row));
        errors = errors + 1;
      end else begin
        checks = checks + 1;
      end
      if ($signed(y_pair[row*ACCW +: ACCW]) !== expected_y(34, row)) begin
        $display("COPYNEG_FAIL tc=34 row=%0d got=%0d exp=%0d", row, $signed(y_pair[row*ACCW +: ACCW]), expected_y(34, row));
        errors = errors + 1;
      end else begin
        checks = checks + 1;
      end
      if ($signed(y_cse[row*ACCW +: ACCW]) !== expected_y(34, row)) begin
        $display("CSE_FAIL tc=34 row=%0d got=%0d exp=%0d", row, $signed(y_cse[row*ACCW +: ACCW]), expected_y(34, row));
        errors = errors + 1;
      end else begin
        checks = checks + 1;
      end
    end
    i_x_flat = '0;
    set_x(0, -120);
    set_x(1, 105);
    set_x(2, 14);
    set_x(3, 65);
    set_x(4, -24);
    set_x(5, -43);
    set_x(6, 22);
    set_x(7, 16);
    set_x(8, 11);
    set_x(9, 76);
    set_x(10, -51);
    set_x(11, 107);
    set_x(12, 59);
    set_x(13, -92);
    set_x(14, 34);
    set_x(15, 78);
    set_x(16, 7);
    set_x(17, 61);
    set_x(18, -52);
    set_x(19, -4);
    set_x(20, -26);
    set_x(21, 88);
    set_x(22, 93);
    set_x(23, 81);
    set_x(24, 48);
    set_x(25, 95);
    set_x(26, -49);
    set_x(27, 127);
    set_x(28, 48);
    set_x(29, -45);
    set_x(30, 93);
    set_x(31, 27);
    set_x(32, 106);
    set_x(33, 84);
    set_x(34, -42);
    set_x(35, -94);
    set_x(36, -91);
    set_x(37, 36);
    set_x(38, -116);
    set_x(39, 4);
    set_x(40, 57);
    set_x(41, -47);
    set_x(42, -80);
    set_x(43, -65);
    set_x(44, 104);
    set_x(45, -31);
    set_x(46, 48);
    set_x(47, -111);
    set_x(48, -15);
    set_x(49, 50);
    set_x(50, -120);
    set_x(51, 6);
    set_x(52, 53);
    set_x(53, 126);
    set_x(54, 34);
    set_x(55, -91);
    set_x(56, -66);
    set_x(57, 30);
    set_x(58, 124);
    set_x(59, -77);
    set_x(60, -12);
    set_x(61, 0);
    set_x(62, 13);
    set_x(63, -11);
    #1;
    for (row = 0; row < M; row = row + 1) begin
      if ($signed(y_direct[row*ACCW +: ACCW]) !== expected_y(35, row)) begin
        $display("DIRECT_FAIL tc=35 row=%0d got=%0d exp=%0d", row, $signed(y_direct[row*ACCW +: ACCW]), expected_y(35, row));
        errors = errors + 1;
      end else begin
        checks = checks + 1;
      end
      if ($signed(y_pair[row*ACCW +: ACCW]) !== expected_y(35, row)) begin
        $display("COPYNEG_FAIL tc=35 row=%0d got=%0d exp=%0d", row, $signed(y_pair[row*ACCW +: ACCW]), expected_y(35, row));
        errors = errors + 1;
      end else begin
        checks = checks + 1;
      end
      if ($signed(y_cse[row*ACCW +: ACCW]) !== expected_y(35, row)) begin
        $display("CSE_FAIL tc=35 row=%0d got=%0d exp=%0d", row, $signed(y_cse[row*ACCW +: ACCW]), expected_y(35, row));
        errors = errors + 1;
      end else begin
        checks = checks + 1;
      end
    end
    i_x_flat = '0;
    set_x(0, 107);
    set_x(1, -115);
    set_x(2, -49);
    set_x(3, 13);
    set_x(4, 113);
    set_x(5, -14);
    set_x(6, 30);
    set_x(7, -119);
    set_x(8, 84);
    set_x(9, 70);
    set_x(10, -88);
    set_x(11, -42);
    set_x(12, -70);
    set_x(13, -111);
    set_x(14, -11);
    set_x(15, 79);
    set_x(16, 10);
    set_x(17, -3);
    set_x(18, -107);
    set_x(19, -53);
    set_x(20, 45);
    set_x(21, 72);
    set_x(22, -106);
    set_x(23, -103);
    set_x(24, 80);
    set_x(25, 12);
    set_x(26, -23);
    set_x(27, -78);
    set_x(28, -49);
    set_x(29, 25);
    set_x(30, -21);
    set_x(31, 70);
    set_x(32, -38);
    set_x(33, -94);
    set_x(34, 68);
    set_x(35, 66);
    set_x(36, 69);
    set_x(37, -58);
    set_x(38, 71);
    set_x(39, 67);
    set_x(40, -70);
    set_x(41, 2);
    set_x(42, -118);
    set_x(43, -38);
    set_x(44, -21);
    set_x(45, -20);
    set_x(46, 68);
    set_x(47, 108);
    set_x(48, -43);
    set_x(49, -118);
    set_x(50, -118);
    set_x(51, 60);
    set_x(52, -56);
    set_x(53, 123);
    set_x(54, -69);
    set_x(55, 120);
    set_x(56, 101);
    set_x(57, -99);
    set_x(58, -124);
    set_x(59, 98);
    set_x(60, 96);
    set_x(61, -19);
    set_x(62, -123);
    set_x(63, 85);
    #1;
    for (row = 0; row < M; row = row + 1) begin
      if ($signed(y_direct[row*ACCW +: ACCW]) !== expected_y(36, row)) begin
        $display("DIRECT_FAIL tc=36 row=%0d got=%0d exp=%0d", row, $signed(y_direct[row*ACCW +: ACCW]), expected_y(36, row));
        errors = errors + 1;
      end else begin
        checks = checks + 1;
      end
      if ($signed(y_pair[row*ACCW +: ACCW]) !== expected_y(36, row)) begin
        $display("COPYNEG_FAIL tc=36 row=%0d got=%0d exp=%0d", row, $signed(y_pair[row*ACCW +: ACCW]), expected_y(36, row));
        errors = errors + 1;
      end else begin
        checks = checks + 1;
      end
      if ($signed(y_cse[row*ACCW +: ACCW]) !== expected_y(36, row)) begin
        $display("CSE_FAIL tc=36 row=%0d got=%0d exp=%0d", row, $signed(y_cse[row*ACCW +: ACCW]), expected_y(36, row));
        errors = errors + 1;
      end else begin
        checks = checks + 1;
      end
    end
    if (errors == 0) begin
      $display("UNIFIED_RTL_PASS checks=%0d", checks);
      $display("SIM_SUMMARY PASS");
    end else begin
      $display("UNIFIED_RTL_FAIL errors=%0d checks=%0d", errors, checks);
      $display("SIM_SUMMARY FAIL");
      $fatal(1, "unified RTL validation failed");
    end
    $finish;
  end
endmodule
