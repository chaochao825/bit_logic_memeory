`timescale 1ns/1ps
module tb_ft_c02_l0_v_t8_h69a748cc;
  localparam int XW = 8;
  localparam int ACCW = 32;
  localparam int N = 64;
  localparam int M = 16;
  logic signed [N*XW-1:0] i_x_flat;
  logic signed [M*ACCW-1:0] y_direct;
  logic signed [M*ACCW-1:0] y_pair;
  logic signed [M*ACCW-1:0] y_cse;

  ft_c02_l0_v_t8_h69a748cc_direct u_direct (
      .i_x_flat(i_x_flat),
      .o_y_flat(y_direct)
  );
  ft_c02_l0_v_t8_h69a748cc_copyneg u_pair (
      .i_x_flat(i_x_flat),
      .o_y_flat(y_pair)
  );
  ft_c02_l0_v_t8_h69a748cc_signed_cse u_cse (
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
            0: expected_y = 32'sd152;
            1: expected_y = 32'sd17;
            2: expected_y = 32'sd60;
            3: expected_y = -32'sd288;
            4: expected_y = 32'sd213;
            5: expected_y = 32'sd77;
            6: expected_y = -32'sd227;
            7: expected_y = 32'sd90;
            8: expected_y = 32'sd198;
            9: expected_y = -32'sd75;
            10: expected_y = -32'sd107;
            11: expected_y = -32'sd75;
            12: expected_y = 32'sd61;
            13: expected_y = -32'sd46;
            14: expected_y = -32'sd198;
            15: expected_y = -32'sd106;
            default: expected_y = '0;
          endcase
        end
        5: begin
          case (row)
            0: expected_y = -32'sd227;
            1: expected_y = 32'sd366;
            2: expected_y = -32'sd592;
            3: expected_y = 32'sd458;
            4: expected_y = 32'sd611;
            5: expected_y = 32'sd630;
            6: expected_y = -32'sd74;
            7: expected_y = 32'sd499;
            8: expected_y = 32'sd282;
            9: expected_y = 32'sd325;
            10: expected_y = -32'sd360;
            11: expected_y = -32'sd217;
            12: expected_y = -32'sd349;
            13: expected_y = 32'sd167;
            14: expected_y = 32'sd962;
            15: expected_y = 32'sd19;
            default: expected_y = '0;
          endcase
        end
        6: begin
          case (row)
            0: expected_y = -32'sd269;
            1: expected_y = 32'sd487;
            2: expected_y = -32'sd475;
            3: expected_y = 32'sd851;
            4: expected_y = -32'sd90;
            5: expected_y = -32'sd67;
            6: expected_y = 32'sd726;
            7: expected_y = 32'sd257;
            8: expected_y = 32'sd50;
            9: expected_y = -32'sd422;
            10: expected_y = 32'sd1320;
            11: expected_y = -32'sd271;
            12: expected_y = -32'sd328;
            13: expected_y = 32'sd345;
            14: expected_y = -32'sd156;
            15: expected_y = 32'sd134;
            default: expected_y = '0;
          endcase
        end
        7: begin
          case (row)
            0: expected_y = 32'sd136;
            1: expected_y = 32'sd29;
            2: expected_y = -32'sd395;
            3: expected_y = 32'sd200;
            4: expected_y = -32'sd189;
            5: expected_y = 32'sd716;
            6: expected_y = 32'sd571;
            7: expected_y = 32'sd133;
            8: expected_y = -32'sd211;
            9: expected_y = -32'sd80;
            10: expected_y = 32'sd787;
            11: expected_y = 32'sd549;
            12: expected_y = -32'sd96;
            13: expected_y = 32'sd138;
            14: expected_y = -32'sd216;
            15: expected_y = -32'sd700;
            default: expected_y = '0;
          endcase
        end
        8: begin
          case (row)
            0: expected_y = -32'sd98;
            1: expected_y = -32'sd242;
            2: expected_y = 32'sd149;
            3: expected_y = -32'sd456;
            4: expected_y = -32'sd594;
            5: expected_y = 32'sd853;
            6: expected_y = -32'sd74;
            7: expected_y = -32'sd222;
            8: expected_y = -32'sd250;
            9: expected_y = -32'sd100;
            10: expected_y = 32'sd211;
            11: expected_y = -32'sd281;
            12: expected_y = -32'sd115;
            13: expected_y = 32'sd273;
            14: expected_y = 32'sd113;
            15: expected_y = 32'sd10;
            default: expected_y = '0;
          endcase
        end
        9: begin
          case (row)
            0: expected_y = -32'sd191;
            1: expected_y = -32'sd131;
            2: expected_y = -32'sd653;
            3: expected_y = 32'sd359;
            4: expected_y = 32'sd750;
            5: expected_y = 32'sd131;
            6: expected_y = -32'sd21;
            7: expected_y = -32'sd1113;
            8: expected_y = 32'sd393;
            9: expected_y = -32'sd274;
            10: expected_y = -32'sd191;
            11: expected_y = -32'sd217;
            12: expected_y = 32'sd107;
            13: expected_y = 32'sd530;
            14: expected_y = -32'sd830;
            15: expected_y = -32'sd228;
            default: expected_y = '0;
          endcase
        end
        10: begin
          case (row)
            0: expected_y = -32'sd377;
            1: expected_y = 32'sd426;
            2: expected_y = 32'sd261;
            3: expected_y = 32'sd54;
            4: expected_y = 32'sd153;
            5: expected_y = -32'sd377;
            6: expected_y = -32'sd389;
            7: expected_y = 32'sd341;
            8: expected_y = 32'sd159;
            9: expected_y = -32'sd9;
            10: expected_y = 32'sd214;
            11: expected_y = -32'sd270;
            12: expected_y = 32'sd346;
            13: expected_y = -32'sd42;
            14: expected_y = -32'sd502;
            15: expected_y = -32'sd328;
            default: expected_y = '0;
          endcase
        end
        11: begin
          case (row)
            0: expected_y = -32'sd251;
            1: expected_y = -32'sd315;
            2: expected_y = 32'sd537;
            3: expected_y = -32'sd70;
            4: expected_y = 32'sd399;
            5: expected_y = -32'sd230;
            6: expected_y = -32'sd180;
            7: expected_y = 32'sd214;
            8: expected_y = -32'sd1142;
            9: expected_y = -32'sd47;
            10: expected_y = -32'sd294;
            11: expected_y = -32'sd299;
            12: expected_y = 32'sd20;
            13: expected_y = -32'sd39;
            14: expected_y = 32'sd47;
            15: expected_y = -32'sd18;
            default: expected_y = '0;
          endcase
        end
        12: begin
          case (row)
            0: expected_y = 32'sd172;
            1: expected_y = -32'sd330;
            2: expected_y = 32'sd326;
            3: expected_y = -32'sd129;
            4: expected_y = 32'sd562;
            5: expected_y = -32'sd852;
            6: expected_y = -32'sd509;
            7: expected_y = 32'sd1;
            8: expected_y = 32'sd738;
            9: expected_y = 32'sd501;
            10: expected_y = 32'sd266;
            11: expected_y = 32'sd73;
            12: expected_y = 32'sd718;
            13: expected_y = 32'sd279;
            14: expected_y = -32'sd567;
            15: expected_y = -32'sd672;
            default: expected_y = '0;
          endcase
        end
        13: begin
          case (row)
            0: expected_y = -32'sd541;
            1: expected_y = 32'sd144;
            2: expected_y = 32'sd288;
            3: expected_y = 32'sd154;
            4: expected_y = -32'sd417;
            5: expected_y = 32'sd471;
            6: expected_y = 32'sd97;
            7: expected_y = -32'sd641;
            8: expected_y = 32'sd29;
            9: expected_y = 32'sd204;
            10: expected_y = 32'sd503;
            11: expected_y = -32'sd359;
            12: expected_y = -32'sd516;
            13: expected_y = 32'sd760;
            14: expected_y = 32'sd420;
            15: expected_y = -32'sd256;
            default: expected_y = '0;
          endcase
        end
        14: begin
          case (row)
            0: expected_y = 32'sd384;
            1: expected_y = 32'sd418;
            2: expected_y = -32'sd599;
            3: expected_y = 32'sd460;
            4: expected_y = -32'sd230;
            5: expected_y = 32'sd128;
            6: expected_y = 32'sd582;
            7: expected_y = 32'sd3;
            8: expected_y = 32'sd35;
            9: expected_y = 32'sd234;
            10: expected_y = -32'sd609;
            11: expected_y = 32'sd418;
            12: expected_y = 32'sd10;
            13: expected_y = 32'sd527;
            14: expected_y = -32'sd170;
            15: expected_y = 32'sd1161;
            default: expected_y = '0;
          endcase
        end
        15: begin
          case (row)
            0: expected_y = 32'sd72;
            1: expected_y = 32'sd120;
            2: expected_y = -32'sd314;
            3: expected_y = -32'sd28;
            4: expected_y = -32'sd83;
            5: expected_y = 32'sd875;
            6: expected_y = 32'sd188;
            7: expected_y = 32'sd64;
            8: expected_y = 32'sd41;
            9: expected_y = 32'sd566;
            10: expected_y = -32'sd407;
            11: expected_y = 32'sd268;
            12: expected_y = -32'sd231;
            13: expected_y = 32'sd439;
            14: expected_y = 32'sd540;
            15: expected_y = -32'sd14;
            default: expected_y = '0;
          endcase
        end
        16: begin
          case (row)
            0: expected_y = -32'sd525;
            1: expected_y = 32'sd349;
            2: expected_y = 32'sd363;
            3: expected_y = -32'sd408;
            4: expected_y = 32'sd447;
            5: expected_y = -32'sd939;
            6: expected_y = -32'sd329;
            7: expected_y = 32'sd81;
            8: expected_y = 32'sd6;
            9: expected_y = 32'sd301;
            10: expected_y = -32'sd542;
            11: expected_y = 32'sd78;
            12: expected_y = 32'sd332;
            13: expected_y = -32'sd196;
            14: expected_y = -32'sd371;
            15: expected_y = -32'sd23;
            default: expected_y = '0;
          endcase
        end
        17: begin
          case (row)
            0: expected_y = -32'sd101;
            1: expected_y = -32'sd56;
            2: expected_y = -32'sd545;
            3: expected_y = 32'sd122;
            4: expected_y = 32'sd847;
            5: expected_y = -32'sd144;
            6: expected_y = -32'sd443;
            7: expected_y = -32'sd405;
            8: expected_y = 32'sd217;
            9: expected_y = -32'sd130;
            10: expected_y = -32'sd356;
            11: expected_y = -32'sd181;
            12: expected_y = 32'sd801;
            13: expected_y = -32'sd80;
            14: expected_y = -32'sd33;
            15: expected_y = 32'sd61;
            default: expected_y = '0;
          endcase
        end
        18: begin
          case (row)
            0: expected_y = -32'sd194;
            1: expected_y = 32'sd421;
            2: expected_y = 32'sd28;
            3: expected_y = -32'sd286;
            4: expected_y = 32'sd645;
            5: expected_y = 32'sd288;
            6: expected_y = -32'sd939;
            7: expected_y = 32'sd789;
            8: expected_y = 32'sd317;
            9: expected_y = 32'sd69;
            10: expected_y = -32'sd452;
            11: expected_y = -32'sd87;
            12: expected_y = -32'sd65;
            13: expected_y = 32'sd114;
            14: expected_y = 32'sd468;
            15: expected_y = 32'sd294;
            default: expected_y = '0;
          endcase
        end
        19: begin
          case (row)
            0: expected_y = -32'sd500;
            1: expected_y = 32'sd69;
            2: expected_y = -32'sd102;
            3: expected_y = -32'sd722;
            4: expected_y = -32'sd216;
            5: expected_y = 32'sd121;
            6: expected_y = 32'sd476;
            7: expected_y = 32'sd152;
            8: expected_y = -32'sd126;
            9: expected_y = -32'sd106;
            10: expected_y = -32'sd1013;
            11: expected_y = 32'sd713;
            12: expected_y = 32'sd176;
            13: expected_y = 32'sd201;
            14: expected_y = 32'sd77;
            15: expected_y = 32'sd178;
            default: expected_y = '0;
          endcase
        end
        20: begin
          case (row)
            0: expected_y = -32'sd251;
            1: expected_y = -32'sd96;
            2: expected_y = -32'sd107;
            3: expected_y = -32'sd315;
            4: expected_y = 32'sd245;
            5: expected_y = -32'sd457;
            6: expected_y = 32'sd365;
            7: expected_y = -32'sd44;
            8: expected_y = -32'sd157;
            9: expected_y = 32'sd167;
            10: expected_y = -32'sd27;
            11: expected_y = 32'sd297;
            12: expected_y = 32'sd310;
            13: expected_y = 32'sd206;
            14: expected_y = -32'sd167;
            15: expected_y = 32'sd330;
            default: expected_y = '0;
          endcase
        end
        21: begin
          case (row)
            0: expected_y = 32'sd345;
            1: expected_y = 32'sd919;
            2: expected_y = 32'sd25;
            3: expected_y = 32'sd704;
            4: expected_y = 32'sd94;
            5: expected_y = 32'sd762;
            6: expected_y = 32'sd532;
            7: expected_y = 32'sd685;
            8: expected_y = 32'sd374;
            9: expected_y = 32'sd1005;
            10: expected_y = -32'sd267;
            11: expected_y = -32'sd468;
            12: expected_y = -32'sd290;
            13: expected_y = -32'sd350;
            14: expected_y = -32'sd74;
            15: expected_y = -32'sd282;
            default: expected_y = '0;
          endcase
        end
        22: begin
          case (row)
            0: expected_y = -32'sd182;
            1: expected_y = -32'sd264;
            2: expected_y = 32'sd79;
            3: expected_y = 32'sd12;
            4: expected_y = 32'sd153;
            5: expected_y = 32'sd224;
            6: expected_y = -32'sd622;
            7: expected_y = -32'sd396;
            8: expected_y = 32'sd720;
            9: expected_y = -32'sd530;
            10: expected_y = 32'sd320;
            11: expected_y = 32'sd61;
            12: expected_y = -32'sd176;
            13: expected_y = 32'sd116;
            14: expected_y = -32'sd534;
            15: expected_y = -32'sd615;
            default: expected_y = '0;
          endcase
        end
        23: begin
          case (row)
            0: expected_y = -32'sd824;
            1: expected_y = 32'sd411;
            2: expected_y = 32'sd228;
            3: expected_y = -32'sd88;
            4: expected_y = -32'sd735;
            5: expected_y = -32'sd179;
            6: expected_y = 32'sd342;
            7: expected_y = -32'sd642;
            8: expected_y = -32'sd802;
            9: expected_y = -32'sd179;
            10: expected_y = -32'sd116;
            11: expected_y = -32'sd249;
            12: expected_y = -32'sd51;
            13: expected_y = -32'sd663;
            14: expected_y = 32'sd207;
            15: expected_y = 32'sd587;
            default: expected_y = '0;
          endcase
        end
        24: begin
          case (row)
            0: expected_y = -32'sd750;
            1: expected_y = 32'sd400;
            2: expected_y = 32'sd150;
            3: expected_y = 32'sd445;
            4: expected_y = -32'sd77;
            5: expected_y = -32'sd241;
            6: expected_y = -32'sd350;
            7: expected_y = -32'sd34;
            8: expected_y = -32'sd341;
            9: expected_y = 32'sd724;
            10: expected_y = -32'sd317;
            11: expected_y = 32'sd259;
            12: expected_y = 32'sd221;
            13: expected_y = -32'sd29;
            14: expected_y = -32'sd545;
            15: expected_y = 32'sd251;
            default: expected_y = '0;
          endcase
        end
        25: begin
          case (row)
            0: expected_y = -32'sd316;
            1: expected_y = 32'sd103;
            2: expected_y = -32'sd436;
            3: expected_y = -32'sd306;
            4: expected_y = 32'sd39;
            5: expected_y = 32'sd501;
            6: expected_y = 32'sd182;
            7: expected_y = 32'sd677;
            8: expected_y = 32'sd382;
            9: expected_y = 32'sd395;
            10: expected_y = -32'sd558;
            11: expected_y = -32'sd318;
            12: expected_y = -32'sd1339;
            13: expected_y = 32'sd66;
            14: expected_y = 32'sd185;
            15: expected_y = 32'sd26;
            default: expected_y = '0;
          endcase
        end
        26: begin
          case (row)
            0: expected_y = 32'sd70;
            1: expected_y = -32'sd845;
            2: expected_y = -32'sd427;
            3: expected_y = 32'sd884;
            4: expected_y = -32'sd362;
            5: expected_y = 32'sd849;
            6: expected_y = 32'sd682;
            7: expected_y = -32'sd277;
            8: expected_y = -32'sd745;
            9: expected_y = -32'sd71;
            10: expected_y = 32'sd553;
            11: expected_y = 32'sd312;
            12: expected_y = -32'sd225;
            13: expected_y = 32'sd330;
            14: expected_y = 32'sd254;
            15: expected_y = -32'sd3;
            default: expected_y = '0;
          endcase
        end
        27: begin
          case (row)
            0: expected_y = 32'sd243;
            1: expected_y = -32'sd556;
            2: expected_y = -32'sd325;
            3: expected_y = 32'sd230;
            4: expected_y = 32'sd606;
            5: expected_y = 32'sd140;
            6: expected_y = -32'sd656;
            7: expected_y = -32'sd158;
            8: expected_y = 32'sd763;
            9: expected_y = 32'sd199;
            10: expected_y = -32'sd233;
            11: expected_y = -32'sd537;
            12: expected_y = -32'sd291;
            13: expected_y = 32'sd105;
            14: expected_y = -32'sd15;
            15: expected_y = 32'sd313;
            default: expected_y = '0;
          endcase
        end
        28: begin
          case (row)
            0: expected_y = 32'sd335;
            1: expected_y = -32'sd61;
            2: expected_y = 32'sd682;
            3: expected_y = -32'sd119;
            4: expected_y = 32'sd238;
            5: expected_y = 32'sd45;
            6: expected_y = -32'sd288;
            7: expected_y = 32'sd276;
            8: expected_y = -32'sd370;
            9: expected_y = 32'sd249;
            10: expected_y = -32'sd343;
            11: expected_y = 32'sd296;
            12: expected_y = -32'sd90;
            13: expected_y = -32'sd194;
            14: expected_y = 32'sd110;
            15: expected_y = 32'sd445;
            default: expected_y = '0;
          endcase
        end
        29: begin
          case (row)
            0: expected_y = -32'sd217;
            1: expected_y = 32'sd216;
            2: expected_y = -32'sd214;
            3: expected_y = 32'sd458;
            4: expected_y = -32'sd673;
            5: expected_y = -32'sd201;
            6: expected_y = 32'sd205;
            7: expected_y = -32'sd320;
            8: expected_y = -32'sd406;
            9: expected_y = 32'sd377;
            10: expected_y = 32'sd52;
            11: expected_y = -32'sd360;
            12: expected_y = -32'sd24;
            13: expected_y = 32'sd183;
            14: expected_y = -32'sd271;
            15: expected_y = 32'sd320;
            default: expected_y = '0;
          endcase
        end
        30: begin
          case (row)
            0: expected_y = 32'sd181;
            1: expected_y = -32'sd664;
            2: expected_y = 32'sd307;
            3: expected_y = 32'sd167;
            4: expected_y = 32'sd469;
            5: expected_y = -32'sd846;
            6: expected_y = 32'sd269;
            7: expected_y = -32'sd549;
            8: expected_y = 32'sd298;
            9: expected_y = 32'sd667;
            10: expected_y = -32'sd451;
            11: expected_y = -32'sd435;
            12: expected_y = 32'sd290;
            13: expected_y = -32'sd27;
            14: expected_y = 32'sd96;
            15: expected_y = -32'sd26;
            default: expected_y = '0;
          endcase
        end
        31: begin
          case (row)
            0: expected_y = -32'sd136;
            1: expected_y = 32'sd388;
            2: expected_y = 32'sd217;
            3: expected_y = -32'sd719;
            4: expected_y = 32'sd892;
            5: expected_y = -32'sd150;
            6: expected_y = 32'sd180;
            7: expected_y = 32'sd47;
            8: expected_y = -32'sd423;
            9: expected_y = -32'sd460;
            10: expected_y = -32'sd265;
            11: expected_y = -32'sd153;
            12: expected_y = 32'sd1249;
            13: expected_y = -32'sd418;
            14: expected_y = -32'sd302;
            15: expected_y = -32'sd17;
            default: expected_y = '0;
          endcase
        end
        32: begin
          case (row)
            0: expected_y = 32'sd811;
            1: expected_y = -32'sd61;
            2: expected_y = -32'sd161;
            3: expected_y = 32'sd461;
            4: expected_y = 32'sd325;
            5: expected_y = -32'sd697;
            6: expected_y = 32'sd633;
            7: expected_y = 32'sd518;
            8: expected_y = 32'sd579;
            9: expected_y = 32'sd273;
            10: expected_y = 32'sd266;
            11: expected_y = -32'sd41;
            12: expected_y = 32'sd43;
            13: expected_y = 32'sd418;
            14: expected_y = -32'sd215;
            15: expected_y = -32'sd790;
            default: expected_y = '0;
          endcase
        end
        33: begin
          case (row)
            0: expected_y = -32'sd950;
            1: expected_y = -32'sd42;
            2: expected_y = -32'sd66;
            3: expected_y = 32'sd146;
            4: expected_y = -32'sd4;
            5: expected_y = -32'sd191;
            6: expected_y = -32'sd373;
            7: expected_y = 32'sd257;
            8: expected_y = 32'sd288;
            9: expected_y = 32'sd332;
            10: expected_y = -32'sd73;
            11: expected_y = -32'sd387;
            12: expected_y = -32'sd317;
            13: expected_y = 32'sd219;
            14: expected_y = 32'sd639;
            15: expected_y = -32'sd234;
            default: expected_y = '0;
          endcase
        end
        34: begin
          case (row)
            0: expected_y = 32'sd404;
            1: expected_y = 32'sd516;
            2: expected_y = 32'sd150;
            3: expected_y = -32'sd429;
            4: expected_y = -32'sd396;
            5: expected_y = 32'sd28;
            6: expected_y = -32'sd236;
            7: expected_y = -32'sd324;
            8: expected_y = 32'sd263;
            9: expected_y = 32'sd499;
            10: expected_y = -32'sd745;
            11: expected_y = 32'sd204;
            12: expected_y = -32'sd227;
            13: expected_y = -32'sd685;
            14: expected_y = -32'sd496;
            15: expected_y = -32'sd221;
            default: expected_y = '0;
          endcase
        end
        35: begin
          case (row)
            0: expected_y = 32'sd608;
            1: expected_y = -32'sd129;
            2: expected_y = 32'sd406;
            3: expected_y = 32'sd544;
            4: expected_y = -32'sd354;
            5: expected_y = -32'sd411;
            6: expected_y = 32'sd693;
            7: expected_y = -32'sd159;
            8: expected_y = 32'sd351;
            9: expected_y = 32'sd364;
            10: expected_y = 32'sd257;
            11: expected_y = 32'sd347;
            12: expected_y = 32'sd55;
            13: expected_y = 32'sd794;
            14: expected_y = -32'sd922;
            15: expected_y = 32'sd220;
            default: expected_y = '0;
          endcase
        end
        36: begin
          case (row)
            0: expected_y = 32'sd159;
            1: expected_y = -32'sd920;
            2: expected_y = -32'sd128;
            3: expected_y = 32'sd12;
            4: expected_y = -32'sd386;
            5: expected_y = 32'sd463;
            6: expected_y = -32'sd247;
            7: expected_y = -32'sd1054;
            8: expected_y = -32'sd32;
            9: expected_y = -32'sd856;
            10: expected_y = -32'sd241;
            11: expected_y = -32'sd400;
            12: expected_y = -32'sd6;
            13: expected_y = 32'sd378;
            14: expected_y = 32'sd492;
            15: expected_y = 32'sd414;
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
    set_x(1, 75);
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
    set_x(17, -92);
    set_x(18, 0);
    set_x(19, 0);
    set_x(20, 0);
    set_x(21, -121);
    set_x(22, 0);
    set_x(23, 0);
    set_x(24, 0);
    set_x(25, 0);
    set_x(26, 0);
    set_x(27, 0);
    set_x(28, 0);
    set_x(29, -31);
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
    set_x(0, -104);
    set_x(1, -125);
    set_x(2, 34);
    set_x(3, -88);
    set_x(4, 64);
    set_x(5, 97);
    set_x(6, -29);
    set_x(7, 108);
    set_x(8, -19);
    set_x(9, -118);
    set_x(10, 115);
    set_x(11, -86);
    set_x(12, 116);
    set_x(13, 94);
    set_x(14, 101);
    set_x(15, -25);
    set_x(16, 43);
    set_x(17, -122);
    set_x(18, -48);
    set_x(19, 45);
    set_x(20, -32);
    set_x(21, 40);
    set_x(22, -28);
    set_x(23, -47);
    set_x(24, 31);
    set_x(25, 32);
    set_x(26, -118);
    set_x(27, 10);
    set_x(28, -83);
    set_x(29, -52);
    set_x(30, -88);
    set_x(31, -69);
    set_x(32, 40);
    set_x(33, -88);
    set_x(34, 47);
    set_x(35, 49);
    set_x(36, -49);
    set_x(37, 84);
    set_x(38, 96);
    set_x(39, 108);
    set_x(40, -106);
    set_x(41, -33);
    set_x(42, -108);
    set_x(43, -82);
    set_x(44, -117);
    set_x(45, -24);
    set_x(46, -3);
    set_x(47, -55);
    set_x(48, -15);
    set_x(49, 6);
    set_x(50, -96);
    set_x(51, -99);
    set_x(52, -123);
    set_x(53, -59);
    set_x(54, 96);
    set_x(55, 109);
    set_x(56, -6);
    set_x(57, 30);
    set_x(58, -121);
    set_x(59, 102);
    set_x(60, 55);
    set_x(61, -89);
    set_x(62, -88);
    set_x(63, 119);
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
    set_x(0, -57);
    set_x(1, 27);
    set_x(2, -13);
    set_x(3, 51);
    set_x(4, 53);
    set_x(5, 64);
    set_x(6, 10);
    set_x(7, 106);
    set_x(8, -34);
    set_x(9, 0);
    set_x(10, 2);
    set_x(11, -103);
    set_x(12, 109);
    set_x(13, -17);
    set_x(14, 41);
    set_x(15, 72);
    set_x(16, 3);
    set_x(17, -15);
    set_x(18, 44);
    set_x(19, 48);
    set_x(20, 4);
    set_x(21, 114);
    set_x(22, -9);
    set_x(23, 127);
    set_x(24, 88);
    set_x(25, 72);
    set_x(26, 68);
    set_x(27, 46);
    set_x(28, 25);
    set_x(29, -98);
    set_x(30, 79);
    set_x(31, 88);
    set_x(32, -58);
    set_x(33, -65);
    set_x(34, 92);
    set_x(35, -114);
    set_x(36, 84);
    set_x(37, 10);
    set_x(38, 31);
    set_x(39, -19);
    set_x(40, -45);
    set_x(41, -4);
    set_x(42, -80);
    set_x(43, 30);
    set_x(44, 16);
    set_x(45, -94);
    set_x(46, -110);
    set_x(47, -99);
    set_x(48, 81);
    set_x(49, -21);
    set_x(50, 115);
    set_x(51, 53);
    set_x(52, 9);
    set_x(53, 49);
    set_x(54, -50);
    set_x(55, -4);
    set_x(56, -48);
    set_x(57, 117);
    set_x(58, -43);
    set_x(59, 42);
    set_x(60, 34);
    set_x(61, 122);
    set_x(62, -53);
    set_x(63, 87);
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
    set_x(0, 95);
    set_x(1, -71);
    set_x(2, -109);
    set_x(3, 95);
    set_x(4, 85);
    set_x(5, 104);
    set_x(6, 107);
    set_x(7, 116);
    set_x(8, 56);
    set_x(9, 26);
    set_x(10, -64);
    set_x(11, -42);
    set_x(12, -63);
    set_x(13, -37);
    set_x(14, -98);
    set_x(15, 97);
    set_x(16, -121);
    set_x(17, -127);
    set_x(18, 14);
    set_x(19, -80);
    set_x(20, -72);
    set_x(21, 54);
    set_x(22, -15);
    set_x(23, -5);
    set_x(24, 2);
    set_x(25, 87);
    set_x(26, -127);
    set_x(27, 52);
    set_x(28, 42);
    set_x(29, -57);
    set_x(30, 25);
    set_x(31, -7);
    set_x(32, -29);
    set_x(33, -20);
    set_x(34, 113);
    set_x(35, -97);
    set_x(36, -12);
    set_x(37, -94);
    set_x(38, -37);
    set_x(39, 16);
    set_x(40, -82);
    set_x(41, -18);
    set_x(42, -27);
    set_x(43, -35);
    set_x(44, -4);
    set_x(45, -64);
    set_x(46, 36);
    set_x(47, -92);
    set_x(48, -123);
    set_x(49, -79);
    set_x(50, -103);
    set_x(51, -102);
    set_x(52, 65);
    set_x(53, 118);
    set_x(54, 51);
    set_x(55, -101);
    set_x(56, -107);
    set_x(57, 2);
    set_x(58, -69);
    set_x(59, -30);
    set_x(60, 63);
    set_x(61, 106);
    set_x(62, -35);
    set_x(63, -79);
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
    set_x(0, 45);
    set_x(1, 91);
    set_x(2, 108);
    set_x(3, 37);
    set_x(4, -94);
    set_x(5, -7);
    set_x(6, 77);
    set_x(7, 49);
    set_x(8, 90);
    set_x(9, 32);
    set_x(10, -96);
    set_x(11, -28);
    set_x(12, 83);
    set_x(13, -6);
    set_x(14, -46);
    set_x(15, 56);
    set_x(16, -7);
    set_x(17, 67);
    set_x(18, 30);
    set_x(19, -11);
    set_x(20, -105);
    set_x(21, 85);
    set_x(22, 97);
    set_x(23, 26);
    set_x(24, -106);
    set_x(25, -56);
    set_x(26, 123);
    set_x(27, 26);
    set_x(28, -96);
    set_x(29, -98);
    set_x(30, -85);
    set_x(31, 3);
    set_x(32, -127);
    set_x(33, -117);
    set_x(34, 30);
    set_x(35, 48);
    set_x(36, 122);
    set_x(37, -39);
    set_x(38, 98);
    set_x(39, 15);
    set_x(40, -92);
    set_x(41, 22);
    set_x(42, 70);
    set_x(43, -63);
    set_x(44, -82);
    set_x(45, -120);
    set_x(46, 76);
    set_x(47, -111);
    set_x(48, 35);
    set_x(49, 54);
    set_x(50, 35);
    set_x(51, -14);
    set_x(52, 30);
    set_x(53, -96);
    set_x(54, 87);
    set_x(55, -67);
    set_x(56, -123);
    set_x(57, -40);
    set_x(58, 0);
    set_x(59, -74);
    set_x(60, -39);
    set_x(61, -77);
    set_x(62, -125);
    set_x(63, -74);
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
    set_x(0, -15);
    set_x(1, 96);
    set_x(2, -109);
    set_x(3, -35);
    set_x(4, 122);
    set_x(5, -55);
    set_x(6, 59);
    set_x(7, -19);
    set_x(8, -83);
    set_x(9, 14);
    set_x(10, 32);
    set_x(11, 96);
    set_x(12, -44);
    set_x(13, -55);
    set_x(14, -6);
    set_x(15, 39);
    set_x(16, 88);
    set_x(17, -115);
    set_x(18, -16);
    set_x(19, -107);
    set_x(20, 106);
    set_x(21, -32);
    set_x(22, -16);
    set_x(23, -62);
    set_x(24, -95);
    set_x(25, 109);
    set_x(26, -102);
    set_x(27, -58);
    set_x(28, -99);
    set_x(29, -14);
    set_x(30, -118);
    set_x(31, 6);
    set_x(32, -96);
    set_x(33, 73);
    set_x(34, -15);
    set_x(35, -124);
    set_x(36, 102);
    set_x(37, 11);
    set_x(38, -72);
    set_x(39, -10);
    set_x(40, -98);
    set_x(41, 27);
    set_x(42, 63);
    set_x(43, 17);
    set_x(44, -65);
    set_x(45, -122);
    set_x(46, 72);
    set_x(47, 32);
    set_x(48, -55);
    set_x(49, 116);
    set_x(50, 98);
    set_x(51, -37);
    set_x(52, -10);
    set_x(53, 78);
    set_x(54, 101);
    set_x(55, -65);
    set_x(56, 114);
    set_x(57, 50);
    set_x(58, -49);
    set_x(59, 41);
    set_x(60, -13);
    set_x(61, 108);
    set_x(62, 0);
    set_x(63, -124);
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
    set_x(0, -70);
    set_x(1, 62);
    set_x(2, -123);
    set_x(3, -86);
    set_x(4, -71);
    set_x(5, -13);
    set_x(6, -115);
    set_x(7, -39);
    set_x(8, 6);
    set_x(9, -79);
    set_x(10, 91);
    set_x(11, -13);
    set_x(12, -127);
    set_x(13, -12);
    set_x(14, 49);
    set_x(15, -55);
    set_x(16, -51);
    set_x(17, 11);
    set_x(18, 115);
    set_x(19, 45);
    set_x(20, -18);
    set_x(21, 34);
    set_x(22, 18);
    set_x(23, 43);
    set_x(24, -10);
    set_x(25, -62);
    set_x(26, 108);
    set_x(27, 52);
    set_x(28, 112);
    set_x(29, -23);
    set_x(30, 26);
    set_x(31, 5);
    set_x(32, -17);
    set_x(33, 104);
    set_x(34, 11);
    set_x(35, 38);
    set_x(36, 1);
    set_x(37, -28);
    set_x(38, 78);
    set_x(39, -108);
    set_x(40, 113);
    set_x(41, -83);
    set_x(42, -45);
    set_x(43, -97);
    set_x(44, 50);
    set_x(45, -29);
    set_x(46, 14);
    set_x(47, 90);
    set_x(48, 90);
    set_x(49, -66);
    set_x(50, -79);
    set_x(51, -114);
    set_x(52, 43);
    set_x(53, -33);
    set_x(54, -59);
    set_x(55, -122);
    set_x(56, 27);
    set_x(57, -113);
    set_x(58, -63);
    set_x(59, 64);
    set_x(60, -128);
    set_x(61, 45);
    set_x(62, -82);
    set_x(63, 55);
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
    set_x(0, 23);
    set_x(1, 6);
    set_x(2, 32);
    set_x(3, -126);
    set_x(4, -122);
    set_x(5, 98);
    set_x(6, -30);
    set_x(7, -120);
    set_x(8, 99);
    set_x(9, -124);
    set_x(10, -103);
    set_x(11, -101);
    set_x(12, 13);
    set_x(13, -115);
    set_x(14, -21);
    set_x(15, 84);
    set_x(16, 19);
    set_x(17, 13);
    set_x(18, -82);
    set_x(19, -9);
    set_x(20, -47);
    set_x(21, -108);
    set_x(22, -75);
    set_x(23, -9);
    set_x(24, -15);
    set_x(25, -62);
    set_x(26, -17);
    set_x(27, 73);
    set_x(28, -62);
    set_x(29, 62);
    set_x(30, 29);
    set_x(31, -20);
    set_x(32, 92);
    set_x(33, 92);
    set_x(34, 3);
    set_x(35, -14);
    set_x(36, -117);
    set_x(37, -86);
    set_x(38, -103);
    set_x(39, 2);
    set_x(40, 84);
    set_x(41, -19);
    set_x(42, -85);
    set_x(43, 60);
    set_x(44, 95);
    set_x(45, 14);
    set_x(46, -57);
    set_x(47, -120);
    set_x(48, 108);
    set_x(49, 127);
    set_x(50, 118);
    set_x(51, -79);
    set_x(52, 47);
    set_x(53, 25);
    set_x(54, 69);
    set_x(55, -118);
    set_x(56, -20);
    set_x(57, 101);
    set_x(58, -92);
    set_x(59, 75);
    set_x(60, 22);
    set_x(61, 26);
    set_x(62, 12);
    set_x(63, -53);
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
    set_x(0, -108);
    set_x(1, 87);
    set_x(2, 105);
    set_x(3, 114);
    set_x(4, -108);
    set_x(5, -84);
    set_x(6, 60);
    set_x(7, -118);
    set_x(8, 62);
    set_x(9, -120);
    set_x(10, 102);
    set_x(11, -1);
    set_x(12, -126);
    set_x(13, 17);
    set_x(14, -55);
    set_x(15, 71);
    set_x(16, -76);
    set_x(17, -49);
    set_x(18, 108);
    set_x(19, 68);
    set_x(20, -4);
    set_x(21, -126);
    set_x(22, -34);
    set_x(23, -59);
    set_x(24, -45);
    set_x(25, -57);
    set_x(26, -104);
    set_x(27, 43);
    set_x(28, -53);
    set_x(29, -58);
    set_x(30, -110);
    set_x(31, -42);
    set_x(32, -76);
    set_x(33, 102);
    set_x(34, 2);
    set_x(35, -24);
    set_x(36, -127);
    set_x(37, 96);
    set_x(38, 2);
    set_x(39, 21);
    set_x(40, 42);
    set_x(41, -27);
    set_x(42, -36);
    set_x(43, -110);
    set_x(44, -77);
    set_x(45, 120);
    set_x(46, 66);
    set_x(47, 53);
    set_x(48, 15);
    set_x(49, -37);
    set_x(50, -5);
    set_x(51, -128);
    set_x(52, 27);
    set_x(53, -4);
    set_x(54, -73);
    set_x(55, 59);
    set_x(56, 66);
    set_x(57, 42);
    set_x(58, 117);
    set_x(59, -22);
    set_x(60, 72);
    set_x(61, 126);
    set_x(62, 70);
    set_x(63, -46);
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
    set_x(0, -38);
    set_x(1, 6);
    set_x(2, -14);
    set_x(3, 37);
    set_x(4, -24);
    set_x(5, -72);
    set_x(6, -69);
    set_x(7, 69);
    set_x(8, 73);
    set_x(9, 114);
    set_x(10, 25);
    set_x(11, -9);
    set_x(12, -104);
    set_x(13, -63);
    set_x(14, 97);
    set_x(15, 70);
    set_x(16, 42);
    set_x(17, -7);
    set_x(18, -85);
    set_x(19, -12);
    set_x(20, 8);
    set_x(21, 38);
    set_x(22, 111);
    set_x(23, -91);
    set_x(24, 52);
    set_x(25, -105);
    set_x(26, -37);
    set_x(27, 105);
    set_x(28, 25);
    set_x(29, -109);
    set_x(30, -42);
    set_x(31, 31);
    set_x(32, 17);
    set_x(33, 63);
    set_x(34, 118);
    set_x(35, 109);
    set_x(36, 122);
    set_x(37, -76);
    set_x(38, -65);
    set_x(39, 37);
    set_x(40, -74);
    set_x(41, -3);
    set_x(42, 17);
    set_x(43, -47);
    set_x(44, 43);
    set_x(45, 26);
    set_x(46, -52);
    set_x(47, -63);
    set_x(48, 66);
    set_x(49, -55);
    set_x(50, 39);
    set_x(51, 97);
    set_x(52, 49);
    set_x(53, 116);
    set_x(54, 12);
    set_x(55, 22);
    set_x(56, 91);
    set_x(57, 116);
    set_x(58, -114);
    set_x(59, 50);
    set_x(60, -113);
    set_x(61, -111);
    set_x(62, -97);
    set_x(63, -74);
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
    set_x(0, 1);
    set_x(1, -113);
    set_x(2, -82);
    set_x(3, -49);
    set_x(4, 87);
    set_x(5, -32);
    set_x(6, 43);
    set_x(7, 36);
    set_x(8, -92);
    set_x(9, 102);
    set_x(10, -119);
    set_x(11, 57);
    set_x(12, -18);
    set_x(13, 111);
    set_x(14, 64);
    set_x(15, -71);
    set_x(16, 22);
    set_x(17, -99);
    set_x(18, -44);
    set_x(19, 63);
    set_x(20, 44);
    set_x(21, 112);
    set_x(22, -16);
    set_x(23, 39);
    set_x(24, -14);
    set_x(25, -40);
    set_x(26, -127);
    set_x(27, 111);
    set_x(28, 85);
    set_x(29, 46);
    set_x(30, -21);
    set_x(31, 61);
    set_x(32, -25);
    set_x(33, 3);
    set_x(34, -99);
    set_x(35, 123);
    set_x(36, 26);
    set_x(37, 36);
    set_x(38, -66);
    set_x(39, 90);
    set_x(40, 109);
    set_x(41, -48);
    set_x(42, 56);
    set_x(43, 68);
    set_x(44, -61);
    set_x(45, -86);
    set_x(46, -111);
    set_x(47, -87);
    set_x(48, 5);
    set_x(49, -3);
    set_x(50, -117);
    set_x(51, -88);
    set_x(52, -59);
    set_x(53, 28);
    set_x(54, -77);
    set_x(55, 45);
    set_x(56, -58);
    set_x(57, 98);
    set_x(58, 105);
    set_x(59, -86);
    set_x(60, 119);
    set_x(61, 37);
    set_x(62, -39);
    set_x(63, 62);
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
    set_x(0, -22);
    set_x(1, -86);
    set_x(2, 95);
    set_x(3, -46);
    set_x(4, -53);
    set_x(5, -99);
    set_x(6, -93);
    set_x(7, 53);
    set_x(8, -69);
    set_x(9, -33);
    set_x(10, 41);
    set_x(11, 48);
    set_x(12, 29);
    set_x(13, 87);
    set_x(14, -53);
    set_x(15, 53);
    set_x(16, -113);
    set_x(17, -22);
    set_x(18, -117);
    set_x(19, 72);
    set_x(20, -56);
    set_x(21, -2);
    set_x(22, -22);
    set_x(23, -80);
    set_x(24, -65);
    set_x(25, -89);
    set_x(26, -87);
    set_x(27, -85);
    set_x(28, 100);
    set_x(29, -107);
    set_x(30, -76);
    set_x(31, -127);
    set_x(32, 47);
    set_x(33, -93);
    set_x(34, 53);
    set_x(35, 122);
    set_x(36, -106);
    set_x(37, -10);
    set_x(38, 16);
    set_x(39, -20);
    set_x(40, -70);
    set_x(41, 27);
    set_x(42, -110);
    set_x(43, -50);
    set_x(44, -120);
    set_x(45, 77);
    set_x(46, 17);
    set_x(47, -84);
    set_x(48, -29);
    set_x(49, 122);
    set_x(50, -111);
    set_x(51, -65);
    set_x(52, 119);
    set_x(53, 106);
    set_x(54, -39);
    set_x(55, 63);
    set_x(56, -50);
    set_x(57, 33);
    set_x(58, -49);
    set_x(59, -14);
    set_x(60, 9);
    set_x(61, -116);
    set_x(62, 97);
    set_x(63, 26);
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
    set_x(0, 42);
    set_x(1, -80);
    set_x(2, -42);
    set_x(3, 53);
    set_x(4, -113);
    set_x(5, 74);
    set_x(6, 19);
    set_x(7, 3);
    set_x(8, -126);
    set_x(9, 116);
    set_x(10, -21);
    set_x(11, -111);
    set_x(12, -113);
    set_x(13, 104);
    set_x(14, 113);
    set_x(15, -85);
    set_x(16, 113);
    set_x(17, 60);
    set_x(18, 94);
    set_x(19, 99);
    set_x(20, -13);
    set_x(21, -112);
    set_x(22, -4);
    set_x(23, -19);
    set_x(24, -29);
    set_x(25, 101);
    set_x(26, 70);
    set_x(27, -37);
    set_x(28, -106);
    set_x(29, 42);
    set_x(30, -27);
    set_x(31, 46);
    set_x(32, -24);
    set_x(33, 61);
    set_x(34, 55);
    set_x(35, -95);
    set_x(36, -26);
    set_x(37, 37);
    set_x(38, 118);
    set_x(39, -32);
    set_x(40, -80);
    set_x(41, -46);
    set_x(42, -97);
    set_x(43, -47);
    set_x(44, 48);
    set_x(45, -112);
    set_x(46, 101);
    set_x(47, 44);
    set_x(48, -103);
    set_x(49, 66);
    set_x(50, 94);
    set_x(51, 127);
    set_x(52, -26);
    set_x(53, -48);
    set_x(54, 77);
    set_x(55, 54);
    set_x(56, 9);
    set_x(57, -67);
    set_x(58, 121);
    set_x(59, -33);
    set_x(60, -75);
    set_x(61, -75);
    set_x(62, -99);
    set_x(63, -28);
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
    set_x(0, -82);
    set_x(1, -94);
    set_x(2, -94);
    set_x(3, -72);
    set_x(4, -120);
    set_x(5, -93);
    set_x(6, -18);
    set_x(7, 125);
    set_x(8, -81);
    set_x(9, -23);
    set_x(10, 47);
    set_x(11, -105);
    set_x(12, 110);
    set_x(13, -54);
    set_x(14, 6);
    set_x(15, 63);
    set_x(16, 2);
    set_x(17, -16);
    set_x(18, -37);
    set_x(19, 18);
    set_x(20, -34);
    set_x(21, 31);
    set_x(22, -25);
    set_x(23, -7);
    set_x(24, -121);
    set_x(25, -43);
    set_x(26, -79);
    set_x(27, -69);
    set_x(28, -41);
    set_x(29, 45);
    set_x(30, 50);
    set_x(31, 62);
    set_x(32, -107);
    set_x(33, 73);
    set_x(34, 7);
    set_x(35, -110);
    set_x(36, -49);
    set_x(37, 1);
    set_x(38, 123);
    set_x(39, 92);
    set_x(40, -88);
    set_x(41, -26);
    set_x(42, 47);
    set_x(43, 105);
    set_x(44, 70);
    set_x(45, -123);
    set_x(46, 122);
    set_x(47, -5);
    set_x(48, 24);
    set_x(49, 1);
    set_x(50, -73);
    set_x(51, -87);
    set_x(52, 84);
    set_x(53, -88);
    set_x(54, -115);
    set_x(55, -45);
    set_x(56, 32);
    set_x(57, -125);
    set_x(58, -78);
    set_x(59, -111);
    set_x(60, -84);
    set_x(61, -66);
    set_x(62, -31);
    set_x(63, -35);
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
    set_x(0, -60);
    set_x(1, 60);
    set_x(2, 45);
    set_x(3, -66);
    set_x(4, -50);
    set_x(5, -70);
    set_x(6, -44);
    set_x(7, 67);
    set_x(8, -80);
    set_x(9, -72);
    set_x(10, 71);
    set_x(11, 30);
    set_x(12, -61);
    set_x(13, -84);
    set_x(14, 49);
    set_x(15, 24);
    set_x(16, 18);
    set_x(17, -75);
    set_x(18, -94);
    set_x(19, 9);
    set_x(20, 120);
    set_x(21, 4);
    set_x(22, -4);
    set_x(23, -60);
    set_x(24, -60);
    set_x(25, -117);
    set_x(26, -8);
    set_x(27, 122);
    set_x(28, -30);
    set_x(29, 109);
    set_x(30, 59);
    set_x(31, 22);
    set_x(32, 126);
    set_x(33, 40);
    set_x(34, -103);
    set_x(35, 54);
    set_x(36, -83);
    set_x(37, 67);
    set_x(38, -74);
    set_x(39, -13);
    set_x(40, 80);
    set_x(41, -17);
    set_x(42, 16);
    set_x(43, -53);
    set_x(44, 72);
    set_x(45, 87);
    set_x(46, -112);
    set_x(47, 50);
    set_x(48, -30);
    set_x(49, -34);
    set_x(50, 85);
    set_x(51, 81);
    set_x(52, 84);
    set_x(53, 81);
    set_x(54, 124);
    set_x(55, 85);
    set_x(56, -119);
    set_x(57, 50);
    set_x(58, 52);
    set_x(59, -77);
    set_x(60, -60);
    set_x(61, 99);
    set_x(62, -13);
    set_x(63, -115);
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
    set_x(0, 108);
    set_x(1, -108);
    set_x(2, 46);
    set_x(3, 73);
    set_x(4, -72);
    set_x(5, 49);
    set_x(6, 91);
    set_x(7, -25);
    set_x(8, 15);
    set_x(9, -61);
    set_x(10, -39);
    set_x(11, -35);
    set_x(12, 124);
    set_x(13, 123);
    set_x(14, -20);
    set_x(15, -60);
    set_x(16, 110);
    set_x(17, -39);
    set_x(18, 2);
    set_x(19, -118);
    set_x(20, 92);
    set_x(21, -30);
    set_x(22, 4);
    set_x(23, -7);
    set_x(24, -96);
    set_x(25, 73);
    set_x(26, -16);
    set_x(27, -46);
    set_x(28, 34);
    set_x(29, 121);
    set_x(30, 22);
    set_x(31, 42);
    set_x(32, 12);
    set_x(33, -128);
    set_x(34, -21);
    set_x(35, 80);
    set_x(36, 49);
    set_x(37, 48);
    set_x(38, -11);
    set_x(39, -105);
    set_x(40, -122);
    set_x(41, -103);
    set_x(42, -126);
    set_x(43, 8);
    set_x(44, 78);
    set_x(45, 80);
    set_x(46, 18);
    set_x(47, 50);
    set_x(48, -117);
    set_x(49, 51);
    set_x(50, 50);
    set_x(51, 115);
    set_x(52, -99);
    set_x(53, -94);
    set_x(54, -66);
    set_x(55, -111);
    set_x(56, -104);
    set_x(57, -2);
    set_x(58, 31);
    set_x(59, 109);
    set_x(60, 66);
    set_x(61, 0);
    set_x(62, 127);
    set_x(63, -117);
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
    set_x(0, 68);
    set_x(1, 23);
    set_x(2, 118);
    set_x(3, 33);
    set_x(4, -62);
    set_x(5, 97);
    set_x(6, 3);
    set_x(7, -81);
    set_x(8, -43);
    set_x(9, 73);
    set_x(10, -29);
    set_x(11, 12);
    set_x(12, 43);
    set_x(13, 55);
    set_x(14, -61);
    set_x(15, -23);
    set_x(16, 76);
    set_x(17, -45);
    set_x(18, 15);
    set_x(19, 49);
    set_x(20, 26);
    set_x(21, -33);
    set_x(22, -30);
    set_x(23, -45);
    set_x(24, 100);
    set_x(25, 80);
    set_x(26, 68);
    set_x(27, -5);
    set_x(28, 36);
    set_x(29, -14);
    set_x(30, -76);
    set_x(31, -126);
    set_x(32, 14);
    set_x(33, 38);
    set_x(34, 51);
    set_x(35, 79);
    set_x(36, 20);
    set_x(37, -12);
    set_x(38, 103);
    set_x(39, -63);
    set_x(40, 116);
    set_x(41, -48);
    set_x(42, 50);
    set_x(43, 75);
    set_x(44, 108);
    set_x(45, 122);
    set_x(46, 27);
    set_x(47, -98);
    set_x(48, -113);
    set_x(49, 110);
    set_x(50, -109);
    set_x(51, 93);
    set_x(52, 107);
    set_x(53, -88);
    set_x(54, -122);
    set_x(55, 110);
    set_x(56, 119);
    set_x(57, -68);
    set_x(58, 47);
    set_x(59, 54);
    set_x(60, 112);
    set_x(61, 112);
    set_x(62, -46);
    set_x(63, 121);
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
    set_x(0, -126);
    set_x(1, -109);
    set_x(2, -123);
    set_x(3, -91);
    set_x(4, 76);
    set_x(5, -107);
    set_x(6, 45);
    set_x(7, -24);
    set_x(8, 68);
    set_x(9, -92);
    set_x(10, -73);
    set_x(11, -32);
    set_x(12, 43);
    set_x(13, 52);
    set_x(14, -2);
    set_x(15, 125);
    set_x(16, -107);
    set_x(17, -91);
    set_x(18, 105);
    set_x(19, 59);
    set_x(20, 121);
    set_x(21, 62);
    set_x(22, 25);
    set_x(23, -104);
    set_x(24, 65);
    set_x(25, 94);
    set_x(26, 44);
    set_x(27, 97);
    set_x(28, 99);
    set_x(29, 2);
    set_x(30, 12);
    set_x(31, 79);
    set_x(32, -117);
    set_x(33, -12);
    set_x(34, -72);
    set_x(35, 126);
    set_x(36, 81);
    set_x(37, -113);
    set_x(38, -45);
    set_x(39, 101);
    set_x(40, -91);
    set_x(41, -16);
    set_x(42, -101);
    set_x(43, -47);
    set_x(44, -83);
    set_x(45, -65);
    set_x(46, 48);
    set_x(47, 24);
    set_x(48, 115);
    set_x(49, 127);
    set_x(50, -109);
    set_x(51, 30);
    set_x(52, -10);
    set_x(53, -17);
    set_x(54, 98);
    set_x(55, 1);
    set_x(56, 19);
    set_x(57, -125);
    set_x(58, -99);
    set_x(59, -104);
    set_x(60, 41);
    set_x(61, 115);
    set_x(62, 89);
    set_x(63, -103);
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
    set_x(0, -59);
    set_x(1, 37);
    set_x(2, -103);
    set_x(3, -84);
    set_x(4, -92);
    set_x(5, 92);
    set_x(6, 14);
    set_x(7, 28);
    set_x(8, -6);
    set_x(9, 126);
    set_x(10, -103);
    set_x(11, -55);
    set_x(12, 86);
    set_x(13, -21);
    set_x(14, -27);
    set_x(15, -35);
    set_x(16, -97);
    set_x(17, 32);
    set_x(18, 26);
    set_x(19, 59);
    set_x(20, -29);
    set_x(21, 44);
    set_x(22, -82);
    set_x(23, -81);
    set_x(24, -74);
    set_x(25, -53);
    set_x(26, 115);
    set_x(27, -126);
    set_x(28, -122);
    set_x(29, -109);
    set_x(30, 102);
    set_x(31, 116);
    set_x(32, -91);
    set_x(33, -24);
    set_x(34, -79);
    set_x(35, -102);
    set_x(36, 123);
    set_x(37, -78);
    set_x(38, -26);
    set_x(39, 38);
    set_x(40, -68);
    set_x(41, -89);
    set_x(42, -35);
    set_x(43, -100);
    set_x(44, 92);
    set_x(45, -69);
    set_x(46, 61);
    set_x(47, 22);
    set_x(48, -109);
    set_x(49, -118);
    set_x(50, -6);
    set_x(51, -120);
    set_x(52, -21);
    set_x(53, -52);
    set_x(54, 94);
    set_x(55, -116);
    set_x(56, -125);
    set_x(57, 100);
    set_x(58, -75);
    set_x(59, 41);
    set_x(60, 31);
    set_x(61, -17);
    set_x(62, 40);
    set_x(63, -11);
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
    set_x(0, 63);
    set_x(1, -28);
    set_x(2, 13);
    set_x(3, 1);
    set_x(4, -76);
    set_x(5, 103);
    set_x(6, 45);
    set_x(7, -120);
    set_x(8, 87);
    set_x(9, -64);
    set_x(10, -43);
    set_x(11, -17);
    set_x(12, -68);
    set_x(13, -113);
    set_x(14, 76);
    set_x(15, -108);
    set_x(16, -127);
    set_x(17, -35);
    set_x(18, -125);
    set_x(19, -71);
    set_x(20, -30);
    set_x(21, -86);
    set_x(22, -14);
    set_x(23, 76);
    set_x(24, 14);
    set_x(25, 81);
    set_x(26, 30);
    set_x(27, 17);
    set_x(28, 58);
    set_x(29, -9);
    set_x(30, -9);
    set_x(31, 126);
    set_x(32, 75);
    set_x(33, -56);
    set_x(34, 107);
    set_x(35, -86);
    set_x(36, -22);
    set_x(37, -54);
    set_x(38, 2);
    set_x(39, -114);
    set_x(40, -99);
    set_x(41, 8);
    set_x(42, -11);
    set_x(43, 102);
    set_x(44, 99);
    set_x(45, -103);
    set_x(46, -80);
    set_x(47, -95);
    set_x(48, 57);
    set_x(49, 115);
    set_x(50, -29);
    set_x(51, 109);
    set_x(52, 111);
    set_x(53, 41);
    set_x(54, -57);
    set_x(55, 40);
    set_x(56, 90);
    set_x(57, 93);
    set_x(58, -20);
    set_x(59, 59);
    set_x(60, 89);
    set_x(61, -40);
    set_x(62, -40);
    set_x(63, 28);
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
    set_x(0, 8);
    set_x(1, -127);
    set_x(2, -34);
    set_x(3, 107);
    set_x(4, -61);
    set_x(5, -82);
    set_x(6, -125);
    set_x(7, 24);
    set_x(8, -22);
    set_x(9, -35);
    set_x(10, -79);
    set_x(11, 79);
    set_x(12, -95);
    set_x(13, -34);
    set_x(14, 63);
    set_x(15, 48);
    set_x(16, -117);
    set_x(17, -17);
    set_x(18, 118);
    set_x(19, 105);
    set_x(20, -24);
    set_x(21, 43);
    set_x(22, 21);
    set_x(23, -91);
    set_x(24, -77);
    set_x(25, -77);
    set_x(26, -68);
    set_x(27, -52);
    set_x(28, -18);
    set_x(29, -66);
    set_x(30, -38);
    set_x(31, -13);
    set_x(32, -81);
    set_x(33, 28);
    set_x(34, -68);
    set_x(35, -21);
    set_x(36, 58);
    set_x(37, -71);
    set_x(38, 75);
    set_x(39, -83);
    set_x(40, -10);
    set_x(41, 88);
    set_x(42, -43);
    set_x(43, 121);
    set_x(44, -26);
    set_x(45, 16);
    set_x(46, 106);
    set_x(47, 7);
    set_x(48, -89);
    set_x(49, 7);
    set_x(50, -25);
    set_x(51, 101);
    set_x(52, -59);
    set_x(53, -103);
    set_x(54, -46);
    set_x(55, -55);
    set_x(56, -101);
    set_x(57, 68);
    set_x(58, 82);
    set_x(59, 56);
    set_x(60, -117);
    set_x(61, 18);
    set_x(62, -57);
    set_x(63, -71);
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
    set_x(0, 114);
    set_x(1, 47);
    set_x(2, -121);
    set_x(3, -27);
    set_x(4, -44);
    set_x(5, 55);
    set_x(6, 111);
    set_x(7, 60);
    set_x(8, -96);
    set_x(9, -79);
    set_x(10, -110);
    set_x(11, 15);
    set_x(12, -22);
    set_x(13, 36);
    set_x(14, 93);
    set_x(15, -37);
    set_x(16, -72);
    set_x(17, -66);
    set_x(18, -53);
    set_x(19, 124);
    set_x(20, -41);
    set_x(21, 38);
    set_x(22, -58);
    set_x(23, 68);
    set_x(24, 38);
    set_x(25, 41);
    set_x(26, -3);
    set_x(27, 127);
    set_x(28, -2);
    set_x(29, 24);
    set_x(30, -113);
    set_x(31, -125);
    set_x(32, 113);
    set_x(33, 21);
    set_x(34, -71);
    set_x(35, 77);
    set_x(36, -120);
    set_x(37, -33);
    set_x(38, 108);
    set_x(39, -118);
    set_x(40, -22);
    set_x(41, -63);
    set_x(42, -115);
    set_x(43, -122);
    set_x(44, -122);
    set_x(45, 10);
    set_x(46, -108);
    set_x(47, 10);
    set_x(48, -58);
    set_x(49, -68);
    set_x(50, 2);
    set_x(51, -42);
    set_x(52, -70);
    set_x(53, 81);
    set_x(54, 125);
    set_x(55, 2);
    set_x(56, 56);
    set_x(57, 26);
    set_x(58, -71);
    set_x(59, -49);
    set_x(60, -59);
    set_x(61, -13);
    set_x(62, 54);
    set_x(63, -55);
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
    set_x(0, 91);
    set_x(1, -79);
    set_x(2, -56);
    set_x(3, 24);
    set_x(4, 127);
    set_x(5, 98);
    set_x(6, 56);
    set_x(7, -27);
    set_x(8, -25);
    set_x(9, -6);
    set_x(10, -122);
    set_x(11, -87);
    set_x(12, 86);
    set_x(13, -99);
    set_x(14, 3);
    set_x(15, 107);
    set_x(16, -2);
    set_x(17, -88);
    set_x(18, -121);
    set_x(19, -126);
    set_x(20, -125);
    set_x(21, 104);
    set_x(22, 67);
    set_x(23, 100);
    set_x(24, -1);
    set_x(25, -116);
    set_x(26, -42);
    set_x(27, -47);
    set_x(28, 35);
    set_x(29, -51);
    set_x(30, -96);
    set_x(31, -103);
    set_x(32, 110);
    set_x(33, -84);
    set_x(34, 70);
    set_x(35, -86);
    set_x(36, -85);
    set_x(37, -116);
    set_x(38, -80);
    set_x(39, 96);
    set_x(40, 93);
    set_x(41, 4);
    set_x(42, -51);
    set_x(43, 62);
    set_x(44, -14);
    set_x(45, -102);
    set_x(46, -91);
    set_x(47, 57);
    set_x(48, 82);
    set_x(49, -71);
    set_x(50, -48);
    set_x(51, 14);
    set_x(52, -52);
    set_x(53, 67);
    set_x(54, 35);
    set_x(55, -62);
    set_x(56, -61);
    set_x(57, 49);
    set_x(58, 122);
    set_x(59, 38);
    set_x(60, 17);
    set_x(61, -121);
    set_x(62, -79);
    set_x(63, -10);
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
    set_x(0, 7);
    set_x(1, 110);
    set_x(2, 9);
    set_x(3, -18);
    set_x(4, 54);
    set_x(5, -55);
    set_x(6, 90);
    set_x(7, 63);
    set_x(8, -124);
    set_x(9, -91);
    set_x(10, -125);
    set_x(11, -37);
    set_x(12, 38);
    set_x(13, 106);
    set_x(14, 121);
    set_x(15, -76);
    set_x(16, -59);
    set_x(17, -101);
    set_x(18, -70);
    set_x(19, 46);
    set_x(20, 53);
    set_x(21, -59);
    set_x(22, -44);
    set_x(23, -78);
    set_x(24, 113);
    set_x(25, -33);
    set_x(26, -69);
    set_x(27, 3);
    set_x(28, -23);
    set_x(29, -31);
    set_x(30, -95);
    set_x(31, -48);
    set_x(32, -86);
    set_x(33, 80);
    set_x(34, -79);
    set_x(35, -106);
    set_x(36, -43);
    set_x(37, -24);
    set_x(38, -22);
    set_x(39, 61);
    set_x(40, 43);
    set_x(41, -19);
    set_x(42, -1);
    set_x(43, 66);
    set_x(44, 63);
    set_x(45, -17);
    set_x(46, 10);
    set_x(47, -59);
    set_x(48, -28);
    set_x(49, -108);
    set_x(50, 40);
    set_x(51, 8);
    set_x(52, -44);
    set_x(53, -42);
    set_x(54, 55);
    set_x(55, 114);
    set_x(56, -62);
    set_x(57, 39);
    set_x(58, 90);
    set_x(59, 11);
    set_x(60, 24);
    set_x(61, -17);
    set_x(62, 117);
    set_x(63, -28);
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
    set_x(0, 63);
    set_x(1, -123);
    set_x(2, 76);
    set_x(3, 96);
    set_x(4, -27);
    set_x(5, 105);
    set_x(6, 109);
    set_x(7, 51);
    set_x(8, 84);
    set_x(9, -85);
    set_x(10, 81);
    set_x(11, -101);
    set_x(12, 123);
    set_x(13, 67);
    set_x(14, 108);
    set_x(15, 35);
    set_x(16, -22);
    set_x(17, 4);
    set_x(18, 49);
    set_x(19, 119);
    set_x(20, 125);
    set_x(21, -96);
    set_x(22, -1);
    set_x(23, 11);
    set_x(24, -123);
    set_x(25, -39);
    set_x(26, -101);
    set_x(27, 103);
    set_x(28, 85);
    set_x(29, -50);
    set_x(30, 109);
    set_x(31, 62);
    set_x(32, -29);
    set_x(33, -39);
    set_x(34, -45);
    set_x(35, 92);
    set_x(36, -104);
    set_x(37, 56);
    set_x(38, -92);
    set_x(39, -10);
    set_x(40, 106);
    set_x(41, -25);
    set_x(42, -79);
    set_x(43, 32);
    set_x(44, 110);
    set_x(45, 103);
    set_x(46, 67);
    set_x(47, 3);
    set_x(48, -36);
    set_x(49, -66);
    set_x(50, 77);
    set_x(51, 99);
    set_x(52, -115);
    set_x(53, 34);
    set_x(54, -27);
    set_x(55, 37);
    set_x(56, -41);
    set_x(57, -19);
    set_x(58, -122);
    set_x(59, 112);
    set_x(60, -13);
    set_x(61, 42);
    set_x(62, -86);
    set_x(63, -125);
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
    set_x(0, 38);
    set_x(1, -86);
    set_x(2, 95);
    set_x(3, 32);
    set_x(4, 9);
    set_x(5, -69);
    set_x(6, -27);
    set_x(7, -110);
    set_x(8, 93);
    set_x(9, 26);
    set_x(10, -85);
    set_x(11, 122);
    set_x(12, -41);
    set_x(13, 87);
    set_x(14, 5);
    set_x(15, -82);
    set_x(16, -26);
    set_x(17, 56);
    set_x(18, 73);
    set_x(19, 18);
    set_x(20, 3);
    set_x(21, 77);
    set_x(22, 92);
    set_x(23, 67);
    set_x(24, 44);
    set_x(25, -62);
    set_x(26, 51);
    set_x(27, -20);
    set_x(28, -104);
    set_x(29, 72);
    set_x(30, -81);
    set_x(31, -27);
    set_x(32, -2);
    set_x(33, -98);
    set_x(34, 44);
    set_x(35, -78);
    set_x(36, 121);
    set_x(37, -81);
    set_x(38, 27);
    set_x(39, 53);
    set_x(40, 84);
    set_x(41, 119);
    set_x(42, -122);
    set_x(43, 97);
    set_x(44, -67);
    set_x(45, -97);
    set_x(46, 63);
    set_x(47, -65);
    set_x(48, -27);
    set_x(49, -86);
    set_x(50, -65);
    set_x(51, -75);
    set_x(52, -96);
    set_x(53, 2);
    set_x(54, 104);
    set_x(55, 28);
    set_x(56, -64);
    set_x(57, -84);
    set_x(58, 43);
    set_x(59, -78);
    set_x(60, -68);
    set_x(61, 43);
    set_x(62, 66);
    set_x(63, 0);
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
    set_x(0, 110);
    set_x(1, -98);
    set_x(2, -41);
    set_x(3, -93);
    set_x(4, -94);
    set_x(5, -109);
    set_x(6, 126);
    set_x(7, -98);
    set_x(8, -128);
    set_x(9, -83);
    set_x(10, 78);
    set_x(11, -77);
    set_x(12, -84);
    set_x(13, -18);
    set_x(14, -79);
    set_x(15, 44);
    set_x(16, 47);
    set_x(17, -48);
    set_x(18, 69);
    set_x(19, 12);
    set_x(20, -105);
    set_x(21, 43);
    set_x(22, -121);
    set_x(23, -51);
    set_x(24, 115);
    set_x(25, -12);
    set_x(26, 3);
    set_x(27, -66);
    set_x(28, -5);
    set_x(29, -71);
    set_x(30, -77);
    set_x(31, 77);
    set_x(32, 36);
    set_x(33, 55);
    set_x(34, -37);
    set_x(35, -36);
    set_x(36, 43);
    set_x(37, -121);
    set_x(38, -58);
    set_x(39, 89);
    set_x(40, 26);
    set_x(41, -60);
    set_x(42, -3);
    set_x(43, -120);
    set_x(44, -91);
    set_x(45, 92);
    set_x(46, -42);
    set_x(47, -42);
    set_x(48, -115);
    set_x(49, -1);
    set_x(50, 35);
    set_x(51, 74);
    set_x(52, 2);
    set_x(53, 105);
    set_x(54, -100);
    set_x(55, 51);
    set_x(56, 23);
    set_x(57, -63);
    set_x(58, -112);
    set_x(59, 87);
    set_x(60, 17);
    set_x(61, 21);
    set_x(62, 87);
    set_x(63, -124);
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
    set_x(0, 68);
    set_x(1, -10);
    set_x(2, 90);
    set_x(3, 13);
    set_x(4, -37);
    set_x(5, -37);
    set_x(6, -108);
    set_x(7, -121);
    set_x(8, -32);
    set_x(9, -39);
    set_x(10, 28);
    set_x(11, 26);
    set_x(12, -23);
    set_x(13, -85);
    set_x(14, -86);
    set_x(15, -121);
    set_x(16, 37);
    set_x(17, -110);
    set_x(18, -78);
    set_x(19, 103);
    set_x(20, -10);
    set_x(21, 90);
    set_x(22, -76);
    set_x(23, 86);
    set_x(24, -21);
    set_x(25, 109);
    set_x(26, 42);
    set_x(27, 39);
    set_x(28, 97);
    set_x(29, -115);
    set_x(30, 73);
    set_x(31, 85);
    set_x(32, -13);
    set_x(33, 11);
    set_x(34, -125);
    set_x(35, -106);
    set_x(36, 28);
    set_x(37, 6);
    set_x(38, 25);
    set_x(39, 90);
    set_x(40, -39);
    set_x(41, -85);
    set_x(42, -27);
    set_x(43, -112);
    set_x(44, -14);
    set_x(45, -54);
    set_x(46, 67);
    set_x(47, -75);
    set_x(48, -19);
    set_x(49, 76);
    set_x(50, -50);
    set_x(51, 95);
    set_x(52, -7);
    set_x(53, 65);
    set_x(54, 13);
    set_x(55, -108);
    set_x(56, -1);
    set_x(57, -119);
    set_x(58, 87);
    set_x(59, -74);
    set_x(60, -24);
    set_x(61, -29);
    set_x(62, -51);
    set_x(63, -71);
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
    set_x(0, 101);
    set_x(1, -4);
    set_x(2, -23);
    set_x(3, 103);
    set_x(4, -57);
    set_x(5, 2);
    set_x(6, 126);
    set_x(7, 71);
    set_x(8, -56);
    set_x(9, -76);
    set_x(10, 37);
    set_x(11, 29);
    set_x(12, 20);
    set_x(13, -70);
    set_x(14, 43);
    set_x(15, 41);
    set_x(16, -59);
    set_x(17, -71);
    set_x(18, 114);
    set_x(19, -50);
    set_x(20, 84);
    set_x(21, -96);
    set_x(22, -45);
    set_x(23, -92);
    set_x(24, 125);
    set_x(25, -66);
    set_x(26, 57);
    set_x(27, -11);
    set_x(28, 127);
    set_x(29, 49);
    set_x(30, -30);
    set_x(31, -83);
    set_x(32, -9);
    set_x(33, 86);
    set_x(34, -53);
    set_x(35, 40);
    set_x(36, -116);
    set_x(37, -63);
    set_x(38, 15);
    set_x(39, -37);
    set_x(40, -127);
    set_x(41, -97);
    set_x(42, -127);
    set_x(43, 68);
    set_x(44, 73);
    set_x(45, 110);
    set_x(46, -70);
    set_x(47, 17);
    set_x(48, 114);
    set_x(49, -67);
    set_x(50, 44);
    set_x(51, -107);
    set_x(52, 104);
    set_x(53, 125);
    set_x(54, -100);
    set_x(55, 78);
    set_x(56, 26);
    set_x(57, -35);
    set_x(58, -26);
    set_x(59, -3);
    set_x(60, 32);
    set_x(61, 58);
    set_x(62, -107);
    set_x(63, 4);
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
    set_x(0, -99);
    set_x(1, -23);
    set_x(2, 120);
    set_x(3, 58);
    set_x(4, -66);
    set_x(5, -51);
    set_x(6, 100);
    set_x(7, 68);
    set_x(8, -68);
    set_x(9, -14);
    set_x(10, -106);
    set_x(11, -82);
    set_x(12, -6);
    set_x(13, -64);
    set_x(14, 21);
    set_x(15, 37);
    set_x(16, -78);
    set_x(17, -97);
    set_x(18, -10);
    set_x(19, -45);
    set_x(20, -125);
    set_x(21, -6);
    set_x(22, -50);
    set_x(23, -74);
    set_x(24, 23);
    set_x(25, 35);
    set_x(26, -54);
    set_x(27, 53);
    set_x(28, -99);
    set_x(29, 61);
    set_x(30, 52);
    set_x(31, -72);
    set_x(32, 34);
    set_x(33, 123);
    set_x(34, 49);
    set_x(35, -125);
    set_x(36, 100);
    set_x(37, -38);
    set_x(38, 95);
    set_x(39, -70);
    set_x(40, -124);
    set_x(41, 27);
    set_x(42, -6);
    set_x(43, -78);
    set_x(44, 37);
    set_x(45, 39);
    set_x(46, 37);
    set_x(47, -22);
    set_x(48, 37);
    set_x(49, -105);
    set_x(50, -70);
    set_x(51, 126);
    set_x(52, -101);
    set_x(53, 93);
    set_x(54, -34);
    set_x(55, -117);
    set_x(56, 0);
    set_x(57, -18);
    set_x(58, -119);
    set_x(59, 27);
    set_x(60, 98);
    set_x(61, -45);
    set_x(62, -115);
    set_x(63, -5);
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
    set_x(0, 103);
    set_x(1, -126);
    set_x(2, -68);
    set_x(3, -55);
    set_x(4, -52);
    set_x(5, 23);
    set_x(6, 63);
    set_x(7, 3);
    set_x(8, -89);
    set_x(9, 99);
    set_x(10, -123);
    set_x(11, 76);
    set_x(12, -58);
    set_x(13, 120);
    set_x(14, 5);
    set_x(15, -109);
    set_x(16, -91);
    set_x(17, -115);
    set_x(18, -56);
    set_x(19, 66);
    set_x(20, 39);
    set_x(21, -74);
    set_x(22, -121);
    set_x(23, 18);
    set_x(24, -44);
    set_x(25, 22);
    set_x(26, 55);
    set_x(27, 31);
    set_x(28, 20);
    set_x(29, -106);
    set_x(30, 76);
    set_x(31, -75);
    set_x(32, -61);
    set_x(33, -78);
    set_x(34, 110);
    set_x(35, 91);
    set_x(36, 81);
    set_x(37, 5);
    set_x(38, 12);
    set_x(39, 61);
    set_x(40, 89);
    set_x(41, -58);
    set_x(42, -94);
    set_x(43, 82);
    set_x(44, -61);
    set_x(45, -127);
    set_x(46, 38);
    set_x(47, 112);
    set_x(48, -40);
    set_x(49, 39);
    set_x(50, 119);
    set_x(51, 87);
    set_x(52, 120);
    set_x(53, -75);
    set_x(54, 114);
    set_x(55, 31);
    set_x(56, -58);
    set_x(57, -118);
    set_x(58, -35);
    set_x(59, -113);
    set_x(60, -47);
    set_x(61, -34);
    set_x(62, 35);
    set_x(63, 51);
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
    set_x(0, -25);
    set_x(1, -74);
    set_x(2, -101);
    set_x(3, 59);
    set_x(4, -18);
    set_x(5, 21);
    set_x(6, 118);
    set_x(7, -119);
    set_x(8, 91);
    set_x(9, -120);
    set_x(10, 114);
    set_x(11, -46);
    set_x(12, 29);
    set_x(13, -26);
    set_x(14, 86);
    set_x(15, -74);
    set_x(16, 105);
    set_x(17, -125);
    set_x(18, 126);
    set_x(19, 8);
    set_x(20, 98);
    set_x(21, 66);
    set_x(22, 52);
    set_x(23, -123);
    set_x(24, 36);
    set_x(25, -43);
    set_x(26, -39);
    set_x(27, -115);
    set_x(28, 89);
    set_x(29, -64);
    set_x(30, 73);
    set_x(31, -10);
    set_x(32, 46);
    set_x(33, -80);
    set_x(34, 38);
    set_x(35, 58);
    set_x(36, -109);
    set_x(37, -121);
    set_x(38, -3);
    set_x(39, -57);
    set_x(40, 27);
    set_x(41, -55);
    set_x(42, -47);
    set_x(43, 35);
    set_x(44, 2);
    set_x(45, 74);
    set_x(46, -86);
    set_x(47, -57);
    set_x(48, -4);
    set_x(49, -29);
    set_x(50, -122);
    set_x(51, 8);
    set_x(52, 127);
    set_x(53, 63);
    set_x(54, -110);
    set_x(55, -8);
    set_x(56, -33);
    set_x(57, 123);
    set_x(58, 31);
    set_x(59, -103);
    set_x(60, 105);
    set_x(61, 83);
    set_x(62, 45);
    set_x(63, -47);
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
    set_x(0, 79);
    set_x(1, 123);
    set_x(2, -1);
    set_x(3, -35);
    set_x(4, 21);
    set_x(5, 72);
    set_x(6, 78);
    set_x(7, -36);
    set_x(8, 91);
    set_x(9, -28);
    set_x(10, 74);
    set_x(11, 23);
    set_x(12, 14);
    set_x(13, -110);
    set_x(14, -6);
    set_x(15, -60);
    set_x(16, 89);
    set_x(17, 24);
    set_x(18, -55);
    set_x(19, 8);
    set_x(20, 56);
    set_x(21, -7);
    set_x(22, 12);
    set_x(23, -128);
    set_x(24, -89);
    set_x(25, -70);
    set_x(26, 52);
    set_x(27, -128);
    set_x(28, -97);
    set_x(29, 80);
    set_x(30, 50);
    set_x(31, 61);
    set_x(32, 28);
    set_x(33, 90);
    set_x(34, -108);
    set_x(35, -41);
    set_x(36, -29);
    set_x(37, 115);
    set_x(38, -32);
    set_x(39, -99);
    set_x(40, 82);
    set_x(41, 38);
    set_x(42, 64);
    set_x(43, -113);
    set_x(44, -92);
    set_x(45, -111);
    set_x(46, -126);
    set_x(47, -27);
    set_x(48, 69);
    set_x(49, -14);
    set_x(50, -128);
    set_x(51, -67);
    set_x(52, -31);
    set_x(53, 17);
    set_x(54, -125);
    set_x(55, 22);
    set_x(56, -79);
    set_x(57, 71);
    set_x(58, 19);
    set_x(59, 104);
    set_x(60, 22);
    set_x(61, -109);
    set_x(62, 87);
    set_x(63, -5);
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
