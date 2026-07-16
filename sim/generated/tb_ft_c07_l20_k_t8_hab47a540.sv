`timescale 1ns/1ps
module tb_ft_c07_l20_k_t8_hab47a540;
  localparam int XW = 8;
  localparam int ACCW = 32;
  localparam int N = 64;
  localparam int M = 16;
  logic signed [N*XW-1:0] i_x_flat;
  logic signed [M*ACCW-1:0] y_direct;
  logic signed [M*ACCW-1:0] y_pair;
  logic signed [M*ACCW-1:0] y_cse;

  ft_c07_l20_k_t8_hab47a540_direct u_direct (
      .i_x_flat(i_x_flat),
      .o_y_flat(y_direct)
  );
  ft_c07_l20_k_t8_hab47a540_copyneg u_pair (
      .i_x_flat(i_x_flat),
      .o_y_flat(y_pair)
  );
  ft_c07_l20_k_t8_hab47a540_signed_cse u_cse (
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
            0: expected_y = 32'sd635;
            1: expected_y = 32'sd0;
            2: expected_y = -32'sd254;
            3: expected_y = 32'sd0;
            4: expected_y = -32'sd1016;
            5: expected_y = -32'sd508;
            6: expected_y = 32'sd635;
            7: expected_y = 32'sd254;
            8: expected_y = 32'sd381;
            9: expected_y = 32'sd254;
            10: expected_y = -32'sd254;
            11: expected_y = -32'sd762;
            12: expected_y = -32'sd254;
            13: expected_y = -32'sd127;
            14: expected_y = -32'sd254;
            15: expected_y = 32'sd127;
            default: expected_y = '0;
          endcase
        end
        2: begin
          case (row)
            0: expected_y = -32'sd640;
            1: expected_y = 32'sd0;
            2: expected_y = 32'sd256;
            3: expected_y = 32'sd0;
            4: expected_y = 32'sd1024;
            5: expected_y = 32'sd512;
            6: expected_y = -32'sd640;
            7: expected_y = -32'sd256;
            8: expected_y = -32'sd384;
            9: expected_y = -32'sd256;
            10: expected_y = 32'sd256;
            11: expected_y = 32'sd768;
            12: expected_y = 32'sd256;
            13: expected_y = 32'sd128;
            14: expected_y = 32'sd256;
            15: expected_y = -32'sd128;
            default: expected_y = '0;
          endcase
        end
        3: begin
          case (row)
            0: expected_y = 32'sd125;
            1: expected_y = 32'sd0;
            2: expected_y = -32'sd254;
            3: expected_y = 32'sd0;
            4: expected_y = 32'sd259;
            5: expected_y = 32'sd512;
            6: expected_y = 32'sd380;
            7: expected_y = -32'sd511;
            8: expected_y = 32'sd381;
            9: expected_y = 32'sd764;
            10: expected_y = 32'sd766;
            11: expected_y = 32'sd768;
            12: expected_y = 32'sd256;
            13: expected_y = -32'sd127;
            14: expected_y = -32'sd509;
            15: expected_y = -32'sd893;
            default: expected_y = '0;
          endcase
        end
        4: begin
          case (row)
            0: expected_y = 32'sd0;
            1: expected_y = 32'sd0;
            2: expected_y = 32'sd0;
            3: expected_y = -32'sd68;
            4: expected_y = -32'sd34;
            5: expected_y = -32'sd53;
            6: expected_y = 32'sd0;
            7: expected_y = 32'sd142;
            8: expected_y = 32'sd0;
            9: expected_y = -32'sd34;
            10: expected_y = 32'sd34;
            11: expected_y = -32'sd34;
            12: expected_y = 32'sd53;
            13: expected_y = 32'sd108;
            14: expected_y = 32'sd0;
            15: expected_y = -32'sd53;
            default: expected_y = '0;
          endcase
        end
        5: begin
          case (row)
            0: expected_y = -32'sd585;
            1: expected_y = 32'sd112;
            2: expected_y = -32'sd352;
            3: expected_y = -32'sd79;
            4: expected_y = 32'sd413;
            5: expected_y = -32'sd24;
            6: expected_y = 32'sd165;
            7: expected_y = 32'sd158;
            8: expected_y = -32'sd160;
            9: expected_y = -32'sd142;
            10: expected_y = -32'sd10;
            11: expected_y = 32'sd150;
            12: expected_y = -32'sd446;
            13: expected_y = -32'sd488;
            14: expected_y = 32'sd591;
            15: expected_y = 32'sd159;
            default: expected_y = '0;
          endcase
        end
        6: begin
          case (row)
            0: expected_y = 32'sd213;
            1: expected_y = -32'sd360;
            2: expected_y = 32'sd53;
            3: expected_y = -32'sd4;
            4: expected_y = -32'sd175;
            5: expected_y = -32'sd21;
            6: expected_y = 32'sd43;
            7: expected_y = 32'sd45;
            8: expected_y = -32'sd103;
            9: expected_y = 32'sd74;
            10: expected_y = -32'sd301;
            11: expected_y = -32'sd283;
            12: expected_y = 32'sd601;
            13: expected_y = -32'sd169;
            14: expected_y = -32'sd161;
            15: expected_y = -32'sd786;
            default: expected_y = '0;
          endcase
        end
        7: begin
          case (row)
            0: expected_y = 32'sd10;
            1: expected_y = -32'sd541;
            2: expected_y = -32'sd440;
            3: expected_y = 32'sd215;
            4: expected_y = 32'sd157;
            5: expected_y = -32'sd127;
            6: expected_y = -32'sd20;
            7: expected_y = 32'sd207;
            8: expected_y = 32'sd409;
            9: expected_y = 32'sd123;
            10: expected_y = -32'sd255;
            11: expected_y = -32'sd69;
            12: expected_y = -32'sd65;
            13: expected_y = 32'sd263;
            14: expected_y = 32'sd378;
            15: expected_y = -32'sd590;
            default: expected_y = '0;
          endcase
        end
        8: begin
          case (row)
            0: expected_y = 32'sd202;
            1: expected_y = 32'sd608;
            2: expected_y = 32'sd86;
            3: expected_y = 32'sd189;
            4: expected_y = -32'sd242;
            5: expected_y = 32'sd224;
            6: expected_y = 32'sd329;
            7: expected_y = -32'sd3;
            8: expected_y = 32'sd725;
            9: expected_y = 32'sd131;
            10: expected_y = -32'sd17;
            11: expected_y = -32'sd467;
            12: expected_y = 32'sd233;
            13: expected_y = -32'sd150;
            14: expected_y = -32'sd660;
            15: expected_y = -32'sd228;
            default: expected_y = '0;
          endcase
        end
        9: begin
          case (row)
            0: expected_y = 32'sd358;
            1: expected_y = -32'sd219;
            2: expected_y = -32'sd17;
            3: expected_y = 32'sd238;
            4: expected_y = 32'sd93;
            5: expected_y = -32'sd19;
            6: expected_y = 32'sd92;
            7: expected_y = 32'sd222;
            8: expected_y = 32'sd389;
            9: expected_y = 32'sd488;
            10: expected_y = -32'sd165;
            11: expected_y = 32'sd59;
            12: expected_y = 32'sd548;
            13: expected_y = -32'sd529;
            14: expected_y = 32'sd331;
            15: expected_y = -32'sd67;
            default: expected_y = '0;
          endcase
        end
        10: begin
          case (row)
            0: expected_y = 32'sd231;
            1: expected_y = -32'sd213;
            2: expected_y = -32'sd147;
            3: expected_y = 32'sd50;
            4: expected_y = 32'sd127;
            5: expected_y = -32'sd34;
            6: expected_y = -32'sd10;
            7: expected_y = -32'sd26;
            8: expected_y = -32'sd18;
            9: expected_y = 32'sd153;
            10: expected_y = -32'sd81;
            11: expected_y = 32'sd178;
            12: expected_y = 32'sd264;
            13: expected_y = -32'sd263;
            14: expected_y = 32'sd618;
            15: expected_y = -32'sd178;
            default: expected_y = '0;
          endcase
        end
        11: begin
          case (row)
            0: expected_y = 32'sd290;
            1: expected_y = 32'sd167;
            2: expected_y = 32'sd57;
            3: expected_y = 32'sd134;
            4: expected_y = -32'sd152;
            5: expected_y = -32'sd132;
            6: expected_y = -32'sd19;
            7: expected_y = -32'sd246;
            8: expected_y = -32'sd46;
            9: expected_y = 32'sd263;
            10: expected_y = -32'sd318;
            11: expected_y = 32'sd271;
            12: expected_y = 32'sd397;
            13: expected_y = -32'sd171;
            14: expected_y = 32'sd415;
            15: expected_y = 32'sd163;
            default: expected_y = '0;
          endcase
        end
        12: begin
          case (row)
            0: expected_y = -32'sd60;
            1: expected_y = -32'sd462;
            2: expected_y = -32'sd27;
            3: expected_y = 32'sd617;
            4: expected_y = 32'sd262;
            5: expected_y = 32'sd174;
            6: expected_y = 32'sd340;
            7: expected_y = -32'sd251;
            8: expected_y = 32'sd647;
            9: expected_y = 32'sd181;
            10: expected_y = -32'sd189;
            11: expected_y = 32'sd129;
            12: expected_y = 32'sd233;
            13: expected_y = -32'sd310;
            14: expected_y = -32'sd203;
            15: expected_y = -32'sd118;
            default: expected_y = '0;
          endcase
        end
        13: begin
          case (row)
            0: expected_y = -32'sd98;
            1: expected_y = -32'sd139;
            2: expected_y = -32'sd317;
            3: expected_y = -32'sd31;
            4: expected_y = 32'sd261;
            5: expected_y = -32'sd324;
            6: expected_y = 32'sd30;
            7: expected_y = -32'sd34;
            8: expected_y = -32'sd257;
            9: expected_y = 32'sd25;
            10: expected_y = 32'sd313;
            11: expected_y = 32'sd139;
            12: expected_y = 32'sd108;
            13: expected_y = 32'sd515;
            14: expected_y = 32'sd576;
            15: expected_y = -32'sd637;
            default: expected_y = '0;
          endcase
        end
        14: begin
          case (row)
            0: expected_y = -32'sd225;
            1: expected_y = 32'sd236;
            2: expected_y = 32'sd35;
            3: expected_y = 32'sd0;
            4: expected_y = 32'sd110;
            5: expected_y = 32'sd43;
            6: expected_y = 32'sd291;
            7: expected_y = -32'sd79;
            8: expected_y = -32'sd32;
            9: expected_y = -32'sd194;
            10: expected_y = -32'sd95;
            11: expected_y = 32'sd30;
            12: expected_y = -32'sd86;
            13: expected_y = 32'sd503;
            14: expected_y = -32'sd1316;
            15: expected_y = 32'sd73;
            default: expected_y = '0;
          endcase
        end
        15: begin
          case (row)
            0: expected_y = -32'sd430;
            1: expected_y = -32'sd6;
            2: expected_y = -32'sd100;
            3: expected_y = 32'sd178;
            4: expected_y = 32'sd616;
            5: expected_y = 32'sd154;
            6: expected_y = -32'sd196;
            7: expected_y = -32'sd75;
            8: expected_y = 32'sd42;
            9: expected_y = 32'sd361;
            10: expected_y = -32'sd402;
            11: expected_y = 32'sd111;
            12: expected_y = -32'sd158;
            13: expected_y = 32'sd74;
            14: expected_y = 32'sd173;
            15: expected_y = -32'sd177;
            default: expected_y = '0;
          endcase
        end
        16: begin
          case (row)
            0: expected_y = -32'sd641;
            1: expected_y = 32'sd513;
            2: expected_y = -32'sd147;
            3: expected_y = 32'sd216;
            4: expected_y = 32'sd209;
            5: expected_y = -32'sd285;
            6: expected_y = -32'sd172;
            7: expected_y = 32'sd338;
            8: expected_y = -32'sd197;
            9: expected_y = -32'sd462;
            10: expected_y = -32'sd534;
            11: expected_y = 32'sd95;
            12: expected_y = 32'sd77;
            13: expected_y = 32'sd410;
            14: expected_y = -32'sd25;
            15: expected_y = -32'sd525;
            default: expected_y = '0;
          endcase
        end
        17: begin
          case (row)
            0: expected_y = -32'sd406;
            1: expected_y = 32'sd303;
            2: expected_y = -32'sd16;
            3: expected_y = 32'sd127;
            4: expected_y = 32'sd269;
            5: expected_y = -32'sd48;
            6: expected_y = -32'sd295;
            7: expected_y = 32'sd40;
            8: expected_y = 32'sd18;
            9: expected_y = 32'sd16;
            10: expected_y = -32'sd761;
            11: expected_y = 32'sd281;
            12: expected_y = -32'sd194;
            13: expected_y = 32'sd105;
            14: expected_y = 32'sd86;
            15: expected_y = 32'sd76;
            default: expected_y = '0;
          endcase
        end
        18: begin
          case (row)
            0: expected_y = -32'sd431;
            1: expected_y = 32'sd101;
            2: expected_y = 32'sd184;
            3: expected_y = 32'sd355;
            4: expected_y = -32'sd33;
            5: expected_y = 32'sd151;
            6: expected_y = -32'sd42;
            7: expected_y = -32'sd213;
            8: expected_y = 32'sd367;
            9: expected_y = 32'sd105;
            10: expected_y = -32'sd214;
            11: expected_y = 32'sd465;
            12: expected_y = -32'sd146;
            13: expected_y = -32'sd529;
            14: expected_y = 32'sd100;
            15: expected_y = 32'sd695;
            default: expected_y = '0;
          endcase
        end
        19: begin
          case (row)
            0: expected_y = 32'sd383;
            1: expected_y = -32'sd294;
            2: expected_y = 32'sd366;
            3: expected_y = 32'sd712;
            4: expected_y = -32'sd117;
            5: expected_y = 32'sd51;
            6: expected_y = 32'sd114;
            7: expected_y = -32'sd605;
            8: expected_y = 32'sd91;
            9: expected_y = 32'sd389;
            10: expected_y = 32'sd268;
            11: expected_y = 32'sd198;
            12: expected_y = 32'sd50;
            13: expected_y = -32'sd129;
            14: expected_y = 32'sd705;
            15: expected_y = 32'sd296;
            default: expected_y = '0;
          endcase
        end
        20: begin
          case (row)
            0: expected_y = 32'sd76;
            1: expected_y = 32'sd126;
            2: expected_y = 32'sd257;
            3: expected_y = 32'sd278;
            4: expected_y = 32'sd45;
            5: expected_y = -32'sd337;
            6: expected_y = -32'sd36;
            7: expected_y = -32'sd217;
            8: expected_y = -32'sd228;
            9: expected_y = -32'sd299;
            10: expected_y = 32'sd226;
            11: expected_y = 32'sd105;
            12: expected_y = -32'sd6;
            13: expected_y = -32'sd393;
            14: expected_y = 32'sd344;
            15: expected_y = -32'sd567;
            default: expected_y = '0;
          endcase
        end
        21: begin
          case (row)
            0: expected_y = 32'sd137;
            1: expected_y = 32'sd284;
            2: expected_y = 32'sd135;
            3: expected_y = -32'sd483;
            4: expected_y = -32'sd162;
            5: expected_y = 32'sd333;
            6: expected_y = -32'sd97;
            7: expected_y = 32'sd187;
            8: expected_y = 32'sd224;
            9: expected_y = -32'sd20;
            10: expected_y = 32'sd86;
            11: expected_y = -32'sd378;
            12: expected_y = -32'sd158;
            13: expected_y = 32'sd441;
            14: expected_y = -32'sd484;
            15: expected_y = 32'sd736;
            default: expected_y = '0;
          endcase
        end
        22: begin
          case (row)
            0: expected_y = -32'sd15;
            1: expected_y = 32'sd348;
            2: expected_y = -32'sd68;
            3: expected_y = -32'sd170;
            4: expected_y = 32'sd202;
            5: expected_y = 32'sd46;
            6: expected_y = 32'sd156;
            7: expected_y = 32'sd107;
            8: expected_y = 32'sd220;
            9: expected_y = -32'sd149;
            10: expected_y = -32'sd207;
            11: expected_y = 32'sd186;
            12: expected_y = -32'sd120;
            13: expected_y = -32'sd126;
            14: expected_y = 32'sd57;
            15: expected_y = 32'sd323;
            default: expected_y = '0;
          endcase
        end
        23: begin
          case (row)
            0: expected_y = 32'sd125;
            1: expected_y = 32'sd204;
            2: expected_y = -32'sd79;
            3: expected_y = -32'sd337;
            4: expected_y = -32'sd192;
            5: expected_y = 32'sd240;
            6: expected_y = -32'sd223;
            7: expected_y = -32'sd96;
            8: expected_y = -32'sd83;
            9: expected_y = 32'sd169;
            10: expected_y = -32'sd20;
            11: expected_y = -32'sd430;
            12: expected_y = 32'sd155;
            13: expected_y = 32'sd70;
            14: expected_y = -32'sd596;
            15: expected_y = -32'sd88;
            default: expected_y = '0;
          endcase
        end
        24: begin
          case (row)
            0: expected_y = -32'sd123;
            1: expected_y = 32'sd234;
            2: expected_y = -32'sd130;
            3: expected_y = 32'sd287;
            4: expected_y = 32'sd46;
            5: expected_y = 32'sd204;
            6: expected_y = -32'sd89;
            7: expected_y = -32'sd92;
            8: expected_y = -32'sd217;
            9: expected_y = 32'sd168;
            10: expected_y = 32'sd31;
            11: expected_y = -32'sd28;
            12: expected_y = 32'sd124;
            13: expected_y = 32'sd224;
            14: expected_y = -32'sd186;
            15: expected_y = 32'sd507;
            default: expected_y = '0;
          endcase
        end
        25: begin
          case (row)
            0: expected_y = 32'sd64;
            1: expected_y = -32'sd224;
            2: expected_y = 32'sd188;
            3: expected_y = 32'sd511;
            4: expected_y = 32'sd51;
            5: expected_y = 32'sd84;
            6: expected_y = 32'sd118;
            7: expected_y = 32'sd23;
            8: expected_y = 32'sd347;
            9: expected_y = 32'sd25;
            10: expected_y = -32'sd208;
            11: expected_y = 32'sd407;
            12: expected_y = -32'sd224;
            13: expected_y = -32'sd15;
            14: expected_y = -32'sd372;
            15: expected_y = 32'sd454;
            default: expected_y = '0;
          endcase
        end
        26: begin
          case (row)
            0: expected_y = -32'sd177;
            1: expected_y = -32'sd59;
            2: expected_y = 32'sd96;
            3: expected_y = -32'sd511;
            4: expected_y = 32'sd299;
            5: expected_y = 32'sd160;
            6: expected_y = -32'sd305;
            7: expected_y = 32'sd157;
            8: expected_y = -32'sd451;
            9: expected_y = -32'sd478;
            10: expected_y = -32'sd136;
            11: expected_y = -32'sd134;
            12: expected_y = 32'sd90;
            13: expected_y = 32'sd222;
            14: expected_y = -32'sd291;
            15: expected_y = 32'sd109;
            default: expected_y = '0;
          endcase
        end
        27: begin
          case (row)
            0: expected_y = 32'sd4;
            1: expected_y = 32'sd206;
            2: expected_y = 32'sd93;
            3: expected_y = 32'sd70;
            4: expected_y = 32'sd138;
            5: expected_y = 32'sd59;
            6: expected_y = 32'sd34;
            7: expected_y = 32'sd570;
            8: expected_y = -32'sd846;
            9: expected_y = -32'sd488;
            10: expected_y = -32'sd112;
            11: expected_y = 32'sd272;
            12: expected_y = 32'sd215;
            13: expected_y = 32'sd345;
            14: expected_y = -32'sd210;
            15: expected_y = 32'sd678;
            default: expected_y = '0;
          endcase
        end
        28: begin
          case (row)
            0: expected_y = -32'sd221;
            1: expected_y = -32'sd16;
            2: expected_y = -32'sd55;
            3: expected_y = -32'sd95;
            4: expected_y = -32'sd277;
            5: expected_y = -32'sd335;
            6: expected_y = 32'sd89;
            7: expected_y = 32'sd175;
            8: expected_y = 32'sd423;
            9: expected_y = 32'sd244;
            10: expected_y = -32'sd395;
            11: expected_y = 32'sd20;
            12: expected_y = -32'sd674;
            13: expected_y = 32'sd636;
            14: expected_y = -32'sd154;
            15: expected_y = -32'sd617;
            default: expected_y = '0;
          endcase
        end
        29: begin
          case (row)
            0: expected_y = 32'sd227;
            1: expected_y = -32'sd225;
            2: expected_y = -32'sd19;
            3: expected_y = 32'sd180;
            4: expected_y = 32'sd296;
            5: expected_y = 32'sd126;
            6: expected_y = -32'sd369;
            7: expected_y = -32'sd454;
            8: expected_y = 32'sd154;
            9: expected_y = -32'sd183;
            10: expected_y = -32'sd279;
            11: expected_y = 32'sd299;
            12: expected_y = 32'sd305;
            13: expected_y = -32'sd412;
            14: expected_y = 32'sd322;
            15: expected_y = -32'sd245;
            default: expected_y = '0;
          endcase
        end
        30: begin
          case (row)
            0: expected_y = -32'sd108;
            1: expected_y = -32'sd271;
            2: expected_y = 32'sd427;
            3: expected_y = 32'sd173;
            4: expected_y = 32'sd143;
            5: expected_y = 32'sd166;
            6: expected_y = 32'sd113;
            7: expected_y = 32'sd289;
            8: expected_y = 32'sd83;
            9: expected_y = -32'sd484;
            10: expected_y = 32'sd118;
            11: expected_y = 32'sd531;
            12: expected_y = 32'sd17;
            13: expected_y = 32'sd147;
            14: expected_y = -32'sd287;
            15: expected_y = 32'sd75;
            default: expected_y = '0;
          endcase
        end
        31: begin
          case (row)
            0: expected_y = 32'sd149;
            1: expected_y = 32'sd157;
            2: expected_y = 32'sd93;
            3: expected_y = -32'sd319;
            4: expected_y = -32'sd88;
            5: expected_y = 32'sd107;
            6: expected_y = -32'sd98;
            7: expected_y = -32'sd478;
            8: expected_y = -32'sd225;
            9: expected_y = 32'sd45;
            10: expected_y = 32'sd425;
            11: expected_y = 32'sd750;
            12: expected_y = -32'sd237;
            13: expected_y = 32'sd98;
            14: expected_y = -32'sd45;
            15: expected_y = 32'sd207;
            default: expected_y = '0;
          endcase
        end
        32: begin
          case (row)
            0: expected_y = 32'sd144;
            1: expected_y = 32'sd138;
            2: expected_y = 32'sd187;
            3: expected_y = -32'sd152;
            4: expected_y = -32'sd47;
            5: expected_y = -32'sd517;
            6: expected_y = -32'sd299;
            7: expected_y = 32'sd276;
            8: expected_y = -32'sd13;
            9: expected_y = -32'sd210;
            10: expected_y = -32'sd626;
            11: expected_y = -32'sd120;
            12: expected_y = 32'sd1;
            13: expected_y = 32'sd597;
            14: expected_y = 32'sd483;
            15: expected_y = -32'sd208;
            default: expected_y = '0;
          endcase
        end
        33: begin
          case (row)
            0: expected_y = 32'sd126;
            1: expected_y = -32'sd394;
            2: expected_y = 32'sd360;
            3: expected_y = -32'sd102;
            4: expected_y = -32'sd467;
            5: expected_y = 32'sd126;
            6: expected_y = -32'sd47;
            7: expected_y = -32'sd285;
            8: expected_y = -32'sd43;
            9: expected_y = 32'sd389;
            10: expected_y = 32'sd137;
            11: expected_y = 32'sd35;
            12: expected_y = 32'sd632;
            13: expected_y = 32'sd115;
            14: expected_y = 32'sd44;
            15: expected_y = -32'sd702;
            default: expected_y = '0;
          endcase
        end
        34: begin
          case (row)
            0: expected_y = 32'sd3;
            1: expected_y = -32'sd307;
            2: expected_y = 32'sd139;
            3: expected_y = -32'sd424;
            4: expected_y = 32'sd132;
            5: expected_y = -32'sd25;
            6: expected_y = 32'sd344;
            7: expected_y = -32'sd293;
            8: expected_y = -32'sd7;
            9: expected_y = 32'sd360;
            10: expected_y = 32'sd249;
            11: expected_y = 32'sd167;
            12: expected_y = -32'sd386;
            13: expected_y = 32'sd395;
            14: expected_y = -32'sd183;
            15: expected_y = -32'sd228;
            default: expected_y = '0;
          endcase
        end
        35: begin
          case (row)
            0: expected_y = -32'sd177;
            1: expected_y = 32'sd206;
            2: expected_y = 32'sd32;
            3: expected_y = -32'sd249;
            4: expected_y = 32'sd120;
            5: expected_y = 32'sd289;
            6: expected_y = -32'sd116;
            7: expected_y = -32'sd222;
            8: expected_y = 32'sd202;
            9: expected_y = 32'sd169;
            10: expected_y = -32'sd56;
            11: expected_y = -32'sd99;
            12: expected_y = -32'sd209;
            13: expected_y = -32'sd163;
            14: expected_y = -32'sd174;
            15: expected_y = 32'sd138;
            default: expected_y = '0;
          endcase
        end
        36: begin
          case (row)
            0: expected_y = 32'sd412;
            1: expected_y = -32'sd566;
            2: expected_y = -32'sd557;
            3: expected_y = 32'sd161;
            4: expected_y = 32'sd219;
            5: expected_y = 32'sd5;
            6: expected_y = 32'sd185;
            7: expected_y = -32'sd153;
            8: expected_y = 32'sd433;
            9: expected_y = -32'sd166;
            10: expected_y = -32'sd260;
            11: expected_y = 32'sd406;
            12: expected_y = -32'sd19;
            13: expected_y = -32'sd973;
            14: expected_y = 32'sd575;
            15: expected_y = 32'sd280;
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
    set_x(10, 53);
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
    set_x(33, 34);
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
    set_x(55, 34);
    set_x(56, 0);
    set_x(57, 0);
    set_x(58, 0);
    set_x(59, 0);
    set_x(60, 0);
    set_x(61, 0);
    set_x(62, 0);
    set_x(63, -108);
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
    set_x(0, -80);
    set_x(1, -71);
    set_x(2, 126);
    set_x(3, -107);
    set_x(4, -115);
    set_x(5, 78);
    set_x(6, 94);
    set_x(7, -2);
    set_x(8, -99);
    set_x(9, 93);
    set_x(10, 101);
    set_x(11, -13);
    set_x(12, -98);
    set_x(13, 65);
    set_x(14, -36);
    set_x(15, -92);
    set_x(16, -49);
    set_x(17, 75);
    set_x(18, -50);
    set_x(19, -33);
    set_x(20, -118);
    set_x(21, -37);
    set_x(22, 100);
    set_x(23, -72);
    set_x(24, 8);
    set_x(25, 3);
    set_x(26, 108);
    set_x(27, -85);
    set_x(28, 73);
    set_x(29, 59);
    set_x(30, -83);
    set_x(31, -125);
    set_x(32, -88);
    set_x(33, -103);
    set_x(34, -92);
    set_x(35, 105);
    set_x(36, -65);
    set_x(37, 59);
    set_x(38, 123);
    set_x(39, -59);
    set_x(40, -104);
    set_x(41, -89);
    set_x(42, -46);
    set_x(43, 45);
    set_x(44, 120);
    set_x(45, 46);
    set_x(46, -49);
    set_x(47, 50);
    set_x(48, 114);
    set_x(49, -84);
    set_x(50, 118);
    set_x(51, 62);
    set_x(52, -65);
    set_x(53, 122);
    set_x(54, 47);
    set_x(55, 28);
    set_x(56, 97);
    set_x(57, 2);
    set_x(58, 7);
    set_x(59, -116);
    set_x(60, 4);
    set_x(61, 55);
    set_x(62, 84);
    set_x(63, 58);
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
    set_x(0, 81);
    set_x(1, -76);
    set_x(2, 96);
    set_x(3, 95);
    set_x(4, 43);
    set_x(5, 99);
    set_x(6, -127);
    set_x(7, 49);
    set_x(8, -94);
    set_x(9, -44);
    set_x(10, -127);
    set_x(11, 106);
    set_x(12, 105);
    set_x(13, 56);
    set_x(14, -7);
    set_x(15, 58);
    set_x(16, 36);
    set_x(17, -49);
    set_x(18, -58);
    set_x(19, 76);
    set_x(20, -22);
    set_x(21, 48);
    set_x(22, -43);
    set_x(23, 56);
    set_x(24, 64);
    set_x(25, 79);
    set_x(26, -32);
    set_x(27, 126);
    set_x(28, -37);
    set_x(29, 26);
    set_x(30, 30);
    set_x(31, -13);
    set_x(32, 28);
    set_x(33, -33);
    set_x(34, 76);
    set_x(35, -127);
    set_x(36, -58);
    set_x(37, 82);
    set_x(38, 6);
    set_x(39, 110);
    set_x(40, 124);
    set_x(41, -86);
    set_x(42, -62);
    set_x(43, -111);
    set_x(44, -121);
    set_x(45, 125);
    set_x(46, -53);
    set_x(47, -30);
    set_x(48, -17);
    set_x(49, -108);
    set_x(50, -111);
    set_x(51, 91);
    set_x(52, 21);
    set_x(53, 87);
    set_x(54, 81);
    set_x(55, 2);
    set_x(56, 126);
    set_x(57, 116);
    set_x(58, -114);
    set_x(59, 103);
    set_x(60, -28);
    set_x(61, -110);
    set_x(62, 3);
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
    set_x(0, 45);
    set_x(1, 76);
    set_x(2, 25);
    set_x(3, -42);
    set_x(4, 111);
    set_x(5, -74);
    set_x(6, 103);
    set_x(7, -97);
    set_x(8, 86);
    set_x(9, -52);
    set_x(10, -50);
    set_x(11, -90);
    set_x(12, 112);
    set_x(13, 49);
    set_x(14, -17);
    set_x(15, -57);
    set_x(16, 127);
    set_x(17, -10);
    set_x(18, -102);
    set_x(19, 57);
    set_x(20, -81);
    set_x(21, 49);
    set_x(22, 106);
    set_x(23, 26);
    set_x(24, -107);
    set_x(25, -52);
    set_x(26, -69);
    set_x(27, 124);
    set_x(28, 46);
    set_x(29, 21);
    set_x(30, 21);
    set_x(31, -87);
    set_x(32, 33);
    set_x(33, -38);
    set_x(34, 125);
    set_x(35, 26);
    set_x(36, -69);
    set_x(37, 109);
    set_x(38, -7);
    set_x(39, 94);
    set_x(40, 85);
    set_x(41, -21);
    set_x(42, 100);
    set_x(43, -128);
    set_x(44, 100);
    set_x(45, -42);
    set_x(46, 53);
    set_x(47, 86);
    set_x(48, -111);
    set_x(49, -43);
    set_x(50, 3);
    set_x(51, 87);
    set_x(52, -20);
    set_x(53, 102);
    set_x(54, 18);
    set_x(55, 54);
    set_x(56, 33);
    set_x(57, 56);
    set_x(58, -76);
    set_x(59, 121);
    set_x(60, 86);
    set_x(61, 8);
    set_x(62, -71);
    set_x(63, -64);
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
    set_x(0, 112);
    set_x(1, -47);
    set_x(2, -79);
    set_x(3, 66);
    set_x(4, 28);
    set_x(5, -117);
    set_x(6, 66);
    set_x(7, -13);
    set_x(8, -71);
    set_x(9, 28);
    set_x(10, 99);
    set_x(11, 22);
    set_x(12, -105);
    set_x(13, 40);
    set_x(14, 114);
    set_x(15, -27);
    set_x(16, 77);
    set_x(17, -85);
    set_x(18, 124);
    set_x(19, -1);
    set_x(20, -123);
    set_x(21, 69);
    set_x(22, 85);
    set_x(23, 102);
    set_x(24, -125);
    set_x(25, 42);
    set_x(26, 105);
    set_x(27, 28);
    set_x(28, -126);
    set_x(29, 70);
    set_x(30, 62);
    set_x(31, 35);
    set_x(32, -75);
    set_x(33, 26);
    set_x(34, 122);
    set_x(35, -58);
    set_x(36, -9);
    set_x(37, -16);
    set_x(38, -86);
    set_x(39, 87);
    set_x(40, -3);
    set_x(41, 118);
    set_x(42, 127);
    set_x(43, 8);
    set_x(44, -57);
    set_x(45, -77);
    set_x(46, 99);
    set_x(47, -6);
    set_x(48, 80);
    set_x(49, -109);
    set_x(50, -43);
    set_x(51, -17);
    set_x(52, -64);
    set_x(53, 13);
    set_x(54, 31);
    set_x(55, 63);
    set_x(56, 55);
    set_x(57, 59);
    set_x(58, 55);
    set_x(59, -23);
    set_x(60, -50);
    set_x(61, -72);
    set_x(62, 102);
    set_x(63, -114);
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
    set_x(0, 90);
    set_x(1, -36);
    set_x(2, -70);
    set_x(3, 6);
    set_x(4, 76);
    set_x(5, 100);
    set_x(6, -47);
    set_x(7, -72);
    set_x(8, 57);
    set_x(9, 46);
    set_x(10, 69);
    set_x(11, 71);
    set_x(12, -51);
    set_x(13, -92);
    set_x(14, -18);
    set_x(15, 66);
    set_x(16, -30);
    set_x(17, 54);
    set_x(18, 45);
    set_x(19, 3);
    set_x(20, -45);
    set_x(21, 43);
    set_x(22, -103);
    set_x(23, -110);
    set_x(24, 67);
    set_x(25, 64);
    set_x(26, -11);
    set_x(27, 108);
    set_x(28, 80);
    set_x(29, -46);
    set_x(30, 50);
    set_x(31, -35);
    set_x(32, 107);
    set_x(33, -100);
    set_x(34, 117);
    set_x(35, 87);
    set_x(36, -25);
    set_x(37, -66);
    set_x(38, -117);
    set_x(39, -72);
    set_x(40, 33);
    set_x(41, -68);
    set_x(42, 123);
    set_x(43, 11);
    set_x(44, 60);
    set_x(45, 103);
    set_x(46, -32);
    set_x(47, -50);
    set_x(48, -119);
    set_x(49, 84);
    set_x(50, -106);
    set_x(51, -7);
    set_x(52, 40);
    set_x(53, -68);
    set_x(54, 56);
    set_x(55, -126);
    set_x(56, 47);
    set_x(57, -16);
    set_x(58, 75);
    set_x(59, 113);
    set_x(60, -24);
    set_x(61, -16);
    set_x(62, 98);
    set_x(63, -67);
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
    set_x(0, 61);
    set_x(1, 16);
    set_x(2, -64);
    set_x(3, -28);
    set_x(4, 35);
    set_x(5, -62);
    set_x(6, 88);
    set_x(7, -69);
    set_x(8, 67);
    set_x(9, -92);
    set_x(10, -56);
    set_x(11, -79);
    set_x(12, 3);
    set_x(13, -54);
    set_x(14, 80);
    set_x(15, 28);
    set_x(16, -104);
    set_x(17, 9);
    set_x(18, -58);
    set_x(19, 114);
    set_x(20, 27);
    set_x(21, -32);
    set_x(22, -23);
    set_x(23, -96);
    set_x(24, 121);
    set_x(25, -109);
    set_x(26, 5);
    set_x(27, 112);
    set_x(28, 40);
    set_x(29, 28);
    set_x(30, -38);
    set_x(31, -124);
    set_x(32, -66);
    set_x(33, -97);
    set_x(34, 121);
    set_x(35, 46);
    set_x(36, 35);
    set_x(37, 59);
    set_x(38, -76);
    set_x(39, -31);
    set_x(40, -38);
    set_x(41, -102);
    set_x(42, -66);
    set_x(43, -123);
    set_x(44, -48);
    set_x(45, -58);
    set_x(46, -74);
    set_x(47, -81);
    set_x(48, -46);
    set_x(49, -106);
    set_x(50, -44);
    set_x(51, 62);
    set_x(52, 23);
    set_x(53, -37);
    set_x(54, -48);
    set_x(55, 53);
    set_x(56, 0);
    set_x(57, 89);
    set_x(58, 1);
    set_x(59, 65);
    set_x(60, -80);
    set_x(61, -17);
    set_x(62, -85);
    set_x(63, 72);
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
    set_x(0, -88);
    set_x(1, 81);
    set_x(2, 124);
    set_x(3, 34);
    set_x(4, 11);
    set_x(5, 118);
    set_x(6, 113);
    set_x(7, -107);
    set_x(8, -17);
    set_x(9, -22);
    set_x(10, -115);
    set_x(11, -48);
    set_x(12, -51);
    set_x(13, 72);
    set_x(14, 57);
    set_x(15, 50);
    set_x(16, -47);
    set_x(17, 126);
    set_x(18, 36);
    set_x(19, -37);
    set_x(20, 20);
    set_x(21, -64);
    set_x(22, 40);
    set_x(23, 62);
    set_x(24, 42);
    set_x(25, 28);
    set_x(26, -54);
    set_x(27, 102);
    set_x(28, -74);
    set_x(29, 45);
    set_x(30, -64);
    set_x(31, 43);
    set_x(32, 51);
    set_x(33, -80);
    set_x(34, 61);
    set_x(35, 42);
    set_x(36, 77);
    set_x(37, -33);
    set_x(38, -111);
    set_x(39, -1);
    set_x(40, 84);
    set_x(41, 20);
    set_x(42, -128);
    set_x(43, -84);
    set_x(44, -19);
    set_x(45, -40);
    set_x(46, -107);
    set_x(47, 20);
    set_x(48, 50);
    set_x(49, 105);
    set_x(50, -111);
    set_x(51, 31);
    set_x(52, 115);
    set_x(53, 105);
    set_x(54, 99);
    set_x(55, 56);
    set_x(56, -114);
    set_x(57, 96);
    set_x(58, -9);
    set_x(59, 92);
    set_x(60, -97);
    set_x(61, 84);
    set_x(62, 96);
    set_x(63, -41);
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
    set_x(0, 45);
    set_x(1, 117);
    set_x(2, -103);
    set_x(3, 0);
    set_x(4, -23);
    set_x(5, 45);
    set_x(6, 31);
    set_x(7, -77);
    set_x(8, -105);
    set_x(9, 16);
    set_x(10, 71);
    set_x(11, 26);
    set_x(12, -114);
    set_x(13, -92);
    set_x(14, 43);
    set_x(15, -7);
    set_x(16, 11);
    set_x(17, 123);
    set_x(18, -58);
    set_x(19, 98);
    set_x(20, -80);
    set_x(21, 36);
    set_x(22, 47);
    set_x(23, -18);
    set_x(24, -114);
    set_x(25, -112);
    set_x(26, 113);
    set_x(27, 77);
    set_x(28, 8);
    set_x(29, 57);
    set_x(30, 89);
    set_x(31, -126);
    set_x(32, 8);
    set_x(33, -114);
    set_x(34, -36);
    set_x(35, 29);
    set_x(36, -71);
    set_x(37, 113);
    set_x(38, -39);
    set_x(39, -89);
    set_x(40, -43);
    set_x(41, -18);
    set_x(42, 92);
    set_x(43, 113);
    set_x(44, 119);
    set_x(45, 54);
    set_x(46, 102);
    set_x(47, -81);
    set_x(48, 65);
    set_x(49, -118);
    set_x(50, 37);
    set_x(51, -120);
    set_x(52, 112);
    set_x(53, -32);
    set_x(54, 35);
    set_x(55, -35);
    set_x(56, 104);
    set_x(57, 20);
    set_x(58, 77);
    set_x(59, 20);
    set_x(60, -40);
    set_x(61, -108);
    set_x(62, -100);
    set_x(63, -62);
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
    set_x(0, 43);
    set_x(1, -101);
    set_x(2, -4);
    set_x(3, 28);
    set_x(4, 9);
    set_x(5, -43);
    set_x(6, 120);
    set_x(7, -125);
    set_x(8, 3);
    set_x(9, 78);
    set_x(10, 17);
    set_x(11, 79);
    set_x(12, 82);
    set_x(13, -24);
    set_x(14, 14);
    set_x(15, 73);
    set_x(16, 30);
    set_x(17, -11);
    set_x(18, -99);
    set_x(19, -97);
    set_x(20, 3);
    set_x(21, 67);
    set_x(22, 67);
    set_x(23, -44);
    set_x(24, -64);
    set_x(25, -117);
    set_x(26, -107);
    set_x(27, -60);
    set_x(28, 85);
    set_x(29, -8);
    set_x(30, -121);
    set_x(31, -5);
    set_x(32, 39);
    set_x(33, 114);
    set_x(34, -110);
    set_x(35, -10);
    set_x(36, 124);
    set_x(37, -108);
    set_x(38, -104);
    set_x(39, -114);
    set_x(40, -107);
    set_x(41, -86);
    set_x(42, 108);
    set_x(43, -122);
    set_x(44, 10);
    set_x(45, -60);
    set_x(46, 32);
    set_x(47, 124);
    set_x(48, -35);
    set_x(49, 42);
    set_x(50, 118);
    set_x(51, 100);
    set_x(52, -116);
    set_x(53, -4);
    set_x(54, 107);
    set_x(55, -87);
    set_x(56, 119);
    set_x(57, 116);
    set_x(58, -126);
    set_x(59, 105);
    set_x(60, 55);
    set_x(61, -9);
    set_x(62, 36);
    set_x(63, 96);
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
    set_x(0, -96);
    set_x(1, 83);
    set_x(2, -76);
    set_x(3, 120);
    set_x(4, 84);
    set_x(5, -100);
    set_x(6, 117);
    set_x(7, 98);
    set_x(8, -36);
    set_x(9, -20);
    set_x(10, -107);
    set_x(11, 91);
    set_x(12, -108);
    set_x(13, -87);
    set_x(14, -48);
    set_x(15, -119);
    set_x(16, 13);
    set_x(17, 17);
    set_x(18, 70);
    set_x(19, -113);
    set_x(20, 117);
    set_x(21, -40);
    set_x(22, 125);
    set_x(23, 100);
    set_x(24, 7);
    set_x(25, 90);
    set_x(26, -14);
    set_x(27, 90);
    set_x(28, 38);
    set_x(29, 44);
    set_x(30, 127);
    set_x(31, -42);
    set_x(32, 100);
    set_x(33, 5);
    set_x(34, -39);
    set_x(35, -105);
    set_x(36, 27);
    set_x(37, -124);
    set_x(38, -86);
    set_x(39, 125);
    set_x(40, -122);
    set_x(41, -100);
    set_x(42, 82);
    set_x(43, 100);
    set_x(44, 92);
    set_x(45, 12);
    set_x(46, 71);
    set_x(47, 124);
    set_x(48, 105);
    set_x(49, 97);
    set_x(50, 41);
    set_x(51, -78);
    set_x(52, 34);
    set_x(53, 94);
    set_x(54, -122);
    set_x(55, 119);
    set_x(56, 71);
    set_x(57, 63);
    set_x(58, -5);
    set_x(59, 45);
    set_x(60, -127);
    set_x(61, 5);
    set_x(62, -79);
    set_x(63, 15);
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
    set_x(0, -81);
    set_x(1, 62);
    set_x(2, 53);
    set_x(3, -120);
    set_x(4, 87);
    set_x(5, 41);
    set_x(6, 72);
    set_x(7, -64);
    set_x(8, -10);
    set_x(9, 22);
    set_x(10, -103);
    set_x(11, -55);
    set_x(12, -8);
    set_x(13, -28);
    set_x(14, -107);
    set_x(15, -62);
    set_x(16, 73);
    set_x(17, -79);
    set_x(18, -66);
    set_x(19, -95);
    set_x(20, 35);
    set_x(21, 11);
    set_x(22, 80);
    set_x(23, 103);
    set_x(24, -86);
    set_x(25, -105);
    set_x(26, 45);
    set_x(27, -90);
    set_x(28, 51);
    set_x(29, 92);
    set_x(30, 63);
    set_x(31, -86);
    set_x(32, -114);
    set_x(33, -96);
    set_x(34, -34);
    set_x(35, -100);
    set_x(36, -81);
    set_x(37, -127);
    set_x(38, -58);
    set_x(39, 32);
    set_x(40, 81);
    set_x(41, 90);
    set_x(42, -29);
    set_x(43, -56);
    set_x(44, 17);
    set_x(45, -13);
    set_x(46, 30);
    set_x(47, 76);
    set_x(48, -28);
    set_x(49, -74);
    set_x(50, -40);
    set_x(51, 72);
    set_x(52, -21);
    set_x(53, 34);
    set_x(54, 97);
    set_x(55, 67);
    set_x(56, 33);
    set_x(57, -49);
    set_x(58, 32);
    set_x(59, -70);
    set_x(60, 97);
    set_x(61, -128);
    set_x(62, -121);
    set_x(63, -68);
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
    set_x(0, -127);
    set_x(1, -10);
    set_x(2, -97);
    set_x(3, -72);
    set_x(4, 113);
    set_x(5, -61);
    set_x(6, 14);
    set_x(7, -105);
    set_x(8, -13);
    set_x(9, 100);
    set_x(10, 72);
    set_x(11, 121);
    set_x(12, -77);
    set_x(13, 96);
    set_x(14, 33);
    set_x(15, 67);
    set_x(16, 92);
    set_x(17, 49);
    set_x(18, 111);
    set_x(19, -67);
    set_x(20, 69);
    set_x(21, 42);
    set_x(22, -27);
    set_x(23, -103);
    set_x(24, 80);
    set_x(25, -125);
    set_x(26, 91);
    set_x(27, -118);
    set_x(28, 112);
    set_x(29, 73);
    set_x(30, -16);
    set_x(31, 99);
    set_x(32, -102);
    set_x(33, -21);
    set_x(34, -101);
    set_x(35, 67);
    set_x(36, -30);
    set_x(37, -7);
    set_x(38, -96);
    set_x(39, -25);
    set_x(40, 91);
    set_x(41, 78);
    set_x(42, 43);
    set_x(43, -56);
    set_x(44, -105);
    set_x(45, -102);
    set_x(46, -36);
    set_x(47, -57);
    set_x(48, -121);
    set_x(49, 55);
    set_x(50, 122);
    set_x(51, -54);
    set_x(52, -88);
    set_x(53, 110);
    set_x(54, -72);
    set_x(55, -83);
    set_x(56, -59);
    set_x(57, -23);
    set_x(58, -126);
    set_x(59, 9);
    set_x(60, 103);
    set_x(61, -37);
    set_x(62, 23);
    set_x(63, -68);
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
    set_x(0, -43);
    set_x(1, 83);
    set_x(2, 108);
    set_x(3, -124);
    set_x(4, -18);
    set_x(5, -101);
    set_x(6, 79);
    set_x(7, -121);
    set_x(8, 31);
    set_x(9, -87);
    set_x(10, -102);
    set_x(11, 120);
    set_x(12, 86);
    set_x(13, -92);
    set_x(14, -88);
    set_x(15, -24);
    set_x(16, -80);
    set_x(17, 53);
    set_x(18, -18);
    set_x(19, 61);
    set_x(20, 105);
    set_x(21, 76);
    set_x(22, -55);
    set_x(23, -79);
    set_x(24, -70);
    set_x(25, -5);
    set_x(26, 1);
    set_x(27, 60);
    set_x(28, 31);
    set_x(29, 46);
    set_x(30, -64);
    set_x(31, 1);
    set_x(32, -27);
    set_x(33, -118);
    set_x(34, -2);
    set_x(35, 101);
    set_x(36, -46);
    set_x(37, 48);
    set_x(38, -14);
    set_x(39, 127);
    set_x(40, -35);
    set_x(41, 42);
    set_x(42, 112);
    set_x(43, 24);
    set_x(44, -103);
    set_x(45, -4);
    set_x(46, -49);
    set_x(47, 20);
    set_x(48, -22);
    set_x(49, 41);
    set_x(50, -7);
    set_x(51, 19);
    set_x(52, -13);
    set_x(53, 31);
    set_x(54, 20);
    set_x(55, -121);
    set_x(56, -31);
    set_x(57, -9);
    set_x(58, -23);
    set_x(59, -63);
    set_x(60, 123);
    set_x(61, -62);
    set_x(62, -10);
    set_x(63, 45);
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
    set_x(0, -93);
    set_x(1, 27);
    set_x(2, -64);
    set_x(3, 116);
    set_x(4, -94);
    set_x(5, -18);
    set_x(6, -92);
    set_x(7, -5);
    set_x(8, -88);
    set_x(9, -76);
    set_x(10, -67);
    set_x(11, 48);
    set_x(12, -71);
    set_x(13, 115);
    set_x(14, -80);
    set_x(15, 104);
    set_x(16, -31);
    set_x(17, 123);
    set_x(18, -35);
    set_x(19, -17);
    set_x(20, -53);
    set_x(21, 92);
    set_x(22, -61);
    set_x(23, 65);
    set_x(24, 59);
    set_x(25, 101);
    set_x(26, -99);
    set_x(27, -112);
    set_x(28, 12);
    set_x(29, 104);
    set_x(30, 60);
    set_x(31, -5);
    set_x(32, 27);
    set_x(33, -91);
    set_x(34, -124);
    set_x(35, 19);
    set_x(36, -93);
    set_x(37, 67);
    set_x(38, 86);
    set_x(39, -49);
    set_x(40, -72);
    set_x(41, 27);
    set_x(42, -6);
    set_x(43, -45);
    set_x(44, 36);
    set_x(45, -11);
    set_x(46, -56);
    set_x(47, -127);
    set_x(48, -110);
    set_x(49, -122);
    set_x(50, -83);
    set_x(51, -52);
    set_x(52, -2);
    set_x(53, 54);
    set_x(54, 113);
    set_x(55, -108);
    set_x(56, -47);
    set_x(57, -70);
    set_x(58, 66);
    set_x(59, 45);
    set_x(60, -85);
    set_x(61, 126);
    set_x(62, 112);
    set_x(63, 57);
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
    set_x(0, 42);
    set_x(1, -24);
    set_x(2, -20);
    set_x(3, 86);
    set_x(4, 120);
    set_x(5, -54);
    set_x(6, -30);
    set_x(7, -50);
    set_x(8, 82);
    set_x(9, 12);
    set_x(10, -66);
    set_x(11, -112);
    set_x(12, 64);
    set_x(13, 63);
    set_x(14, 108);
    set_x(15, -61);
    set_x(16, -10);
    set_x(17, -110);
    set_x(18, 2);
    set_x(19, -18);
    set_x(20, -79);
    set_x(21, -120);
    set_x(22, 35);
    set_x(23, -20);
    set_x(24, -69);
    set_x(25, 31);
    set_x(26, -103);
    set_x(27, -17);
    set_x(28, -105);
    set_x(29, -18);
    set_x(30, -125);
    set_x(31, 123);
    set_x(32, 16);
    set_x(33, -80);
    set_x(34, 68);
    set_x(35, 50);
    set_x(36, -102);
    set_x(37, -91);
    set_x(38, -114);
    set_x(39, -118);
    set_x(40, -121);
    set_x(41, 9);
    set_x(42, -55);
    set_x(43, -79);
    set_x(44, 115);
    set_x(45, 60);
    set_x(46, -91);
    set_x(47, 108);
    set_x(48, -51);
    set_x(49, 106);
    set_x(50, -88);
    set_x(51, -107);
    set_x(52, 70);
    set_x(53, -125);
    set_x(54, 47);
    set_x(55, -71);
    set_x(56, 42);
    set_x(57, 92);
    set_x(58, -91);
    set_x(59, -90);
    set_x(60, -85);
    set_x(61, 16);
    set_x(62, -79);
    set_x(63, -71);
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
    set_x(0, -113);
    set_x(1, -117);
    set_x(2, 78);
    set_x(3, 118);
    set_x(4, -13);
    set_x(5, -103);
    set_x(6, 28);
    set_x(7, -105);
    set_x(8, 35);
    set_x(9, 58);
    set_x(10, 124);
    set_x(11, -87);
    set_x(12, -112);
    set_x(13, 51);
    set_x(14, 61);
    set_x(15, 22);
    set_x(16, 105);
    set_x(17, 67);
    set_x(18, -112);
    set_x(19, 6);
    set_x(20, 71);
    set_x(21, -25);
    set_x(22, 103);
    set_x(23, -109);
    set_x(24, 33);
    set_x(25, -109);
    set_x(26, -99);
    set_x(27, 51);
    set_x(28, -77);
    set_x(29, 126);
    set_x(30, -68);
    set_x(31, 24);
    set_x(32, -115);
    set_x(33, 13);
    set_x(34, -33);
    set_x(35, 8);
    set_x(36, -5);
    set_x(37, 65);
    set_x(38, -89);
    set_x(39, -70);
    set_x(40, -115);
    set_x(41, -112);
    set_x(42, -101);
    set_x(43, 90);
    set_x(44, 65);
    set_x(45, -126);
    set_x(46, 14);
    set_x(47, 9);
    set_x(48, 42);
    set_x(49, 89);
    set_x(50, -14);
    set_x(51, -107);
    set_x(52, -71);
    set_x(53, -50);
    set_x(54, -114);
    set_x(55, -74);
    set_x(56, 25);
    set_x(57, -20);
    set_x(58, -18);
    set_x(59, 31);
    set_x(60, -44);
    set_x(61, 57);
    set_x(62, 71);
    set_x(63, -42);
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
    set_x(0, -40);
    set_x(1, -88);
    set_x(2, 23);
    set_x(3, 58);
    set_x(4, -22);
    set_x(5, -17);
    set_x(6, -116);
    set_x(7, -48);
    set_x(8, -11);
    set_x(9, -28);
    set_x(10, 71);
    set_x(11, 55);
    set_x(12, 12);
    set_x(13, -126);
    set_x(14, -35);
    set_x(15, -113);
    set_x(16, 8);
    set_x(17, 31);
    set_x(18, 66);
    set_x(19, -97);
    set_x(20, -52);
    set_x(21, -101);
    set_x(22, 25);
    set_x(23, 113);
    set_x(24, 43);
    set_x(25, 77);
    set_x(26, 19);
    set_x(27, 3);
    set_x(28, 100);
    set_x(29, -124);
    set_x(30, -95);
    set_x(31, 126);
    set_x(32, 67);
    set_x(33, 54);
    set_x(34, 39);
    set_x(35, -45);
    set_x(36, 11);
    set_x(37, -73);
    set_x(38, 85);
    set_x(39, 100);
    set_x(40, 2);
    set_x(41, 87);
    set_x(42, 115);
    set_x(43, 55);
    set_x(44, -27);
    set_x(45, 75);
    set_x(46, -38);
    set_x(47, 69);
    set_x(48, -66);
    set_x(49, -9);
    set_x(50, 56);
    set_x(51, 16);
    set_x(52, -3);
    set_x(53, -12);
    set_x(54, 62);
    set_x(55, 64);
    set_x(56, -16);
    set_x(57, -12);
    set_x(58, 47);
    set_x(59, -113);
    set_x(60, 40);
    set_x(61, -92);
    set_x(62, -57);
    set_x(63, 99);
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
    set_x(0, -86);
    set_x(1, -18);
    set_x(2, -3);
    set_x(3, -67);
    set_x(4, -73);
    set_x(5, 64);
    set_x(6, 121);
    set_x(7, -53);
    set_x(8, -2);
    set_x(9, 71);
    set_x(10, 45);
    set_x(11, -26);
    set_x(12, -93);
    set_x(13, 96);
    set_x(14, 42);
    set_x(15, -101);
    set_x(16, -81);
    set_x(17, 38);
    set_x(18, 71);
    set_x(19, 73);
    set_x(20, -47);
    set_x(21, -73);
    set_x(22, 113);
    set_x(23, 120);
    set_x(24, -122);
    set_x(25, -4);
    set_x(26, -11);
    set_x(27, 42);
    set_x(28, 82);
    set_x(29, -12);
    set_x(30, -29);
    set_x(31, 52);
    set_x(32, -72);
    set_x(33, 104);
    set_x(34, 73);
    set_x(35, 64);
    set_x(36, -108);
    set_x(37, 87);
    set_x(38, -33);
    set_x(39, 81);
    set_x(40, -98);
    set_x(41, -3);
    set_x(42, -92);
    set_x(43, 88);
    set_x(44, 70);
    set_x(45, -82);
    set_x(46, 97);
    set_x(47, -21);
    set_x(48, -4);
    set_x(49, 44);
    set_x(50, 83);
    set_x(51, -99);
    set_x(52, 109);
    set_x(53, 11);
    set_x(54, 68);
    set_x(55, 87);
    set_x(56, -101);
    set_x(57, 30);
    set_x(58, 98);
    set_x(59, -8);
    set_x(60, -57);
    set_x(61, -58);
    set_x(62, 42);
    set_x(63, -35);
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
    set_x(0, -112);
    set_x(1, 71);
    set_x(2, 42);
    set_x(3, -121);
    set_x(4, 73);
    set_x(5, 95);
    set_x(6, 110);
    set_x(7, 29);
    set_x(8, -75);
    set_x(9, -76);
    set_x(10, -69);
    set_x(11, -120);
    set_x(12, -74);
    set_x(13, -35);
    set_x(14, -110);
    set_x(15, 127);
    set_x(16, 96);
    set_x(17, 51);
    set_x(18, 27);
    set_x(19, -30);
    set_x(20, 72);
    set_x(21, 92);
    set_x(22, -67);
    set_x(23, -70);
    set_x(24, 116);
    set_x(25, 15);
    set_x(26, 21);
    set_x(27, 24);
    set_x(28, 20);
    set_x(29, -107);
    set_x(30, -81);
    set_x(31, 1);
    set_x(32, -45);
    set_x(33, 49);
    set_x(34, 89);
    set_x(35, -100);
    set_x(36, 80);
    set_x(37, -10);
    set_x(38, -49);
    set_x(39, -52);
    set_x(40, -124);
    set_x(41, 103);
    set_x(42, 98);
    set_x(43, 72);
    set_x(44, -115);
    set_x(45, -77);
    set_x(46, -71);
    set_x(47, -75);
    set_x(48, -33);
    set_x(49, 12);
    set_x(50, -98);
    set_x(51, 83);
    set_x(52, 83);
    set_x(53, 51);
    set_x(54, 42);
    set_x(55, -50);
    set_x(56, 23);
    set_x(57, 106);
    set_x(58, 65);
    set_x(59, 3);
    set_x(60, -34);
    set_x(61, 111);
    set_x(62, 109);
    set_x(63, -84);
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
    set_x(0, -39);
    set_x(1, 115);
    set_x(2, -121);
    set_x(3, -41);
    set_x(4, -15);
    set_x(5, -50);
    set_x(6, 102);
    set_x(7, 19);
    set_x(8, 116);
    set_x(9, 69);
    set_x(10, -125);
    set_x(11, -99);
    set_x(12, -85);
    set_x(13, -9);
    set_x(14, 4);
    set_x(15, -36);
    set_x(16, 34);
    set_x(17, -77);
    set_x(18, -55);
    set_x(19, -43);
    set_x(20, 4);
    set_x(21, 9);
    set_x(22, -127);
    set_x(23, 76);
    set_x(24, -42);
    set_x(25, -1);
    set_x(26, 45);
    set_x(27, -80);
    set_x(28, 22);
    set_x(29, 97);
    set_x(30, 71);
    set_x(31, -11);
    set_x(32, -84);
    set_x(33, 0);
    set_x(34, 65);
    set_x(35, -114);
    set_x(36, -57);
    set_x(37, -68);
    set_x(38, 95);
    set_x(39, -83);
    set_x(40, 88);
    set_x(41, -85);
    set_x(42, -53);
    set_x(43, 100);
    set_x(44, 2);
    set_x(45, -108);
    set_x(46, -26);
    set_x(47, -79);
    set_x(48, -7);
    set_x(49, -18);
    set_x(50, 122);
    set_x(51, 83);
    set_x(52, 88);
    set_x(53, 9);
    set_x(54, -12);
    set_x(55, 55);
    set_x(56, -70);
    set_x(57, -56);
    set_x(58, -104);
    set_x(59, -56);
    set_x(60, -81);
    set_x(61, 32);
    set_x(62, 30);
    set_x(63, -45);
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
    set_x(0, 19);
    set_x(1, 14);
    set_x(2, 55);
    set_x(3, 99);
    set_x(4, -34);
    set_x(5, -18);
    set_x(6, -47);
    set_x(7, 52);
    set_x(8, -87);
    set_x(9, 34);
    set_x(10, -31);
    set_x(11, -109);
    set_x(12, -3);
    set_x(13, 96);
    set_x(14, 94);
    set_x(15, 39);
    set_x(16, -20);
    set_x(17, 17);
    set_x(18, -47);
    set_x(19, 55);
    set_x(20, -81);
    set_x(21, 21);
    set_x(22, 55);
    set_x(23, 127);
    set_x(24, -84);
    set_x(25, -56);
    set_x(26, -70);
    set_x(27, 116);
    set_x(28, 122);
    set_x(29, 75);
    set_x(30, 73);
    set_x(31, -51);
    set_x(32, 99);
    set_x(33, -39);
    set_x(34, -38);
    set_x(35, 99);
    set_x(36, -95);
    set_x(37, -71);
    set_x(38, 3);
    set_x(39, -44);
    set_x(40, 55);
    set_x(41, -67);
    set_x(42, 103);
    set_x(43, 84);
    set_x(44, 19);
    set_x(45, 16);
    set_x(46, 113);
    set_x(47, 97);
    set_x(48, 104);
    set_x(49, -74);
    set_x(50, -75);
    set_x(51, -126);
    set_x(52, 99);
    set_x(53, 77);
    set_x(54, 69);
    set_x(55, -1);
    set_x(56, -33);
    set_x(57, -22);
    set_x(58, -31);
    set_x(59, -117);
    set_x(60, 93);
    set_x(61, 9);
    set_x(62, 81);
    set_x(63, -81);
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
    set_x(0, -114);
    set_x(1, 84);
    set_x(2, -81);
    set_x(3, -127);
    set_x(4, -95);
    set_x(5, 78);
    set_x(6, -105);
    set_x(7, 15);
    set_x(8, -42);
    set_x(9, 54);
    set_x(10, 70);
    set_x(11, 113);
    set_x(12, -112);
    set_x(13, -104);
    set_x(14, -124);
    set_x(15, -48);
    set_x(16, 33);
    set_x(17, 90);
    set_x(18, -97);
    set_x(19, 20);
    set_x(20, -66);
    set_x(21, -78);
    set_x(22, 54);
    set_x(23, 77);
    set_x(24, 38);
    set_x(25, 19);
    set_x(26, -11);
    set_x(27, 35);
    set_x(28, -107);
    set_x(29, -61);
    set_x(30, -101);
    set_x(31, 9);
    set_x(32, 108);
    set_x(33, 54);
    set_x(34, -110);
    set_x(35, -29);
    set_x(36, 68);
    set_x(37, -89);
    set_x(38, 105);
    set_x(39, -5);
    set_x(40, -124);
    set_x(41, -42);
    set_x(42, -66);
    set_x(43, -124);
    set_x(44, -98);
    set_x(45, 110);
    set_x(46, 59);
    set_x(47, 36);
    set_x(48, 42);
    set_x(49, -19);
    set_x(50, -43);
    set_x(51, 18);
    set_x(52, 121);
    set_x(53, -97);
    set_x(54, 41);
    set_x(55, 33);
    set_x(56, 74);
    set_x(57, -54);
    set_x(58, 62);
    set_x(59, -97);
    set_x(60, -69);
    set_x(61, -71);
    set_x(62, -72);
    set_x(63, 127);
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
    set_x(0, -127);
    set_x(1, -9);
    set_x(2, 89);
    set_x(3, 95);
    set_x(4, -60);
    set_x(5, -29);
    set_x(6, 15);
    set_x(7, 56);
    set_x(8, 116);
    set_x(9, -46);
    set_x(10, -85);
    set_x(11, 113);
    set_x(12, 47);
    set_x(13, 109);
    set_x(14, 61);
    set_x(15, -4);
    set_x(16, -66);
    set_x(17, -66);
    set_x(18, -100);
    set_x(19, -119);
    set_x(20, -19);
    set_x(21, 39);
    set_x(22, -121);
    set_x(23, 88);
    set_x(24, 57);
    set_x(25, -26);
    set_x(26, -67);
    set_x(27, 122);
    set_x(28, -123);
    set_x(29, 64);
    set_x(30, -8);
    set_x(31, 56);
    set_x(32, 98);
    set_x(33, 59);
    set_x(34, 35);
    set_x(35, 37);
    set_x(36, -120);
    set_x(37, 3);
    set_x(38, -100);
    set_x(39, -22);
    set_x(40, -102);
    set_x(41, -3);
    set_x(42, -30);
    set_x(43, -101);
    set_x(44, -63);
    set_x(45, -112);
    set_x(46, 84);
    set_x(47, 66);
    set_x(48, -81);
    set_x(49, 69);
    set_x(50, 124);
    set_x(51, 21);
    set_x(52, -113);
    set_x(53, -85);
    set_x(54, -55);
    set_x(55, 107);
    set_x(56, 124);
    set_x(57, -40);
    set_x(58, 0);
    set_x(59, -127);
    set_x(60, -99);
    set_x(61, 51);
    set_x(62, -77);
    set_x(63, -64);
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
    set_x(0, 32);
    set_x(1, -29);
    set_x(2, -22);
    set_x(3, -22);
    set_x(4, 16);
    set_x(5, -98);
    set_x(6, -21);
    set_x(7, 68);
    set_x(8, -31);
    set_x(9, 23);
    set_x(10, 113);
    set_x(11, 48);
    set_x(12, 3);
    set_x(13, 27);
    set_x(14, 35);
    set_x(15, 77);
    set_x(16, 64);
    set_x(17, -41);
    set_x(18, -11);
    set_x(19, -2);
    set_x(20, -56);
    set_x(21, 77);
    set_x(22, 16);
    set_x(23, -84);
    set_x(24, 46);
    set_x(25, 85);
    set_x(26, -51);
    set_x(27, 113);
    set_x(28, 49);
    set_x(29, -104);
    set_x(30, 36);
    set_x(31, -56);
    set_x(32, 77);
    set_x(33, -66);
    set_x(34, -108);
    set_x(35, 121);
    set_x(36, 16);
    set_x(37, -79);
    set_x(38, 113);
    set_x(39, 24);
    set_x(40, -122);
    set_x(41, 85);
    set_x(42, 58);
    set_x(43, 26);
    set_x(44, 15);
    set_x(45, 121);
    set_x(46, -51);
    set_x(47, -41);
    set_x(48, -8);
    set_x(49, 117);
    set_x(50, -119);
    set_x(51, 7);
    set_x(52, -55);
    set_x(53, 50);
    set_x(54, 124);
    set_x(55, -29);
    set_x(56, -97);
    set_x(57, 127);
    set_x(58, -98);
    set_x(59, 81);
    set_x(60, 74);
    set_x(61, -22);
    set_x(62, -89);
    set_x(63, -59);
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
    set_x(0, 90);
    set_x(1, 24);
    set_x(2, -24);
    set_x(3, -42);
    set_x(4, 106);
    set_x(5, 32);
    set_x(6, -58);
    set_x(7, -110);
    set_x(8, -7);
    set_x(9, 103);
    set_x(10, -17);
    set_x(11, -31);
    set_x(12, 86);
    set_x(13, 92);
    set_x(14, -127);
    set_x(15, -27);
    set_x(16, 14);
    set_x(17, 115);
    set_x(18, 17);
    set_x(19, -13);
    set_x(20, -40);
    set_x(21, -83);
    set_x(22, -52);
    set_x(23, 8);
    set_x(24, -5);
    set_x(25, 23);
    set_x(26, -111);
    set_x(27, -54);
    set_x(28, -92);
    set_x(29, 119);
    set_x(30, 108);
    set_x(31, 125);
    set_x(32, -50);
    set_x(33, -97);
    set_x(34, 67);
    set_x(35, -34);
    set_x(36, -21);
    set_x(37, -15);
    set_x(38, -23);
    set_x(39, 112);
    set_x(40, 112);
    set_x(41, -96);
    set_x(42, -83);
    set_x(43, -21);
    set_x(44, -82);
    set_x(45, -75);
    set_x(46, 97);
    set_x(47, 11);
    set_x(48, -97);
    set_x(49, -116);
    set_x(50, 119);
    set_x(51, -119);
    set_x(52, 62);
    set_x(53, 1);
    set_x(54, 116);
    set_x(55, -89);
    set_x(56, -84);
    set_x(57, -95);
    set_x(58, 56);
    set_x(59, 10);
    set_x(60, -61);
    set_x(61, -100);
    set_x(62, -76);
    set_x(63, 29);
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
    set_x(0, 45);
    set_x(1, 3);
    set_x(2, -45);
    set_x(3, 23);
    set_x(4, 23);
    set_x(5, 52);
    set_x(6, -121);
    set_x(7, -30);
    set_x(8, -53);
    set_x(9, -124);
    set_x(10, -82);
    set_x(11, 42);
    set_x(12, 50);
    set_x(13, -104);
    set_x(14, 121);
    set_x(15, -53);
    set_x(16, 54);
    set_x(17, -46);
    set_x(18, 111);
    set_x(19, 73);
    set_x(20, -57);
    set_x(21, 54);
    set_x(22, 111);
    set_x(23, -38);
    set_x(24, 27);
    set_x(25, -83);
    set_x(26, 122);
    set_x(27, -35);
    set_x(28, 1);
    set_x(29, -41);
    set_x(30, 6);
    set_x(31, -20);
    set_x(32, 119);
    set_x(33, -71);
    set_x(34, -99);
    set_x(35, 99);
    set_x(36, -39);
    set_x(37, -66);
    set_x(38, 64);
    set_x(39, 77);
    set_x(40, 49);
    set_x(41, -96);
    set_x(42, -8);
    set_x(43, 115);
    set_x(44, -36);
    set_x(45, -102);
    set_x(46, -16);
    set_x(47, 24);
    set_x(48, 37);
    set_x(49, -20);
    set_x(50, -61);
    set_x(51, -90);
    set_x(52, -78);
    set_x(53, -7);
    set_x(54, -37);
    set_x(55, -38);
    set_x(56, 58);
    set_x(57, -124);
    set_x(58, 105);
    set_x(59, -107);
    set_x(60, 5);
    set_x(61, -105);
    set_x(62, -45);
    set_x(63, -81);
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
    set_x(0, 15);
    set_x(1, 115);
    set_x(2, 9);
    set_x(3, 56);
    set_x(4, -103);
    set_x(5, 43);
    set_x(6, 109);
    set_x(7, -79);
    set_x(8, -23);
    set_x(9, -69);
    set_x(10, 97);
    set_x(11, -116);
    set_x(12, -122);
    set_x(13, 123);
    set_x(14, -52);
    set_x(15, -85);
    set_x(16, -71);
    set_x(17, 94);
    set_x(18, -86);
    set_x(19, -49);
    set_x(20, 67);
    set_x(21, -112);
    set_x(22, 26);
    set_x(23, 43);
    set_x(24, 55);
    set_x(25, -72);
    set_x(26, -90);
    set_x(27, -112);
    set_x(28, -110);
    set_x(29, -81);
    set_x(30, 35);
    set_x(31, 106);
    set_x(32, -19);
    set_x(33, -8);
    set_x(34, -94);
    set_x(35, -45);
    set_x(36, 59);
    set_x(37, -35);
    set_x(38, -28);
    set_x(39, 64);
    set_x(40, -115);
    set_x(41, -32);
    set_x(42, -98);
    set_x(43, 27);
    set_x(44, 11);
    set_x(45, -127);
    set_x(46, 85);
    set_x(47, -41);
    set_x(48, 122);
    set_x(49, 46);
    set_x(50, 94);
    set_x(51, -84);
    set_x(52, -117);
    set_x(53, 40);
    set_x(54, 104);
    set_x(55, 84);
    set_x(56, -125);
    set_x(57, 16);
    set_x(58, 93);
    set_x(59, -78);
    set_x(60, -101);
    set_x(61, 116);
    set_x(62, 44);
    set_x(63, -25);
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
    set_x(0, 118);
    set_x(1, 70);
    set_x(2, -102);
    set_x(3, -31);
    set_x(4, -25);
    set_x(5, 38);
    set_x(6, 73);
    set_x(7, -56);
    set_x(8, 104);
    set_x(9, 102);
    set_x(10, 101);
    set_x(11, 88);
    set_x(12, 120);
    set_x(13, -35);
    set_x(14, -44);
    set_x(15, 7);
    set_x(16, 104);
    set_x(17, -19);
    set_x(18, 26);
    set_x(19, 78);
    set_x(20, -10);
    set_x(21, 68);
    set_x(22, -69);
    set_x(23, 14);
    set_x(24, 18);
    set_x(25, 117);
    set_x(26, -56);
    set_x(27, 67);
    set_x(28, 121);
    set_x(29, -38);
    set_x(30, -68);
    set_x(31, 75);
    set_x(32, -56);
    set_x(33, 86);
    set_x(34, 84);
    set_x(35, 93);
    set_x(36, -80);
    set_x(37, -48);
    set_x(38, -121);
    set_x(39, 116);
    set_x(40, -74);
    set_x(41, 44);
    set_x(42, -39);
    set_x(43, -122);
    set_x(44, -85);
    set_x(45, 7);
    set_x(46, -72);
    set_x(47, 126);
    set_x(48, -95);
    set_x(49, -75);
    set_x(50, 30);
    set_x(51, -69);
    set_x(52, 107);
    set_x(53, 39);
    set_x(54, 110);
    set_x(55, -56);
    set_x(56, -127);
    set_x(57, -26);
    set_x(58, -62);
    set_x(59, 38);
    set_x(60, -108);
    set_x(61, -17);
    set_x(62, -42);
    set_x(63, -8);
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
    set_x(0, 99);
    set_x(1, -103);
    set_x(2, -38);
    set_x(3, 46);
    set_x(4, 52);
    set_x(5, 49);
    set_x(6, 89);
    set_x(7, -30);
    set_x(8, -16);
    set_x(9, -104);
    set_x(10, 46);
    set_x(11, 90);
    set_x(12, 124);
    set_x(13, -61);
    set_x(14, -60);
    set_x(15, -95);
    set_x(16, -112);
    set_x(17, -34);
    set_x(18, -23);
    set_x(19, -7);
    set_x(20, -10);
    set_x(21, -115);
    set_x(22, -101);
    set_x(23, -38);
    set_x(24, -43);
    set_x(25, -69);
    set_x(26, -108);
    set_x(27, -9);
    set_x(28, 82);
    set_x(29, 49);
    set_x(30, 84);
    set_x(31, 81);
    set_x(32, 9);
    set_x(33, 90);
    set_x(34, -74);
    set_x(35, -106);
    set_x(36, 75);
    set_x(37, -34);
    set_x(38, -57);
    set_x(39, -40);
    set_x(40, 100);
    set_x(41, 98);
    set_x(42, -116);
    set_x(43, -105);
    set_x(44, -35);
    set_x(45, 80);
    set_x(46, -42);
    set_x(47, -15);
    set_x(48, 88);
    set_x(49, 115);
    set_x(50, -94);
    set_x(51, 39);
    set_x(52, 116);
    set_x(53, 51);
    set_x(54, 92);
    set_x(55, 4);
    set_x(56, -78);
    set_x(57, 117);
    set_x(58, -74);
    set_x(59, -116);
    set_x(60, -93);
    set_x(61, -78);
    set_x(62, -99);
    set_x(63, 29);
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
    set_x(1, -56);
    set_x(2, -9);
    set_x(3, 47);
    set_x(4, -80);
    set_x(5, 24);
    set_x(6, 29);
    set_x(7, 41);
    set_x(8, 19);
    set_x(9, 80);
    set_x(10, 50);
    set_x(11, -104);
    set_x(12, -61);
    set_x(13, -128);
    set_x(14, 113);
    set_x(15, 113);
    set_x(16, 118);
    set_x(17, 81);
    set_x(18, -6);
    set_x(19, 86);
    set_x(20, 32);
    set_x(21, -7);
    set_x(22, 40);
    set_x(23, 86);
    set_x(24, -48);
    set_x(25, -24);
    set_x(26, -46);
    set_x(27, -32);
    set_x(28, 75);
    set_x(29, -126);
    set_x(30, 75);
    set_x(31, -66);
    set_x(32, 122);
    set_x(33, 51);
    set_x(34, -108);
    set_x(35, -81);
    set_x(36, 108);
    set_x(37, 102);
    set_x(38, 79);
    set_x(39, 121);
    set_x(40, 19);
    set_x(41, -50);
    set_x(42, -52);
    set_x(43, -32);
    set_x(44, 28);
    set_x(45, 90);
    set_x(46, 19);
    set_x(47, 51);
    set_x(48, 16);
    set_x(49, -43);
    set_x(50, 75);
    set_x(51, -88);
    set_x(52, -80);
    set_x(53, 112);
    set_x(54, 38);
    set_x(55, 90);
    set_x(56, -8);
    set_x(57, 62);
    set_x(58, 100);
    set_x(59, 28);
    set_x(60, -72);
    set_x(61, -65);
    set_x(62, -37);
    set_x(63, 53);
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
    set_x(0, -50);
    set_x(1, 76);
    set_x(2, 39);
    set_x(3, -89);
    set_x(4, 13);
    set_x(5, -109);
    set_x(6, -53);
    set_x(7, -103);
    set_x(8, -13);
    set_x(9, 77);
    set_x(10, -44);
    set_x(11, -88);
    set_x(12, -102);
    set_x(13, 18);
    set_x(14, -118);
    set_x(15, -14);
    set_x(16, -29);
    set_x(17, 82);
    set_x(18, 53);
    set_x(19, 25);
    set_x(20, 113);
    set_x(21, 78);
    set_x(22, 118);
    set_x(23, -28);
    set_x(24, 94);
    set_x(25, 115);
    set_x(26, -3);
    set_x(27, -1);
    set_x(28, 17);
    set_x(29, 49);
    set_x(30, -41);
    set_x(31, 52);
    set_x(32, -6);
    set_x(33, 41);
    set_x(34, -3);
    set_x(35, -125);
    set_x(36, -70);
    set_x(37, -88);
    set_x(38, -29);
    set_x(39, 30);
    set_x(40, -97);
    set_x(41, -41);
    set_x(42, 91);
    set_x(43, 85);
    set_x(44, 41);
    set_x(45, 11);
    set_x(46, 67);
    set_x(47, -69);
    set_x(48, -97);
    set_x(49, 13);
    set_x(50, 14);
    set_x(51, -47);
    set_x(52, 43);
    set_x(53, -5);
    set_x(54, 62);
    set_x(55, 85);
    set_x(56, -20);
    set_x(57, -18);
    set_x(58, 84);
    set_x(59, -67);
    set_x(60, -13);
    set_x(61, 79);
    set_x(62, -22);
    set_x(63, -26);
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
    set_x(0, 75);
    set_x(1, -19);
    set_x(2, 54);
    set_x(3, -17);
    set_x(4, 98);
    set_x(5, 119);
    set_x(6, -49);
    set_x(7, -8);
    set_x(8, -104);
    set_x(9, 88);
    set_x(10, -81);
    set_x(11, -37);
    set_x(12, -7);
    set_x(13, 117);
    set_x(14, 101);
    set_x(15, -99);
    set_x(16, 63);
    set_x(17, 95);
    set_x(18, -87);
    set_x(19, 93);
    set_x(20, 75);
    set_x(21, -114);
    set_x(22, 57);
    set_x(23, -47);
    set_x(24, -80);
    set_x(25, -48);
    set_x(26, -121);
    set_x(27, 37);
    set_x(28, -67);
    set_x(29, 104);
    set_x(30, 107);
    set_x(31, -121);
    set_x(32, 95);
    set_x(33, 12);
    set_x(34, 69);
    set_x(35, 93);
    set_x(36, 96);
    set_x(37, -105);
    set_x(38, 13);
    set_x(39, -24);
    set_x(40, -63);
    set_x(41, -1);
    set_x(42, 119);
    set_x(43, -120);
    set_x(44, 0);
    set_x(45, -2);
    set_x(46, 67);
    set_x(47, 123);
    set_x(48, -72);
    set_x(49, -126);
    set_x(50, -86);
    set_x(51, 66);
    set_x(52, -7);
    set_x(53, -117);
    set_x(54, 93);
    set_x(55, 102);
    set_x(56, 62);
    set_x(57, 100);
    set_x(58, 71);
    set_x(59, 89);
    set_x(60, 4);
    set_x(61, -53);
    set_x(62, 75);
    set_x(63, -114);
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
