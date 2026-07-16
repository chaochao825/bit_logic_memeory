`timescale 1ns/1ps
module tb_ft_c03_l0_o_t16_h07a9f6cc;
  localparam int XW = 8;
  localparam int ACCW = 32;
  localparam int N = 64;
  localparam int M = 16;
  logic signed [N*XW-1:0] i_x_flat;
  logic signed [M*ACCW-1:0] y_direct;
  logic signed [M*ACCW-1:0] y_pair;
  logic signed [M*ACCW-1:0] y_cse;

  ft_c03_l0_o_t16_h07a9f6cc_direct u_direct (
      .i_x_flat(i_x_flat),
      .o_y_flat(y_direct)
  );
  ft_c03_l0_o_t16_h07a9f6cc_copyneg u_pair (
      .i_x_flat(i_x_flat),
      .o_y_flat(y_pair)
  );
  ft_c03_l0_o_t16_h07a9f6cc_signed_cse u_cse (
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
            0: expected_y = -32'sd127;
            1: expected_y = -32'sd127;
            2: expected_y = 32'sd127;
            3: expected_y = -32'sd1016;
            4: expected_y = 32'sd1524;
            5: expected_y = 32'sd635;
            6: expected_y = -32'sd1143;
            7: expected_y = -32'sd1143;
            8: expected_y = 32'sd1143;
            9: expected_y = 32'sd1016;
            10: expected_y = -32'sd635;
            11: expected_y = 32'sd381;
            12: expected_y = -32'sd381;
            13: expected_y = -32'sd508;
            14: expected_y = -32'sd381;
            15: expected_y = -32'sd254;
            default: expected_y = '0;
          endcase
        end
        2: begin
          case (row)
            0: expected_y = 32'sd128;
            1: expected_y = 32'sd128;
            2: expected_y = -32'sd128;
            3: expected_y = 32'sd1024;
            4: expected_y = -32'sd1536;
            5: expected_y = -32'sd640;
            6: expected_y = 32'sd1152;
            7: expected_y = 32'sd1152;
            8: expected_y = -32'sd1152;
            9: expected_y = -32'sd1024;
            10: expected_y = 32'sd640;
            11: expected_y = -32'sd384;
            12: expected_y = 32'sd384;
            13: expected_y = 32'sd512;
            14: expected_y = 32'sd384;
            15: expected_y = 32'sd256;
            default: expected_y = '0;
          endcase
        end
        3: begin
          case (row)
            0: expected_y = 32'sd128;
            1: expected_y = 32'sd893;
            2: expected_y = 32'sd127;
            3: expected_y = -32'sd251;
            4: expected_y = -32'sd1026;
            5: expected_y = -32'sd385;
            6: expected_y = 32'sd387;
            7: expected_y = 32'sd387;
            8: expected_y = 32'sd633;
            9: expected_y = -32'sd769;
            10: expected_y = -32'sd125;
            11: expected_y = 32'sd126;
            12: expected_y = -32'sd636;
            13: expected_y = 32'sd512;
            14: expected_y = -32'sd1146;
            15: expected_y = 32'sd511;
            default: expected_y = '0;
          endcase
        end
        4: begin
          case (row)
            0: expected_y = 32'sd0;
            1: expected_y = 32'sd40;
            2: expected_y = 32'sd18;
            3: expected_y = 32'sd38;
            4: expected_y = 32'sd18;
            5: expected_y = -32'sd18;
            6: expected_y = -32'sd107;
            7: expected_y = 32'sd312;
            8: expected_y = -32'sd312;
            9: expected_y = -32'sd10;
            10: expected_y = 32'sd79;
            11: expected_y = 32'sd40;
            12: expected_y = 32'sd40;
            13: expected_y = -32'sd216;
            14: expected_y = -32'sd56;
            15: expected_y = -32'sd8;
            default: expected_y = '0;
          endcase
        end
        5: begin
          case (row)
            0: expected_y = -32'sd152;
            1: expected_y = -32'sd975;
            2: expected_y = -32'sd343;
            3: expected_y = -32'sd92;
            4: expected_y = 32'sd76;
            5: expected_y = 32'sd93;
            6: expected_y = 32'sd167;
            7: expected_y = 32'sd25;
            8: expected_y = -32'sd531;
            9: expected_y = 32'sd474;
            10: expected_y = 32'sd550;
            11: expected_y = 32'sd554;
            12: expected_y = -32'sd704;
            13: expected_y = 32'sd198;
            14: expected_y = -32'sd122;
            15: expected_y = -32'sd541;
            default: expected_y = '0;
          endcase
        end
        6: begin
          case (row)
            0: expected_y = -32'sd721;
            1: expected_y = 32'sd205;
            2: expected_y = -32'sd130;
            3: expected_y = 32'sd758;
            4: expected_y = -32'sd676;
            5: expected_y = 32'sd125;
            6: expected_y = -32'sd1014;
            7: expected_y = -32'sd786;
            8: expected_y = -32'sd403;
            9: expected_y = 32'sd394;
            10: expected_y = -32'sd133;
            11: expected_y = 32'sd26;
            12: expected_y = -32'sd45;
            13: expected_y = 32'sd146;
            14: expected_y = -32'sd322;
            15: expected_y = -32'sd1341;
            default: expected_y = '0;
          endcase
        end
        7: begin
          case (row)
            0: expected_y = 32'sd336;
            1: expected_y = 32'sd823;
            2: expected_y = -32'sd135;
            3: expected_y = 32'sd1033;
            4: expected_y = 32'sd184;
            5: expected_y = -32'sd649;
            6: expected_y = 32'sd781;
            7: expected_y = -32'sd180;
            8: expected_y = -32'sd681;
            9: expected_y = 32'sd272;
            10: expected_y = -32'sd142;
            11: expected_y = -32'sd71;
            12: expected_y = 32'sd844;
            13: expected_y = 32'sd342;
            14: expected_y = -32'sd660;
            15: expected_y = -32'sd150;
            default: expected_y = '0;
          endcase
        end
        8: begin
          case (row)
            0: expected_y = 32'sd295;
            1: expected_y = -32'sd499;
            2: expected_y = -32'sd342;
            3: expected_y = 32'sd127;
            4: expected_y = -32'sd374;
            5: expected_y = -32'sd176;
            6: expected_y = 32'sd545;
            7: expected_y = -32'sd54;
            8: expected_y = -32'sd288;
            9: expected_y = -32'sd459;
            10: expected_y = 32'sd7;
            11: expected_y = -32'sd129;
            12: expected_y = -32'sd328;
            13: expected_y = 32'sd602;
            14: expected_y = 32'sd33;
            15: expected_y = -32'sd691;
            default: expected_y = '0;
          endcase
        end
        9: begin
          case (row)
            0: expected_y = 32'sd144;
            1: expected_y = -32'sd740;
            2: expected_y = -32'sd209;
            3: expected_y = -32'sd429;
            4: expected_y = 32'sd385;
            5: expected_y = 32'sd333;
            6: expected_y = 32'sd99;
            7: expected_y = 32'sd455;
            8: expected_y = -32'sd809;
            9: expected_y = 32'sd375;
            10: expected_y = 32'sd13;
            11: expected_y = -32'sd801;
            12: expected_y = -32'sd383;
            13: expected_y = 32'sd305;
            14: expected_y = -32'sd309;
            15: expected_y = -32'sd251;
            default: expected_y = '0;
          endcase
        end
        10: begin
          case (row)
            0: expected_y = 32'sd461;
            1: expected_y = 32'sd173;
            2: expected_y = 32'sd379;
            3: expected_y = -32'sd206;
            4: expected_y = -32'sd245;
            5: expected_y = 32'sd336;
            6: expected_y = -32'sd295;
            7: expected_y = -32'sd268;
            8: expected_y = 32'sd471;
            9: expected_y = -32'sd324;
            10: expected_y = -32'sd754;
            11: expected_y = -32'sd774;
            12: expected_y = 32'sd715;
            13: expected_y = -32'sd333;
            14: expected_y = -32'sd24;
            15: expected_y = -32'sd200;
            default: expected_y = '0;
          endcase
        end
        11: begin
          case (row)
            0: expected_y = 32'sd207;
            1: expected_y = -32'sd116;
            2: expected_y = 32'sd244;
            3: expected_y = 32'sd449;
            4: expected_y = -32'sd122;
            5: expected_y = -32'sd86;
            6: expected_y = -32'sd1068;
            7: expected_y = 32'sd687;
            8: expected_y = 32'sd909;
            9: expected_y = 32'sd134;
            10: expected_y = -32'sd857;
            11: expected_y = -32'sd705;
            12: expected_y = -32'sd539;
            13: expected_y = 32'sd502;
            14: expected_y = 32'sd16;
            15: expected_y = 32'sd39;
            default: expected_y = '0;
          endcase
        end
        12: begin
          case (row)
            0: expected_y = -32'sd390;
            1: expected_y = 32'sd663;
            2: expected_y = -32'sd68;
            3: expected_y = 32'sd1195;
            4: expected_y = 32'sd377;
            5: expected_y = -32'sd345;
            6: expected_y = 32'sd266;
            7: expected_y = -32'sd332;
            8: expected_y = -32'sd295;
            9: expected_y = -32'sd27;
            10: expected_y = 32'sd860;
            11: expected_y = -32'sd130;
            12: expected_y = -32'sd69;
            13: expected_y = -32'sd241;
            14: expected_y = 32'sd268;
            15: expected_y = -32'sd1436;
            default: expected_y = '0;
          endcase
        end
        13: begin
          case (row)
            0: expected_y = -32'sd190;
            1: expected_y = 32'sd153;
            2: expected_y = -32'sd688;
            3: expected_y = 32'sd56;
            4: expected_y = -32'sd161;
            5: expected_y = -32'sd808;
            6: expected_y = -32'sd234;
            7: expected_y = -32'sd226;
            8: expected_y = 32'sd324;
            9: expected_y = -32'sd546;
            10: expected_y = -32'sd327;
            11: expected_y = 32'sd587;
            12: expected_y = 32'sd360;
            13: expected_y = -32'sd646;
            14: expected_y = -32'sd257;
            15: expected_y = -32'sd193;
            default: expected_y = '0;
          endcase
        end
        14: begin
          case (row)
            0: expected_y = 32'sd248;
            1: expected_y = -32'sd533;
            2: expected_y = 32'sd530;
            3: expected_y = -32'sd305;
            4: expected_y = 32'sd67;
            5: expected_y = 32'sd238;
            6: expected_y = 32'sd206;
            7: expected_y = -32'sd967;
            8: expected_y = 32'sd565;
            9: expected_y = 32'sd441;
            10: expected_y = -32'sd575;
            11: expected_y = 32'sd153;
            12: expected_y = 32'sd619;
            13: expected_y = 32'sd132;
            14: expected_y = 32'sd263;
            15: expected_y = -32'sd325;
            default: expected_y = '0;
          endcase
        end
        15: begin
          case (row)
            0: expected_y = -32'sd124;
            1: expected_y = -32'sd819;
            2: expected_y = 32'sd771;
            3: expected_y = 32'sd251;
            4: expected_y = 32'sd77;
            5: expected_y = 32'sd186;
            6: expected_y = 32'sd145;
            7: expected_y = -32'sd110;
            8: expected_y = 32'sd608;
            9: expected_y = 32'sd485;
            10: expected_y = 32'sd555;
            11: expected_y = 32'sd391;
            12: expected_y = 32'sd564;
            13: expected_y = -32'sd296;
            14: expected_y = -32'sd435;
            15: expected_y = -32'sd55;
            default: expected_y = '0;
          endcase
        end
        16: begin
          case (row)
            0: expected_y = -32'sd94;
            1: expected_y = -32'sd650;
            2: expected_y = 32'sd843;
            3: expected_y = 32'sd80;
            4: expected_y = -32'sd60;
            5: expected_y = 32'sd391;
            6: expected_y = -32'sd115;
            7: expected_y = 32'sd932;
            8: expected_y = 32'sd74;
            9: expected_y = 32'sd397;
            10: expected_y = -32'sd90;
            11: expected_y = -32'sd313;
            12: expected_y = -32'sd429;
            13: expected_y = 32'sd332;
            14: expected_y = 32'sd34;
            15: expected_y = -32'sd361;
            default: expected_y = '0;
          endcase
        end
        17: begin
          case (row)
            0: expected_y = 32'sd584;
            1: expected_y = -32'sd750;
            2: expected_y = 32'sd386;
            3: expected_y = 32'sd324;
            4: expected_y = -32'sd170;
            5: expected_y = -32'sd134;
            6: expected_y = 32'sd596;
            7: expected_y = 32'sd247;
            8: expected_y = -32'sd205;
            9: expected_y = -32'sd382;
            10: expected_y = -32'sd47;
            11: expected_y = -32'sd136;
            12: expected_y = 32'sd521;
            13: expected_y = 32'sd724;
            14: expected_y = 32'sd65;
            15: expected_y = 32'sd602;
            default: expected_y = '0;
          endcase
        end
        18: begin
          case (row)
            0: expected_y = -32'sd466;
            1: expected_y = 32'sd1028;
            2: expected_y = -32'sd190;
            3: expected_y = 32'sd650;
            4: expected_y = -32'sd82;
            5: expected_y = -32'sd402;
            6: expected_y = 32'sd925;
            7: expected_y = -32'sd566;
            8: expected_y = -32'sd141;
            9: expected_y = 32'sd145;
            10: expected_y = -32'sd398;
            11: expected_y = 32'sd839;
            12: expected_y = 32'sd73;
            13: expected_y = -32'sd639;
            14: expected_y = 32'sd940;
            15: expected_y = -32'sd326;
            default: expected_y = '0;
          endcase
        end
        19: begin
          case (row)
            0: expected_y = 32'sd111;
            1: expected_y = 32'sd590;
            2: expected_y = 32'sd937;
            3: expected_y = -32'sd392;
            4: expected_y = -32'sd552;
            5: expected_y = -32'sd140;
            6: expected_y = -32'sd6;
            7: expected_y = -32'sd138;
            8: expected_y = 32'sd460;
            9: expected_y = 32'sd195;
            10: expected_y = -32'sd451;
            11: expected_y = -32'sd290;
            12: expected_y = -32'sd59;
            13: expected_y = -32'sd342;
            14: expected_y = 32'sd181;
            15: expected_y = 32'sd427;
            default: expected_y = '0;
          endcase
        end
        20: begin
          case (row)
            0: expected_y = 32'sd256;
            1: expected_y = 32'sd403;
            2: expected_y = 32'sd369;
            3: expected_y = 32'sd372;
            4: expected_y = -32'sd346;
            5: expected_y = -32'sd260;
            6: expected_y = -32'sd140;
            7: expected_y = -32'sd292;
            8: expected_y = -32'sd1015;
            9: expected_y = 32'sd135;
            10: expected_y = -32'sd609;
            11: expected_y = 32'sd198;
            12: expected_y = 32'sd235;
            13: expected_y = -32'sd372;
            14: expected_y = 32'sd939;
            15: expected_y = 32'sd14;
            default: expected_y = '0;
          endcase
        end
        21: begin
          case (row)
            0: expected_y = -32'sd471;
            1: expected_y = 32'sd627;
            2: expected_y = -32'sd294;
            3: expected_y = 32'sd55;
            4: expected_y = -32'sd556;
            5: expected_y = 32'sd59;
            6: expected_y = 32'sd326;
            7: expected_y = 32'sd353;
            8: expected_y = -32'sd265;
            9: expected_y = 32'sd585;
            10: expected_y = -32'sd447;
            11: expected_y = 32'sd678;
            12: expected_y = 32'sd596;
            13: expected_y = -32'sd507;
            14: expected_y = 32'sd676;
            15: expected_y = 32'sd551;
            default: expected_y = '0;
          endcase
        end
        22: begin
          case (row)
            0: expected_y = 32'sd182;
            1: expected_y = 32'sd234;
            2: expected_y = -32'sd51;
            3: expected_y = -32'sd234;
            4: expected_y = 32'sd371;
            5: expected_y = -32'sd126;
            6: expected_y = 32'sd222;
            7: expected_y = 32'sd484;
            8: expected_y = 32'sd456;
            9: expected_y = -32'sd50;
            10: expected_y = -32'sd567;
            11: expected_y = 32'sd120;
            12: expected_y = 32'sd318;
            13: expected_y = -32'sd611;
            14: expected_y = 32'sd238;
            15: expected_y = 32'sd704;
            default: expected_y = '0;
          endcase
        end
        23: begin
          case (row)
            0: expected_y = -32'sd220;
            1: expected_y = 32'sd441;
            2: expected_y = 32'sd148;
            3: expected_y = 32'sd150;
            4: expected_y = 32'sd178;
            5: expected_y = -32'sd341;
            6: expected_y = 32'sd146;
            7: expected_y = 32'sd448;
            8: expected_y = -32'sd576;
            9: expected_y = 32'sd554;
            10: expected_y = -32'sd433;
            11: expected_y = -32'sd601;
            12: expected_y = -32'sd217;
            13: expected_y = -32'sd123;
            14: expected_y = 32'sd262;
            15: expected_y = 32'sd204;
            default: expected_y = '0;
          endcase
        end
        24: begin
          case (row)
            0: expected_y = -32'sd300;
            1: expected_y = -32'sd385;
            2: expected_y = -32'sd378;
            3: expected_y = -32'sd64;
            4: expected_y = -32'sd239;
            5: expected_y = 32'sd683;
            6: expected_y = 32'sd1006;
            7: expected_y = -32'sd52;
            8: expected_y = -32'sd407;
            9: expected_y = -32'sd248;
            10: expected_y = 32'sd779;
            11: expected_y = 32'sd590;
            12: expected_y = -32'sd733;
            13: expected_y = 32'sd485;
            14: expected_y = 32'sd138;
            15: expected_y = -32'sd507;
            default: expected_y = '0;
          endcase
        end
        25: begin
          case (row)
            0: expected_y = 32'sd162;
            1: expected_y = -32'sd620;
            2: expected_y = -32'sd313;
            3: expected_y = 32'sd197;
            4: expected_y = 32'sd513;
            5: expected_y = -32'sd59;
            6: expected_y = 32'sd649;
            7: expected_y = 32'sd27;
            8: expected_y = -32'sd1031;
            9: expected_y = -32'sd144;
            10: expected_y = 32'sd588;
            11: expected_y = 32'sd156;
            12: expected_y = 32'sd528;
            13: expected_y = 32'sd373;
            14: expected_y = -32'sd1070;
            15: expected_y = -32'sd425;
            default: expected_y = '0;
          endcase
        end
        26: begin
          case (row)
            0: expected_y = 32'sd1;
            1: expected_y = -32'sd636;
            2: expected_y = -32'sd441;
            3: expected_y = -32'sd371;
            4: expected_y = -32'sd444;
            5: expected_y = -32'sd10;
            6: expected_y = 32'sd213;
            7: expected_y = -32'sd166;
            8: expected_y = 32'sd566;
            9: expected_y = -32'sd174;
            10: expected_y = -32'sd284;
            11: expected_y = 32'sd23;
            12: expected_y = -32'sd660;
            13: expected_y = 32'sd301;
            14: expected_y = 32'sd453;
            15: expected_y = -32'sd246;
            default: expected_y = '0;
          endcase
        end
        27: begin
          case (row)
            0: expected_y = -32'sd574;
            1: expected_y = 32'sd169;
            2: expected_y = -32'sd250;
            3: expected_y = -32'sd332;
            4: expected_y = 32'sd1;
            5: expected_y = 32'sd853;
            6: expected_y = 32'sd1143;
            7: expected_y = 32'sd513;
            8: expected_y = 32'sd293;
            9: expected_y = -32'sd135;
            10: expected_y = -32'sd701;
            11: expected_y = 32'sd922;
            12: expected_y = 32'sd349;
            13: expected_y = 32'sd183;
            14: expected_y = 32'sd270;
            15: expected_y = 32'sd224;
            default: expected_y = '0;
          endcase
        end
        28: begin
          case (row)
            0: expected_y = -32'sd106;
            1: expected_y = -32'sd382;
            2: expected_y = -32'sd676;
            3: expected_y = -32'sd250;
            4: expected_y = -32'sd683;
            5: expected_y = 32'sd207;
            6: expected_y = 32'sd183;
            7: expected_y = 32'sd173;
            8: expected_y = -32'sd922;
            9: expected_y = -32'sd103;
            10: expected_y = 32'sd359;
            11: expected_y = 32'sd81;
            12: expected_y = 32'sd252;
            13: expected_y = -32'sd132;
            14: expected_y = -32'sd1346;
            15: expected_y = -32'sd285;
            default: expected_y = '0;
          endcase
        end
        29: begin
          case (row)
            0: expected_y = -32'sd452;
            1: expected_y = -32'sd501;
            2: expected_y = 32'sd203;
            3: expected_y = 32'sd585;
            4: expected_y = 32'sd1138;
            5: expected_y = -32'sd840;
            6: expected_y = -32'sd417;
            7: expected_y = 32'sd798;
            8: expected_y = 32'sd441;
            9: expected_y = -32'sd69;
            10: expected_y = -32'sd301;
            11: expected_y = -32'sd439;
            12: expected_y = 32'sd285;
            13: expected_y = 32'sd201;
            14: expected_y = 32'sd13;
            15: expected_y = -32'sd14;
            default: expected_y = '0;
          endcase
        end
        30: begin
          case (row)
            0: expected_y = -32'sd191;
            1: expected_y = -32'sd12;
            2: expected_y = -32'sd564;
            3: expected_y = -32'sd293;
            4: expected_y = 32'sd460;
            5: expected_y = -32'sd88;
            6: expected_y = 32'sd475;
            7: expected_y = 32'sd783;
            8: expected_y = 32'sd438;
            9: expected_y = -32'sd152;
            10: expected_y = -32'sd1001;
            11: expected_y = 32'sd320;
            12: expected_y = 32'sd399;
            13: expected_y = -32'sd164;
            14: expected_y = -32'sd690;
            15: expected_y = 32'sd352;
            default: expected_y = '0;
          endcase
        end
        31: begin
          case (row)
            0: expected_y = 32'sd123;
            1: expected_y = -32'sd62;
            2: expected_y = -32'sd195;
            3: expected_y = -32'sd335;
            4: expected_y = 32'sd646;
            5: expected_y = -32'sd145;
            6: expected_y = 32'sd703;
            7: expected_y = -32'sd65;
            8: expected_y = -32'sd432;
            9: expected_y = -32'sd579;
            10: expected_y = 32'sd173;
            11: expected_y = 32'sd421;
            12: expected_y = 32'sd638;
            13: expected_y = 32'sd133;
            14: expected_y = -32'sd576;
            15: expected_y = 32'sd787;
            default: expected_y = '0;
          endcase
        end
        32: begin
          case (row)
            0: expected_y = 32'sd265;
            1: expected_y = -32'sd590;
            2: expected_y = 32'sd511;
            3: expected_y = 32'sd357;
            4: expected_y = -32'sd300;
            5: expected_y = 32'sd533;
            6: expected_y = 32'sd808;
            7: expected_y = 32'sd116;
            8: expected_y = 32'sd490;
            9: expected_y = -32'sd91;
            10: expected_y = 32'sd22;
            11: expected_y = 32'sd19;
            12: expected_y = -32'sd281;
            13: expected_y = 32'sd289;
            14: expected_y = 32'sd342;
            15: expected_y = -32'sd93;
            default: expected_y = '0;
          endcase
        end
        33: begin
          case (row)
            0: expected_y = 32'sd310;
            1: expected_y = -32'sd119;
            2: expected_y = 32'sd200;
            3: expected_y = -32'sd872;
            4: expected_y = 32'sd383;
            5: expected_y = -32'sd228;
            6: expected_y = 32'sd13;
            7: expected_y = 32'sd13;
            8: expected_y = 32'sd187;
            9: expected_y = 32'sd201;
            10: expected_y = -32'sd415;
            11: expected_y = 32'sd161;
            12: expected_y = 32'sd1224;
            13: expected_y = 32'sd116;
            14: expected_y = 32'sd242;
            15: expected_y = 32'sd266;
            default: expected_y = '0;
          endcase
        end
        34: begin
          case (row)
            0: expected_y = -32'sd153;
            1: expected_y = 32'sd754;
            2: expected_y = 32'sd1310;
            3: expected_y = 32'sd459;
            4: expected_y = -32'sd98;
            5: expected_y = -32'sd883;
            6: expected_y = -32'sd811;
            7: expected_y = 32'sd81;
            8: expected_y = -32'sd657;
            9: expected_y = -32'sd153;
            10: expected_y = 32'sd227;
            11: expected_y = -32'sd630;
            12: expected_y = -32'sd720;
            13: expected_y = -32'sd41;
            14: expected_y = 32'sd437;
            15: expected_y = -32'sd101;
            default: expected_y = '0;
          endcase
        end
        35: begin
          case (row)
            0: expected_y = 32'sd183;
            1: expected_y = -32'sd813;
            2: expected_y = 32'sd2;
            3: expected_y = -32'sd144;
            4: expected_y = 32'sd170;
            5: expected_y = 32'sd688;
            6: expected_y = -32'sd217;
            7: expected_y = 32'sd497;
            8: expected_y = 32'sd214;
            9: expected_y = 32'sd56;
            10: expected_y = -32'sd171;
            11: expected_y = -32'sd669;
            12: expected_y = -32'sd508;
            13: expected_y = 32'sd413;
            14: expected_y = -32'sd457;
            15: expected_y = 32'sd19;
            default: expected_y = '0;
          endcase
        end
        36: begin
          case (row)
            0: expected_y = -32'sd133;
            1: expected_y = -32'sd467;
            2: expected_y = -32'sd1421;
            3: expected_y = -32'sd72;
            4: expected_y = -32'sd212;
            5: expected_y = -32'sd306;
            6: expected_y = 32'sd275;
            7: expected_y = 32'sd328;
            8: expected_y = -32'sd561;
            9: expected_y = 32'sd553;
            10: expected_y = 32'sd311;
            11: expected_y = 32'sd606;
            12: expected_y = -32'sd163;
            13: expected_y = -32'sd233;
            14: expected_y = -32'sd237;
            15: expected_y = -32'sd334;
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
    set_x(15, -109);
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
    set_x(49, 38);
    set_x(50, 0);
    set_x(51, 0);
    set_x(52, 0);
    set_x(53, -48);
    set_x(54, 0);
    set_x(55, 0);
    set_x(56, 0);
    set_x(57, 0);
    set_x(58, 0);
    set_x(59, 0);
    set_x(60, -117);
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
    set_x(0, 19);
    set_x(1, -58);
    set_x(2, 97);
    set_x(3, 26);
    set_x(4, -116);
    set_x(5, 35);
    set_x(6, 26);
    set_x(7, -16);
    set_x(8, 20);
    set_x(9, 81);
    set_x(10, 55);
    set_x(11, 117);
    set_x(12, -44);
    set_x(13, -29);
    set_x(14, -79);
    set_x(15, 73);
    set_x(16, 124);
    set_x(17, -94);
    set_x(18, 29);
    set_x(19, -109);
    set_x(20, 101);
    set_x(21, 56);
    set_x(22, -46);
    set_x(23, 7);
    set_x(24, 19);
    set_x(25, -110);
    set_x(26, 115);
    set_x(27, -24);
    set_x(28, 9);
    set_x(29, -28);
    set_x(30, 115);
    set_x(31, -37);
    set_x(32, 42);
    set_x(33, 117);
    set_x(34, -122);
    set_x(35, -36);
    set_x(36, -76);
    set_x(37, -38);
    set_x(38, 55);
    set_x(39, 36);
    set_x(40, 28);
    set_x(41, 17);
    set_x(42, -123);
    set_x(43, 66);
    set_x(44, 22);
    set_x(45, -45);
    set_x(46, -52);
    set_x(47, 78);
    set_x(48, 119);
    set_x(49, 94);
    set_x(50, 107);
    set_x(51, 81);
    set_x(52, 94);
    set_x(53, -9);
    set_x(54, 1);
    set_x(55, 110);
    set_x(56, 41);
    set_x(57, -116);
    set_x(58, -121);
    set_x(59, 35);
    set_x(60, 40);
    set_x(61, -97);
    set_x(62, -33);
    set_x(63, -22);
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
    set_x(0, -111);
    set_x(1, -55);
    set_x(2, 78);
    set_x(3, 89);
    set_x(4, 39);
    set_x(5, -118);
    set_x(6, -123);
    set_x(7, 93);
    set_x(8, 88);
    set_x(9, -4);
    set_x(10, 24);
    set_x(11, -105);
    set_x(12, 105);
    set_x(13, 30);
    set_x(14, -124);
    set_x(15, 61);
    set_x(16, 109);
    set_x(17, -112);
    set_x(18, 82);
    set_x(19, -30);
    set_x(20, -107);
    set_x(21, -17);
    set_x(22, 15);
    set_x(23, 37);
    set_x(24, -31);
    set_x(25, -47);
    set_x(26, 62);
    set_x(27, 2);
    set_x(28, -97);
    set_x(29, -117);
    set_x(30, 56);
    set_x(31, 65);
    set_x(32, 107);
    set_x(33, -98);
    set_x(34, -77);
    set_x(35, 72);
    set_x(36, -64);
    set_x(37, -88);
    set_x(38, -73);
    set_x(39, -18);
    set_x(40, 65);
    set_x(41, 7);
    set_x(42, -19);
    set_x(43, -3);
    set_x(44, 85);
    set_x(45, -90);
    set_x(46, 8);
    set_x(47, -16);
    set_x(48, -59);
    set_x(49, 61);
    set_x(50, -52);
    set_x(51, -61);
    set_x(52, 8);
    set_x(53, 106);
    set_x(54, -109);
    set_x(55, 37);
    set_x(56, -94);
    set_x(57, -83);
    set_x(58, 3);
    set_x(59, 20);
    set_x(60, -39);
    set_x(61, 110);
    set_x(62, 123);
    set_x(63, -21);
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
    set_x(0, 123);
    set_x(1, -59);
    set_x(2, -34);
    set_x(3, 75);
    set_x(4, 101);
    set_x(5, -55);
    set_x(6, -83);
    set_x(7, -79);
    set_x(8, -78);
    set_x(9, -109);
    set_x(10, -8);
    set_x(11, -42);
    set_x(12, 119);
    set_x(13, 22);
    set_x(14, 98);
    set_x(15, -2);
    set_x(16, 9);
    set_x(17, -4);
    set_x(18, -93);
    set_x(19, 77);
    set_x(20, -57);
    set_x(21, -60);
    set_x(22, 108);
    set_x(23, -9);
    set_x(24, -53);
    set_x(25, 72);
    set_x(26, -118);
    set_x(27, 5);
    set_x(28, 5);
    set_x(29, -121);
    set_x(30, 46);
    set_x(31, 89);
    set_x(32, 89);
    set_x(33, 105);
    set_x(34, -69);
    set_x(35, 61);
    set_x(36, -2);
    set_x(37, 4);
    set_x(38, -13);
    set_x(39, 51);
    set_x(40, -103);
    set_x(41, 64);
    set_x(42, 112);
    set_x(43, 9);
    set_x(44, -76);
    set_x(45, 16);
    set_x(46, -9);
    set_x(47, -87);
    set_x(48, 11);
    set_x(49, 6);
    set_x(50, 16);
    set_x(51, -121);
    set_x(52, 52);
    set_x(53, -30);
    set_x(54, -31);
    set_x(55, 39);
    set_x(56, -34);
    set_x(57, -12);
    set_x(58, -36);
    set_x(59, 64);
    set_x(60, 32);
    set_x(61, -76);
    set_x(62, 34);
    set_x(63, -60);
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
    set_x(0, -95);
    set_x(1, -124);
    set_x(2, 81);
    set_x(3, -67);
    set_x(4, 75);
    set_x(5, 50);
    set_x(6, 127);
    set_x(7, -91);
    set_x(8, -22);
    set_x(9, -50);
    set_x(10, 93);
    set_x(11, 0);
    set_x(12, 26);
    set_x(13, 77);
    set_x(14, -66);
    set_x(15, -32);
    set_x(16, 5);
    set_x(17, -16);
    set_x(18, 23);
    set_x(19, 10);
    set_x(20, 105);
    set_x(21, -63);
    set_x(22, -58);
    set_x(23, 6);
    set_x(24, -87);
    set_x(25, -62);
    set_x(26, -102);
    set_x(27, 103);
    set_x(28, 124);
    set_x(29, -107);
    set_x(30, 57);
    set_x(31, 58);
    set_x(32, 89);
    set_x(33, 56);
    set_x(34, 71);
    set_x(35, 60);
    set_x(36, 33);
    set_x(37, -97);
    set_x(38, -35);
    set_x(39, 55);
    set_x(40, 35);
    set_x(41, -11);
    set_x(42, -124);
    set_x(43, 37);
    set_x(44, -38);
    set_x(45, -54);
    set_x(46, -124);
    set_x(47, -117);
    set_x(48, -67);
    set_x(49, 99);
    set_x(50, -8);
    set_x(51, 74);
    set_x(52, -32);
    set_x(53, -76);
    set_x(54, -54);
    set_x(55, 17);
    set_x(56, 63);
    set_x(57, -95);
    set_x(58, 62);
    set_x(59, 29);
    set_x(60, 117);
    set_x(61, -101);
    set_x(62, -18);
    set_x(63, -54);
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
    set_x(0, 56);
    set_x(1, -20);
    set_x(2, -4);
    set_x(3, -35);
    set_x(4, -10);
    set_x(5, -95);
    set_x(6, 85);
    set_x(7, -85);
    set_x(8, -59);
    set_x(9, 106);
    set_x(10, -12);
    set_x(11, -62);
    set_x(12, -23);
    set_x(13, 92);
    set_x(14, 54);
    set_x(15, -1);
    set_x(16, 93);
    set_x(17, 57);
    set_x(18, 2);
    set_x(19, -70);
    set_x(20, 20);
    set_x(21, -30);
    set_x(22, -111);
    set_x(23, -11);
    set_x(24, -91);
    set_x(25, 52);
    set_x(26, 4);
    set_x(27, 14);
    set_x(28, -46);
    set_x(29, 99);
    set_x(30, -57);
    set_x(31, 116);
    set_x(32, 77);
    set_x(33, 69);
    set_x(34, -35);
    set_x(35, -35);
    set_x(36, 4);
    set_x(37, -42);
    set_x(38, 52);
    set_x(39, -63);
    set_x(40, -51);
    set_x(41, -75);
    set_x(42, -88);
    set_x(43, 98);
    set_x(44, 53);
    set_x(45, 125);
    set_x(46, -82);
    set_x(47, 5);
    set_x(48, 19);
    set_x(49, -42);
    set_x(50, -7);
    set_x(51, 15);
    set_x(52, 2);
    set_x(53, 18);
    set_x(54, -90);
    set_x(55, 78);
    set_x(56, -81);
    set_x(57, 92);
    set_x(58, -59);
    set_x(59, 115);
    set_x(60, -119);
    set_x(61, 31);
    set_x(62, 2);
    set_x(63, 66);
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
    set_x(0, -99);
    set_x(1, -26);
    set_x(2, -12);
    set_x(3, 65);
    set_x(4, -39);
    set_x(5, 39);
    set_x(6, 30);
    set_x(7, 93);
    set_x(8, -53);
    set_x(9, -28);
    set_x(10, 41);
    set_x(11, 2);
    set_x(12, -43);
    set_x(13, 19);
    set_x(14, 38);
    set_x(15, 115);
    set_x(16, -52);
    set_x(17, -6);
    set_x(18, -87);
    set_x(19, -28);
    set_x(20, -106);
    set_x(21, -118);
    set_x(22, 81);
    set_x(23, 102);
    set_x(24, -66);
    set_x(25, -24);
    set_x(26, -112);
    set_x(27, 15);
    set_x(28, -83);
    set_x(29, 126);
    set_x(30, -125);
    set_x(31, 26);
    set_x(32, 88);
    set_x(33, -24);
    set_x(34, 123);
    set_x(35, 49);
    set_x(36, -73);
    set_x(37, 44);
    set_x(38, 57);
    set_x(39, 76);
    set_x(40, 75);
    set_x(41, 31);
    set_x(42, -31);
    set_x(43, -33);
    set_x(44, 36);
    set_x(45, -3);
    set_x(46, -1);
    set_x(47, -105);
    set_x(48, 19);
    set_x(49, 45);
    set_x(50, 7);
    set_x(51, -87);
    set_x(52, -53);
    set_x(53, -4);
    set_x(54, -31);
    set_x(55, -114);
    set_x(56, -17);
    set_x(57, 41);
    set_x(58, 85);
    set_x(59, 67);
    set_x(60, 87);
    set_x(61, -60);
    set_x(62, -112);
    set_x(63, 79);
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
    set_x(0, -38);
    set_x(1, 81);
    set_x(2, 51);
    set_x(3, -66);
    set_x(4, 95);
    set_x(5, 86);
    set_x(6, -53);
    set_x(7, 10);
    set_x(8, 51);
    set_x(9, 12);
    set_x(10, -43);
    set_x(11, -89);
    set_x(12, 116);
    set_x(13, -38);
    set_x(14, -83);
    set_x(15, 120);
    set_x(16, -104);
    set_x(17, 1);
    set_x(18, 111);
    set_x(19, -4);
    set_x(20, -74);
    set_x(21, 115);
    set_x(22, 74);
    set_x(23, -38);
    set_x(24, -54);
    set_x(25, 4);
    set_x(26, 30);
    set_x(27, -55);
    set_x(28, -73);
    set_x(29, -7);
    set_x(30, -35);
    set_x(31, 77);
    set_x(32, 96);
    set_x(33, -30);
    set_x(34, -30);
    set_x(35, 56);
    set_x(36, 29);
    set_x(37, -29);
    set_x(38, 38);
    set_x(39, -59);
    set_x(40, -103);
    set_x(41, -89);
    set_x(42, 50);
    set_x(43, 33);
    set_x(44, 8);
    set_x(45, 55);
    set_x(46, 94);
    set_x(47, -116);
    set_x(48, -88);
    set_x(49, 81);
    set_x(50, -15);
    set_x(51, -86);
    set_x(52, -99);
    set_x(53, 119);
    set_x(54, 110);
    set_x(55, -17);
    set_x(56, 63);
    set_x(57, -52);
    set_x(58, 7);
    set_x(59, 12);
    set_x(60, -118);
    set_x(61, -68);
    set_x(62, 101);
    set_x(63, -40);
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
    set_x(0, 116);
    set_x(1, -36);
    set_x(2, 11);
    set_x(3, 95);
    set_x(4, -13);
    set_x(5, -70);
    set_x(6, -45);
    set_x(7, 90);
    set_x(8, 68);
    set_x(9, -40);
    set_x(10, 0);
    set_x(11, 103);
    set_x(12, 78);
    set_x(13, 123);
    set_x(14, 49);
    set_x(15, 51);
    set_x(16, 46);
    set_x(17, -20);
    set_x(18, 4);
    set_x(19, -63);
    set_x(20, -72);
    set_x(21, 34);
    set_x(22, -108);
    set_x(23, -47);
    set_x(24, -25);
    set_x(25, 70);
    set_x(26, 46);
    set_x(27, 60);
    set_x(28, -1);
    set_x(29, -56);
    set_x(30, 115);
    set_x(31, 19);
    set_x(32, -77);
    set_x(33, 10);
    set_x(34, -1);
    set_x(35, -84);
    set_x(36, -52);
    set_x(37, 60);
    set_x(38, 38);
    set_x(39, -59);
    set_x(40, -113);
    set_x(41, 41);
    set_x(42, -34);
    set_x(43, -23);
    set_x(44, -109);
    set_x(45, -57);
    set_x(46, -128);
    set_x(47, -28);
    set_x(48, -91);
    set_x(49, 35);
    set_x(50, -20);
    set_x(51, 52);
    set_x(52, -112);
    set_x(53, -29);
    set_x(54, 123);
    set_x(55, -37);
    set_x(56, -38);
    set_x(57, -99);
    set_x(58, 12);
    set_x(59, -45);
    set_x(60, -31);
    set_x(61, -128);
    set_x(62, -82);
    set_x(63, -67);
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
    set_x(0, 29);
    set_x(1, 97);
    set_x(2, -38);
    set_x(3, 87);
    set_x(4, -128);
    set_x(5, 122);
    set_x(6, -106);
    set_x(7, -50);
    set_x(8, 102);
    set_x(9, -108);
    set_x(10, 89);
    set_x(11, -26);
    set_x(12, -100);
    set_x(13, -86);
    set_x(14, -95);
    set_x(15, 71);
    set_x(16, -23);
    set_x(17, 98);
    set_x(18, -43);
    set_x(19, 17);
    set_x(20, 37);
    set_x(21, 71);
    set_x(22, -122);
    set_x(23, 50);
    set_x(24, 76);
    set_x(25, 94);
    set_x(26, -61);
    set_x(27, -45);
    set_x(28, 50);
    set_x(29, 11);
    set_x(30, -24);
    set_x(31, 72);
    set_x(32, 2);
    set_x(33, -19);
    set_x(34, -13);
    set_x(35, -101);
    set_x(36, -101);
    set_x(37, 101);
    set_x(38, -29);
    set_x(39, -30);
    set_x(40, 115);
    set_x(41, 127);
    set_x(42, 42);
    set_x(43, 60);
    set_x(44, 5);
    set_x(45, 8);
    set_x(46, -6);
    set_x(47, 81);
    set_x(48, 38);
    set_x(49, 108);
    set_x(50, -106);
    set_x(51, 10);
    set_x(52, -126);
    set_x(53, -26);
    set_x(54, 2);
    set_x(55, 2);
    set_x(56, -118);
    set_x(57, -95);
    set_x(58, 17);
    set_x(59, -77);
    set_x(60, 71);
    set_x(61, 53);
    set_x(62, -40);
    set_x(63, -55);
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
    set_x(0, 35);
    set_x(1, -105);
    set_x(2, -57);
    set_x(3, -53);
    set_x(4, 125);
    set_x(5, -128);
    set_x(6, 110);
    set_x(7, 71);
    set_x(8, 103);
    set_x(9, 45);
    set_x(10, -92);
    set_x(11, 33);
    set_x(12, -66);
    set_x(13, 123);
    set_x(14, -84);
    set_x(15, 126);
    set_x(16, -43);
    set_x(17, 50);
    set_x(18, 6);
    set_x(19, 126);
    set_x(20, 103);
    set_x(21, -66);
    set_x(22, -25);
    set_x(23, 50);
    set_x(24, 64);
    set_x(25, 35);
    set_x(26, -18);
    set_x(27, -108);
    set_x(28, 88);
    set_x(29, -7);
    set_x(30, 60);
    set_x(31, -80);
    set_x(32, -101);
    set_x(33, 76);
    set_x(34, 89);
    set_x(35, 17);
    set_x(36, 33);
    set_x(37, 11);
    set_x(38, 102);
    set_x(39, 97);
    set_x(40, -53);
    set_x(41, -47);
    set_x(42, 74);
    set_x(43, 16);
    set_x(44, 102);
    set_x(45, 95);
    set_x(46, -27);
    set_x(47, 35);
    set_x(48, -76);
    set_x(49, 35);
    set_x(50, -30);
    set_x(51, 111);
    set_x(52, 31);
    set_x(53, 42);
    set_x(54, 26);
    set_x(55, 107);
    set_x(56, -92);
    set_x(57, 67);
    set_x(58, 51);
    set_x(59, 107);
    set_x(60, 89);
    set_x(61, 5);
    set_x(62, -12);
    set_x(63, -62);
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
    set_x(0, 111);
    set_x(1, -46);
    set_x(2, -67);
    set_x(3, 48);
    set_x(4, 88);
    set_x(5, 122);
    set_x(6, 2);
    set_x(7, 105);
    set_x(8, 111);
    set_x(9, 110);
    set_x(10, -78);
    set_x(11, -119);
    set_x(12, 54);
    set_x(13, 23);
    set_x(14, -1);
    set_x(15, 100);
    set_x(16, 60);
    set_x(17, 92);
    set_x(18, 83);
    set_x(19, -40);
    set_x(20, -10);
    set_x(21, -46);
    set_x(22, 109);
    set_x(23, 43);
    set_x(24, 81);
    set_x(25, -18);
    set_x(26, 91);
    set_x(27, -100);
    set_x(28, 55);
    set_x(29, -19);
    set_x(30, 59);
    set_x(31, -82);
    set_x(32, 44);
    set_x(33, -76);
    set_x(34, -115);
    set_x(35, 114);
    set_x(36, -64);
    set_x(37, -100);
    set_x(38, 48);
    set_x(39, -79);
    set_x(40, -117);
    set_x(41, 59);
    set_x(42, 54);
    set_x(43, -122);
    set_x(44, 25);
    set_x(45, -2);
    set_x(46, -71);
    set_x(47, 82);
    set_x(48, -54);
    set_x(49, -58);
    set_x(50, 72);
    set_x(51, -62);
    set_x(52, 43);
    set_x(53, 112);
    set_x(54, 80);
    set_x(55, -2);
    set_x(56, 59);
    set_x(57, -18);
    set_x(58, 102);
    set_x(59, 23);
    set_x(60, 51);
    set_x(61, -87);
    set_x(62, 2);
    set_x(63, 91);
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
    set_x(0, -2);
    set_x(1, 67);
    set_x(2, 110);
    set_x(3, -2);
    set_x(4, -90);
    set_x(5, -33);
    set_x(6, 106);
    set_x(7, 33);
    set_x(8, -56);
    set_x(9, 92);
    set_x(10, -57);
    set_x(11, -64);
    set_x(12, 3);
    set_x(13, 92);
    set_x(14, -17);
    set_x(15, 110);
    set_x(16, -49);
    set_x(17, 10);
    set_x(18, -46);
    set_x(19, -46);
    set_x(20, 104);
    set_x(21, -71);
    set_x(22, 68);
    set_x(23, 63);
    set_x(24, 2);
    set_x(25, -45);
    set_x(26, 61);
    set_x(27, 79);
    set_x(28, -104);
    set_x(29, 44);
    set_x(30, -44);
    set_x(31, -64);
    set_x(32, -34);
    set_x(33, -91);
    set_x(34, -105);
    set_x(35, 37);
    set_x(36, -122);
    set_x(37, 55);
    set_x(38, 87);
    set_x(39, 66);
    set_x(40, 30);
    set_x(41, -93);
    set_x(42, -62);
    set_x(43, -86);
    set_x(44, -32);
    set_x(45, 119);
    set_x(46, 59);
    set_x(47, 119);
    set_x(48, -119);
    set_x(49, 92);
    set_x(50, 39);
    set_x(51, -3);
    set_x(52, 106);
    set_x(53, -4);
    set_x(54, -1);
    set_x(55, 109);
    set_x(56, 97);
    set_x(57, -111);
    set_x(58, -98);
    set_x(59, 80);
    set_x(60, -56);
    set_x(61, -72);
    set_x(62, -92);
    set_x(63, -19);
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
    set_x(0, -127);
    set_x(1, -122);
    set_x(2, -35);
    set_x(3, -56);
    set_x(4, 18);
    set_x(5, -45);
    set_x(6, 85);
    set_x(7, -115);
    set_x(8, 97);
    set_x(9, -4);
    set_x(10, -64);
    set_x(11, 41);
    set_x(12, -70);
    set_x(13, 59);
    set_x(14, -7);
    set_x(15, -102);
    set_x(16, -11);
    set_x(17, 8);
    set_x(18, 48);
    set_x(19, -44);
    set_x(20, 40);
    set_x(21, 50);
    set_x(22, 49);
    set_x(23, 29);
    set_x(24, 80);
    set_x(25, 108);
    set_x(26, -27);
    set_x(27, -79);
    set_x(28, -109);
    set_x(29, 19);
    set_x(30, -68);
    set_x(31, 124);
    set_x(32, -6);
    set_x(33, 17);
    set_x(34, -104);
    set_x(35, -105);
    set_x(36, -36);
    set_x(37, -99);
    set_x(38, -26);
    set_x(39, 99);
    set_x(40, -35);
    set_x(41, 65);
    set_x(42, -75);
    set_x(43, 22);
    set_x(44, 1);
    set_x(45, -21);
    set_x(46, 111);
    set_x(47, -78);
    set_x(48, -69);
    set_x(49, 28);
    set_x(50, 87);
    set_x(51, 28);
    set_x(52, 42);
    set_x(53, -3);
    set_x(54, -20);
    set_x(55, -78);
    set_x(56, -87);
    set_x(57, 114);
    set_x(58, -75);
    set_x(59, 23);
    set_x(60, -47);
    set_x(61, -3);
    set_x(62, -115);
    set_x(63, -19);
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
    set_x(0, 88);
    set_x(1, -62);
    set_x(2, 15);
    set_x(3, -19);
    set_x(4, -35);
    set_x(5, 70);
    set_x(6, -88);
    set_x(7, 48);
    set_x(8, 119);
    set_x(9, -1);
    set_x(10, -74);
    set_x(11, -72);
    set_x(12, 103);
    set_x(13, 90);
    set_x(14, -122);
    set_x(15, -20);
    set_x(16, 116);
    set_x(17, -67);
    set_x(18, 57);
    set_x(19, 107);
    set_x(20, -68);
    set_x(21, -41);
    set_x(22, 119);
    set_x(23, -11);
    set_x(24, -86);
    set_x(25, 78);
    set_x(26, -12);
    set_x(27, 39);
    set_x(28, 122);
    set_x(29, -104);
    set_x(30, 126);
    set_x(31, 36);
    set_x(32, -127);
    set_x(33, 121);
    set_x(34, -19);
    set_x(35, -73);
    set_x(36, 109);
    set_x(37, 41);
    set_x(38, -110);
    set_x(39, -94);
    set_x(40, -39);
    set_x(41, -61);
    set_x(42, 76);
    set_x(43, 57);
    set_x(44, -54);
    set_x(45, -77);
    set_x(46, 94);
    set_x(47, -105);
    set_x(48, 89);
    set_x(49, 70);
    set_x(50, 31);
    set_x(51, -30);
    set_x(52, 18);
    set_x(53, 42);
    set_x(54, 88);
    set_x(55, -9);
    set_x(56, 107);
    set_x(57, -108);
    set_x(58, 50);
    set_x(59, -67);
    set_x(60, 6);
    set_x(61, -28);
    set_x(62, -105);
    set_x(63, 12);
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
    set_x(0, 121);
    set_x(1, 51);
    set_x(2, 65);
    set_x(3, -54);
    set_x(4, -81);
    set_x(5, 46);
    set_x(6, 99);
    set_x(7, 59);
    set_x(8, -41);
    set_x(9, 11);
    set_x(10, 68);
    set_x(11, -97);
    set_x(12, 37);
    set_x(13, -96);
    set_x(14, -22);
    set_x(15, 63);
    set_x(16, -73);
    set_x(17, 89);
    set_x(18, -104);
    set_x(19, 22);
    set_x(20, -79);
    set_x(21, 75);
    set_x(22, 96);
    set_x(23, -15);
    set_x(24, -110);
    set_x(25, -125);
    set_x(26, -114);
    set_x(27, -112);
    set_x(28, -26);
    set_x(29, -52);
    set_x(30, -121);
    set_x(31, 84);
    set_x(32, -49);
    set_x(33, 36);
    set_x(34, -109);
    set_x(35, -126);
    set_x(36, 124);
    set_x(37, -32);
    set_x(38, 57);
    set_x(39, -122);
    set_x(40, 39);
    set_x(41, -27);
    set_x(42, 32);
    set_x(43, -2);
    set_x(44, -73);
    set_x(45, 54);
    set_x(46, 87);
    set_x(47, -114);
    set_x(48, 96);
    set_x(49, -61);
    set_x(50, -66);
    set_x(51, 74);
    set_x(52, 123);
    set_x(53, 65);
    set_x(54, -97);
    set_x(55, -124);
    set_x(56, -65);
    set_x(57, -49);
    set_x(58, -62);
    set_x(59, -10);
    set_x(60, -4);
    set_x(61, 64);
    set_x(62, -111);
    set_x(63, -9);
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
    set_x(1, -103);
    set_x(2, -127);
    set_x(3, 41);
    set_x(4, -53);
    set_x(5, -113);
    set_x(6, -68);
    set_x(7, -42);
    set_x(8, -106);
    set_x(9, 91);
    set_x(10, -77);
    set_x(11, 123);
    set_x(12, 53);
    set_x(13, 93);
    set_x(14, -115);
    set_x(15, 41);
    set_x(16, -91);
    set_x(17, 24);
    set_x(18, 95);
    set_x(19, -96);
    set_x(20, 39);
    set_x(21, 52);
    set_x(22, 9);
    set_x(23, -27);
    set_x(24, -108);
    set_x(25, -107);
    set_x(26, -64);
    set_x(27, -88);
    set_x(28, 90);
    set_x(29, 59);
    set_x(30, -103);
    set_x(31, 12);
    set_x(32, 4);
    set_x(33, 60);
    set_x(34, 70);
    set_x(35, 3);
    set_x(36, 80);
    set_x(37, 35);
    set_x(38, 82);
    set_x(39, 111);
    set_x(40, 17);
    set_x(41, -100);
    set_x(42, 115);
    set_x(43, -75);
    set_x(44, -126);
    set_x(45, 117);
    set_x(46, 92);
    set_x(47, -107);
    set_x(48, 49);
    set_x(49, 116);
    set_x(50, 73);
    set_x(51, -99);
    set_x(52, 26);
    set_x(53, -116);
    set_x(54, -11);
    set_x(55, 78);
    set_x(56, 58);
    set_x(57, 114);
    set_x(58, -37);
    set_x(59, -90);
    set_x(60, 38);
    set_x(61, 77);
    set_x(62, -52);
    set_x(63, -61);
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
    set_x(0, 70);
    set_x(1, -92);
    set_x(2, -111);
    set_x(3, 107);
    set_x(4, -123);
    set_x(5, -71);
    set_x(6, 44);
    set_x(7, -6);
    set_x(8, 76);
    set_x(9, -75);
    set_x(10, -9);
    set_x(11, -41);
    set_x(12, 84);
    set_x(13, -116);
    set_x(14, 24);
    set_x(15, -110);
    set_x(16, 25);
    set_x(17, -127);
    set_x(18, -22);
    set_x(19, -53);
    set_x(20, -56);
    set_x(21, -96);
    set_x(22, -111);
    set_x(23, -12);
    set_x(24, -84);
    set_x(25, 96);
    set_x(26, 10);
    set_x(27, 18);
    set_x(28, -58);
    set_x(29, -40);
    set_x(30, 115);
    set_x(31, -118);
    set_x(32, -55);
    set_x(33, 117);
    set_x(34, -26);
    set_x(35, 37);
    set_x(36, 4);
    set_x(37, 29);
    set_x(38, 98);
    set_x(39, 37);
    set_x(40, -72);
    set_x(41, -46);
    set_x(42, 15);
    set_x(43, -77);
    set_x(44, -51);
    set_x(45, -86);
    set_x(46, -16);
    set_x(47, 36);
    set_x(48, 104);
    set_x(49, 72);
    set_x(50, -47);
    set_x(51, 78);
    set_x(52, 6);
    set_x(53, -85);
    set_x(54, 8);
    set_x(55, 33);
    set_x(56, 79);
    set_x(57, 30);
    set_x(58, -115);
    set_x(59, 34);
    set_x(60, 115);
    set_x(61, 15);
    set_x(62, -1);
    set_x(63, -116);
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
    set_x(0, -81);
    set_x(1, 76);
    set_x(2, -86);
    set_x(3, -17);
    set_x(4, -20);
    set_x(5, 30);
    set_x(6, 15);
    set_x(7, 41);
    set_x(8, 89);
    set_x(9, -43);
    set_x(10, -14);
    set_x(11, 93);
    set_x(12, -36);
    set_x(13, 96);
    set_x(14, 101);
    set_x(15, 47);
    set_x(16, -41);
    set_x(17, -19);
    set_x(18, -53);
    set_x(19, 57);
    set_x(20, -42);
    set_x(21, -74);
    set_x(22, -89);
    set_x(23, -34);
    set_x(24, -1);
    set_x(25, 57);
    set_x(26, -33);
    set_x(27, -115);
    set_x(28, 109);
    set_x(29, 79);
    set_x(30, 97);
    set_x(31, -55);
    set_x(32, 78);
    set_x(33, -7);
    set_x(34, -58);
    set_x(35, 68);
    set_x(36, 13);
    set_x(37, 77);
    set_x(38, 98);
    set_x(39, 44);
    set_x(40, -34);
    set_x(41, 16);
    set_x(42, 114);
    set_x(43, 50);
    set_x(44, 2);
    set_x(45, 116);
    set_x(46, -45);
    set_x(47, -36);
    set_x(48, -104);
    set_x(49, 58);
    set_x(50, 14);
    set_x(51, 38);
    set_x(52, -82);
    set_x(53, -110);
    set_x(54, 56);
    set_x(55, 37);
    set_x(56, 36);
    set_x(57, 26);
    set_x(58, 124);
    set_x(59, -59);
    set_x(60, 108);
    set_x(61, 57);
    set_x(62, 95);
    set_x(63, -25);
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
    set_x(0, 61);
    set_x(1, 15);
    set_x(2, -95);
    set_x(3, -106);
    set_x(4, -89);
    set_x(5, -109);
    set_x(6, -13);
    set_x(7, -72);
    set_x(8, -23);
    set_x(9, 68);
    set_x(10, 7);
    set_x(11, -45);
    set_x(12, 62);
    set_x(13, 108);
    set_x(14, 103);
    set_x(15, 103);
    set_x(16, 77);
    set_x(17, 76);
    set_x(18, -16);
    set_x(19, -85);
    set_x(20, -53);
    set_x(21, -92);
    set_x(22, 7);
    set_x(23, -100);
    set_x(24, -31);
    set_x(25, 92);
    set_x(26, 11);
    set_x(27, -62);
    set_x(28, -5);
    set_x(29, 10);
    set_x(30, -117);
    set_x(31, -46);
    set_x(32, 6);
    set_x(33, -29);
    set_x(34, -51);
    set_x(35, -105);
    set_x(36, -44);
    set_x(37, -42);
    set_x(38, -23);
    set_x(39, -19);
    set_x(40, 37);
    set_x(41, -90);
    set_x(42, 104);
    set_x(43, 29);
    set_x(44, -15);
    set_x(45, 127);
    set_x(46, 113);
    set_x(47, -24);
    set_x(48, 18);
    set_x(49, 6);
    set_x(50, -99);
    set_x(51, -71);
    set_x(52, 115);
    set_x(53, 90);
    set_x(54, -36);
    set_x(55, 2);
    set_x(56, -30);
    set_x(57, 125);
    set_x(58, -22);
    set_x(59, -83);
    set_x(60, -71);
    set_x(61, 77);
    set_x(62, -7);
    set_x(63, -15);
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
    set_x(0, -80);
    set_x(1, -59);
    set_x(2, 20);
    set_x(3, 39);
    set_x(4, 44);
    set_x(5, -59);
    set_x(6, -69);
    set_x(7, -62);
    set_x(8, -46);
    set_x(9, -115);
    set_x(10, -104);
    set_x(11, 104);
    set_x(12, -65);
    set_x(13, 110);
    set_x(14, 37);
    set_x(15, 29);
    set_x(16, 97);
    set_x(17, 51);
    set_x(18, -77);
    set_x(19, -101);
    set_x(20, 23);
    set_x(21, -32);
    set_x(22, -74);
    set_x(23, 101);
    set_x(24, -21);
    set_x(25, -96);
    set_x(26, -38);
    set_x(27, 50);
    set_x(28, -122);
    set_x(29, -101);
    set_x(30, 101);
    set_x(31, -55);
    set_x(32, 126);
    set_x(33, 83);
    set_x(34, -73);
    set_x(35, -125);
    set_x(36, 99);
    set_x(37, -61);
    set_x(38, 96);
    set_x(39, -103);
    set_x(40, 1);
    set_x(41, -64);
    set_x(42, -35);
    set_x(43, -87);
    set_x(44, -35);
    set_x(45, -75);
    set_x(46, -109);
    set_x(47, -56);
    set_x(48, -127);
    set_x(49, -16);
    set_x(50, 100);
    set_x(51, 21);
    set_x(52, -72);
    set_x(53, 14);
    set_x(54, -40);
    set_x(55, 97);
    set_x(56, 27);
    set_x(57, 41);
    set_x(58, 49);
    set_x(59, -45);
    set_x(60, -24);
    set_x(61, -63);
    set_x(62, 23);
    set_x(63, 50);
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
    set_x(0, 88);
    set_x(1, 20);
    set_x(2, -47);
    set_x(3, 3);
    set_x(4, 31);
    set_x(5, -89);
    set_x(6, 10);
    set_x(7, -57);
    set_x(8, -128);
    set_x(9, 120);
    set_x(10, 6);
    set_x(11, -64);
    set_x(12, 86);
    set_x(13, -78);
    set_x(14, -20);
    set_x(15, 39);
    set_x(16, 69);
    set_x(17, 19);
    set_x(18, 111);
    set_x(19, 59);
    set_x(20, 121);
    set_x(21, 57);
    set_x(22, -12);
    set_x(23, 62);
    set_x(24, -11);
    set_x(25, 104);
    set_x(26, -55);
    set_x(27, -111);
    set_x(28, 83);
    set_x(29, -80);
    set_x(30, 123);
    set_x(31, 58);
    set_x(32, -13);
    set_x(33, 127);
    set_x(34, 21);
    set_x(35, 16);
    set_x(36, -92);
    set_x(37, 0);
    set_x(38, -18);
    set_x(39, -33);
    set_x(40, 22);
    set_x(41, 103);
    set_x(42, -124);
    set_x(43, -90);
    set_x(44, 102);
    set_x(45, 56);
    set_x(46, -60);
    set_x(47, 103);
    set_x(48, -93);
    set_x(49, -21);
    set_x(50, 115);
    set_x(51, -42);
    set_x(52, 57);
    set_x(53, -42);
    set_x(54, -128);
    set_x(55, -112);
    set_x(56, -111);
    set_x(57, 41);
    set_x(58, 54);
    set_x(59, -70);
    set_x(60, -7);
    set_x(61, -123);
    set_x(62, 7);
    set_x(63, 22);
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
    set_x(0, 85);
    set_x(1, -35);
    set_x(2, -55);
    set_x(3, 14);
    set_x(4, 65);
    set_x(5, -101);
    set_x(6, 44);
    set_x(7, -118);
    set_x(8, 85);
    set_x(9, -98);
    set_x(10, -88);
    set_x(11, -123);
    set_x(12, -39);
    set_x(13, 35);
    set_x(14, -45);
    set_x(15, 8);
    set_x(16, 4);
    set_x(17, 116);
    set_x(18, -120);
    set_x(19, 94);
    set_x(20, 81);
    set_x(21, 45);
    set_x(22, 33);
    set_x(23, 14);
    set_x(24, -42);
    set_x(25, -111);
    set_x(26, 102);
    set_x(27, 23);
    set_x(28, -52);
    set_x(29, 5);
    set_x(30, -68);
    set_x(31, -14);
    set_x(32, 22);
    set_x(33, -84);
    set_x(34, 120);
    set_x(35, -53);
    set_x(36, 106);
    set_x(37, 80);
    set_x(38, 14);
    set_x(39, -78);
    set_x(40, 10);
    set_x(41, -10);
    set_x(42, -55);
    set_x(43, 111);
    set_x(44, -59);
    set_x(45, 30);
    set_x(46, 72);
    set_x(47, -61);
    set_x(48, -72);
    set_x(49, 46);
    set_x(50, -66);
    set_x(51, -12);
    set_x(52, -44);
    set_x(53, 14);
    set_x(54, 21);
    set_x(55, 43);
    set_x(56, 115);
    set_x(57, -42);
    set_x(58, 34);
    set_x(59, -33);
    set_x(60, -101);
    set_x(61, 36);
    set_x(62, 64);
    set_x(63, -81);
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
    set_x(0, 23);
    set_x(1, -66);
    set_x(2, 67);
    set_x(3, 107);
    set_x(4, 3);
    set_x(5, 61);
    set_x(6, -114);
    set_x(7, 79);
    set_x(8, -83);
    set_x(9, -125);
    set_x(10, 2);
    set_x(11, -92);
    set_x(12, -31);
    set_x(13, 25);
    set_x(14, 54);
    set_x(15, -17);
    set_x(16, -88);
    set_x(17, -97);
    set_x(18, -62);
    set_x(19, 47);
    set_x(20, -98);
    set_x(21, -87);
    set_x(22, 92);
    set_x(23, 120);
    set_x(24, -76);
    set_x(25, 90);
    set_x(26, 57);
    set_x(27, 70);
    set_x(28, 40);
    set_x(29, 61);
    set_x(30, 31);
    set_x(31, -101);
    set_x(32, 48);
    set_x(33, 29);
    set_x(34, -99);
    set_x(35, -126);
    set_x(36, 20);
    set_x(37, 52);
    set_x(38, 86);
    set_x(39, 56);
    set_x(40, -9);
    set_x(41, -101);
    set_x(42, -103);
    set_x(43, 28);
    set_x(44, 21);
    set_x(45, -86);
    set_x(46, -84);
    set_x(47, -115);
    set_x(48, 21);
    set_x(49, -83);
    set_x(50, 44);
    set_x(51, 23);
    set_x(52, -60);
    set_x(53, -100);
    set_x(54, 9);
    set_x(55, 116);
    set_x(56, 57);
    set_x(57, -59);
    set_x(58, -30);
    set_x(59, 90);
    set_x(60, 28);
    set_x(61, 25);
    set_x(62, -108);
    set_x(63, 40);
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
    set_x(0, -86);
    set_x(1, -117);
    set_x(2, -27);
    set_x(3, 115);
    set_x(4, 69);
    set_x(5, -16);
    set_x(6, 47);
    set_x(7, -55);
    set_x(8, -107);
    set_x(9, -121);
    set_x(10, 115);
    set_x(11, 92);
    set_x(12, -126);
    set_x(13, 83);
    set_x(14, -72);
    set_x(15, -122);
    set_x(16, -49);
    set_x(17, -27);
    set_x(18, 106);
    set_x(19, -52);
    set_x(20, -46);
    set_x(21, 124);
    set_x(22, -114);
    set_x(23, 104);
    set_x(24, 87);
    set_x(25, 23);
    set_x(26, 127);
    set_x(27, 23);
    set_x(28, 85);
    set_x(29, -9);
    set_x(30, -118);
    set_x(31, 11);
    set_x(32, 109);
    set_x(33, -55);
    set_x(34, 28);
    set_x(35, -5);
    set_x(36, 26);
    set_x(37, -50);
    set_x(38, 63);
    set_x(39, -119);
    set_x(40, 37);
    set_x(41, 75);
    set_x(42, 30);
    set_x(43, 70);
    set_x(44, -3);
    set_x(45, -35);
    set_x(46, -122);
    set_x(47, -107);
    set_x(48, 76);
    set_x(49, 37);
    set_x(50, 104);
    set_x(51, 24);
    set_x(52, 102);
    set_x(53, -102);
    set_x(54, -103);
    set_x(55, -18);
    set_x(56, -105);
    set_x(57, -118);
    set_x(58, -70);
    set_x(59, 2);
    set_x(60, 42);
    set_x(61, 124);
    set_x(62, 70);
    set_x(63, 93);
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
    set_x(0, -101);
    set_x(1, 87);
    set_x(2, -36);
    set_x(3, -76);
    set_x(4, -78);
    set_x(5, 117);
    set_x(6, -109);
    set_x(7, -116);
    set_x(8, 63);
    set_x(9, 124);
    set_x(10, 106);
    set_x(11, 104);
    set_x(12, 106);
    set_x(13, -25);
    set_x(14, -109);
    set_x(15, 27);
    set_x(16, -79);
    set_x(17, -102);
    set_x(18, 25);
    set_x(19, -2);
    set_x(20, 8);
    set_x(21, 108);
    set_x(22, 70);
    set_x(23, 45);
    set_x(24, 119);
    set_x(25, 97);
    set_x(26, -92);
    set_x(27, -45);
    set_x(28, -69);
    set_x(29, -115);
    set_x(30, -17);
    set_x(31, 110);
    set_x(32, 118);
    set_x(33, -64);
    set_x(34, -122);
    set_x(35, 121);
    set_x(36, -91);
    set_x(37, 57);
    set_x(38, 72);
    set_x(39, -44);
    set_x(40, -51);
    set_x(41, 82);
    set_x(42, -63);
    set_x(43, 94);
    set_x(44, 96);
    set_x(45, -63);
    set_x(46, -65);
    set_x(47, -118);
    set_x(48, -101);
    set_x(49, -38);
    set_x(50, -33);
    set_x(51, 71);
    set_x(52, -110);
    set_x(53, -35);
    set_x(54, 52);
    set_x(55, 36);
    set_x(56, 45);
    set_x(57, -72);
    set_x(58, -103);
    set_x(59, -7);
    set_x(60, -48);
    set_x(61, -125);
    set_x(62, 32);
    set_x(63, 2);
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
    set_x(0, 36);
    set_x(1, 110);
    set_x(2, 80);
    set_x(3, 65);
    set_x(4, 114);
    set_x(5, -3);
    set_x(6, -16);
    set_x(7, -85);
    set_x(8, 56);
    set_x(9, -75);
    set_x(10, -98);
    set_x(11, -94);
    set_x(12, -91);
    set_x(13, 7);
    set_x(14, 63);
    set_x(15, -43);
    set_x(16, 1);
    set_x(17, -35);
    set_x(18, 13);
    set_x(19, -112);
    set_x(20, 22);
    set_x(21, -90);
    set_x(22, 60);
    set_x(23, -13);
    set_x(24, -76);
    set_x(25, 85);
    set_x(26, 49);
    set_x(27, -29);
    set_x(28, -13);
    set_x(29, 60);
    set_x(30, 11);
    set_x(31, -54);
    set_x(32, 55);
    set_x(33, 26);
    set_x(34, -68);
    set_x(35, 112);
    set_x(36, 86);
    set_x(37, 74);
    set_x(38, -41);
    set_x(39, -124);
    set_x(40, 16);
    set_x(41, 110);
    set_x(42, -69);
    set_x(43, -52);
    set_x(44, 81);
    set_x(45, -33);
    set_x(46, -16);
    set_x(47, 64);
    set_x(48, -24);
    set_x(49, 69);
    set_x(50, -43);
    set_x(51, 71);
    set_x(52, -123);
    set_x(53, -59);
    set_x(54, 14);
    set_x(55, 43);
    set_x(56, 89);
    set_x(57, 44);
    set_x(58, 8);
    set_x(59, 6);
    set_x(60, -34);
    set_x(61, -112);
    set_x(62, -35);
    set_x(63, -51);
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
    set_x(0, 122);
    set_x(1, -8);
    set_x(2, -82);
    set_x(3, -69);
    set_x(4, 93);
    set_x(5, 96);
    set_x(6, -35);
    set_x(7, -116);
    set_x(8, -110);
    set_x(9, 83);
    set_x(10, -49);
    set_x(11, -16);
    set_x(12, -93);
    set_x(13, 50);
    set_x(14, -31);
    set_x(15, 56);
    set_x(16, -85);
    set_x(17, -107);
    set_x(18, 61);
    set_x(19, 15);
    set_x(20, 26);
    set_x(21, 117);
    set_x(22, 109);
    set_x(23, 125);
    set_x(24, -54);
    set_x(25, 107);
    set_x(26, -84);
    set_x(27, 51);
    set_x(28, 20);
    set_x(29, 46);
    set_x(30, 20);
    set_x(31, -28);
    set_x(32, -70);
    set_x(33, -4);
    set_x(34, -119);
    set_x(35, -98);
    set_x(36, 74);
    set_x(37, 83);
    set_x(38, -36);
    set_x(39, 77);
    set_x(40, 101);
    set_x(41, 1);
    set_x(42, -2);
    set_x(43, 40);
    set_x(44, 47);
    set_x(45, -108);
    set_x(46, 56);
    set_x(47, -7);
    set_x(48, -28);
    set_x(49, -71);
    set_x(50, 44);
    set_x(51, -117);
    set_x(52, 62);
    set_x(53, -117);
    set_x(54, -113);
    set_x(55, -75);
    set_x(56, -13);
    set_x(57, 50);
    set_x(58, 22);
    set_x(59, -3);
    set_x(60, -78);
    set_x(61, -12);
    set_x(62, -60);
    set_x(63, 90);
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
    set_x(0, -72);
    set_x(1, -81);
    set_x(2, -4);
    set_x(3, -127);
    set_x(4, -96);
    set_x(5, -4);
    set_x(6, 62);
    set_x(7, -33);
    set_x(8, 63);
    set_x(9, -75);
    set_x(10, 24);
    set_x(11, 109);
    set_x(12, -78);
    set_x(13, -126);
    set_x(14, 122);
    set_x(15, -55);
    set_x(16, 120);
    set_x(17, 25);
    set_x(18, 11);
    set_x(19, -6);
    set_x(20, -5);
    set_x(21, -103);
    set_x(22, 111);
    set_x(23, -120);
    set_x(24, -75);
    set_x(25, -2);
    set_x(26, 121);
    set_x(27, 26);
    set_x(28, 69);
    set_x(29, 84);
    set_x(30, 107);
    set_x(31, 0);
    set_x(32, -95);
    set_x(33, -77);
    set_x(34, 42);
    set_x(35, -35);
    set_x(36, 0);
    set_x(37, -78);
    set_x(38, 86);
    set_x(39, -56);
    set_x(40, -66);
    set_x(41, -49);
    set_x(42, 102);
    set_x(43, -18);
    set_x(44, 67);
    set_x(45, -22);
    set_x(46, 16);
    set_x(47, -52);
    set_x(48, -124);
    set_x(49, -58);
    set_x(50, 75);
    set_x(51, 4);
    set_x(52, 74);
    set_x(53, -83);
    set_x(54, -110);
    set_x(55, 57);
    set_x(56, 45);
    set_x(57, -18);
    set_x(58, 114);
    set_x(59, 2);
    set_x(60, 73);
    set_x(61, -52);
    set_x(62, -109);
    set_x(63, 34);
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
    set_x(0, -31);
    set_x(1, -43);
    set_x(2, 9);
    set_x(3, -37);
    set_x(4, 117);
    set_x(5, 19);
    set_x(6, -91);
    set_x(7, -77);
    set_x(8, -25);
    set_x(9, 22);
    set_x(10, -118);
    set_x(11, -67);
    set_x(12, -81);
    set_x(13, -49);
    set_x(14, -108);
    set_x(15, -115);
    set_x(16, -21);
    set_x(17, 108);
    set_x(18, -5);
    set_x(19, 24);
    set_x(20, 51);
    set_x(21, -36);
    set_x(22, 87);
    set_x(23, -17);
    set_x(24, -37);
    set_x(25, 123);
    set_x(26, -75);
    set_x(27, -7);
    set_x(28, 19);
    set_x(29, 64);
    set_x(30, -80);
    set_x(31, 17);
    set_x(32, -125);
    set_x(33, -81);
    set_x(34, 16);
    set_x(35, 17);
    set_x(36, -41);
    set_x(37, 78);
    set_x(38, 63);
    set_x(39, -94);
    set_x(40, 71);
    set_x(41, 49);
    set_x(42, 56);
    set_x(43, 94);
    set_x(44, 87);
    set_x(45, -113);
    set_x(46, 103);
    set_x(47, 98);
    set_x(48, 126);
    set_x(49, -60);
    set_x(50, 98);
    set_x(51, 39);
    set_x(52, -128);
    set_x(53, 46);
    set_x(54, -1);
    set_x(55, 14);
    set_x(56, -118);
    set_x(57, 95);
    set_x(58, 56);
    set_x(59, 35);
    set_x(60, -61);
    set_x(61, -36);
    set_x(62, -37);
    set_x(63, 9);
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
    set_x(0, 69);
    set_x(1, -32);
    set_x(2, 120);
    set_x(3, -92);
    set_x(4, 41);
    set_x(5, 41);
    set_x(6, 23);
    set_x(7, 91);
    set_x(8, -39);
    set_x(9, -2);
    set_x(10, -97);
    set_x(11, 85);
    set_x(12, 110);
    set_x(13, 50);
    set_x(14, -124);
    set_x(15, 103);
    set_x(16, -30);
    set_x(17, 48);
    set_x(18, -111);
    set_x(19, -84);
    set_x(20, 118);
    set_x(21, -3);
    set_x(22, 1);
    set_x(23, -104);
    set_x(24, 19);
    set_x(25, -65);
    set_x(26, -31);
    set_x(27, 46);
    set_x(28, -63);
    set_x(29, 18);
    set_x(30, -84);
    set_x(31, -99);
    set_x(32, 31);
    set_x(33, -85);
    set_x(34, -107);
    set_x(35, -98);
    set_x(36, -9);
    set_x(37, -52);
    set_x(38, 102);
    set_x(39, 62);
    set_x(40, 42);
    set_x(41, -99);
    set_x(42, 98);
    set_x(43, 115);
    set_x(44, -83);
    set_x(45, 83);
    set_x(46, 44);
    set_x(47, -26);
    set_x(48, 89);
    set_x(49, 92);
    set_x(50, -69);
    set_x(51, 13);
    set_x(52, 81);
    set_x(53, -117);
    set_x(54, -26);
    set_x(55, -34);
    set_x(56, 95);
    set_x(57, -125);
    set_x(58, 11);
    set_x(59, -122);
    set_x(60, -85);
    set_x(61, 47);
    set_x(62, 65);
    set_x(63, 41);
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
    set_x(0, -91);
    set_x(1, 33);
    set_x(2, 96);
    set_x(3, -30);
    set_x(4, 17);
    set_x(5, 36);
    set_x(6, -59);
    set_x(7, -66);
    set_x(8, 1);
    set_x(9, 41);
    set_x(10, 81);
    set_x(11, -70);
    set_x(12, 1);
    set_x(13, 16);
    set_x(14, 76);
    set_x(15, 54);
    set_x(16, -101);
    set_x(17, -18);
    set_x(18, 121);
    set_x(19, -128);
    set_x(20, -109);
    set_x(21, 115);
    set_x(22, 8);
    set_x(23, 96);
    set_x(24, 63);
    set_x(25, -68);
    set_x(26, 55);
    set_x(27, 125);
    set_x(28, -116);
    set_x(29, 98);
    set_x(30, -25);
    set_x(31, -116);
    set_x(32, 81);
    set_x(33, -10);
    set_x(34, 68);
    set_x(35, 113);
    set_x(36, -81);
    set_x(37, -17);
    set_x(38, -40);
    set_x(39, -38);
    set_x(40, 16);
    set_x(41, 71);
    set_x(42, -100);
    set_x(43, 14);
    set_x(44, -113);
    set_x(45, 100);
    set_x(46, -68);
    set_x(47, 108);
    set_x(48, -81);
    set_x(49, -57);
    set_x(50, 26);
    set_x(51, -3);
    set_x(52, 120);
    set_x(53, -36);
    set_x(54, -123);
    set_x(55, -20);
    set_x(56, 75);
    set_x(57, 95);
    set_x(58, -83);
    set_x(59, -15);
    set_x(60, 34);
    set_x(61, 69);
    set_x(62, -18);
    set_x(63, 47);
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
    set_x(0, 68);
    set_x(1, -97);
    set_x(2, 35);
    set_x(3, 59);
    set_x(4, -103);
    set_x(5, -122);
    set_x(6, -17);
    set_x(7, -76);
    set_x(8, -89);
    set_x(9, -83);
    set_x(10, 44);
    set_x(11, 92);
    set_x(12, -92);
    set_x(13, 100);
    set_x(14, 0);
    set_x(15, -97);
    set_x(16, -76);
    set_x(17, -7);
    set_x(18, 58);
    set_x(19, -50);
    set_x(20, -43);
    set_x(21, 16);
    set_x(22, -119);
    set_x(23, -17);
    set_x(24, -88);
    set_x(25, 30);
    set_x(26, 92);
    set_x(27, -34);
    set_x(28, -113);
    set_x(29, -1);
    set_x(30, 91);
    set_x(31, -35);
    set_x(32, 47);
    set_x(33, 114);
    set_x(34, -106);
    set_x(35, -44);
    set_x(36, 12);
    set_x(37, 7);
    set_x(38, -59);
    set_x(39, -37);
    set_x(40, 25);
    set_x(41, -54);
    set_x(42, -77);
    set_x(43, 5);
    set_x(44, -59);
    set_x(45, -80);
    set_x(46, 35);
    set_x(47, 31);
    set_x(48, -51);
    set_x(49, 19);
    set_x(50, -41);
    set_x(51, 16);
    set_x(52, 75);
    set_x(53, 42);
    set_x(54, -102);
    set_x(55, -89);
    set_x(56, 38);
    set_x(57, 127);
    set_x(58, -99);
    set_x(59, 80);
    set_x(60, -108);
    set_x(61, -101);
    set_x(62, 95);
    set_x(63, 1);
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
