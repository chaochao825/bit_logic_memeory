`timescale 1ns/1ps
module tb_ft_c02_l0_v_t16_h69a748cc;
  localparam int XW = 8;
  localparam int ACCW = 32;
  localparam int N = 64;
  localparam int M = 16;
  logic signed [N*XW-1:0] i_x_flat;
  logic signed [M*ACCW-1:0] y_direct;
  logic signed [M*ACCW-1:0] y_pair;
  logic signed [M*ACCW-1:0] y_cse;

  ft_c02_l0_v_t16_h69a748cc_direct u_direct (
      .i_x_flat(i_x_flat),
      .o_y_flat(y_direct)
  );
  ft_c02_l0_v_t16_h69a748cc_copyneg u_pair (
      .i_x_flat(i_x_flat),
      .o_y_flat(y_pair)
  );
  ft_c02_l0_v_t16_h69a748cc_signed_cse u_cse (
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
            1: expected_y = 32'sd762;
            2: expected_y = 32'sd0;
            3: expected_y = 32'sd508;
            4: expected_y = -32'sd1524;
            5: expected_y = -32'sd127;
            6: expected_y = 32'sd508;
            7: expected_y = -32'sd508;
            8: expected_y = -32'sd381;
            9: expected_y = -32'sd1016;
            10: expected_y = 32'sd1143;
            11: expected_y = -32'sd635;
            12: expected_y = -32'sd635;
            13: expected_y = -32'sd254;
            14: expected_y = 32'sd254;
            15: expected_y = 32'sd381;
            default: expected_y = '0;
          endcase
        end
        2: begin
          case (row)
            0: expected_y = -32'sd256;
            1: expected_y = -32'sd768;
            2: expected_y = 32'sd0;
            3: expected_y = -32'sd512;
            4: expected_y = 32'sd1536;
            5: expected_y = 32'sd128;
            6: expected_y = -32'sd512;
            7: expected_y = 32'sd512;
            8: expected_y = 32'sd384;
            9: expected_y = 32'sd1024;
            10: expected_y = -32'sd1152;
            11: expected_y = 32'sd640;
            12: expected_y = 32'sd640;
            13: expected_y = 32'sd256;
            14: expected_y = -32'sd256;
            15: expected_y = -32'sd384;
            default: expected_y = '0;
          endcase
        end
        3: begin
          case (row)
            0: expected_y = 32'sd1019;
            1: expected_y = -32'sd1278;
            2: expected_y = 32'sd765;
            3: expected_y = -32'sd257;
            4: expected_y = -32'sd249;
            5: expected_y = 32'sd638;
            6: expected_y = -32'sd2;
            7: expected_y = -32'sd253;
            8: expected_y = -32'sd126;
            9: expected_y = 32'sd4;
            10: expected_y = -32'sd387;
            11: expected_y = -32'sd1400;
            12: expected_y = 32'sd385;
            13: expected_y = 32'sd256;
            14: expected_y = 32'sd254;
            15: expected_y = -32'sd384;
            default: expected_y = '0;
          endcase
        end
        4: begin
          case (row)
            0: expected_y = 32'sd188;
            1: expected_y = 32'sd54;
            2: expected_y = 32'sd177;
            3: expected_y = 32'sd43;
            4: expected_y = -32'sd32;
            5: expected_y = -32'sd123;
            6: expected_y = -32'sd121;
            7: expected_y = 32'sd296;
            8: expected_y = -32'sd54;
            9: expected_y = 32'sd164;
            10: expected_y = -32'sd186;
            11: expected_y = -32'sd164;
            12: expected_y = -32'sd164;
            13: expected_y = -32'sd13;
            14: expected_y = -32'sd56;
            15: expected_y = -32'sd99;
            default: expected_y = '0;
          endcase
        end
        5: begin
          case (row)
            0: expected_y = 32'sd173;
            1: expected_y = 32'sd94;
            2: expected_y = -32'sd461;
            3: expected_y = 32'sd130;
            4: expected_y = 32'sd488;
            5: expected_y = -32'sd137;
            6: expected_y = -32'sd170;
            7: expected_y = 32'sd756;
            8: expected_y = 32'sd194;
            9: expected_y = -32'sd453;
            10: expected_y = 32'sd401;
            11: expected_y = 32'sd180;
            12: expected_y = -32'sd471;
            13: expected_y = -32'sd161;
            14: expected_y = -32'sd240;
            15: expected_y = -32'sd521;
            default: expected_y = '0;
          endcase
        end
        6: begin
          case (row)
            0: expected_y = 32'sd687;
            1: expected_y = -32'sd388;
            2: expected_y = 32'sd205;
            3: expected_y = -32'sd568;
            4: expected_y = -32'sd204;
            5: expected_y = 32'sd1290;
            6: expected_y = 32'sd23;
            7: expected_y = -32'sd517;
            8: expected_y = 32'sd52;
            9: expected_y = 32'sd168;
            10: expected_y = 32'sd685;
            11: expected_y = 32'sd154;
            12: expected_y = 32'sd155;
            13: expected_y = 32'sd277;
            14: expected_y = -32'sd17;
            15: expected_y = -32'sd192;
            default: expected_y = '0;
          endcase
        end
        7: begin
          case (row)
            0: expected_y = -32'sd314;
            1: expected_y = -32'sd116;
            2: expected_y = 32'sd429;
            3: expected_y = -32'sd209;
            4: expected_y = -32'sd375;
            5: expected_y = 32'sd351;
            6: expected_y = 32'sd352;
            7: expected_y = 32'sd276;
            8: expected_y = -32'sd169;
            9: expected_y = -32'sd494;
            10: expected_y = -32'sd369;
            11: expected_y = 32'sd192;
            12: expected_y = -32'sd302;
            13: expected_y = 32'sd168;
            14: expected_y = -32'sd302;
            15: expected_y = 32'sd583;
            default: expected_y = '0;
          endcase
        end
        8: begin
          case (row)
            0: expected_y = 32'sd144;
            1: expected_y = 32'sd8;
            2: expected_y = -32'sd128;
            3: expected_y = 32'sd370;
            4: expected_y = 32'sd13;
            5: expected_y = 32'sd46;
            6: expected_y = 32'sd425;
            7: expected_y = -32'sd453;
            8: expected_y = 32'sd322;
            9: expected_y = 32'sd70;
            10: expected_y = -32'sd148;
            11: expected_y = -32'sd223;
            12: expected_y = 32'sd298;
            13: expected_y = 32'sd1081;
            14: expected_y = 32'sd454;
            15: expected_y = -32'sd434;
            default: expected_y = '0;
          endcase
        end
        9: begin
          case (row)
            0: expected_y = -32'sd451;
            1: expected_y = 32'sd475;
            2: expected_y = 32'sd355;
            3: expected_y = -32'sd68;
            4: expected_y = 32'sd75;
            5: expected_y = -32'sd179;
            6: expected_y = -32'sd349;
            7: expected_y = 32'sd165;
            8: expected_y = 32'sd359;
            9: expected_y = 32'sd385;
            10: expected_y = 32'sd50;
            11: expected_y = 32'sd263;
            12: expected_y = -32'sd242;
            13: expected_y = -32'sd273;
            14: expected_y = 32'sd539;
            15: expected_y = -32'sd152;
            default: expected_y = '0;
          endcase
        end
        10: begin
          case (row)
            0: expected_y = -32'sd692;
            1: expected_y = 32'sd187;
            2: expected_y = -32'sd632;
            3: expected_y = 32'sd495;
            4: expected_y = 32'sd657;
            5: expected_y = -32'sd289;
            6: expected_y = 32'sd360;
            7: expected_y = -32'sd243;
            8: expected_y = -32'sd575;
            9: expected_y = -32'sd729;
            10: expected_y = 32'sd692;
            11: expected_y = 32'sd75;
            12: expected_y = 32'sd241;
            13: expected_y = 32'sd817;
            14: expected_y = -32'sd116;
            15: expected_y = 32'sd208;
            default: expected_y = '0;
          endcase
        end
        11: begin
          case (row)
            0: expected_y = -32'sd82;
            1: expected_y = 32'sd732;
            2: expected_y = 32'sd248;
            3: expected_y = -32'sd175;
            4: expected_y = 32'sd676;
            5: expected_y = 32'sd28;
            6: expected_y = 32'sd90;
            7: expected_y = 32'sd537;
            8: expected_y = 32'sd116;
            9: expected_y = 32'sd344;
            10: expected_y = 32'sd222;
            11: expected_y = 32'sd104;
            12: expected_y = -32'sd190;
            13: expected_y = 32'sd389;
            14: expected_y = -32'sd229;
            15: expected_y = 32'sd10;
            default: expected_y = '0;
          endcase
        end
        12: begin
          case (row)
            0: expected_y = 32'sd253;
            1: expected_y = -32'sd353;
            2: expected_y = -32'sd17;
            3: expected_y = 32'sd8;
            4: expected_y = 32'sd42;
            5: expected_y = -32'sd278;
            6: expected_y = -32'sd228;
            7: expected_y = -32'sd410;
            8: expected_y = 32'sd29;
            9: expected_y = -32'sd826;
            10: expected_y = 32'sd882;
            11: expected_y = 32'sd142;
            12: expected_y = -32'sd452;
            13: expected_y = 32'sd699;
            14: expected_y = -32'sd95;
            15: expected_y = 32'sd279;
            default: expected_y = '0;
          endcase
        end
        13: begin
          case (row)
            0: expected_y = -32'sd908;
            1: expected_y = 32'sd339;
            2: expected_y = -32'sd509;
            3: expected_y = -32'sd422;
            4: expected_y = 32'sd820;
            5: expected_y = -32'sd787;
            6: expected_y = -32'sd402;
            7: expected_y = 32'sd193;
            8: expected_y = -32'sd257;
            9: expected_y = -32'sd5;
            10: expected_y = -32'sd731;
            11: expected_y = 32'sd159;
            12: expected_y = 32'sd87;
            13: expected_y = 32'sd32;
            14: expected_y = -32'sd12;
            15: expected_y = 32'sd313;
            default: expected_y = '0;
          endcase
        end
        14: begin
          case (row)
            0: expected_y = 32'sd500;
            1: expected_y = -32'sd611;
            2: expected_y = 32'sd52;
            3: expected_y = -32'sd548;
            4: expected_y = -32'sd193;
            5: expected_y = 32'sd290;
            6: expected_y = 32'sd72;
            7: expected_y = 32'sd296;
            8: expected_y = -32'sd244;
            9: expected_y = -32'sd425;
            10: expected_y = -32'sd274;
            11: expected_y = 32'sd84;
            12: expected_y = -32'sd289;
            13: expected_y = -32'sd508;
            14: expected_y = -32'sd538;
            15: expected_y = -32'sd815;
            default: expected_y = '0;
          endcase
        end
        15: begin
          case (row)
            0: expected_y = 32'sd531;
            1: expected_y = -32'sd789;
            2: expected_y = -32'sd112;
            3: expected_y = -32'sd418;
            4: expected_y = -32'sd950;
            5: expected_y = 32'sd517;
            6: expected_y = 32'sd590;
            7: expected_y = -32'sd1429;
            8: expected_y = -32'sd405;
            9: expected_y = -32'sd724;
            10: expected_y = -32'sd53;
            11: expected_y = 32'sd376;
            12: expected_y = -32'sd386;
            13: expected_y = 32'sd158;
            14: expected_y = -32'sd142;
            15: expected_y = 32'sd260;
            default: expected_y = '0;
          endcase
        end
        16: begin
          case (row)
            0: expected_y = 32'sd101;
            1: expected_y = 32'sd95;
            2: expected_y = 32'sd428;
            3: expected_y = 32'sd343;
            4: expected_y = -32'sd212;
            5: expected_y = -32'sd109;
            6: expected_y = 32'sd68;
            7: expected_y = -32'sd223;
            8: expected_y = -32'sd227;
            9: expected_y = 32'sd326;
            10: expected_y = -32'sd55;
            11: expected_y = -32'sd114;
            12: expected_y = 32'sd95;
            13: expected_y = 32'sd128;
            14: expected_y = -32'sd258;
            15: expected_y = 32'sd231;
            default: expected_y = '0;
          endcase
        end
        17: begin
          case (row)
            0: expected_y = -32'sd389;
            1: expected_y = 32'sd61;
            2: expected_y = 32'sd438;
            3: expected_y = -32'sd414;
            4: expected_y = 32'sd60;
            5: expected_y = 32'sd218;
            6: expected_y = -32'sd815;
            7: expected_y = 32'sd436;
            8: expected_y = 32'sd665;
            9: expected_y = 32'sd314;
            10: expected_y = -32'sd356;
            11: expected_y = 32'sd524;
            12: expected_y = -32'sd244;
            13: expected_y = -32'sd235;
            14: expected_y = 32'sd26;
            15: expected_y = 32'sd180;
            default: expected_y = '0;
          endcase
        end
        18: begin
          case (row)
            0: expected_y = 32'sd381;
            1: expected_y = -32'sd155;
            2: expected_y = 32'sd221;
            3: expected_y = 32'sd605;
            4: expected_y = 32'sd261;
            5: expected_y = -32'sd1016;
            6: expected_y = 32'sd469;
            7: expected_y = 32'sd492;
            8: expected_y = -32'sd40;
            9: expected_y = 32'sd130;
            10: expected_y = 32'sd311;
            11: expected_y = -32'sd523;
            12: expected_y = -32'sd85;
            13: expected_y = -32'sd429;
            14: expected_y = -32'sd245;
            15: expected_y = -32'sd157;
            default: expected_y = '0;
          endcase
        end
        19: begin
          case (row)
            0: expected_y = -32'sd425;
            1: expected_y = -32'sd454;
            2: expected_y = 32'sd18;
            3: expected_y = 32'sd786;
            4: expected_y = -32'sd256;
            5: expected_y = -32'sd174;
            6: expected_y = 32'sd80;
            7: expected_y = -32'sd253;
            8: expected_y = 32'sd446;
            9: expected_y = -32'sd165;
            10: expected_y = -32'sd504;
            11: expected_y = -32'sd25;
            12: expected_y = -32'sd680;
            13: expected_y = -32'sd66;
            14: expected_y = 32'sd158;
            15: expected_y = 32'sd377;
            default: expected_y = '0;
          endcase
        end
        20: begin
          case (row)
            0: expected_y = 32'sd32;
            1: expected_y = -32'sd172;
            2: expected_y = -32'sd247;
            3: expected_y = -32'sd360;
            4: expected_y = -32'sd342;
            5: expected_y = -32'sd17;
            6: expected_y = 32'sd152;
            7: expected_y = -32'sd372;
            8: expected_y = -32'sd311;
            9: expected_y = -32'sd137;
            10: expected_y = -32'sd245;
            11: expected_y = -32'sd581;
            12: expected_y = 32'sd203;
            13: expected_y = -32'sd39;
            14: expected_y = 32'sd478;
            15: expected_y = 32'sd63;
            default: expected_y = '0;
          endcase
        end
        21: begin
          case (row)
            0: expected_y = 32'sd159;
            1: expected_y = 32'sd216;
            2: expected_y = 32'sd586;
            3: expected_y = -32'sd75;
            4: expected_y = 32'sd548;
            5: expected_y = 32'sd639;
            6: expected_y = -32'sd518;
            7: expected_y = 32'sd795;
            8: expected_y = 32'sd178;
            9: expected_y = 32'sd207;
            10: expected_y = -32'sd607;
            11: expected_y = 32'sd128;
            12: expected_y = -32'sd467;
            13: expected_y = -32'sd369;
            14: expected_y = 32'sd1127;
            15: expected_y = -32'sd94;
            default: expected_y = '0;
          endcase
        end
        22: begin
          case (row)
            0: expected_y = 32'sd227;
            1: expected_y = 32'sd151;
            2: expected_y = -32'sd244;
            3: expected_y = -32'sd747;
            4: expected_y = -32'sd47;
            5: expected_y = -32'sd176;
            6: expected_y = 32'sd195;
            7: expected_y = -32'sd414;
            8: expected_y = 32'sd630;
            9: expected_y = -32'sd888;
            10: expected_y = 32'sd166;
            11: expected_y = 32'sd647;
            12: expected_y = 32'sd82;
            13: expected_y = -32'sd39;
            14: expected_y = -32'sd495;
            15: expected_y = 32'sd54;
            default: expected_y = '0;
          endcase
        end
        23: begin
          case (row)
            0: expected_y = -32'sd28;
            1: expected_y = -32'sd121;
            2: expected_y = -32'sd288;
            3: expected_y = -32'sd781;
            4: expected_y = -32'sd750;
            5: expected_y = 32'sd457;
            6: expected_y = 32'sd465;
            7: expected_y = -32'sd1046;
            8: expected_y = -32'sd119;
            9: expected_y = -32'sd76;
            10: expected_y = -32'sd218;
            11: expected_y = 32'sd27;
            12: expected_y = -32'sd104;
            13: expected_y = -32'sd243;
            14: expected_y = -32'sd360;
            15: expected_y = 32'sd47;
            default: expected_y = '0;
          endcase
        end
        24: begin
          case (row)
            0: expected_y = -32'sd63;
            1: expected_y = 32'sd196;
            2: expected_y = -32'sd371;
            3: expected_y = 32'sd762;
            4: expected_y = -32'sd421;
            5: expected_y = 32'sd519;
            6: expected_y = 32'sd139;
            7: expected_y = -32'sd379;
            8: expected_y = -32'sd165;
            9: expected_y = -32'sd583;
            10: expected_y = 32'sd404;
            11: expected_y = -32'sd154;
            12: expected_y = 32'sd430;
            13: expected_y = -32'sd308;
            14: expected_y = 32'sd810;
            15: expected_y = -32'sd108;
            default: expected_y = '0;
          endcase
        end
        25: begin
          case (row)
            0: expected_y = 32'sd411;
            1: expected_y = -32'sd43;
            2: expected_y = 32'sd377;
            3: expected_y = -32'sd453;
            4: expected_y = 32'sd637;
            5: expected_y = -32'sd250;
            6: expected_y = -32'sd391;
            7: expected_y = -32'sd135;
            8: expected_y = 32'sd357;
            9: expected_y = 32'sd226;
            10: expected_y = 32'sd249;
            11: expected_y = 32'sd254;
            12: expected_y = 32'sd608;
            13: expected_y = 32'sd40;
            14: expected_y = -32'sd700;
            15: expected_y = -32'sd460;
            default: expected_y = '0;
          endcase
        end
        26: begin
          case (row)
            0: expected_y = 32'sd309;
            1: expected_y = -32'sd433;
            2: expected_y = 32'sd179;
            3: expected_y = 32'sd239;
            4: expected_y = 32'sd405;
            5: expected_y = -32'sd475;
            6: expected_y = -32'sd101;
            7: expected_y = -32'sd92;
            8: expected_y = -32'sd210;
            9: expected_y = -32'sd77;
            10: expected_y = 32'sd213;
            11: expected_y = -32'sd314;
            12: expected_y = -32'sd244;
            13: expected_y = 32'sd55;
            14: expected_y = -32'sd418;
            15: expected_y = -32'sd448;
            default: expected_y = '0;
          endcase
        end
        27: begin
          case (row)
            0: expected_y = 32'sd98;
            1: expected_y = 32'sd269;
            2: expected_y = 32'sd736;
            3: expected_y = -32'sd605;
            4: expected_y = -32'sd72;
            5: expected_y = 32'sd211;
            6: expected_y = -32'sd404;
            7: expected_y = 32'sd131;
            8: expected_y = -32'sd327;
            9: expected_y = -32'sd301;
            10: expected_y = 32'sd78;
            11: expected_y = -32'sd109;
            12: expected_y = -32'sd571;
            13: expected_y = -32'sd1039;
            14: expected_y = 32'sd441;
            15: expected_y = 32'sd17;
            default: expected_y = '0;
          endcase
        end
        28: begin
          case (row)
            0: expected_y = -32'sd776;
            1: expected_y = -32'sd437;
            2: expected_y = -32'sd64;
            3: expected_y = 32'sd291;
            4: expected_y = 32'sd105;
            5: expected_y = -32'sd125;
            6: expected_y = -32'sd899;
            7: expected_y = 32'sd233;
            8: expected_y = 32'sd59;
            9: expected_y = -32'sd594;
            10: expected_y = -32'sd294;
            11: expected_y = -32'sd497;
            12: expected_y = -32'sd351;
            13: expected_y = 32'sd358;
            14: expected_y = 32'sd178;
            15: expected_y = -32'sd488;
            default: expected_y = '0;
          endcase
        end
        29: begin
          case (row)
            0: expected_y = -32'sd507;
            1: expected_y = -32'sd145;
            2: expected_y = -32'sd516;
            3: expected_y = -32'sd15;
            4: expected_y = -32'sd166;
            5: expected_y = -32'sd81;
            6: expected_y = 32'sd478;
            7: expected_y = 32'sd85;
            8: expected_y = -32'sd628;
            9: expected_y = 32'sd36;
            10: expected_y = -32'sd175;
            11: expected_y = -32'sd175;
            12: expected_y = 32'sd149;
            13: expected_y = 32'sd149;
            14: expected_y = 32'sd824;
            15: expected_y = 32'sd286;
            default: expected_y = '0;
          endcase
        end
        30: begin
          case (row)
            0: expected_y = 32'sd809;
            1: expected_y = 32'sd71;
            2: expected_y = -32'sd93;
            3: expected_y = 32'sd46;
            4: expected_y = -32'sd401;
            5: expected_y = 32'sd145;
            6: expected_y = -32'sd319;
            7: expected_y = -32'sd646;
            8: expected_y = 32'sd287;
            9: expected_y = 32'sd450;
            10: expected_y = -32'sd103;
            11: expected_y = -32'sd259;
            12: expected_y = -32'sd108;
            13: expected_y = -32'sd155;
            14: expected_y = 32'sd100;
            15: expected_y = -32'sd438;
            default: expected_y = '0;
          endcase
        end
        31: begin
          case (row)
            0: expected_y = -32'sd550;
            1: expected_y = 32'sd111;
            2: expected_y = -32'sd64;
            3: expected_y = -32'sd87;
            4: expected_y = 32'sd394;
            5: expected_y = 32'sd83;
            6: expected_y = 32'sd81;
            7: expected_y = 32'sd120;
            8: expected_y = 32'sd547;
            9: expected_y = 32'sd140;
            10: expected_y = 32'sd593;
            11: expected_y = 32'sd511;
            12: expected_y = -32'sd344;
            13: expected_y = 32'sd494;
            14: expected_y = -32'sd17;
            15: expected_y = -32'sd707;
            default: expected_y = '0;
          endcase
        end
        32: begin
          case (row)
            0: expected_y = 32'sd332;
            1: expected_y = 32'sd322;
            2: expected_y = 32'sd347;
            3: expected_y = 32'sd419;
            4: expected_y = -32'sd455;
            5: expected_y = 32'sd59;
            6: expected_y = -32'sd351;
            7: expected_y = -32'sd64;
            8: expected_y = -32'sd68;
            9: expected_y = 32'sd244;
            10: expected_y = 32'sd490;
            11: expected_y = 32'sd259;
            12: expected_y = -32'sd326;
            13: expected_y = 32'sd330;
            14: expected_y = 32'sd201;
            15: expected_y = -32'sd564;
            default: expected_y = '0;
          endcase
        end
        33: begin
          case (row)
            0: expected_y = -32'sd277;
            1: expected_y = -32'sd334;
            2: expected_y = -32'sd12;
            3: expected_y = -32'sd254;
            4: expected_y = 32'sd129;
            5: expected_y = 32'sd22;
            6: expected_y = 32'sd452;
            7: expected_y = -32'sd695;
            8: expected_y = 32'sd16;
            9: expected_y = -32'sd564;
            10: expected_y = -32'sd529;
            11: expected_y = 32'sd165;
            12: expected_y = 32'sd312;
            13: expected_y = -32'sd305;
            14: expected_y = -32'sd184;
            15: expected_y = 32'sd564;
            default: expected_y = '0;
          endcase
        end
        34: begin
          case (row)
            0: expected_y = 32'sd134;
            1: expected_y = 32'sd135;
            2: expected_y = 32'sd477;
            3: expected_y = 32'sd464;
            4: expected_y = -32'sd60;
            5: expected_y = 32'sd76;
            6: expected_y = 32'sd298;
            7: expected_y = -32'sd393;
            8: expected_y = -32'sd532;
            9: expected_y = -32'sd537;
            10: expected_y = -32'sd13;
            11: expected_y = 32'sd315;
            12: expected_y = 32'sd105;
            13: expected_y = -32'sd1226;
            14: expected_y = 32'sd633;
            15: expected_y = 32'sd262;
            default: expected_y = '0;
          endcase
        end
        35: begin
          case (row)
            0: expected_y = 32'sd398;
            1: expected_y = -32'sd334;
            2: expected_y = 32'sd189;
            3: expected_y = -32'sd217;
            4: expected_y = -32'sd3;
            5: expected_y = 32'sd1041;
            6: expected_y = -32'sd292;
            7: expected_y = -32'sd520;
            8: expected_y = 32'sd25;
            9: expected_y = -32'sd537;
            10: expected_y = 32'sd466;
            11: expected_y = 32'sd354;
            12: expected_y = -32'sd197;
            13: expected_y = 32'sd570;
            14: expected_y = 32'sd263;
            15: expected_y = -32'sd229;
            default: expected_y = '0;
          endcase
        end
        36: begin
          case (row)
            0: expected_y = 32'sd96;
            1: expected_y = -32'sd695;
            2: expected_y = 32'sd228;
            3: expected_y = -32'sd99;
            4: expected_y = -32'sd254;
            5: expected_y = 32'sd523;
            6: expected_y = 32'sd998;
            7: expected_y = 32'sd572;
            8: expected_y = -32'sd15;
            9: expected_y = 32'sd93;
            10: expected_y = 32'sd704;
            11: expected_y = -32'sd341;
            12: expected_y = 32'sd101;
            13: expected_y = 32'sd171;
            14: expected_y = 32'sd82;
            15: expected_y = -32'sd440;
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
    set_x(18, 110);
    set_x(19, 0);
    set_x(20, 0);
    set_x(21, -67);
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
    set_x(32, 54);
    set_x(33, 0);
    set_x(34, -65);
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
    set_x(0, -41);
    set_x(1, 15);
    set_x(2, -52);
    set_x(3, -101);
    set_x(4, 96);
    set_x(5, -42);
    set_x(6, -105);
    set_x(7, 79);
    set_x(8, -48);
    set_x(9, 122);
    set_x(10, 76);
    set_x(11, -76);
    set_x(12, -25);
    set_x(13, -64);
    set_x(14, -99);
    set_x(15, 113);
    set_x(16, -26);
    set_x(17, 70);
    set_x(18, 6);
    set_x(19, -5);
    set_x(20, 3);
    set_x(21, -123);
    set_x(22, -54);
    set_x(23, 75);
    set_x(24, -31);
    set_x(25, -65);
    set_x(26, 81);
    set_x(27, -13);
    set_x(28, -122);
    set_x(29, -35);
    set_x(30, -92);
    set_x(31, 92);
    set_x(32, 15);
    set_x(33, 114);
    set_x(34, 69);
    set_x(35, 40);
    set_x(36, -125);
    set_x(37, 100);
    set_x(38, -1);
    set_x(39, -42);
    set_x(40, -115);
    set_x(41, -42);
    set_x(42, -95);
    set_x(43, 104);
    set_x(44, 4);
    set_x(45, 23);
    set_x(46, 85);
    set_x(47, 107);
    set_x(48, -39);
    set_x(49, -27);
    set_x(50, 73);
    set_x(51, -119);
    set_x(52, 27);
    set_x(53, -21);
    set_x(54, 86);
    set_x(55, -94);
    set_x(56, -93);
    set_x(57, 97);
    set_x(58, -96);
    set_x(59, -26);
    set_x(60, 91);
    set_x(61, 24);
    set_x(62, 77);
    set_x(63, 126);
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
    set_x(0, 70);
    set_x(1, 41);
    set_x(2, -25);
    set_x(3, -24);
    set_x(4, -115);
    set_x(5, -117);
    set_x(6, -44);
    set_x(7, -55);
    set_x(8, -55);
    set_x(9, -93);
    set_x(10, -91);
    set_x(11, -87);
    set_x(12, -58);
    set_x(13, -45);
    set_x(14, -73);
    set_x(15, -12);
    set_x(16, -62);
    set_x(17, 86);
    set_x(18, -83);
    set_x(19, -43);
    set_x(20, 101);
    set_x(21, 108);
    set_x(22, 94);
    set_x(23, -14);
    set_x(24, -2);
    set_x(25, -110);
    set_x(26, -44);
    set_x(27, -51);
    set_x(28, 97);
    set_x(29, -75);
    set_x(30, 68);
    set_x(31, -5);
    set_x(32, -42);
    set_x(33, -36);
    set_x(34, 68);
    set_x(35, 118);
    set_x(36, -14);
    set_x(37, -107);
    set_x(38, 45);
    set_x(39, 106);
    set_x(40, -109);
    set_x(41, -32);
    set_x(42, 119);
    set_x(43, -60);
    set_x(44, -44);
    set_x(45, 49);
    set_x(46, 126);
    set_x(47, -104);
    set_x(48, 60);
    set_x(49, -128);
    set_x(50, -66);
    set_x(51, 3);
    set_x(52, -59);
    set_x(53, 114);
    set_x(54, 58);
    set_x(55, 124);
    set_x(56, -106);
    set_x(57, -125);
    set_x(58, 58);
    set_x(59, -79);
    set_x(60, -87);
    set_x(61, 32);
    set_x(62, 38);
    set_x(63, -90);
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
    set_x(0, 55);
    set_x(1, 21);
    set_x(2, -72);
    set_x(3, 86);
    set_x(4, -64);
    set_x(5, -91);
    set_x(6, -86);
    set_x(7, -29);
    set_x(8, 36);
    set_x(9, 68);
    set_x(10, -47);
    set_x(11, -41);
    set_x(12, -1);
    set_x(13, 0);
    set_x(14, -27);
    set_x(15, 30);
    set_x(16, 36);
    set_x(17, 89);
    set_x(18, 44);
    set_x(19, 90);
    set_x(20, 75);
    set_x(21, -20);
    set_x(22, 17);
    set_x(23, -126);
    set_x(24, 23);
    set_x(25, -35);
    set_x(26, -63);
    set_x(27, 67);
    set_x(28, -128);
    set_x(29, 118);
    set_x(30, -12);
    set_x(31, 97);
    set_x(32, -83);
    set_x(33, -106);
    set_x(34, -49);
    set_x(35, 95);
    set_x(36, 24);
    set_x(37, -86);
    set_x(38, 50);
    set_x(39, -110);
    set_x(40, -87);
    set_x(41, 52);
    set_x(42, 86);
    set_x(43, -27);
    set_x(44, 127);
    set_x(45, -21);
    set_x(46, -49);
    set_x(47, 26);
    set_x(48, -82);
    set_x(49, 76);
    set_x(50, 57);
    set_x(51, 30);
    set_x(52, -16);
    set_x(53, 28);
    set_x(54, 81);
    set_x(55, -84);
    set_x(56, -56);
    set_x(57, 123);
    set_x(58, 86);
    set_x(59, 98);
    set_x(60, 101);
    set_x(61, 105);
    set_x(62, 51);
    set_x(63, -30);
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
    set_x(0, 47);
    set_x(1, 43);
    set_x(2, 25);
    set_x(3, 14);
    set_x(4, 60);
    set_x(5, -115);
    set_x(6, 126);
    set_x(7, 92);
    set_x(8, -84);
    set_x(9, -45);
    set_x(10, 57);
    set_x(11, 107);
    set_x(12, -97);
    set_x(13, -29);
    set_x(14, -53);
    set_x(15, 113);
    set_x(16, 52);
    set_x(17, -79);
    set_x(18, -49);
    set_x(19, -122);
    set_x(20, -25);
    set_x(21, 109);
    set_x(22, 32);
    set_x(23, -110);
    set_x(24, 91);
    set_x(25, -49);
    set_x(26, -47);
    set_x(27, -55);
    set_x(28, -58);
    set_x(29, -52);
    set_x(30, 40);
    set_x(31, -86);
    set_x(32, 109);
    set_x(33, 7);
    set_x(34, -107);
    set_x(35, 3);
    set_x(36, 7);
    set_x(37, 127);
    set_x(38, -17);
    set_x(39, 60);
    set_x(40, -51);
    set_x(41, -109);
    set_x(42, -24);
    set_x(43, -29);
    set_x(44, 73);
    set_x(45, -63);
    set_x(46, 95);
    set_x(47, -106);
    set_x(48, 107);
    set_x(49, 76);
    set_x(50, 34);
    set_x(51, -74);
    set_x(52, 51);
    set_x(53, -44);
    set_x(54, -15);
    set_x(55, -97);
    set_x(56, 53);
    set_x(57, 59);
    set_x(58, -47);
    set_x(59, -87);
    set_x(60, 13);
    set_x(61, -96);
    set_x(62, -17);
    set_x(63, -26);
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
    set_x(0, -127);
    set_x(1, -54);
    set_x(2, -27);
    set_x(3, -104);
    set_x(4, -97);
    set_x(5, 120);
    set_x(6, 72);
    set_x(7, 19);
    set_x(8, -8);
    set_x(9, -57);
    set_x(10, -104);
    set_x(11, 121);
    set_x(12, 117);
    set_x(13, 28);
    set_x(14, 49);
    set_x(15, -10);
    set_x(16, -44);
    set_x(17, 99);
    set_x(18, -82);
    set_x(19, -86);
    set_x(20, -25);
    set_x(21, -68);
    set_x(22, -101);
    set_x(23, -23);
    set_x(24, 32);
    set_x(25, 82);
    set_x(26, 46);
    set_x(27, -38);
    set_x(28, 24);
    set_x(29, -8);
    set_x(30, 78);
    set_x(31, -9);
    set_x(32, -3);
    set_x(33, -47);
    set_x(34, 63);
    set_x(35, -66);
    set_x(36, 114);
    set_x(37, -38);
    set_x(38, 57);
    set_x(39, -18);
    set_x(40, -50);
    set_x(41, -13);
    set_x(42, -33);
    set_x(43, -95);
    set_x(44, 8);
    set_x(45, 55);
    set_x(46, 113);
    set_x(47, -127);
    set_x(48, 97);
    set_x(49, -77);
    set_x(50, -117);
    set_x(51, 49);
    set_x(52, 86);
    set_x(53, 5);
    set_x(54, 16);
    set_x(55, -30);
    set_x(56, -47);
    set_x(57, -13);
    set_x(58, -61);
    set_x(59, -74);
    set_x(60, -60);
    set_x(61, 77);
    set_x(62, -12);
    set_x(63, -24);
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
    set_x(0, -37);
    set_x(1, 5);
    set_x(2, 41);
    set_x(3, 77);
    set_x(4, -53);
    set_x(5, 95);
    set_x(6, -52);
    set_x(7, 104);
    set_x(8, -75);
    set_x(9, 90);
    set_x(10, 124);
    set_x(11, -55);
    set_x(12, 87);
    set_x(13, -127);
    set_x(14, 19);
    set_x(15, 22);
    set_x(16, -11);
    set_x(17, -117);
    set_x(18, -36);
    set_x(19, -3);
    set_x(20, 46);
    set_x(21, 99);
    set_x(22, 119);
    set_x(23, 126);
    set_x(24, 99);
    set_x(25, 39);
    set_x(26, 31);
    set_x(27, 20);
    set_x(28, 53);
    set_x(29, 57);
    set_x(30, -84);
    set_x(31, 13);
    set_x(32, -49);
    set_x(33, -117);
    set_x(34, -21);
    set_x(35, -39);
    set_x(36, 106);
    set_x(37, -124);
    set_x(38, -27);
    set_x(39, 47);
    set_x(40, 109);
    set_x(41, -118);
    set_x(42, -21);
    set_x(43, 79);
    set_x(44, -106);
    set_x(45, 96);
    set_x(46, -84);
    set_x(47, -110);
    set_x(48, -7);
    set_x(49, 122);
    set_x(50, 27);
    set_x(51, -86);
    set_x(52, 25);
    set_x(53, -51);
    set_x(54, -49);
    set_x(55, -61);
    set_x(56, -21);
    set_x(57, 114);
    set_x(58, -74);
    set_x(59, 88);
    set_x(60, -65);
    set_x(61, -114);
    set_x(62, -50);
    set_x(63, 44);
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
    set_x(0, -16);
    set_x(1, 98);
    set_x(2, 40);
    set_x(3, -77);
    set_x(4, 59);
    set_x(5, 70);
    set_x(6, 110);
    set_x(7, -1);
    set_x(8, -28);
    set_x(9, -75);
    set_x(10, 28);
    set_x(11, 30);
    set_x(12, -80);
    set_x(13, 69);
    set_x(14, -107);
    set_x(15, 86);
    set_x(16, 27);
    set_x(17, -113);
    set_x(18, -5);
    set_x(19, -4);
    set_x(20, 104);
    set_x(21, -127);
    set_x(22, 98);
    set_x(23, -94);
    set_x(24, 98);
    set_x(25, 49);
    set_x(26, 58);
    set_x(27, 88);
    set_x(28, 85);
    set_x(29, -39);
    set_x(30, -26);
    set_x(31, 75);
    set_x(32, -61);
    set_x(33, 52);
    set_x(34, -90);
    set_x(35, -73);
    set_x(36, 6);
    set_x(37, -80);
    set_x(38, 36);
    set_x(39, -128);
    set_x(40, -118);
    set_x(41, -58);
    set_x(42, -64);
    set_x(43, -51);
    set_x(44, -109);
    set_x(45, -59);
    set_x(46, -5);
    set_x(47, -71);
    set_x(48, -78);
    set_x(49, 41);
    set_x(50, 32);
    set_x(51, 28);
    set_x(52, -19);
    set_x(53, 95);
    set_x(54, 124);
    set_x(55, -59);
    set_x(56, -62);
    set_x(57, 68);
    set_x(58, -84);
    set_x(59, 58);
    set_x(60, -90);
    set_x(61, 43);
    set_x(62, -107);
    set_x(63, -96);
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
    set_x(0, -114);
    set_x(1, 116);
    set_x(2, 35);
    set_x(3, -55);
    set_x(4, 78);
    set_x(5, 105);
    set_x(6, 31);
    set_x(7, 70);
    set_x(8, -70);
    set_x(9, -9);
    set_x(10, -60);
    set_x(11, 56);
    set_x(12, 57);
    set_x(13, -114);
    set_x(14, -16);
    set_x(15, -41);
    set_x(16, 101);
    set_x(17, 124);
    set_x(18, 11);
    set_x(19, -100);
    set_x(20, 118);
    set_x(21, 15);
    set_x(22, 127);
    set_x(23, -100);
    set_x(24, 34);
    set_x(25, -24);
    set_x(26, 85);
    set_x(27, 41);
    set_x(28, -80);
    set_x(29, -13);
    set_x(30, 67);
    set_x(31, 115);
    set_x(32, -41);
    set_x(33, 30);
    set_x(34, 117);
    set_x(35, -11);
    set_x(36, -108);
    set_x(37, 49);
    set_x(38, -59);
    set_x(39, 20);
    set_x(40, 21);
    set_x(41, 14);
    set_x(42, 111);
    set_x(43, -4);
    set_x(44, 74);
    set_x(45, -124);
    set_x(46, -2);
    set_x(47, -115);
    set_x(48, -49);
    set_x(49, -120);
    set_x(50, 14);
    set_x(51, -63);
    set_x(52, -5);
    set_x(53, 78);
    set_x(54, -90);
    set_x(55, -20);
    set_x(56, -117);
    set_x(57, 91);
    set_x(58, 101);
    set_x(59, 4);
    set_x(60, -67);
    set_x(61, -87);
    set_x(62, -114);
    set_x(63, 55);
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
    set_x(0, -69);
    set_x(1, -32);
    set_x(2, -74);
    set_x(3, -81);
    set_x(4, -76);
    set_x(5, -42);
    set_x(6, 20);
    set_x(7, 15);
    set_x(8, -90);
    set_x(9, -35);
    set_x(10, 120);
    set_x(11, 91);
    set_x(12, 28);
    set_x(13, -125);
    set_x(14, -99);
    set_x(15, -44);
    set_x(16, 15);
    set_x(17, -100);
    set_x(18, -102);
    set_x(19, 31);
    set_x(20, -110);
    set_x(21, -121);
    set_x(22, 55);
    set_x(23, 12);
    set_x(24, 11);
    set_x(25, 72);
    set_x(26, -87);
    set_x(27, 43);
    set_x(28, -124);
    set_x(29, 7);
    set_x(30, -103);
    set_x(31, -97);
    set_x(32, -11);
    set_x(33, 123);
    set_x(34, 20);
    set_x(35, -33);
    set_x(36, -38);
    set_x(37, -77);
    set_x(38, 31);
    set_x(39, -77);
    set_x(40, -24);
    set_x(41, 61);
    set_x(42, -107);
    set_x(43, 23);
    set_x(44, 90);
    set_x(45, 70);
    set_x(46, 54);
    set_x(47, -88);
    set_x(48, -56);
    set_x(49, 79);
    set_x(50, 101);
    set_x(51, -38);
    set_x(52, -70);
    set_x(53, -115);
    set_x(54, 45);
    set_x(55, -127);
    set_x(56, 95);
    set_x(57, 19);
    set_x(58, -10);
    set_x(59, 70);
    set_x(60, -90);
    set_x(61, 71);
    set_x(62, -59);
    set_x(63, -97);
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
    set_x(0, 73);
    set_x(1, -35);
    set_x(2, -115);
    set_x(3, 31);
    set_x(4, -115);
    set_x(5, 99);
    set_x(6, 40);
    set_x(7, -11);
    set_x(8, 118);
    set_x(9, -21);
    set_x(10, -78);
    set_x(11, -117);
    set_x(12, 37);
    set_x(13, -74);
    set_x(14, 125);
    set_x(15, -7);
    set_x(16, -121);
    set_x(17, -85);
    set_x(18, 33);
    set_x(19, -13);
    set_x(20, -115);
    set_x(21, 70);
    set_x(22, -105);
    set_x(23, 2);
    set_x(24, -67);
    set_x(25, 59);
    set_x(26, 74);
    set_x(27, -59);
    set_x(28, -22);
    set_x(29, -3);
    set_x(30, 12);
    set_x(31, -116);
    set_x(32, 35);
    set_x(33, -65);
    set_x(34, -119);
    set_x(35, 76);
    set_x(36, 32);
    set_x(37, -81);
    set_x(38, 68);
    set_x(39, 38);
    set_x(40, -41);
    set_x(41, 12);
    set_x(42, -67);
    set_x(43, 45);
    set_x(44, 82);
    set_x(45, 100);
    set_x(46, 41);
    set_x(47, 66);
    set_x(48, -45);
    set_x(49, 70);
    set_x(50, 72);
    set_x(51, -23);
    set_x(52, -22);
    set_x(53, 96);
    set_x(54, 27);
    set_x(55, -123);
    set_x(56, -87);
    set_x(57, -122);
    set_x(58, 108);
    set_x(59, 13);
    set_x(60, 97);
    set_x(61, -119);
    set_x(62, 68);
    set_x(63, 52);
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
    set_x(0, 97);
    set_x(1, -12);
    set_x(2, -3);
    set_x(3, 117);
    set_x(4, 103);
    set_x(5, -2);
    set_x(6, -31);
    set_x(7, 15);
    set_x(8, -90);
    set_x(9, 6);
    set_x(10, 38);
    set_x(11, 81);
    set_x(12, -34);
    set_x(13, 100);
    set_x(14, -25);
    set_x(15, -90);
    set_x(16, 88);
    set_x(17, 8);
    set_x(18, -30);
    set_x(19, -83);
    set_x(20, 108);
    set_x(21, 122);
    set_x(22, 63);
    set_x(23, 98);
    set_x(24, -7);
    set_x(25, -30);
    set_x(26, -84);
    set_x(27, 64);
    set_x(28, 9);
    set_x(29, -106);
    set_x(30, -65);
    set_x(31, -64);
    set_x(32, -41);
    set_x(33, -2);
    set_x(34, 101);
    set_x(35, 30);
    set_x(36, 8);
    set_x(37, 83);
    set_x(38, 9);
    set_x(39, -123);
    set_x(40, 125);
    set_x(41, 2);
    set_x(42, 119);
    set_x(43, -9);
    set_x(44, 18);
    set_x(45, -61);
    set_x(46, 8);
    set_x(47, -79);
    set_x(48, -11);
    set_x(49, 15);
    set_x(50, 94);
    set_x(51, 98);
    set_x(52, 50);
    set_x(53, 73);
    set_x(54, -78);
    set_x(55, 74);
    set_x(56, -15);
    set_x(57, -58);
    set_x(58, -80);
    set_x(59, 37);
    set_x(60, 107);
    set_x(61, -123);
    set_x(62, -1);
    set_x(63, -61);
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
    set_x(0, 60);
    set_x(1, -49);
    set_x(2, -119);
    set_x(3, 37);
    set_x(4, 3);
    set_x(5, -43);
    set_x(6, 97);
    set_x(7, 26);
    set_x(8, 3);
    set_x(9, -108);
    set_x(10, 21);
    set_x(11, -115);
    set_x(12, -118);
    set_x(13, 43);
    set_x(14, -27);
    set_x(15, -65);
    set_x(16, 67);
    set_x(17, 73);
    set_x(18, 101);
    set_x(19, 21);
    set_x(20, 63);
    set_x(21, -11);
    set_x(22, 4);
    set_x(23, 10);
    set_x(24, 16);
    set_x(25, 17);
    set_x(26, -51);
    set_x(27, -116);
    set_x(28, -91);
    set_x(29, -9);
    set_x(30, 39);
    set_x(31, -5);
    set_x(32, 48);
    set_x(33, 41);
    set_x(34, -42);
    set_x(35, -79);
    set_x(36, -95);
    set_x(37, -40);
    set_x(38, -126);
    set_x(39, -65);
    set_x(40, 26);
    set_x(41, -18);
    set_x(42, -44);
    set_x(43, -125);
    set_x(44, -43);
    set_x(45, -100);
    set_x(46, 39);
    set_x(47, -34);
    set_x(48, 24);
    set_x(49, 95);
    set_x(50, -23);
    set_x(51, 34);
    set_x(52, 49);
    set_x(53, -112);
    set_x(54, 24);
    set_x(55, -100);
    set_x(56, -4);
    set_x(57, 0);
    set_x(58, 39);
    set_x(59, 102);
    set_x(60, 84);
    set_x(61, 73);
    set_x(62, 36);
    set_x(63, -54);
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
    set_x(0, -117);
    set_x(1, 12);
    set_x(2, -86);
    set_x(3, -69);
    set_x(4, -32);
    set_x(5, 39);
    set_x(6, -40);
    set_x(7, 35);
    set_x(8, -124);
    set_x(9, 28);
    set_x(10, 66);
    set_x(11, 66);
    set_x(12, -122);
    set_x(13, 53);
    set_x(14, -26);
    set_x(15, 34);
    set_x(16, 20);
    set_x(17, -106);
    set_x(18, 112);
    set_x(19, 38);
    set_x(20, -7);
    set_x(21, -106);
    set_x(22, 100);
    set_x(23, -24);
    set_x(24, -94);
    set_x(25, -34);
    set_x(26, 54);
    set_x(27, -78);
    set_x(28, -21);
    set_x(29, -28);
    set_x(30, -95);
    set_x(31, -9);
    set_x(32, 111);
    set_x(33, 13);
    set_x(34, 47);
    set_x(35, 92);
    set_x(36, -74);
    set_x(37, -16);
    set_x(38, -8);
    set_x(39, -90);
    set_x(40, 108);
    set_x(41, -48);
    set_x(42, 92);
    set_x(43, -76);
    set_x(44, 97);
    set_x(45, 108);
    set_x(46, 50);
    set_x(47, 73);
    set_x(48, -47);
    set_x(49, -127);
    set_x(50, -85);
    set_x(51, 122);
    set_x(52, 54);
    set_x(53, -109);
    set_x(54, 25);
    set_x(55, 30);
    set_x(56, 20);
    set_x(57, -17);
    set_x(58, 118);
    set_x(59, 73);
    set_x(60, 38);
    set_x(61, -11);
    set_x(62, 10);
    set_x(63, -84);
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
    set_x(0, -23);
    set_x(1, -88);
    set_x(2, 127);
    set_x(3, 56);
    set_x(4, -28);
    set_x(5, -5);
    set_x(6, -4);
    set_x(7, 14);
    set_x(8, 41);
    set_x(9, -113);
    set_x(10, -118);
    set_x(11, -20);
    set_x(12, 107);
    set_x(13, -13);
    set_x(14, -38);
    set_x(15, 78);
    set_x(16, -17);
    set_x(17, 43);
    set_x(18, 21);
    set_x(19, 126);
    set_x(20, -118);
    set_x(21, -103);
    set_x(22, -125);
    set_x(23, 52);
    set_x(24, 13);
    set_x(25, -68);
    set_x(26, 76);
    set_x(27, 112);
    set_x(28, 80);
    set_x(29, -106);
    set_x(30, -63);
    set_x(31, -79);
    set_x(32, -119);
    set_x(33, -85);
    set_x(34, -13);
    set_x(35, -17);
    set_x(36, 31);
    set_x(37, 36);
    set_x(38, 92);
    set_x(39, 127);
    set_x(40, 43);
    set_x(41, -110);
    set_x(42, -26);
    set_x(43, 94);
    set_x(44, -26);
    set_x(45, -46);
    set_x(46, -126);
    set_x(47, 23);
    set_x(48, -4);
    set_x(49, 120);
    set_x(50, 115);
    set_x(51, 20);
    set_x(52, 77);
    set_x(53, -47);
    set_x(54, 53);
    set_x(55, -100);
    set_x(56, 70);
    set_x(57, 72);
    set_x(58, -67);
    set_x(59, -121);
    set_x(60, 92);
    set_x(61, -30);
    set_x(62, 43);
    set_x(63, 112);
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
    set_x(0, 52);
    set_x(1, -118);
    set_x(2, -67);
    set_x(3, 32);
    set_x(4, 8);
    set_x(5, 16);
    set_x(6, 107);
    set_x(7, 57);
    set_x(8, -105);
    set_x(9, -17);
    set_x(10, -104);
    set_x(11, 107);
    set_x(12, 125);
    set_x(13, -60);
    set_x(14, -66);
    set_x(15, 41);
    set_x(16, 126);
    set_x(17, 54);
    set_x(18, 37);
    set_x(19, 116);
    set_x(20, -94);
    set_x(21, -14);
    set_x(22, -6);
    set_x(23, -91);
    set_x(24, 63);
    set_x(25, 4);
    set_x(26, -114);
    set_x(27, 19);
    set_x(28, -67);
    set_x(29, -85);
    set_x(30, -114);
    set_x(31, 119);
    set_x(32, 38);
    set_x(33, -107);
    set_x(34, 123);
    set_x(35, -50);
    set_x(36, -108);
    set_x(37, -120);
    set_x(38, -75);
    set_x(39, -82);
    set_x(40, -62);
    set_x(41, -125);
    set_x(42, 26);
    set_x(43, 124);
    set_x(44, -64);
    set_x(45, -96);
    set_x(46, -7);
    set_x(47, 76);
    set_x(48, -21);
    set_x(49, -85);
    set_x(50, -13);
    set_x(51, -30);
    set_x(52, 125);
    set_x(53, -29);
    set_x(54, 3);
    set_x(55, 45);
    set_x(56, 103);
    set_x(57, -36);
    set_x(58, -80);
    set_x(59, 127);
    set_x(60, -56);
    set_x(61, -110);
    set_x(62, -8);
    set_x(63, 90);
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
    set_x(0, 125);
    set_x(1, 5);
    set_x(2, 39);
    set_x(3, -66);
    set_x(4, -88);
    set_x(5, -14);
    set_x(6, -40);
    set_x(7, 19);
    set_x(8, 34);
    set_x(9, -51);
    set_x(10, 91);
    set_x(11, -61);
    set_x(12, -53);
    set_x(13, 54);
    set_x(14, -92);
    set_x(15, -115);
    set_x(16, 75);
    set_x(17, -50);
    set_x(18, 57);
    set_x(19, -76);
    set_x(20, -123);
    set_x(21, 67);
    set_x(22, 61);
    set_x(23, -109);
    set_x(24, -118);
    set_x(25, 57);
    set_x(26, 24);
    set_x(27, 11);
    set_x(28, 81);
    set_x(29, -1);
    set_x(30, -110);
    set_x(31, -78);
    set_x(32, -68);
    set_x(33, 112);
    set_x(34, -53);
    set_x(35, 104);
    set_x(36, -41);
    set_x(37, 127);
    set_x(38, 103);
    set_x(39, 83);
    set_x(40, -27);
    set_x(41, 65);
    set_x(42, 42);
    set_x(43, -49);
    set_x(44, -126);
    set_x(45, 57);
    set_x(46, 67);
    set_x(47, -42);
    set_x(48, 37);
    set_x(49, 42);
    set_x(50, -23);
    set_x(51, -125);
    set_x(52, -5);
    set_x(53, -43);
    set_x(54, 8);
    set_x(55, -31);
    set_x(56, 63);
    set_x(57, 35);
    set_x(58, 53);
    set_x(59, 75);
    set_x(60, 93);
    set_x(61, -33);
    set_x(62, 72);
    set_x(63, 53);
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
    set_x(0, 118);
    set_x(1, 51);
    set_x(2, -2);
    set_x(3, -54);
    set_x(4, -39);
    set_x(5, -64);
    set_x(6, 81);
    set_x(7, 93);
    set_x(8, -55);
    set_x(9, 32);
    set_x(10, -22);
    set_x(11, 84);
    set_x(12, -59);
    set_x(13, 125);
    set_x(14, 28);
    set_x(15, 99);
    set_x(16, 57);
    set_x(17, 75);
    set_x(18, -3);
    set_x(19, 9);
    set_x(20, 119);
    set_x(21, 33);
    set_x(22, -124);
    set_x(23, -44);
    set_x(24, 114);
    set_x(25, 108);
    set_x(26, -61);
    set_x(27, -23);
    set_x(28, -86);
    set_x(29, 25);
    set_x(30, -34);
    set_x(31, -34);
    set_x(32, 85);
    set_x(33, -33);
    set_x(34, -69);
    set_x(35, -42);
    set_x(36, 15);
    set_x(37, 67);
    set_x(38, 30);
    set_x(39, -37);
    set_x(40, 1);
    set_x(41, 44);
    set_x(42, 40);
    set_x(43, -28);
    set_x(44, 42);
    set_x(45, 58);
    set_x(46, -122);
    set_x(47, -10);
    set_x(48, -77);
    set_x(49, -91);
    set_x(50, -113);
    set_x(51, -28);
    set_x(52, 97);
    set_x(53, -121);
    set_x(54, 102);
    set_x(55, 41);
    set_x(56, -110);
    set_x(57, -81);
    set_x(58, 67);
    set_x(59, 52);
    set_x(60, 53);
    set_x(61, -59);
    set_x(62, -31);
    set_x(63, -120);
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
    set_x(0, -124);
    set_x(1, -93);
    set_x(2, -70);
    set_x(3, 87);
    set_x(4, -34);
    set_x(5, 84);
    set_x(6, -77);
    set_x(7, 21);
    set_x(8, -23);
    set_x(9, -63);
    set_x(10, 93);
    set_x(11, 53);
    set_x(12, 24);
    set_x(13, 118);
    set_x(14, 23);
    set_x(15, 42);
    set_x(16, 59);
    set_x(17, -81);
    set_x(18, -103);
    set_x(19, -97);
    set_x(20, -69);
    set_x(21, 46);
    set_x(22, 113);
    set_x(23, -14);
    set_x(24, -41);
    set_x(25, -43);
    set_x(26, 110);
    set_x(27, 82);
    set_x(28, -112);
    set_x(29, -36);
    set_x(30, 55);
    set_x(31, 14);
    set_x(32, -111);
    set_x(33, -9);
    set_x(34, -86);
    set_x(35, 102);
    set_x(36, 119);
    set_x(37, 2);
    set_x(38, -33);
    set_x(39, 107);
    set_x(40, -49);
    set_x(41, 117);
    set_x(42, 123);
    set_x(43, -102);
    set_x(44, -28);
    set_x(45, 68);
    set_x(46, 25);
    set_x(47, -21);
    set_x(48, -108);
    set_x(49, -14);
    set_x(50, 124);
    set_x(51, -59);
    set_x(52, -22);
    set_x(53, 126);
    set_x(54, 108);
    set_x(55, -112);
    set_x(56, -88);
    set_x(57, 50);
    set_x(58, 18);
    set_x(59, -29);
    set_x(60, 26);
    set_x(61, 102);
    set_x(62, 118);
    set_x(63, -72);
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
    set_x(0, 82);
    set_x(1, -73);
    set_x(2, -36);
    set_x(3, -84);
    set_x(4, -37);
    set_x(5, 74);
    set_x(6, -52);
    set_x(7, -48);
    set_x(8, 67);
    set_x(9, -1);
    set_x(10, 19);
    set_x(11, -90);
    set_x(12, 45);
    set_x(13, 99);
    set_x(14, 89);
    set_x(15, -33);
    set_x(16, -121);
    set_x(17, -7);
    set_x(18, -108);
    set_x(19, 16);
    set_x(20, 26);
    set_x(21, 117);
    set_x(22, -112);
    set_x(23, -32);
    set_x(24, -75);
    set_x(25, -109);
    set_x(26, 115);
    set_x(27, 4);
    set_x(28, -99);
    set_x(29, -28);
    set_x(30, 124);
    set_x(31, -14);
    set_x(32, -30);
    set_x(33, 89);
    set_x(34, 117);
    set_x(35, 102);
    set_x(36, -16);
    set_x(37, -35);
    set_x(38, 82);
    set_x(39, -43);
    set_x(40, -105);
    set_x(41, 52);
    set_x(42, 50);
    set_x(43, 94);
    set_x(44, -86);
    set_x(45, -105);
    set_x(46, 88);
    set_x(47, 16);
    set_x(48, -106);
    set_x(49, 37);
    set_x(50, -127);
    set_x(51, -51);
    set_x(52, 74);
    set_x(53, 126);
    set_x(54, -66);
    set_x(55, 4);
    set_x(56, 62);
    set_x(57, 64);
    set_x(58, -36);
    set_x(59, -66);
    set_x(60, 73);
    set_x(61, -33);
    set_x(62, 31);
    set_x(63, 11);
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
    set_x(0, 63);
    set_x(1, -87);
    set_x(2, 126);
    set_x(3, 19);
    set_x(4, 107);
    set_x(5, -23);
    set_x(6, -50);
    set_x(7, 27);
    set_x(8, -42);
    set_x(9, 10);
    set_x(10, 72);
    set_x(11, -52);
    set_x(12, -55);
    set_x(13, -44);
    set_x(14, 39);
    set_x(15, 89);
    set_x(16, -11);
    set_x(17, 25);
    set_x(18, -41);
    set_x(19, -126);
    set_x(20, -31);
    set_x(21, 42);
    set_x(22, 92);
    set_x(23, 36);
    set_x(24, -87);
    set_x(25, -80);
    set_x(26, 117);
    set_x(27, 59);
    set_x(28, 60);
    set_x(29, -49);
    set_x(30, 101);
    set_x(31, 2);
    set_x(32, -116);
    set_x(33, 79);
    set_x(34, 106);
    set_x(35, 48);
    set_x(36, 78);
    set_x(37, 42);
    set_x(38, -21);
    set_x(39, 124);
    set_x(40, -33);
    set_x(41, -49);
    set_x(42, -17);
    set_x(43, 98);
    set_x(44, -76);
    set_x(45, -75);
    set_x(46, -74);
    set_x(47, 108);
    set_x(48, 104);
    set_x(49, 24);
    set_x(50, -127);
    set_x(51, -45);
    set_x(52, 125);
    set_x(53, -17);
    set_x(54, 117);
    set_x(55, 40);
    set_x(56, -54);
    set_x(57, -39);
    set_x(58, 28);
    set_x(59, 35);
    set_x(60, -15);
    set_x(61, -104);
    set_x(62, 27);
    set_x(63, 16);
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
    set_x(0, -19);
    set_x(1, 97);
    set_x(2, 52);
    set_x(3, 103);
    set_x(4, -21);
    set_x(5, 11);
    set_x(6, -17);
    set_x(7, -41);
    set_x(8, -16);
    set_x(9, -81);
    set_x(10, 8);
    set_x(11, -74);
    set_x(12, -74);
    set_x(13, 71);
    set_x(14, 73);
    set_x(15, -18);
    set_x(16, -66);
    set_x(17, 94);
    set_x(18, -58);
    set_x(19, 103);
    set_x(20, 99);
    set_x(21, -85);
    set_x(22, -86);
    set_x(23, 74);
    set_x(24, -85);
    set_x(25, -4);
    set_x(26, 100);
    set_x(27, -89);
    set_x(28, 3);
    set_x(29, -116);
    set_x(30, 122);
    set_x(31, -52);
    set_x(32, -56);
    set_x(33, 9);
    set_x(34, 70);
    set_x(35, 88);
    set_x(36, 81);
    set_x(37, 107);
    set_x(38, -85);
    set_x(39, -77);
    set_x(40, 72);
    set_x(41, -101);
    set_x(42, 66);
    set_x(43, 32);
    set_x(44, -110);
    set_x(45, 5);
    set_x(46, -96);
    set_x(47, -27);
    set_x(48, -71);
    set_x(49, 61);
    set_x(50, 127);
    set_x(51, -126);
    set_x(52, 37);
    set_x(53, -83);
    set_x(54, 52);
    set_x(55, 73);
    set_x(56, 125);
    set_x(57, -105);
    set_x(58, -52);
    set_x(59, -48);
    set_x(60, -36);
    set_x(61, 47);
    set_x(62, -124);
    set_x(63, -40);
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
    set_x(0, -50);
    set_x(1, 41);
    set_x(2, -28);
    set_x(3, 73);
    set_x(4, -46);
    set_x(5, -17);
    set_x(6, -69);
    set_x(7, -10);
    set_x(8, 71);
    set_x(9, -83);
    set_x(10, -95);
    set_x(11, 21);
    set_x(12, 123);
    set_x(13, -122);
    set_x(14, 102);
    set_x(15, 66);
    set_x(16, 73);
    set_x(17, 98);
    set_x(18, 65);
    set_x(19, 94);
    set_x(20, 15);
    set_x(21, -70);
    set_x(22, -70);
    set_x(23, -50);
    set_x(24, 89);
    set_x(25, -50);
    set_x(26, 72);
    set_x(27, -75);
    set_x(28, -63);
    set_x(29, -42);
    set_x(30, 6);
    set_x(31, -70);
    set_x(32, 82);
    set_x(33, 84);
    set_x(34, 53);
    set_x(35, -89);
    set_x(36, -79);
    set_x(37, -88);
    set_x(38, -3);
    set_x(39, -124);
    set_x(40, 64);
    set_x(41, 58);
    set_x(42, 13);
    set_x(43, 5);
    set_x(44, -37);
    set_x(45, -4);
    set_x(46, -101);
    set_x(47, -85);
    set_x(48, -74);
    set_x(49, 68);
    set_x(50, 81);
    set_x(51, -112);
    set_x(52, 30);
    set_x(53, 34);
    set_x(54, -20);
    set_x(55, 69);
    set_x(56, 127);
    set_x(57, 5);
    set_x(58, 54);
    set_x(59, 37);
    set_x(60, -61);
    set_x(61, -47);
    set_x(62, -32);
    set_x(63, -5);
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
    set_x(0, 124);
    set_x(1, 100);
    set_x(2, -2);
    set_x(3, -63);
    set_x(4, -15);
    set_x(5, 51);
    set_x(6, -43);
    set_x(7, 82);
    set_x(8, 43);
    set_x(9, 8);
    set_x(10, -46);
    set_x(11, 64);
    set_x(12, 37);
    set_x(13, 123);
    set_x(14, 19);
    set_x(15, 63);
    set_x(16, -78);
    set_x(17, 29);
    set_x(18, 24);
    set_x(19, 40);
    set_x(20, 32);
    set_x(21, -125);
    set_x(22, -21);
    set_x(23, 84);
    set_x(24, -31);
    set_x(25, 118);
    set_x(26, 87);
    set_x(27, -8);
    set_x(28, -98);
    set_x(29, 42);
    set_x(30, 77);
    set_x(31, -42);
    set_x(32, -54);
    set_x(33, 106);
    set_x(34, -7);
    set_x(35, -8);
    set_x(36, 40);
    set_x(37, -30);
    set_x(38, 30);
    set_x(39, 100);
    set_x(40, 40);
    set_x(41, 101);
    set_x(42, 62);
    set_x(43, 114);
    set_x(44, 95);
    set_x(45, 71);
    set_x(46, -8);
    set_x(47, -2);
    set_x(48, 107);
    set_x(49, -43);
    set_x(50, -117);
    set_x(51, 125);
    set_x(52, -57);
    set_x(53, 96);
    set_x(54, 115);
    set_x(55, -2);
    set_x(56, 10);
    set_x(57, 66);
    set_x(58, 126);
    set_x(59, -62);
    set_x(60, -63);
    set_x(61, -33);
    set_x(62, -65);
    set_x(63, -123);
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
    set_x(0, 3);
    set_x(1, 96);
    set_x(2, 75);
    set_x(3, 48);
    set_x(4, -10);
    set_x(5, -24);
    set_x(6, -124);
    set_x(7, -11);
    set_x(8, -24);
    set_x(9, 82);
    set_x(10, -2);
    set_x(11, -101);
    set_x(12, 45);
    set_x(13, -125);
    set_x(14, 74);
    set_x(15, -45);
    set_x(16, -78);
    set_x(17, 93);
    set_x(18, 120);
    set_x(19, -28);
    set_x(20, 104);
    set_x(21, 9);
    set_x(22, -71);
    set_x(23, -67);
    set_x(24, -98);
    set_x(25, 109);
    set_x(26, -115);
    set_x(27, 121);
    set_x(28, -118);
    set_x(29, -31);
    set_x(30, 36);
    set_x(31, 110);
    set_x(32, 13);
    set_x(33, 70);
    set_x(34, -37);
    set_x(35, 60);
    set_x(36, 83);
    set_x(37, 54);
    set_x(38, 40);
    set_x(39, 54);
    set_x(40, 81);
    set_x(41, -82);
    set_x(42, -9);
    set_x(43, 122);
    set_x(44, -16);
    set_x(45, 62);
    set_x(46, -99);
    set_x(47, -15);
    set_x(48, -7);
    set_x(49, -26);
    set_x(50, -26);
    set_x(51, -72);
    set_x(52, 73);
    set_x(53, -74);
    set_x(54, -75);
    set_x(55, -78);
    set_x(56, 12);
    set_x(57, 12);
    set_x(58, 85);
    set_x(59, 29);
    set_x(60, 64);
    set_x(61, -10);
    set_x(62, 100);
    set_x(63, 127);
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
    set_x(0, 18);
    set_x(1, -33);
    set_x(2, 83);
    set_x(3, -59);
    set_x(4, 68);
    set_x(5, 4);
    set_x(6, 80);
    set_x(7, -17);
    set_x(8, -125);
    set_x(9, 97);
    set_x(10, 118);
    set_x(11, -128);
    set_x(12, -20);
    set_x(13, -87);
    set_x(14, 24);
    set_x(15, 88);
    set_x(16, 8);
    set_x(17, 104);
    set_x(18, -2);
    set_x(19, -25);
    set_x(20, 57);
    set_x(21, -50);
    set_x(22, -11);
    set_x(23, 27);
    set_x(24, -29);
    set_x(25, 76);
    set_x(26, 49);
    set_x(27, 56);
    set_x(28, -34);
    set_x(29, 116);
    set_x(30, 93);
    set_x(31, 37);
    set_x(32, 46);
    set_x(33, 52);
    set_x(34, 23);
    set_x(35, 15);
    set_x(36, 64);
    set_x(37, -85);
    set_x(38, 32);
    set_x(39, 20);
    set_x(40, -35);
    set_x(41, -38);
    set_x(42, -115);
    set_x(43, -48);
    set_x(44, -70);
    set_x(45, -39);
    set_x(46, 111);
    set_x(47, -43);
    set_x(48, -78);
    set_x(49, -11);
    set_x(50, -12);
    set_x(51, 114);
    set_x(52, -88);
    set_x(53, -52);
    set_x(54, -66);
    set_x(55, 111);
    set_x(56, 19);
    set_x(57, 75);
    set_x(58, 94);
    set_x(59, 51);
    set_x(60, 113);
    set_x(61, -31);
    set_x(62, 94);
    set_x(63, -115);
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
    set_x(0, -85);
    set_x(1, -104);
    set_x(2, 8);
    set_x(3, -45);
    set_x(4, 77);
    set_x(5, -112);
    set_x(6, 116);
    set_x(7, 1);
    set_x(8, 78);
    set_x(9, -7);
    set_x(10, 119);
    set_x(11, 67);
    set_x(12, 49);
    set_x(13, 79);
    set_x(14, 34);
    set_x(15, -57);
    set_x(16, -82);
    set_x(17, -53);
    set_x(18, 58);
    set_x(19, 108);
    set_x(20, 55);
    set_x(21, -24);
    set_x(22, 42);
    set_x(23, -71);
    set_x(24, 80);
    set_x(25, 0);
    set_x(26, -124);
    set_x(27, -64);
    set_x(28, 72);
    set_x(29, -14);
    set_x(30, 125);
    set_x(31, -82);
    set_x(32, 23);
    set_x(33, 90);
    set_x(34, 116);
    set_x(35, -68);
    set_x(36, 113);
    set_x(37, 18);
    set_x(38, -70);
    set_x(39, 99);
    set_x(40, -40);
    set_x(41, 47);
    set_x(42, 57);
    set_x(43, -12);
    set_x(44, -66);
    set_x(45, -70);
    set_x(46, 115);
    set_x(47, 44);
    set_x(48, -96);
    set_x(49, -18);
    set_x(50, -102);
    set_x(51, 5);
    set_x(52, 34);
    set_x(53, 100);
    set_x(54, 59);
    set_x(55, 81);
    set_x(56, 50);
    set_x(57, -102);
    set_x(58, 50);
    set_x(59, -79);
    set_x(60, -6);
    set_x(61, -119);
    set_x(62, 82);
    set_x(63, -14);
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
    set_x(0, -108);
    set_x(1, 9);
    set_x(2, 68);
    set_x(3, 68);
    set_x(4, -125);
    set_x(5, 50);
    set_x(6, -70);
    set_x(7, 60);
    set_x(8, -42);
    set_x(9, 93);
    set_x(10, 95);
    set_x(11, -54);
    set_x(12, 67);
    set_x(13, 100);
    set_x(14, 35);
    set_x(15, 85);
    set_x(16, -126);
    set_x(17, 3);
    set_x(18, 25);
    set_x(19, 49);
    set_x(20, 87);
    set_x(21, 54);
    set_x(22, -12);
    set_x(23, -76);
    set_x(24, -61);
    set_x(25, 118);
    set_x(26, 58);
    set_x(27, -90);
    set_x(28, 107);
    set_x(29, -89);
    set_x(30, 14);
    set_x(31, -106);
    set_x(32, -19);
    set_x(33, 78);
    set_x(34, -1);
    set_x(35, 20);
    set_x(36, -99);
    set_x(37, 95);
    set_x(38, 22);
    set_x(39, -114);
    set_x(40, 3);
    set_x(41, -81);
    set_x(42, -119);
    set_x(43, -110);
    set_x(44, 44);
    set_x(45, 70);
    set_x(46, 73);
    set_x(47, 47);
    set_x(48, -101);
    set_x(49, 25);
    set_x(50, -91);
    set_x(51, 110);
    set_x(52, -30);
    set_x(53, 76);
    set_x(54, -106);
    set_x(55, -74);
    set_x(56, 81);
    set_x(57, 37);
    set_x(58, -2);
    set_x(59, -56);
    set_x(60, 100);
    set_x(61, -31);
    set_x(62, 84);
    set_x(63, 17);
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
    set_x(0, -111);
    set_x(1, 108);
    set_x(2, 20);
    set_x(3, 90);
    set_x(4, 99);
    set_x(5, -114);
    set_x(6, 12);
    set_x(7, -89);
    set_x(8, 17);
    set_x(9, 18);
    set_x(10, 15);
    set_x(11, -86);
    set_x(12, 50);
    set_x(13, 56);
    set_x(14, -17);
    set_x(15, -44);
    set_x(16, -121);
    set_x(17, 100);
    set_x(18, 10);
    set_x(19, -128);
    set_x(20, 66);
    set_x(21, -92);
    set_x(22, 29);
    set_x(23, -62);
    set_x(24, 119);
    set_x(25, 56);
    set_x(26, -70);
    set_x(27, 8);
    set_x(28, 67);
    set_x(29, -128);
    set_x(30, 88);
    set_x(31, -2);
    set_x(32, -62);
    set_x(33, 123);
    set_x(34, 40);
    set_x(35, 42);
    set_x(36, 60);
    set_x(37, -6);
    set_x(38, 12);
    set_x(39, 56);
    set_x(40, -38);
    set_x(41, 120);
    set_x(42, -47);
    set_x(43, -84);
    set_x(44, 55);
    set_x(45, -7);
    set_x(46, -96);
    set_x(47, 42);
    set_x(48, 36);
    set_x(49, 78);
    set_x(50, -34);
    set_x(51, 64);
    set_x(52, -97);
    set_x(53, -14);
    set_x(54, -45);
    set_x(55, -30);
    set_x(56, -120);
    set_x(57, 53);
    set_x(58, 85);
    set_x(59, 91);
    set_x(60, -73);
    set_x(61, -17);
    set_x(62, -14);
    set_x(63, 75);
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
    set_x(0, 41);
    set_x(1, 59);
    set_x(2, -54);
    set_x(3, 69);
    set_x(4, -95);
    set_x(5, -104);
    set_x(6, -63);
    set_x(7, -88);
    set_x(8, -37);
    set_x(9, 6);
    set_x(10, 68);
    set_x(11, 36);
    set_x(12, 79);
    set_x(13, 42);
    set_x(14, 102);
    set_x(15, -51);
    set_x(16, 33);
    set_x(17, 126);
    set_x(18, -74);
    set_x(19, 91);
    set_x(20, 34);
    set_x(21, 92);
    set_x(22, -36);
    set_x(23, 45);
    set_x(24, 91);
    set_x(25, 25);
    set_x(26, -24);
    set_x(27, -14);
    set_x(28, -45);
    set_x(29, 28);
    set_x(30, -74);
    set_x(31, 53);
    set_x(32, -112);
    set_x(33, -1);
    set_x(34, 13);
    set_x(35, 83);
    set_x(36, -95);
    set_x(37, 112);
    set_x(38, -66);
    set_x(39, -44);
    set_x(40, -118);
    set_x(41, -45);
    set_x(42, -29);
    set_x(43, 111);
    set_x(44, 32);
    set_x(45, -67);
    set_x(46, 126);
    set_x(47, 123);
    set_x(48, -21);
    set_x(49, 118);
    set_x(50, -32);
    set_x(51, 100);
    set_x(52, 50);
    set_x(53, 22);
    set_x(54, -20);
    set_x(55, 60);
    set_x(56, 80);
    set_x(57, -88);
    set_x(58, 84);
    set_x(59, 95);
    set_x(60, 19);
    set_x(61, -63);
    set_x(62, 102);
    set_x(63, -44);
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
    set_x(0, 38);
    set_x(1, -69);
    set_x(2, -12);
    set_x(3, -128);
    set_x(4, 120);
    set_x(5, 47);
    set_x(6, -107);
    set_x(7, -112);
    set_x(8, 47);
    set_x(9, -41);
    set_x(10, -51);
    set_x(11, 88);
    set_x(12, 87);
    set_x(13, 61);
    set_x(14, 77);
    set_x(15, 41);
    set_x(16, 14);
    set_x(17, 55);
    set_x(18, -35);
    set_x(19, -123);
    set_x(20, 56);
    set_x(21, -22);
    set_x(22, 28);
    set_x(23, 90);
    set_x(24, 1);
    set_x(25, 63);
    set_x(26, 49);
    set_x(27, -63);
    set_x(28, 47);
    set_x(29, 58);
    set_x(30, 71);
    set_x(31, 53);
    set_x(32, -34);
    set_x(33, -81);
    set_x(34, -36);
    set_x(35, -97);
    set_x(36, 23);
    set_x(37, -68);
    set_x(38, -4);
    set_x(39, 95);
    set_x(40, 110);
    set_x(41, -44);
    set_x(42, 32);
    set_x(43, -17);
    set_x(44, 38);
    set_x(45, 48);
    set_x(46, 12);
    set_x(47, 49);
    set_x(48, 78);
    set_x(49, -20);
    set_x(50, -94);
    set_x(51, 36);
    set_x(52, -46);
    set_x(53, -22);
    set_x(54, 76);
    set_x(55, 117);
    set_x(56, 16);
    set_x(57, 107);
    set_x(58, -94);
    set_x(59, 35);
    set_x(60, 123);
    set_x(61, -49);
    set_x(62, -113);
    set_x(63, 10);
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
    set_x(0, 28);
    set_x(1, 113);
    set_x(2, 109);
    set_x(3, 120);
    set_x(4, -61);
    set_x(5, -16);
    set_x(6, -30);
    set_x(7, 117);
    set_x(8, 28);
    set_x(9, 120);
    set_x(10, -18);
    set_x(11, 7);
    set_x(12, 120);
    set_x(13, 8);
    set_x(14, 41);
    set_x(15, 77);
    set_x(16, 83);
    set_x(17, 122);
    set_x(18, -42);
    set_x(19, -61);
    set_x(20, 83);
    set_x(21, -67);
    set_x(22, 2);
    set_x(23, 13);
    set_x(24, -31);
    set_x(25, -81);
    set_x(26, -50);
    set_x(27, 17);
    set_x(28, 31);
    set_x(29, -96);
    set_x(30, 50);
    set_x(31, 23);
    set_x(32, -15);
    set_x(33, -47);
    set_x(34, 71);
    set_x(35, 94);
    set_x(36, -21);
    set_x(37, 33);
    set_x(38, 69);
    set_x(39, 49);
    set_x(40, -27);
    set_x(41, -120);
    set_x(42, 67);
    set_x(43, -91);
    set_x(44, -93);
    set_x(45, -35);
    set_x(46, 63);
    set_x(47, -30);
    set_x(48, -114);
    set_x(49, -1);
    set_x(50, 59);
    set_x(51, 38);
    set_x(52, -73);
    set_x(53, 66);
    set_x(54, 97);
    set_x(55, 100);
    set_x(56, -121);
    set_x(57, 56);
    set_x(58, -127);
    set_x(59, 76);
    set_x(60, -21);
    set_x(61, -12);
    set_x(62, 27);
    set_x(63, -80);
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
    set_x(0, 21);
    set_x(1, 17);
    set_x(2, 61);
    set_x(3, 72);
    set_x(4, 121);
    set_x(5, 127);
    set_x(6, -106);
    set_x(7, -75);
    set_x(8, 126);
    set_x(9, -53);
    set_x(10, -11);
    set_x(11, -89);
    set_x(12, 32);
    set_x(13, -36);
    set_x(14, -112);
    set_x(15, 121);
    set_x(16, -14);
    set_x(17, -125);
    set_x(18, 116);
    set_x(19, -62);
    set_x(20, -76);
    set_x(21, -32);
    set_x(22, 100);
    set_x(23, -23);
    set_x(24, 113);
    set_x(25, -86);
    set_x(26, 28);
    set_x(27, 115);
    set_x(28, 20);
    set_x(29, -120);
    set_x(30, -21);
    set_x(31, -12);
    set_x(32, 36);
    set_x(33, -54);
    set_x(34, -45);
    set_x(35, -10);
    set_x(36, -45);
    set_x(37, 28);
    set_x(38, 19);
    set_x(39, 89);
    set_x(40, -70);
    set_x(41, -72);
    set_x(42, 62);
    set_x(43, 1);
    set_x(44, 45);
    set_x(45, -110);
    set_x(46, -111);
    set_x(47, -87);
    set_x(48, 71);
    set_x(49, -83);
    set_x(50, -108);
    set_x(51, 105);
    set_x(52, 16);
    set_x(53, -29);
    set_x(54, -123);
    set_x(55, -113);
    set_x(56, 114);
    set_x(57, 38);
    set_x(58, 60);
    set_x(59, -71);
    set_x(60, 111);
    set_x(61, 44);
    set_x(62, 77);
    set_x(63, -44);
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
