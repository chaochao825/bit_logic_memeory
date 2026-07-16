`timescale 1ns/1ps
module tb_ft_c05_l0_dn_t16_h93f4e500;
  localparam int XW = 8;
  localparam int ACCW = 32;
  localparam int N = 64;
  localparam int M = 16;
  logic signed [N*XW-1:0] i_x_flat;
  logic signed [M*ACCW-1:0] y_direct;
  logic signed [M*ACCW-1:0] y_pair;
  logic signed [M*ACCW-1:0] y_cse;

  ft_c05_l0_dn_t16_h93f4e500_direct u_direct (
      .i_x_flat(i_x_flat),
      .o_y_flat(y_direct)
  );
  ft_c05_l0_dn_t16_h93f4e500_copyneg u_pair (
      .i_x_flat(i_x_flat),
      .o_y_flat(y_pair)
  );
  ft_c05_l0_dn_t16_h93f4e500_signed_cse u_cse (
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
            0: expected_y = -32'sd889;
            1: expected_y = 32'sd1143;
            2: expected_y = 32'sd762;
            3: expected_y = 32'sd127;
            4: expected_y = -32'sd381;
            5: expected_y = 32'sd381;
            6: expected_y = -32'sd508;
            7: expected_y = -32'sd1524;
            8: expected_y = 32'sd127;
            9: expected_y = -32'sd889;
            10: expected_y = -32'sd381;
            11: expected_y = 32'sd254;
            12: expected_y = -32'sd508;
            13: expected_y = 32'sd1143;
            14: expected_y = -32'sd1016;
            15: expected_y = 32'sd0;
            default: expected_y = '0;
          endcase
        end
        2: begin
          case (row)
            0: expected_y = 32'sd896;
            1: expected_y = -32'sd1152;
            2: expected_y = -32'sd768;
            3: expected_y = -32'sd128;
            4: expected_y = 32'sd384;
            5: expected_y = -32'sd384;
            6: expected_y = 32'sd512;
            7: expected_y = 32'sd1536;
            8: expected_y = -32'sd128;
            9: expected_y = 32'sd896;
            10: expected_y = 32'sd384;
            11: expected_y = -32'sd256;
            12: expected_y = 32'sd512;
            13: expected_y = -32'sd1152;
            14: expected_y = 32'sd1024;
            15: expected_y = 32'sd0;
            default: expected_y = '0;
          endcase
        end
        3: begin
          case (row)
            0: expected_y = 32'sd1406;
            1: expected_y = 32'sd888;
            2: expected_y = -32'sd1023;
            3: expected_y = -32'sd1148;
            4: expected_y = -32'sd636;
            5: expected_y = 32'sd381;
            6: expected_y = 32'sd1022;
            7: expected_y = 32'sd1281;
            8: expected_y = -32'sd1403;
            9: expected_y = 32'sd641;
            10: expected_y = 32'sd384;
            11: expected_y = -32'sd1531;
            12: expected_y = -32'sd508;
            13: expected_y = -32'sd1152;
            14: expected_y = -32'sd761;
            15: expected_y = 32'sd255;
            default: expected_y = '0;
          endcase
        end
        4: begin
          case (row)
            0: expected_y = -32'sd107;
            1: expected_y = -32'sd75;
            2: expected_y = 32'sd166;
            3: expected_y = 32'sd166;
            4: expected_y = 32'sd32;
            5: expected_y = -32'sd107;
            6: expected_y = 32'sd198;
            7: expected_y = -32'sd43;
            8: expected_y = -32'sd198;
            9: expected_y = 32'sd0;
            10: expected_y = -32'sd198;
            11: expected_y = -32'sd48;
            12: expected_y = 32'sd123;
            13: expected_y = -32'sd43;
            14: expected_y = -32'sd139;
            15: expected_y = 32'sd43;
            default: expected_y = '0;
          endcase
        end
        5: begin
          case (row)
            0: expected_y = -32'sd515;
            1: expected_y = -32'sd864;
            2: expected_y = 32'sd215;
            3: expected_y = -32'sd576;
            4: expected_y = -32'sd217;
            5: expected_y = -32'sd147;
            6: expected_y = 32'sd300;
            7: expected_y = -32'sd339;
            8: expected_y = 32'sd165;
            9: expected_y = 32'sd199;
            10: expected_y = 32'sd541;
            11: expected_y = 32'sd877;
            12: expected_y = 32'sd234;
            13: expected_y = 32'sd158;
            14: expected_y = 32'sd356;
            15: expected_y = -32'sd225;
            default: expected_y = '0;
          endcase
        end
        6: begin
          case (row)
            0: expected_y = -32'sd299;
            1: expected_y = -32'sd595;
            2: expected_y = -32'sd281;
            3: expected_y = -32'sd210;
            4: expected_y = 32'sd122;
            5: expected_y = -32'sd757;
            6: expected_y = -32'sd6;
            7: expected_y = 32'sd860;
            8: expected_y = -32'sd127;
            9: expected_y = -32'sd478;
            10: expected_y = -32'sd811;
            11: expected_y = -32'sd355;
            12: expected_y = 32'sd444;
            13: expected_y = 32'sd222;
            14: expected_y = -32'sd128;
            15: expected_y = 32'sd268;
            default: expected_y = '0;
          endcase
        end
        7: begin
          case (row)
            0: expected_y = 32'sd448;
            1: expected_y = 32'sd684;
            2: expected_y = -32'sd65;
            3: expected_y = -32'sd96;
            4: expected_y = 32'sd508;
            5: expected_y = 32'sd581;
            6: expected_y = -32'sd299;
            7: expected_y = 32'sd293;
            8: expected_y = 32'sd270;
            9: expected_y = -32'sd189;
            10: expected_y = -32'sd731;
            11: expected_y = -32'sd70;
            12: expected_y = 32'sd56;
            13: expected_y = 32'sd872;
            14: expected_y = 32'sd898;
            15: expected_y = 32'sd499;
            default: expected_y = '0;
          endcase
        end
        8: begin
          case (row)
            0: expected_y = -32'sd397;
            1: expected_y = -32'sd758;
            2: expected_y = 32'sd221;
            3: expected_y = -32'sd249;
            4: expected_y = 32'sd775;
            5: expected_y = 32'sd166;
            6: expected_y = 32'sd772;
            7: expected_y = -32'sd163;
            8: expected_y = -32'sd438;
            9: expected_y = 32'sd790;
            10: expected_y = 32'sd496;
            11: expected_y = 32'sd42;
            12: expected_y = -32'sd392;
            13: expected_y = -32'sd200;
            14: expected_y = 32'sd832;
            15: expected_y = -32'sd172;
            default: expected_y = '0;
          endcase
        end
        9: begin
          case (row)
            0: expected_y = -32'sd864;
            1: expected_y = -32'sd874;
            2: expected_y = 32'sd837;
            3: expected_y = 32'sd397;
            4: expected_y = -32'sd134;
            5: expected_y = -32'sd201;
            6: expected_y = 32'sd610;
            7: expected_y = -32'sd451;
            8: expected_y = -32'sd673;
            9: expected_y = -32'sd171;
            10: expected_y = -32'sd38;
            11: expected_y = 32'sd109;
            12: expected_y = -32'sd538;
            13: expected_y = -32'sd399;
            14: expected_y = -32'sd79;
            15: expected_y = 32'sd459;
            default: expected_y = '0;
          endcase
        end
        10: begin
          case (row)
            0: expected_y = 32'sd181;
            1: expected_y = 32'sd859;
            2: expected_y = 32'sd619;
            3: expected_y = 32'sd131;
            4: expected_y = -32'sd662;
            5: expected_y = -32'sd437;
            6: expected_y = -32'sd195;
            7: expected_y = -32'sd7;
            8: expected_y = -32'sd202;
            9: expected_y = -32'sd864;
            10: expected_y = 32'sd404;
            11: expected_y = -32'sd151;
            12: expected_y = -32'sd258;
            13: expected_y = -32'sd8;
            14: expected_y = -32'sd85;
            15: expected_y = 32'sd222;
            default: expected_y = '0;
          endcase
        end
        11: begin
          case (row)
            0: expected_y = -32'sd100;
            1: expected_y = 32'sd140;
            2: expected_y = 32'sd586;
            3: expected_y = 32'sd422;
            4: expected_y = 32'sd699;
            5: expected_y = 32'sd28;
            6: expected_y = -32'sd744;
            7: expected_y = 32'sd320;
            8: expected_y = -32'sd1082;
            9: expected_y = -32'sd1;
            10: expected_y = -32'sd324;
            11: expected_y = -32'sd820;
            12: expected_y = 32'sd169;
            13: expected_y = -32'sd136;
            14: expected_y = -32'sd147;
            15: expected_y = 32'sd371;
            default: expected_y = '0;
          endcase
        end
        12: begin
          case (row)
            0: expected_y = -32'sd249;
            1: expected_y = 32'sd325;
            2: expected_y = 32'sd63;
            3: expected_y = -32'sd353;
            4: expected_y = -32'sd499;
            5: expected_y = 32'sd299;
            6: expected_y = -32'sd458;
            7: expected_y = 32'sd417;
            8: expected_y = 32'sd167;
            9: expected_y = -32'sd78;
            10: expected_y = 32'sd374;
            11: expected_y = -32'sd160;
            12: expected_y = 32'sd399;
            13: expected_y = -32'sd112;
            14: expected_y = -32'sd498;
            15: expected_y = -32'sd934;
            default: expected_y = '0;
          endcase
        end
        13: begin
          case (row)
            0: expected_y = -32'sd751;
            1: expected_y = 32'sd186;
            2: expected_y = 32'sd163;
            3: expected_y = -32'sd463;
            4: expected_y = -32'sd234;
            5: expected_y = -32'sd477;
            6: expected_y = 32'sd156;
            7: expected_y = -32'sd559;
            8: expected_y = 32'sd234;
            9: expected_y = -32'sd288;
            10: expected_y = -32'sd197;
            11: expected_y = 32'sd340;
            12: expected_y = 32'sd773;
            13: expected_y = -32'sd262;
            14: expected_y = 32'sd860;
            15: expected_y = 32'sd347;
            default: expected_y = '0;
          endcase
        end
        14: begin
          case (row)
            0: expected_y = 32'sd129;
            1: expected_y = -32'sd132;
            2: expected_y = -32'sd425;
            3: expected_y = -32'sd91;
            4: expected_y = 32'sd343;
            5: expected_y = 32'sd373;
            6: expected_y = -32'sd130;
            7: expected_y = -32'sd25;
            8: expected_y = -32'sd95;
            9: expected_y = -32'sd814;
            10: expected_y = -32'sd123;
            11: expected_y = 32'sd508;
            12: expected_y = 32'sd691;
            13: expected_y = -32'sd311;
            14: expected_y = -32'sd612;
            15: expected_y = 32'sd142;
            default: expected_y = '0;
          endcase
        end
        15: begin
          case (row)
            0: expected_y = -32'sd695;
            1: expected_y = -32'sd856;
            2: expected_y = 32'sd482;
            3: expected_y = -32'sd385;
            4: expected_y = -32'sd100;
            5: expected_y = 32'sd53;
            6: expected_y = -32'sd510;
            7: expected_y = -32'sd3;
            8: expected_y = -32'sd220;
            9: expected_y = 32'sd317;
            10: expected_y = 32'sd534;
            11: expected_y = 32'sd240;
            12: expected_y = 32'sd496;
            13: expected_y = -32'sd87;
            14: expected_y = 32'sd243;
            15: expected_y = -32'sd788;
            default: expected_y = '0;
          endcase
        end
        16: begin
          case (row)
            0: expected_y = -32'sd80;
            1: expected_y = -32'sd261;
            2: expected_y = 32'sd140;
            3: expected_y = -32'sd40;
            4: expected_y = -32'sd265;
            5: expected_y = -32'sd286;
            6: expected_y = 32'sd253;
            7: expected_y = -32'sd45;
            8: expected_y = 32'sd27;
            9: expected_y = 32'sd424;
            10: expected_y = 32'sd277;
            11: expected_y = 32'sd375;
            12: expected_y = -32'sd26;
            13: expected_y = -32'sd506;
            14: expected_y = 32'sd267;
            15: expected_y = 32'sd678;
            default: expected_y = '0;
          endcase
        end
        17: begin
          case (row)
            0: expected_y = 32'sd30;
            1: expected_y = -32'sd672;
            2: expected_y = 32'sd505;
            3: expected_y = -32'sd342;
            4: expected_y = 32'sd634;
            5: expected_y = 32'sd263;
            6: expected_y = 32'sd525;
            7: expected_y = -32'sd14;
            8: expected_y = -32'sd934;
            9: expected_y = 32'sd648;
            10: expected_y = 32'sd241;
            11: expected_y = 32'sd13;
            12: expected_y = -32'sd590;
            13: expected_y = 32'sd309;
            14: expected_y = 32'sd323;
            15: expected_y = 32'sd209;
            default: expected_y = '0;
          endcase
        end
        18: begin
          case (row)
            0: expected_y = -32'sd633;
            1: expected_y = -32'sd272;
            2: expected_y = 32'sd53;
            3: expected_y = 32'sd27;
            4: expected_y = 32'sd748;
            5: expected_y = -32'sd683;
            6: expected_y = -32'sd510;
            7: expected_y = -32'sd649;
            8: expected_y = -32'sd187;
            9: expected_y = 32'sd392;
            10: expected_y = 32'sd555;
            11: expected_y = -32'sd422;
            12: expected_y = 32'sd244;
            13: expected_y = -32'sd771;
            14: expected_y = -32'sd196;
            15: expected_y = -32'sd320;
            default: expected_y = '0;
          endcase
        end
        19: begin
          case (row)
            0: expected_y = 32'sd149;
            1: expected_y = 32'sd583;
            2: expected_y = -32'sd414;
            3: expected_y = 32'sd607;
            4: expected_y = -32'sd4;
            5: expected_y = 32'sd260;
            6: expected_y = -32'sd5;
            7: expected_y = 32'sd220;
            8: expected_y = -32'sd984;
            9: expected_y = -32'sd696;
            10: expected_y = -32'sd379;
            11: expected_y = -32'sd544;
            12: expected_y = 32'sd700;
            13: expected_y = -32'sd175;
            14: expected_y = -32'sd110;
            15: expected_y = 32'sd533;
            default: expected_y = '0;
          endcase
        end
        20: begin
          case (row)
            0: expected_y = -32'sd358;
            1: expected_y = -32'sd61;
            2: expected_y = 32'sd177;
            3: expected_y = -32'sd225;
            4: expected_y = -32'sd188;
            5: expected_y = 32'sd67;
            6: expected_y = 32'sd76;
            7: expected_y = -32'sd796;
            8: expected_y = -32'sd125;
            9: expected_y = -32'sd1252;
            10: expected_y = 32'sd368;
            11: expected_y = 32'sd292;
            12: expected_y = 32'sd291;
            13: expected_y = 32'sd532;
            14: expected_y = -32'sd86;
            15: expected_y = -32'sd779;
            default: expected_y = '0;
          endcase
        end
        21: begin
          case (row)
            0: expected_y = -32'sd395;
            1: expected_y = -32'sd849;
            2: expected_y = -32'sd767;
            3: expected_y = 32'sd312;
            4: expected_y = -32'sd338;
            5: expected_y = 32'sd574;
            6: expected_y = 32'sd535;
            7: expected_y = 32'sd208;
            8: expected_y = 32'sd31;
            9: expected_y = 32'sd123;
            10: expected_y = 32'sd1034;
            11: expected_y = 32'sd215;
            12: expected_y = 32'sd243;
            13: expected_y = -32'sd328;
            14: expected_y = -32'sd127;
            15: expected_y = 32'sd138;
            default: expected_y = '0;
          endcase
        end
        22: begin
          case (row)
            0: expected_y = 32'sd311;
            1: expected_y = 32'sd201;
            2: expected_y = -32'sd403;
            3: expected_y = -32'sd801;
            4: expected_y = -32'sd582;
            5: expected_y = -32'sd221;
            6: expected_y = -32'sd290;
            7: expected_y = 32'sd582;
            8: expected_y = -32'sd344;
            9: expected_y = 32'sd166;
            10: expected_y = -32'sd141;
            11: expected_y = 32'sd693;
            12: expected_y = -32'sd9;
            13: expected_y = -32'sd26;
            14: expected_y = -32'sd700;
            15: expected_y = -32'sd633;
            default: expected_y = '0;
          endcase
        end
        23: begin
          case (row)
            0: expected_y = 32'sd165;
            1: expected_y = 32'sd538;
            2: expected_y = -32'sd6;
            3: expected_y = 32'sd396;
            4: expected_y = 32'sd438;
            5: expected_y = -32'sd145;
            6: expected_y = -32'sd994;
            7: expected_y = -32'sd550;
            8: expected_y = 32'sd463;
            9: expected_y = 32'sd58;
            10: expected_y = 32'sd416;
            11: expected_y = -32'sd214;
            12: expected_y = 32'sd84;
            13: expected_y = -32'sd352;
            14: expected_y = -32'sd460;
            15: expected_y = -32'sd353;
            default: expected_y = '0;
          endcase
        end
        24: begin
          case (row)
            0: expected_y = -32'sd1310;
            1: expected_y = -32'sd442;
            2: expected_y = 32'sd1509;
            3: expected_y = -32'sd499;
            4: expected_y = 32'sd651;
            5: expected_y = 32'sd159;
            6: expected_y = -32'sd679;
            7: expected_y = -32'sd324;
            8: expected_y = -32'sd391;
            9: expected_y = -32'sd493;
            10: expected_y = 32'sd306;
            11: expected_y = 32'sd207;
            12: expected_y = 32'sd333;
            13: expected_y = -32'sd1380;
            14: expected_y = -32'sd450;
            15: expected_y = 32'sd496;
            default: expected_y = '0;
          endcase
        end
        25: begin
          case (row)
            0: expected_y = 32'sd259;
            1: expected_y = -32'sd263;
            2: expected_y = -32'sd414;
            3: expected_y = 32'sd221;
            4: expected_y = -32'sd530;
            5: expected_y = 32'sd315;
            6: expected_y = 32'sd499;
            7: expected_y = -32'sd475;
            8: expected_y = -32'sd275;
            9: expected_y = 32'sd116;
            10: expected_y = 32'sd86;
            11: expected_y = 32'sd264;
            12: expected_y = -32'sd806;
            13: expected_y = 32'sd324;
            14: expected_y = 32'sd1;
            15: expected_y = 32'sd641;
            default: expected_y = '0;
          endcase
        end
        26: begin
          case (row)
            0: expected_y = 32'sd242;
            1: expected_y = 32'sd120;
            2: expected_y = 32'sd398;
            3: expected_y = 32'sd454;
            4: expected_y = -32'sd241;
            5: expected_y = 32'sd170;
            6: expected_y = 32'sd492;
            7: expected_y = -32'sd489;
            8: expected_y = -32'sd465;
            9: expected_y = -32'sd64;
            10: expected_y = -32'sd470;
            11: expected_y = 32'sd363;
            12: expected_y = -32'sd415;
            13: expected_y = 32'sd634;
            14: expected_y = 32'sd106;
            15: expected_y = 32'sd255;
            default: expected_y = '0;
          endcase
        end
        27: begin
          case (row)
            0: expected_y = -32'sd443;
            1: expected_y = 32'sd199;
            2: expected_y = 32'sd299;
            3: expected_y = 32'sd123;
            4: expected_y = -32'sd498;
            5: expected_y = 32'sd41;
            6: expected_y = -32'sd59;
            7: expected_y = 32'sd54;
            8: expected_y = -32'sd757;
            9: expected_y = -32'sd573;
            10: expected_y = 32'sd1054;
            11: expected_y = 32'sd5;
            12: expected_y = 32'sd279;
            13: expected_y = 32'sd903;
            14: expected_y = 32'sd1012;
            15: expected_y = 32'sd24;
            default: expected_y = '0;
          endcase
        end
        28: begin
          case (row)
            0: expected_y = 32'sd705;
            1: expected_y = 32'sd415;
            2: expected_y = -32'sd322;
            3: expected_y = 32'sd922;
            4: expected_y = -32'sd358;
            5: expected_y = 32'sd807;
            6: expected_y = 32'sd232;
            7: expected_y = -32'sd971;
            8: expected_y = 32'sd239;
            9: expected_y = 32'sd503;
            10: expected_y = -32'sd276;
            11: expected_y = 32'sd152;
            12: expected_y = -32'sd708;
            13: expected_y = -32'sd89;
            14: expected_y = 32'sd887;
            15: expected_y = 32'sd719;
            default: expected_y = '0;
          endcase
        end
        29: begin
          case (row)
            0: expected_y = 32'sd35;
            1: expected_y = -32'sd539;
            2: expected_y = -32'sd62;
            3: expected_y = 32'sd853;
            4: expected_y = -32'sd222;
            5: expected_y = -32'sd76;
            6: expected_y = 32'sd419;
            7: expected_y = -32'sd106;
            8: expected_y = 32'sd276;
            9: expected_y = 32'sd193;
            10: expected_y = 32'sd152;
            11: expected_y = -32'sd16;
            12: expected_y = 32'sd54;
            13: expected_y = -32'sd974;
            14: expected_y = -32'sd211;
            15: expected_y = 32'sd64;
            default: expected_y = '0;
          endcase
        end
        30: begin
          case (row)
            0: expected_y = 32'sd269;
            1: expected_y = 32'sd67;
            2: expected_y = 32'sd428;
            3: expected_y = -32'sd318;
            4: expected_y = 32'sd63;
            5: expected_y = -32'sd312;
            6: expected_y = -32'sd178;
            7: expected_y = 32'sd710;
            8: expected_y = -32'sd134;
            9: expected_y = -32'sd152;
            10: expected_y = -32'sd141;
            11: expected_y = -32'sd256;
            12: expected_y = 32'sd164;
            13: expected_y = 32'sd86;
            14: expected_y = -32'sd388;
            15: expected_y = -32'sd447;
            default: expected_y = '0;
          endcase
        end
        31: begin
          case (row)
            0: expected_y = -32'sd947;
            1: expected_y = 32'sd186;
            2: expected_y = -32'sd104;
            3: expected_y = 32'sd148;
            4: expected_y = 32'sd280;
            5: expected_y = 32'sd43;
            6: expected_y = -32'sd60;
            7: expected_y = -32'sd354;
            8: expected_y = -32'sd15;
            9: expected_y = 32'sd158;
            10: expected_y = 32'sd109;
            11: expected_y = 32'sd18;
            12: expected_y = -32'sd181;
            13: expected_y = 32'sd80;
            14: expected_y = 32'sd312;
            15: expected_y = -32'sd356;
            default: expected_y = '0;
          endcase
        end
        32: begin
          case (row)
            0: expected_y = -32'sd141;
            1: expected_y = -32'sd187;
            2: expected_y = 32'sd90;
            3: expected_y = 32'sd821;
            4: expected_y = 32'sd506;
            5: expected_y = 32'sd106;
            6: expected_y = -32'sd433;
            7: expected_y = 32'sd104;
            8: expected_y = -32'sd250;
            9: expected_y = -32'sd107;
            10: expected_y = 32'sd476;
            11: expected_y = -32'sd838;
            12: expected_y = 32'sd439;
            13: expected_y = 32'sd247;
            14: expected_y = -32'sd1008;
            15: expected_y = 32'sd303;
            default: expected_y = '0;
          endcase
        end
        33: begin
          case (row)
            0: expected_y = -32'sd614;
            1: expected_y = -32'sd69;
            2: expected_y = -32'sd422;
            3: expected_y = 32'sd871;
            4: expected_y = -32'sd499;
            5: expected_y = 32'sd308;
            6: expected_y = 32'sd839;
            7: expected_y = -32'sd1033;
            8: expected_y = -32'sd500;
            9: expected_y = -32'sd334;
            10: expected_y = 32'sd428;
            11: expected_y = 32'sd391;
            12: expected_y = -32'sd21;
            13: expected_y = -32'sd14;
            14: expected_y = 32'sd1146;
            15: expected_y = -32'sd165;
            default: expected_y = '0;
          endcase
        end
        34: begin
          case (row)
            0: expected_y = 32'sd1211;
            1: expected_y = 32'sd268;
            2: expected_y = -32'sd30;
            3: expected_y = 32'sd186;
            4: expected_y = -32'sd500;
            5: expected_y = 32'sd426;
            6: expected_y = -32'sd164;
            7: expected_y = -32'sd293;
            8: expected_y = 32'sd564;
            9: expected_y = -32'sd256;
            10: expected_y = -32'sd266;
            11: expected_y = 32'sd327;
            12: expected_y = -32'sd1107;
            13: expected_y = 32'sd338;
            14: expected_y = -32'sd426;
            15: expected_y = 32'sd44;
            default: expected_y = '0;
          endcase
        end
        35: begin
          case (row)
            0: expected_y = -32'sd9;
            1: expected_y = -32'sd567;
            2: expected_y = 32'sd380;
            3: expected_y = 32'sd648;
            4: expected_y = -32'sd429;
            5: expected_y = -32'sd253;
            6: expected_y = -32'sd401;
            7: expected_y = -32'sd1058;
            8: expected_y = -32'sd434;
            9: expected_y = 32'sd111;
            10: expected_y = -32'sd346;
            11: expected_y = 32'sd1176;
            12: expected_y = -32'sd138;
            13: expected_y = 32'sd222;
            14: expected_y = -32'sd143;
            15: expected_y = -32'sd31;
            default: expected_y = '0;
          endcase
        end
        36: begin
          case (row)
            0: expected_y = 32'sd120;
            1: expected_y = 32'sd218;
            2: expected_y = 32'sd3;
            3: expected_y = -32'sd340;
            4: expected_y = -32'sd1069;
            5: expected_y = -32'sd541;
            6: expected_y = -32'sd159;
            7: expected_y = 32'sd356;
            8: expected_y = 32'sd225;
            9: expected_y = -32'sd86;
            10: expected_y = 32'sd998;
            11: expected_y = 32'sd199;
            12: expected_y = 32'sd952;
            13: expected_y = -32'sd271;
            14: expected_y = -32'sd257;
            15: expected_y = -32'sd436;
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
    set_x(19, 0);
    set_x(20, 0);
    set_x(21, 0);
    set_x(22, 0);
    set_x(23, 0);
    set_x(24, 0);
    set_x(25, 0);
    set_x(26, 0);
    set_x(27, 0);
    set_x(28, -18);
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
    set_x(40, 123);
    set_x(41, 0);
    set_x(42, 0);
    set_x(43, 0);
    set_x(44, 0);
    set_x(45, 0);
    set_x(46, 0);
    set_x(47, 0);
    set_x(48, 0);
    set_x(49, 75);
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
    set_x(63, 91);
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
    set_x(0, 36);
    set_x(1, -128);
    set_x(2, -117);
    set_x(3, -96);
    set_x(4, 0);
    set_x(5, 13);
    set_x(6, 55);
    set_x(7, -61);
    set_x(8, 87);
    set_x(9, 76);
    set_x(10, 20);
    set_x(11, -124);
    set_x(12, -66);
    set_x(13, -127);
    set_x(14, -66);
    set_x(15, 41);
    set_x(16, 123);
    set_x(17, 63);
    set_x(18, -25);
    set_x(19, 72);
    set_x(20, -95);
    set_x(21, 36);
    set_x(22, -10);
    set_x(23, -35);
    set_x(24, -102);
    set_x(25, -8);
    set_x(26, -76);
    set_x(27, -91);
    set_x(28, -51);
    set_x(29, 17);
    set_x(30, -65);
    set_x(31, 11);
    set_x(32, 12);
    set_x(33, -103);
    set_x(34, 31);
    set_x(35, -60);
    set_x(36, -76);
    set_x(37, -54);
    set_x(38, -82);
    set_x(39, -23);
    set_x(40, -25);
    set_x(41, 101);
    set_x(42, 83);
    set_x(43, 31);
    set_x(44, -106);
    set_x(45, -106);
    set_x(46, -76);
    set_x(47, -80);
    set_x(48, -126);
    set_x(49, 25);
    set_x(50, -54);
    set_x(51, 101);
    set_x(52, 23);
    set_x(53, 69);
    set_x(54, 31);
    set_x(55, 26);
    set_x(56, 98);
    set_x(57, -101);
    set_x(58, -35);
    set_x(59, 43);
    set_x(60, -13);
    set_x(61, -1);
    set_x(62, 116);
    set_x(63, -97);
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
    set_x(0, 39);
    set_x(1, -113);
    set_x(2, 14);
    set_x(3, -22);
    set_x(4, -23);
    set_x(5, -73);
    set_x(6, -126);
    set_x(7, 33);
    set_x(8, -66);
    set_x(9, -105);
    set_x(10, 16);
    set_x(11, 90);
    set_x(12, -41);
    set_x(13, 75);
    set_x(14, -96);
    set_x(15, -123);
    set_x(16, -4);
    set_x(17, 60);
    set_x(18, 66);
    set_x(19, -92);
    set_x(20, -88);
    set_x(21, -96);
    set_x(22, -126);
    set_x(23, -24);
    set_x(24, -55);
    set_x(25, 6);
    set_x(26, 46);
    set_x(27, 58);
    set_x(28, -108);
    set_x(29, 58);
    set_x(30, -71);
    set_x(31, -4);
    set_x(32, 72);
    set_x(33, -123);
    set_x(34, 91);
    set_x(35, 40);
    set_x(36, 68);
    set_x(37, 127);
    set_x(38, 51);
    set_x(39, -104);
    set_x(40, 104);
    set_x(41, 85);
    set_x(42, 92);
    set_x(43, 85);
    set_x(44, -104);
    set_x(45, 9);
    set_x(46, -99);
    set_x(47, 61);
    set_x(48, 59);
    set_x(49, -83);
    set_x(50, 66);
    set_x(51, -68);
    set_x(52, 83);
    set_x(53, -37);
    set_x(54, 27);
    set_x(55, -16);
    set_x(56, -96);
    set_x(57, -79);
    set_x(58, 3);
    set_x(59, -126);
    set_x(60, -67);
    set_x(61, -64);
    set_x(62, -5);
    set_x(63, 82);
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
    set_x(0, -121);
    set_x(1, -102);
    set_x(2, -107);
    set_x(3, -57);
    set_x(4, -63);
    set_x(5, -71);
    set_x(6, 64);
    set_x(7, 115);
    set_x(8, 20);
    set_x(9, 86);
    set_x(10, 21);
    set_x(11, 35);
    set_x(12, 86);
    set_x(13, -75);
    set_x(14, -6);
    set_x(15, -29);
    set_x(16, 88);
    set_x(17, -20);
    set_x(18, 120);
    set_x(19, 88);
    set_x(20, -108);
    set_x(21, 36);
    set_x(22, 22);
    set_x(23, -22);
    set_x(24, -90);
    set_x(25, -13);
    set_x(26, -119);
    set_x(27, 115);
    set_x(28, 97);
    set_x(29, -11);
    set_x(30, 108);
    set_x(31, -21);
    set_x(32, -70);
    set_x(33, 104);
    set_x(34, 55);
    set_x(35, 99);
    set_x(36, -76);
    set_x(37, -55);
    set_x(38, 90);
    set_x(39, -51);
    set_x(40, 23);
    set_x(41, 112);
    set_x(42, -65);
    set_x(43, 89);
    set_x(44, 99);
    set_x(45, 98);
    set_x(46, 115);
    set_x(47, 3);
    set_x(48, 77);
    set_x(49, 32);
    set_x(50, -123);
    set_x(51, 69);
    set_x(52, 106);
    set_x(53, 30);
    set_x(54, -97);
    set_x(55, -8);
    set_x(56, 89);
    set_x(57, -24);
    set_x(58, 111);
    set_x(59, -10);
    set_x(60, 0);
    set_x(61, 99);
    set_x(62, 38);
    set_x(63, -128);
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
    set_x(0, -85);
    set_x(1, -108);
    set_x(2, -71);
    set_x(3, -19);
    set_x(4, -72);
    set_x(5, -109);
    set_x(6, -1);
    set_x(7, 15);
    set_x(8, 88);
    set_x(9, -17);
    set_x(10, 78);
    set_x(11, -109);
    set_x(12, -114);
    set_x(13, -40);
    set_x(14, 29);
    set_x(15, 32);
    set_x(16, -17);
    set_x(17, 93);
    set_x(18, -26);
    set_x(19, 117);
    set_x(20, 35);
    set_x(21, 28);
    set_x(22, -126);
    set_x(23, -21);
    set_x(24, 73);
    set_x(25, 8);
    set_x(26, -55);
    set_x(27, 105);
    set_x(28, -78);
    set_x(29, -113);
    set_x(30, 2);
    set_x(31, 49);
    set_x(32, -96);
    set_x(33, 110);
    set_x(34, -102);
    set_x(35, 64);
    set_x(36, -88);
    set_x(37, -36);
    set_x(38, 69);
    set_x(39, -78);
    set_x(40, -108);
    set_x(41, -104);
    set_x(42, -30);
    set_x(43, -8);
    set_x(44, -5);
    set_x(45, 9);
    set_x(46, 109);
    set_x(47, 32);
    set_x(48, 63);
    set_x(49, -11);
    set_x(50, 112);
    set_x(51, -52);
    set_x(52, -77);
    set_x(53, 83);
    set_x(54, 91);
    set_x(55, -35);
    set_x(56, -36);
    set_x(57, -66);
    set_x(58, -93);
    set_x(59, -25);
    set_x(60, 16);
    set_x(61, -109);
    set_x(62, -125);
    set_x(63, -116);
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
    set_x(0, 127);
    set_x(1, -101);
    set_x(2, -49);
    set_x(3, 81);
    set_x(4, 48);
    set_x(5, 0);
    set_x(6, 11);
    set_x(7, -33);
    set_x(8, 106);
    set_x(9, 92);
    set_x(10, 32);
    set_x(11, -109);
    set_x(12, 40);
    set_x(13, 98);
    set_x(14, 67);
    set_x(15, 49);
    set_x(16, -95);
    set_x(17, 96);
    set_x(18, -21);
    set_x(19, 118);
    set_x(20, -122);
    set_x(21, 69);
    set_x(22, -15);
    set_x(23, -109);
    set_x(24, 57);
    set_x(25, -66);
    set_x(26, 19);
    set_x(27, 44);
    set_x(28, -33);
    set_x(29, -102);
    set_x(30, -79);
    set_x(31, 124);
    set_x(32, -118);
    set_x(33, -36);
    set_x(34, 76);
    set_x(35, 46);
    set_x(36, 90);
    set_x(37, 8);
    set_x(38, 55);
    set_x(39, 22);
    set_x(40, 68);
    set_x(41, -124);
    set_x(42, -39);
    set_x(43, 115);
    set_x(44, -123);
    set_x(45, 4);
    set_x(46, -95);
    set_x(47, 58);
    set_x(48, 79);
    set_x(49, 123);
    set_x(50, 39);
    set_x(51, 80);
    set_x(52, -60);
    set_x(53, 39);
    set_x(54, 69);
    set_x(55, -122);
    set_x(56, 6);
    set_x(57, -53);
    set_x(58, 85);
    set_x(59, 57);
    set_x(60, 104);
    set_x(61, -92);
    set_x(62, -18);
    set_x(63, 63);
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
    set_x(0, 27);
    set_x(1, 117);
    set_x(2, 105);
    set_x(3, 65);
    set_x(4, -58);
    set_x(5, -70);
    set_x(6, 115);
    set_x(7, 39);
    set_x(8, 37);
    set_x(9, 115);
    set_x(10, -61);
    set_x(11, -95);
    set_x(12, -52);
    set_x(13, 62);
    set_x(14, -18);
    set_x(15, 77);
    set_x(16, -85);
    set_x(17, -41);
    set_x(18, 8);
    set_x(19, 92);
    set_x(20, -44);
    set_x(21, -122);
    set_x(22, 112);
    set_x(23, -26);
    set_x(24, -6);
    set_x(25, 47);
    set_x(26, 99);
    set_x(27, -95);
    set_x(28, -36);
    set_x(29, -17);
    set_x(30, 50);
    set_x(31, 99);
    set_x(32, 33);
    set_x(33, 45);
    set_x(34, 108);
    set_x(35, 5);
    set_x(36, 112);
    set_x(37, 57);
    set_x(38, 103);
    set_x(39, -115);
    set_x(40, 96);
    set_x(41, -101);
    set_x(42, 26);
    set_x(43, -117);
    set_x(44, -113);
    set_x(45, 91);
    set_x(46, 3);
    set_x(47, 74);
    set_x(48, -3);
    set_x(49, 104);
    set_x(50, -113);
    set_x(51, -96);
    set_x(52, -23);
    set_x(53, -60);
    set_x(54, -24);
    set_x(55, 42);
    set_x(56, -53);
    set_x(57, 88);
    set_x(58, 29);
    set_x(59, -29);
    set_x(60, 79);
    set_x(61, 115);
    set_x(62, 17);
    set_x(63, 65);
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
    set_x(0, 12);
    set_x(1, 121);
    set_x(2, -52);
    set_x(3, 43);
    set_x(4, 11);
    set_x(5, -37);
    set_x(6, -99);
    set_x(7, 73);
    set_x(8, -87);
    set_x(9, -21);
    set_x(10, 68);
    set_x(11, -107);
    set_x(12, 59);
    set_x(13, 33);
    set_x(14, -85);
    set_x(15, -59);
    set_x(16, 103);
    set_x(17, -84);
    set_x(18, -4);
    set_x(19, 109);
    set_x(20, 72);
    set_x(21, -90);
    set_x(22, 22);
    set_x(23, 36);
    set_x(24, 45);
    set_x(25, 94);
    set_x(26, -102);
    set_x(27, -4);
    set_x(28, 60);
    set_x(29, -56);
    set_x(30, -87);
    set_x(31, -8);
    set_x(32, -73);
    set_x(33, -110);
    set_x(34, -44);
    set_x(35, -56);
    set_x(36, -99);
    set_x(37, 32);
    set_x(38, -51);
    set_x(39, -110);
    set_x(40, 102);
    set_x(41, -108);
    set_x(42, -120);
    set_x(43, -26);
    set_x(44, 62);
    set_x(45, -86);
    set_x(46, -106);
    set_x(47, 97);
    set_x(48, 62);
    set_x(49, 28);
    set_x(50, -103);
    set_x(51, -102);
    set_x(52, -65);
    set_x(53, 41);
    set_x(54, 77);
    set_x(55, -77);
    set_x(56, -47);
    set_x(57, 74);
    set_x(58, 75);
    set_x(59, -28);
    set_x(60, -118);
    set_x(61, 69);
    set_x(62, -91);
    set_x(63, 76);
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
    set_x(0, 77);
    set_x(1, 99);
    set_x(2, 49);
    set_x(3, 53);
    set_x(4, 95);
    set_x(5, 96);
    set_x(6, 101);
    set_x(7, -42);
    set_x(8, 105);
    set_x(9, -4);
    set_x(10, -98);
    set_x(11, 109);
    set_x(12, 51);
    set_x(13, -118);
    set_x(14, 55);
    set_x(15, -49);
    set_x(16, -42);
    set_x(17, 59);
    set_x(18, -33);
    set_x(19, -62);
    set_x(20, 76);
    set_x(21, -60);
    set_x(22, -36);
    set_x(23, 99);
    set_x(24, -65);
    set_x(25, 47);
    set_x(26, 119);
    set_x(27, 31);
    set_x(28, -4);
    set_x(29, -50);
    set_x(30, -30);
    set_x(31, -82);
    set_x(32, 16);
    set_x(33, 116);
    set_x(34, -62);
    set_x(35, -80);
    set_x(36, 113);
    set_x(37, 27);
    set_x(38, -24);
    set_x(39, 4);
    set_x(40, 75);
    set_x(41, 95);
    set_x(42, -12);
    set_x(43, 19);
    set_x(44, 56);
    set_x(45, -9);
    set_x(46, -33);
    set_x(47, -71);
    set_x(48, -116);
    set_x(49, -49);
    set_x(50, -71);
    set_x(51, -3);
    set_x(52, 67);
    set_x(53, 33);
    set_x(54, 45);
    set_x(55, -36);
    set_x(56, -122);
    set_x(57, 78);
    set_x(58, -98);
    set_x(59, 82);
    set_x(60, -45);
    set_x(61, 6);
    set_x(62, -1);
    set_x(63, 92);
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
    set_x(0, -89);
    set_x(1, 58);
    set_x(2, -71);
    set_x(3, -53);
    set_x(4, -52);
    set_x(5, 81);
    set_x(6, -77);
    set_x(7, -26);
    set_x(8, 115);
    set_x(9, -50);
    set_x(10, 117);
    set_x(11, -84);
    set_x(12, 119);
    set_x(13, 70);
    set_x(14, 89);
    set_x(15, -16);
    set_x(16, 62);
    set_x(17, 113);
    set_x(18, -48);
    set_x(19, 28);
    set_x(20, 43);
    set_x(21, 48);
    set_x(22, -127);
    set_x(23, 112);
    set_x(24, -103);
    set_x(25, 74);
    set_x(26, -74);
    set_x(27, 60);
    set_x(28, -72);
    set_x(29, 94);
    set_x(30, -5);
    set_x(31, 26);
    set_x(32, 71);
    set_x(33, 8);
    set_x(34, 11);
    set_x(35, 11);
    set_x(36, 117);
    set_x(37, -18);
    set_x(38, 106);
    set_x(39, -74);
    set_x(40, -73);
    set_x(41, 66);
    set_x(42, -53);
    set_x(43, -46);
    set_x(44, -5);
    set_x(45, 119);
    set_x(46, -101);
    set_x(47, 34);
    set_x(48, -111);
    set_x(49, 127);
    set_x(50, 20);
    set_x(51, -72);
    set_x(52, 42);
    set_x(53, 55);
    set_x(54, -122);
    set_x(55, 88);
    set_x(56, 86);
    set_x(57, -107);
    set_x(58, -15);
    set_x(59, -89);
    set_x(60, -12);
    set_x(61, 78);
    set_x(62, -91);
    set_x(63, 66);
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
    set_x(0, -24);
    set_x(1, -121);
    set_x(2, 13);
    set_x(3, 126);
    set_x(4, 115);
    set_x(5, 99);
    set_x(6, -55);
    set_x(7, 74);
    set_x(8, -61);
    set_x(9, 125);
    set_x(10, -56);
    set_x(11, -91);
    set_x(12, 64);
    set_x(13, 91);
    set_x(14, -23);
    set_x(15, -117);
    set_x(16, 40);
    set_x(17, -79);
    set_x(18, 20);
    set_x(19, 102);
    set_x(20, -121);
    set_x(21, 15);
    set_x(22, -114);
    set_x(23, -109);
    set_x(24, 102);
    set_x(25, 25);
    set_x(26, 4);
    set_x(27, -93);
    set_x(28, 103);
    set_x(29, 5);
    set_x(30, -21);
    set_x(31, -14);
    set_x(32, 112);
    set_x(33, 40);
    set_x(34, -43);
    set_x(35, -90);
    set_x(36, 109);
    set_x(37, -21);
    set_x(38, -100);
    set_x(39, 11);
    set_x(40, 1);
    set_x(41, 118);
    set_x(42, 14);
    set_x(43, -81);
    set_x(44, 54);
    set_x(45, -15);
    set_x(46, -71);
    set_x(47, 22);
    set_x(48, -62);
    set_x(49, 82);
    set_x(50, -32);
    set_x(51, -47);
    set_x(52, -39);
    set_x(53, 57);
    set_x(54, -63);
    set_x(55, -20);
    set_x(56, -28);
    set_x(57, 44);
    set_x(58, -87);
    set_x(59, -55);
    set_x(60, 71);
    set_x(61, -8);
    set_x(62, 98);
    set_x(63, 28);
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
    set_x(0, 29);
    set_x(1, 57);
    set_x(2, -119);
    set_x(3, -19);
    set_x(4, -53);
    set_x(5, 16);
    set_x(6, 73);
    set_x(7, 36);
    set_x(8, 124);
    set_x(9, -53);
    set_x(10, 35);
    set_x(11, -89);
    set_x(12, 62);
    set_x(13, -15);
    set_x(14, -11);
    set_x(15, 89);
    set_x(16, 89);
    set_x(17, 46);
    set_x(18, -101);
    set_x(19, -70);
    set_x(20, 72);
    set_x(21, -117);
    set_x(22, -56);
    set_x(23, 126);
    set_x(24, 97);
    set_x(25, -15);
    set_x(26, 36);
    set_x(27, 84);
    set_x(28, -98);
    set_x(29, 117);
    set_x(30, -46);
    set_x(31, 14);
    set_x(32, -109);
    set_x(33, -124);
    set_x(34, -73);
    set_x(35, 76);
    set_x(36, -97);
    set_x(37, 23);
    set_x(38, -92);
    set_x(39, -116);
    set_x(40, -12);
    set_x(41, 111);
    set_x(42, 103);
    set_x(43, 33);
    set_x(44, -103);
    set_x(45, -66);
    set_x(46, -15);
    set_x(47, 18);
    set_x(48, -107);
    set_x(49, 51);
    set_x(50, -107);
    set_x(51, -110);
    set_x(52, 4);
    set_x(53, 69);
    set_x(54, 85);
    set_x(55, -26);
    set_x(56, -81);
    set_x(57, 6);
    set_x(58, 51);
    set_x(59, 12);
    set_x(60, -15);
    set_x(61, 119);
    set_x(62, -75);
    set_x(63, 78);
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
    set_x(0, 106);
    set_x(1, -108);
    set_x(2, -87);
    set_x(3, -79);
    set_x(4, -27);
    set_x(5, 71);
    set_x(6, -7);
    set_x(7, -121);
    set_x(8, -127);
    set_x(9, -28);
    set_x(10, -16);
    set_x(11, 10);
    set_x(12, 47);
    set_x(13, 51);
    set_x(14, -122);
    set_x(15, -46);
    set_x(16, 59);
    set_x(17, -32);
    set_x(18, -25);
    set_x(19, -32);
    set_x(20, -86);
    set_x(21, 35);
    set_x(22, 31);
    set_x(23, 58);
    set_x(24, 72);
    set_x(25, -80);
    set_x(26, 79);
    set_x(27, 23);
    set_x(28, -84);
    set_x(29, -4);
    set_x(30, 4);
    set_x(31, -50);
    set_x(32, -44);
    set_x(33, 61);
    set_x(34, 96);
    set_x(35, 48);
    set_x(36, -122);
    set_x(37, -85);
    set_x(38, -26);
    set_x(39, -11);
    set_x(40, -80);
    set_x(41, -98);
    set_x(42, 111);
    set_x(43, 77);
    set_x(44, 88);
    set_x(45, -3);
    set_x(46, 42);
    set_x(47, -25);
    set_x(48, -61);
    set_x(49, 109);
    set_x(50, 56);
    set_x(51, 114);
    set_x(52, -101);
    set_x(53, 73);
    set_x(54, 63);
    set_x(55, 126);
    set_x(56, 112);
    set_x(57, -112);
    set_x(58, 119);
    set_x(59, -11);
    set_x(60, -15);
    set_x(61, 82);
    set_x(62, -58);
    set_x(63, 54);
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
    set_x(0, 109);
    set_x(1, -41);
    set_x(2, -106);
    set_x(3, -127);
    set_x(4, -56);
    set_x(5, -70);
    set_x(6, 82);
    set_x(7, 89);
    set_x(8, -43);
    set_x(9, 8);
    set_x(10, -72);
    set_x(11, -50);
    set_x(12, 95);
    set_x(13, -110);
    set_x(14, -44);
    set_x(15, 24);
    set_x(16, -57);
    set_x(17, 71);
    set_x(18, 5);
    set_x(19, -37);
    set_x(20, 118);
    set_x(21, -103);
    set_x(22, -47);
    set_x(23, 51);
    set_x(24, 109);
    set_x(25, -38);
    set_x(26, 103);
    set_x(27, -125);
    set_x(28, 58);
    set_x(29, -53);
    set_x(30, 104);
    set_x(31, 93);
    set_x(32, -61);
    set_x(33, -81);
    set_x(34, 34);
    set_x(35, -50);
    set_x(36, -94);
    set_x(37, -106);
    set_x(38, 54);
    set_x(39, 97);
    set_x(40, 51);
    set_x(41, -64);
    set_x(42, -34);
    set_x(43, 117);
    set_x(44, -96);
    set_x(45, -71);
    set_x(46, 55);
    set_x(47, 42);
    set_x(48, 57);
    set_x(49, 67);
    set_x(50, 60);
    set_x(51, 113);
    set_x(52, 62);
    set_x(53, -91);
    set_x(54, 121);
    set_x(55, 11);
    set_x(56, 76);
    set_x(57, 13);
    set_x(58, -11);
    set_x(59, -21);
    set_x(60, -79);
    set_x(61, -39);
    set_x(62, -35);
    set_x(63, -86);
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
    set_x(0, 78);
    set_x(1, -119);
    set_x(2, -36);
    set_x(3, -68);
    set_x(4, 66);
    set_x(5, 20);
    set_x(6, -32);
    set_x(7, -30);
    set_x(8, 106);
    set_x(9, -44);
    set_x(10, -3);
    set_x(11, -59);
    set_x(12, 69);
    set_x(13, 113);
    set_x(14, 67);
    set_x(15, 104);
    set_x(16, 99);
    set_x(17, 120);
    set_x(18, 39);
    set_x(19, -95);
    set_x(20, 46);
    set_x(21, -36);
    set_x(22, 2);
    set_x(23, 67);
    set_x(24, 51);
    set_x(25, 17);
    set_x(26, -39);
    set_x(27, -14);
    set_x(28, -19);
    set_x(29, 127);
    set_x(30, -2);
    set_x(31, -125);
    set_x(32, 77);
    set_x(33, 28);
    set_x(34, -94);
    set_x(35, -6);
    set_x(36, -105);
    set_x(37, -109);
    set_x(38, 13);
    set_x(39, 63);
    set_x(40, 2);
    set_x(41, -118);
    set_x(42, 55);
    set_x(43, -12);
    set_x(44, -125);
    set_x(45, -117);
    set_x(46, -53);
    set_x(47, 63);
    set_x(48, -63);
    set_x(49, 87);
    set_x(50, 63);
    set_x(51, 1);
    set_x(52, -118);
    set_x(53, 55);
    set_x(54, 99);
    set_x(55, 89);
    set_x(56, -12);
    set_x(57, -59);
    set_x(58, -9);
    set_x(59, -116);
    set_x(60, -44);
    set_x(61, -22);
    set_x(62, -105);
    set_x(63, -7);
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
    set_x(0, 76);
    set_x(1, -28);
    set_x(2, 47);
    set_x(3, -55);
    set_x(4, -71);
    set_x(5, 6);
    set_x(6, -23);
    set_x(7, 30);
    set_x(8, -84);
    set_x(9, 126);
    set_x(10, 28);
    set_x(11, -71);
    set_x(12, 37);
    set_x(13, 20);
    set_x(14, 0);
    set_x(15, 22);
    set_x(16, 119);
    set_x(17, 5);
    set_x(18, 68);
    set_x(19, -36);
    set_x(20, 95);
    set_x(21, -30);
    set_x(22, 86);
    set_x(23, -78);
    set_x(24, 52);
    set_x(25, 73);
    set_x(26, -54);
    set_x(27, -126);
    set_x(28, -96);
    set_x(29, 86);
    set_x(30, 3);
    set_x(31, 23);
    set_x(32, 10);
    set_x(33, -74);
    set_x(34, 82);
    set_x(35, -51);
    set_x(36, 122);
    set_x(37, -92);
    set_x(38, 114);
    set_x(39, -9);
    set_x(40, 124);
    set_x(41, -33);
    set_x(42, -28);
    set_x(43, -36);
    set_x(44, -1);
    set_x(45, 53);
    set_x(46, 112);
    set_x(47, -77);
    set_x(48, 121);
    set_x(49, 51);
    set_x(50, -124);
    set_x(51, -65);
    set_x(52, 123);
    set_x(53, -20);
    set_x(54, -13);
    set_x(55, -93);
    set_x(56, 80);
    set_x(57, -35);
    set_x(58, -37);
    set_x(59, -128);
    set_x(60, -76);
    set_x(61, 112);
    set_x(62, 103);
    set_x(63, 33);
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
    set_x(0, -39);
    set_x(1, -104);
    set_x(2, -18);
    set_x(3, 85);
    set_x(4, -37);
    set_x(5, 121);
    set_x(6, -82);
    set_x(7, 101);
    set_x(8, 126);
    set_x(9, 102);
    set_x(10, 114);
    set_x(11, -41);
    set_x(12, -84);
    set_x(13, -55);
    set_x(14, 53);
    set_x(15, -78);
    set_x(16, 34);
    set_x(17, 20);
    set_x(18, -43);
    set_x(19, -71);
    set_x(20, -83);
    set_x(21, -71);
    set_x(22, 56);
    set_x(23, -67);
    set_x(24, 77);
    set_x(25, 69);
    set_x(26, -118);
    set_x(27, -102);
    set_x(28, -21);
    set_x(29, 82);
    set_x(30, -106);
    set_x(31, 103);
    set_x(32, -110);
    set_x(33, -32);
    set_x(34, 36);
    set_x(35, -108);
    set_x(36, -92);
    set_x(37, 112);
    set_x(38, -23);
    set_x(39, -94);
    set_x(40, -5);
    set_x(41, 39);
    set_x(42, 41);
    set_x(43, -113);
    set_x(44, -125);
    set_x(45, 81);
    set_x(46, -73);
    set_x(47, 77);
    set_x(48, -71);
    set_x(49, 80);
    set_x(50, -99);
    set_x(51, 29);
    set_x(52, 108);
    set_x(53, -41);
    set_x(54, -80);
    set_x(55, 77);
    set_x(56, -75);
    set_x(57, 116);
    set_x(58, 96);
    set_x(59, 126);
    set_x(60, 31);
    set_x(61, -118);
    set_x(62, 75);
    set_x(63, -116);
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
    set_x(0, 85);
    set_x(1, -43);
    set_x(2, -88);
    set_x(3, 37);
    set_x(4, 117);
    set_x(5, -91);
    set_x(6, 27);
    set_x(7, -30);
    set_x(8, -60);
    set_x(9, 18);
    set_x(10, 61);
    set_x(11, 57);
    set_x(12, -53);
    set_x(13, -91);
    set_x(14, -25);
    set_x(15, -78);
    set_x(16, 89);
    set_x(17, -18);
    set_x(18, -105);
    set_x(19, -70);
    set_x(20, -91);
    set_x(21, 56);
    set_x(22, -109);
    set_x(23, 101);
    set_x(24, 68);
    set_x(25, -20);
    set_x(26, -23);
    set_x(27, 123);
    set_x(28, -123);
    set_x(29, 97);
    set_x(30, -81);
    set_x(31, -96);
    set_x(32, -121);
    set_x(33, 122);
    set_x(34, 106);
    set_x(35, 9);
    set_x(36, 114);
    set_x(37, -61);
    set_x(38, -104);
    set_x(39, -127);
    set_x(40, 74);
    set_x(41, 33);
    set_x(42, 8);
    set_x(43, -10);
    set_x(44, -125);
    set_x(45, 19);
    set_x(46, -61);
    set_x(47, -70);
    set_x(48, 71);
    set_x(49, 4);
    set_x(50, 103);
    set_x(51, -113);
    set_x(52, 3);
    set_x(53, -11);
    set_x(54, 104);
    set_x(55, 122);
    set_x(56, 123);
    set_x(57, 104);
    set_x(58, -61);
    set_x(59, -12);
    set_x(60, -94);
    set_x(61, 36);
    set_x(62, 120);
    set_x(63, 20);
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
    set_x(0, 122);
    set_x(1, -55);
    set_x(2, 36);
    set_x(3, 47);
    set_x(4, 63);
    set_x(5, 108);
    set_x(6, 92);
    set_x(7, -50);
    set_x(8, -7);
    set_x(9, 46);
    set_x(10, 28);
    set_x(11, -14);
    set_x(12, 49);
    set_x(13, 28);
    set_x(14, 68);
    set_x(15, 53);
    set_x(16, -85);
    set_x(17, 126);
    set_x(18, -101);
    set_x(19, 57);
    set_x(20, 6);
    set_x(21, 33);
    set_x(22, -109);
    set_x(23, -51);
    set_x(24, -17);
    set_x(25, -29);
    set_x(26, 70);
    set_x(27, -90);
    set_x(28, -62);
    set_x(29, 10);
    set_x(30, 78);
    set_x(31, -77);
    set_x(32, -46);
    set_x(33, 42);
    set_x(34, 85);
    set_x(35, 87);
    set_x(36, 71);
    set_x(37, -56);
    set_x(38, -49);
    set_x(39, -115);
    set_x(40, 8);
    set_x(41, -82);
    set_x(42, 19);
    set_x(43, -40);
    set_x(44, 110);
    set_x(45, -71);
    set_x(46, 57);
    set_x(47, 63);
    set_x(48, 14);
    set_x(49, -49);
    set_x(50, -83);
    set_x(51, 19);
    set_x(52, -94);
    set_x(53, -16);
    set_x(54, 25);
    set_x(55, 111);
    set_x(56, -96);
    set_x(57, 10);
    set_x(58, 106);
    set_x(59, 99);
    set_x(60, 60);
    set_x(61, -52);
    set_x(62, 112);
    set_x(63, -69);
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
    set_x(0, 96);
    set_x(1, -118);
    set_x(2, -107);
    set_x(3, -93);
    set_x(4, 47);
    set_x(5, -13);
    set_x(6, -34);
    set_x(7, -26);
    set_x(8, 1);
    set_x(9, 74);
    set_x(10, 68);
    set_x(11, 60);
    set_x(12, -33);
    set_x(13, 42);
    set_x(14, 86);
    set_x(15, -35);
    set_x(16, 60);
    set_x(17, -97);
    set_x(18, 49);
    set_x(19, -82);
    set_x(20, 115);
    set_x(21, -75);
    set_x(22, 75);
    set_x(23, 44);
    set_x(24, -121);
    set_x(25, 61);
    set_x(26, 80);
    set_x(27, -22);
    set_x(28, 86);
    set_x(29, 56);
    set_x(30, 60);
    set_x(31, -27);
    set_x(32, -111);
    set_x(33, 35);
    set_x(34, -75);
    set_x(35, 26);
    set_x(36, -1);
    set_x(37, 37);
    set_x(38, -126);
    set_x(39, -40);
    set_x(40, 11);
    set_x(41, -30);
    set_x(42, 125);
    set_x(43, -91);
    set_x(44, 22);
    set_x(45, -100);
    set_x(46, -39);
    set_x(47, 34);
    set_x(48, -35);
    set_x(49, -14);
    set_x(50, -64);
    set_x(51, 54);
    set_x(52, -38);
    set_x(53, -73);
    set_x(54, -117);
    set_x(55, 122);
    set_x(56, 47);
    set_x(57, 126);
    set_x(58, -62);
    set_x(59, -92);
    set_x(60, -116);
    set_x(61, 30);
    set_x(62, -86);
    set_x(63, 104);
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
    set_x(0, 79);
    set_x(1, -27);
    set_x(2, 14);
    set_x(3, -26);
    set_x(4, -99);
    set_x(5, -27);
    set_x(6, -120);
    set_x(7, -80);
    set_x(8, -6);
    set_x(9, 107);
    set_x(10, 39);
    set_x(11, -124);
    set_x(12, 123);
    set_x(13, 120);
    set_x(14, 58);
    set_x(15, -103);
    set_x(16, -66);
    set_x(17, 77);
    set_x(18, 119);
    set_x(19, 67);
    set_x(20, -98);
    set_x(21, 51);
    set_x(22, -18);
    set_x(23, 113);
    set_x(24, -31);
    set_x(25, 117);
    set_x(26, 19);
    set_x(27, 65);
    set_x(28, 78);
    set_x(29, 112);
    set_x(30, 81);
    set_x(31, 86);
    set_x(32, -61);
    set_x(33, -27);
    set_x(34, -15);
    set_x(35, 71);
    set_x(36, 31);
    set_x(37, 45);
    set_x(38, -73);
    set_x(39, 103);
    set_x(40, -69);
    set_x(41, -62);
    set_x(42, -92);
    set_x(43, -109);
    set_x(44, -71);
    set_x(45, -8);
    set_x(46, -117);
    set_x(47, -39);
    set_x(48, 103);
    set_x(49, 29);
    set_x(50, 82);
    set_x(51, -107);
    set_x(52, -52);
    set_x(53, 65);
    set_x(54, 97);
    set_x(55, -40);
    set_x(56, -49);
    set_x(57, 35);
    set_x(58, 126);
    set_x(59, 26);
    set_x(60, 125);
    set_x(61, -46);
    set_x(62, 101);
    set_x(63, 125);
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
    set_x(0, -55);
    set_x(1, 113);
    set_x(2, 68);
    set_x(3, -94);
    set_x(4, 58);
    set_x(5, -51);
    set_x(6, 7);
    set_x(7, -12);
    set_x(8, -36);
    set_x(9, 49);
    set_x(10, 25);
    set_x(11, -24);
    set_x(12, -4);
    set_x(13, 121);
    set_x(14, 19);
    set_x(15, -23);
    set_x(16, -107);
    set_x(17, -16);
    set_x(18, -125);
    set_x(19, -28);
    set_x(20, -63);
    set_x(21, 89);
    set_x(22, 105);
    set_x(23, 53);
    set_x(24, 103);
    set_x(25, -83);
    set_x(26, -55);
    set_x(27, -15);
    set_x(28, -121);
    set_x(29, 21);
    set_x(30, 39);
    set_x(31, 20);
    set_x(32, -107);
    set_x(33, -48);
    set_x(34, -38);
    set_x(35, -108);
    set_x(36, -117);
    set_x(37, -5);
    set_x(38, 8);
    set_x(39, -120);
    set_x(40, -35);
    set_x(41, -5);
    set_x(42, 41);
    set_x(43, 34);
    set_x(44, -2);
    set_x(45, 89);
    set_x(46, -34);
    set_x(47, -77);
    set_x(48, 100);
    set_x(49, -75);
    set_x(50, 85);
    set_x(51, 77);
    set_x(52, 30);
    set_x(53, -21);
    set_x(54, -34);
    set_x(55, 68);
    set_x(56, 99);
    set_x(57, -48);
    set_x(58, -25);
    set_x(59, 97);
    set_x(60, -1);
    set_x(61, 67);
    set_x(62, 67);
    set_x(63, 48);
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
    set_x(0, -24);
    set_x(1, 120);
    set_x(2, 1);
    set_x(3, 20);
    set_x(4, 86);
    set_x(5, 8);
    set_x(6, -109);
    set_x(7, 51);
    set_x(8, -20);
    set_x(9, 43);
    set_x(10, 20);
    set_x(11, -52);
    set_x(12, -76);
    set_x(13, -62);
    set_x(14, -90);
    set_x(15, 100);
    set_x(16, -53);
    set_x(17, 85);
    set_x(18, -58);
    set_x(19, 63);
    set_x(20, -30);
    set_x(21, -128);
    set_x(22, 13);
    set_x(23, -51);
    set_x(24, 122);
    set_x(25, 70);
    set_x(26, -127);
    set_x(27, -115);
    set_x(28, 28);
    set_x(29, 48);
    set_x(30, -95);
    set_x(31, -125);
    set_x(32, -63);
    set_x(33, -125);
    set_x(34, 14);
    set_x(35, 31);
    set_x(36, 11);
    set_x(37, -40);
    set_x(38, 5);
    set_x(39, 46);
    set_x(40, 27);
    set_x(41, -19);
    set_x(42, 18);
    set_x(43, 49);
    set_x(44, -19);
    set_x(45, 45);
    set_x(46, 72);
    set_x(47, 20);
    set_x(48, 65);
    set_x(49, 2);
    set_x(50, 5);
    set_x(51, 38);
    set_x(52, -38);
    set_x(53, 72);
    set_x(54, -39);
    set_x(55, 45);
    set_x(56, 95);
    set_x(57, 12);
    set_x(58, -84);
    set_x(59, 56);
    set_x(60, 121);
    set_x(61, -81);
    set_x(62, -52);
    set_x(63, -4);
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
    set_x(0, 99);
    set_x(1, 84);
    set_x(2, -101);
    set_x(3, 112);
    set_x(4, 21);
    set_x(5, 43);
    set_x(6, -21);
    set_x(7, -53);
    set_x(8, 84);
    set_x(9, -41);
    set_x(10, 122);
    set_x(11, -19);
    set_x(12, -97);
    set_x(13, -69);
    set_x(14, -32);
    set_x(15, -64);
    set_x(16, 92);
    set_x(17, -18);
    set_x(18, 54);
    set_x(19, 115);
    set_x(20, -58);
    set_x(21, -54);
    set_x(22, 17);
    set_x(23, 48);
    set_x(24, 101);
    set_x(25, 35);
    set_x(26, -28);
    set_x(27, 15);
    set_x(28, -99);
    set_x(29, 113);
    set_x(30, 57);
    set_x(31, 94);
    set_x(32, -120);
    set_x(33, -116);
    set_x(34, -72);
    set_x(35, 57);
    set_x(36, -107);
    set_x(37, 18);
    set_x(38, 94);
    set_x(39, -60);
    set_x(40, 20);
    set_x(41, -77);
    set_x(42, -90);
    set_x(43, 43);
    set_x(44, 53);
    set_x(45, -23);
    set_x(46, -25);
    set_x(47, -72);
    set_x(48, -2);
    set_x(49, -78);
    set_x(50, -114);
    set_x(51, -93);
    set_x(52, 71);
    set_x(53, -62);
    set_x(54, -54);
    set_x(55, -24);
    set_x(56, -2);
    set_x(57, -120);
    set_x(58, -94);
    set_x(59, 81);
    set_x(60, 10);
    set_x(61, 51);
    set_x(62, -96);
    set_x(63, 36);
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
    set_x(0, -35);
    set_x(1, -12);
    set_x(2, -82);
    set_x(3, 68);
    set_x(4, 111);
    set_x(5, -61);
    set_x(6, -31);
    set_x(7, -73);
    set_x(8, -97);
    set_x(9, 121);
    set_x(10, -3);
    set_x(11, 114);
    set_x(12, 93);
    set_x(13, 8);
    set_x(14, -106);
    set_x(15, 55);
    set_x(16, -10);
    set_x(17, -115);
    set_x(18, 120);
    set_x(19, 75);
    set_x(20, 36);
    set_x(21, 75);
    set_x(22, 126);
    set_x(23, -43);
    set_x(24, 19);
    set_x(25, -78);
    set_x(26, -97);
    set_x(27, 81);
    set_x(28, -94);
    set_x(29, -76);
    set_x(30, 78);
    set_x(31, -20);
    set_x(32, 0);
    set_x(33, -91);
    set_x(34, 95);
    set_x(35, 94);
    set_x(36, 35);
    set_x(37, -108);
    set_x(38, 0);
    set_x(39, 46);
    set_x(40, -113);
    set_x(41, -16);
    set_x(42, -124);
    set_x(43, 27);
    set_x(44, 3);
    set_x(45, 103);
    set_x(46, 98);
    set_x(47, 20);
    set_x(48, -122);
    set_x(49, 117);
    set_x(50, 95);
    set_x(51, -112);
    set_x(52, 27);
    set_x(53, 104);
    set_x(54, -122);
    set_x(55, 60);
    set_x(56, -18);
    set_x(57, 80);
    set_x(58, -55);
    set_x(59, 8);
    set_x(60, -27);
    set_x(61, 73);
    set_x(62, -81);
    set_x(63, 87);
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
    set_x(0, 96);
    set_x(1, -52);
    set_x(2, -63);
    set_x(3, -67);
    set_x(4, 5);
    set_x(5, -107);
    set_x(6, -70);
    set_x(7, -94);
    set_x(8, -97);
    set_x(9, -87);
    set_x(10, 93);
    set_x(11, 41);
    set_x(12, -69);
    set_x(13, 62);
    set_x(14, -83);
    set_x(15, 48);
    set_x(16, 3);
    set_x(17, -107);
    set_x(18, -4);
    set_x(19, -80);
    set_x(20, 85);
    set_x(21, -29);
    set_x(22, 55);
    set_x(23, 31);
    set_x(24, -110);
    set_x(25, -116);
    set_x(26, -45);
    set_x(27, -36);
    set_x(28, -125);
    set_x(29, 108);
    set_x(30, -106);
    set_x(31, -106);
    set_x(32, -10);
    set_x(33, -6);
    set_x(34, -89);
    set_x(35, -118);
    set_x(36, 126);
    set_x(37, -109);
    set_x(38, 13);
    set_x(39, 118);
    set_x(40, 16);
    set_x(41, 9);
    set_x(42, 100);
    set_x(43, -19);
    set_x(44, 1);
    set_x(45, -97);
    set_x(46, -6);
    set_x(47, -30);
    set_x(48, 31);
    set_x(49, 4);
    set_x(50, 119);
    set_x(51, -55);
    set_x(52, 28);
    set_x(53, -74);
    set_x(54, 118);
    set_x(55, -81);
    set_x(56, 70);
    set_x(57, 100);
    set_x(58, -37);
    set_x(59, -84);
    set_x(60, -60);
    set_x(61, -114);
    set_x(62, 76);
    set_x(63, 80);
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
    set_x(0, 111);
    set_x(1, 95);
    set_x(2, -63);
    set_x(3, 23);
    set_x(4, -1);
    set_x(5, 113);
    set_x(6, 47);
    set_x(7, -71);
    set_x(8, -82);
    set_x(9, 98);
    set_x(10, -67);
    set_x(11, 53);
    set_x(12, 110);
    set_x(13, -1);
    set_x(14, -38);
    set_x(15, 17);
    set_x(16, -78);
    set_x(17, -82);
    set_x(18, -11);
    set_x(19, 22);
    set_x(20, -91);
    set_x(21, 35);
    set_x(22, -31);
    set_x(23, -118);
    set_x(24, -55);
    set_x(25, -1);
    set_x(26, 61);
    set_x(27, -42);
    set_x(28, -80);
    set_x(29, 79);
    set_x(30, -37);
    set_x(31, -1);
    set_x(32, 12);
    set_x(33, -20);
    set_x(34, -117);
    set_x(35, -97);
    set_x(36, -34);
    set_x(37, -1);
    set_x(38, 99);
    set_x(39, -48);
    set_x(40, 82);
    set_x(41, 41);
    set_x(42, -67);
    set_x(43, -72);
    set_x(44, 56);
    set_x(45, -39);
    set_x(46, -48);
    set_x(47, -114);
    set_x(48, -121);
    set_x(49, -47);
    set_x(50, -22);
    set_x(51, 62);
    set_x(52, 121);
    set_x(53, -103);
    set_x(54, 82);
    set_x(55, -113);
    set_x(56, -118);
    set_x(57, 42);
    set_x(58, 40);
    set_x(59, -44);
    set_x(60, -88);
    set_x(61, -52);
    set_x(62, 65);
    set_x(63, -55);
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
    set_x(0, 2);
    set_x(1, 96);
    set_x(2, 71);
    set_x(3, -49);
    set_x(4, -115);
    set_x(5, -14);
    set_x(6, -3);
    set_x(7, 72);
    set_x(8, 57);
    set_x(9, -41);
    set_x(10, -11);
    set_x(11, 118);
    set_x(12, 7);
    set_x(13, -85);
    set_x(14, 97);
    set_x(15, -64);
    set_x(16, 63);
    set_x(17, -5);
    set_x(18, 77);
    set_x(19, -3);
    set_x(20, 40);
    set_x(21, 38);
    set_x(22, -29);
    set_x(23, 114);
    set_x(24, 11);
    set_x(25, 0);
    set_x(26, 107);
    set_x(27, -4);
    set_x(28, 24);
    set_x(29, -128);
    set_x(30, 69);
    set_x(31, -61);
    set_x(32, 84);
    set_x(33, 6);
    set_x(34, -47);
    set_x(35, -56);
    set_x(36, 100);
    set_x(37, -3);
    set_x(38, -16);
    set_x(39, 63);
    set_x(40, 51);
    set_x(41, -102);
    set_x(42, -91);
    set_x(43, 50);
    set_x(44, -126);
    set_x(45, -72);
    set_x(46, 1);
    set_x(47, -117);
    set_x(48, -84);
    set_x(49, 127);
    set_x(50, 41);
    set_x(51, -13);
    set_x(52, 35);
    set_x(53, -71);
    set_x(54, -4);
    set_x(55, 106);
    set_x(56, 17);
    set_x(57, 20);
    set_x(58, 52);
    set_x(59, 79);
    set_x(60, -123);
    set_x(61, 46);
    set_x(62, 99);
    set_x(63, -121);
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
    set_x(0, 122);
    set_x(1, -76);
    set_x(2, 5);
    set_x(3, 35);
    set_x(4, -120);
    set_x(5, -93);
    set_x(6, -79);
    set_x(7, 17);
    set_x(8, -31);
    set_x(9, 47);
    set_x(10, -125);
    set_x(11, 108);
    set_x(12, -68);
    set_x(13, -31);
    set_x(14, 64);
    set_x(15, 8);
    set_x(16, 80);
    set_x(17, -128);
    set_x(18, 48);
    set_x(19, -117);
    set_x(20, 29);
    set_x(21, -110);
    set_x(22, 45);
    set_x(23, 86);
    set_x(24, 126);
    set_x(25, 100);
    set_x(26, -98);
    set_x(27, 104);
    set_x(28, 91);
    set_x(29, 2);
    set_x(30, 43);
    set_x(31, 47);
    set_x(32, -34);
    set_x(33, -37);
    set_x(34, 43);
    set_x(35, -48);
    set_x(36, 45);
    set_x(37, -45);
    set_x(38, -83);
    set_x(39, -24);
    set_x(40, 113);
    set_x(41, 87);
    set_x(42, 45);
    set_x(43, -21);
    set_x(44, -115);
    set_x(45, 60);
    set_x(46, -42);
    set_x(47, -3);
    set_x(48, 18);
    set_x(49, 39);
    set_x(50, 36);
    set_x(51, 103);
    set_x(52, 51);
    set_x(53, -82);
    set_x(54, 71);
    set_x(55, 23);
    set_x(56, 97);
    set_x(57, 33);
    set_x(58, 74);
    set_x(59, -48);
    set_x(60, -119);
    set_x(61, -24);
    set_x(62, -98);
    set_x(63, 86);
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
    set_x(0, -54);
    set_x(1, 76);
    set_x(2, -94);
    set_x(3, 78);
    set_x(4, 42);
    set_x(5, -105);
    set_x(6, -52);
    set_x(7, -5);
    set_x(8, 123);
    set_x(9, -114);
    set_x(10, 42);
    set_x(11, -98);
    set_x(12, 2);
    set_x(13, -79);
    set_x(14, -37);
    set_x(15, -86);
    set_x(16, -9);
    set_x(17, 120);
    set_x(18, -59);
    set_x(19, -87);
    set_x(20, 10);
    set_x(21, 62);
    set_x(22, -38);
    set_x(23, -87);
    set_x(24, 26);
    set_x(25, -36);
    set_x(26, 7);
    set_x(27, 17);
    set_x(28, -45);
    set_x(29, 122);
    set_x(30, -119);
    set_x(31, 127);
    set_x(32, -75);
    set_x(33, 78);
    set_x(34, 46);
    set_x(35, 16);
    set_x(36, -48);
    set_x(37, 48);
    set_x(38, -120);
    set_x(39, 113);
    set_x(40, -68);
    set_x(41, -73);
    set_x(42, -21);
    set_x(43, 73);
    set_x(44, -113);
    set_x(45, 117);
    set_x(46, 109);
    set_x(47, 7);
    set_x(48, 37);
    set_x(49, -9);
    set_x(50, 31);
    set_x(51, 3);
    set_x(52, 67);
    set_x(53, -125);
    set_x(54, -118);
    set_x(55, 64);
    set_x(56, 0);
    set_x(57, -4);
    set_x(58, -128);
    set_x(59, 23);
    set_x(60, 25);
    set_x(61, 47);
    set_x(62, -85);
    set_x(63, 65);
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
    set_x(0, -74);
    set_x(1, 4);
    set_x(2, 93);
    set_x(3, 37);
    set_x(4, 22);
    set_x(5, -34);
    set_x(6, 85);
    set_x(7, 107);
    set_x(8, -30);
    set_x(9, -118);
    set_x(10, -50);
    set_x(11, 69);
    set_x(12, 9);
    set_x(13, 61);
    set_x(14, -70);
    set_x(15, 117);
    set_x(16, -90);
    set_x(17, 51);
    set_x(18, -31);
    set_x(19, 30);
    set_x(20, -52);
    set_x(21, -90);
    set_x(22, 86);
    set_x(23, -57);
    set_x(24, 122);
    set_x(25, -26);
    set_x(26, -53);
    set_x(27, -11);
    set_x(28, 22);
    set_x(29, -26);
    set_x(30, 62);
    set_x(31, 37);
    set_x(32, 117);
    set_x(33, 65);
    set_x(34, 85);
    set_x(35, 64);
    set_x(36, 90);
    set_x(37, 14);
    set_x(38, -85);
    set_x(39, -25);
    set_x(40, -111);
    set_x(41, -69);
    set_x(42, 90);
    set_x(43, -69);
    set_x(44, 104);
    set_x(45, 7);
    set_x(46, 80);
    set_x(47, 104);
    set_x(48, 34);
    set_x(49, -19);
    set_x(50, -26);
    set_x(51, 60);
    set_x(52, 59);
    set_x(53, -54);
    set_x(54, -38);
    set_x(55, 125);
    set_x(56, 24);
    set_x(57, 101);
    set_x(58, 13);
    set_x(59, 6);
    set_x(60, 127);
    set_x(61, -115);
    set_x(62, -96);
    set_x(63, 60);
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
    set_x(0, 31);
    set_x(1, 125);
    set_x(2, 67);
    set_x(3, -14);
    set_x(4, -60);
    set_x(5, -80);
    set_x(6, 17);
    set_x(7, 116);
    set_x(8, 15);
    set_x(9, 61);
    set_x(10, -109);
    set_x(11, 118);
    set_x(12, -33);
    set_x(13, 86);
    set_x(14, 114);
    set_x(15, 101);
    set_x(16, -63);
    set_x(17, 127);
    set_x(18, -86);
    set_x(19, 118);
    set_x(20, -36);
    set_x(21, -69);
    set_x(22, 102);
    set_x(23, 40);
    set_x(24, 79);
    set_x(25, 108);
    set_x(26, -75);
    set_x(27, 22);
    set_x(28, -16);
    set_x(29, 31);
    set_x(30, -100);
    set_x(31, 57);
    set_x(32, 34);
    set_x(33, 28);
    set_x(34, -65);
    set_x(35, 46);
    set_x(36, -95);
    set_x(37, -119);
    set_x(38, -21);
    set_x(39, -110);
    set_x(40, 12);
    set_x(41, -23);
    set_x(42, 77);
    set_x(43, 25);
    set_x(44, -10);
    set_x(45, -68);
    set_x(46, 84);
    set_x(47, 83);
    set_x(48, -120);
    set_x(49, 27);
    set_x(50, -81);
    set_x(51, -58);
    set_x(52, 5);
    set_x(53, -128);
    set_x(54, 52);
    set_x(55, -37);
    set_x(56, 119);
    set_x(57, -89);
    set_x(58, -109);
    set_x(59, 69);
    set_x(60, -36);
    set_x(61, -53);
    set_x(62, 64);
    set_x(63, 105);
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
    set_x(0, 90);
    set_x(1, -120);
    set_x(2, 38);
    set_x(3, -48);
    set_x(4, -71);
    set_x(5, 25);
    set_x(6, 58);
    set_x(7, -22);
    set_x(8, 119);
    set_x(9, -71);
    set_x(10, -21);
    set_x(11, -110);
    set_x(12, -32);
    set_x(13, -94);
    set_x(14, 53);
    set_x(15, 95);
    set_x(16, 105);
    set_x(17, -90);
    set_x(18, -63);
    set_x(19, -52);
    set_x(20, 80);
    set_x(21, -5);
    set_x(22, 64);
    set_x(23, 13);
    set_x(24, 11);
    set_x(25, 49);
    set_x(26, 122);
    set_x(27, 10);
    set_x(28, -30);
    set_x(29, 23);
    set_x(30, 62);
    set_x(31, 17);
    set_x(32, 14);
    set_x(33, -47);
    set_x(34, 96);
    set_x(35, 16);
    set_x(36, -88);
    set_x(37, 58);
    set_x(38, 43);
    set_x(39, -86);
    set_x(40, -62);
    set_x(41, -28);
    set_x(42, -128);
    set_x(43, 29);
    set_x(44, 125);
    set_x(45, 95);
    set_x(46, -50);
    set_x(47, 26);
    set_x(48, -111);
    set_x(49, 85);
    set_x(50, -68);
    set_x(51, -80);
    set_x(52, -90);
    set_x(53, -80);
    set_x(54, -80);
    set_x(55, -32);
    set_x(56, -59);
    set_x(57, 26);
    set_x(58, 24);
    set_x(59, -22);
    set_x(60, 51);
    set_x(61, 86);
    set_x(62, 93);
    set_x(63, -34);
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
