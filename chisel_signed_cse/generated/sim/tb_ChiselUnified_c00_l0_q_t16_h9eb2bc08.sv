`timescale 1ns/1ps
module tb_ChiselUnified_c00_l0_q_t16_h9eb2bc08;
  localparam int XW = 8;
  localparam int ACCW = 32;
  localparam int N = 64;
  localparam int M = 16;
  logic signed [N*XW-1:0] i_x_flat;
  logic signed [M*ACCW-1:0] y_direct;
  logic signed [M*ACCW-1:0] y_pair;
  logic signed [M*ACCW-1:0] y_cse;

  ChiselDirect_c00_l0_q_t16_h9eb2bc08 u_direct (
      .i_x_flat(i_x_flat),
      .o_y_flat(y_direct)
  );
  ChiselCopyNeg_c00_l0_q_t16_h9eb2bc08 u_pair (
      .i_x_flat(i_x_flat),
      .o_y_flat(y_pair)
  );
  ChiselSignedCSE_c00_l0_q_t16_h9eb2bc08 u_cse (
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
            0: expected_y = -32'sd381;
            1: expected_y = -32'sd1397;
            2: expected_y = -32'sd127;
            3: expected_y = -32'sd1143;
            4: expected_y = -32'sd889;
            5: expected_y = -32'sd508;
            6: expected_y = 32'sd1143;
            7: expected_y = 32'sd635;
            8: expected_y = 32'sd127;
            9: expected_y = 32'sd254;
            10: expected_y = -32'sd1143;
            11: expected_y = -32'sd1651;
            12: expected_y = -32'sd127;
            13: expected_y = 32'sd254;
            14: expected_y = -32'sd1651;
            15: expected_y = 32'sd381;
            default: expected_y = '0;
          endcase
        end
        2: begin
          case (row)
            0: expected_y = 32'sd384;
            1: expected_y = 32'sd1408;
            2: expected_y = 32'sd128;
            3: expected_y = 32'sd1152;
            4: expected_y = 32'sd896;
            5: expected_y = 32'sd512;
            6: expected_y = -32'sd1152;
            7: expected_y = -32'sd640;
            8: expected_y = -32'sd128;
            9: expected_y = -32'sd256;
            10: expected_y = 32'sd1152;
            11: expected_y = 32'sd1664;
            12: expected_y = 32'sd128;
            13: expected_y = -32'sd256;
            14: expected_y = 32'sd1664;
            15: expected_y = -32'sd384;
            default: expected_y = '0;
          endcase
        end
        3: begin
          case (row)
            0: expected_y = -32'sd381;
            1: expected_y = -32'sd1142;
            2: expected_y = 32'sd1403;
            3: expected_y = -32'sd378;
            4: expected_y = 32'sd1406;
            5: expected_y = -32'sd1528;
            6: expected_y = -32'sd132;
            7: expected_y = 32'sd125;
            8: expected_y = -32'sd128;
            9: expected_y = -32'sd511;
            10: expected_y = -32'sd633;
            11: expected_y = 32'sd389;
            12: expected_y = -32'sd637;
            13: expected_y = -32'sd1;
            14: expected_y = -32'sd376;
            15: expected_y = 32'sd381;
            default: expected_y = '0;
          endcase
        end
        4: begin
          case (row)
            0: expected_y = -32'sd78;
            1: expected_y = 32'sd78;
            2: expected_y = -32'sd128;
            3: expected_y = 32'sd59;
            4: expected_y = -32'sd47;
            5: expected_y = 32'sd109;
            6: expected_y = -32'sd78;
            7: expected_y = 32'sd78;
            8: expected_y = 32'sd19;
            9: expected_y = 32'sd78;
            10: expected_y = 32'sd159;
            11: expected_y = -32'sd128;
            12: expected_y = -32'sd19;
            13: expected_y = -32'sd28;
            14: expected_y = 32'sd59;
            15: expected_y = 32'sd0;
            default: expected_y = '0;
          endcase
        end
        5: begin
          case (row)
            0: expected_y = -32'sd371;
            1: expected_y = -32'sd1128;
            2: expected_y = -32'sd269;
            3: expected_y = -32'sd28;
            4: expected_y = 32'sd510;
            5: expected_y = -32'sd595;
            6: expected_y = -32'sd545;
            7: expected_y = 32'sd205;
            8: expected_y = -32'sd37;
            9: expected_y = 32'sd260;
            10: expected_y = 32'sd701;
            11: expected_y = -32'sd190;
            12: expected_y = 32'sd260;
            13: expected_y = -32'sd702;
            14: expected_y = 32'sd796;
            15: expected_y = 32'sd608;
            default: expected_y = '0;
          endcase
        end
        6: begin
          case (row)
            0: expected_y = 32'sd145;
            1: expected_y = 32'sd510;
            2: expected_y = 32'sd166;
            3: expected_y = -32'sd360;
            4: expected_y = -32'sd899;
            5: expected_y = 32'sd570;
            6: expected_y = 32'sd323;
            7: expected_y = 32'sd251;
            8: expected_y = 32'sd96;
            9: expected_y = -32'sd800;
            10: expected_y = -32'sd575;
            11: expected_y = -32'sd568;
            12: expected_y = 32'sd71;
            13: expected_y = -32'sd84;
            14: expected_y = -32'sd236;
            15: expected_y = -32'sd304;
            default: expected_y = '0;
          endcase
        end
        7: begin
          case (row)
            0: expected_y = 32'sd923;
            1: expected_y = -32'sd518;
            2: expected_y = 32'sd1433;
            3: expected_y = -32'sd64;
            4: expected_y = 32'sd287;
            5: expected_y = 32'sd210;
            6: expected_y = 32'sd442;
            7: expected_y = -32'sd104;
            8: expected_y = 32'sd86;
            9: expected_y = -32'sd892;
            10: expected_y = 32'sd821;
            11: expected_y = -32'sd1039;
            12: expected_y = -32'sd77;
            13: expected_y = -32'sd520;
            14: expected_y = -32'sd379;
            15: expected_y = -32'sd270;
            default: expected_y = '0;
          endcase
        end
        8: begin
          case (row)
            0: expected_y = -32'sd650;
            1: expected_y = -32'sd428;
            2: expected_y = -32'sd787;
            3: expected_y = -32'sd265;
            4: expected_y = -32'sd301;
            5: expected_y = -32'sd824;
            6: expected_y = -32'sd602;
            7: expected_y = 32'sd126;
            8: expected_y = 32'sd237;
            9: expected_y = 32'sd802;
            10: expected_y = -32'sd28;
            11: expected_y = -32'sd385;
            12: expected_y = 32'sd823;
            13: expected_y = 32'sd84;
            14: expected_y = 32'sd370;
            15: expected_y = 32'sd334;
            default: expected_y = '0;
          endcase
        end
        9: begin
          case (row)
            0: expected_y = 32'sd206;
            1: expected_y = 32'sd353;
            2: expected_y = -32'sd51;
            3: expected_y = 32'sd717;
            4: expected_y = 32'sd480;
            5: expected_y = 32'sd232;
            6: expected_y = 32'sd29;
            7: expected_y = 32'sd5;
            8: expected_y = 32'sd234;
            9: expected_y = 32'sd406;
            10: expected_y = -32'sd122;
            11: expected_y = 32'sd180;
            12: expected_y = -32'sd45;
            13: expected_y = -32'sd6;
            14: expected_y = -32'sd18;
            15: expected_y = -32'sd476;
            default: expected_y = '0;
          endcase
        end
        10: begin
          case (row)
            0: expected_y = -32'sd1071;
            1: expected_y = -32'sd529;
            2: expected_y = -32'sd44;
            3: expected_y = -32'sd815;
            4: expected_y = 32'sd297;
            5: expected_y = -32'sd782;
            6: expected_y = -32'sd64;
            7: expected_y = -32'sd331;
            8: expected_y = 32'sd347;
            9: expected_y = -32'sd533;
            10: expected_y = 32'sd347;
            11: expected_y = -32'sd61;
            12: expected_y = 32'sd65;
            13: expected_y = 32'sd307;
            14: expected_y = -32'sd739;
            15: expected_y = -32'sd74;
            default: expected_y = '0;
          endcase
        end
        11: begin
          case (row)
            0: expected_y = 32'sd38;
            1: expected_y = 32'sd53;
            2: expected_y = -32'sd29;
            3: expected_y = -32'sd180;
            4: expected_y = 32'sd176;
            5: expected_y = -32'sd256;
            6: expected_y = -32'sd244;
            7: expected_y = 32'sd18;
            8: expected_y = -32'sd303;
            9: expected_y = -32'sd205;
            10: expected_y = -32'sd120;
            11: expected_y = -32'sd334;
            12: expected_y = -32'sd1;
            13: expected_y = -32'sd725;
            14: expected_y = -32'sd109;
            15: expected_y = -32'sd10;
            default: expected_y = '0;
          endcase
        end
        12: begin
          case (row)
            0: expected_y = -32'sd47;
            1: expected_y = -32'sd2;
            2: expected_y = -32'sd548;
            3: expected_y = -32'sd73;
            4: expected_y = -32'sd99;
            5: expected_y = 32'sd174;
            6: expected_y = -32'sd271;
            7: expected_y = 32'sd77;
            8: expected_y = -32'sd110;
            9: expected_y = 32'sd348;
            10: expected_y = -32'sd564;
            11: expected_y = 32'sd89;
            12: expected_y = -32'sd128;
            13: expected_y = 32'sd534;
            14: expected_y = 32'sd410;
            15: expected_y = -32'sd275;
            default: expected_y = '0;
          endcase
        end
        13: begin
          case (row)
            0: expected_y = 32'sd151;
            1: expected_y = -32'sd174;
            2: expected_y = 32'sd1077;
            3: expected_y = -32'sd389;
            4: expected_y = 32'sd273;
            5: expected_y = -32'sd151;
            6: expected_y = 32'sd95;
            7: expected_y = 32'sd1021;
            8: expected_y = 32'sd638;
            9: expected_y = -32'sd305;
            10: expected_y = -32'sd94;
            11: expected_y = -32'sd1107;
            12: expected_y = 32'sd475;
            13: expected_y = 32'sd552;
            14: expected_y = -32'sd83;
            15: expected_y = -32'sd742;
            default: expected_y = '0;
          endcase
        end
        14: begin
          case (row)
            0: expected_y = 32'sd103;
            1: expected_y = -32'sd73;
            2: expected_y = -32'sd466;
            3: expected_y = -32'sd242;
            4: expected_y = -32'sd900;
            5: expected_y = -32'sd489;
            6: expected_y = -32'sd612;
            7: expected_y = -32'sd18;
            8: expected_y = -32'sd73;
            9: expected_y = -32'sd865;
            10: expected_y = 32'sd169;
            11: expected_y = 32'sd255;
            12: expected_y = 32'sd787;
            13: expected_y = 32'sd599;
            14: expected_y = 32'sd30;
            15: expected_y = -32'sd336;
            default: expected_y = '0;
          endcase
        end
        15: begin
          case (row)
            0: expected_y = -32'sd533;
            1: expected_y = 32'sd726;
            2: expected_y = 32'sd786;
            3: expected_y = -32'sd353;
            4: expected_y = -32'sd264;
            5: expected_y = 32'sd326;
            6: expected_y = 32'sd164;
            7: expected_y = 32'sd162;
            8: expected_y = -32'sd670;
            9: expected_y = 32'sd190;
            10: expected_y = -32'sd336;
            11: expected_y = -32'sd493;
            12: expected_y = 32'sd82;
            13: expected_y = 32'sd172;
            14: expected_y = 32'sd19;
            15: expected_y = 32'sd353;
            default: expected_y = '0;
          endcase
        end
        16: begin
          case (row)
            0: expected_y = 32'sd81;
            1: expected_y = -32'sd284;
            2: expected_y = 32'sd286;
            3: expected_y = -32'sd41;
            4: expected_y = 32'sd438;
            5: expected_y = 32'sd152;
            6: expected_y = 32'sd219;
            7: expected_y = 32'sd179;
            8: expected_y = -32'sd744;
            9: expected_y = 32'sd25;
            10: expected_y = 32'sd132;
            11: expected_y = 32'sd32;
            12: expected_y = 32'sd409;
            13: expected_y = 32'sd49;
            14: expected_y = -32'sd23;
            15: expected_y = -32'sd476;
            default: expected_y = '0;
          endcase
        end
        17: begin
          case (row)
            0: expected_y = 32'sd184;
            1: expected_y = -32'sd241;
            2: expected_y = 32'sd70;
            3: expected_y = 32'sd43;
            4: expected_y = -32'sd699;
            5: expected_y = -32'sd148;
            6: expected_y = -32'sd235;
            7: expected_y = 32'sd158;
            8: expected_y = 32'sd52;
            9: expected_y = -32'sd305;
            10: expected_y = -32'sd521;
            11: expected_y = 32'sd444;
            12: expected_y = 32'sd506;
            13: expected_y = 32'sd27;
            14: expected_y = 32'sd343;
            15: expected_y = 32'sd53;
            default: expected_y = '0;
          endcase
        end
        18: begin
          case (row)
            0: expected_y = 32'sd115;
            1: expected_y = -32'sd334;
            2: expected_y = 32'sd363;
            3: expected_y = 32'sd455;
            4: expected_y = 32'sd588;
            5: expected_y = -32'sd203;
            6: expected_y = -32'sd538;
            7: expected_y = -32'sd241;
            8: expected_y = -32'sd29;
            9: expected_y = 32'sd539;
            10: expected_y = 32'sd384;
            11: expected_y = -32'sd366;
            12: expected_y = 32'sd911;
            13: expected_y = 32'sd152;
            14: expected_y = 32'sd52;
            15: expected_y = 32'sd362;
            default: expected_y = '0;
          endcase
        end
        19: begin
          case (row)
            0: expected_y = -32'sd116;
            1: expected_y = 32'sd268;
            2: expected_y = -32'sd1103;
            3: expected_y = 32'sd140;
            4: expected_y = 32'sd115;
            5: expected_y = -32'sd455;
            6: expected_y = -32'sd898;
            7: expected_y = 32'sd382;
            8: expected_y = 32'sd242;
            9: expected_y = -32'sd323;
            10: expected_y = 32'sd374;
            11: expected_y = 32'sd74;
            12: expected_y = 32'sd295;
            13: expected_y = 32'sd11;
            14: expected_y = 32'sd692;
            15: expected_y = -32'sd583;
            default: expected_y = '0;
          endcase
        end
        20: begin
          case (row)
            0: expected_y = 32'sd586;
            1: expected_y = -32'sd479;
            2: expected_y = -32'sd102;
            3: expected_y = -32'sd133;
            4: expected_y = 32'sd817;
            5: expected_y = 32'sd408;
            6: expected_y = -32'sd122;
            7: expected_y = 32'sd616;
            8: expected_y = -32'sd747;
            9: expected_y = -32'sd123;
            10: expected_y = 32'sd413;
            11: expected_y = 32'sd286;
            12: expected_y = -32'sd67;
            13: expected_y = 32'sd801;
            14: expected_y = -32'sd352;
            15: expected_y = -32'sd763;
            default: expected_y = '0;
          endcase
        end
        21: begin
          case (row)
            0: expected_y = 32'sd301;
            1: expected_y = -32'sd213;
            2: expected_y = 32'sd359;
            3: expected_y = -32'sd160;
            4: expected_y = -32'sd635;
            5: expected_y = -32'sd472;
            6: expected_y = -32'sd538;
            7: expected_y = -32'sd708;
            8: expected_y = 32'sd307;
            9: expected_y = 32'sd30;
            10: expected_y = -32'sd153;
            11: expected_y = 32'sd1126;
            12: expected_y = -32'sd904;
            13: expected_y = -32'sd453;
            14: expected_y = -32'sd594;
            15: expected_y = 32'sd416;
            default: expected_y = '0;
          endcase
        end
        22: begin
          case (row)
            0: expected_y = 32'sd6;
            1: expected_y = -32'sd289;
            2: expected_y = 32'sd341;
            3: expected_y = -32'sd3;
            4: expected_y = -32'sd208;
            5: expected_y = -32'sd222;
            6: expected_y = -32'sd950;
            7: expected_y = 32'sd399;
            8: expected_y = 32'sd549;
            9: expected_y = -32'sd366;
            10: expected_y = 32'sd399;
            11: expected_y = -32'sd971;
            12: expected_y = 32'sd459;
            13: expected_y = 32'sd197;
            14: expected_y = 32'sd37;
            15: expected_y = 32'sd113;
            default: expected_y = '0;
          endcase
        end
        23: begin
          case (row)
            0: expected_y = 32'sd534;
            1: expected_y = 32'sd392;
            2: expected_y = 32'sd2;
            3: expected_y = -32'sd782;
            4: expected_y = -32'sd748;
            5: expected_y = -32'sd316;
            6: expected_y = -32'sd90;
            7: expected_y = -32'sd148;
            8: expected_y = 32'sd847;
            9: expected_y = -32'sd49;
            10: expected_y = 32'sd61;
            11: expected_y = 32'sd324;
            12: expected_y = -32'sd158;
            13: expected_y = 32'sd113;
            14: expected_y = 32'sd508;
            15: expected_y = -32'sd64;
            default: expected_y = '0;
          endcase
        end
        24: begin
          case (row)
            0: expected_y = 32'sd509;
            1: expected_y = -32'sd66;
            2: expected_y = 32'sd107;
            3: expected_y = -32'sd461;
            4: expected_y = -32'sd697;
            5: expected_y = -32'sd42;
            6: expected_y = -32'sd709;
            7: expected_y = -32'sd198;
            8: expected_y = 32'sd185;
            9: expected_y = -32'sd190;
            10: expected_y = 32'sd188;
            11: expected_y = 32'sd328;
            12: expected_y = -32'sd26;
            13: expected_y = -32'sd43;
            14: expected_y = -32'sd26;
            15: expected_y = 32'sd134;
            default: expected_y = '0;
          endcase
        end
        25: begin
          case (row)
            0: expected_y = 32'sd361;
            1: expected_y = -32'sd280;
            2: expected_y = -32'sd757;
            3: expected_y = -32'sd209;
            4: expected_y = -32'sd147;
            5: expected_y = -32'sd437;
            6: expected_y = 32'sd769;
            7: expected_y = 32'sd574;
            8: expected_y = -32'sd507;
            9: expected_y = -32'sd134;
            10: expected_y = -32'sd633;
            11: expected_y = 32'sd1421;
            12: expected_y = -32'sd914;
            13: expected_y = 32'sd466;
            14: expected_y = -32'sd633;
            15: expected_y = -32'sd398;
            default: expected_y = '0;
          endcase
        end
        26: begin
          case (row)
            0: expected_y = 32'sd423;
            1: expected_y = -32'sd236;
            2: expected_y = 32'sd714;
            3: expected_y = 32'sd412;
            4: expected_y = 32'sd148;
            5: expected_y = 32'sd97;
            6: expected_y = 32'sd726;
            7: expected_y = -32'sd338;
            8: expected_y = 32'sd200;
            9: expected_y = 32'sd279;
            10: expected_y = -32'sd198;
            11: expected_y = -32'sd534;
            12: expected_y = 32'sd129;
            13: expected_y = -32'sd88;
            14: expected_y = -32'sd625;
            15: expected_y = 32'sd354;
            default: expected_y = '0;
          endcase
        end
        27: begin
          case (row)
            0: expected_y = -32'sd1117;
            1: expected_y = 32'sd41;
            2: expected_y = -32'sd651;
            3: expected_y = 32'sd1067;
            4: expected_y = -32'sd63;
            5: expected_y = -32'sd650;
            6: expected_y = -32'sd926;
            7: expected_y = -32'sd87;
            8: expected_y = 32'sd1125;
            9: expected_y = -32'sd39;
            10: expected_y = 32'sd849;
            11: expected_y = -32'sd462;
            12: expected_y = -32'sd451;
            13: expected_y = -32'sd140;
            14: expected_y = 32'sd785;
            15: expected_y = -32'sd315;
            default: expected_y = '0;
          endcase
        end
        28: begin
          case (row)
            0: expected_y = -32'sd143;
            1: expected_y = 32'sd478;
            2: expected_y = 32'sd1048;
            3: expected_y = 32'sd513;
            4: expected_y = 32'sd70;
            5: expected_y = -32'sd62;
            6: expected_y = -32'sd405;
            7: expected_y = -32'sd3;
            8: expected_y = 32'sd188;
            9: expected_y = 32'sd474;
            10: expected_y = 32'sd932;
            11: expected_y = 32'sd268;
            12: expected_y = 32'sd20;
            13: expected_y = -32'sd699;
            14: expected_y = 32'sd245;
            15: expected_y = 32'sd454;
            default: expected_y = '0;
          endcase
        end
        29: begin
          case (row)
            0: expected_y = -32'sd7;
            1: expected_y = -32'sd255;
            2: expected_y = 32'sd203;
            3: expected_y = -32'sd440;
            4: expected_y = 32'sd199;
            5: expected_y = 32'sd127;
            6: expected_y = -32'sd775;
            7: expected_y = -32'sd883;
            8: expected_y = -32'sd399;
            9: expected_y = -32'sd79;
            10: expected_y = -32'sd120;
            11: expected_y = -32'sd16;
            12: expected_y = 32'sd87;
            13: expected_y = -32'sd84;
            14: expected_y = -32'sd156;
            15: expected_y = 32'sd883;
            default: expected_y = '0;
          endcase
        end
        30: begin
          case (row)
            0: expected_y = 32'sd520;
            1: expected_y = -32'sd57;
            2: expected_y = 32'sd499;
            3: expected_y = 32'sd329;
            4: expected_y = 32'sd6;
            5: expected_y = -32'sd37;
            6: expected_y = 32'sd93;
            7: expected_y = -32'sd190;
            8: expected_y = 32'sd236;
            9: expected_y = -32'sd83;
            10: expected_y = -32'sd636;
            11: expected_y = -32'sd159;
            12: expected_y = 32'sd144;
            13: expected_y = -32'sd1000;
            14: expected_y = -32'sd20;
            15: expected_y = 32'sd437;
            default: expected_y = '0;
          endcase
        end
        31: begin
          case (row)
            0: expected_y = 32'sd1062;
            1: expected_y = 32'sd361;
            2: expected_y = 32'sd103;
            3: expected_y = 32'sd797;
            4: expected_y = -32'sd786;
            5: expected_y = -32'sd260;
            6: expected_y = -32'sd276;
            7: expected_y = 32'sd626;
            8: expected_y = 32'sd584;
            9: expected_y = 32'sd249;
            10: expected_y = 32'sd263;
            11: expected_y = -32'sd202;
            12: expected_y = -32'sd446;
            13: expected_y = -32'sd144;
            14: expected_y = 32'sd82;
            15: expected_y = 32'sd879;
            default: expected_y = '0;
          endcase
        end
        32: begin
          case (row)
            0: expected_y = -32'sd394;
            1: expected_y = 32'sd53;
            2: expected_y = -32'sd400;
            3: expected_y = -32'sd19;
            4: expected_y = -32'sd57;
            5: expected_y = 32'sd839;
            6: expected_y = 32'sd864;
            7: expected_y = -32'sd360;
            8: expected_y = -32'sd856;
            9: expected_y = -32'sd316;
            10: expected_y = 32'sd452;
            11: expected_y = 32'sd370;
            12: expected_y = -32'sd97;
            13: expected_y = 32'sd400;
            14: expected_y = 32'sd176;
            15: expected_y = 32'sd334;
            default: expected_y = '0;
          endcase
        end
        33: begin
          case (row)
            0: expected_y = -32'sd826;
            1: expected_y = -32'sd506;
            2: expected_y = 32'sd35;
            3: expected_y = -32'sd571;
            4: expected_y = 32'sd248;
            5: expected_y = -32'sd338;
            6: expected_y = 32'sd554;
            7: expected_y = 32'sd216;
            8: expected_y = 32'sd558;
            9: expected_y = -32'sd133;
            10: expected_y = 32'sd357;
            11: expected_y = 32'sd232;
            12: expected_y = 32'sd329;
            13: expected_y = 32'sd522;
            14: expected_y = -32'sd857;
            15: expected_y = -32'sd154;
            default: expected_y = '0;
          endcase
        end
        34: begin
          case (row)
            0: expected_y = 32'sd886;
            1: expected_y = 32'sd926;
            2: expected_y = 32'sd25;
            3: expected_y = 32'sd820;
            4: expected_y = -32'sd215;
            5: expected_y = -32'sd146;
            6: expected_y = -32'sd53;
            7: expected_y = 32'sd775;
            8: expected_y = -32'sd412;
            9: expected_y = -32'sd71;
            10: expected_y = -32'sd151;
            11: expected_y = -32'sd102;
            12: expected_y = 32'sd83;
            13: expected_y = 32'sd112;
            14: expected_y = -32'sd404;
            15: expected_y = -32'sd133;
            default: expected_y = '0;
          endcase
        end
        35: begin
          case (row)
            0: expected_y = -32'sd507;
            1: expected_y = 32'sd98;
            2: expected_y = 32'sd495;
            3: expected_y = 32'sd723;
            4: expected_y = 32'sd129;
            5: expected_y = 32'sd341;
            6: expected_y = -32'sd369;
            7: expected_y = 32'sd324;
            8: expected_y = 32'sd470;
            9: expected_y = 32'sd21;
            10: expected_y = 32'sd525;
            11: expected_y = -32'sd1043;
            12: expected_y = -32'sd59;
            13: expected_y = -32'sd839;
            14: expected_y = 32'sd184;
            15: expected_y = 32'sd277;
            default: expected_y = '0;
          endcase
        end
        36: begin
          case (row)
            0: expected_y = 32'sd643;
            1: expected_y = 32'sd684;
            2: expected_y = 32'sd895;
            3: expected_y = -32'sd581;
            4: expected_y = 32'sd449;
            5: expected_y = -32'sd151;
            6: expected_y = 32'sd333;
            7: expected_y = -32'sd81;
            8: expected_y = -32'sd717;
            9: expected_y = -32'sd435;
            10: expected_y = 32'sd15;
            11: expected_y = 32'sd206;
            12: expected_y = 32'sd281;
            13: expected_y = 32'sd130;
            14: expected_y = 32'sd477;
            15: expected_y = 32'sd4;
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
    set_x(9, 50);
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
    set_x(28, 19);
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
    set_x(40, -50);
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
    set_x(51, 78);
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
    set_x(0, -46);
    set_x(1, 58);
    set_x(2, -35);
    set_x(3, -43);
    set_x(4, -57);
    set_x(5, -114);
    set_x(6, 122);
    set_x(7, 57);
    set_x(8, 36);
    set_x(9, 94);
    set_x(10, -115);
    set_x(11, 97);
    set_x(12, -9);
    set_x(13, 96);
    set_x(14, 122);
    set_x(15, 14);
    set_x(16, -40);
    set_x(17, -124);
    set_x(18, -96);
    set_x(19, 66);
    set_x(20, -123);
    set_x(21, -89);
    set_x(22, -18);
    set_x(23, -44);
    set_x(24, 118);
    set_x(25, -83);
    set_x(26, 2);
    set_x(27, 4);
    set_x(28, 51);
    set_x(29, -67);
    set_x(30, 46);
    set_x(31, -71);
    set_x(32, 107);
    set_x(33, 88);
    set_x(34, -31);
    set_x(35, -17);
    set_x(36, 51);
    set_x(37, -53);
    set_x(38, 46);
    set_x(39, -89);
    set_x(40, 74);
    set_x(41, 84);
    set_x(42, 57);
    set_x(43, -50);
    set_x(44, 84);
    set_x(45, -59);
    set_x(46, 72);
    set_x(47, -16);
    set_x(48, 96);
    set_x(49, -45);
    set_x(50, 66);
    set_x(51, 80);
    set_x(52, -114);
    set_x(53, 2);
    set_x(54, -102);
    set_x(55, -29);
    set_x(56, -78);
    set_x(57, -124);
    set_x(58, -7);
    set_x(59, -1);
    set_x(60, -83);
    set_x(61, -31);
    set_x(62, -52);
    set_x(63, -117);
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
    set_x(0, 27);
    set_x(1, -28);
    set_x(2, -113);
    set_x(3, -78);
    set_x(4, 77);
    set_x(5, 40);
    set_x(6, -124);
    set_x(7, -96);
    set_x(8, 120);
    set_x(9, 12);
    set_x(10, 90);
    set_x(11, 28);
    set_x(12, -51);
    set_x(13, 76);
    set_x(14, 26);
    set_x(15, 82);
    set_x(16, -61);
    set_x(17, 100);
    set_x(18, 118);
    set_x(19, -54);
    set_x(20, 108);
    set_x(21, -40);
    set_x(22, 80);
    set_x(23, 3);
    set_x(24, -61);
    set_x(25, 91);
    set_x(26, -44);
    set_x(27, 82);
    set_x(28, -22);
    set_x(29, -20);
    set_x(30, 125);
    set_x(31, -68);
    set_x(32, -11);
    set_x(33, -28);
    set_x(34, -94);
    set_x(35, 16);
    set_x(36, 15);
    set_x(37, 28);
    set_x(38, 18);
    set_x(39, -45);
    set_x(40, -7);
    set_x(41, 31);
    set_x(42, -92);
    set_x(43, 97);
    set_x(44, 20);
    set_x(45, -99);
    set_x(46, 39);
    set_x(47, 66);
    set_x(48, 1);
    set_x(49, -103);
    set_x(50, 19);
    set_x(51, 49);
    set_x(52, 6);
    set_x(53, 38);
    set_x(54, -35);
    set_x(55, 69);
    set_x(56, -57);
    set_x(57, -99);
    set_x(58, 24);
    set_x(59, 14);
    set_x(60, -43);
    set_x(61, -63);
    set_x(62, 57);
    set_x(63, 32);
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
    set_x(0, 92);
    set_x(1, 118);
    set_x(2, -18);
    set_x(3, -59);
    set_x(4, 64);
    set_x(5, -36);
    set_x(6, 105);
    set_x(7, 7);
    set_x(8, -31);
    set_x(9, 1);
    set_x(10, 106);
    set_x(11, 21);
    set_x(12, 47);
    set_x(13, -96);
    set_x(14, 102);
    set_x(15, -123);
    set_x(16, 30);
    set_x(17, 68);
    set_x(18, -87);
    set_x(19, 7);
    set_x(20, -82);
    set_x(21, -77);
    set_x(22, 52);
    set_x(23, 124);
    set_x(24, 24);
    set_x(25, 62);
    set_x(26, -86);
    set_x(27, 38);
    set_x(28, 80);
    set_x(29, -14);
    set_x(30, 12);
    set_x(31, -126);
    set_x(32, 88);
    set_x(33, -54);
    set_x(34, 61);
    set_x(35, 14);
    set_x(36, 83);
    set_x(37, -73);
    set_x(38, -124);
    set_x(39, 60);
    set_x(40, -105);
    set_x(41, 67);
    set_x(42, -99);
    set_x(43, -45);
    set_x(44, 67);
    set_x(45, -100);
    set_x(46, -44);
    set_x(47, 114);
    set_x(48, 0);
    set_x(49, 113);
    set_x(50, -7);
    set_x(51, 17);
    set_x(52, 4);
    set_x(53, 99);
    set_x(54, 69);
    set_x(55, 75);
    set_x(56, -17);
    set_x(57, -114);
    set_x(58, -38);
    set_x(59, 76);
    set_x(60, 90);
    set_x(61, -29);
    set_x(62, 105);
    set_x(63, 60);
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
    set_x(0, 44);
    set_x(1, -84);
    set_x(2, 85);
    set_x(3, 21);
    set_x(4, -50);
    set_x(5, -22);
    set_x(6, 108);
    set_x(7, 113);
    set_x(8, 18);
    set_x(9, -87);
    set_x(10, -109);
    set_x(11, 99);
    set_x(12, -27);
    set_x(13, -112);
    set_x(14, 58);
    set_x(15, -4);
    set_x(16, 32);
    set_x(17, -78);
    set_x(18, -45);
    set_x(19, -96);
    set_x(20, 80);
    set_x(21, 92);
    set_x(22, -23);
    set_x(23, -74);
    set_x(24, -94);
    set_x(25, -71);
    set_x(26, 12);
    set_x(27, -111);
    set_x(28, 112);
    set_x(29, -63);
    set_x(30, 5);
    set_x(31, 72);
    set_x(32, 7);
    set_x(33, -122);
    set_x(34, 103);
    set_x(35, 47);
    set_x(36, 65);
    set_x(37, 46);
    set_x(38, -87);
    set_x(39, -56);
    set_x(40, 99);
    set_x(41, 39);
    set_x(42, 85);
    set_x(43, 87);
    set_x(44, -9);
    set_x(45, 76);
    set_x(46, 117);
    set_x(47, 26);
    set_x(48, 49);
    set_x(49, -41);
    set_x(50, -128);
    set_x(51, 112);
    set_x(52, 86);
    set_x(53, -84);
    set_x(54, -58);
    set_x(55, -14);
    set_x(56, -27);
    set_x(57, -43);
    set_x(58, 37);
    set_x(59, 15);
    set_x(60, -103);
    set_x(61, -89);
    set_x(62, -95);
    set_x(63, -120);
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
    set_x(0, -66);
    set_x(1, 29);
    set_x(2, -8);
    set_x(3, 43);
    set_x(4, 112);
    set_x(5, 53);
    set_x(6, 70);
    set_x(7, 10);
    set_x(8, -39);
    set_x(9, -24);
    set_x(10, -65);
    set_x(11, -89);
    set_x(12, 125);
    set_x(13, 87);
    set_x(14, 52);
    set_x(15, -88);
    set_x(16, 24);
    set_x(17, 68);
    set_x(18, 111);
    set_x(19, 70);
    set_x(20, -72);
    set_x(21, 25);
    set_x(22, -122);
    set_x(23, -31);
    set_x(24, -75);
    set_x(25, -46);
    set_x(26, -79);
    set_x(27, -62);
    set_x(28, -66);
    set_x(29, -70);
    set_x(30, -65);
    set_x(31, -3);
    set_x(32, 49);
    set_x(33, 54);
    set_x(34, 83);
    set_x(35, 52);
    set_x(36, 63);
    set_x(37, 97);
    set_x(38, 3);
    set_x(39, -120);
    set_x(40, -112);
    set_x(41, -48);
    set_x(42, -8);
    set_x(43, -108);
    set_x(44, -5);
    set_x(45, 61);
    set_x(46, 102);
    set_x(47, 87);
    set_x(48, -3);
    set_x(49, 93);
    set_x(50, -96);
    set_x(51, -72);
    set_x(52, 76);
    set_x(53, -67);
    set_x(54, 22);
    set_x(55, 90);
    set_x(56, 71);
    set_x(57, 105);
    set_x(58, 12);
    set_x(59, 64);
    set_x(60, 84);
    set_x(61, -54);
    set_x(62, -94);
    set_x(63, -72);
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
    set_x(0, 18);
    set_x(1, -71);
    set_x(2, -2);
    set_x(3, 37);
    set_x(4, 22);
    set_x(5, 126);
    set_x(6, 13);
    set_x(7, 47);
    set_x(8, -16);
    set_x(9, 5);
    set_x(10, 51);
    set_x(11, -51);
    set_x(12, 42);
    set_x(13, -17);
    set_x(14, -53);
    set_x(15, -109);
    set_x(16, 112);
    set_x(17, -114);
    set_x(18, -108);
    set_x(19, -96);
    set_x(20, 97);
    set_x(21, -23);
    set_x(22, -88);
    set_x(23, -83);
    set_x(24, -15);
    set_x(25, -126);
    set_x(26, -103);
    set_x(27, 43);
    set_x(28, 86);
    set_x(29, -110);
    set_x(30, -8);
    set_x(31, 18);
    set_x(32, -86);
    set_x(33, -49);
    set_x(34, -118);
    set_x(35, 34);
    set_x(36, -29);
    set_x(37, 69);
    set_x(38, 61);
    set_x(39, -67);
    set_x(40, 108);
    set_x(41, -100);
    set_x(42, -22);
    set_x(43, -53);
    set_x(44, 4);
    set_x(45, -96);
    set_x(46, 52);
    set_x(47, -70);
    set_x(48, 82);
    set_x(49, -66);
    set_x(50, 109);
    set_x(51, 1);
    set_x(52, 102);
    set_x(53, 114);
    set_x(54, -65);
    set_x(55, -49);
    set_x(56, -89);
    set_x(57, -100);
    set_x(58, 10);
    set_x(59, 123);
    set_x(60, -107);
    set_x(61, -92);
    set_x(62, 123);
    set_x(63, 119);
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
    set_x(0, 27);
    set_x(1, 89);
    set_x(2, 46);
    set_x(3, 35);
    set_x(4, -54);
    set_x(5, -37);
    set_x(6, -95);
    set_x(7, -47);
    set_x(8, 78);
    set_x(9, -108);
    set_x(10, 120);
    set_x(11, -104);
    set_x(12, 26);
    set_x(13, -9);
    set_x(14, 77);
    set_x(15, 68);
    set_x(16, 48);
    set_x(17, 54);
    set_x(18, -74);
    set_x(19, 19);
    set_x(20, 115);
    set_x(21, -126);
    set_x(22, -26);
    set_x(23, 12);
    set_x(24, -8);
    set_x(25, 93);
    set_x(26, 74);
    set_x(27, -20);
    set_x(28, 77);
    set_x(29, -114);
    set_x(30, -107);
    set_x(31, -35);
    set_x(32, -126);
    set_x(33, -10);
    set_x(34, -79);
    set_x(35, 34);
    set_x(36, 38);
    set_x(37, -1);
    set_x(38, -26);
    set_x(39, 60);
    set_x(40, 111);
    set_x(41, 69);
    set_x(42, -66);
    set_x(43, 63);
    set_x(44, -1);
    set_x(45, -42);
    set_x(46, -11);
    set_x(47, -83);
    set_x(48, -49);
    set_x(49, 79);
    set_x(50, 74);
    set_x(51, 39);
    set_x(52, -38);
    set_x(53, 0);
    set_x(54, 99);
    set_x(55, -40);
    set_x(56, 46);
    set_x(57, -6);
    set_x(58, -27);
    set_x(59, -3);
    set_x(60, 11);
    set_x(61, -29);
    set_x(62, 67);
    set_x(63, 46);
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
    set_x(0, -67);
    set_x(1, 92);
    set_x(2, 69);
    set_x(3, 50);
    set_x(4, 31);
    set_x(5, -69);
    set_x(6, -56);
    set_x(7, -64);
    set_x(8, 97);
    set_x(9, 95);
    set_x(10, 5);
    set_x(11, -45);
    set_x(12, -71);
    set_x(13, -55);
    set_x(14, -116);
    set_x(15, -83);
    set_x(16, -63);
    set_x(17, -116);
    set_x(18, 43);
    set_x(19, -26);
    set_x(20, -12);
    set_x(21, -9);
    set_x(22, -91);
    set_x(23, -54);
    set_x(24, -23);
    set_x(25, 47);
    set_x(26, 13);
    set_x(27, 127);
    set_x(28, 57);
    set_x(29, -33);
    set_x(30, 27);
    set_x(31, 118);
    set_x(32, -7);
    set_x(33, -78);
    set_x(34, 118);
    set_x(35, 48);
    set_x(36, -92);
    set_x(37, -1);
    set_x(38, 59);
    set_x(39, -121);
    set_x(40, 41);
    set_x(41, -77);
    set_x(42, -98);
    set_x(43, 125);
    set_x(44, -94);
    set_x(45, -30);
    set_x(46, 103);
    set_x(47, 31);
    set_x(48, -82);
    set_x(49, 17);
    set_x(50, -37);
    set_x(51, -124);
    set_x(52, -126);
    set_x(53, 5);
    set_x(54, -60);
    set_x(55, 68);
    set_x(56, 48);
    set_x(57, 78);
    set_x(58, -4);
    set_x(59, -35);
    set_x(60, -93);
    set_x(61, -41);
    set_x(62, -95);
    set_x(63, 23);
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
    set_x(0, -34);
    set_x(1, 92);
    set_x(2, 6);
    set_x(3, -45);
    set_x(4, 50);
    set_x(5, -78);
    set_x(6, 45);
    set_x(7, 97);
    set_x(8, -57);
    set_x(9, -22);
    set_x(10, 72);
    set_x(11, -101);
    set_x(12, -87);
    set_x(13, 22);
    set_x(14, -63);
    set_x(15, 37);
    set_x(16, 101);
    set_x(17, 13);
    set_x(18, -8);
    set_x(19, 0);
    set_x(20, -81);
    set_x(21, 86);
    set_x(22, -29);
    set_x(23, 4);
    set_x(24, -22);
    set_x(25, -31);
    set_x(26, 23);
    set_x(27, -16);
    set_x(28, -112);
    set_x(29, 33);
    set_x(30, 83);
    set_x(31, 86);
    set_x(32, 122);
    set_x(33, -105);
    set_x(34, 83);
    set_x(35, 68);
    set_x(36, 124);
    set_x(37, -13);
    set_x(38, -126);
    set_x(39, -114);
    set_x(40, 116);
    set_x(41, -39);
    set_x(42, -69);
    set_x(43, 117);
    set_x(44, 88);
    set_x(45, -87);
    set_x(46, -120);
    set_x(47, 47);
    set_x(48, 22);
    set_x(49, -70);
    set_x(50, 49);
    set_x(51, 124);
    set_x(52, -32);
    set_x(53, 0);
    set_x(54, 103);
    set_x(55, 115);
    set_x(56, 66);
    set_x(57, -89);
    set_x(58, 69);
    set_x(59, -73);
    set_x(60, 107);
    set_x(61, 96);
    set_x(62, 34);
    set_x(63, 124);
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
    set_x(0, 46);
    set_x(1, -106);
    set_x(2, 115);
    set_x(3, 55);
    set_x(4, 91);
    set_x(5, -33);
    set_x(6, 24);
    set_x(7, -98);
    set_x(8, -11);
    set_x(9, 111);
    set_x(10, 77);
    set_x(11, -108);
    set_x(12, -113);
    set_x(13, 24);
    set_x(14, 54);
    set_x(15, -94);
    set_x(16, 116);
    set_x(17, -123);
    set_x(18, -35);
    set_x(19, -92);
    set_x(20, 87);
    set_x(21, 76);
    set_x(22, 50);
    set_x(23, -106);
    set_x(24, 77);
    set_x(25, 92);
    set_x(26, -92);
    set_x(27, -58);
    set_x(28, 3);
    set_x(29, 111);
    set_x(30, 110);
    set_x(31, 107);
    set_x(32, 55);
    set_x(33, -35);
    set_x(34, -98);
    set_x(35, 23);
    set_x(36, -8);
    set_x(37, 101);
    set_x(38, 108);
    set_x(39, -65);
    set_x(40, -72);
    set_x(41, 18);
    set_x(42, -83);
    set_x(43, 68);
    set_x(44, 29);
    set_x(45, 82);
    set_x(46, -38);
    set_x(47, 99);
    set_x(48, 43);
    set_x(49, 122);
    set_x(50, -15);
    set_x(51, 61);
    set_x(52, -89);
    set_x(53, 115);
    set_x(54, -108);
    set_x(55, -89);
    set_x(56, -58);
    set_x(57, 92);
    set_x(58, 77);
    set_x(59, 92);
    set_x(60, -79);
    set_x(61, -98);
    set_x(62, -114);
    set_x(63, -80);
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
    set_x(0, -65);
    set_x(1, -105);
    set_x(2, -37);
    set_x(3, -75);
    set_x(4, 1);
    set_x(5, -84);
    set_x(6, -32);
    set_x(7, -126);
    set_x(8, -102);
    set_x(9, -48);
    set_x(10, 16);
    set_x(11, -26);
    set_x(12, -22);
    set_x(13, -42);
    set_x(14, -98);
    set_x(15, -95);
    set_x(16, 67);
    set_x(17, 127);
    set_x(18, -44);
    set_x(19, 125);
    set_x(20, 40);
    set_x(21, -49);
    set_x(22, 37);
    set_x(23, 23);
    set_x(24, 115);
    set_x(25, -47);
    set_x(26, 95);
    set_x(27, 39);
    set_x(28, 32);
    set_x(29, -8);
    set_x(30, 99);
    set_x(31, 15);
    set_x(32, 59);
    set_x(33, -128);
    set_x(34, 98);
    set_x(35, -29);
    set_x(36, 5);
    set_x(37, 83);
    set_x(38, 79);
    set_x(39, -87);
    set_x(40, 89);
    set_x(41, -59);
    set_x(42, -82);
    set_x(43, 84);
    set_x(44, -71);
    set_x(45, 15);
    set_x(46, -88);
    set_x(47, 102);
    set_x(48, 49);
    set_x(49, -32);
    set_x(50, -97);
    set_x(51, 40);
    set_x(52, -91);
    set_x(53, -75);
    set_x(54, -84);
    set_x(55, 74);
    set_x(56, 50);
    set_x(57, -20);
    set_x(58, 33);
    set_x(59, 27);
    set_x(60, -80);
    set_x(61, -110);
    set_x(62, 80);
    set_x(63, 12);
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
    set_x(0, -45);
    set_x(1, -44);
    set_x(2, 48);
    set_x(3, 125);
    set_x(4, 0);
    set_x(5, 101);
    set_x(6, -13);
    set_x(7, -12);
    set_x(8, -117);
    set_x(9, 40);
    set_x(10, 54);
    set_x(11, -65);
    set_x(12, -100);
    set_x(13, -13);
    set_x(14, -82);
    set_x(15, -122);
    set_x(16, 61);
    set_x(17, -13);
    set_x(18, -111);
    set_x(19, 15);
    set_x(20, -41);
    set_x(21, 36);
    set_x(22, 105);
    set_x(23, -34);
    set_x(24, -43);
    set_x(25, -23);
    set_x(26, -6);
    set_x(27, -2);
    set_x(28, -88);
    set_x(29, -88);
    set_x(30, -8);
    set_x(31, 31);
    set_x(32, -105);
    set_x(33, -127);
    set_x(34, -126);
    set_x(35, -52);
    set_x(36, 67);
    set_x(37, 45);
    set_x(38, -122);
    set_x(39, 87);
    set_x(40, 24);
    set_x(41, 126);
    set_x(42, 55);
    set_x(43, 66);
    set_x(44, 40);
    set_x(45, -109);
    set_x(46, -101);
    set_x(47, -121);
    set_x(48, -60);
    set_x(49, -2);
    set_x(50, 51);
    set_x(51, -51);
    set_x(52, 119);
    set_x(53, 103);
    set_x(54, 56);
    set_x(55, 94);
    set_x(56, -8);
    set_x(57, 1);
    set_x(58, -74);
    set_x(59, 7);
    set_x(60, -100);
    set_x(61, 72);
    set_x(62, -76);
    set_x(63, 9);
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
    set_x(0, 59);
    set_x(1, -121);
    set_x(2, -96);
    set_x(3, -34);
    set_x(4, 2);
    set_x(5, 40);
    set_x(6, 31);
    set_x(7, -112);
    set_x(8, 119);
    set_x(9, -117);
    set_x(10, -54);
    set_x(11, 89);
    set_x(12, 1);
    set_x(13, 78);
    set_x(14, -45);
    set_x(15, -77);
    set_x(16, -93);
    set_x(17, -19);
    set_x(18, -117);
    set_x(19, -14);
    set_x(20, -51);
    set_x(21, 26);
    set_x(22, 87);
    set_x(23, -6);
    set_x(24, -101);
    set_x(25, 7);
    set_x(26, 39);
    set_x(27, 35);
    set_x(28, 115);
    set_x(29, -48);
    set_x(30, -18);
    set_x(31, 75);
    set_x(32, -21);
    set_x(33, -65);
    set_x(34, 84);
    set_x(35, 36);
    set_x(36, -119);
    set_x(37, -111);
    set_x(38, -27);
    set_x(39, -86);
    set_x(40, 53);
    set_x(41, -78);
    set_x(42, -127);
    set_x(43, -1);
    set_x(44, -80);
    set_x(45, -81);
    set_x(46, -128);
    set_x(47, 123);
    set_x(48, 40);
    set_x(49, -94);
    set_x(50, 53);
    set_x(51, 107);
    set_x(52, 50);
    set_x(53, -99);
    set_x(54, -9);
    set_x(55, -101);
    set_x(56, -16);
    set_x(57, 5);
    set_x(58, -106);
    set_x(59, -123);
    set_x(60, 89);
    set_x(61, -72);
    set_x(62, 1);
    set_x(63, -127);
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
    set_x(0, -67);
    set_x(1, 48);
    set_x(2, 93);
    set_x(3, 6);
    set_x(4, 72);
    set_x(5, -57);
    set_x(6, 73);
    set_x(7, 125);
    set_x(8, 60);
    set_x(9, 64);
    set_x(10, -98);
    set_x(11, -39);
    set_x(12, -122);
    set_x(13, -117);
    set_x(14, -63);
    set_x(15, 109);
    set_x(16, -67);
    set_x(17, -117);
    set_x(18, -127);
    set_x(19, 124);
    set_x(20, -112);
    set_x(21, 90);
    set_x(22, -123);
    set_x(23, -10);
    set_x(24, -88);
    set_x(25, 104);
    set_x(26, -52);
    set_x(27, -57);
    set_x(28, -123);
    set_x(29, -54);
    set_x(30, -123);
    set_x(31, -9);
    set_x(32, -18);
    set_x(33, -110);
    set_x(34, 74);
    set_x(35, 44);
    set_x(36, 96);
    set_x(37, -52);
    set_x(38, 13);
    set_x(39, 96);
    set_x(40, 114);
    set_x(41, -37);
    set_x(42, -109);
    set_x(43, -83);
    set_x(44, 18);
    set_x(45, -4);
    set_x(46, 80);
    set_x(47, -96);
    set_x(48, 74);
    set_x(49, -67);
    set_x(50, -71);
    set_x(51, -43);
    set_x(52, -81);
    set_x(53, -76);
    set_x(54, 33);
    set_x(55, 111);
    set_x(56, 87);
    set_x(57, -5);
    set_x(58, -69);
    set_x(59, -15);
    set_x(60, 84);
    set_x(61, 78);
    set_x(62, 112);
    set_x(63, -61);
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
    set_x(0, -35);
    set_x(1, -3);
    set_x(2, 114);
    set_x(3, 58);
    set_x(4, -70);
    set_x(5, 18);
    set_x(6, -29);
    set_x(7, 47);
    set_x(8, 94);
    set_x(9, 15);
    set_x(10, -124);
    set_x(11, -11);
    set_x(12, -117);
    set_x(13, -39);
    set_x(14, 86);
    set_x(15, 83);
    set_x(16, 98);
    set_x(17, -29);
    set_x(18, -99);
    set_x(19, 124);
    set_x(20, -30);
    set_x(21, -122);
    set_x(22, 29);
    set_x(23, -89);
    set_x(24, 111);
    set_x(25, 116);
    set_x(26, -86);
    set_x(27, -78);
    set_x(28, 123);
    set_x(29, -118);
    set_x(30, 111);
    set_x(31, 103);
    set_x(32, -21);
    set_x(33, -42);
    set_x(34, -21);
    set_x(35, 72);
    set_x(36, -83);
    set_x(37, -75);
    set_x(38, 92);
    set_x(39, 37);
    set_x(40, -59);
    set_x(41, -45);
    set_x(42, 90);
    set_x(43, -82);
    set_x(44, -47);
    set_x(45, 37);
    set_x(46, -122);
    set_x(47, -47);
    set_x(48, 64);
    set_x(49, 4);
    set_x(50, 72);
    set_x(51, 72);
    set_x(52, 99);
    set_x(53, 25);
    set_x(54, -48);
    set_x(55, -41);
    set_x(56, 19);
    set_x(57, 115);
    set_x(58, -62);
    set_x(59, -77);
    set_x(60, -94);
    set_x(61, -20);
    set_x(62, 13);
    set_x(63, -58);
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
    set_x(0, -94);
    set_x(1, -15);
    set_x(2, 106);
    set_x(3, -40);
    set_x(4, -66);
    set_x(5, -51);
    set_x(6, -83);
    set_x(7, 89);
    set_x(8, -34);
    set_x(9, 95);
    set_x(10, 69);
    set_x(11, -94);
    set_x(12, 63);
    set_x(13, -26);
    set_x(14, 52);
    set_x(15, -24);
    set_x(16, -116);
    set_x(17, -50);
    set_x(18, -62);
    set_x(19, 2);
    set_x(20, 77);
    set_x(21, -45);
    set_x(22, 99);
    set_x(23, -103);
    set_x(24, -2);
    set_x(25, -46);
    set_x(26, 47);
    set_x(27, -67);
    set_x(28, -92);
    set_x(29, -33);
    set_x(30, -75);
    set_x(31, 31);
    set_x(32, -103);
    set_x(33, -24);
    set_x(34, -114);
    set_x(35, 69);
    set_x(36, 114);
    set_x(37, -22);
    set_x(38, -7);
    set_x(39, 88);
    set_x(40, -70);
    set_x(41, 6);
    set_x(42, -111);
    set_x(43, -78);
    set_x(44, -9);
    set_x(45, -1);
    set_x(46, 85);
    set_x(47, 15);
    set_x(48, -123);
    set_x(49, -51);
    set_x(50, -103);
    set_x(51, -92);
    set_x(52, -9);
    set_x(53, 81);
    set_x(54, -18);
    set_x(55, 48);
    set_x(56, 5);
    set_x(57, -126);
    set_x(58, -39);
    set_x(59, -93);
    set_x(60, 98);
    set_x(61, -62);
    set_x(62, 60);
    set_x(63, 87);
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
    set_x(0, 28);
    set_x(1, 73);
    set_x(2, -86);
    set_x(3, -47);
    set_x(4, 76);
    set_x(5, 122);
    set_x(6, 19);
    set_x(7, 8);
    set_x(8, 64);
    set_x(9, -105);
    set_x(10, 127);
    set_x(11, -85);
    set_x(12, 110);
    set_x(13, -32);
    set_x(14, -54);
    set_x(15, 99);
    set_x(16, 20);
    set_x(17, -19);
    set_x(18, 42);
    set_x(19, 1);
    set_x(20, 39);
    set_x(21, 102);
    set_x(22, -119);
    set_x(23, 64);
    set_x(24, 102);
    set_x(25, -86);
    set_x(26, 4);
    set_x(27, 19);
    set_x(28, 38);
    set_x(29, 115);
    set_x(30, -103);
    set_x(31, 124);
    set_x(32, 109);
    set_x(33, 69);
    set_x(34, -114);
    set_x(35, -97);
    set_x(36, 22);
    set_x(37, -123);
    set_x(38, -107);
    set_x(39, 77);
    set_x(40, 44);
    set_x(41, -73);
    set_x(42, 57);
    set_x(43, -94);
    set_x(44, -43);
    set_x(45, -50);
    set_x(46, 106);
    set_x(47, -75);
    set_x(48, 47);
    set_x(49, 63);
    set_x(50, 33);
    set_x(51, 47);
    set_x(52, -22);
    set_x(53, 106);
    set_x(54, -64);
    set_x(55, 18);
    set_x(56, -102);
    set_x(57, 71);
    set_x(58, 112);
    set_x(59, -56);
    set_x(60, 125);
    set_x(61, -54);
    set_x(62, 43);
    set_x(63, -101);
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
    set_x(0, 41);
    set_x(1, 48);
    set_x(2, 106);
    set_x(3, 103);
    set_x(4, 41);
    set_x(5, 27);
    set_x(6, 53);
    set_x(7, -25);
    set_x(8, 17);
    set_x(9, 116);
    set_x(10, 47);
    set_x(11, 91);
    set_x(12, -16);
    set_x(13, 8);
    set_x(14, -58);
    set_x(15, 68);
    set_x(16, 7);
    set_x(17, -62);
    set_x(18, -83);
    set_x(19, 28);
    set_x(20, -47);
    set_x(21, 93);
    set_x(22, -90);
    set_x(23, 106);
    set_x(24, 43);
    set_x(25, 48);
    set_x(26, -75);
    set_x(27, -58);
    set_x(28, -4);
    set_x(29, -111);
    set_x(30, 96);
    set_x(31, 112);
    set_x(32, -2);
    set_x(33, -99);
    set_x(34, 48);
    set_x(35, 21);
    set_x(36, -73);
    set_x(37, 50);
    set_x(38, -98);
    set_x(39, -91);
    set_x(40, -117);
    set_x(41, 60);
    set_x(42, 37);
    set_x(43, 2);
    set_x(44, 117);
    set_x(45, -111);
    set_x(46, -95);
    set_x(47, 7);
    set_x(48, 112);
    set_x(49, -61);
    set_x(50, 115);
    set_x(51, 103);
    set_x(52, -35);
    set_x(53, 54);
    set_x(54, 17);
    set_x(55, 84);
    set_x(56, -73);
    set_x(57, -108);
    set_x(58, -33);
    set_x(59, -92);
    set_x(60, -55);
    set_x(61, 19);
    set_x(62, -128);
    set_x(63, 124);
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
    set_x(0, -118);
    set_x(1, -127);
    set_x(2, 12);
    set_x(3, -28);
    set_x(4, -86);
    set_x(5, -64);
    set_x(6, -4);
    set_x(7, 126);
    set_x(8, -107);
    set_x(9, 24);
    set_x(10, -79);
    set_x(11, -46);
    set_x(12, -17);
    set_x(13, 46);
    set_x(14, -96);
    set_x(15, -91);
    set_x(16, -18);
    set_x(17, -97);
    set_x(18, 96);
    set_x(19, 35);
    set_x(20, 40);
    set_x(21, 83);
    set_x(22, -56);
    set_x(23, 118);
    set_x(24, 21);
    set_x(25, -35);
    set_x(26, 6);
    set_x(27, 63);
    set_x(28, 119);
    set_x(29, 59);
    set_x(30, 62);
    set_x(31, 46);
    set_x(32, 0);
    set_x(33, -15);
    set_x(34, -18);
    set_x(35, 4);
    set_x(36, -63);
    set_x(37, -12);
    set_x(38, -112);
    set_x(39, -98);
    set_x(40, -113);
    set_x(41, 54);
    set_x(42, 29);
    set_x(43, 105);
    set_x(44, -24);
    set_x(45, -42);
    set_x(46, -57);
    set_x(47, 14);
    set_x(48, 46);
    set_x(49, 11);
    set_x(50, 121);
    set_x(51, -119);
    set_x(52, 98);
    set_x(53, 2);
    set_x(54, 4);
    set_x(55, -110);
    set_x(56, -114);
    set_x(57, 20);
    set_x(58, -96);
    set_x(59, 118);
    set_x(60, 58);
    set_x(61, 58);
    set_x(62, -98);
    set_x(63, -43);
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
    set_x(0, -88);
    set_x(1, 42);
    set_x(2, 51);
    set_x(3, -116);
    set_x(4, -124);
    set_x(5, 18);
    set_x(6, 63);
    set_x(7, -122);
    set_x(8, 60);
    set_x(9, 22);
    set_x(10, -62);
    set_x(11, 79);
    set_x(12, -54);
    set_x(13, -49);
    set_x(14, -69);
    set_x(15, -88);
    set_x(16, -79);
    set_x(17, 20);
    set_x(18, -121);
    set_x(19, -4);
    set_x(20, -65);
    set_x(21, -27);
    set_x(22, -11);
    set_x(23, -68);
    set_x(24, -85);
    set_x(25, -10);
    set_x(26, -87);
    set_x(27, 89);
    set_x(28, 18);
    set_x(29, 25);
    set_x(30, 37);
    set_x(31, 48);
    set_x(32, -29);
    set_x(33, 100);
    set_x(34, -121);
    set_x(35, 51);
    set_x(36, -40);
    set_x(37, 37);
    set_x(38, 8);
    set_x(39, 123);
    set_x(40, -108);
    set_x(41, 6);
    set_x(42, 1);
    set_x(43, 24);
    set_x(44, 84);
    set_x(45, -92);
    set_x(46, -86);
    set_x(47, 26);
    set_x(48, -80);
    set_x(49, 70);
    set_x(50, 16);
    set_x(51, -66);
    set_x(52, -86);
    set_x(53, 85);
    set_x(54, 94);
    set_x(55, 31);
    set_x(56, -107);
    set_x(57, -7);
    set_x(58, -75);
    set_x(59, 58);
    set_x(60, 58);
    set_x(61, -15);
    set_x(62, 101);
    set_x(63, 87);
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
    set_x(0, 84);
    set_x(1, -90);
    set_x(2, 80);
    set_x(3, -55);
    set_x(4, -9);
    set_x(5, -63);
    set_x(6, 83);
    set_x(7, -75);
    set_x(8, -27);
    set_x(9, -45);
    set_x(10, 9);
    set_x(11, -126);
    set_x(12, 43);
    set_x(13, 56);
    set_x(14, -102);
    set_x(15, 50);
    set_x(16, -96);
    set_x(17, 56);
    set_x(18, 86);
    set_x(19, -34);
    set_x(20, -57);
    set_x(21, 4);
    set_x(22, -56);
    set_x(23, -120);
    set_x(24, -37);
    set_x(25, -112);
    set_x(26, 40);
    set_x(27, -31);
    set_x(28, -33);
    set_x(29, 119);
    set_x(30, -119);
    set_x(31, 49);
    set_x(32, 81);
    set_x(33, 127);
    set_x(34, -58);
    set_x(35, 36);
    set_x(36, 109);
    set_x(37, -77);
    set_x(38, 83);
    set_x(39, 56);
    set_x(40, 79);
    set_x(41, -122);
    set_x(42, 119);
    set_x(43, -76);
    set_x(44, 115);
    set_x(45, 27);
    set_x(46, 67);
    set_x(47, 48);
    set_x(48, 52);
    set_x(49, 55);
    set_x(50, 102);
    set_x(51, 12);
    set_x(52, 120);
    set_x(53, 103);
    set_x(54, 79);
    set_x(55, -103);
    set_x(56, 59);
    set_x(57, -108);
    set_x(58, -68);
    set_x(59, 49);
    set_x(60, 21);
    set_x(61, -25);
    set_x(62, -93);
    set_x(63, -48);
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
    set_x(0, 106);
    set_x(1, 93);
    set_x(2, 17);
    set_x(3, -65);
    set_x(4, 117);
    set_x(5, -33);
    set_x(6, 42);
    set_x(7, 95);
    set_x(8, 68);
    set_x(9, 85);
    set_x(10, 79);
    set_x(11, 79);
    set_x(12, 68);
    set_x(13, -19);
    set_x(14, -57);
    set_x(15, 112);
    set_x(16, -89);
    set_x(17, -37);
    set_x(18, -13);
    set_x(19, 8);
    set_x(20, 102);
    set_x(21, 38);
    set_x(22, -21);
    set_x(23, 70);
    set_x(24, 15);
    set_x(25, 27);
    set_x(26, -74);
    set_x(27, 86);
    set_x(28, -68);
    set_x(29, 27);
    set_x(30, -26);
    set_x(31, -96);
    set_x(32, -14);
    set_x(33, -95);
    set_x(34, 62);
    set_x(35, -98);
    set_x(36, 114);
    set_x(37, -125);
    set_x(38, -125);
    set_x(39, 13);
    set_x(40, 116);
    set_x(41, -70);
    set_x(42, -112);
    set_x(43, 36);
    set_x(44, 87);
    set_x(45, 53);
    set_x(46, 102);
    set_x(47, -87);
    set_x(48, -92);
    set_x(49, 55);
    set_x(50, 20);
    set_x(51, -98);
    set_x(52, -107);
    set_x(53, 16);
    set_x(54, -36);
    set_x(55, 48);
    set_x(56, 119);
    set_x(57, 31);
    set_x(58, 34);
    set_x(59, 21);
    set_x(60, 0);
    set_x(61, 14);
    set_x(62, -7);
    set_x(63, 59);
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
    set_x(0, -123);
    set_x(1, 115);
    set_x(2, 104);
    set_x(3, 92);
    set_x(4, 125);
    set_x(5, 108);
    set_x(6, -78);
    set_x(7, 29);
    set_x(8, 100);
    set_x(9, -3);
    set_x(10, -112);
    set_x(11, 79);
    set_x(12, -128);
    set_x(13, -48);
    set_x(14, 14);
    set_x(15, 72);
    set_x(16, -4);
    set_x(17, -60);
    set_x(18, -25);
    set_x(19, -88);
    set_x(20, 0);
    set_x(21, -112);
    set_x(22, -128);
    set_x(23, -100);
    set_x(24, -74);
    set_x(25, 99);
    set_x(26, -68);
    set_x(27, -105);
    set_x(28, -119);
    set_x(29, -119);
    set_x(30, 80);
    set_x(31, 42);
    set_x(32, 86);
    set_x(33, 80);
    set_x(34, 68);
    set_x(35, 20);
    set_x(36, 41);
    set_x(37, 47);
    set_x(38, 6);
    set_x(39, 80);
    set_x(40, -119);
    set_x(41, -68);
    set_x(42, 84);
    set_x(43, -8);
    set_x(44, -41);
    set_x(45, -125);
    set_x(46, 121);
    set_x(47, -109);
    set_x(48, 98);
    set_x(49, -73);
    set_x(50, -10);
    set_x(51, 114);
    set_x(52, 62);
    set_x(53, 73);
    set_x(54, -126);
    set_x(55, -3);
    set_x(56, -46);
    set_x(57, 46);
    set_x(58, -89);
    set_x(59, -113);
    set_x(60, -1);
    set_x(61, 63);
    set_x(62, 36);
    set_x(63, 126);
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
    set_x(0, -61);
    set_x(1, 109);
    set_x(2, 0);
    set_x(3, 107);
    set_x(4, 26);
    set_x(5, -81);
    set_x(6, 2);
    set_x(7, -56);
    set_x(8, 101);
    set_x(9, -54);
    set_x(10, -99);
    set_x(11, -77);
    set_x(12, -87);
    set_x(13, -108);
    set_x(14, -96);
    set_x(15, -3);
    set_x(16, -36);
    set_x(17, 77);
    set_x(18, -99);
    set_x(19, 78);
    set_x(20, -48);
    set_x(21, -45);
    set_x(22, 83);
    set_x(23, 97);
    set_x(24, -120);
    set_x(25, -70);
    set_x(26, 34);
    set_x(27, -69);
    set_x(28, 82);
    set_x(29, -95);
    set_x(30, -43);
    set_x(31, -111);
    set_x(32, 76);
    set_x(33, 41);
    set_x(34, 18);
    set_x(35, -101);
    set_x(36, -48);
    set_x(37, 7);
    set_x(38, 40);
    set_x(39, 123);
    set_x(40, -35);
    set_x(41, -61);
    set_x(42, -105);
    set_x(43, -119);
    set_x(44, 4);
    set_x(45, -56);
    set_x(46, -108);
    set_x(47, -19);
    set_x(48, -17);
    set_x(49, 109);
    set_x(50, 61);
    set_x(51, -44);
    set_x(52, -22);
    set_x(53, -128);
    set_x(54, 88);
    set_x(55, 92);
    set_x(56, -113);
    set_x(57, -90);
    set_x(58, -128);
    set_x(59, -79);
    set_x(60, 107);
    set_x(61, 2);
    set_x(62, 63);
    set_x(63, -42);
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
    set_x(0, 34);
    set_x(1, -16);
    set_x(2, 5);
    set_x(3, -44);
    set_x(4, 116);
    set_x(5, 70);
    set_x(6, 9);
    set_x(7, 114);
    set_x(8, 87);
    set_x(9, -73);
    set_x(10, 94);
    set_x(11, -47);
    set_x(12, -59);
    set_x(13, -35);
    set_x(14, 1);
    set_x(15, -87);
    set_x(16, -34);
    set_x(17, 75);
    set_x(18, -53);
    set_x(19, -44);
    set_x(20, 75);
    set_x(21, 19);
    set_x(22, -97);
    set_x(23, 89);
    set_x(24, 94);
    set_x(25, -13);
    set_x(26, -79);
    set_x(27, -79);
    set_x(28, -23);
    set_x(29, -23);
    set_x(30, -87);
    set_x(31, 37);
    set_x(32, -115);
    set_x(33, 66);
    set_x(34, 24);
    set_x(35, 126);
    set_x(36, 88);
    set_x(37, -4);
    set_x(38, 98);
    set_x(39, 101);
    set_x(40, -104);
    set_x(41, 101);
    set_x(42, 56);
    set_x(43, -54);
    set_x(44, 41);
    set_x(45, 8);
    set_x(46, -78);
    set_x(47, -92);
    set_x(48, 19);
    set_x(49, -38);
    set_x(50, -124);
    set_x(51, 63);
    set_x(52, 100);
    set_x(53, -11);
    set_x(54, 94);
    set_x(55, -17);
    set_x(56, -54);
    set_x(57, 22);
    set_x(58, 43);
    set_x(59, 28);
    set_x(60, 18);
    set_x(61, -77);
    set_x(62, 114);
    set_x(63, -64);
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
    set_x(0, 95);
    set_x(1, 82);
    set_x(2, -61);
    set_x(3, 73);
    set_x(4, 102);
    set_x(5, 32);
    set_x(6, -53);
    set_x(7, -115);
    set_x(8, 33);
    set_x(9, 45);
    set_x(10, 109);
    set_x(11, 65);
    set_x(12, -3);
    set_x(13, 63);
    set_x(14, -50);
    set_x(15, 50);
    set_x(16, -122);
    set_x(17, -106);
    set_x(18, 38);
    set_x(19, 8);
    set_x(20, 18);
    set_x(21, 22);
    set_x(22, -86);
    set_x(23, -4);
    set_x(24, 18);
    set_x(25, -64);
    set_x(26, -84);
    set_x(27, 77);
    set_x(28, -93);
    set_x(29, 80);
    set_x(30, 87);
    set_x(31, 17);
    set_x(32, 27);
    set_x(33, -44);
    set_x(34, -55);
    set_x(35, 83);
    set_x(36, 60);
    set_x(37, 83);
    set_x(38, 18);
    set_x(39, -38);
    set_x(40, 66);
    set_x(41, 76);
    set_x(42, 94);
    set_x(43, -48);
    set_x(44, -108);
    set_x(45, -53);
    set_x(46, -112);
    set_x(47, -61);
    set_x(48, 58);
    set_x(49, 68);
    set_x(50, 82);
    set_x(51, -3);
    set_x(52, 19);
    set_x(53, -87);
    set_x(54, 106);
    set_x(55, 114);
    set_x(56, 109);
    set_x(57, 30);
    set_x(58, 58);
    set_x(59, -15);
    set_x(60, -4);
    set_x(61, 106);
    set_x(62, -78);
    set_x(63, 7);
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
    set_x(0, 80);
    set_x(1, -20);
    set_x(2, -119);
    set_x(3, -67);
    set_x(4, 22);
    set_x(5, -117);
    set_x(6, 50);
    set_x(7, 99);
    set_x(8, 32);
    set_x(9, -91);
    set_x(10, -1);
    set_x(11, -26);
    set_x(12, -101);
    set_x(13, 120);
    set_x(14, -93);
    set_x(15, 114);
    set_x(16, -97);
    set_x(17, -101);
    set_x(18, 85);
    set_x(19, -59);
    set_x(20, 25);
    set_x(21, -28);
    set_x(22, -38);
    set_x(23, -24);
    set_x(24, 119);
    set_x(25, 24);
    set_x(26, 60);
    set_x(27, 99);
    set_x(28, -24);
    set_x(29, -3);
    set_x(30, 3);
    set_x(31, 54);
    set_x(32, 4);
    set_x(33, 84);
    set_x(34, -103);
    set_x(35, 24);
    set_x(36, 45);
    set_x(37, 86);
    set_x(38, -25);
    set_x(39, -21);
    set_x(40, -58);
    set_x(41, 94);
    set_x(42, -44);
    set_x(43, -111);
    set_x(44, 121);
    set_x(45, -37);
    set_x(46, -47);
    set_x(47, -82);
    set_x(48, 37);
    set_x(49, 108);
    set_x(50, 47);
    set_x(51, 104);
    set_x(52, -33);
    set_x(53, 7);
    set_x(54, 68);
    set_x(55, 63);
    set_x(56, -15);
    set_x(57, 70);
    set_x(58, -105);
    set_x(59, 82);
    set_x(60, -27);
    set_x(61, 45);
    set_x(62, 16);
    set_x(63, -24);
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
    set_x(0, -42);
    set_x(1, -72);
    set_x(2, -70);
    set_x(3, 75);
    set_x(4, 72);
    set_x(5, 98);
    set_x(6, -68);
    set_x(7, -67);
    set_x(8, 47);
    set_x(9, 62);
    set_x(10, -65);
    set_x(11, -106);
    set_x(12, 96);
    set_x(13, 107);
    set_x(14, -124);
    set_x(15, -52);
    set_x(16, 94);
    set_x(17, -58);
    set_x(18, -20);
    set_x(19, 111);
    set_x(20, -46);
    set_x(21, 23);
    set_x(22, 5);
    set_x(23, 29);
    set_x(24, 24);
    set_x(25, 85);
    set_x(26, 101);
    set_x(27, 62);
    set_x(28, 89);
    set_x(29, -38);
    set_x(30, 64);
    set_x(31, -56);
    set_x(32, -90);
    set_x(33, 20);
    set_x(34, 31);
    set_x(35, 33);
    set_x(36, -32);
    set_x(37, -3);
    set_x(38, 59);
    set_x(39, 102);
    set_x(40, -33);
    set_x(41, 121);
    set_x(42, 1);
    set_x(43, -21);
    set_x(44, -56);
    set_x(45, 12);
    set_x(46, 6);
    set_x(47, -113);
    set_x(48, -99);
    set_x(49, 94);
    set_x(50, 2);
    set_x(51, 12);
    set_x(52, -115);
    set_x(53, 67);
    set_x(54, -47);
    set_x(55, -65);
    set_x(56, 9);
    set_x(57, -61);
    set_x(58, -84);
    set_x(59, 108);
    set_x(60, -93);
    set_x(61, 85);
    set_x(62, 101);
    set_x(63, -75);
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
    set_x(0, 65);
    set_x(1, 2);
    set_x(2, -31);
    set_x(3, 25);
    set_x(4, 50);
    set_x(5, -11);
    set_x(6, 94);
    set_x(7, 74);
    set_x(8, -111);
    set_x(9, 52);
    set_x(10, -104);
    set_x(11, 37);
    set_x(12, 83);
    set_x(13, -3);
    set_x(14, 126);
    set_x(15, 64);
    set_x(16, 125);
    set_x(17, 32);
    set_x(18, 90);
    set_x(19, -15);
    set_x(20, 13);
    set_x(21, 126);
    set_x(22, 0);
    set_x(23, -114);
    set_x(24, -6);
    set_x(25, -46);
    set_x(26, -26);
    set_x(27, -22);
    set_x(28, -109);
    set_x(29, 49);
    set_x(30, -116);
    set_x(31, -82);
    set_x(32, 57);
    set_x(33, -125);
    set_x(34, -95);
    set_x(35, -102);
    set_x(36, -70);
    set_x(37, -35);
    set_x(38, -49);
    set_x(39, -20);
    set_x(40, 61);
    set_x(41, -60);
    set_x(42, 96);
    set_x(43, -100);
    set_x(44, 26);
    set_x(45, -63);
    set_x(46, -91);
    set_x(47, 51);
    set_x(48, 112);
    set_x(49, -44);
    set_x(50, -65);
    set_x(51, -3);
    set_x(52, 45);
    set_x(53, 104);
    set_x(54, 87);
    set_x(55, -67);
    set_x(56, 11);
    set_x(57, -99);
    set_x(58, -21);
    set_x(59, -36);
    set_x(60, -61);
    set_x(61, -124);
    set_x(62, -30);
    set_x(63, 76);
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
    set_x(0, 12);
    set_x(1, -68);
    set_x(2, 103);
    set_x(3, 107);
    set_x(4, 36);
    set_x(5, 3);
    set_x(6, 23);
    set_x(7, -84);
    set_x(8, -84);
    set_x(9, -91);
    set_x(10, -18);
    set_x(11, 68);
    set_x(12, -56);
    set_x(13, 38);
    set_x(14, 50);
    set_x(15, 47);
    set_x(16, 96);
    set_x(17, -28);
    set_x(18, -8);
    set_x(19, 45);
    set_x(20, -7);
    set_x(21, 24);
    set_x(22, -128);
    set_x(23, -7);
    set_x(24, 43);
    set_x(25, 125);
    set_x(26, 34);
    set_x(27, 126);
    set_x(28, 20);
    set_x(29, -35);
    set_x(30, 94);
    set_x(31, -24);
    set_x(32, 36);
    set_x(33, -56);
    set_x(34, -102);
    set_x(35, -49);
    set_x(36, -2);
    set_x(37, -68);
    set_x(38, 25);
    set_x(39, 73);
    set_x(40, -78);
    set_x(41, -39);
    set_x(42, -25);
    set_x(43, -122);
    set_x(44, 64);
    set_x(45, 121);
    set_x(46, 123);
    set_x(47, 54);
    set_x(48, -113);
    set_x(49, 102);
    set_x(50, 113);
    set_x(51, 30);
    set_x(52, -6);
    set_x(53, -93);
    set_x(54, 26);
    set_x(55, 64);
    set_x(56, -34);
    set_x(57, 43);
    set_x(58, -12);
    set_x(59, -73);
    set_x(60, 24);
    set_x(61, 33);
    set_x(62, 15);
    set_x(63, 38);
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
    set_x(0, -58);
    set_x(1, 119);
    set_x(2, -25);
    set_x(3, -32);
    set_x(4, -78);
    set_x(5, 98);
    set_x(6, -99);
    set_x(7, 122);
    set_x(8, -94);
    set_x(9, 95);
    set_x(10, -85);
    set_x(11, -77);
    set_x(12, -29);
    set_x(13, 59);
    set_x(14, 22);
    set_x(15, 59);
    set_x(16, -118);
    set_x(17, -74);
    set_x(18, 48);
    set_x(19, -122);
    set_x(20, 41);
    set_x(21, -51);
    set_x(22, -8);
    set_x(23, -13);
    set_x(24, 11);
    set_x(25, 112);
    set_x(26, 24);
    set_x(27, 80);
    set_x(28, 3);
    set_x(29, -54);
    set_x(30, 15);
    set_x(31, -70);
    set_x(32, 106);
    set_x(33, -4);
    set_x(34, 100);
    set_x(35, -12);
    set_x(36, -16);
    set_x(37, -20);
    set_x(38, 127);
    set_x(39, 51);
    set_x(40, 3);
    set_x(41, 97);
    set_x(42, -47);
    set_x(43, -82);
    set_x(44, 33);
    set_x(45, -91);
    set_x(46, 123);
    set_x(47, 0);
    set_x(48, 48);
    set_x(49, 12);
    set_x(50, 57);
    set_x(51, 102);
    set_x(52, 49);
    set_x(53, -83);
    set_x(54, -103);
    set_x(55, 24);
    set_x(56, -22);
    set_x(57, 39);
    set_x(58, 55);
    set_x(59, 110);
    set_x(60, 93);
    set_x(61, 123);
    set_x(62, 90);
    set_x(63, 16);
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
    set_x(0, -18);
    set_x(1, -41);
    set_x(2, -10);
    set_x(3, -120);
    set_x(4, -1);
    set_x(5, -17);
    set_x(6, 98);
    set_x(7, -36);
    set_x(8, -122);
    set_x(9, -4);
    set_x(10, 69);
    set_x(11, -126);
    set_x(12, -23);
    set_x(13, -60);
    set_x(14, -89);
    set_x(15, -33);
    set_x(16, -58);
    set_x(17, -23);
    set_x(18, 81);
    set_x(19, 2);
    set_x(20, -99);
    set_x(21, -22);
    set_x(22, -120);
    set_x(23, 85);
    set_x(24, 31);
    set_x(25, 105);
    set_x(26, 92);
    set_x(27, 8);
    set_x(28, -34);
    set_x(29, -86);
    set_x(30, 104);
    set_x(31, -63);
    set_x(32, 6);
    set_x(33, -121);
    set_x(34, 16);
    set_x(35, -23);
    set_x(36, 62);
    set_x(37, -121);
    set_x(38, -16);
    set_x(39, 10);
    set_x(40, -77);
    set_x(41, -54);
    set_x(42, -13);
    set_x(43, 50);
    set_x(44, -51);
    set_x(45, -84);
    set_x(46, -126);
    set_x(47, -22);
    set_x(48, -103);
    set_x(49, 30);
    set_x(50, 105);
    set_x(51, -118);
    set_x(52, -91);
    set_x(53, 31);
    set_x(54, 127);
    set_x(55, -95);
    set_x(56, 50);
    set_x(57, -21);
    set_x(58, -91);
    set_x(59, 80);
    set_x(60, -82);
    set_x(61, 122);
    set_x(62, 14);
    set_x(63, -108);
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
