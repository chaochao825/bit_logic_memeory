`timescale 1ns/1ps
module tb_ft_c10_l20_up_t16_ha621cb52;
  localparam int XW = 8;
  localparam int ACCW = 32;
  localparam int N = 64;
  localparam int M = 16;
  logic signed [N*XW-1:0] i_x_flat;
  logic signed [M*ACCW-1:0] y_direct;
  logic signed [M*ACCW-1:0] y_pair;
  logic signed [M*ACCW-1:0] y_cse;

  ft_c10_l20_up_t16_ha621cb52_direct u_direct (
      .i_x_flat(i_x_flat),
      .o_y_flat(y_direct)
  );
  ft_c10_l20_up_t16_ha621cb52_copyneg u_pair (
      .i_x_flat(i_x_flat),
      .o_y_flat(y_pair)
  );
  ft_c10_l20_up_t16_ha621cb52_signed_cse u_cse (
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
            0: expected_y = -32'sd2159;
            1: expected_y = 32'sd254;
            2: expected_y = -32'sd1270;
            3: expected_y = 32'sd1143;
            4: expected_y = 32'sd889;
            5: expected_y = 32'sd1270;
            6: expected_y = 32'sd0;
            7: expected_y = 32'sd254;
            8: expected_y = -32'sd889;
            9: expected_y = -32'sd889;
            10: expected_y = 32'sd0;
            11: expected_y = -32'sd127;
            12: expected_y = 32'sd254;
            13: expected_y = 32'sd381;
            14: expected_y = 32'sd127;
            15: expected_y = -32'sd127;
            default: expected_y = '0;
          endcase
        end
        2: begin
          case (row)
            0: expected_y = 32'sd2176;
            1: expected_y = -32'sd256;
            2: expected_y = 32'sd1280;
            3: expected_y = -32'sd1152;
            4: expected_y = -32'sd896;
            5: expected_y = -32'sd1280;
            6: expected_y = 32'sd0;
            7: expected_y = -32'sd256;
            8: expected_y = 32'sd896;
            9: expected_y = 32'sd896;
            10: expected_y = 32'sd0;
            11: expected_y = 32'sd128;
            12: expected_y = -32'sd256;
            13: expected_y = -32'sd384;
            14: expected_y = -32'sd128;
            15: expected_y = 32'sd128;
            default: expected_y = '0;
          endcase
        end
        3: begin
          case (row)
            0: expected_y = 32'sd136;
            1: expected_y = -32'sd1021;
            2: expected_y = 32'sd515;
            3: expected_y = -32'sd1152;
            4: expected_y = 32'sd124;
            5: expected_y = -32'sd260;
            6: expected_y = -32'sd510;
            7: expected_y = -32'sd1;
            8: expected_y = 32'sd641;
            9: expected_y = 32'sd896;
            10: expected_y = 32'sd0;
            11: expected_y = -32'sd382;
            12: expected_y = -32'sd511;
            13: expected_y = 32'sd2166;
            14: expected_y = 32'sd127;
            15: expected_y = -32'sd127;
            default: expected_y = '0;
          endcase
        end
        4: begin
          case (row)
            0: expected_y = 32'sd196;
            1: expected_y = -32'sd106;
            2: expected_y = -32'sd91;
            3: expected_y = -32'sd58;
            4: expected_y = -32'sd196;
            5: expected_y = -32'sd14;
            6: expected_y = -32'sd120;
            7: expected_y = -32'sd196;
            8: expected_y = -32'sd47;
            9: expected_y = 32'sd18;
            10: expected_y = 32'sd0;
            11: expected_y = -32'sd4;
            12: expected_y = 32'sd76;
            13: expected_y = 32'sd105;
            14: expected_y = -32'sd106;
            15: expected_y = 32'sd298;
            default: expected_y = '0;
          endcase
        end
        5: begin
          case (row)
            0: expected_y = 32'sd439;
            1: expected_y = 32'sd696;
            2: expected_y = 32'sd1122;
            3: expected_y = -32'sd180;
            4: expected_y = -32'sd127;
            5: expected_y = -32'sd80;
            6: expected_y = -32'sd98;
            7: expected_y = -32'sd174;
            8: expected_y = -32'sd293;
            9: expected_y = -32'sd428;
            10: expected_y = 32'sd0;
            11: expected_y = 32'sd660;
            12: expected_y = -32'sd780;
            13: expected_y = -32'sd758;
            14: expected_y = -32'sd997;
            15: expected_y = 32'sd178;
            default: expected_y = '0;
          endcase
        end
        6: begin
          case (row)
            0: expected_y = 32'sd268;
            1: expected_y = 32'sd295;
            2: expected_y = -32'sd904;
            3: expected_y = 32'sd335;
            4: expected_y = -32'sd308;
            5: expected_y = -32'sd156;
            6: expected_y = 32'sd226;
            7: expected_y = -32'sd1;
            8: expected_y = 32'sd265;
            9: expected_y = 32'sd278;
            10: expected_y = 32'sd0;
            11: expected_y = 32'sd484;
            12: expected_y = -32'sd79;
            13: expected_y = -32'sd472;
            14: expected_y = 32'sd966;
            15: expected_y = -32'sd147;
            default: expected_y = '0;
          endcase
        end
        7: begin
          case (row)
            0: expected_y = 32'sd36;
            1: expected_y = -32'sd701;
            2: expected_y = 32'sd308;
            3: expected_y = -32'sd771;
            4: expected_y = -32'sd278;
            5: expected_y = -32'sd728;
            6: expected_y = -32'sd30;
            7: expected_y = -32'sd674;
            8: expected_y = 32'sd652;
            9: expected_y = -32'sd537;
            10: expected_y = 32'sd0;
            11: expected_y = -32'sd145;
            12: expected_y = 32'sd454;
            13: expected_y = -32'sd694;
            14: expected_y = -32'sd542;
            15: expected_y = 32'sd69;
            default: expected_y = '0;
          endcase
        end
        8: begin
          case (row)
            0: expected_y = -32'sd112;
            1: expected_y = -32'sd137;
            2: expected_y = 32'sd113;
            3: expected_y = 32'sd308;
            4: expected_y = -32'sd137;
            5: expected_y = -32'sd79;
            6: expected_y = 32'sd77;
            7: expected_y = 32'sd507;
            8: expected_y = -32'sd802;
            9: expected_y = 32'sd445;
            10: expected_y = 32'sd0;
            11: expected_y = -32'sd534;
            12: expected_y = -32'sd530;
            13: expected_y = 32'sd461;
            14: expected_y = 32'sd354;
            15: expected_y = 32'sd443;
            default: expected_y = '0;
          endcase
        end
        9: begin
          case (row)
            0: expected_y = -32'sd482;
            1: expected_y = -32'sd136;
            2: expected_y = 32'sd649;
            3: expected_y = -32'sd1050;
            4: expected_y = 32'sd98;
            5: expected_y = -32'sd569;
            6: expected_y = -32'sd10;
            7: expected_y = 32'sd817;
            8: expected_y = 32'sd403;
            9: expected_y = -32'sd331;
            10: expected_y = 32'sd0;
            11: expected_y = -32'sd255;
            12: expected_y = 32'sd327;
            13: expected_y = -32'sd871;
            14: expected_y = -32'sd806;
            15: expected_y = 32'sd121;
            default: expected_y = '0;
          endcase
        end
        10: begin
          case (row)
            0: expected_y = -32'sd547;
            1: expected_y = 32'sd921;
            2: expected_y = 32'sd1193;
            3: expected_y = 32'sd74;
            4: expected_y = 32'sd304;
            5: expected_y = -32'sd796;
            6: expected_y = -32'sd166;
            7: expected_y = 32'sd188;
            8: expected_y = -32'sd366;
            9: expected_y = 32'sd184;
            10: expected_y = 32'sd0;
            11: expected_y = -32'sd134;
            12: expected_y = -32'sd765;
            13: expected_y = 32'sd255;
            14: expected_y = 32'sd932;
            15: expected_y = -32'sd9;
            default: expected_y = '0;
          endcase
        end
        11: begin
          case (row)
            0: expected_y = -32'sd494;
            1: expected_y = -32'sd559;
            2: expected_y = 32'sd550;
            3: expected_y = -32'sd481;
            4: expected_y = -32'sd367;
            5: expected_y = -32'sd1120;
            6: expected_y = -32'sd473;
            7: expected_y = 32'sd480;
            8: expected_y = -32'sd862;
            9: expected_y = 32'sd922;
            10: expected_y = 32'sd0;
            11: expected_y = 32'sd238;
            12: expected_y = -32'sd743;
            13: expected_y = 32'sd41;
            14: expected_y = -32'sd22;
            15: expected_y = -32'sd48;
            default: expected_y = '0;
          endcase
        end
        12: begin
          case (row)
            0: expected_y = -32'sd279;
            1: expected_y = -32'sd295;
            2: expected_y = 32'sd33;
            3: expected_y = 32'sd449;
            4: expected_y = 32'sd162;
            5: expected_y = 32'sd211;
            6: expected_y = 32'sd291;
            7: expected_y = -32'sd105;
            8: expected_y = -32'sd379;
            9: expected_y = 32'sd264;
            10: expected_y = 32'sd0;
            11: expected_y = 32'sd73;
            12: expected_y = -32'sd982;
            13: expected_y = 32'sd83;
            14: expected_y = 32'sd353;
            15: expected_y = -32'sd271;
            default: expected_y = '0;
          endcase
        end
        13: begin
          case (row)
            0: expected_y = -32'sd809;
            1: expected_y = 32'sd446;
            2: expected_y = 32'sd1099;
            3: expected_y = -32'sd27;
            4: expected_y = 32'sd1162;
            5: expected_y = -32'sd297;
            6: expected_y = -32'sd6;
            7: expected_y = 32'sd471;
            8: expected_y = -32'sd859;
            9: expected_y = -32'sd214;
            10: expected_y = 32'sd0;
            11: expected_y = 32'sd193;
            12: expected_y = -32'sd344;
            13: expected_y = -32'sd234;
            14: expected_y = 32'sd308;
            15: expected_y = -32'sd99;
            default: expected_y = '0;
          endcase
        end
        14: begin
          case (row)
            0: expected_y = 32'sd574;
            1: expected_y = -32'sd787;
            2: expected_y = -32'sd700;
            3: expected_y = 32'sd299;
            4: expected_y = -32'sd855;
            5: expected_y = -32'sd585;
            6: expected_y = 32'sd809;
            7: expected_y = 32'sd296;
            8: expected_y = 32'sd1046;
            9: expected_y = -32'sd154;
            10: expected_y = 32'sd0;
            11: expected_y = -32'sd135;
            12: expected_y = 32'sd548;
            13: expected_y = -32'sd646;
            14: expected_y = -32'sd838;
            15: expected_y = -32'sd723;
            default: expected_y = '0;
          endcase
        end
        15: begin
          case (row)
            0: expected_y = 32'sd148;
            1: expected_y = 32'sd194;
            2: expected_y = -32'sd441;
            3: expected_y = -32'sd207;
            4: expected_y = -32'sd514;
            5: expected_y = -32'sd353;
            6: expected_y = -32'sd104;
            7: expected_y = -32'sd785;
            8: expected_y = -32'sd560;
            9: expected_y = 32'sd381;
            10: expected_y = 32'sd0;
            11: expected_y = 32'sd865;
            12: expected_y = 32'sd181;
            13: expected_y = 32'sd197;
            14: expected_y = -32'sd124;
            15: expected_y = -32'sd304;
            default: expected_y = '0;
          endcase
        end
        16: begin
          case (row)
            0: expected_y = -32'sd454;
            1: expected_y = 32'sd357;
            2: expected_y = 32'sd343;
            3: expected_y = -32'sd538;
            4: expected_y = 32'sd958;
            5: expected_y = 32'sd137;
            6: expected_y = 32'sd407;
            7: expected_y = 32'sd931;
            8: expected_y = 32'sd1094;
            9: expected_y = -32'sd629;
            10: expected_y = 32'sd0;
            11: expected_y = -32'sd285;
            12: expected_y = -32'sd135;
            13: expected_y = 32'sd186;
            14: expected_y = 32'sd141;
            15: expected_y = 32'sd839;
            default: expected_y = '0;
          endcase
        end
        17: begin
          case (row)
            0: expected_y = -32'sd52;
            1: expected_y = -32'sd3;
            2: expected_y = 32'sd412;
            3: expected_y = -32'sd339;
            4: expected_y = -32'sd102;
            5: expected_y = -32'sd769;
            6: expected_y = -32'sd467;
            7: expected_y = 32'sd748;
            8: expected_y = 32'sd114;
            9: expected_y = -32'sd213;
            10: expected_y = 32'sd0;
            11: expected_y = 32'sd474;
            12: expected_y = 32'sd459;
            13: expected_y = -32'sd320;
            14: expected_y = -32'sd160;
            15: expected_y = -32'sd374;
            default: expected_y = '0;
          endcase
        end
        18: begin
          case (row)
            0: expected_y = -32'sd452;
            1: expected_y = 32'sd181;
            2: expected_y = 32'sd209;
            3: expected_y = 32'sd319;
            4: expected_y = 32'sd567;
            5: expected_y = -32'sd700;
            6: expected_y = 32'sd368;
            7: expected_y = 32'sd656;
            8: expected_y = -32'sd328;
            9: expected_y = -32'sd455;
            10: expected_y = 32'sd0;
            11: expected_y = -32'sd319;
            12: expected_y = -32'sd610;
            13: expected_y = -32'sd291;
            14: expected_y = -32'sd217;
            15: expected_y = -32'sd25;
            default: expected_y = '0;
          endcase
        end
        19: begin
          case (row)
            0: expected_y = 32'sd40;
            1: expected_y = 32'sd567;
            2: expected_y = -32'sd21;
            3: expected_y = 32'sd583;
            4: expected_y = 32'sd512;
            5: expected_y = 32'sd832;
            6: expected_y = 32'sd275;
            7: expected_y = -32'sd64;
            8: expected_y = -32'sd9;
            9: expected_y = 32'sd296;
            10: expected_y = 32'sd0;
            11: expected_y = -32'sd92;
            12: expected_y = 32'sd720;
            13: expected_y = 32'sd401;
            14: expected_y = 32'sd570;
            15: expected_y = 32'sd345;
            default: expected_y = '0;
          endcase
        end
        20: begin
          case (row)
            0: expected_y = 32'sd429;
            1: expected_y = 32'sd150;
            2: expected_y = 32'sd418;
            3: expected_y = 32'sd348;
            4: expected_y = -32'sd677;
            5: expected_y = -32'sd203;
            6: expected_y = -32'sd24;
            7: expected_y = 32'sd30;
            8: expected_y = 32'sd132;
            9: expected_y = -32'sd231;
            10: expected_y = 32'sd0;
            11: expected_y = 32'sd853;
            12: expected_y = 32'sd719;
            13: expected_y = 32'sd230;
            14: expected_y = 32'sd244;
            15: expected_y = -32'sd617;
            default: expected_y = '0;
          endcase
        end
        21: begin
          case (row)
            0: expected_y = 32'sd56;
            1: expected_y = -32'sd129;
            2: expected_y = 32'sd282;
            3: expected_y = -32'sd86;
            4: expected_y = -32'sd306;
            5: expected_y = -32'sd290;
            6: expected_y = -32'sd91;
            7: expected_y = -32'sd365;
            8: expected_y = -32'sd534;
            9: expected_y = -32'sd105;
            10: expected_y = 32'sd0;
            11: expected_y = 32'sd432;
            12: expected_y = 32'sd156;
            13: expected_y = 32'sd280;
            14: expected_y = 32'sd290;
            15: expected_y = 32'sd456;
            default: expected_y = '0;
          endcase
        end
        22: begin
          case (row)
            0: expected_y = 32'sd291;
            1: expected_y = -32'sd28;
            2: expected_y = 32'sd45;
            3: expected_y = -32'sd2;
            4: expected_y = 32'sd1079;
            5: expected_y = -32'sd10;
            6: expected_y = 32'sd292;
            7: expected_y = 32'sd151;
            8: expected_y = -32'sd712;
            9: expected_y = -32'sd210;
            10: expected_y = 32'sd0;
            11: expected_y = -32'sd55;
            12: expected_y = 32'sd355;
            13: expected_y = -32'sd551;
            14: expected_y = 32'sd968;
            15: expected_y = -32'sd630;
            default: expected_y = '0;
          endcase
        end
        23: begin
          case (row)
            0: expected_y = 32'sd253;
            1: expected_y = -32'sd354;
            2: expected_y = -32'sd459;
            3: expected_y = 32'sd26;
            4: expected_y = 32'sd289;
            5: expected_y = 32'sd1059;
            6: expected_y = 32'sd706;
            7: expected_y = -32'sd663;
            8: expected_y = -32'sd32;
            9: expected_y = -32'sd255;
            10: expected_y = 32'sd0;
            11: expected_y = 32'sd35;
            12: expected_y = 32'sd251;
            13: expected_y = -32'sd101;
            14: expected_y = 32'sd100;
            15: expected_y = 32'sd438;
            default: expected_y = '0;
          endcase
        end
        24: begin
          case (row)
            0: expected_y = 32'sd267;
            1: expected_y = 32'sd710;
            2: expected_y = -32'sd333;
            3: expected_y = 32'sd436;
            4: expected_y = 32'sd494;
            5: expected_y = -32'sd389;
            6: expected_y = -32'sd43;
            7: expected_y = -32'sd409;
            8: expected_y = -32'sd167;
            9: expected_y = 32'sd1;
            10: expected_y = 32'sd0;
            11: expected_y = -32'sd103;
            12: expected_y = -32'sd847;
            13: expected_y = -32'sd400;
            14: expected_y = 32'sd1272;
            15: expected_y = -32'sd36;
            default: expected_y = '0;
          endcase
        end
        25: begin
          case (row)
            0: expected_y = -32'sd245;
            1: expected_y = -32'sd232;
            2: expected_y = -32'sd448;
            3: expected_y = 32'sd28;
            4: expected_y = 32'sd284;
            5: expected_y = 32'sd479;
            6: expected_y = 32'sd432;
            7: expected_y = -32'sd164;
            8: expected_y = -32'sd937;
            9: expected_y = 32'sd325;
            10: expected_y = 32'sd0;
            11: expected_y = 32'sd264;
            12: expected_y = -32'sd30;
            13: expected_y = 32'sd305;
            14: expected_y = -32'sd169;
            15: expected_y = 32'sd87;
            default: expected_y = '0;
          endcase
        end
        26: begin
          case (row)
            0: expected_y = -32'sd58;
            1: expected_y = 32'sd150;
            2: expected_y = -32'sd573;
            3: expected_y = 32'sd395;
            4: expected_y = -32'sd101;
            5: expected_y = 32'sd1022;
            6: expected_y = -32'sd313;
            7: expected_y = 32'sd275;
            8: expected_y = -32'sd61;
            9: expected_y = 32'sd335;
            10: expected_y = 32'sd0;
            11: expected_y = 32'sd568;
            12: expected_y = -32'sd578;
            13: expected_y = 32'sd132;
            14: expected_y = -32'sd747;
            15: expected_y = 32'sd438;
            default: expected_y = '0;
          endcase
        end
        27: begin
          case (row)
            0: expected_y = -32'sd696;
            1: expected_y = 32'sd630;
            2: expected_y = -32'sd147;
            3: expected_y = -32'sd286;
            4: expected_y = 32'sd362;
            5: expected_y = -32'sd243;
            6: expected_y = -32'sd310;
            7: expected_y = -32'sd67;
            8: expected_y = -32'sd282;
            9: expected_y = -32'sd167;
            10: expected_y = 32'sd0;
            11: expected_y = 32'sd315;
            12: expected_y = -32'sd387;
            13: expected_y = 32'sd122;
            14: expected_y = -32'sd866;
            15: expected_y = 32'sd617;
            default: expected_y = '0;
          endcase
        end
        28: begin
          case (row)
            0: expected_y = 32'sd1186;
            1: expected_y = -32'sd34;
            2: expected_y = 32'sd170;
            3: expected_y = -32'sd290;
            4: expected_y = -32'sd814;
            5: expected_y = -32'sd438;
            6: expected_y = -32'sd240;
            7: expected_y = -32'sd719;
            8: expected_y = 32'sd976;
            9: expected_y = 32'sd330;
            10: expected_y = 32'sd0;
            11: expected_y = 32'sd924;
            12: expected_y = -32'sd238;
            13: expected_y = 32'sd545;
            14: expected_y = 32'sd206;
            15: expected_y = 32'sd1048;
            default: expected_y = '0;
          endcase
        end
        29: begin
          case (row)
            0: expected_y = -32'sd201;
            1: expected_y = 32'sd275;
            2: expected_y = -32'sd1223;
            3: expected_y = -32'sd591;
            4: expected_y = 32'sd205;
            5: expected_y = 32'sd469;
            6: expected_y = 32'sd368;
            7: expected_y = 32'sd993;
            8: expected_y = 32'sd388;
            9: expected_y = 32'sd102;
            10: expected_y = 32'sd0;
            11: expected_y = -32'sd308;
            12: expected_y = 32'sd596;
            13: expected_y = 32'sd613;
            14: expected_y = 32'sd601;
            15: expected_y = 32'sd555;
            default: expected_y = '0;
          endcase
        end
        30: begin
          case (row)
            0: expected_y = 32'sd503;
            1: expected_y = -32'sd804;
            2: expected_y = 32'sd57;
            3: expected_y = 32'sd190;
            4: expected_y = -32'sd930;
            5: expected_y = 32'sd143;
            6: expected_y = -32'sd916;
            7: expected_y = 32'sd138;
            8: expected_y = 32'sd70;
            9: expected_y = -32'sd95;
            10: expected_y = 32'sd0;
            11: expected_y = -32'sd462;
            12: expected_y = -32'sd243;
            13: expected_y = 32'sd693;
            14: expected_y = -32'sd1197;
            15: expected_y = -32'sd576;
            default: expected_y = '0;
          endcase
        end
        31: begin
          case (row)
            0: expected_y = 32'sd55;
            1: expected_y = -32'sd615;
            2: expected_y = -32'sd255;
            3: expected_y = -32'sd493;
            4: expected_y = 32'sd143;
            5: expected_y = -32'sd784;
            6: expected_y = 32'sd978;
            7: expected_y = 32'sd79;
            8: expected_y = 32'sd51;
            9: expected_y = -32'sd95;
            10: expected_y = 32'sd0;
            11: expected_y = 32'sd220;
            12: expected_y = 32'sd294;
            13: expected_y = 32'sd96;
            14: expected_y = 32'sd449;
            15: expected_y = -32'sd555;
            default: expected_y = '0;
          endcase
        end
        32: begin
          case (row)
            0: expected_y = -32'sd269;
            1: expected_y = -32'sd367;
            2: expected_y = 32'sd662;
            3: expected_y = -32'sd545;
            4: expected_y = 32'sd64;
            5: expected_y = 32'sd251;
            6: expected_y = 32'sd1147;
            7: expected_y = 32'sd119;
            8: expected_y = -32'sd237;
            9: expected_y = 32'sd141;
            10: expected_y = 32'sd0;
            11: expected_y = 32'sd136;
            12: expected_y = 32'sd359;
            13: expected_y = -32'sd776;
            14: expected_y = -32'sd39;
            15: expected_y = 32'sd607;
            default: expected_y = '0;
          endcase
        end
        33: begin
          case (row)
            0: expected_y = -32'sd93;
            1: expected_y = 32'sd467;
            2: expected_y = -32'sd403;
            3: expected_y = -32'sd124;
            4: expected_y = 32'sd251;
            5: expected_y = 32'sd691;
            6: expected_y = -32'sd184;
            7: expected_y = 32'sd863;
            8: expected_y = -32'sd133;
            9: expected_y = 32'sd88;
            10: expected_y = 32'sd0;
            11: expected_y = 32'sd544;
            12: expected_y = 32'sd579;
            13: expected_y = -32'sd319;
            14: expected_y = 32'sd432;
            15: expected_y = 32'sd3;
            default: expected_y = '0;
          endcase
        end
        34: begin
          case (row)
            0: expected_y = 32'sd91;
            1: expected_y = -32'sd279;
            2: expected_y = -32'sd883;
            3: expected_y = 32'sd166;
            4: expected_y = 32'sd595;
            5: expected_y = -32'sd51;
            6: expected_y = 32'sd669;
            7: expected_y = 32'sd53;
            8: expected_y = 32'sd107;
            9: expected_y = -32'sd89;
            10: expected_y = 32'sd0;
            11: expected_y = 32'sd375;
            12: expected_y = 32'sd305;
            13: expected_y = 32'sd14;
            14: expected_y = 32'sd380;
            15: expected_y = -32'sd64;
            default: expected_y = '0;
          endcase
        end
        35: begin
          case (row)
            0: expected_y = 32'sd376;
            1: expected_y = 32'sd177;
            2: expected_y = 32'sd620;
            3: expected_y = 32'sd50;
            4: expected_y = 32'sd614;
            5: expected_y = 32'sd193;
            6: expected_y = 32'sd180;
            7: expected_y = -32'sd698;
            8: expected_y = 32'sd580;
            9: expected_y = 32'sd547;
            10: expected_y = 32'sd0;
            11: expected_y = -32'sd416;
            12: expected_y = 32'sd843;
            13: expected_y = 32'sd424;
            14: expected_y = 32'sd224;
            15: expected_y = -32'sd205;
            default: expected_y = '0;
          endcase
        end
        36: begin
          case (row)
            0: expected_y = -32'sd727;
            1: expected_y = 32'sd28;
            2: expected_y = -32'sd6;
            3: expected_y = 32'sd233;
            4: expected_y = -32'sd287;
            5: expected_y = -32'sd412;
            6: expected_y = -32'sd194;
            7: expected_y = 32'sd369;
            8: expected_y = -32'sd488;
            9: expected_y = -32'sd76;
            10: expected_y = 32'sd0;
            11: expected_y = -32'sd318;
            12: expected_y = 32'sd485;
            13: expected_y = -32'sd596;
            14: expected_y = -32'sd437;
            15: expected_y = 32'sd41;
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
    set_x(6, 87);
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
    set_x(19, -120);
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
    set_x(35, -105);
    set_x(36, 0);
    set_x(37, 0);
    set_x(38, 0);
    set_x(39, 0);
    set_x(40, 0);
    set_x(41, 0);
    set_x(42, 0);
    set_x(43, -91);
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
    set_x(0, 43);
    set_x(1, -19);
    set_x(2, 26);
    set_x(3, -91);
    set_x(4, 33);
    set_x(5, -40);
    set_x(6, 52);
    set_x(7, -40);
    set_x(8, -111);
    set_x(9, -6);
    set_x(10, -30);
    set_x(11, -44);
    set_x(12, 49);
    set_x(13, 57);
    set_x(14, -47);
    set_x(15, 38);
    set_x(16, -4);
    set_x(17, 49);
    set_x(18, -82);
    set_x(19, -68);
    set_x(20, -123);
    set_x(21, -57);
    set_x(22, -19);
    set_x(23, 119);
    set_x(24, -81);
    set_x(25, 89);
    set_x(26, 19);
    set_x(27, 115);
    set_x(28, -75);
    set_x(29, -126);
    set_x(30, -90);
    set_x(31, -75);
    set_x(32, -117);
    set_x(33, -57);
    set_x(34, 15);
    set_x(35, 69);
    set_x(36, 18);
    set_x(37, 50);
    set_x(38, 1);
    set_x(39, 74);
    set_x(40, -37);
    set_x(41, -16);
    set_x(42, -78);
    set_x(43, 83);
    set_x(44, -22);
    set_x(45, -14);
    set_x(46, -116);
    set_x(47, 31);
    set_x(48, -122);
    set_x(49, 28);
    set_x(50, -76);
    set_x(51, 26);
    set_x(52, 52);
    set_x(53, -44);
    set_x(54, -35);
    set_x(55, 11);
    set_x(56, 112);
    set_x(57, -55);
    set_x(58, -101);
    set_x(59, -28);
    set_x(60, 5);
    set_x(61, -114);
    set_x(62, 78);
    set_x(63, 122);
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
    set_x(0, -16);
    set_x(1, 113);
    set_x(2, -50);
    set_x(3, 93);
    set_x(4, -39);
    set_x(5, 75);
    set_x(6, -15);
    set_x(7, 100);
    set_x(8, -117);
    set_x(9, 49);
    set_x(10, 93);
    set_x(11, 73);
    set_x(12, -65);
    set_x(13, -17);
    set_x(14, -109);
    set_x(15, 102);
    set_x(16, -123);
    set_x(17, 68);
    set_x(18, -107);
    set_x(19, 83);
    set_x(20, 48);
    set_x(21, 13);
    set_x(22, 86);
    set_x(23, 125);
    set_x(24, 20);
    set_x(25, 8);
    set_x(26, 3);
    set_x(27, -104);
    set_x(28, 65);
    set_x(29, -1);
    set_x(30, -72);
    set_x(31, 63);
    set_x(32, 101);
    set_x(33, -103);
    set_x(34, 62);
    set_x(35, -118);
    set_x(36, -82);
    set_x(37, 68);
    set_x(38, -39);
    set_x(39, 8);
    set_x(40, 18);
    set_x(41, 99);
    set_x(42, -9);
    set_x(43, 40);
    set_x(44, 93);
    set_x(45, -33);
    set_x(46, 0);
    set_x(47, -114);
    set_x(48, -93);
    set_x(49, -108);
    set_x(50, -70);
    set_x(51, 61);
    set_x(52, -57);
    set_x(53, 64);
    set_x(54, -86);
    set_x(55, 49);
    set_x(56, -69);
    set_x(57, -27);
    set_x(58, -105);
    set_x(59, 51);
    set_x(60, 73);
    set_x(61, 66);
    set_x(62, -125);
    set_x(63, -102);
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
    set_x(0, -101);
    set_x(1, -34);
    set_x(2, 67);
    set_x(3, -14);
    set_x(4, -1);
    set_x(5, -8);
    set_x(6, -46);
    set_x(7, -8);
    set_x(8, -6);
    set_x(9, -3);
    set_x(10, 86);
    set_x(11, -22);
    set_x(12, -77);
    set_x(13, 74);
    set_x(14, 59);
    set_x(15, -77);
    set_x(16, -4);
    set_x(17, 63);
    set_x(18, 72);
    set_x(19, -88);
    set_x(20, 7);
    set_x(21, -114);
    set_x(22, -31);
    set_x(23, -84);
    set_x(24, 76);
    set_x(25, 103);
    set_x(26, 111);
    set_x(27, 15);
    set_x(28, 66);
    set_x(29, -110);
    set_x(30, 66);
    set_x(31, 78);
    set_x(32, -43);
    set_x(33, 36);
    set_x(34, 116);
    set_x(35, -8);
    set_x(36, -52);
    set_x(37, -61);
    set_x(38, -65);
    set_x(39, 31);
    set_x(40, -128);
    set_x(41, -117);
    set_x(42, 90);
    set_x(43, -80);
    set_x(44, -10);
    set_x(45, -96);
    set_x(46, 9);
    set_x(47, -88);
    set_x(48, -33);
    set_x(49, -49);
    set_x(50, -123);
    set_x(51, 36);
    set_x(52, 37);
    set_x(53, -47);
    set_x(54, 34);
    set_x(55, 72);
    set_x(56, 3);
    set_x(57, 91);
    set_x(58, 52);
    set_x(59, -18);
    set_x(60, -120);
    set_x(61, -119);
    set_x(62, -16);
    set_x(63, 79);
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
    set_x(0, -18);
    set_x(1, 78);
    set_x(2, -124);
    set_x(3, -74);
    set_x(4, -85);
    set_x(5, 62);
    set_x(6, -102);
    set_x(7, -84);
    set_x(8, -34);
    set_x(9, -104);
    set_x(10, -40);
    set_x(11, 99);
    set_x(12, 103);
    set_x(13, -22);
    set_x(14, -20);
    set_x(15, 102);
    set_x(16, -55);
    set_x(17, -99);
    set_x(18, 33);
    set_x(19, -108);
    set_x(20, -99);
    set_x(21, -48);
    set_x(22, -73);
    set_x(23, 98);
    set_x(24, -82);
    set_x(25, 81);
    set_x(26, -94);
    set_x(27, 61);
    set_x(28, -92);
    set_x(29, 73);
    set_x(30, 8);
    set_x(31, 28);
    set_x(32, -4);
    set_x(33, 98);
    set_x(34, 41);
    set_x(35, -36);
    set_x(36, -1);
    set_x(37, -35);
    set_x(38, 96);
    set_x(39, 29);
    set_x(40, -61);
    set_x(41, -83);
    set_x(42, -40);
    set_x(43, -119);
    set_x(44, 42);
    set_x(45, 80);
    set_x(46, -61);
    set_x(47, -80);
    set_x(48, 114);
    set_x(49, 26);
    set_x(50, 120);
    set_x(51, 42);
    set_x(52, -57);
    set_x(53, -39);
    set_x(54, 119);
    set_x(55, 59);
    set_x(56, 48);
    set_x(57, 127);
    set_x(58, -42);
    set_x(59, 122);
    set_x(60, 100);
    set_x(61, 2);
    set_x(62, -28);
    set_x(63, -30);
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
    set_x(0, -94);
    set_x(1, -124);
    set_x(2, 109);
    set_x(3, 17);
    set_x(4, -116);
    set_x(5, -65);
    set_x(6, 53);
    set_x(7, -75);
    set_x(8, -90);
    set_x(9, 73);
    set_x(10, -121);
    set_x(11, 13);
    set_x(12, 18);
    set_x(13, 111);
    set_x(14, 54);
    set_x(15, -43);
    set_x(16, -70);
    set_x(17, 26);
    set_x(18, -6);
    set_x(19, 126);
    set_x(20, 127);
    set_x(21, -22);
    set_x(22, 40);
    set_x(23, 20);
    set_x(24, -20);
    set_x(25, -67);
    set_x(26, -100);
    set_x(27, 80);
    set_x(28, -18);
    set_x(29, -64);
    set_x(30, -21);
    set_x(31, 88);
    set_x(32, -7);
    set_x(33, -23);
    set_x(34, -64);
    set_x(35, 45);
    set_x(36, -17);
    set_x(37, -3);
    set_x(38, -45);
    set_x(39, 36);
    set_x(40, -83);
    set_x(41, 100);
    set_x(42, 23);
    set_x(43, -2);
    set_x(44, -53);
    set_x(45, 51);
    set_x(46, 125);
    set_x(47, -57);
    set_x(48, -92);
    set_x(49, 40);
    set_x(50, 80);
    set_x(51, 91);
    set_x(52, 115);
    set_x(53, -72);
    set_x(54, -63);
    set_x(55, -39);
    set_x(56, 125);
    set_x(57, 67);
    set_x(58, -31);
    set_x(59, -42);
    set_x(60, -70);
    set_x(61, -114);
    set_x(62, -15);
    set_x(63, 64);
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
    set_x(0, -78);
    set_x(1, 72);
    set_x(2, -127);
    set_x(3, 72);
    set_x(4, 16);
    set_x(5, -125);
    set_x(6, 72);
    set_x(7, -118);
    set_x(8, -25);
    set_x(9, -44);
    set_x(10, 59);
    set_x(11, -57);
    set_x(12, 29);
    set_x(13, 81);
    set_x(14, -74);
    set_x(15, 106);
    set_x(16, -76);
    set_x(17, -113);
    set_x(18, -99);
    set_x(19, -31);
    set_x(20, -89);
    set_x(21, -5);
    set_x(22, 50);
    set_x(23, -12);
    set_x(24, -86);
    set_x(25, 12);
    set_x(26, -86);
    set_x(27, 41);
    set_x(28, 58);
    set_x(29, -2);
    set_x(30, 65);
    set_x(31, -48);
    set_x(32, -93);
    set_x(33, -5);
    set_x(34, 27);
    set_x(35, -117);
    set_x(36, -20);
    set_x(37, -77);
    set_x(38, 125);
    set_x(39, -69);
    set_x(40, -78);
    set_x(41, 47);
    set_x(42, -12);
    set_x(43, 117);
    set_x(44, 38);
    set_x(45, 87);
    set_x(46, -37);
    set_x(47, 28);
    set_x(48, -27);
    set_x(49, -96);
    set_x(50, 92);
    set_x(51, -69);
    set_x(52, 77);
    set_x(53, 5);
    set_x(54, -118);
    set_x(55, -45);
    set_x(56, 70);
    set_x(57, 125);
    set_x(58, -63);
    set_x(59, 109);
    set_x(60, 6);
    set_x(61, -51);
    set_x(62, -26);
    set_x(63, -125);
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
    set_x(0, -40);
    set_x(1, -98);
    set_x(2, -104);
    set_x(3, -76);
    set_x(4, -24);
    set_x(5, -46);
    set_x(6, 36);
    set_x(7, -12);
    set_x(8, 37);
    set_x(9, -16);
    set_x(10, 112);
    set_x(11, 16);
    set_x(12, 118);
    set_x(13, -75);
    set_x(14, 115);
    set_x(15, -16);
    set_x(16, -118);
    set_x(17, -118);
    set_x(18, -34);
    set_x(19, -18);
    set_x(20, -19);
    set_x(21, -112);
    set_x(22, 32);
    set_x(23, -74);
    set_x(24, -41);
    set_x(25, -80);
    set_x(26, -116);
    set_x(27, -69);
    set_x(28, -89);
    set_x(29, 8);
    set_x(30, -105);
    set_x(31, 101);
    set_x(32, 31);
    set_x(33, -95);
    set_x(34, -48);
    set_x(35, -77);
    set_x(36, -63);
    set_x(37, 58);
    set_x(38, 112);
    set_x(39, 23);
    set_x(40, -128);
    set_x(41, 27);
    set_x(42, 55);
    set_x(43, 11);
    set_x(44, -103);
    set_x(45, 114);
    set_x(46, -7);
    set_x(47, 23);
    set_x(48, -47);
    set_x(49, -125);
    set_x(50, 10);
    set_x(51, 38);
    set_x(52, 63);
    set_x(53, -40);
    set_x(54, 37);
    set_x(55, 35);
    set_x(56, -7);
    set_x(57, 86);
    set_x(58, -52);
    set_x(59, -88);
    set_x(60, -16);
    set_x(61, -89);
    set_x(62, 41);
    set_x(63, -91);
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
    set_x(0, -9);
    set_x(1, -91);
    set_x(2, -120);
    set_x(3, -117);
    set_x(4, 43);
    set_x(5, 38);
    set_x(6, 121);
    set_x(7, -110);
    set_x(8, 50);
    set_x(9, -120);
    set_x(10, 8);
    set_x(11, -113);
    set_x(12, -18);
    set_x(13, -90);
    set_x(14, -125);
    set_x(15, -72);
    set_x(16, -29);
    set_x(17, 118);
    set_x(18, -96);
    set_x(19, -57);
    set_x(20, 58);
    set_x(21, 22);
    set_x(22, 84);
    set_x(23, 36);
    set_x(24, -13);
    set_x(25, 56);
    set_x(26, -80);
    set_x(27, -120);
    set_x(28, 46);
    set_x(29, 5);
    set_x(30, -47);
    set_x(31, -111);
    set_x(32, 81);
    set_x(33, 50);
    set_x(34, -32);
    set_x(35, -41);
    set_x(36, 32);
    set_x(37, 56);
    set_x(38, 95);
    set_x(39, -49);
    set_x(40, -88);
    set_x(41, -43);
    set_x(42, -95);
    set_x(43, -79);
    set_x(44, -92);
    set_x(45, 9);
    set_x(46, -95);
    set_x(47, -69);
    set_x(48, 82);
    set_x(49, -79);
    set_x(50, -36);
    set_x(51, -76);
    set_x(52, 67);
    set_x(53, 107);
    set_x(54, 45);
    set_x(55, -41);
    set_x(56, 104);
    set_x(57, -124);
    set_x(58, 106);
    set_x(59, 36);
    set_x(60, 56);
    set_x(61, -89);
    set_x(62, 105);
    set_x(63, -45);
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
    set_x(0, -29);
    set_x(1, -36);
    set_x(2, -14);
    set_x(3, 123);
    set_x(4, 123);
    set_x(5, -116);
    set_x(6, -95);
    set_x(7, 96);
    set_x(8, 44);
    set_x(9, 123);
    set_x(10, -38);
    set_x(11, -72);
    set_x(12, 116);
    set_x(13, 105);
    set_x(14, -50);
    set_x(15, -54);
    set_x(16, -11);
    set_x(17, -3);
    set_x(18, 107);
    set_x(19, 36);
    set_x(20, -118);
    set_x(21, 69);
    set_x(22, 30);
    set_x(23, -108);
    set_x(24, -38);
    set_x(25, -67);
    set_x(26, 53);
    set_x(27, 47);
    set_x(28, 73);
    set_x(29, 34);
    set_x(30, -68);
    set_x(31, 28);
    set_x(32, -66);
    set_x(33, -36);
    set_x(34, 124);
    set_x(35, 71);
    set_x(36, -63);
    set_x(37, 116);
    set_x(38, 5);
    set_x(39, -2);
    set_x(40, -96);
    set_x(41, 59);
    set_x(42, 87);
    set_x(43, 116);
    set_x(44, -115);
    set_x(45, 39);
    set_x(46, 34);
    set_x(47, 114);
    set_x(48, 2);
    set_x(49, -98);
    set_x(50, 38);
    set_x(51, -34);
    set_x(52, 47);
    set_x(53, -51);
    set_x(54, 123);
    set_x(55, -9);
    set_x(56, -8);
    set_x(57, -91);
    set_x(58, -107);
    set_x(59, 1);
    set_x(60, 82);
    set_x(61, -97);
    set_x(62, 123);
    set_x(63, -93);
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
    set_x(1, 55);
    set_x(2, 29);
    set_x(3, -115);
    set_x(4, -119);
    set_x(5, -8);
    set_x(6, -109);
    set_x(7, 16);
    set_x(8, 116);
    set_x(9, 96);
    set_x(10, 16);
    set_x(11, 109);
    set_x(12, -60);
    set_x(13, 117);
    set_x(14, -60);
    set_x(15, -96);
    set_x(16, -104);
    set_x(17, -21);
    set_x(18, -20);
    set_x(19, 6);
    set_x(20, 127);
    set_x(21, -4);
    set_x(22, 101);
    set_x(23, 1);
    set_x(24, 78);
    set_x(25, -14);
    set_x(26, 45);
    set_x(27, 125);
    set_x(28, -50);
    set_x(29, 99);
    set_x(30, -116);
    set_x(31, -65);
    set_x(32, 66);
    set_x(33, -44);
    set_x(34, 27);
    set_x(35, -80);
    set_x(36, 11);
    set_x(37, -23);
    set_x(38, -16);
    set_x(39, -61);
    set_x(40, -22);
    set_x(41, -29);
    set_x(42, -120);
    set_x(43, 20);
    set_x(44, 119);
    set_x(45, 119);
    set_x(46, 36);
    set_x(47, 9);
    set_x(48, -55);
    set_x(49, 109);
    set_x(50, -41);
    set_x(51, -53);
    set_x(52, 76);
    set_x(53, 99);
    set_x(54, 14);
    set_x(55, 97);
    set_x(56, 10);
    set_x(57, -110);
    set_x(58, 26);
    set_x(59, -116);
    set_x(60, -124);
    set_x(61, 63);
    set_x(62, -24);
    set_x(63, -48);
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
    set_x(0, 59);
    set_x(1, -114);
    set_x(2, -104);
    set_x(3, -76);
    set_x(4, -27);
    set_x(5, -81);
    set_x(6, 4);
    set_x(7, 25);
    set_x(8, 57);
    set_x(9, -73);
    set_x(10, 68);
    set_x(11, 48);
    set_x(12, -97);
    set_x(13, -70);
    set_x(14, 93);
    set_x(15, 80);
    set_x(16, 81);
    set_x(17, 110);
    set_x(18, -107);
    set_x(19, 86);
    set_x(20, 107);
    set_x(21, -58);
    set_x(22, -10);
    set_x(23, 22);
    set_x(24, -20);
    set_x(25, 75);
    set_x(26, -45);
    set_x(27, -54);
    set_x(28, -46);
    set_x(29, 83);
    set_x(30, 94);
    set_x(31, 29);
    set_x(32, -126);
    set_x(33, 29);
    set_x(34, 71);
    set_x(35, -110);
    set_x(36, -75);
    set_x(37, -59);
    set_x(38, -97);
    set_x(39, -40);
    set_x(40, 23);
    set_x(41, 23);
    set_x(42, -115);
    set_x(43, 83);
    set_x(44, 77);
    set_x(45, 116);
    set_x(46, -8);
    set_x(47, 112);
    set_x(48, -84);
    set_x(49, 3);
    set_x(50, -75);
    set_x(51, 122);
    set_x(52, -106);
    set_x(53, -104);
    set_x(54, 121);
    set_x(55, 6);
    set_x(56, -21);
    set_x(57, 63);
    set_x(58, -29);
    set_x(59, 115);
    set_x(60, 76);
    set_x(61, 97);
    set_x(62, 100);
    set_x(63, 15);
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
    set_x(0, -108);
    set_x(1, 51);
    set_x(2, 10);
    set_x(3, 26);
    set_x(4, 89);
    set_x(5, 53);
    set_x(6, 99);
    set_x(7, -105);
    set_x(8, -64);
    set_x(9, -8);
    set_x(10, 67);
    set_x(11, 60);
    set_x(12, -42);
    set_x(13, 111);
    set_x(14, 120);
    set_x(15, -38);
    set_x(16, -42);
    set_x(17, 65);
    set_x(18, 25);
    set_x(19, 51);
    set_x(20, -77);
    set_x(21, -26);
    set_x(22, 120);
    set_x(23, 69);
    set_x(24, -121);
    set_x(25, 117);
    set_x(26, 50);
    set_x(27, 110);
    set_x(28, -3);
    set_x(29, -16);
    set_x(30, 12);
    set_x(31, 99);
    set_x(32, 7);
    set_x(33, 97);
    set_x(34, 124);
    set_x(35, 102);
    set_x(36, 94);
    set_x(37, -64);
    set_x(38, -118);
    set_x(39, -15);
    set_x(40, 91);
    set_x(41, 98);
    set_x(42, 7);
    set_x(43, 7);
    set_x(44, -26);
    set_x(45, -23);
    set_x(46, 122);
    set_x(47, 34);
    set_x(48, 60);
    set_x(49, 68);
    set_x(50, 107);
    set_x(51, -118);
    set_x(52, -8);
    set_x(53, -95);
    set_x(54, 124);
    set_x(55, -19);
    set_x(56, 59);
    set_x(57, 100);
    set_x(58, 22);
    set_x(59, -74);
    set_x(60, -19);
    set_x(61, -23);
    set_x(62, -9);
    set_x(63, -77);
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
    set_x(0, -34);
    set_x(1, 36);
    set_x(2, -79);
    set_x(3, -26);
    set_x(4, 34);
    set_x(5, 37);
    set_x(6, -40);
    set_x(7, -30);
    set_x(8, -87);
    set_x(9, 65);
    set_x(10, 125);
    set_x(11, 31);
    set_x(12, 55);
    set_x(13, 87);
    set_x(14, 80);
    set_x(15, 61);
    set_x(16, 87);
    set_x(17, 93);
    set_x(18, -116);
    set_x(19, -29);
    set_x(20, 97);
    set_x(21, -37);
    set_x(22, -87);
    set_x(23, -96);
    set_x(24, 40);
    set_x(25, -78);
    set_x(26, -44);
    set_x(27, -86);
    set_x(28, -70);
    set_x(29, -69);
    set_x(30, -48);
    set_x(31, 121);
    set_x(32, -80);
    set_x(33, -58);
    set_x(34, -7);
    set_x(35, -78);
    set_x(36, -73);
    set_x(37, -56);
    set_x(38, -107);
    set_x(39, -79);
    set_x(40, 115);
    set_x(41, -100);
    set_x(42, 16);
    set_x(43, 116);
    set_x(44, -41);
    set_x(45, -33);
    set_x(46, -16);
    set_x(47, 54);
    set_x(48, 34);
    set_x(49, 104);
    set_x(50, 73);
    set_x(51, 42);
    set_x(52, -31);
    set_x(53, -48);
    set_x(54, -65);
    set_x(55, 19);
    set_x(56, -53);
    set_x(57, 13);
    set_x(58, 127);
    set_x(59, -99);
    set_x(60, 36);
    set_x(61, -39);
    set_x(62, 3);
    set_x(63, -46);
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
    set_x(0, -91);
    set_x(1, -29);
    set_x(2, -34);
    set_x(3, 73);
    set_x(4, -21);
    set_x(5, -33);
    set_x(6, -32);
    set_x(7, -122);
    set_x(8, -23);
    set_x(9, -56);
    set_x(10, -4);
    set_x(11, 21);
    set_x(12, 124);
    set_x(13, -18);
    set_x(14, -65);
    set_x(15, -37);
    set_x(16, -6);
    set_x(17, 77);
    set_x(18, 6);
    set_x(19, -38);
    set_x(20, -5);
    set_x(21, 96);
    set_x(22, 27);
    set_x(23, -92);
    set_x(24, 40);
    set_x(25, 31);
    set_x(26, -11);
    set_x(27, -32);
    set_x(28, 82);
    set_x(29, 87);
    set_x(30, -89);
    set_x(31, -84);
    set_x(32, 127);
    set_x(33, -64);
    set_x(34, -127);
    set_x(35, 87);
    set_x(36, 86);
    set_x(37, -127);
    set_x(38, -19);
    set_x(39, 6);
    set_x(40, -5);
    set_x(41, 75);
    set_x(42, -42);
    set_x(43, 13);
    set_x(44, -34);
    set_x(45, 107);
    set_x(46, -5);
    set_x(47, 124);
    set_x(48, 103);
    set_x(49, 39);
    set_x(50, -42);
    set_x(51, -30);
    set_x(52, -50);
    set_x(53, -13);
    set_x(54, -42);
    set_x(55, 9);
    set_x(56, 100);
    set_x(57, -22);
    set_x(58, -92);
    set_x(59, 34);
    set_x(60, -70);
    set_x(61, -63);
    set_x(62, -67);
    set_x(63, -66);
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
    set_x(0, 78);
    set_x(1, 124);
    set_x(2, -82);
    set_x(3, 55);
    set_x(4, -108);
    set_x(5, -81);
    set_x(6, -93);
    set_x(7, -88);
    set_x(8, 27);
    set_x(9, 1);
    set_x(10, -114);
    set_x(11, -112);
    set_x(12, -58);
    set_x(13, -105);
    set_x(14, 101);
    set_x(15, -112);
    set_x(16, -105);
    set_x(17, 119);
    set_x(18, -86);
    set_x(19, 85);
    set_x(20, -11);
    set_x(21, 63);
    set_x(22, -82);
    set_x(23, -104);
    set_x(24, -50);
    set_x(25, 50);
    set_x(26, 97);
    set_x(27, -8);
    set_x(28, -105);
    set_x(29, -8);
    set_x(30, -29);
    set_x(31, -81);
    set_x(32, -44);
    set_x(33, 127);
    set_x(34, 56);
    set_x(35, 52);
    set_x(36, 77);
    set_x(37, -48);
    set_x(38, -63);
    set_x(39, -111);
    set_x(40, -58);
    set_x(41, 3);
    set_x(42, -21);
    set_x(43, -13);
    set_x(44, -30);
    set_x(45, -109);
    set_x(46, 92);
    set_x(47, 52);
    set_x(48, 122);
    set_x(49, -96);
    set_x(50, -59);
    set_x(51, -116);
    set_x(52, -55);
    set_x(53, 106);
    set_x(54, 86);
    set_x(55, -127);
    set_x(56, -54);
    set_x(57, 55);
    set_x(58, 65);
    set_x(59, 116);
    set_x(60, 93);
    set_x(61, 101);
    set_x(62, 92);
    set_x(63, 94);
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
    set_x(0, -12);
    set_x(1, -83);
    set_x(2, -101);
    set_x(3, -125);
    set_x(4, -13);
    set_x(5, -118);
    set_x(6, -89);
    set_x(7, -73);
    set_x(8, 0);
    set_x(9, -65);
    set_x(10, -106);
    set_x(11, -51);
    set_x(12, -57);
    set_x(13, -114);
    set_x(14, 117);
    set_x(15, 49);
    set_x(16, -38);
    set_x(17, -19);
    set_x(18, 14);
    set_x(19, -1);
    set_x(20, 124);
    set_x(21, 86);
    set_x(22, -98);
    set_x(23, -9);
    set_x(24, 21);
    set_x(25, 49);
    set_x(26, 36);
    set_x(27, 30);
    set_x(28, -65);
    set_x(29, 126);
    set_x(30, 81);
    set_x(31, -82);
    set_x(32, 61);
    set_x(33, 46);
    set_x(34, 13);
    set_x(35, -16);
    set_x(36, -5);
    set_x(37, -106);
    set_x(38, 99);
    set_x(39, 6);
    set_x(40, 105);
    set_x(41, -39);
    set_x(42, 74);
    set_x(43, 44);
    set_x(44, 73);
    set_x(45, -94);
    set_x(46, -114);
    set_x(47, -11);
    set_x(48, -22);
    set_x(49, 123);
    set_x(50, -118);
    set_x(51, -122);
    set_x(52, 112);
    set_x(53, 69);
    set_x(54, -55);
    set_x(55, -23);
    set_x(56, 94);
    set_x(57, -55);
    set_x(58, 58);
    set_x(59, -102);
    set_x(60, 103);
    set_x(61, -64);
    set_x(62, -21);
    set_x(63, 54);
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
    set_x(0, -29);
    set_x(1, -1);
    set_x(2, -103);
    set_x(3, 34);
    set_x(4, -21);
    set_x(5, -68);
    set_x(6, -56);
    set_x(7, 88);
    set_x(8, -22);
    set_x(9, -105);
    set_x(10, 25);
    set_x(11, 23);
    set_x(12, -38);
    set_x(13, -41);
    set_x(14, -87);
    set_x(15, 25);
    set_x(16, 101);
    set_x(17, -62);
    set_x(18, 0);
    set_x(19, -6);
    set_x(20, 82);
    set_x(21, -30);
    set_x(22, -66);
    set_x(23, 9);
    set_x(24, 110);
    set_x(25, -87);
    set_x(26, -123);
    set_x(27, -124);
    set_x(28, -103);
    set_x(29, -38);
    set_x(30, -90);
    set_x(31, -31);
    set_x(32, -14);
    set_x(33, 100);
    set_x(34, 114);
    set_x(35, 67);
    set_x(36, 85);
    set_x(37, -32);
    set_x(38, 55);
    set_x(39, 103);
    set_x(40, 72);
    set_x(41, -50);
    set_x(42, 66);
    set_x(43, -27);
    set_x(44, -126);
    set_x(45, 12);
    set_x(46, -59);
    set_x(47, 9);
    set_x(48, 2);
    set_x(49, -21);
    set_x(50, 9);
    set_x(51, 59);
    set_x(52, 108);
    set_x(53, 105);
    set_x(54, 100);
    set_x(55, -32);
    set_x(56, 14);
    set_x(57, -107);
    set_x(58, -65);
    set_x(59, -84);
    set_x(60, 92);
    set_x(61, -55);
    set_x(62, -61);
    set_x(63, 14);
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
    set_x(0, -67);
    set_x(1, -66);
    set_x(2, 87);
    set_x(3, 22);
    set_x(4, -93);
    set_x(5, 12);
    set_x(6, -128);
    set_x(7, -72);
    set_x(8, -94);
    set_x(9, 75);
    set_x(10, -79);
    set_x(11, -67);
    set_x(12, -124);
    set_x(13, -78);
    set_x(14, -43);
    set_x(15, -70);
    set_x(16, 99);
    set_x(17, 29);
    set_x(18, 111);
    set_x(19, 41);
    set_x(20, 46);
    set_x(21, -45);
    set_x(22, -111);
    set_x(23, 67);
    set_x(24, 71);
    set_x(25, -101);
    set_x(26, -25);
    set_x(27, -23);
    set_x(28, -11);
    set_x(29, 37);
    set_x(30, 26);
    set_x(31, -125);
    set_x(32, -40);
    set_x(33, 88);
    set_x(34, 70);
    set_x(35, -47);
    set_x(36, -66);
    set_x(37, -13);
    set_x(38, -47);
    set_x(39, -19);
    set_x(40, 35);
    set_x(41, -23);
    set_x(42, 120);
    set_x(43, 124);
    set_x(44, 70);
    set_x(45, -65);
    set_x(46, 120);
    set_x(47, -118);
    set_x(48, 117);
    set_x(49, 89);
    set_x(50, 72);
    set_x(51, 89);
    set_x(52, -89);
    set_x(53, 79);
    set_x(54, -99);
    set_x(55, -22);
    set_x(56, 118);
    set_x(57, -11);
    set_x(58, 119);
    set_x(59, 110);
    set_x(60, 67);
    set_x(61, -34);
    set_x(62, 108);
    set_x(63, 54);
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
    set_x(0, 123);
    set_x(1, 58);
    set_x(2, 7);
    set_x(3, -23);
    set_x(4, 36);
    set_x(5, 22);
    set_x(6, 26);
    set_x(7, -48);
    set_x(8, 97);
    set_x(9, 106);
    set_x(10, 16);
    set_x(11, 41);
    set_x(12, -93);
    set_x(13, -52);
    set_x(14, -122);
    set_x(15, 58);
    set_x(16, 12);
    set_x(17, 6);
    set_x(18, 99);
    set_x(19, 10);
    set_x(20, 19);
    set_x(21, 27);
    set_x(22, 56);
    set_x(23, -57);
    set_x(24, 61);
    set_x(25, 42);
    set_x(26, 28);
    set_x(27, -38);
    set_x(28, -62);
    set_x(29, 43);
    set_x(30, 103);
    set_x(31, 29);
    set_x(32, -9);
    set_x(33, 115);
    set_x(34, 127);
    set_x(35, 94);
    set_x(36, -25);
    set_x(37, 126);
    set_x(38, -74);
    set_x(39, 86);
    set_x(40, 79);
    set_x(41, -9);
    set_x(42, -43);
    set_x(43, -98);
    set_x(44, 62);
    set_x(45, -116);
    set_x(46, 20);
    set_x(47, 123);
    set_x(48, -34);
    set_x(49, -14);
    set_x(50, -79);
    set_x(51, 22);
    set_x(52, 81);
    set_x(53, 72);
    set_x(54, 34);
    set_x(55, -117);
    set_x(56, -32);
    set_x(57, 72);
    set_x(58, 12);
    set_x(59, -50);
    set_x(60, -52);
    set_x(61, 14);
    set_x(62, 34);
    set_x(63, 12);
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
    set_x(0, -30);
    set_x(1, 114);
    set_x(2, -119);
    set_x(3, -118);
    set_x(4, 106);
    set_x(5, 41);
    set_x(6, -87);
    set_x(7, 79);
    set_x(8, 35);
    set_x(9, 114);
    set_x(10, 123);
    set_x(11, -114);
    set_x(12, -90);
    set_x(13, -24);
    set_x(14, -127);
    set_x(15, -105);
    set_x(16, -79);
    set_x(17, 127);
    set_x(18, 6);
    set_x(19, 96);
    set_x(20, -20);
    set_x(21, 30);
    set_x(22, 119);
    set_x(23, 16);
    set_x(24, -94);
    set_x(25, 51);
    set_x(26, 88);
    set_x(27, -102);
    set_x(28, 69);
    set_x(29, -64);
    set_x(30, -124);
    set_x(31, -90);
    set_x(32, 14);
    set_x(33, -14);
    set_x(34, 93);
    set_x(35, -64);
    set_x(36, -21);
    set_x(37, 119);
    set_x(38, 65);
    set_x(39, -16);
    set_x(40, -10);
    set_x(41, 107);
    set_x(42, -75);
    set_x(43, -76);
    set_x(44, -81);
    set_x(45, -2);
    set_x(46, 35);
    set_x(47, 63);
    set_x(48, 122);
    set_x(49, -59);
    set_x(50, 51);
    set_x(51, 120);
    set_x(52, 20);
    set_x(53, 43);
    set_x(54, -104);
    set_x(55, 88);
    set_x(56, -113);
    set_x(57, 47);
    set_x(58, -48);
    set_x(59, -32);
    set_x(60, 44);
    set_x(61, 56);
    set_x(62, 50);
    set_x(63, -20);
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
    set_x(0, -16);
    set_x(1, 36);
    set_x(2, -46);
    set_x(3, -30);
    set_x(4, 98);
    set_x(5, -60);
    set_x(6, -62);
    set_x(7, 45);
    set_x(8, 103);
    set_x(9, -26);
    set_x(10, 55);
    set_x(11, 53);
    set_x(12, 121);
    set_x(13, -35);
    set_x(14, -54);
    set_x(15, 72);
    set_x(16, 70);
    set_x(17, 114);
    set_x(18, 83);
    set_x(19, 117);
    set_x(20, -114);
    set_x(21, 50);
    set_x(22, 114);
    set_x(23, 74);
    set_x(24, -12);
    set_x(25, -127);
    set_x(26, -44);
    set_x(27, -34);
    set_x(28, 12);
    set_x(29, 117);
    set_x(30, -75);
    set_x(31, 53);
    set_x(32, -67);
    set_x(33, -95);
    set_x(34, -49);
    set_x(35, -75);
    set_x(36, -52);
    set_x(37, -13);
    set_x(38, -89);
    set_x(39, -107);
    set_x(40, -60);
    set_x(41, -109);
    set_x(42, 61);
    set_x(43, -88);
    set_x(44, -96);
    set_x(45, -17);
    set_x(46, 78);
    set_x(47, -29);
    set_x(48, 59);
    set_x(49, -16);
    set_x(50, -64);
    set_x(51, 49);
    set_x(52, -15);
    set_x(53, 89);
    set_x(54, 70);
    set_x(55, -120);
    set_x(56, 101);
    set_x(57, 62);
    set_x(58, 37);
    set_x(59, -3);
    set_x(60, -88);
    set_x(61, 106);
    set_x(62, 79);
    set_x(63, 17);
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
    set_x(0, 33);
    set_x(1, 24);
    set_x(2, -67);
    set_x(3, -123);
    set_x(4, -60);
    set_x(5, -66);
    set_x(6, 59);
    set_x(7, -5);
    set_x(8, 83);
    set_x(9, 68);
    set_x(10, -22);
    set_x(11, -10);
    set_x(12, 18);
    set_x(13, -115);
    set_x(14, 104);
    set_x(15, 30);
    set_x(16, 66);
    set_x(17, 69);
    set_x(18, -4);
    set_x(19, -15);
    set_x(20, -37);
    set_x(21, 68);
    set_x(22, 22);
    set_x(23, 75);
    set_x(24, -89);
    set_x(25, -126);
    set_x(26, -111);
    set_x(27, 121);
    set_x(28, -78);
    set_x(29, 78);
    set_x(30, 12);
    set_x(31, -12);
    set_x(32, -68);
    set_x(33, -104);
    set_x(34, -8);
    set_x(35, 118);
    set_x(36, 60);
    set_x(37, -112);
    set_x(38, 82);
    set_x(39, -61);
    set_x(40, 32);
    set_x(41, 60);
    set_x(42, 98);
    set_x(43, 17);
    set_x(44, 123);
    set_x(45, -65);
    set_x(46, 3);
    set_x(47, 15);
    set_x(48, 3);
    set_x(49, 19);
    set_x(50, 46);
    set_x(51, -85);
    set_x(52, -113);
    set_x(53, 42);
    set_x(54, 35);
    set_x(55, -5);
    set_x(56, -45);
    set_x(57, 93);
    set_x(58, 51);
    set_x(59, 107);
    set_x(60, -48);
    set_x(61, 51);
    set_x(62, 12);
    set_x(63, 6);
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
    set_x(0, -67);
    set_x(1, -7);
    set_x(2, 100);
    set_x(3, 70);
    set_x(4, 87);
    set_x(5, 51);
    set_x(6, 99);
    set_x(7, -95);
    set_x(8, 77);
    set_x(9, 41);
    set_x(10, 99);
    set_x(11, -46);
    set_x(12, -90);
    set_x(13, 117);
    set_x(14, 123);
    set_x(15, -28);
    set_x(16, -5);
    set_x(17, 80);
    set_x(18, -73);
    set_x(19, -90);
    set_x(20, 59);
    set_x(21, 9);
    set_x(22, -95);
    set_x(23, 126);
    set_x(24, -19);
    set_x(25, 125);
    set_x(26, 98);
    set_x(27, 115);
    set_x(28, -3);
    set_x(29, -127);
    set_x(30, 45);
    set_x(31, -47);
    set_x(32, 4);
    set_x(33, -125);
    set_x(34, 11);
    set_x(35, -2);
    set_x(36, 82);
    set_x(37, -90);
    set_x(38, -84);
    set_x(39, 109);
    set_x(40, -112);
    set_x(41, -31);
    set_x(42, -34);
    set_x(43, 62);
    set_x(44, -107);
    set_x(45, 116);
    set_x(46, 123);
    set_x(47, 125);
    set_x(48, 100);
    set_x(49, -105);
    set_x(50, -91);
    set_x(51, 67);
    set_x(52, -43);
    set_x(53, -47);
    set_x(54, -19);
    set_x(55, 59);
    set_x(56, 109);
    set_x(57, 12);
    set_x(58, -76);
    set_x(59, 102);
    set_x(60, -32);
    set_x(61, 104);
    set_x(62, -104);
    set_x(63, -34);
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
    set_x(0, -11);
    set_x(1, -24);
    set_x(2, -91);
    set_x(3, 5);
    set_x(4, -10);
    set_x(5, -53);
    set_x(6, 107);
    set_x(7, 119);
    set_x(8, 35);
    set_x(9, -73);
    set_x(10, 54);
    set_x(11, 119);
    set_x(12, -14);
    set_x(13, -119);
    set_x(14, -84);
    set_x(15, 27);
    set_x(16, -108);
    set_x(17, -78);
    set_x(18, -86);
    set_x(19, -101);
    set_x(20, -67);
    set_x(21, -98);
    set_x(22, 88);
    set_x(23, 114);
    set_x(24, -100);
    set_x(25, 124);
    set_x(26, 107);
    set_x(27, 17);
    set_x(28, -106);
    set_x(29, -87);
    set_x(30, 58);
    set_x(31, 72);
    set_x(32, -29);
    set_x(33, -119);
    set_x(34, 54);
    set_x(35, -53);
    set_x(36, -30);
    set_x(37, -96);
    set_x(38, -122);
    set_x(39, -92);
    set_x(40, 125);
    set_x(41, -78);
    set_x(42, 121);
    set_x(43, 19);
    set_x(44, -4);
    set_x(45, -2);
    set_x(46, -42);
    set_x(47, -48);
    set_x(48, -61);
    set_x(49, 82);
    set_x(50, -91);
    set_x(51, 64);
    set_x(52, 29);
    set_x(53, 43);
    set_x(54, -34);
    set_x(55, -39);
    set_x(56, -104);
    set_x(57, -56);
    set_x(58, -81);
    set_x(59, 8);
    set_x(60, -91);
    set_x(61, -4);
    set_x(62, -39);
    set_x(63, 54);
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
    set_x(0, -79);
    set_x(1, -3);
    set_x(2, 127);
    set_x(3, 22);
    set_x(4, -41);
    set_x(5, -20);
    set_x(6, 78);
    set_x(7, -80);
    set_x(8, 72);
    set_x(9, 78);
    set_x(10, -51);
    set_x(11, 81);
    set_x(12, 24);
    set_x(13, -1);
    set_x(14, 105);
    set_x(15, 127);
    set_x(16, -37);
    set_x(17, -88);
    set_x(18, 18);
    set_x(19, 65);
    set_x(20, 48);
    set_x(21, 5);
    set_x(22, 117);
    set_x(23, -41);
    set_x(24, -2);
    set_x(25, -39);
    set_x(26, -65);
    set_x(27, -79);
    set_x(28, -31);
    set_x(29, -106);
    set_x(30, 123);
    set_x(31, 50);
    set_x(32, 121);
    set_x(33, 46);
    set_x(34, -96);
    set_x(35, -89);
    set_x(36, -115);
    set_x(37, 55);
    set_x(38, -40);
    set_x(39, -114);
    set_x(40, 117);
    set_x(41, 15);
    set_x(42, 65);
    set_x(43, -22);
    set_x(44, -73);
    set_x(45, -51);
    set_x(46, 47);
    set_x(47, 64);
    set_x(48, 120);
    set_x(49, -22);
    set_x(50, 120);
    set_x(51, 62);
    set_x(52, -50);
    set_x(53, 23);
    set_x(54, 25);
    set_x(55, -104);
    set_x(56, -38);
    set_x(57, -115);
    set_x(58, 73);
    set_x(59, 73);
    set_x(60, -108);
    set_x(61, 113);
    set_x(62, -24);
    set_x(63, -1);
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
    set_x(0, 26);
    set_x(1, -81);
    set_x(2, 5);
    set_x(3, 83);
    set_x(4, 92);
    set_x(5, 118);
    set_x(6, -57);
    set_x(7, 67);
    set_x(8, -79);
    set_x(9, -85);
    set_x(10, -32);
    set_x(11, -6);
    set_x(12, 95);
    set_x(13, 100);
    set_x(14, 75);
    set_x(15, -72);
    set_x(16, -18);
    set_x(17, 13);
    set_x(18, -45);
    set_x(19, -127);
    set_x(20, -13);
    set_x(21, 21);
    set_x(22, 87);
    set_x(23, 53);
    set_x(24, 69);
    set_x(25, 60);
    set_x(26, -119);
    set_x(27, 25);
    set_x(28, -6);
    set_x(29, 99);
    set_x(30, 92);
    set_x(31, 15);
    set_x(32, 61);
    set_x(33, -90);
    set_x(34, -76);
    set_x(35, 51);
    set_x(36, -87);
    set_x(37, -6);
    set_x(38, 98);
    set_x(39, 0);
    set_x(40, -6);
    set_x(41, -102);
    set_x(42, -99);
    set_x(43, 13);
    set_x(44, 97);
    set_x(45, 41);
    set_x(46, 29);
    set_x(47, 2);
    set_x(48, -124);
    set_x(49, 61);
    set_x(50, -82);
    set_x(51, -79);
    set_x(52, 5);
    set_x(53, -76);
    set_x(54, 87);
    set_x(55, -61);
    set_x(56, -44);
    set_x(57, -4);
    set_x(58, -119);
    set_x(59, -122);
    set_x(60, 8);
    set_x(61, -81);
    set_x(62, -122);
    set_x(63, -39);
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
    set_x(0, -92);
    set_x(1, -82);
    set_x(2, -128);
    set_x(3, 72);
    set_x(4, -77);
    set_x(5, -9);
    set_x(6, -126);
    set_x(7, -121);
    set_x(8, -37);
    set_x(9, -60);
    set_x(10, 80);
    set_x(11, -53);
    set_x(12, -58);
    set_x(13, 1);
    set_x(14, 22);
    set_x(15, -21);
    set_x(16, 54);
    set_x(17, -32);
    set_x(18, 103);
    set_x(19, -36);
    set_x(20, 22);
    set_x(21, 17);
    set_x(22, -6);
    set_x(23, 60);
    set_x(24, 113);
    set_x(25, 61);
    set_x(26, -44);
    set_x(27, -82);
    set_x(28, 46);
    set_x(29, -41);
    set_x(30, 79);
    set_x(31, 119);
    set_x(32, -87);
    set_x(33, 100);
    set_x(34, 127);
    set_x(35, 112);
    set_x(36, -118);
    set_x(37, 10);
    set_x(38, -118);
    set_x(39, -122);
    set_x(40, -8);
    set_x(41, -114);
    set_x(42, -67);
    set_x(43, -69);
    set_x(44, -125);
    set_x(45, 61);
    set_x(46, -14);
    set_x(47, -79);
    set_x(48, 9);
    set_x(49, 65);
    set_x(50, -113);
    set_x(51, 103);
    set_x(52, -72);
    set_x(53, 71);
    set_x(54, 56);
    set_x(55, -51);
    set_x(56, 65);
    set_x(57, -99);
    set_x(58, -128);
    set_x(59, 104);
    set_x(60, 72);
    set_x(61, 123);
    set_x(62, 2);
    set_x(63, -94);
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
    set_x(0, -69);
    set_x(1, 26);
    set_x(2, 79);
    set_x(3, -91);
    set_x(4, 5);
    set_x(5, -127);
    set_x(6, -83);
    set_x(7, 81);
    set_x(8, -26);
    set_x(9, 29);
    set_x(10, 73);
    set_x(11, 24);
    set_x(12, 110);
    set_x(13, -119);
    set_x(14, 5);
    set_x(15, 9);
    set_x(16, 51);
    set_x(17, 56);
    set_x(18, -51);
    set_x(19, 92);
    set_x(20, -81);
    set_x(21, -72);
    set_x(22, -7);
    set_x(23, 1);
    set_x(24, 3);
    set_x(25, 120);
    set_x(26, -27);
    set_x(27, 68);
    set_x(28, 31);
    set_x(29, -23);
    set_x(30, -82);
    set_x(31, 95);
    set_x(32, 63);
    set_x(33, 115);
    set_x(34, -33);
    set_x(35, -78);
    set_x(36, -119);
    set_x(37, -109);
    set_x(38, -114);
    set_x(39, 111);
    set_x(40, -95);
    set_x(41, 35);
    set_x(42, 30);
    set_x(43, -67);
    set_x(44, -106);
    set_x(45, -67);
    set_x(46, 13);
    set_x(47, 54);
    set_x(48, -91);
    set_x(49, 15);
    set_x(50, 91);
    set_x(51, -97);
    set_x(52, -52);
    set_x(53, 94);
    set_x(54, 75);
    set_x(55, -73);
    set_x(56, 126);
    set_x(57, -81);
    set_x(58, -40);
    set_x(59, 15);
    set_x(60, -2);
    set_x(61, -98);
    set_x(62, 90);
    set_x(63, 56);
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
    set_x(0, 25);
    set_x(1, 57);
    set_x(2, 3);
    set_x(3, 20);
    set_x(4, -109);
    set_x(5, 11);
    set_x(6, 28);
    set_x(7, -10);
    set_x(8, 42);
    set_x(9, 35);
    set_x(10, -71);
    set_x(11, 84);
    set_x(12, 4);
    set_x(13, 77);
    set_x(14, 19);
    set_x(15, 26);
    set_x(16, -112);
    set_x(17, 49);
    set_x(18, -52);
    set_x(19, 90);
    set_x(20, 54);
    set_x(21, 66);
    set_x(22, -45);
    set_x(23, -33);
    set_x(24, -77);
    set_x(25, -124);
    set_x(26, 47);
    set_x(27, 76);
    set_x(28, -118);
    set_x(29, 85);
    set_x(30, -72);
    set_x(31, -18);
    set_x(32, -73);
    set_x(33, -114);
    set_x(34, 96);
    set_x(35, -93);
    set_x(36, -39);
    set_x(37, 73);
    set_x(38, 116);
    set_x(39, -49);
    set_x(40, 62);
    set_x(41, 3);
    set_x(42, 31);
    set_x(43, 82);
    set_x(44, 6);
    set_x(45, -5);
    set_x(46, 115);
    set_x(47, 118);
    set_x(48, -127);
    set_x(49, -96);
    set_x(50, 119);
    set_x(51, 102);
    set_x(52, -76);
    set_x(53, 52);
    set_x(54, 122);
    set_x(55, -66);
    set_x(56, -106);
    set_x(57, -91);
    set_x(58, 117);
    set_x(59, 27);
    set_x(60, 106);
    set_x(61, -119);
    set_x(62, 29);
    set_x(63, 58);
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
    set_x(0, -68);
    set_x(1, 90);
    set_x(2, -67);
    set_x(3, 91);
    set_x(4, -31);
    set_x(5, 77);
    set_x(6, 77);
    set_x(7, 69);
    set_x(8, -96);
    set_x(9, 89);
    set_x(10, 1);
    set_x(11, 15);
    set_x(12, -126);
    set_x(13, -40);
    set_x(14, 45);
    set_x(15, -39);
    set_x(16, -73);
    set_x(17, -40);
    set_x(18, -56);
    set_x(19, -30);
    set_x(20, 106);
    set_x(21, 40);
    set_x(22, -17);
    set_x(23, 98);
    set_x(24, -20);
    set_x(25, 44);
    set_x(26, 23);
    set_x(27, 125);
    set_x(28, 42);
    set_x(29, 70);
    set_x(30, -76);
    set_x(31, 1);
    set_x(32, -83);
    set_x(33, 114);
    set_x(34, -15);
    set_x(35, -17);
    set_x(36, -55);
    set_x(37, -108);
    set_x(38, 90);
    set_x(39, 44);
    set_x(40, -25);
    set_x(41, 59);
    set_x(42, -107);
    set_x(43, 74);
    set_x(44, 76);
    set_x(45, 50);
    set_x(46, 104);
    set_x(47, 36);
    set_x(48, 11);
    set_x(49, -68);
    set_x(50, 1);
    set_x(51, 36);
    set_x(52, -115);
    set_x(53, 80);
    set_x(54, 82);
    set_x(55, 12);
    set_x(56, 92);
    set_x(57, -7);
    set_x(58, 44);
    set_x(59, 13);
    set_x(60, 58);
    set_x(61, 76);
    set_x(62, 39);
    set_x(63, -84);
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
    set_x(0, -127);
    set_x(1, -19);
    set_x(2, 27);
    set_x(3, 70);
    set_x(4, 41);
    set_x(5, -117);
    set_x(6, -65);
    set_x(7, 11);
    set_x(8, 56);
    set_x(9, 79);
    set_x(10, -88);
    set_x(11, -105);
    set_x(12, 32);
    set_x(13, -25);
    set_x(14, 57);
    set_x(15, -115);
    set_x(16, 19);
    set_x(17, -123);
    set_x(18, 74);
    set_x(19, -90);
    set_x(20, 10);
    set_x(21, 8);
    set_x(22, -2);
    set_x(23, 35);
    set_x(24, -22);
    set_x(25, 79);
    set_x(26, -95);
    set_x(27, 45);
    set_x(28, 48);
    set_x(29, -82);
    set_x(30, 62);
    set_x(31, 53);
    set_x(32, -84);
    set_x(33, 78);
    set_x(34, 122);
    set_x(35, -27);
    set_x(36, 39);
    set_x(37, 11);
    set_x(38, 8);
    set_x(39, 84);
    set_x(40, 115);
    set_x(41, -91);
    set_x(42, -90);
    set_x(43, 49);
    set_x(44, -6);
    set_x(45, -115);
    set_x(46, 17);
    set_x(47, -5);
    set_x(48, 4);
    set_x(49, 66);
    set_x(50, 124);
    set_x(51, -25);
    set_x(52, -77);
    set_x(53, 75);
    set_x(54, -30);
    set_x(55, -46);
    set_x(56, -103);
    set_x(57, 54);
    set_x(58, 50);
    set_x(59, -98);
    set_x(60, 35);
    set_x(61, -46);
    set_x(62, 23);
    set_x(63, 72);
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
    set_x(0, 69);
    set_x(1, 71);
    set_x(2, 56);
    set_x(3, -103);
    set_x(4, -37);
    set_x(5, 41);
    set_x(6, -7);
    set_x(7, -50);
    set_x(8, 10);
    set_x(9, -21);
    set_x(10, -1);
    set_x(11, -103);
    set_x(12, 121);
    set_x(13, 88);
    set_x(14, -22);
    set_x(15, -80);
    set_x(16, 4);
    set_x(17, -91);
    set_x(18, 45);
    set_x(19, 57);
    set_x(20, -126);
    set_x(21, 11);
    set_x(22, -50);
    set_x(23, 3);
    set_x(24, 112);
    set_x(25, -63);
    set_x(26, 18);
    set_x(27, -11);
    set_x(28, -76);
    set_x(29, 90);
    set_x(30, 78);
    set_x(31, 121);
    set_x(32, -48);
    set_x(33, -75);
    set_x(34, -45);
    set_x(35, 35);
    set_x(36, 11);
    set_x(37, 3);
    set_x(38, -88);
    set_x(39, -43);
    set_x(40, -42);
    set_x(41, -34);
    set_x(42, 105);
    set_x(43, 86);
    set_x(44, 101);
    set_x(45, 49);
    set_x(46, -2);
    set_x(47, 114);
    set_x(48, 111);
    set_x(49, -33);
    set_x(50, 71);
    set_x(51, 26);
    set_x(52, -105);
    set_x(53, 13);
    set_x(54, -72);
    set_x(55, 121);
    set_x(56, 83);
    set_x(57, 102);
    set_x(58, -45);
    set_x(59, 117);
    set_x(60, -126);
    set_x(61, -46);
    set_x(62, -119);
    set_x(63, 126);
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
