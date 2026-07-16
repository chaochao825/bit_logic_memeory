`timescale 1ns/1ps
module tb_ft_c11_l20_dn_t16_heeacc5f9;
  localparam int XW = 8;
  localparam int ACCW = 32;
  localparam int N = 64;
  localparam int M = 16;
  logic signed [N*XW-1:0] i_x_flat;
  logic signed [M*ACCW-1:0] y_direct;
  logic signed [M*ACCW-1:0] y_pair;
  logic signed [M*ACCW-1:0] y_cse;

  ft_c11_l20_dn_t16_heeacc5f9_direct u_direct (
      .i_x_flat(i_x_flat),
      .o_y_flat(y_direct)
  );
  ft_c11_l20_dn_t16_heeacc5f9_copyneg u_pair (
      .i_x_flat(i_x_flat),
      .o_y_flat(y_pair)
  );
  ft_c11_l20_dn_t16_heeacc5f9_signed_cse u_cse (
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
            1: expected_y = 32'sd762;
            2: expected_y = 32'sd1016;
            3: expected_y = -32'sd762;
            4: expected_y = 32'sd381;
            5: expected_y = -32'sd254;
            6: expected_y = 32'sd254;
            7: expected_y = 32'sd1016;
            8: expected_y = 32'sd635;
            9: expected_y = 32'sd635;
            10: expected_y = 32'sd889;
            11: expected_y = -32'sd889;
            12: expected_y = -32'sd1143;
            13: expected_y = -32'sd1397;
            14: expected_y = 32'sd762;
            15: expected_y = -32'sd1270;
            default: expected_y = '0;
          endcase
        end
        2: begin
          case (row)
            0: expected_y = 32'sd896;
            1: expected_y = -32'sd768;
            2: expected_y = -32'sd1024;
            3: expected_y = 32'sd768;
            4: expected_y = -32'sd384;
            5: expected_y = 32'sd256;
            6: expected_y = -32'sd256;
            7: expected_y = -32'sd1024;
            8: expected_y = -32'sd640;
            9: expected_y = -32'sd640;
            10: expected_y = -32'sd896;
            11: expected_y = 32'sd896;
            12: expected_y = 32'sd1152;
            13: expected_y = 32'sd1408;
            14: expected_y = -32'sd768;
            15: expected_y = 32'sd1280;
            default: expected_y = '0;
          endcase
        end
        3: begin
          case (row)
            0: expected_y = -32'sd379;
            1: expected_y = 32'sd1017;
            2: expected_y = -32'sd514;
            3: expected_y = -32'sd252;
            4: expected_y = -32'sd1149;
            5: expected_y = 32'sd766;
            6: expected_y = 32'sd509;
            7: expected_y = -32'sd514;
            8: expected_y = 32'sd635;
            9: expected_y = -32'sd1405;
            10: expected_y = -32'sd386;
            11: expected_y = 32'sd1406;
            12: expected_y = 32'sd132;
            13: expected_y = 32'sd133;
            14: expected_y = -32'sd513;
            15: expected_y = 32'sd770;
            default: expected_y = '0;
          endcase
        end
        4: begin
          case (row)
            0: expected_y = 32'sd73;
            1: expected_y = 32'sd70;
            2: expected_y = 32'sd6;
            3: expected_y = 32'sd253;
            4: expected_y = 32'sd202;
            5: expected_y = 32'sd107;
            6: expected_y = -32'sd104;
            7: expected_y = -32'sd45;
            8: expected_y = -32'sd28;
            9: expected_y = 32'sd174;
            10: expected_y = -32'sd3;
            11: expected_y = 32'sd3;
            12: expected_y = -32'sd82;
            13: expected_y = 32'sd98;
            14: expected_y = -32'sd76;
            15: expected_y = 32'sd3;
            default: expected_y = '0;
          endcase
        end
        5: begin
          case (row)
            0: expected_y = 32'sd1188;
            1: expected_y = -32'sd118;
            2: expected_y = 32'sd65;
            3: expected_y = 32'sd190;
            4: expected_y = -32'sd25;
            5: expected_y = 32'sd1073;
            6: expected_y = -32'sd544;
            7: expected_y = -32'sd199;
            8: expected_y = 32'sd87;
            9: expected_y = -32'sd171;
            10: expected_y = -32'sd103;
            11: expected_y = 32'sd293;
            12: expected_y = -32'sd194;
            13: expected_y = -32'sd629;
            14: expected_y = 32'sd418;
            15: expected_y = 32'sd57;
            default: expected_y = '0;
          endcase
        end
        6: begin
          case (row)
            0: expected_y = -32'sd271;
            1: expected_y = -32'sd16;
            2: expected_y = -32'sd255;
            3: expected_y = 32'sd76;
            4: expected_y = 32'sd533;
            5: expected_y = -32'sd190;
            6: expected_y = -32'sd739;
            7: expected_y = -32'sd213;
            8: expected_y = -32'sd397;
            9: expected_y = -32'sd396;
            10: expected_y = -32'sd426;
            11: expected_y = 32'sd104;
            12: expected_y = -32'sd623;
            13: expected_y = 32'sd288;
            14: expected_y = 32'sd475;
            15: expected_y = 32'sd436;
            default: expected_y = '0;
          endcase
        end
        7: begin
          case (row)
            0: expected_y = -32'sd862;
            1: expected_y = 32'sd983;
            2: expected_y = 32'sd321;
            3: expected_y = -32'sd678;
            4: expected_y = -32'sd602;
            5: expected_y = 32'sd256;
            6: expected_y = 32'sd265;
            7: expected_y = 32'sd8;
            8: expected_y = 32'sd298;
            9: expected_y = -32'sd823;
            10: expected_y = -32'sd326;
            11: expected_y = -32'sd1122;
            12: expected_y = -32'sd275;
            13: expected_y = -32'sd141;
            14: expected_y = 32'sd169;
            15: expected_y = -32'sd635;
            default: expected_y = '0;
          endcase
        end
        8: begin
          case (row)
            0: expected_y = -32'sd122;
            1: expected_y = 32'sd125;
            2: expected_y = 32'sd560;
            3: expected_y = -32'sd366;
            4: expected_y = -32'sd67;
            5: expected_y = -32'sd301;
            6: expected_y = -32'sd581;
            7: expected_y = 32'sd163;
            8: expected_y = 32'sd227;
            9: expected_y = 32'sd38;
            10: expected_y = -32'sd884;
            11: expected_y = -32'sd29;
            12: expected_y = -32'sd970;
            13: expected_y = -32'sd647;
            14: expected_y = 32'sd394;
            15: expected_y = 32'sd34;
            default: expected_y = '0;
          endcase
        end
        9: begin
          case (row)
            0: expected_y = 32'sd528;
            1: expected_y = 32'sd582;
            2: expected_y = -32'sd554;
            3: expected_y = 32'sd1217;
            4: expected_y = -32'sd1459;
            5: expected_y = 32'sd390;
            6: expected_y = 32'sd300;
            7: expected_y = 32'sd268;
            8: expected_y = 32'sd807;
            9: expected_y = -32'sd61;
            10: expected_y = 32'sd874;
            11: expected_y = 32'sd303;
            12: expected_y = -32'sd159;
            13: expected_y = 32'sd116;
            14: expected_y = -32'sd369;
            15: expected_y = -32'sd227;
            default: expected_y = '0;
          endcase
        end
        10: begin
          case (row)
            0: expected_y = -32'sd410;
            1: expected_y = -32'sd353;
            2: expected_y = 32'sd99;
            3: expected_y = -32'sd1047;
            4: expected_y = 32'sd34;
            5: expected_y = 32'sd67;
            6: expected_y = 32'sd99;
            7: expected_y = 32'sd1265;
            8: expected_y = -32'sd37;
            9: expected_y = -32'sd634;
            10: expected_y = -32'sd360;
            11: expected_y = 32'sd276;
            12: expected_y = 32'sd811;
            13: expected_y = -32'sd269;
            14: expected_y = 32'sd134;
            15: expected_y = 32'sd407;
            default: expected_y = '0;
          endcase
        end
        11: begin
          case (row)
            0: expected_y = -32'sd611;
            1: expected_y = -32'sd374;
            2: expected_y = 32'sd91;
            3: expected_y = -32'sd801;
            4: expected_y = -32'sd124;
            5: expected_y = 32'sd235;
            6: expected_y = -32'sd316;
            7: expected_y = 32'sd1031;
            8: expected_y = -32'sd720;
            9: expected_y = -32'sd834;
            10: expected_y = -32'sd1038;
            11: expected_y = -32'sd421;
            12: expected_y = 32'sd218;
            13: expected_y = 32'sd886;
            14: expected_y = 32'sd524;
            15: expected_y = -32'sd30;
            default: expected_y = '0;
          endcase
        end
        12: begin
          case (row)
            0: expected_y = 32'sd50;
            1: expected_y = 32'sd369;
            2: expected_y = 32'sd325;
            3: expected_y = -32'sd572;
            4: expected_y = -32'sd127;
            5: expected_y = 32'sd129;
            6: expected_y = 32'sd819;
            7: expected_y = -32'sd130;
            8: expected_y = 32'sd313;
            9: expected_y = -32'sd167;
            10: expected_y = 32'sd527;
            11: expected_y = -32'sd382;
            12: expected_y = 32'sd320;
            13: expected_y = -32'sd137;
            14: expected_y = -32'sd1062;
            15: expected_y = 32'sd380;
            default: expected_y = '0;
          endcase
        end
        13: begin
          case (row)
            0: expected_y = 32'sd113;
            1: expected_y = 32'sd271;
            2: expected_y = -32'sd210;
            3: expected_y = 32'sd545;
            4: expected_y = -32'sd208;
            5: expected_y = 32'sd243;
            6: expected_y = -32'sd226;
            7: expected_y = 32'sd469;
            8: expected_y = 32'sd139;
            9: expected_y = -32'sd71;
            10: expected_y = 32'sd276;
            11: expected_y = 32'sd367;
            12: expected_y = 32'sd260;
            13: expected_y = 32'sd729;
            14: expected_y = 32'sd247;
            15: expected_y = -32'sd925;
            default: expected_y = '0;
          endcase
        end
        14: begin
          case (row)
            0: expected_y = 32'sd34;
            1: expected_y = 32'sd524;
            2: expected_y = -32'sd56;
            3: expected_y = -32'sd5;
            4: expected_y = -32'sd573;
            5: expected_y = 32'sd462;
            6: expected_y = -32'sd180;
            7: expected_y = 32'sd180;
            8: expected_y = 32'sd815;
            9: expected_y = -32'sd752;
            10: expected_y = 32'sd688;
            11: expected_y = 32'sd422;
            12: expected_y = 32'sd83;
            13: expected_y = 32'sd305;
            14: expected_y = -32'sd55;
            15: expected_y = -32'sd701;
            default: expected_y = '0;
          endcase
        end
        15: begin
          case (row)
            0: expected_y = 32'sd578;
            1: expected_y = 32'sd962;
            2: expected_y = 32'sd120;
            3: expected_y = 32'sd179;
            4: expected_y = -32'sd310;
            5: expected_y = -32'sd368;
            6: expected_y = -32'sd243;
            7: expected_y = -32'sd138;
            8: expected_y = -32'sd491;
            9: expected_y = -32'sd633;
            10: expected_y = 32'sd251;
            11: expected_y = -32'sd378;
            12: expected_y = 32'sd460;
            13: expected_y = 32'sd161;
            14: expected_y = -32'sd214;
            15: expected_y = -32'sd212;
            default: expected_y = '0;
          endcase
        end
        16: begin
          case (row)
            0: expected_y = 32'sd293;
            1: expected_y = 32'sd232;
            2: expected_y = -32'sd596;
            3: expected_y = 32'sd222;
            4: expected_y = -32'sd264;
            5: expected_y = -32'sd450;
            6: expected_y = 32'sd308;
            7: expected_y = -32'sd376;
            8: expected_y = 32'sd617;
            9: expected_y = -32'sd378;
            10: expected_y = 32'sd598;
            11: expected_y = -32'sd211;
            12: expected_y = 32'sd70;
            13: expected_y = 32'sd376;
            14: expected_y = 32'sd24;
            15: expected_y = -32'sd292;
            default: expected_y = '0;
          endcase
        end
        17: begin
          case (row)
            0: expected_y = 32'sd385;
            1: expected_y = 32'sd1040;
            2: expected_y = 32'sd296;
            3: expected_y = 32'sd689;
            4: expected_y = -32'sd450;
            5: expected_y = -32'sd187;
            6: expected_y = -32'sd278;
            7: expected_y = -32'sd325;
            8: expected_y = -32'sd302;
            9: expected_y = -32'sd228;
            10: expected_y = -32'sd230;
            11: expected_y = -32'sd25;
            12: expected_y = 32'sd756;
            13: expected_y = 32'sd1007;
            14: expected_y = 32'sd1237;
            15: expected_y = 32'sd441;
            default: expected_y = '0;
          endcase
        end
        18: begin
          case (row)
            0: expected_y = 32'sd650;
            1: expected_y = -32'sd82;
            2: expected_y = -32'sd209;
            3: expected_y = 32'sd1548;
            4: expected_y = -32'sd597;
            5: expected_y = -32'sd443;
            6: expected_y = 32'sd67;
            7: expected_y = -32'sd585;
            8: expected_y = 32'sd918;
            9: expected_y = 32'sd622;
            10: expected_y = 32'sd571;
            11: expected_y = 32'sd418;
            12: expected_y = -32'sd467;
            13: expected_y = 32'sd105;
            14: expected_y = 32'sd200;
            15: expected_y = 32'sd447;
            default: expected_y = '0;
          endcase
        end
        19: begin
          case (row)
            0: expected_y = 32'sd109;
            1: expected_y = 32'sd25;
            2: expected_y = 32'sd373;
            3: expected_y = -32'sd126;
            4: expected_y = -32'sd674;
            5: expected_y = -32'sd439;
            6: expected_y = -32'sd48;
            7: expected_y = 32'sd718;
            8: expected_y = -32'sd591;
            9: expected_y = -32'sd450;
            10: expected_y = -32'sd295;
            11: expected_y = -32'sd83;
            12: expected_y = 32'sd414;
            13: expected_y = -32'sd141;
            14: expected_y = -32'sd244;
            15: expected_y = -32'sd386;
            default: expected_y = '0;
          endcase
        end
        20: begin
          case (row)
            0: expected_y = -32'sd613;
            1: expected_y = 32'sd180;
            2: expected_y = -32'sd429;
            3: expected_y = -32'sd17;
            4: expected_y = -32'sd174;
            5: expected_y = 32'sd245;
            6: expected_y = -32'sd127;
            7: expected_y = 32'sd590;
            8: expected_y = -32'sd94;
            9: expected_y = -32'sd493;
            10: expected_y = 32'sd325;
            11: expected_y = -32'sd943;
            12: expected_y = 32'sd63;
            13: expected_y = 32'sd173;
            14: expected_y = -32'sd46;
            15: expected_y = 32'sd496;
            default: expected_y = '0;
          endcase
        end
        21: begin
          case (row)
            0: expected_y = -32'sd66;
            1: expected_y = 32'sd336;
            2: expected_y = -32'sd563;
            3: expected_y = 32'sd17;
            4: expected_y = 32'sd489;
            5: expected_y = -32'sd948;
            6: expected_y = -32'sd169;
            7: expected_y = 32'sd345;
            8: expected_y = -32'sd201;
            9: expected_y = 32'sd35;
            10: expected_y = -32'sd797;
            11: expected_y = 32'sd177;
            12: expected_y = -32'sd539;
            13: expected_y = -32'sd650;
            14: expected_y = 32'sd543;
            15: expected_y = 32'sd123;
            default: expected_y = '0;
          endcase
        end
        22: begin
          case (row)
            0: expected_y = -32'sd208;
            1: expected_y = -32'sd8;
            2: expected_y = 32'sd230;
            3: expected_y = 32'sd364;
            4: expected_y = 32'sd189;
            5: expected_y = -32'sd87;
            6: expected_y = -32'sd358;
            7: expected_y = 32'sd311;
            8: expected_y = 32'sd313;
            9: expected_y = -32'sd136;
            10: expected_y = -32'sd306;
            11: expected_y = -32'sd208;
            12: expected_y = 32'sd361;
            13: expected_y = -32'sd190;
            14: expected_y = 32'sd620;
            15: expected_y = 32'sd18;
            default: expected_y = '0;
          endcase
        end
        23: begin
          case (row)
            0: expected_y = -32'sd668;
            1: expected_y = 32'sd710;
            2: expected_y = -32'sd294;
            3: expected_y = -32'sd29;
            4: expected_y = -32'sd76;
            5: expected_y = 32'sd46;
            6: expected_y = 32'sd487;
            7: expected_y = -32'sd275;
            8: expected_y = -32'sd352;
            9: expected_y = -32'sd357;
            10: expected_y = -32'sd367;
            11: expected_y = 32'sd459;
            12: expected_y = 32'sd835;
            13: expected_y = -32'sd122;
            14: expected_y = -32'sd274;
            15: expected_y = 32'sd118;
            default: expected_y = '0;
          endcase
        end
        24: begin
          case (row)
            0: expected_y = -32'sd437;
            1: expected_y = -32'sd479;
            2: expected_y = -32'sd225;
            3: expected_y = -32'sd1249;
            4: expected_y = 32'sd223;
            5: expected_y = 32'sd291;
            6: expected_y = -32'sd949;
            7: expected_y = 32'sd146;
            8: expected_y = -32'sd484;
            9: expected_y = -32'sd274;
            10: expected_y = -32'sd325;
            11: expected_y = 32'sd522;
            12: expected_y = 32'sd152;
            13: expected_y = -32'sd42;
            14: expected_y = -32'sd109;
            15: expected_y = -32'sd78;
            default: expected_y = '0;
          endcase
        end
        25: begin
          case (row)
            0: expected_y = 32'sd294;
            1: expected_y = 32'sd522;
            2: expected_y = 32'sd7;
            3: expected_y = 32'sd711;
            4: expected_y = -32'sd39;
            5: expected_y = -32'sd293;
            6: expected_y = -32'sd509;
            7: expected_y = 32'sd60;
            8: expected_y = -32'sd485;
            9: expected_y = 32'sd568;
            10: expected_y = 32'sd7;
            11: expected_y = -32'sd157;
            12: expected_y = -32'sd237;
            13: expected_y = 32'sd537;
            14: expected_y = 32'sd697;
            15: expected_y = -32'sd158;
            default: expected_y = '0;
          endcase
        end
        26: begin
          case (row)
            0: expected_y = -32'sd139;
            1: expected_y = 32'sd52;
            2: expected_y = -32'sd884;
            3: expected_y = 32'sd327;
            4: expected_y = 32'sd327;
            5: expected_y = -32'sd720;
            6: expected_y = 32'sd12;
            7: expected_y = -32'sd935;
            8: expected_y = -32'sd6;
            9: expected_y = -32'sd690;
            10: expected_y = 32'sd231;
            11: expected_y = -32'sd103;
            12: expected_y = -32'sd293;
            13: expected_y = 32'sd197;
            14: expected_y = -32'sd170;
            15: expected_y = -32'sd309;
            default: expected_y = '0;
          endcase
        end
        27: begin
          case (row)
            0: expected_y = 32'sd321;
            1: expected_y = 32'sd590;
            2: expected_y = -32'sd111;
            3: expected_y = -32'sd133;
            4: expected_y = -32'sd406;
            5: expected_y = -32'sd308;
            6: expected_y = 32'sd276;
            7: expected_y = -32'sd1246;
            8: expected_y = -32'sd665;
            9: expected_y = 32'sd28;
            10: expected_y = -32'sd224;
            11: expected_y = 32'sd164;
            12: expected_y = 32'sd86;
            13: expected_y = -32'sd30;
            14: expected_y = -32'sd271;
            15: expected_y = 32'sd526;
            default: expected_y = '0;
          endcase
        end
        28: begin
          case (row)
            0: expected_y = -32'sd91;
            1: expected_y = -32'sd1287;
            2: expected_y = 32'sd356;
            3: expected_y = -32'sd335;
            4: expected_y = 32'sd41;
            5: expected_y = -32'sd445;
            6: expected_y = -32'sd581;
            7: expected_y = 32'sd453;
            8: expected_y = 32'sd548;
            9: expected_y = -32'sd177;
            10: expected_y = -32'sd588;
            11: expected_y = 32'sd350;
            12: expected_y = 32'sd175;
            13: expected_y = 32'sd555;
            14: expected_y = 32'sd68;
            15: expected_y = -32'sd180;
            default: expected_y = '0;
          endcase
        end
        29: begin
          case (row)
            0: expected_y = 32'sd639;
            1: expected_y = -32'sd343;
            2: expected_y = -32'sd100;
            3: expected_y = -32'sd879;
            4: expected_y = 32'sd232;
            5: expected_y = -32'sd409;
            6: expected_y = -32'sd178;
            7: expected_y = -32'sd525;
            8: expected_y = 32'sd262;
            9: expected_y = -32'sd660;
            10: expected_y = 32'sd118;
            11: expected_y = 32'sd595;
            12: expected_y = 32'sd435;
            13: expected_y = 32'sd552;
            14: expected_y = -32'sd145;
            15: expected_y = 32'sd211;
            default: expected_y = '0;
          endcase
        end
        30: begin
          case (row)
            0: expected_y = 32'sd44;
            1: expected_y = 32'sd5;
            2: expected_y = -32'sd12;
            3: expected_y = 32'sd223;
            4: expected_y = -32'sd321;
            5: expected_y = -32'sd32;
            6: expected_y = 32'sd368;
            7: expected_y = -32'sd354;
            8: expected_y = -32'sd512;
            9: expected_y = 32'sd234;
            10: expected_y = 32'sd258;
            11: expected_y = -32'sd500;
            12: expected_y = 32'sd133;
            13: expected_y = -32'sd215;
            14: expected_y = 32'sd181;
            15: expected_y = -32'sd282;
            default: expected_y = '0;
          endcase
        end
        31: begin
          case (row)
            0: expected_y = 32'sd152;
            1: expected_y = 32'sd687;
            2: expected_y = 32'sd141;
            3: expected_y = -32'sd534;
            4: expected_y = -32'sd1;
            5: expected_y = 32'sd701;
            6: expected_y = -32'sd35;
            7: expected_y = -32'sd201;
            8: expected_y = 32'sd736;
            9: expected_y = 32'sd143;
            10: expected_y = 32'sd572;
            11: expected_y = 32'sd144;
            12: expected_y = -32'sd458;
            13: expected_y = -32'sd239;
            14: expected_y = 32'sd22;
            15: expected_y = -32'sd397;
            default: expected_y = '0;
          endcase
        end
        32: begin
          case (row)
            0: expected_y = 32'sd32;
            1: expected_y = -32'sd230;
            2: expected_y = -32'sd182;
            3: expected_y = 32'sd134;
            4: expected_y = -32'sd347;
            5: expected_y = -32'sd81;
            6: expected_y = -32'sd498;
            7: expected_y = -32'sd574;
            8: expected_y = 32'sd45;
            9: expected_y = 32'sd131;
            10: expected_y = -32'sd930;
            11: expected_y = -32'sd35;
            12: expected_y = 32'sd205;
            13: expected_y = -32'sd337;
            14: expected_y = 32'sd60;
            15: expected_y = -32'sd204;
            default: expected_y = '0;
          endcase
        end
        33: begin
          case (row)
            0: expected_y = 32'sd273;
            1: expected_y = 32'sd607;
            2: expected_y = -32'sd112;
            3: expected_y = 32'sd493;
            4: expected_y = 32'sd58;
            5: expected_y = -32'sd222;
            6: expected_y = -32'sd358;
            7: expected_y = 32'sd369;
            8: expected_y = 32'sd342;
            9: expected_y = 32'sd262;
            10: expected_y = -32'sd476;
            11: expected_y = -32'sd430;
            12: expected_y = -32'sd118;
            13: expected_y = -32'sd692;
            14: expected_y = 32'sd9;
            15: expected_y = 32'sd597;
            default: expected_y = '0;
          endcase
        end
        34: begin
          case (row)
            0: expected_y = 32'sd537;
            1: expected_y = -32'sd609;
            2: expected_y = 32'sd525;
            3: expected_y = -32'sd14;
            4: expected_y = 32'sd520;
            5: expected_y = 32'sd235;
            6: expected_y = -32'sd344;
            7: expected_y = -32'sd745;
            8: expected_y = 32'sd75;
            9: expected_y = 32'sd313;
            10: expected_y = 32'sd112;
            11: expected_y = 32'sd1084;
            12: expected_y = 32'sd252;
            13: expected_y = 32'sd794;
            14: expected_y = -32'sd309;
            15: expected_y = 32'sd582;
            default: expected_y = '0;
          endcase
        end
        35: begin
          case (row)
            0: expected_y = 32'sd384;
            1: expected_y = -32'sd417;
            2: expected_y = 32'sd45;
            3: expected_y = -32'sd186;
            4: expected_y = -32'sd308;
            5: expected_y = -32'sd159;
            6: expected_y = 32'sd313;
            7: expected_y = 32'sd516;
            8: expected_y = 32'sd117;
            9: expected_y = -32'sd25;
            10: expected_y = -32'sd37;
            11: expected_y = 32'sd730;
            12: expected_y = -32'sd382;
            13: expected_y = 32'sd15;
            14: expected_y = 32'sd301;
            15: expected_y = 32'sd128;
            default: expected_y = '0;
          endcase
        end
        36: begin
          case (row)
            0: expected_y = 32'sd126;
            1: expected_y = -32'sd94;
            2: expected_y = 32'sd204;
            3: expected_y = -32'sd10;
            4: expected_y = -32'sd350;
            5: expected_y = -32'sd705;
            6: expected_y = -32'sd28;
            7: expected_y = -32'sd781;
            8: expected_y = 32'sd230;
            9: expected_y = 32'sd457;
            10: expected_y = -32'sd269;
            11: expected_y = -32'sd498;
            12: expected_y = 32'sd722;
            13: expected_y = -32'sd419;
            14: expected_y = -32'sd146;
            15: expected_y = 32'sd177;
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
    set_x(16, 73);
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
    set_x(42, 104);
    set_x(43, 0);
    set_x(44, 76);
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
    set_x(63, 98);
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
    set_x(0, 16);
    set_x(1, -75);
    set_x(2, -102);
    set_x(3, -93);
    set_x(4, 11);
    set_x(5, 20);
    set_x(6, 109);
    set_x(7, -27);
    set_x(8, -99);
    set_x(9, -56);
    set_x(10, -10);
    set_x(11, 122);
    set_x(12, -60);
    set_x(13, 123);
    set_x(14, 96);
    set_x(15, 54);
    set_x(16, 121);
    set_x(17, -97);
    set_x(18, 4);
    set_x(19, 127);
    set_x(20, -69);
    set_x(21, 26);
    set_x(22, -76);
    set_x(23, 59);
    set_x(24, -117);
    set_x(25, -98);
    set_x(26, 14);
    set_x(27, 96);
    set_x(28, 127);
    set_x(29, 112);
    set_x(30, 94);
    set_x(31, -33);
    set_x(32, 119);
    set_x(33, 15);
    set_x(34, -124);
    set_x(35, 93);
    set_x(36, -109);
    set_x(37, -95);
    set_x(38, 78);
    set_x(39, 16);
    set_x(40, -116);
    set_x(41, 12);
    set_x(42, 36);
    set_x(43, 16);
    set_x(44, -48);
    set_x(45, -78);
    set_x(46, -110);
    set_x(47, -127);
    set_x(48, -26);
    set_x(49, -110);
    set_x(50, 28);
    set_x(51, 3);
    set_x(52, 121);
    set_x(53, 24);
    set_x(54, -125);
    set_x(55, 81);
    set_x(56, 16);
    set_x(57, -104);
    set_x(58, -94);
    set_x(59, -125);
    set_x(60, -85);
    set_x(61, -114);
    set_x(62, -23);
    set_x(63, -56);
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
    set_x(0, -118);
    set_x(1, 118);
    set_x(2, -122);
    set_x(3, 1);
    set_x(4, -44);
    set_x(5, -28);
    set_x(6, 75);
    set_x(7, -89);
    set_x(8, 54);
    set_x(9, 103);
    set_x(10, 16);
    set_x(11, 75);
    set_x(12, -2);
    set_x(13, 4);
    set_x(14, 94);
    set_x(15, -4);
    set_x(16, 100);
    set_x(17, 0);
    set_x(18, 115);
    set_x(19, -91);
    set_x(20, -29);
    set_x(21, 57);
    set_x(22, -113);
    set_x(23, 39);
    set_x(24, 79);
    set_x(25, -51);
    set_x(26, -25);
    set_x(27, -63);
    set_x(28, -72);
    set_x(29, -119);
    set_x(30, 45);
    set_x(31, 46);
    set_x(32, 59);
    set_x(33, -62);
    set_x(34, -30);
    set_x(35, -16);
    set_x(36, -43);
    set_x(37, -70);
    set_x(38, 116);
    set_x(39, -61);
    set_x(40, 3);
    set_x(41, -119);
    set_x(42, 81);
    set_x(43, 30);
    set_x(44, 70);
    set_x(45, 99);
    set_x(46, 88);
    set_x(47, -20);
    set_x(48, -66);
    set_x(49, -11);
    set_x(50, -124);
    set_x(51, 28);
    set_x(52, 31);
    set_x(53, 100);
    set_x(54, 102);
    set_x(55, 101);
    set_x(56, 1);
    set_x(57, -68);
    set_x(58, 26);
    set_x(59, -109);
    set_x(60, -51);
    set_x(61, -81);
    set_x(62, 47);
    set_x(63, 84);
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
    set_x(0, -16);
    set_x(1, 37);
    set_x(2, 124);
    set_x(3, 105);
    set_x(4, -101);
    set_x(5, -76);
    set_x(6, -76);
    set_x(7, -93);
    set_x(8, 50);
    set_x(9, -128);
    set_x(10, 33);
    set_x(11, 97);
    set_x(12, -127);
    set_x(13, 31);
    set_x(14, 64);
    set_x(15, 118);
    set_x(16, 56);
    set_x(17, -20);
    set_x(18, -92);
    set_x(19, -91);
    set_x(20, 121);
    set_x(21, 79);
    set_x(22, -72);
    set_x(23, 80);
    set_x(24, 27);
    set_x(25, -127);
    set_x(26, -74);
    set_x(27, -128);
    set_x(28, 106);
    set_x(29, -6);
    set_x(30, 30);
    set_x(31, 89);
    set_x(32, -26);
    set_x(33, 12);
    set_x(34, 20);
    set_x(35, -125);
    set_x(36, 112);
    set_x(37, 99);
    set_x(38, 100);
    set_x(39, 36);
    set_x(40, 80);
    set_x(41, -45);
    set_x(42, -127);
    set_x(43, -100);
    set_x(44, -122);
    set_x(45, -43);
    set_x(46, 120);
    set_x(47, -116);
    set_x(48, 30);
    set_x(49, 73);
    set_x(50, -62);
    set_x(51, 119);
    set_x(52, -108);
    set_x(53, 112);
    set_x(54, 60);
    set_x(55, -26);
    set_x(56, 30);
    set_x(57, -107);
    set_x(58, -5);
    set_x(59, 63);
    set_x(60, -82);
    set_x(61, -19);
    set_x(62, 27);
    set_x(63, -74);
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
    set_x(0, -81);
    set_x(1, 30);
    set_x(2, -96);
    set_x(3, -10);
    set_x(4, -90);
    set_x(5, 97);
    set_x(6, 108);
    set_x(7, 60);
    set_x(8, -82);
    set_x(9, 93);
    set_x(10, -43);
    set_x(11, 2);
    set_x(12, 19);
    set_x(13, -125);
    set_x(14, -77);
    set_x(15, 113);
    set_x(16, -31);
    set_x(17, 117);
    set_x(18, 24);
    set_x(19, 45);
    set_x(20, 58);
    set_x(21, 55);
    set_x(22, -46);
    set_x(23, -27);
    set_x(24, -18);
    set_x(25, 19);
    set_x(26, -128);
    set_x(27, 50);
    set_x(28, 71);
    set_x(29, 88);
    set_x(30, 32);
    set_x(31, -29);
    set_x(32, -98);
    set_x(33, 33);
    set_x(34, 20);
    set_x(35, -107);
    set_x(36, 115);
    set_x(37, 19);
    set_x(38, 30);
    set_x(39, 106);
    set_x(40, -100);
    set_x(41, 28);
    set_x(42, 51);
    set_x(43, -67);
    set_x(44, -24);
    set_x(45, -87);
    set_x(46, -2);
    set_x(47, -77);
    set_x(48, -93);
    set_x(49, 96);
    set_x(50, 23);
    set_x(51, -80);
    set_x(52, -25);
    set_x(53, -21);
    set_x(54, -76);
    set_x(55, 63);
    set_x(56, 104);
    set_x(57, 41);
    set_x(58, -25);
    set_x(59, -114);
    set_x(60, -3);
    set_x(61, 43);
    set_x(62, -100);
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
    set_x(0, 39);
    set_x(1, -128);
    set_x(2, -56);
    set_x(3, -122);
    set_x(4, -6);
    set_x(5, 126);
    set_x(6, -122);
    set_x(7, -100);
    set_x(8, 14);
    set_x(9, -15);
    set_x(10, 116);
    set_x(11, 126);
    set_x(12, 114);
    set_x(13, -65);
    set_x(14, 72);
    set_x(15, -109);
    set_x(16, -39);
    set_x(17, 95);
    set_x(18, -91);
    set_x(19, -40);
    set_x(20, 28);
    set_x(21, -101);
    set_x(22, 38);
    set_x(23, 98);
    set_x(24, 3);
    set_x(25, -11);
    set_x(26, -13);
    set_x(27, -38);
    set_x(28, 39);
    set_x(29, -46);
    set_x(30, -118);
    set_x(31, -73);
    set_x(32, -104);
    set_x(33, 46);
    set_x(34, -14);
    set_x(35, 44);
    set_x(36, 62);
    set_x(37, -40);
    set_x(38, 79);
    set_x(39, 49);
    set_x(40, -101);
    set_x(41, -54);
    set_x(42, -43);
    set_x(43, 91);
    set_x(44, 65);
    set_x(45, -89);
    set_x(46, 59);
    set_x(47, 41);
    set_x(48, 22);
    set_x(49, 93);
    set_x(50, -26);
    set_x(51, -97);
    set_x(52, 81);
    set_x(53, -71);
    set_x(54, 125);
    set_x(55, -41);
    set_x(56, -84);
    set_x(57, -66);
    set_x(58, 14);
    set_x(59, -97);
    set_x(60, 44);
    set_x(61, -9);
    set_x(62, 102);
    set_x(63, 2);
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
    set_x(0, -113);
    set_x(1, 22);
    set_x(2, -54);
    set_x(3, -2);
    set_x(4, -56);
    set_x(5, -22);
    set_x(6, -73);
    set_x(7, 81);
    set_x(8, 71);
    set_x(9, -11);
    set_x(10, 104);
    set_x(11, -77);
    set_x(12, -111);
    set_x(13, 55);
    set_x(14, -13);
    set_x(15, 30);
    set_x(16, -91);
    set_x(17, -81);
    set_x(18, -16);
    set_x(19, 107);
    set_x(20, 57);
    set_x(21, -101);
    set_x(22, 35);
    set_x(23, -38);
    set_x(24, -58);
    set_x(25, 12);
    set_x(26, -117);
    set_x(27, 111);
    set_x(28, 110);
    set_x(29, 46);
    set_x(30, -17);
    set_x(31, 83);
    set_x(32, 55);
    set_x(33, 84);
    set_x(34, -67);
    set_x(35, -97);
    set_x(36, 53);
    set_x(37, 13);
    set_x(38, -100);
    set_x(39, -86);
    set_x(40, -83);
    set_x(41, 84);
    set_x(42, 106);
    set_x(43, -53);
    set_x(44, -39);
    set_x(45, -92);
    set_x(46, 79);
    set_x(47, 96);
    set_x(48, 110);
    set_x(49, -115);
    set_x(50, -37);
    set_x(51, -116);
    set_x(52, -59);
    set_x(53, 26);
    set_x(54, -28);
    set_x(55, -26);
    set_x(56, 54);
    set_x(57, -100);
    set_x(58, 39);
    set_x(59, -7);
    set_x(60, 61);
    set_x(61, 31);
    set_x(62, 70);
    set_x(63, 31);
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
    set_x(0, -43);
    set_x(1, 118);
    set_x(2, 92);
    set_x(3, -93);
    set_x(4, -77);
    set_x(5, -62);
    set_x(6, -20);
    set_x(7, 60);
    set_x(8, 83);
    set_x(9, 56);
    set_x(10, -7);
    set_x(11, 9);
    set_x(12, 66);
    set_x(13, 61);
    set_x(14, 45);
    set_x(15, 24);
    set_x(16, 114);
    set_x(17, 89);
    set_x(18, 69);
    set_x(19, 68);
    set_x(20, 126);
    set_x(21, 96);
    set_x(22, 20);
    set_x(23, -35);
    set_x(24, -31);
    set_x(25, -65);
    set_x(26, -121);
    set_x(27, 37);
    set_x(28, -1);
    set_x(29, -123);
    set_x(30, -4);
    set_x(31, 25);
    set_x(32, 71);
    set_x(33, -118);
    set_x(34, -19);
    set_x(35, -11);
    set_x(36, -48);
    set_x(37, -16);
    set_x(38, 127);
    set_x(39, -106);
    set_x(40, -93);
    set_x(41, -3);
    set_x(42, 16);
    set_x(43, -55);
    set_x(44, -50);
    set_x(45, 29);
    set_x(46, -16);
    set_x(47, 91);
    set_x(48, 119);
    set_x(49, 59);
    set_x(50, -21);
    set_x(51, 22);
    set_x(52, -88);
    set_x(53, 5);
    set_x(54, -84);
    set_x(55, -85);
    set_x(56, 58);
    set_x(57, 93);
    set_x(58, 116);
    set_x(59, 73);
    set_x(60, 81);
    set_x(61, 1);
    set_x(62, 45);
    set_x(63, 81);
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
    set_x(0, 73);
    set_x(1, -53);
    set_x(2, 40);
    set_x(3, 109);
    set_x(4, -31);
    set_x(5, 18);
    set_x(6, -109);
    set_x(7, -93);
    set_x(8, 105);
    set_x(9, -113);
    set_x(10, -122);
    set_x(11, -76);
    set_x(12, -115);
    set_x(13, 12);
    set_x(14, -57);
    set_x(15, -59);
    set_x(16, -30);
    set_x(17, 20);
    set_x(18, -88);
    set_x(19, 22);
    set_x(20, -11);
    set_x(21, -10);
    set_x(22, 122);
    set_x(23, -16);
    set_x(24, 53);
    set_x(25, -61);
    set_x(26, 39);
    set_x(27, -9);
    set_x(28, -19);
    set_x(29, 97);
    set_x(30, -73);
    set_x(31, 67);
    set_x(32, 113);
    set_x(33, 114);
    set_x(34, -49);
    set_x(35, 9);
    set_x(36, -57);
    set_x(37, -59);
    set_x(38, -40);
    set_x(39, -117);
    set_x(40, 5);
    set_x(41, 73);
    set_x(42, -125);
    set_x(43, -28);
    set_x(44, 48);
    set_x(45, -80);
    set_x(46, 93);
    set_x(47, -23);
    set_x(48, 48);
    set_x(49, 72);
    set_x(50, 21);
    set_x(51, -105);
    set_x(52, -44);
    set_x(53, 38);
    set_x(54, 107);
    set_x(55, 2);
    set_x(56, 85);
    set_x(57, -39);
    set_x(58, -58);
    set_x(59, 6);
    set_x(60, 60);
    set_x(61, 32);
    set_x(62, -87);
    set_x(63, -128);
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
    set_x(0, 95);
    set_x(1, 47);
    set_x(2, 59);
    set_x(3, 10);
    set_x(4, 31);
    set_x(5, -66);
    set_x(6, -25);
    set_x(7, 98);
    set_x(8, -25);
    set_x(9, -118);
    set_x(10, 95);
    set_x(11, 101);
    set_x(12, -71);
    set_x(13, -26);
    set_x(14, 117);
    set_x(15, 29);
    set_x(16, -95);
    set_x(17, -57);
    set_x(18, -58);
    set_x(19, 47);
    set_x(20, -43);
    set_x(21, -23);
    set_x(22, -80);
    set_x(23, 13);
    set_x(24, -88);
    set_x(25, 25);
    set_x(26, 87);
    set_x(27, 28);
    set_x(28, 73);
    set_x(29, -63);
    set_x(30, -53);
    set_x(31, 96);
    set_x(32, 41);
    set_x(33, -62);
    set_x(34, 91);
    set_x(35, -63);
    set_x(36, -93);
    set_x(37, 79);
    set_x(38, 97);
    set_x(39, 44);
    set_x(40, 56);
    set_x(41, 46);
    set_x(42, 47);
    set_x(43, -70);
    set_x(44, 116);
    set_x(45, -92);
    set_x(46, -27);
    set_x(47, 72);
    set_x(48, 3);
    set_x(49, 61);
    set_x(50, -41);
    set_x(51, -109);
    set_x(52, -41);
    set_x(53, 85);
    set_x(54, -65);
    set_x(55, -121);
    set_x(56, -116);
    set_x(57, 15);
    set_x(58, 121);
    set_x(59, 111);
    set_x(60, -84);
    set_x(61, -15);
    set_x(62, 52);
    set_x(63, 82);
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
    set_x(0, 39);
    set_x(1, -25);
    set_x(2, -75);
    set_x(3, 121);
    set_x(4, 54);
    set_x(5, -97);
    set_x(6, 122);
    set_x(7, -48);
    set_x(8, -75);
    set_x(9, 34);
    set_x(10, -37);
    set_x(11, 91);
    set_x(12, -109);
    set_x(13, 26);
    set_x(14, 77);
    set_x(15, -2);
    set_x(16, -63);
    set_x(17, 90);
    set_x(18, 71);
    set_x(19, -102);
    set_x(20, -55);
    set_x(21, -112);
    set_x(22, -119);
    set_x(23, -15);
    set_x(24, 18);
    set_x(25, -108);
    set_x(26, 49);
    set_x(27, -118);
    set_x(28, 120);
    set_x(29, 95);
    set_x(30, 13);
    set_x(31, -51);
    set_x(32, 80);
    set_x(33, 24);
    set_x(34, 53);
    set_x(35, 120);
    set_x(36, 85);
    set_x(37, -53);
    set_x(38, 126);
    set_x(39, -75);
    set_x(40, -39);
    set_x(41, -112);
    set_x(42, -113);
    set_x(43, -27);
    set_x(44, 88);
    set_x(45, -56);
    set_x(46, 43);
    set_x(47, 86);
    set_x(48, 88);
    set_x(49, -3);
    set_x(50, -29);
    set_x(51, -126);
    set_x(52, -93);
    set_x(53, 40);
    set_x(54, 27);
    set_x(55, 69);
    set_x(56, 103);
    set_x(57, -69);
    set_x(58, 15);
    set_x(59, -63);
    set_x(60, 35);
    set_x(61, -72);
    set_x(62, 93);
    set_x(63, -92);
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
    set_x(0, 11);
    set_x(1, 41);
    set_x(2, 61);
    set_x(3, -116);
    set_x(4, 109);
    set_x(5, 76);
    set_x(6, -7);
    set_x(7, -103);
    set_x(8, 59);
    set_x(9, -115);
    set_x(10, 84);
    set_x(11, 94);
    set_x(12, -69);
    set_x(13, -34);
    set_x(14, 95);
    set_x(15, -118);
    set_x(16, 110);
    set_x(17, 98);
    set_x(18, 70);
    set_x(19, 67);
    set_x(20, -52);
    set_x(21, -105);
    set_x(22, 39);
    set_x(23, -125);
    set_x(24, -128);
    set_x(25, -57);
    set_x(26, 40);
    set_x(27, -55);
    set_x(28, -58);
    set_x(29, -26);
    set_x(30, 59);
    set_x(31, -78);
    set_x(32, 72);
    set_x(33, 68);
    set_x(34, -104);
    set_x(35, 30);
    set_x(36, -14);
    set_x(37, 55);
    set_x(38, -50);
    set_x(39, -66);
    set_x(40, 114);
    set_x(41, 41);
    set_x(42, -124);
    set_x(43, -50);
    set_x(44, 4);
    set_x(45, 12);
    set_x(46, -116);
    set_x(47, 106);
    set_x(48, -43);
    set_x(49, 70);
    set_x(50, -25);
    set_x(51, 81);
    set_x(52, -105);
    set_x(53, 103);
    set_x(54, -68);
    set_x(55, 65);
    set_x(56, 26);
    set_x(57, -24);
    set_x(58, -74);
    set_x(59, 120);
    set_x(60, 55);
    set_x(61, 32);
    set_x(62, 10);
    set_x(63, -128);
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
    set_x(0, 65);
    set_x(1, -43);
    set_x(2, 81);
    set_x(3, -31);
    set_x(4, 121);
    set_x(5, -93);
    set_x(6, -92);
    set_x(7, -74);
    set_x(8, -69);
    set_x(9, 7);
    set_x(10, -87);
    set_x(11, -51);
    set_x(12, 125);
    set_x(13, -78);
    set_x(14, 86);
    set_x(15, -118);
    set_x(16, -111);
    set_x(17, -121);
    set_x(18, -41);
    set_x(19, -110);
    set_x(20, 100);
    set_x(21, -87);
    set_x(22, 57);
    set_x(23, -80);
    set_x(24, -16);
    set_x(25, -52);
    set_x(26, 114);
    set_x(27, -116);
    set_x(28, 112);
    set_x(29, 7);
    set_x(30, -48);
    set_x(31, 0);
    set_x(32, 18);
    set_x(33, 82);
    set_x(34, 117);
    set_x(35, 39);
    set_x(36, -4);
    set_x(37, -47);
    set_x(38, -55);
    set_x(39, 59);
    set_x(40, -69);
    set_x(41, -121);
    set_x(42, -118);
    set_x(43, 104);
    set_x(44, -101);
    set_x(45, 11);
    set_x(46, -18);
    set_x(47, -6);
    set_x(48, -66);
    set_x(49, 100);
    set_x(50, 73);
    set_x(51, 42);
    set_x(52, 67);
    set_x(53, 104);
    set_x(54, 82);
    set_x(55, 6);
    set_x(56, -17);
    set_x(57, 113);
    set_x(58, -66);
    set_x(59, -10);
    set_x(60, -5);
    set_x(61, 40);
    set_x(62, 39);
    set_x(63, 14);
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
    set_x(1, 59);
    set_x(2, -23);
    set_x(3, -27);
    set_x(4, -76);
    set_x(5, -115);
    set_x(6, -98);
    set_x(7, -116);
    set_x(8, -64);
    set_x(9, -14);
    set_x(10, 111);
    set_x(11, -62);
    set_x(12, -45);
    set_x(13, -109);
    set_x(14, -48);
    set_x(15, 79);
    set_x(16, 126);
    set_x(17, 39);
    set_x(18, 10);
    set_x(19, -71);
    set_x(20, 84);
    set_x(21, -19);
    set_x(22, -85);
    set_x(23, -29);
    set_x(24, -2);
    set_x(25, -41);
    set_x(26, 2);
    set_x(27, 5);
    set_x(28, 95);
    set_x(29, -109);
    set_x(30, 75);
    set_x(31, 32);
    set_x(32, -109);
    set_x(33, -100);
    set_x(34, -16);
    set_x(35, -29);
    set_x(36, -86);
    set_x(37, -39);
    set_x(38, 112);
    set_x(39, 91);
    set_x(40, -17);
    set_x(41, 107);
    set_x(42, 55);
    set_x(43, 117);
    set_x(44, -80);
    set_x(45, -106);
    set_x(46, 75);
    set_x(47, 118);
    set_x(48, -97);
    set_x(49, 94);
    set_x(50, 80);
    set_x(51, 16);
    set_x(52, -79);
    set_x(53, -55);
    set_x(54, 61);
    set_x(55, 63);
    set_x(56, 66);
    set_x(57, -52);
    set_x(58, -100);
    set_x(59, 125);
    set_x(60, -70);
    set_x(61, -7);
    set_x(62, -36);
    set_x(63, 89);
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
    set_x(0, -66);
    set_x(1, -19);
    set_x(2, -39);
    set_x(3, -17);
    set_x(4, 43);
    set_x(5, 99);
    set_x(6, -102);
    set_x(7, -93);
    set_x(8, -82);
    set_x(9, 78);
    set_x(10, 125);
    set_x(11, -68);
    set_x(12, 83);
    set_x(13, -6);
    set_x(14, 32);
    set_x(15, 44);
    set_x(16, 48);
    set_x(17, 71);
    set_x(18, 127);
    set_x(19, 71);
    set_x(20, -61);
    set_x(21, -103);
    set_x(22, -45);
    set_x(23, 44);
    set_x(24, -55);
    set_x(25, -42);
    set_x(26, 126);
    set_x(27, -24);
    set_x(28, -86);
    set_x(29, -50);
    set_x(30, -34);
    set_x(31, 57);
    set_x(32, 28);
    set_x(33, -70);
    set_x(34, 88);
    set_x(35, 41);
    set_x(36, 84);
    set_x(37, 67);
    set_x(38, 74);
    set_x(39, -22);
    set_x(40, 94);
    set_x(41, -105);
    set_x(42, 88);
    set_x(43, 20);
    set_x(44, 93);
    set_x(45, -95);
    set_x(46, 106);
    set_x(47, 95);
    set_x(48, -128);
    set_x(49, -8);
    set_x(50, -67);
    set_x(51, -78);
    set_x(52, 120);
    set_x(53, -15);
    set_x(54, -85);
    set_x(55, 118);
    set_x(56, -100);
    set_x(57, -125);
    set_x(58, -15);
    set_x(59, -120);
    set_x(60, -79);
    set_x(61, 9);
    set_x(62, 37);
    set_x(63, 102);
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
    set_x(0, 87);
    set_x(1, 29);
    set_x(2, 111);
    set_x(3, -75);
    set_x(4, -15);
    set_x(5, -60);
    set_x(6, 28);
    set_x(7, -126);
    set_x(8, 24);
    set_x(9, 103);
    set_x(10, -85);
    set_x(11, 107);
    set_x(12, -78);
    set_x(13, 13);
    set_x(14, 7);
    set_x(15, 20);
    set_x(16, 62);
    set_x(17, 93);
    set_x(18, -77);
    set_x(19, -14);
    set_x(20, 86);
    set_x(21, -27);
    set_x(22, 102);
    set_x(23, -88);
    set_x(24, -51);
    set_x(25, -16);
    set_x(26, -32);
    set_x(27, -9);
    set_x(28, 112);
    set_x(29, -21);
    set_x(30, -112);
    set_x(31, 10);
    set_x(32, -88);
    set_x(33, 85);
    set_x(34, -46);
    set_x(35, -80);
    set_x(36, -15);
    set_x(37, -85);
    set_x(38, -125);
    set_x(39, 21);
    set_x(40, 74);
    set_x(41, -25);
    set_x(42, 9);
    set_x(43, -100);
    set_x(44, -121);
    set_x(45, 29);
    set_x(46, 40);
    set_x(47, -100);
    set_x(48, -11);
    set_x(49, -19);
    set_x(50, 5);
    set_x(51, -26);
    set_x(52, -61);
    set_x(53, 117);
    set_x(54, -114);
    set_x(55, 48);
    set_x(56, 55);
    set_x(57, -98);
    set_x(58, 68);
    set_x(59, -33);
    set_x(60, 97);
    set_x(61, -35);
    set_x(62, 6);
    set_x(63, 6);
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
    set_x(0, -67);
    set_x(1, 20);
    set_x(2, -61);
    set_x(3, 57);
    set_x(4, 32);
    set_x(5, 75);
    set_x(6, 63);
    set_x(7, 41);
    set_x(8, 84);
    set_x(9, -67);
    set_x(10, 100);
    set_x(11, 72);
    set_x(12, 11);
    set_x(13, -110);
    set_x(14, 46);
    set_x(15, -101);
    set_x(16, -75);
    set_x(17, 66);
    set_x(18, -85);
    set_x(19, -42);
    set_x(20, 99);
    set_x(21, -109);
    set_x(22, 68);
    set_x(23, -49);
    set_x(24, 29);
    set_x(25, 86);
    set_x(26, -13);
    set_x(27, -1);
    set_x(28, -85);
    set_x(29, -56);
    set_x(30, 18);
    set_x(31, -91);
    set_x(32, -7);
    set_x(33, 9);
    set_x(34, 35);
    set_x(35, -128);
    set_x(36, 19);
    set_x(37, -77);
    set_x(38, -86);
    set_x(39, -18);
    set_x(40, -113);
    set_x(41, -102);
    set_x(42, 85);
    set_x(43, -18);
    set_x(44, 4);
    set_x(45, 89);
    set_x(46, 116);
    set_x(47, 123);
    set_x(48, 47);
    set_x(49, 54);
    set_x(50, -43);
    set_x(51, 107);
    set_x(52, 77);
    set_x(53, 61);
    set_x(54, -42);
    set_x(55, 52);
    set_x(56, 117);
    set_x(57, -28);
    set_x(58, 17);
    set_x(59, 48);
    set_x(60, 1);
    set_x(61, -8);
    set_x(62, 56);
    set_x(63, -91);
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
    set_x(0, -117);
    set_x(1, -121);
    set_x(2, -49);
    set_x(3, -79);
    set_x(4, 43);
    set_x(5, 109);
    set_x(6, -18);
    set_x(7, 112);
    set_x(8, 104);
    set_x(9, 65);
    set_x(10, 11);
    set_x(11, -69);
    set_x(12, 67);
    set_x(13, 53);
    set_x(14, -10);
    set_x(15, -74);
    set_x(16, 97);
    set_x(17, 112);
    set_x(18, 19);
    set_x(19, -21);
    set_x(20, -53);
    set_x(21, 114);
    set_x(22, 14);
    set_x(23, -31);
    set_x(24, -22);
    set_x(25, -32);
    set_x(26, -53);
    set_x(27, -76);
    set_x(28, 89);
    set_x(29, -125);
    set_x(30, 60);
    set_x(31, 112);
    set_x(32, 36);
    set_x(33, 70);
    set_x(34, 37);
    set_x(35, 4);
    set_x(36, 16);
    set_x(37, -21);
    set_x(38, 91);
    set_x(39, 115);
    set_x(40, 3);
    set_x(41, 57);
    set_x(42, -101);
    set_x(43, 2);
    set_x(44, -76);
    set_x(45, 19);
    set_x(46, -10);
    set_x(47, -94);
    set_x(48, 14);
    set_x(49, -62);
    set_x(50, -67);
    set_x(51, 6);
    set_x(52, 121);
    set_x(53, -20);
    set_x(54, -79);
    set_x(55, 8);
    set_x(56, -91);
    set_x(57, 79);
    set_x(58, -83);
    set_x(59, 89);
    set_x(60, 115);
    set_x(61, -116);
    set_x(62, -52);
    set_x(63, 42);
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
    set_x(0, 27);
    set_x(1, 3);
    set_x(2, 126);
    set_x(3, -48);
    set_x(4, -82);
    set_x(5, -88);
    set_x(6, -121);
    set_x(7, -36);
    set_x(8, 52);
    set_x(9, -70);
    set_x(10, 58);
    set_x(11, 49);
    set_x(12, -21);
    set_x(13, -111);
    set_x(14, -128);
    set_x(15, -74);
    set_x(16, -72);
    set_x(17, -32);
    set_x(18, 75);
    set_x(19, -94);
    set_x(20, 71);
    set_x(21, 97);
    set_x(22, -33);
    set_x(23, 68);
    set_x(24, 72);
    set_x(25, 36);
    set_x(26, 40);
    set_x(27, 70);
    set_x(28, -60);
    set_x(29, -79);
    set_x(30, 107);
    set_x(31, 13);
    set_x(32, -59);
    set_x(33, -52);
    set_x(34, 53);
    set_x(35, 1);
    set_x(36, 91);
    set_x(37, 60);
    set_x(38, -5);
    set_x(39, -6);
    set_x(40, 66);
    set_x(41, 37);
    set_x(42, -1);
    set_x(43, -88);
    set_x(44, -48);
    set_x(45, -53);
    set_x(46, -50);
    set_x(47, -27);
    set_x(48, 110);
    set_x(49, 15);
    set_x(50, -91);
    set_x(51, 91);
    set_x(52, 102);
    set_x(53, -55);
    set_x(54, -87);
    set_x(55, 47);
    set_x(56, -18);
    set_x(57, -123);
    set_x(58, -29);
    set_x(59, 66);
    set_x(60, -14);
    set_x(61, -71);
    set_x(62, -77);
    set_x(63, 40);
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
    set_x(0, 83);
    set_x(1, 76);
    set_x(2, -126);
    set_x(3, 51);
    set_x(4, -123);
    set_x(5, 26);
    set_x(6, -76);
    set_x(7, 100);
    set_x(8, -2);
    set_x(9, -52);
    set_x(10, 109);
    set_x(11, -128);
    set_x(12, -1);
    set_x(13, -28);
    set_x(14, 18);
    set_x(15, -103);
    set_x(16, -40);
    set_x(17, -113);
    set_x(18, 15);
    set_x(19, 45);
    set_x(20, 50);
    set_x(21, -45);
    set_x(22, -75);
    set_x(23, 101);
    set_x(24, 113);
    set_x(25, -23);
    set_x(26, -49);
    set_x(27, 76);
    set_x(28, 27);
    set_x(29, -94);
    set_x(30, 3);
    set_x(31, 113);
    set_x(32, 119);
    set_x(33, -97);
    set_x(34, 98);
    set_x(35, -118);
    set_x(36, -4);
    set_x(37, -20);
    set_x(38, 37);
    set_x(39, 12);
    set_x(40, 86);
    set_x(41, 94);
    set_x(42, -126);
    set_x(43, -56);
    set_x(44, -36);
    set_x(45, -76);
    set_x(46, -113);
    set_x(47, -92);
    set_x(48, 93);
    set_x(49, 116);
    set_x(50, -84);
    set_x(51, -61);
    set_x(52, 119);
    set_x(53, -92);
    set_x(54, -6);
    set_x(55, -88);
    set_x(56, 97);
    set_x(57, -82);
    set_x(58, -50);
    set_x(59, 23);
    set_x(60, -37);
    set_x(61, 66);
    set_x(62, 127);
    set_x(63, 1);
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
    set_x(0, -55);
    set_x(1, -63);
    set_x(2, 88);
    set_x(3, -106);
    set_x(4, 63);
    set_x(5, -122);
    set_x(6, 101);
    set_x(7, 28);
    set_x(8, 70);
    set_x(9, -96);
    set_x(10, 45);
    set_x(11, 18);
    set_x(12, 97);
    set_x(13, -116);
    set_x(14, 29);
    set_x(15, 54);
    set_x(16, -40);
    set_x(17, 8);
    set_x(18, 81);
    set_x(19, -58);
    set_x(20, -125);
    set_x(21, 40);
    set_x(22, 68);
    set_x(23, -78);
    set_x(24, -78);
    set_x(25, 81);
    set_x(26, -86);
    set_x(27, 110);
    set_x(28, -28);
    set_x(29, 53);
    set_x(30, 37);
    set_x(31, -50);
    set_x(32, 100);
    set_x(33, -88);
    set_x(34, -99);
    set_x(35, -38);
    set_x(36, -62);
    set_x(37, -65);
    set_x(38, -110);
    set_x(39, -71);
    set_x(40, -104);
    set_x(41, -21);
    set_x(42, 37);
    set_x(43, -116);
    set_x(44, -44);
    set_x(45, -103);
    set_x(46, -77);
    set_x(47, -72);
    set_x(48, 52);
    set_x(49, 96);
    set_x(50, 15);
    set_x(51, 108);
    set_x(52, 111);
    set_x(53, -30);
    set_x(54, 96);
    set_x(55, -66);
    set_x(56, 84);
    set_x(57, 127);
    set_x(58, -20);
    set_x(59, -6);
    set_x(60, 72);
    set_x(61, 59);
    set_x(62, 22);
    set_x(63, 88);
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
    set_x(0, 71);
    set_x(1, -45);
    set_x(2, -119);
    set_x(3, 6);
    set_x(4, 121);
    set_x(5, -41);
    set_x(6, 54);
    set_x(7, -59);
    set_x(8, 77);
    set_x(9, -37);
    set_x(10, 21);
    set_x(11, -61);
    set_x(12, 12);
    set_x(13, -112);
    set_x(14, 22);
    set_x(15, 122);
    set_x(16, 117);
    set_x(17, 28);
    set_x(18, 23);
    set_x(19, 27);
    set_x(20, -46);
    set_x(21, -99);
    set_x(22, -107);
    set_x(23, 21);
    set_x(24, 3);
    set_x(25, -4);
    set_x(26, -81);
    set_x(27, 25);
    set_x(28, -54);
    set_x(29, -100);
    set_x(30, 39);
    set_x(31, -114);
    set_x(32, 60);
    set_x(33, 37);
    set_x(34, 70);
    set_x(35, -77);
    set_x(36, -124);
    set_x(37, 100);
    set_x(38, 104);
    set_x(39, -15);
    set_x(40, -72);
    set_x(41, -52);
    set_x(42, 18);
    set_x(43, -101);
    set_x(44, 21);
    set_x(45, 111);
    set_x(46, -102);
    set_x(47, -48);
    set_x(48, -49);
    set_x(49, -5);
    set_x(50, -44);
    set_x(51, -35);
    set_x(52, -10);
    set_x(53, -12);
    set_x(54, -7);
    set_x(55, 22);
    set_x(56, -88);
    set_x(57, -59);
    set_x(58, -116);
    set_x(59, -23);
    set_x(60, 111);
    set_x(61, -61);
    set_x(62, -50);
    set_x(63, 125);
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
    set_x(0, -93);
    set_x(1, 48);
    set_x(2, 28);
    set_x(3, -63);
    set_x(4, -106);
    set_x(5, -57);
    set_x(6, 45);
    set_x(7, 1);
    set_x(8, -98);
    set_x(9, 42);
    set_x(10, -101);
    set_x(11, 106);
    set_x(12, 101);
    set_x(13, 98);
    set_x(14, -68);
    set_x(15, -77);
    set_x(16, -72);
    set_x(17, -74);
    set_x(18, 44);
    set_x(19, -72);
    set_x(20, 120);
    set_x(21, -80);
    set_x(22, -55);
    set_x(23, 117);
    set_x(24, 118);
    set_x(25, -24);
    set_x(26, 20);
    set_x(27, -99);
    set_x(28, -68);
    set_x(29, -21);
    set_x(30, -81);
    set_x(31, 85);
    set_x(32, 39);
    set_x(33, 95);
    set_x(34, -25);
    set_x(35, -61);
    set_x(36, -112);
    set_x(37, 79);
    set_x(38, 43);
    set_x(39, 8);
    set_x(40, -50);
    set_x(41, 123);
    set_x(42, -114);
    set_x(43, 19);
    set_x(44, -10);
    set_x(45, 33);
    set_x(46, -124);
    set_x(47, 40);
    set_x(48, -69);
    set_x(49, 29);
    set_x(50, -49);
    set_x(51, 107);
    set_x(52, 93);
    set_x(53, -62);
    set_x(54, 124);
    set_x(55, -47);
    set_x(56, -58);
    set_x(57, -97);
    set_x(58, -86);
    set_x(59, -41);
    set_x(60, -21);
    set_x(61, 24);
    set_x(62, 100);
    set_x(63, 76);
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
    set_x(0, 115);
    set_x(1, 106);
    set_x(2, -91);
    set_x(3, 101);
    set_x(4, 127);
    set_x(5, -72);
    set_x(6, 70);
    set_x(7, 19);
    set_x(8, -86);
    set_x(9, -12);
    set_x(10, 63);
    set_x(11, 26);
    set_x(12, 91);
    set_x(13, 8);
    set_x(14, -28);
    set_x(15, -66);
    set_x(16, 104);
    set_x(17, -15);
    set_x(18, 127);
    set_x(19, 65);
    set_x(20, 12);
    set_x(21, -80);
    set_x(22, 61);
    set_x(23, -46);
    set_x(24, -66);
    set_x(25, -11);
    set_x(26, 25);
    set_x(27, -58);
    set_x(28, -85);
    set_x(29, -76);
    set_x(30, 17);
    set_x(31, 66);
    set_x(32, 9);
    set_x(33, -126);
    set_x(34, -120);
    set_x(35, 47);
    set_x(36, -3);
    set_x(37, -101);
    set_x(38, 55);
    set_x(39, 84);
    set_x(40, -7);
    set_x(41, 56);
    set_x(42, -22);
    set_x(43, -106);
    set_x(44, -52);
    set_x(45, -71);
    set_x(46, 36);
    set_x(47, 25);
    set_x(48, -93);
    set_x(49, -45);
    set_x(50, -95);
    set_x(51, 116);
    set_x(52, 40);
    set_x(53, 22);
    set_x(54, 15);
    set_x(55, -95);
    set_x(56, 39);
    set_x(57, -78);
    set_x(58, -116);
    set_x(59, -96);
    set_x(60, 39);
    set_x(61, 51);
    set_x(62, -12);
    set_x(63, -97);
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
    set_x(0, -60);
    set_x(1, -85);
    set_x(2, 22);
    set_x(3, 27);
    set_x(4, 39);
    set_x(5, -61);
    set_x(6, 19);
    set_x(7, 29);
    set_x(8, -21);
    set_x(9, 57);
    set_x(10, -105);
    set_x(11, 65);
    set_x(12, -31);
    set_x(13, -114);
    set_x(14, -37);
    set_x(15, -40);
    set_x(16, -96);
    set_x(17, -55);
    set_x(18, 40);
    set_x(19, 91);
    set_x(20, 27);
    set_x(21, 42);
    set_x(22, 36);
    set_x(23, 8);
    set_x(24, 48);
    set_x(25, 87);
    set_x(26, -88);
    set_x(27, 108);
    set_x(28, 42);
    set_x(29, -101);
    set_x(30, -17);
    set_x(31, -52);
    set_x(32, -97);
    set_x(33, -82);
    set_x(34, -81);
    set_x(35, 23);
    set_x(36, 104);
    set_x(37, 70);
    set_x(38, -27);
    set_x(39, 78);
    set_x(40, 95);
    set_x(41, -69);
    set_x(42, -5);
    set_x(43, 68);
    set_x(44, -69);
    set_x(45, -26);
    set_x(46, -46);
    set_x(47, 96);
    set_x(48, -108);
    set_x(49, 46);
    set_x(50, -37);
    set_x(51, 23);
    set_x(52, -10);
    set_x(53, 89);
    set_x(54, -83);
    set_x(55, 104);
    set_x(56, -103);
    set_x(57, -22);
    set_x(58, 88);
    set_x(59, 18);
    set_x(60, -45);
    set_x(61, 107);
    set_x(62, 126);
    set_x(63, -12);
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
    set_x(0, -23);
    set_x(1, -47);
    set_x(2, -36);
    set_x(3, -122);
    set_x(4, 31);
    set_x(5, 17);
    set_x(6, -10);
    set_x(7, -83);
    set_x(8, -100);
    set_x(9, 93);
    set_x(10, -64);
    set_x(11, -77);
    set_x(12, 5);
    set_x(13, -102);
    set_x(14, -108);
    set_x(15, 45);
    set_x(16, 23);
    set_x(17, -83);
    set_x(18, 13);
    set_x(19, -125);
    set_x(20, -9);
    set_x(21, 72);
    set_x(22, 118);
    set_x(23, -79);
    set_x(24, 86);
    set_x(25, -84);
    set_x(26, 68);
    set_x(27, 24);
    set_x(28, 69);
    set_x(29, 17);
    set_x(30, -99);
    set_x(31, 124);
    set_x(32, -73);
    set_x(33, 22);
    set_x(34, -117);
    set_x(35, -117);
    set_x(36, 111);
    set_x(37, -47);
    set_x(38, 106);
    set_x(39, -117);
    set_x(40, -49);
    set_x(41, 51);
    set_x(42, -5);
    set_x(43, 61);
    set_x(44, -116);
    set_x(45, -31);
    set_x(46, -58);
    set_x(47, 50);
    set_x(48, -37);
    set_x(49, -9);
    set_x(50, -5);
    set_x(51, 35);
    set_x(52, 36);
    set_x(53, 40);
    set_x(54, 43);
    set_x(55, 31);
    set_x(56, 118);
    set_x(57, 49);
    set_x(58, 54);
    set_x(59, 70);
    set_x(60, -100);
    set_x(61, 30);
    set_x(62, 12);
    set_x(63, 44);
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
    set_x(0, 126);
    set_x(1, -23);
    set_x(2, -56);
    set_x(3, 91);
    set_x(4, -49);
    set_x(5, -82);
    set_x(6, -8);
    set_x(7, 48);
    set_x(8, -53);
    set_x(9, -34);
    set_x(10, -106);
    set_x(11, 91);
    set_x(12, -43);
    set_x(13, 109);
    set_x(14, -46);
    set_x(15, 99);
    set_x(16, -100);
    set_x(17, -27);
    set_x(18, -85);
    set_x(19, -39);
    set_x(20, -54);
    set_x(21, 10);
    set_x(22, 113);
    set_x(23, -40);
    set_x(24, -26);
    set_x(25, -26);
    set_x(26, 81);
    set_x(27, -41);
    set_x(28, -55);
    set_x(29, 37);
    set_x(30, 72);
    set_x(31, 57);
    set_x(32, -122);
    set_x(33, 49);
    set_x(34, -25);
    set_x(35, -124);
    set_x(36, -99);
    set_x(37, 96);
    set_x(38, 103);
    set_x(39, 68);
    set_x(40, 88);
    set_x(41, 42);
    set_x(42, 118);
    set_x(43, -20);
    set_x(44, -63);
    set_x(45, 106);
    set_x(46, 98);
    set_x(47, 1);
    set_x(48, -93);
    set_x(49, -108);
    set_x(50, -28);
    set_x(51, -82);
    set_x(52, 107);
    set_x(53, 30);
    set_x(54, -85);
    set_x(55, 8);
    set_x(56, -20);
    set_x(57, -5);
    set_x(58, -121);
    set_x(59, 103);
    set_x(60, -121);
    set_x(61, 108);
    set_x(62, 11);
    set_x(63, 65);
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
    set_x(0, -12);
    set_x(1, -45);
    set_x(2, -103);
    set_x(3, -101);
    set_x(4, -41);
    set_x(5, 26);
    set_x(6, -85);
    set_x(7, 87);
    set_x(8, -7);
    set_x(9, -28);
    set_x(10, -14);
    set_x(11, -5);
    set_x(12, 31);
    set_x(13, -64);
    set_x(14, 79);
    set_x(15, 81);
    set_x(16, 77);
    set_x(17, -115);
    set_x(18, 15);
    set_x(19, -43);
    set_x(20, -56);
    set_x(21, 39);
    set_x(22, -122);
    set_x(23, -88);
    set_x(24, -118);
    set_x(25, -68);
    set_x(26, 12);
    set_x(27, 6);
    set_x(28, 111);
    set_x(29, 107);
    set_x(30, -107);
    set_x(31, 41);
    set_x(32, -106);
    set_x(33, -91);
    set_x(34, 25);
    set_x(35, -105);
    set_x(36, 87);
    set_x(37, 27);
    set_x(38, 87);
    set_x(39, -48);
    set_x(40, -112);
    set_x(41, 125);
    set_x(42, -55);
    set_x(43, -30);
    set_x(44, 90);
    set_x(45, 11);
    set_x(46, 78);
    set_x(47, -78);
    set_x(48, 14);
    set_x(49, -34);
    set_x(50, 62);
    set_x(51, 71);
    set_x(52, 85);
    set_x(53, -88);
    set_x(54, 58);
    set_x(55, 43);
    set_x(56, 67);
    set_x(57, 119);
    set_x(58, 127);
    set_x(59, 28);
    set_x(60, -100);
    set_x(61, 70);
    set_x(62, -18);
    set_x(63, 53);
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
    set_x(0, -78);
    set_x(1, -43);
    set_x(2, 60);
    set_x(3, -72);
    set_x(4, -26);
    set_x(5, -119);
    set_x(6, 55);
    set_x(7, 48);
    set_x(8, 88);
    set_x(9, -100);
    set_x(10, -28);
    set_x(11, -84);
    set_x(12, 26);
    set_x(13, -11);
    set_x(14, 45);
    set_x(15, 118);
    set_x(16, 104);
    set_x(17, 124);
    set_x(18, 8);
    set_x(19, -121);
    set_x(20, -60);
    set_x(21, 111);
    set_x(22, 60);
    set_x(23, 67);
    set_x(24, -49);
    set_x(25, -78);
    set_x(26, 2);
    set_x(27, -63);
    set_x(28, -10);
    set_x(29, 127);
    set_x(30, 60);
    set_x(31, 4);
    set_x(32, -72);
    set_x(33, -54);
    set_x(34, -119);
    set_x(35, 17);
    set_x(36, -34);
    set_x(37, -49);
    set_x(38, 20);
    set_x(39, 127);
    set_x(40, -84);
    set_x(41, -59);
    set_x(42, -98);
    set_x(43, -80);
    set_x(44, 59);
    set_x(45, -9);
    set_x(46, -43);
    set_x(47, 48);
    set_x(48, 118);
    set_x(49, -104);
    set_x(50, -123);
    set_x(51, 22);
    set_x(52, -95);
    set_x(53, -25);
    set_x(54, -93);
    set_x(55, -39);
    set_x(56, -73);
    set_x(57, -39);
    set_x(58, 7);
    set_x(59, -18);
    set_x(60, -91);
    set_x(61, 16);
    set_x(62, -106);
    set_x(63, -69);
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
    set_x(1, 126);
    set_x(2, -94);
    set_x(3, 93);
    set_x(4, 22);
    set_x(5, 72);
    set_x(6, -95);
    set_x(7, 57);
    set_x(8, 48);
    set_x(9, -69);
    set_x(10, -44);
    set_x(11, 71);
    set_x(12, 61);
    set_x(13, -72);
    set_x(14, -125);
    set_x(15, -98);
    set_x(16, 37);
    set_x(17, 32);
    set_x(18, 34);
    set_x(19, 1);
    set_x(20, -93);
    set_x(21, 2);
    set_x(22, -60);
    set_x(23, 117);
    set_x(24, -100);
    set_x(25, 117);
    set_x(26, 52);
    set_x(27, 63);
    set_x(28, 80);
    set_x(29, -55);
    set_x(30, 105);
    set_x(31, -107);
    set_x(32, -113);
    set_x(33, 17);
    set_x(34, -4);
    set_x(35, 78);
    set_x(36, 23);
    set_x(37, -65);
    set_x(38, 79);
    set_x(39, 34);
    set_x(40, -91);
    set_x(41, 7);
    set_x(42, -45);
    set_x(43, 49);
    set_x(44, 26);
    set_x(45, -66);
    set_x(46, 26);
    set_x(47, -7);
    set_x(48, 31);
    set_x(49, 98);
    set_x(50, 97);
    set_x(51, -128);
    set_x(52, 53);
    set_x(53, -34);
    set_x(54, -90);
    set_x(55, 56);
    set_x(56, -2);
    set_x(57, -89);
    set_x(58, -15);
    set_x(59, -9);
    set_x(60, 124);
    set_x(61, 106);
    set_x(62, -51);
    set_x(63, 8);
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
    set_x(0, -92);
    set_x(1, -52);
    set_x(2, 49);
    set_x(3, 68);
    set_x(4, 42);
    set_x(5, -87);
    set_x(6, -75);
    set_x(7, -93);
    set_x(8, -86);
    set_x(9, 100);
    set_x(10, -79);
    set_x(11, -118);
    set_x(12, 48);
    set_x(13, -97);
    set_x(14, 79);
    set_x(15, 126);
    set_x(16, 81);
    set_x(17, -79);
    set_x(18, -117);
    set_x(19, 115);
    set_x(20, -95);
    set_x(21, -117);
    set_x(22, -43);
    set_x(23, -23);
    set_x(24, -22);
    set_x(25, -19);
    set_x(26, -127);
    set_x(27, -43);
    set_x(28, -97);
    set_x(29, -20);
    set_x(30, 88);
    set_x(31, 99);
    set_x(32, 55);
    set_x(33, 46);
    set_x(34, -109);
    set_x(35, 1);
    set_x(36, -37);
    set_x(37, 31);
    set_x(38, -104);
    set_x(39, -47);
    set_x(40, 113);
    set_x(41, 47);
    set_x(42, 43);
    set_x(43, 63);
    set_x(44, 64);
    set_x(45, -84);
    set_x(46, -115);
    set_x(47, 72);
    set_x(48, -123);
    set_x(49, -57);
    set_x(50, -81);
    set_x(51, 49);
    set_x(52, 18);
    set_x(53, 56);
    set_x(54, 98);
    set_x(55, 38);
    set_x(56, -30);
    set_x(57, -127);
    set_x(58, 114);
    set_x(59, 119);
    set_x(60, -73);
    set_x(61, 123);
    set_x(62, 116);
    set_x(63, -87);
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
    set_x(0, -53);
    set_x(1, 14);
    set_x(2, 40);
    set_x(3, -17);
    set_x(4, 124);
    set_x(5, 80);
    set_x(6, 57);
    set_x(7, -66);
    set_x(8, -74);
    set_x(9, 121);
    set_x(10, 21);
    set_x(11, 55);
    set_x(12, 75);
    set_x(13, 88);
    set_x(14, 10);
    set_x(15, 122);
    set_x(16, 69);
    set_x(17, -67);
    set_x(18, -18);
    set_x(19, -11);
    set_x(20, 4);
    set_x(21, 37);
    set_x(22, 32);
    set_x(23, -110);
    set_x(24, 7);
    set_x(25, 121);
    set_x(26, 66);
    set_x(27, -119);
    set_x(28, 62);
    set_x(29, -110);
    set_x(30, 119);
    set_x(31, -65);
    set_x(32, 111);
    set_x(33, 41);
    set_x(34, 35);
    set_x(35, -17);
    set_x(36, 22);
    set_x(37, 62);
    set_x(38, 122);
    set_x(39, -23);
    set_x(40, -22);
    set_x(41, 68);
    set_x(42, 122);
    set_x(43, 1);
    set_x(44, -96);
    set_x(45, -56);
    set_x(46, -1);
    set_x(47, 9);
    set_x(48, -26);
    set_x(49, -76);
    set_x(50, 91);
    set_x(51, -117);
    set_x(52, -70);
    set_x(53, 86);
    set_x(54, 86);
    set_x(55, -108);
    set_x(56, -86);
    set_x(57, 62);
    set_x(58, 4);
    set_x(59, -64);
    set_x(60, 41);
    set_x(61, -79);
    set_x(62, 118);
    set_x(63, -71);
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
    set_x(0, 5);
    set_x(1, 111);
    set_x(2, 6);
    set_x(3, 8);
    set_x(4, 127);
    set_x(5, 70);
    set_x(6, -2);
    set_x(7, 106);
    set_x(8, 86);
    set_x(9, 47);
    set_x(10, 78);
    set_x(11, -68);
    set_x(12, 67);
    set_x(13, -9);
    set_x(14, -119);
    set_x(15, 26);
    set_x(16, -8);
    set_x(17, -68);
    set_x(18, 108);
    set_x(19, -112);
    set_x(20, 85);
    set_x(21, 19);
    set_x(22, 122);
    set_x(23, 16);
    set_x(24, 30);
    set_x(25, -34);
    set_x(26, 109);
    set_x(27, 11);
    set_x(28, -78);
    set_x(29, -82);
    set_x(30, -27);
    set_x(31, -104);
    set_x(32, 124);
    set_x(33, -19);
    set_x(34, -42);
    set_x(35, 93);
    set_x(36, -52);
    set_x(37, 121);
    set_x(38, 124);
    set_x(39, 95);
    set_x(40, 67);
    set_x(41, 52);
    set_x(42, -83);
    set_x(43, -43);
    set_x(44, -77);
    set_x(45, -66);
    set_x(46, -63);
    set_x(47, -63);
    set_x(48, 31);
    set_x(49, 21);
    set_x(50, 51);
    set_x(51, 55);
    set_x(52, -52);
    set_x(53, 74);
    set_x(54, 51);
    set_x(55, -5);
    set_x(56, -5);
    set_x(57, -99);
    set_x(58, 0);
    set_x(59, -63);
    set_x(60, 105);
    set_x(61, 7);
    set_x(62, -57);
    set_x(63, -39);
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
