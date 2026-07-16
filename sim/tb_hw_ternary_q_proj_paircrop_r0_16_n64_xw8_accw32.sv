module tb_hw_ternary_q_proj_paircrop_r0_16_n64_xw8_accw32;
  timeunit 1ns;
  timeprecision 1ps;
  localparam int XW = 8;
  localparam int ACCW = 32;
  localparam int N = 64;
  localparam int M = 16;
  logic signed [N*XW-1:0] i_x_flat;
  logic signed [M*ACCW-1:0] y_direct;
  logic signed [M*ACCW-1:0] y_pair;
  hw_direct_ternary_q_proj_paircrop_r0_16_n64_xw8_accw32 u_direct(.i_x_flat(i_x_flat), .o_y_flat(y_direct));
  hw_pair_fused_ternary_q_proj_paircrop_r0_16_n64_xw8_accw32 u_pair(.i_x_flat(i_x_flat), .o_y_flat(y_pair));
  task automatic set_x(input int idx, input int val);
    i_x_flat[idx*XW +: XW] = val[XW-1:0];
  endtask
  function automatic signed [ACCW-1:0] expected_y(input int tc, input int row);
    begin
      expected_y = '0;
      case (tc)
        0: begin
          case (row)
            0: expected_y = ACCW'sd0;
            1: expected_y = ACCW'sd0;
            2: expected_y = ACCW'sd0;
            3: expected_y = ACCW'sd0;
            4: expected_y = ACCW'sd0;
            5: expected_y = ACCW'sd0;
            6: expected_y = ACCW'sd0;
            7: expected_y = ACCW'sd0;
            8: expected_y = ACCW'sd0;
            9: expected_y = ACCW'sd0;
            10: expected_y = ACCW'sd0;
            11: expected_y = ACCW'sd0;
            12: expected_y = ACCW'sd0;
            13: expected_y = ACCW'sd0;
            14: expected_y = ACCW'sd0;
            15: expected_y = ACCW'sd0;
          endcase
        end
        1: begin
          case (row)
            0: expected_y = -ACCW'sd1016;
            1: expected_y = ACCW'sd381;
            2: expected_y = -ACCW'sd254;
            3: expected_y = -ACCW'sd1651;
            4: expected_y = -ACCW'sd127;
            5: expected_y = -ACCW'sd508;
            6: expected_y = -ACCW'sd762;
            7: expected_y = ACCW'sd635;
            8: expected_y = ACCW'sd254;
            9: expected_y = -ACCW'sd889;
            10: expected_y = -ACCW'sd635;
            11: expected_y = ACCW'sd1397;
            12: expected_y = -ACCW'sd381;
            13: expected_y = ACCW'sd889;
            14: expected_y = -ACCW'sd762;
            15: expected_y = -ACCW'sd381;
          endcase
        end
        2: begin
          case (row)
            0: expected_y = ACCW'sd1024;
            1: expected_y = -ACCW'sd384;
            2: expected_y = ACCW'sd256;
            3: expected_y = ACCW'sd1664;
            4: expected_y = ACCW'sd128;
            5: expected_y = ACCW'sd512;
            6: expected_y = ACCW'sd768;
            7: expected_y = -ACCW'sd640;
            8: expected_y = -ACCW'sd256;
            9: expected_y = ACCW'sd896;
            10: expected_y = ACCW'sd640;
            11: expected_y = -ACCW'sd1408;
            12: expected_y = ACCW'sd384;
            13: expected_y = -ACCW'sd896;
            14: expected_y = ACCW'sd768;
            15: expected_y = ACCW'sd384;
          endcase
        end
        3: begin
          case (row)
            0: expected_y = ACCW'sd1279;
            1: expected_y = -ACCW'sd639;
            2: expected_y = -ACCW'sd1529;
            3: expected_y = ACCW'sd134;
            4: expected_y = ACCW'sd1913;
            5: expected_y = ACCW'sd2;
            6: expected_y = ACCW'sd3;
            7: expected_y = ACCW'sd1145;
            8: expected_y = -ACCW'sd1786;
            9: expected_y = ACCW'sd1916;
            10: expected_y = ACCW'sd1150;
            11: expected_y = ACCW'sd632;
            12: expected_y = ACCW'sd129;
            13: expected_y = ACCW'sd1144;
            14: expected_y = ACCW'sd1788;
            15: expected_y = ACCW'sd384;
          endcase
        end
        4: begin
          case (row)
            0: expected_y = -ACCW'sd48;
            1: expected_y = -ACCW'sd124;
            2: expected_y = ACCW'sd40;
            3: expected_y = ACCW'sd50;
            4: expected_y = -ACCW'sd29;
            5: expected_y = ACCW'sd61;
            6: expected_y = ACCW'sd53;
            7: expected_y = -ACCW'sd195;
            8: expected_y = -ACCW'sd166;
            9: expected_y = -ACCW'sd13;
            10: expected_y = -ACCW'sd76;
            11: expected_y = ACCW'sd145;
            12: expected_y = ACCW'sd61;
            13: expected_y = ACCW'sd0;
            14: expected_y = -ACCW'sd48;
            15: expected_y = -ACCW'sd92;
          endcase
        end
        5: begin
          case (row)
            0: expected_y = -ACCW'sd476;
            1: expected_y = ACCW'sd189;
            2: expected_y = ACCW'sd244;
            3: expected_y = ACCW'sd341;
            4: expected_y = -ACCW'sd402;
            5: expected_y = ACCW'sd856;
            6: expected_y = -ACCW'sd454;
            7: expected_y = ACCW'sd307;
            8: expected_y = ACCW'sd534;
            9: expected_y = -ACCW'sd365;
            10: expected_y = ACCW'sd78;
            11: expected_y = -ACCW'sd947;
            12: expected_y = ACCW'sd711;
            13: expected_y = -ACCW'sd82;
            14: expected_y = -ACCW'sd430;
            15: expected_y = ACCW'sd21;
          endcase
        end
        6: begin
          case (row)
            0: expected_y = ACCW'sd64;
            1: expected_y = -ACCW'sd32;
            2: expected_y = ACCW'sd47;
            3: expected_y = -ACCW'sd106;
            4: expected_y = ACCW'sd75;
            5: expected_y = ACCW'sd611;
            6: expected_y = ACCW'sd360;
            7: expected_y = ACCW'sd443;
            8: expected_y = -ACCW'sd311;
            9: expected_y = -ACCW'sd408;
            10: expected_y = ACCW'sd5;
            11: expected_y = ACCW'sd390;
            12: expected_y = -ACCW'sd854;
            13: expected_y = ACCW'sd895;
            14: expected_y = ACCW'sd881;
            15: expected_y = ACCW'sd429;
          endcase
        end
        7: begin
          case (row)
            0: expected_y = -ACCW'sd15;
            1: expected_y = ACCW'sd502;
            2: expected_y = -ACCW'sd356;
            3: expected_y = ACCW'sd564;
            4: expected_y = -ACCW'sd63;
            5: expected_y = -ACCW'sd172;
            6: expected_y = -ACCW'sd285;
            7: expected_y = ACCW'sd379;
            8: expected_y = -ACCW'sd366;
            9: expected_y = ACCW'sd796;
            10: expected_y = -ACCW'sd738;
            11: expected_y = -ACCW'sd399;
            12: expected_y = -ACCW'sd501;
            13: expected_y = ACCW'sd372;
            14: expected_y = ACCW'sd61;
            15: expected_y = -ACCW'sd48;
          endcase
        end
        8: begin
          case (row)
            0: expected_y = ACCW'sd75308;
            1: expected_y = -ACCW'sd135179;
            2: expected_y = -ACCW'sd105434;
            3: expected_y = -ACCW'sd68393;
            4: expected_y = -ACCW'sd78894;
            5: expected_y = -ACCW'sd267435;
            6: expected_y = ACCW'sd52732;
            7: expected_y = -ACCW'sd166515;
            8: expected_y = -ACCW'sd37077;
            9: expected_y = -ACCW'sd49682;
            10: expected_y = ACCW'sd77274;
            11: expected_y = ACCW'sd275836;
            12: expected_y = ACCW'sd95165;
            13: expected_y = -ACCW'sd87021;
            14: expected_y = -ACCW'sd68615;
            15: expected_y = -ACCW'sd3159;
          endcase
        end
        9: begin
          case (row)
            0: expected_y = -ACCW'sd75032;
            1: expected_y = ACCW'sd78373;
            2: expected_y = ACCW'sd2479;
            3: expected_y = ACCW'sd84346;
            4: expected_y = ACCW'sd146909;
            5: expected_y = ACCW'sd177806;
            6: expected_y = ACCW'sd56105;
            7: expected_y = ACCW'sd189132;
            8: expected_y = -ACCW'sd77918;
            9: expected_y = -ACCW'sd264062;
            10: expected_y = -ACCW'sd77983;
            11: expected_y = -ACCW'sd50976;
            12: expected_y = -ACCW'sd67948;
            13: expected_y = ACCW'sd231054;
            14: expected_y = ACCW'sd128079;
            15: expected_y = -ACCW'sd1550;
          endcase
        end
        10: begin
          case (row)
            0: expected_y = ACCW'sd191;
            1: expected_y = ACCW'sd149;
            2: expected_y = -ACCW'sd326;
            3: expected_y = -ACCW'sd697;
            4: expected_y = -ACCW'sd701;
            5: expected_y = ACCW'sd101;
            6: expected_y = -ACCW'sd67;
            7: expected_y = -ACCW'sd150;
            8: expected_y = -ACCW'sd701;
            9: expected_y = ACCW'sd92;
            10: expected_y = -ACCW'sd911;
            11: expected_y = -ACCW'sd607;
            12: expected_y = -ACCW'sd49;
            13: expected_y = -ACCW'sd272;
            14: expected_y = -ACCW'sd515;
            15: expected_y = -ACCW'sd274;
          endcase
        end
        11: begin
          case (row)
            0: expected_y = -ACCW'sd121;
            1: expected_y = ACCW'sd178;
            2: expected_y = ACCW'sd209;
            3: expected_y = -ACCW'sd564;
            4: expected_y = ACCW'sd439;
            5: expected_y = ACCW'sd210;
            6: expected_y = ACCW'sd499;
            7: expected_y = ACCW'sd599;
            8: expected_y = -ACCW'sd69;
            9: expected_y = -ACCW'sd398;
            10: expected_y = -ACCW'sd759;
            11: expected_y = -ACCW'sd543;
            12: expected_y = -ACCW'sd590;
            13: expected_y = ACCW'sd497;
            14: expected_y = -ACCW'sd261;
            15: expected_y = ACCW'sd707;
          endcase
        end
        12: begin
          case (row)
            0: expected_y = -ACCW'sd196;
            1: expected_y = -ACCW'sd248;
            2: expected_y = -ACCW'sd299;
            3: expected_y = -ACCW'sd43;
            4: expected_y = -ACCW'sd556;
            5: expected_y = -ACCW'sd208;
            6: expected_y = ACCW'sd470;
            7: expected_y = -ACCW'sd487;
            8: expected_y = ACCW'sd148;
            9: expected_y = -ACCW'sd109;
            10: expected_y = ACCW'sd16;
            11: expected_y = ACCW'sd438;
            12: expected_y = ACCW'sd175;
            13: expected_y = -ACCW'sd66;
            14: expected_y = ACCW'sd318;
            15: expected_y = -ACCW'sd65;
          endcase
        end
        13: begin
          case (row)
            0: expected_y = ACCW'sd477;
            1: expected_y = -ACCW'sd264;
            2: expected_y = -ACCW'sd447;
            3: expected_y = ACCW'sd564;
            4: expected_y = ACCW'sd85;
            5: expected_y = ACCW'sd331;
            6: expected_y = ACCW'sd87;
            7: expected_y = -ACCW'sd252;
            8: expected_y = -ACCW'sd436;
            9: expected_y = -ACCW'sd216;
            10: expected_y = -ACCW'sd330;
            11: expected_y = -ACCW'sd300;
            12: expected_y = -ACCW'sd286;
            13: expected_y = -ACCW'sd235;
            14: expected_y = ACCW'sd413;
            15: expected_y = ACCW'sd367;
          endcase
        end
        14: begin
          case (row)
            0: expected_y = ACCW'sd403;
            1: expected_y = -ACCW'sd280;
            2: expected_y = -ACCW'sd150;
            3: expected_y = -ACCW'sd488;
            4: expected_y = ACCW'sd545;
            5: expected_y = -ACCW'sd154;
            6: expected_y = ACCW'sd372;
            7: expected_y = ACCW'sd370;
            8: expected_y = ACCW'sd323;
            9: expected_y = ACCW'sd1018;
            10: expected_y = -ACCW'sd147;
            11: expected_y = ACCW'sd457;
            12: expected_y = ACCW'sd263;
            13: expected_y = -ACCW'sd292;
            14: expected_y = -ACCW'sd161;
            15: expected_y = -ACCW'sd392;
          endcase
        end
        15: begin
          case (row)
            0: expected_y = ACCW'sd484;
            1: expected_y = -ACCW'sd187;
            2: expected_y = -ACCW'sd900;
            3: expected_y = ACCW'sd23;
            4: expected_y = -ACCW'sd484;
            5: expected_y = -ACCW'sd83;
            6: expected_y = ACCW'sd379;
            7: expected_y = -ACCW'sd803;
            8: expected_y = -ACCW'sd196;
            9: expected_y = -ACCW'sd91;
            10: expected_y = -ACCW'sd13;
            11: expected_y = -ACCW'sd52;
            12: expected_y = -ACCW'sd247;
            13: expected_y = -ACCW'sd347;
            14: expected_y = ACCW'sd225;
            15: expected_y = -ACCW'sd113;
          endcase
        end
        16: begin
          case (row)
            0: expected_y = ACCW'sd366;
            1: expected_y = -ACCW'sd496;
            2: expected_y = -ACCW'sd6;
            3: expected_y = ACCW'sd129;
            4: expected_y = ACCW'sd543;
            5: expected_y = -ACCW'sd298;
            6: expected_y = ACCW'sd850;
            7: expected_y = ACCW'sd16;
            8: expected_y = ACCW'sd555;
            9: expected_y = -ACCW'sd61;
            10: expected_y = -ACCW'sd70;
            11: expected_y = ACCW'sd497;
            12: expected_y = -ACCW'sd242;
            13: expected_y = ACCW'sd509;
            14: expected_y = ACCW'sd1217;
            15: expected_y = -ACCW'sd291;
          endcase
        end
        17: begin
          case (row)
            0: expected_y = -ACCW'sd489;
            1: expected_y = -ACCW'sd110;
            2: expected_y = ACCW'sd642;
            3: expected_y = ACCW'sd457;
            4: expected_y = -ACCW'sd752;
            5: expected_y = -ACCW'sd311;
            6: expected_y = -ACCW'sd127;
            7: expected_y = ACCW'sd325;
            8: expected_y = -ACCW'sd1291;
            9: expected_y = ACCW'sd714;
            10: expected_y = ACCW'sd416;
            11: expected_y = ACCW'sd438;
            12: expected_y = ACCW'sd324;
            13: expected_y = ACCW'sd434;
            14: expected_y = -ACCW'sd49;
            15: expected_y = ACCW'sd394;
          endcase
        end
        18: begin
          case (row)
            0: expected_y = -ACCW'sd312;
            1: expected_y = ACCW'sd23;
            2: expected_y = -ACCW'sd2;
            3: expected_y = ACCW'sd120;
            4: expected_y = -ACCW'sd118;
            5: expected_y = -ACCW'sd532;
            6: expected_y = ACCW'sd270;
            7: expected_y = -ACCW'sd304;
            8: expected_y = ACCW'sd228;
            9: expected_y = -ACCW'sd50;
            10: expected_y = -ACCW'sd335;
            11: expected_y = ACCW'sd802;
            12: expected_y = -ACCW'sd318;
            13: expected_y = ACCW'sd575;
            14: expected_y = ACCW'sd754;
            15: expected_y = ACCW'sd114;
          endcase
        end
        19: begin
          case (row)
            0: expected_y = ACCW'sd77;
            1: expected_y = -ACCW'sd389;
            2: expected_y = -ACCW'sd525;
            3: expected_y = ACCW'sd173;
            4: expected_y = -ACCW'sd444;
            5: expected_y = -ACCW'sd237;
            6: expected_y = -ACCW'sd180;
            7: expected_y = -ACCW'sd843;
            8: expected_y = -ACCW'sd143;
            9: expected_y = ACCW'sd255;
            10: expected_y = -ACCW'sd209;
            11: expected_y = -ACCW'sd69;
            12: expected_y = -ACCW'sd32;
            13: expected_y = -ACCW'sd489;
            14: expected_y = -ACCW'sd158;
            15: expected_y = -ACCW'sd187;
          endcase
        end
        20: begin
          case (row)
            0: expected_y = -ACCW'sd53;
            1: expected_y = -ACCW'sd66;
            2: expected_y = -ACCW'sd34;
            3: expected_y = -ACCW'sd360;
            4: expected_y = -ACCW'sd638;
            5: expected_y = ACCW'sd103;
            6: expected_y = ACCW'sd307;
            7: expected_y = -ACCW'sd320;
            8: expected_y = -ACCW'sd190;
            9: expected_y = -ACCW'sd303;
            10: expected_y = -ACCW'sd505;
            11: expected_y = ACCW'sd78;
            12: expected_y = ACCW'sd622;
            13: expected_y = ACCW'sd4;
            14: expected_y = -ACCW'sd633;
            15: expected_y = ACCW'sd353;
          endcase
        end
        21: begin
          case (row)
            0: expected_y = -ACCW'sd568;
            1: expected_y = -ACCW'sd66;
            2: expected_y = ACCW'sd421;
            3: expected_y = -ACCW'sd106;
            4: expected_y = -ACCW'sd1218;
            5: expected_y = -ACCW'sd979;
            6: expected_y = ACCW'sd335;
            7: expected_y = -ACCW'sd763;
            8: expected_y = ACCW'sd233;
            9: expected_y = -ACCW'sd1061;
            10: expected_y = -ACCW'sd275;
            11: expected_y = -ACCW'sd247;
            12: expected_y = ACCW'sd266;
            13: expected_y = -ACCW'sd147;
            14: expected_y = -ACCW'sd615;
            15: expected_y = ACCW'sd742;
          endcase
        end
        22: begin
          case (row)
            0: expected_y = -ACCW'sd158;
            1: expected_y = ACCW'sd311;
            2: expected_y = ACCW'sd379;
            3: expected_y = ACCW'sd229;
            4: expected_y = ACCW'sd355;
            5: expected_y = ACCW'sd599;
            6: expected_y = -ACCW'sd444;
            7: expected_y = ACCW'sd988;
            8: expected_y = -ACCW'sd783;
            9: expected_y = -ACCW'sd108;
            10: expected_y = -ACCW'sd572;
            11: expected_y = -ACCW'sd108;
            12: expected_y = -ACCW'sd650;
            13: expected_y = ACCW'sd271;
            14: expected_y = -ACCW'sd294;
            15: expected_y = -ACCW'sd43;
          endcase
        end
        23: begin
          case (row)
            0: expected_y = -ACCW'sd156;
            1: expected_y = -ACCW'sd245;
            2: expected_y = -ACCW'sd8;
            3: expected_y = -ACCW'sd436;
            4: expected_y = ACCW'sd38;
            5: expected_y = -ACCW'sd224;
            6: expected_y = ACCW'sd37;
            7: expected_y = -ACCW'sd283;
            8: expected_y = ACCW'sd525;
            9: expected_y = ACCW'sd501;
            10: expected_y = -ACCW'sd253;
            11: expected_y = ACCW'sd207;
            12: expected_y = -ACCW'sd123;
            13: expected_y = -ACCW'sd514;
            14: expected_y = ACCW'sd283;
            15: expected_y = ACCW'sd139;
          endcase
        end
        24: begin
          case (row)
            0: expected_y = -ACCW'sd164;
            1: expected_y = ACCW'sd219;
            2: expected_y = ACCW'sd407;
            3: expected_y = -ACCW'sd665;
            4: expected_y = ACCW'sd810;
            5: expected_y = ACCW'sd174;
            6: expected_y = -ACCW'sd502;
            7: expected_y = ACCW'sd574;
            8: expected_y = ACCW'sd956;
            9: expected_y = -ACCW'sd392;
            10: expected_y = -ACCW'sd652;
            11: expected_y = -ACCW'sd88;
            12: expected_y = -ACCW'sd447;
            13: expected_y = -ACCW'sd342;
            14: expected_y = -ACCW'sd354;
            15: expected_y = -ACCW'sd205;
          endcase
        end
        25: begin
          case (row)
            0: expected_y = ACCW'sd204;
            1: expected_y = ACCW'sd590;
            2: expected_y = ACCW'sd186;
            3: expected_y = -ACCW'sd182;
            4: expected_y = ACCW'sd671;
            5: expected_y = ACCW'sd163;
            6: expected_y = -ACCW'sd190;
            7: expected_y = ACCW'sd716;
            8: expected_y = -ACCW'sd170;
            9: expected_y = ACCW'sd456;
            10: expected_y = ACCW'sd526;
            11: expected_y = -ACCW'sd278;
            12: expected_y = -ACCW'sd322;
            13: expected_y = ACCW'sd788;
            14: expected_y = ACCW'sd211;
            15: expected_y = ACCW'sd151;
          endcase
        end
        26: begin
          case (row)
            0: expected_y = -ACCW'sd118;
            1: expected_y = -ACCW'sd156;
            2: expected_y = ACCW'sd184;
            3: expected_y = ACCW'sd60;
            4: expected_y = -ACCW'sd505;
            5: expected_y = -ACCW'sd422;
            6: expected_y = ACCW'sd323;
            7: expected_y = -ACCW'sd436;
            8: expected_y = ACCW'sd30;
            9: expected_y = ACCW'sd94;
            10: expected_y = ACCW'sd604;
            11: expected_y = -ACCW'sd586;
            12: expected_y = ACCW'sd640;
            13: expected_y = -ACCW'sd317;
            14: expected_y = ACCW'sd389;
            15: expected_y = -ACCW'sd123;
          endcase
        end
        27: begin
          case (row)
            0: expected_y = ACCW'sd356;
            1: expected_y = ACCW'sd234;
            2: expected_y = -ACCW'sd615;
            3: expected_y = ACCW'sd423;
            4: expected_y = ACCW'sd437;
            5: expected_y = -ACCW'sd226;
            6: expected_y = -ACCW'sd1046;
            7: expected_y = ACCW'sd542;
            8: expected_y = -ACCW'sd909;
            9: expected_y = -ACCW'sd320;
            10: expected_y = ACCW'sd233;
            11: expected_y = ACCW'sd595;
            12: expected_y = ACCW'sd258;
            13: expected_y = ACCW'sd410;
            14: expected_y = -ACCW'sd20;
            15: expected_y = ACCW'sd934;
          endcase
        end
        28: begin
          case (row)
            0: expected_y = ACCW'sd784;
            1: expected_y = -ACCW'sd793;
            2: expected_y = -ACCW'sd593;
            3: expected_y = ACCW'sd339;
            4: expected_y = ACCW'sd459;
            5: expected_y = ACCW'sd216;
            6: expected_y = ACCW'sd576;
            7: expected_y = ACCW'sd10;
            8: expected_y = -ACCW'sd633;
            9: expected_y = -ACCW'sd27;
            10: expected_y = -ACCW'sd328;
            11: expected_y = ACCW'sd147;
            12: expected_y = ACCW'sd277;
            13: expected_y = -ACCW'sd118;
            14: expected_y = ACCW'sd267;
            15: expected_y = ACCW'sd35;
          endcase
        end
        29: begin
          case (row)
            0: expected_y = ACCW'sd501;
            1: expected_y = -ACCW'sd488;
            2: expected_y = -ACCW'sd798;
            3: expected_y = -ACCW'sd578;
            4: expected_y = ACCW'sd684;
            5: expected_y = ACCW'sd0;
            6: expected_y = ACCW'sd886;
            7: expected_y = -ACCW'sd223;
            8: expected_y = -ACCW'sd167;
            9: expected_y = ACCW'sd536;
            10: expected_y = -ACCW'sd142;
            11: expected_y = -ACCW'sd440;
            12: expected_y = ACCW'sd620;
            13: expected_y = ACCW'sd193;
            14: expected_y = -ACCW'sd1007;
            15: expected_y = -ACCW'sd720;
          endcase
        end
        30: begin
          case (row)
            0: expected_y = -ACCW'sd324;
            1: expected_y = ACCW'sd344;
            2: expected_y = ACCW'sd251;
            3: expected_y = -ACCW'sd238;
            4: expected_y = ACCW'sd613;
            5: expected_y = -ACCW'sd114;
            6: expected_y = -ACCW'sd541;
            7: expected_y = ACCW'sd588;
            8: expected_y = -ACCW'sd173;
            9: expected_y = ACCW'sd377;
            10: expected_y = ACCW'sd395;
            11: expected_y = ACCW'sd609;
            12: expected_y = -ACCW'sd92;
            13: expected_y = ACCW'sd51;
            14: expected_y = -ACCW'sd111;
            15: expected_y = ACCW'sd666;
          endcase
        end
        31: begin
          case (row)
            0: expected_y = -ACCW'sd225;
            1: expected_y = ACCW'sd224;
            2: expected_y = ACCW'sd268;
            3: expected_y = -ACCW'sd123;
            4: expected_y = ACCW'sd206;
            5: expected_y = -ACCW'sd184;
            6: expected_y = -ACCW'sd108;
            7: expected_y = -ACCW'sd214;
            8: expected_y = ACCW'sd610;
            9: expected_y = -ACCW'sd314;
            10: expected_y = -ACCW'sd132;
            11: expected_y = ACCW'sd184;
            12: expected_y = -ACCW'sd461;
            13: expected_y = -ACCW'sd436;
            14: expected_y = ACCW'sd1142;
            15: expected_y = -ACCW'sd434;
          endcase
        end
        32: begin
          case (row)
            0: expected_y = ACCW'sd40;
            1: expected_y = ACCW'sd68;
            2: expected_y = -ACCW'sd587;
            3: expected_y = ACCW'sd442;
            4: expected_y = ACCW'sd195;
            5: expected_y = ACCW'sd149;
            6: expected_y = ACCW'sd477;
            7: expected_y = ACCW'sd123;
            8: expected_y = -ACCW'sd41;
            9: expected_y = ACCW'sd56;
            10: expected_y = -ACCW'sd543;
            11: expected_y = -ACCW'sd188;
            12: expected_y = ACCW'sd689;
            13: expected_y = ACCW'sd399;
            14: expected_y = -ACCW'sd266;
            15: expected_y = ACCW'sd321;
          endcase
        end
        33: begin
          case (row)
            0: expected_y = -ACCW'sd208;
            1: expected_y = ACCW'sd268;
            2: expected_y = -ACCW'sd41;
            3: expected_y = -ACCW'sd882;
            4: expected_y = ACCW'sd216;
            5: expected_y = -ACCW'sd592;
            6: expected_y = ACCW'sd255;
            7: expected_y = ACCW'sd55;
            8: expected_y = -ACCW'sd108;
            9: expected_y = ACCW'sd261;
            10: expected_y = -ACCW'sd345;
            11: expected_y = ACCW'sd378;
            12: expected_y = -ACCW'sd297;
            13: expected_y = ACCW'sd203;
            14: expected_y = -ACCW'sd45;
            15: expected_y = -ACCW'sd484;
          endcase
        end
        34: begin
          case (row)
            0: expected_y = ACCW'sd315;
            1: expected_y = ACCW'sd552;
            2: expected_y = ACCW'sd142;
            3: expected_y = ACCW'sd991;
            4: expected_y = -ACCW'sd532;
            5: expected_y = ACCW'sd437;
            6: expected_y = ACCW'sd449;
            7: expected_y = -ACCW'sd57;
            8: expected_y = -ACCW'sd572;
            9: expected_y = ACCW'sd144;
            10: expected_y = -ACCW'sd463;
            11: expected_y = -ACCW'sd106;
            12: expected_y = -ACCW'sd939;
            13: expected_y = ACCW'sd97;
            14: expected_y = ACCW'sd512;
            15: expected_y = ACCW'sd553;
          endcase
        end
        35: begin
          case (row)
            0: expected_y = -ACCW'sd95;
            1: expected_y = -ACCW'sd267;
            2: expected_y = -ACCW'sd322;
            3: expected_y = -ACCW'sd248;
            4: expected_y = ACCW'sd200;
            5: expected_y = -ACCW'sd607;
            6: expected_y = -ACCW'sd486;
            7: expected_y = ACCW'sd327;
            8: expected_y = -ACCW'sd358;
            9: expected_y = ACCW'sd246;
            10: expected_y = ACCW'sd270;
            11: expected_y = -ACCW'sd379;
            12: expected_y = ACCW'sd27;
            13: expected_y = -ACCW'sd316;
            14: expected_y = ACCW'sd21;
            15: expected_y = ACCW'sd687;
          endcase
        end
        36: begin
          case (row)
            0: expected_y = ACCW'sd189;
            1: expected_y = -ACCW'sd719;
            2: expected_y = ACCW'sd572;
            3: expected_y = -ACCW'sd76;
            4: expected_y = -ACCW'sd178;
            5: expected_y = ACCW'sd211;
            6: expected_y = -ACCW'sd56;
            7: expected_y = ACCW'sd277;
            8: expected_y = ACCW'sd90;
            9: expected_y = -ACCW'sd153;
            10: expected_y = -ACCW'sd48;
            11: expected_y = -ACCW'sd276;
            12: expected_y = -ACCW'sd72;
            13: expected_y = -ACCW'sd287;
            14: expected_y = -ACCW'sd131;
            15: expected_y = -ACCW'sd261;
          endcase
        end
        37: begin
          case (row)
            0: expected_y = -ACCW'sd218;
            1: expected_y = -ACCW'sd209;
            2: expected_y = ACCW'sd26;
            3: expected_y = ACCW'sd454;
            4: expected_y = ACCW'sd94;
            5: expected_y = ACCW'sd430;
            6: expected_y = ACCW'sd737;
            7: expected_y = ACCW'sd303;
            8: expected_y = -ACCW'sd573;
            9: expected_y = -ACCW'sd210;
            10: expected_y = -ACCW'sd452;
            11: expected_y = -ACCW'sd1239;
            12: expected_y = -ACCW'sd146;
            13: expected_y = -ACCW'sd34;
            14: expected_y = ACCW'sd322;
            15: expected_y = ACCW'sd807;
          endcase
        end
        38: begin
          case (row)
            0: expected_y = -ACCW'sd100;
            1: expected_y = -ACCW'sd587;
            2: expected_y = ACCW'sd83;
            3: expected_y = -ACCW'sd636;
            4: expected_y = -ACCW'sd51;
            5: expected_y = -ACCW'sd203;
            6: expected_y = ACCW'sd96;
            7: expected_y = ACCW'sd269;
            8: expected_y = ACCW'sd126;
            9: expected_y = -ACCW'sd663;
            10: expected_y = -ACCW'sd443;
            11: expected_y = ACCW'sd702;
            12: expected_y = ACCW'sd430;
            13: expected_y = -ACCW'sd100;
            14: expected_y = -ACCW'sd1104;
            15: expected_y = ACCW'sd233;
          endcase
        end
        39: begin
          case (row)
            0: expected_y = -ACCW'sd457;
            1: expected_y = -ACCW'sd153;
            2: expected_y = ACCW'sd628;
            3: expected_y = ACCW'sd144;
            4: expected_y = ACCW'sd698;
            5: expected_y = ACCW'sd327;
            6: expected_y = ACCW'sd226;
            7: expected_y = ACCW'sd85;
            8: expected_y = -ACCW'sd232;
            9: expected_y = -ACCW'sd544;
            10: expected_y = -ACCW'sd446;
            11: expected_y = -ACCW'sd489;
            12: expected_y = -ACCW'sd241;
            13: expected_y = -ACCW'sd69;
            14: expected_y = ACCW'sd362;
            15: expected_y = -ACCW'sd271;
          endcase
        end
        40: begin
          case (row)
            0: expected_y = ACCW'sd9;
            1: expected_y = ACCW'sd827;
            2: expected_y = -ACCW'sd75;
            3: expected_y = ACCW'sd533;
            4: expected_y = -ACCW'sd720;
            5: expected_y = ACCW'sd672;
            6: expected_y = ACCW'sd23;
            7: expected_y = ACCW'sd43;
            8: expected_y = ACCW'sd198;
            9: expected_y = -ACCW'sd725;
            10: expected_y = ACCW'sd156;
            11: expected_y = ACCW'sd186;
            12: expected_y = ACCW'sd198;
            13: expected_y = ACCW'sd249;
            14: expected_y = -ACCW'sd124;
            15: expected_y = ACCW'sd938;
          endcase
        end
        41: begin
          case (row)
            0: expected_y = ACCW'sd292;
            1: expected_y = -ACCW'sd39;
            2: expected_y = ACCW'sd70;
            3: expected_y = ACCW'sd333;
            4: expected_y = -ACCW'sd384;
            5: expected_y = ACCW'sd102;
            6: expected_y = ACCW'sd333;
            7: expected_y = -ACCW'sd141;
            8: expected_y = -ACCW'sd36;
            9: expected_y = ACCW'sd502;
            10: expected_y = -ACCW'sd102;
            11: expected_y = -ACCW'sd871;
            12: expected_y = -ACCW'sd39;
            13: expected_y = ACCW'sd77;
            14: expected_y = ACCW'sd206;
            15: expected_y = -ACCW'sd225;
          endcase
        end
        42: begin
          case (row)
            0: expected_y = ACCW'sd310;
            1: expected_y = -ACCW'sd28;
            2: expected_y = -ACCW'sd380;
            3: expected_y = -ACCW'sd510;
            4: expected_y = ACCW'sd236;
            5: expected_y = -ACCW'sd124;
            6: expected_y = -ACCW'sd74;
            7: expected_y = -ACCW'sd426;
            8: expected_y = -ACCW'sd847;
            9: expected_y = ACCW'sd805;
            10: expected_y = ACCW'sd13;
            11: expected_y = ACCW'sd45;
            12: expected_y = -ACCW'sd103;
            13: expected_y = -ACCW'sd446;
            14: expected_y = ACCW'sd905;
            15: expected_y = -ACCW'sd404;
          endcase
        end
        43: begin
          case (row)
            0: expected_y = -ACCW'sd396;
            1: expected_y = ACCW'sd62;
            2: expected_y = ACCW'sd206;
            3: expected_y = ACCW'sd472;
            4: expected_y = ACCW'sd210;
            5: expected_y = ACCW'sd434;
            6: expected_y = -ACCW'sd405;
            7: expected_y = -ACCW'sd284;
            8: expected_y = ACCW'sd113;
            9: expected_y = ACCW'sd356;
            10: expected_y = ACCW'sd487;
            11: expected_y = -ACCW'sd714;
            12: expected_y = -ACCW'sd187;
            13: expected_y = -ACCW'sd172;
            14: expected_y = -ACCW'sd500;
            15: expected_y = -ACCW'sd56;
          endcase
        end
        44: begin
          case (row)
            0: expected_y = ACCW'sd280;
            1: expected_y = -ACCW'sd122;
            2: expected_y = ACCW'sd61;
            3: expected_y = ACCW'sd32;
            4: expected_y = ACCW'sd371;
            5: expected_y = -ACCW'sd705;
            6: expected_y = -ACCW'sd243;
            7: expected_y = -ACCW'sd539;
            8: expected_y = ACCW'sd528;
            9: expected_y = ACCW'sd32;
            10: expected_y = ACCW'sd780;
            11: expected_y = ACCW'sd668;
            12: expected_y = -ACCW'sd204;
            13: expected_y = -ACCW'sd630;
            14: expected_y = ACCW'sd463;
            15: expected_y = ACCW'sd451;
          endcase
        end
        45: begin
          case (row)
            0: expected_y = -ACCW'sd212;
            1: expected_y = -ACCW'sd499;
            2: expected_y = -ACCW'sd224;
            3: expected_y = -ACCW'sd130;
            4: expected_y = -ACCW'sd629;
            5: expected_y = ACCW'sd459;
            6: expected_y = -ACCW'sd5;
            7: expected_y = ACCW'sd118;
            8: expected_y = -ACCW'sd714;
            9: expected_y = ACCW'sd506;
            10: expected_y = ACCW'sd276;
            11: expected_y = ACCW'sd22;
            12: expected_y = ACCW'sd284;
            13: expected_y = -ACCW'sd407;
            14: expected_y = -ACCW'sd521;
            15: expected_y = ACCW'sd762;
          endcase
        end
        46: begin
          case (row)
            0: expected_y = -ACCW'sd128;
            1: expected_y = ACCW'sd248;
            2: expected_y = ACCW'sd391;
            3: expected_y = ACCW'sd508;
            4: expected_y = -ACCW'sd179;
            5: expected_y = -ACCW'sd68;
            6: expected_y = -ACCW'sd344;
            7: expected_y = ACCW'sd329;
            8: expected_y = ACCW'sd109;
            9: expected_y = -ACCW'sd657;
            10: expected_y = -ACCW'sd220;
            11: expected_y = ACCW'sd433;
            12: expected_y = ACCW'sd54;
            13: expected_y = ACCW'sd33;
            14: expected_y = ACCW'sd404;
            15: expected_y = ACCW'sd496;
          endcase
        end
        47: begin
          case (row)
            0: expected_y = -ACCW'sd557;
            1: expected_y = ACCW'sd92;
            2: expected_y = ACCW'sd534;
            3: expected_y = -ACCW'sd697;
            4: expected_y = -ACCW'sd111;
            5: expected_y = ACCW'sd333;
            6: expected_y = -ACCW'sd401;
            7: expected_y = -ACCW'sd24;
            8: expected_y = ACCW'sd502;
            9: expected_y = -ACCW'sd1003;
            10: expected_y = ACCW'sd418;
            11: expected_y = ACCW'sd246;
            12: expected_y = ACCW'sd47;
            13: expected_y = ACCW'sd510;
            14: expected_y = -ACCW'sd92;
            15: expected_y = -ACCW'sd818;
          endcase
        end
        48: begin
          case (row)
            0: expected_y = ACCW'sd447;
            1: expected_y = -ACCW'sd93;
            2: expected_y = -ACCW'sd610;
            3: expected_y = ACCW'sd1085;
            4: expected_y = -ACCW'sd28;
            5: expected_y = ACCW'sd215;
            6: expected_y = ACCW'sd607;
            7: expected_y = -ACCW'sd126;
            8: expected_y = -ACCW'sd553;
            9: expected_y = ACCW'sd174;
            10: expected_y = ACCW'sd70;
            11: expected_y = -ACCW'sd251;
            12: expected_y = -ACCW'sd405;
            13: expected_y = ACCW'sd244;
            14: expected_y = ACCW'sd179;
            15: expected_y = ACCW'sd56;
          endcase
        end
        49: begin
          case (row)
            0: expected_y = -ACCW'sd390;
            1: expected_y = -ACCW'sd301;
            2: expected_y = -ACCW'sd354;
            3: expected_y = -ACCW'sd343;
            4: expected_y = ACCW'sd458;
            5: expected_y = -ACCW'sd133;
            6: expected_y = ACCW'sd886;
            7: expected_y = ACCW'sd363;
            8: expected_y = -ACCW'sd851;
            9: expected_y = ACCW'sd306;
            10: expected_y = ACCW'sd397;
            11: expected_y = -ACCW'sd456;
            12: expected_y = ACCW'sd826;
            13: expected_y = ACCW'sd526;
            14: expected_y = -ACCW'sd132;
            15: expected_y = -ACCW'sd156;
          endcase
        end
        50: begin
          case (row)
            0: expected_y = -ACCW'sd332;
            1: expected_y = ACCW'sd935;
            2: expected_y = ACCW'sd742;
            3: expected_y = -ACCW'sd54;
            4: expected_y = -ACCW'sd425;
            5: expected_y = ACCW'sd164;
            6: expected_y = -ACCW'sd689;
            7: expected_y = ACCW'sd373;
            8: expected_y = -ACCW'sd777;
            9: expected_y = -ACCW'sd735;
            10: expected_y = ACCW'sd549;
            11: expected_y = -ACCW'sd198;
            12: expected_y = ACCW'sd274;
            13: expected_y = -ACCW'sd53;
            14: expected_y = -ACCW'sd384;
            15: expected_y = ACCW'sd439;
          endcase
        end
        51: begin
          case (row)
            0: expected_y = -ACCW'sd331;
            1: expected_y = ACCW'sd728;
            2: expected_y = ACCW'sd375;
            3: expected_y = -ACCW'sd225;
            4: expected_y = ACCW'sd18;
            5: expected_y = -ACCW'sd330;
            6: expected_y = ACCW'sd36;
            7: expected_y = ACCW'sd496;
            8: expected_y = ACCW'sd182;
            9: expected_y = -ACCW'sd379;
            10: expected_y = ACCW'sd150;
            11: expected_y = ACCW'sd44;
            12: expected_y = -ACCW'sd230;
            13: expected_y = -ACCW'sd72;
            14: expected_y = -ACCW'sd540;
            15: expected_y = ACCW'sd302;
          endcase
        end
        52: begin
          case (row)
            0: expected_y = ACCW'sd84;
            1: expected_y = ACCW'sd45;
            2: expected_y = -ACCW'sd27;
            3: expected_y = -ACCW'sd473;
            4: expected_y = -ACCW'sd324;
            5: expected_y = -ACCW'sd448;
            6: expected_y = ACCW'sd199;
            7: expected_y = -ACCW'sd48;
            8: expected_y = ACCW'sd565;
            9: expected_y = ACCW'sd773;
            10: expected_y = ACCW'sd14;
            11: expected_y = -ACCW'sd309;
            12: expected_y = ACCW'sd749;
            13: expected_y = -ACCW'sd258;
            14: expected_y = ACCW'sd642;
            15: expected_y = -ACCW'sd198;
          endcase
        end
        53: begin
          case (row)
            0: expected_y = -ACCW'sd73;
            1: expected_y = -ACCW'sd555;
            2: expected_y = -ACCW'sd837;
            3: expected_y = ACCW'sd39;
            4: expected_y = ACCW'sd169;
            5: expected_y = -ACCW'sd38;
            6: expected_y = -ACCW'sd441;
            7: expected_y = ACCW'sd130;
            8: expected_y = -ACCW'sd664;
            9: expected_y = -ACCW'sd650;
            10: expected_y = -ACCW'sd85;
            11: expected_y = -ACCW'sd321;
            12: expected_y = ACCW'sd75;
            13: expected_y = -ACCW'sd106;
            14: expected_y = -ACCW'sd261;
            15: expected_y = -ACCW'sd180;
          endcase
        end
        54: begin
          case (row)
            0: expected_y = -ACCW'sd36;
            1: expected_y = ACCW'sd684;
            2: expected_y = ACCW'sd51;
            3: expected_y = ACCW'sd331;
            4: expected_y = ACCW'sd32;
            5: expected_y = ACCW'sd488;
            6: expected_y = ACCW'sd299;
            7: expected_y = ACCW'sd242;
            8: expected_y = ACCW'sd602;
            9: expected_y = -ACCW'sd663;
            10: expected_y = -ACCW'sd620;
            11: expected_y = -ACCW'sd626;
            12: expected_y = ACCW'sd285;
            13: expected_y = ACCW'sd356;
            14: expected_y = ACCW'sd142;
            15: expected_y = ACCW'sd892;
          endcase
        end
        55: begin
          case (row)
            0: expected_y = -ACCW'sd396;
            1: expected_y = ACCW'sd314;
            2: expected_y = ACCW'sd282;
            3: expected_y = -ACCW'sd472;
            4: expected_y = -ACCW'sd121;
            5: expected_y = ACCW'sd228;
            6: expected_y = -ACCW'sd65;
            7: expected_y = ACCW'sd306;
            8: expected_y = -ACCW'sd674;
            9: expected_y = -ACCW'sd189;
            10: expected_y = ACCW'sd257;
            11: expected_y = -ACCW'sd384;
            12: expected_y = -ACCW'sd428;
            13: expected_y = ACCW'sd426;
            14: expected_y = -ACCW'sd108;
            15: expected_y = -ACCW'sd416;
          endcase
        end
        56: begin
          case (row)
            0: expected_y = ACCW'sd184;
            1: expected_y = -ACCW'sd23;
            2: expected_y = -ACCW'sd731;
            3: expected_y = -ACCW'sd106;
            4: expected_y = ACCW'sd233;
            5: expected_y = -ACCW'sd57;
            6: expected_y = -ACCW'sd273;
            7: expected_y = -ACCW'sd502;
            8: expected_y = -ACCW'sd1031;
            9: expected_y = ACCW'sd46;
            10: expected_y = -ACCW'sd185;
            11: expected_y = ACCW'sd250;
            12: expected_y = ACCW'sd636;
            13: expected_y = ACCW'sd689;
            14: expected_y = ACCW'sd479;
            15: expected_y = -ACCW'sd574;
          endcase
        end
        57: begin
          case (row)
            0: expected_y = ACCW'sd464;
            1: expected_y = -ACCW'sd19;
            2: expected_y = -ACCW'sd263;
            3: expected_y = ACCW'sd136;
            4: expected_y = ACCW'sd848;
            5: expected_y = -ACCW'sd349;
            6: expected_y = ACCW'sd281;
            7: expected_y = ACCW'sd116;
            8: expected_y = ACCW'sd165;
            9: expected_y = ACCW'sd822;
            10: expected_y = ACCW'sd178;
            11: expected_y = ACCW'sd810;
            12: expected_y = -ACCW'sd276;
            13: expected_y = -ACCW'sd128;
            14: expected_y = ACCW'sd1152;
            15: expected_y = ACCW'sd151;
          endcase
        end
        58: begin
          case (row)
            0: expected_y = ACCW'sd382;
            1: expected_y = ACCW'sd214;
            2: expected_y = -ACCW'sd378;
            3: expected_y = ACCW'sd754;
            4: expected_y = -ACCW'sd332;
            5: expected_y = -ACCW'sd98;
            6: expected_y = ACCW'sd38;
            7: expected_y = -ACCW'sd495;
            8: expected_y = -ACCW'sd518;
            9: expected_y = ACCW'sd651;
            10: expected_y = ACCW'sd228;
            11: expected_y = -ACCW'sd158;
            12: expected_y = -ACCW'sd393;
            13: expected_y = -ACCW'sd681;
            14: expected_y = -ACCW'sd135;
            15: expected_y = ACCW'sd372;
          endcase
        end
        59: begin
          case (row)
            0: expected_y = -ACCW'sd390;
            1: expected_y = ACCW'sd431;
            2: expected_y = ACCW'sd689;
            3: expected_y = -ACCW'sd470;
            4: expected_y = -ACCW'sd45;
            5: expected_y = ACCW'sd425;
            6: expected_y = ACCW'sd922;
            7: expected_y = ACCW'sd120;
            8: expected_y = ACCW'sd97;
            9: expected_y = -ACCW'sd287;
            10: expected_y = ACCW'sd760;
            11: expected_y = -ACCW'sd336;
            12: expected_y = ACCW'sd207;
            13: expected_y = ACCW'sd85;
            14: expected_y = ACCW'sd21;
            15: expected_y = ACCW'sd357;
          endcase
        end
        60: begin
          case (row)
            0: expected_y = -ACCW'sd115;
            1: expected_y = ACCW'sd336;
            2: expected_y = ACCW'sd154;
            3: expected_y = ACCW'sd219;
            4: expected_y = -ACCW'sd361;
            5: expected_y = -ACCW'sd112;
            6: expected_y = -ACCW'sd328;
            7: expected_y = -ACCW'sd376;
            8: expected_y = ACCW'sd321;
            9: expected_y = ACCW'sd13;
            10: expected_y = ACCW'sd648;
            11: expected_y = -ACCW'sd414;
            12: expected_y = ACCW'sd687;
            13: expected_y = -ACCW'sd182;
            14: expected_y = -ACCW'sd839;
            15: expected_y = ACCW'sd204;
          endcase
        end
        61: begin
          case (row)
            0: expected_y = ACCW'sd437;
            1: expected_y = ACCW'sd65;
            2: expected_y = -ACCW'sd275;
            3: expected_y = -ACCW'sd256;
            4: expected_y = -ACCW'sd151;
            5: expected_y = -ACCW'sd128;
            6: expected_y = -ACCW'sd425;
            7: expected_y = ACCW'sd690;
            8: expected_y = -ACCW'sd235;
            9: expected_y = ACCW'sd270;
            10: expected_y = ACCW'sd1065;
            11: expected_y = -ACCW'sd219;
            12: expected_y = ACCW'sd83;
            13: expected_y = ACCW'sd302;
            14: expected_y = ACCW'sd17;
            15: expected_y = ACCW'sd87;
          endcase
        end
        62: begin
          case (row)
            0: expected_y = ACCW'sd246;
            1: expected_y = ACCW'sd38;
            2: expected_y = ACCW'sd322;
            3: expected_y = ACCW'sd654;
            4: expected_y = ACCW'sd570;
            5: expected_y = -ACCW'sd525;
            6: expected_y = -ACCW'sd341;
            7: expected_y = ACCW'sd393;
            8: expected_y = ACCW'sd631;
            9: expected_y = ACCW'sd197;
            10: expected_y = ACCW'sd159;
            11: expected_y = ACCW'sd328;
            12: expected_y = -ACCW'sd567;
            13: expected_y = ACCW'sd415;
            14: expected_y = -ACCW'sd565;
            15: expected_y = -ACCW'sd479;
          endcase
        end
        63: begin
          case (row)
            0: expected_y = -ACCW'sd169;
            1: expected_y = ACCW'sd154;
            2: expected_y = ACCW'sd9;
            3: expected_y = ACCW'sd428;
            4: expected_y = -ACCW'sd417;
            5: expected_y = -ACCW'sd171;
            6: expected_y = -ACCW'sd798;
            7: expected_y = -ACCW'sd551;
            8: expected_y = -ACCW'sd546;
            9: expected_y = -ACCW'sd552;
            10: expected_y = ACCW'sd576;
            11: expected_y = ACCW'sd59;
            12: expected_y = -ACCW'sd599;
            13: expected_y = ACCW'sd156;
            14: expected_y = ACCW'sd48;
            15: expected_y = ACCW'sd529;
          endcase
        end
        64: begin
          case (row)
            0: expected_y = ACCW'sd412;
            1: expected_y = -ACCW'sd126;
            2: expected_y = -ACCW'sd440;
            3: expected_y = ACCW'sd32;
            4: expected_y = -ACCW'sd1022;
            5: expected_y = -ACCW'sd280;
            6: expected_y = ACCW'sd513;
            7: expected_y = -ACCW'sd689;
            8: expected_y = -ACCW'sd662;
            9: expected_y = ACCW'sd763;
            10: expected_y = ACCW'sd961;
            11: expected_y = ACCW'sd126;
            12: expected_y = ACCW'sd352;
            13: expected_y = -ACCW'sd193;
            14: expected_y = ACCW'sd215;
            15: expected_y = ACCW'sd232;
          endcase
        end
        65: begin
          case (row)
            0: expected_y = -ACCW'sd466;
            1: expected_y = -ACCW'sd113;
            2: expected_y = -ACCW'sd98;
            3: expected_y = -ACCW'sd463;
            4: expected_y = ACCW'sd6;
            5: expected_y = ACCW'sd216;
            6: expected_y = ACCW'sd398;
            7: expected_y = ACCW'sd153;
            8: expected_y = -ACCW'sd603;
            9: expected_y = ACCW'sd550;
            10: expected_y = -ACCW'sd279;
            11: expected_y = ACCW'sd326;
            12: expected_y = -ACCW'sd43;
            13: expected_y = ACCW'sd48;
            14: expected_y = ACCW'sd140;
            15: expected_y = -ACCW'sd550;
          endcase
        end
        66: begin
          case (row)
            0: expected_y = ACCW'sd143;
            1: expected_y = ACCW'sd492;
            2: expected_y = -ACCW'sd317;
            3: expected_y = ACCW'sd177;
            4: expected_y = ACCW'sd304;
            5: expected_y = -ACCW'sd26;
            6: expected_y = -ACCW'sd290;
            7: expected_y = ACCW'sd961;
            8: expected_y = -ACCW'sd820;
            9: expected_y = ACCW'sd678;
            10: expected_y = ACCW'sd87;
            11: expected_y = ACCW'sd90;
            12: expected_y = ACCW'sd666;
            13: expected_y = ACCW'sd498;
            14: expected_y = ACCW'sd584;
            15: expected_y = ACCW'sd20;
          endcase
        end
        67: begin
          case (row)
            0: expected_y = ACCW'sd225;
            1: expected_y = -ACCW'sd557;
            2: expected_y = -ACCW'sd19;
            3: expected_y = ACCW'sd292;
            4: expected_y = ACCW'sd1000;
            5: expected_y = ACCW'sd303;
            6: expected_y = ACCW'sd646;
            7: expected_y = -ACCW'sd115;
            8: expected_y = ACCW'sd51;
            9: expected_y = ACCW'sd461;
            10: expected_y = ACCW'sd239;
            11: expected_y = ACCW'sd337;
            12: expected_y = -ACCW'sd82;
            13: expected_y = ACCW'sd90;
            14: expected_y = ACCW'sd1003;
            15: expected_y = -ACCW'sd408;
          endcase
        end
        68: begin
          case (row)
            0: expected_y = -ACCW'sd694;
            1: expected_y = ACCW'sd204;
            2: expected_y = ACCW'sd668;
            3: expected_y = ACCW'sd507;
            4: expected_y = ACCW'sd722;
            5: expected_y = ACCW'sd3;
            6: expected_y = -ACCW'sd24;
            7: expected_y = ACCW'sd1034;
            8: expected_y = -ACCW'sd393;
            9: expected_y = -ACCW'sd480;
            10: expected_y = -ACCW'sd704;
            11: expected_y = ACCW'sd432;
            12: expected_y = ACCW'sd206;
            13: expected_y = ACCW'sd454;
            14: expected_y = ACCW'sd126;
            15: expected_y = ACCW'sd145;
          endcase
        end
        69: begin
          case (row)
            0: expected_y = -ACCW'sd292;
            1: expected_y = ACCW'sd233;
            2: expected_y = -ACCW'sd166;
            3: expected_y = ACCW'sd267;
            4: expected_y = -ACCW'sd906;
            5: expected_y = -ACCW'sd90;
            6: expected_y = -ACCW'sd237;
            7: expected_y = -ACCW'sd510;
            8: expected_y = ACCW'sd734;
            9: expected_y = -ACCW'sd398;
            10: expected_y = ACCW'sd358;
            11: expected_y = ACCW'sd680;
            12: expected_y = -ACCW'sd107;
            13: expected_y = -ACCW'sd606;
            14: expected_y = -ACCW'sd171;
            15: expected_y = -ACCW'sd95;
          endcase
        end
        70: begin
          case (row)
            0: expected_y = -ACCW'sd210;
            1: expected_y = ACCW'sd722;
            2: expected_y = ACCW'sd319;
            3: expected_y = ACCW'sd105;
            4: expected_y = ACCW'sd481;
            5: expected_y = ACCW'sd233;
            6: expected_y = ACCW'sd142;
            7: expected_y = ACCW'sd1339;
            8: expected_y = ACCW'sd236;
            9: expected_y = -ACCW'sd77;
            10: expected_y = -ACCW'sd470;
            11: expected_y = -ACCW'sd655;
            12: expected_y = ACCW'sd246;
            13: expected_y = ACCW'sd361;
            14: expected_y = -ACCW'sd304;
            15: expected_y = ACCW'sd1502;
          endcase
        end
        71: begin
          case (row)
            0: expected_y = ACCW'sd25;
            1: expected_y = -ACCW'sd42;
            2: expected_y = ACCW'sd193;
            3: expected_y = ACCW'sd41;
            4: expected_y = ACCW'sd484;
            5: expected_y = ACCW'sd512;
            6: expected_y = -ACCW'sd546;
            7: expected_y = ACCW'sd466;
            8: expected_y = -ACCW'sd98;
            9: expected_y = -ACCW'sd651;
            10: expected_y = -ACCW'sd464;
            11: expected_y = -ACCW'sd871;
            12: expected_y = -ACCW'sd112;
            13: expected_y = ACCW'sd677;
            14: expected_y = -ACCW'sd613;
            15: expected_y = ACCW'sd19;
          endcase
        end
        72: begin
          case (row)
            0: expected_y = -ACCW'sd74;
            1: expected_y = ACCW'sd224;
            2: expected_y = ACCW'sd413;
            3: expected_y = -ACCW'sd94;
            4: expected_y = -ACCW'sd390;
            5: expected_y = ACCW'sd365;
            6: expected_y = -ACCW'sd363;
            7: expected_y = ACCW'sd687;
            8: expected_y = ACCW'sd303;
            9: expected_y = -ACCW'sd806;
            10: expected_y = ACCW'sd357;
            11: expected_y = -ACCW'sd120;
            12: expected_y = ACCW'sd170;
            13: expected_y = ACCW'sd340;
            14: expected_y = -ACCW'sd413;
            15: expected_y = ACCW'sd319;
          endcase
        end
        73: begin
          case (row)
            0: expected_y = ACCW'sd561;
            1: expected_y = ACCW'sd27;
            2: expected_y = -ACCW'sd130;
            3: expected_y = ACCW'sd387;
            4: expected_y = ACCW'sd575;
            5: expected_y = -ACCW'sd44;
            6: expected_y = -ACCW'sd672;
            7: expected_y = ACCW'sd54;
            8: expected_y = -ACCW'sd278;
            9: expected_y = ACCW'sd786;
            10: expected_y = ACCW'sd251;
            11: expected_y = ACCW'sd431;
            12: expected_y = -ACCW'sd371;
            13: expected_y = ACCW'sd13;
            14: expected_y = ACCW'sd12;
            15: expected_y = ACCW'sd176;
          endcase
        end
        74: begin
          case (row)
            0: expected_y = -ACCW'sd12;
            1: expected_y = ACCW'sd474;
            2: expected_y = ACCW'sd497;
            3: expected_y = ACCW'sd677;
            4: expected_y = -ACCW'sd137;
            5: expected_y = ACCW'sd379;
            6: expected_y = -ACCW'sd105;
            7: expected_y = ACCW'sd396;
            8: expected_y = ACCW'sd385;
            9: expected_y = ACCW'sd138;
            10: expected_y = ACCW'sd785;
            11: expected_y = ACCW'sd117;
            12: expected_y = ACCW'sd213;
            13: expected_y = -ACCW'sd578;
            14: expected_y = -ACCW'sd769;
            15: expected_y = ACCW'sd891;
          endcase
        end
        75: begin
          case (row)
            0: expected_y = -ACCW'sd56;
            1: expected_y = -ACCW'sd368;
            2: expected_y = -ACCW'sd328;
            3: expected_y = ACCW'sd525;
            4: expected_y = -ACCW'sd22;
            5: expected_y = -ACCW'sd372;
            6: expected_y = ACCW'sd898;
            7: expected_y = -ACCW'sd576;
            8: expected_y = ACCW'sd79;
            9: expected_y = ACCW'sd578;
            10: expected_y = -ACCW'sd53;
            11: expected_y = ACCW'sd98;
            12: expected_y = ACCW'sd487;
            13: expected_y = -ACCW'sd152;
            14: expected_y = ACCW'sd0;
            15: expected_y = ACCW'sd223;
          endcase
        end
        76: begin
          case (row)
            0: expected_y = -ACCW'sd6;
            1: expected_y = ACCW'sd493;
            2: expected_y = ACCW'sd338;
            3: expected_y = -ACCW'sd500;
            4: expected_y = -ACCW'sd289;
            5: expected_y = ACCW'sd697;
            6: expected_y = -ACCW'sd156;
            7: expected_y = ACCW'sd68;
            8: expected_y = -ACCW'sd122;
            9: expected_y = -ACCW'sd173;
            10: expected_y = ACCW'sd687;
            11: expected_y = -ACCW'sd236;
            12: expected_y = ACCW'sd272;
            13: expected_y = ACCW'sd144;
            14: expected_y = ACCW'sd224;
            15: expected_y = ACCW'sd112;
          endcase
        end
        77: begin
          case (row)
            0: expected_y = -ACCW'sd294;
            1: expected_y = ACCW'sd117;
            2: expected_y = ACCW'sd191;
            3: expected_y = ACCW'sd813;
            4: expected_y = -ACCW'sd422;
            5: expected_y = ACCW'sd328;
            6: expected_y = ACCW'sd307;
            7: expected_y = ACCW'sd389;
            8: expected_y = -ACCW'sd180;
            9: expected_y = ACCW'sd80;
            10: expected_y = -ACCW'sd712;
            11: expected_y = ACCW'sd74;
            12: expected_y = -ACCW'sd754;
            13: expected_y = ACCW'sd794;
            14: expected_y = ACCW'sd487;
            15: expected_y = ACCW'sd1064;
          endcase
        end
        78: begin
          case (row)
            0: expected_y = ACCW'sd152;
            1: expected_y = ACCW'sd147;
            2: expected_y = ACCW'sd553;
            3: expected_y = -ACCW'sd303;
            4: expected_y = ACCW'sd720;
            5: expected_y = ACCW'sd56;
            6: expected_y = ACCW'sd145;
            7: expected_y = ACCW'sd364;
            8: expected_y = ACCW'sd105;
            9: expected_y = -ACCW'sd373;
            10: expected_y = -ACCW'sd339;
            11: expected_y = ACCW'sd339;
            12: expected_y = -ACCW'sd248;
            13: expected_y = ACCW'sd152;
            14: expected_y = ACCW'sd22;
            15: expected_y = ACCW'sd677;
          endcase
        end
        79: begin
          case (row)
            0: expected_y = ACCW'sd718;
            1: expected_y = -ACCW'sd71;
            2: expected_y = -ACCW'sd262;
            3: expected_y = ACCW'sd270;
            4: expected_y = ACCW'sd332;
            5: expected_y = -ACCW'sd333;
            6: expected_y = -ACCW'sd446;
            7: expected_y = -ACCW'sd46;
            8: expected_y = -ACCW'sd738;
            9: expected_y = ACCW'sd765;
            10: expected_y = ACCW'sd68;
            11: expected_y = -ACCW'sd128;
            12: expected_y = -ACCW'sd513;
            13: expected_y = -ACCW'sd566;
            14: expected_y = -ACCW'sd872;
            15: expected_y = -ACCW'sd740;
          endcase
        end
        80: begin
          case (row)
            0: expected_y = ACCW'sd82;
            1: expected_y = ACCW'sd443;
            2: expected_y = -ACCW'sd297;
            3: expected_y = ACCW'sd476;
            4: expected_y = -ACCW'sd384;
            5: expected_y = -ACCW'sd3;
            6: expected_y = ACCW'sd448;
            7: expected_y = -ACCW'sd557;
            8: expected_y = -ACCW'sd487;
            9: expected_y = -ACCW'sd163;
            10: expected_y = -ACCW'sd611;
            11: expected_y = -ACCW'sd671;
            12: expected_y = -ACCW'sd339;
            13: expected_y = ACCW'sd41;
            14: expected_y = ACCW'sd407;
            15: expected_y = ACCW'sd175;
          endcase
        end
        81: begin
          case (row)
            0: expected_y = -ACCW'sd165;
            1: expected_y = ACCW'sd21;
            2: expected_y = ACCW'sd602;
            3: expected_y = -ACCW'sd6;
            4: expected_y = -ACCW'sd483;
            5: expected_y = ACCW'sd326;
            6: expected_y = -ACCW'sd25;
            7: expected_y = ACCW'sd465;
            8: expected_y = ACCW'sd535;
            9: expected_y = -ACCW'sd198;
            10: expected_y = ACCW'sd1208;
            11: expected_y = -ACCW'sd1059;
            12: expected_y = ACCW'sd59;
            13: expected_y = -ACCW'sd561;
            14: expected_y = -ACCW'sd1110;
            15: expected_y = ACCW'sd675;
          endcase
        end
        82: begin
          case (row)
            0: expected_y = ACCW'sd514;
            1: expected_y = -ACCW'sd436;
            2: expected_y = ACCW'sd280;
            3: expected_y = -ACCW'sd316;
            4: expected_y = -ACCW'sd24;
            5: expected_y = -ACCW'sd154;
            6: expected_y = -ACCW'sd254;
            7: expected_y = ACCW'sd208;
            8: expected_y = ACCW'sd64;
            9: expected_y = -ACCW'sd142;
            10: expected_y = -ACCW'sd513;
            11: expected_y = ACCW'sd1288;
            12: expected_y = -ACCW'sd647;
            13: expected_y = -ACCW'sd587;
            14: expected_y = ACCW'sd252;
            15: expected_y = -ACCW'sd262;
          endcase
        end
        83: begin
          case (row)
            0: expected_y = ACCW'sd492;
            1: expected_y = -ACCW'sd198;
            2: expected_y = ACCW'sd2;
            3: expected_y = ACCW'sd528;
            4: expected_y = ACCW'sd52;
            5: expected_y = -ACCW'sd259;
            6: expected_y = ACCW'sd465;
            7: expected_y = ACCW'sd16;
            8: expected_y = -ACCW'sd588;
            9: expected_y = -ACCW'sd46;
            10: expected_y = -ACCW'sd448;
            11: expected_y = ACCW'sd380;
            12: expected_y = -ACCW'sd182;
            13: expected_y = -ACCW'sd508;
            14: expected_y = ACCW'sd296;
            15: expected_y = ACCW'sd878;
          endcase
        end
        84: begin
          case (row)
            0: expected_y = -ACCW'sd435;
            1: expected_y = ACCW'sd405;
            2: expected_y = ACCW'sd345;
            3: expected_y = -ACCW'sd496;
            4: expected_y = ACCW'sd356;
            5: expected_y = ACCW'sd72;
            6: expected_y = -ACCW'sd970;
            7: expected_y = -ACCW'sd393;
            8: expected_y = ACCW'sd526;
            9: expected_y = -ACCW'sd501;
            10: expected_y = -ACCW'sd512;
            11: expected_y = ACCW'sd56;
            12: expected_y = -ACCW'sd5;
            13: expected_y = -ACCW'sd18;
            14: expected_y = -ACCW'sd277;
            15: expected_y = -ACCW'sd690;
          endcase
        end
        85: begin
          case (row)
            0: expected_y = -ACCW'sd209;
            1: expected_y = ACCW'sd184;
            2: expected_y = ACCW'sd57;
            3: expected_y = ACCW'sd771;
            4: expected_y = -ACCW'sd455;
            5: expected_y = ACCW'sd842;
            6: expected_y = -ACCW'sd95;
            7: expected_y = ACCW'sd601;
            8: expected_y = -ACCW'sd308;
            9: expected_y = ACCW'sd65;
            10: expected_y = -ACCW'sd533;
            11: expected_y = -ACCW'sd412;
            12: expected_y = ACCW'sd702;
            13: expected_y = -ACCW'sd181;
            14: expected_y = -ACCW'sd297;
            15: expected_y = ACCW'sd1163;
          endcase
        end
        86: begin
          case (row)
            0: expected_y = ACCW'sd7;
            1: expected_y = ACCW'sd236;
            2: expected_y = -ACCW'sd557;
            3: expected_y = -ACCW'sd724;
            4: expected_y = -ACCW'sd46;
            5: expected_y = -ACCW'sd141;
            6: expected_y = -ACCW'sd70;
            7: expected_y = -ACCW'sd684;
            8: expected_y = ACCW'sd1119;
            9: expected_y = ACCW'sd461;
            10: expected_y = ACCW'sd164;
            11: expected_y = ACCW'sd339;
            12: expected_y = ACCW'sd346;
            13: expected_y = -ACCW'sd175;
            14: expected_y = -ACCW'sd28;
            15: expected_y = -ACCW'sd746;
          endcase
        end
        87: begin
          case (row)
            0: expected_y = -ACCW'sd476;
            1: expected_y = -ACCW'sd155;
            2: expected_y = -ACCW'sd177;
            3: expected_y = ACCW'sd290;
            4: expected_y = ACCW'sd423;
            5: expected_y = ACCW'sd2;
            6: expected_y = ACCW'sd328;
            7: expected_y = ACCW'sd287;
            8: expected_y = -ACCW'sd333;
            9: expected_y = -ACCW'sd350;
            10: expected_y = -ACCW'sd325;
            11: expected_y = -ACCW'sd239;
            12: expected_y = -ACCW'sd407;
            13: expected_y = ACCW'sd653;
            14: expected_y = ACCW'sd404;
            15: expected_y = ACCW'sd373;
          endcase
        end
        88: begin
          case (row)
            0: expected_y = -ACCW'sd119;
            1: expected_y = ACCW'sd286;
            2: expected_y = -ACCW'sd292;
            3: expected_y = -ACCW'sd240;
            4: expected_y = -ACCW'sd73;
            5: expected_y = -ACCW'sd185;
            6: expected_y = -ACCW'sd535;
            7: expected_y = -ACCW'sd22;
            8: expected_y = ACCW'sd119;
            9: expected_y = ACCW'sd172;
            10: expected_y = -ACCW'sd470;
            11: expected_y = -ACCW'sd740;
            12: expected_y = ACCW'sd676;
            13: expected_y = -ACCW'sd653;
            14: expected_y = -ACCW'sd560;
            15: expected_y = -ACCW'sd606;
          endcase
        end
        89: begin
          case (row)
            0: expected_y = -ACCW'sd139;
            1: expected_y = ACCW'sd420;
            2: expected_y = ACCW'sd299;
            3: expected_y = -ACCW'sd831;
            4: expected_y = ACCW'sd27;
            5: expected_y = -ACCW'sd323;
            6: expected_y = -ACCW'sd885;
            7: expected_y = ACCW'sd400;
            8: expected_y = -ACCW'sd233;
            9: expected_y = -ACCW'sd627;
            10: expected_y = ACCW'sd840;
            11: expected_y = -ACCW'sd348;
            12: expected_y = ACCW'sd395;
            13: expected_y = -ACCW'sd467;
            14: expected_y = -ACCW'sd480;
            15: expected_y = ACCW'sd36;
          endcase
        end
        90: begin
          case (row)
            0: expected_y = ACCW'sd571;
            1: expected_y = -ACCW'sd213;
            2: expected_y = -ACCW'sd273;
            3: expected_y = ACCW'sd19;
            4: expected_y = -ACCW'sd155;
            5: expected_y = -ACCW'sd324;
            6: expected_y = ACCW'sd288;
            7: expected_y = -ACCW'sd134;
            8: expected_y = ACCW'sd400;
            9: expected_y = ACCW'sd767;
            10: expected_y = ACCW'sd108;
            11: expected_y = ACCW'sd179;
            12: expected_y = ACCW'sd154;
            13: expected_y = -ACCW'sd1013;
            14: expected_y = -ACCW'sd173;
            15: expected_y = -ACCW'sd433;
          endcase
        end
        91: begin
          case (row)
            0: expected_y = -ACCW'sd88;
            1: expected_y = ACCW'sd127;
            2: expected_y = -ACCW'sd72;
            3: expected_y = -ACCW'sd18;
            4: expected_y = -ACCW'sd644;
            5: expected_y = ACCW'sd643;
            6: expected_y = -ACCW'sd496;
            7: expected_y = -ACCW'sd197;
            8: expected_y = -ACCW'sd351;
            9: expected_y = -ACCW'sd186;
            10: expected_y = ACCW'sd830;
            11: expected_y = -ACCW'sd634;
            12: expected_y = ACCW'sd609;
            13: expected_y = -ACCW'sd345;
            14: expected_y = -ACCW'sd383;
            15: expected_y = ACCW'sd557;
          endcase
        end
        92: begin
          case (row)
            0: expected_y = -ACCW'sd311;
            1: expected_y = ACCW'sd1;
            2: expected_y = ACCW'sd28;
            3: expected_y = ACCW'sd176;
            4: expected_y = ACCW'sd53;
            5: expected_y = ACCW'sd417;
            6: expected_y = -ACCW'sd499;
            7: expected_y = ACCW'sd76;
            8: expected_y = -ACCW'sd249;
            9: expected_y = -ACCW'sd21;
            10: expected_y = ACCW'sd327;
            11: expected_y = -ACCW'sd530;
            12: expected_y = -ACCW'sd530;
            13: expected_y = -ACCW'sd369;
            14: expected_y = ACCW'sd153;
            15: expected_y = -ACCW'sd57;
          endcase
        end
        93: begin
          case (row)
            0: expected_y = ACCW'sd322;
            1: expected_y = -ACCW'sd80;
            2: expected_y = -ACCW'sd504;
            3: expected_y = -ACCW'sd348;
            4: expected_y = ACCW'sd3;
            5: expected_y = ACCW'sd177;
            6: expected_y = ACCW'sd380;
            7: expected_y = -ACCW'sd88;
            8: expected_y = -ACCW'sd384;
            9: expected_y = ACCW'sd193;
            10: expected_y = -ACCW'sd361;
            11: expected_y = ACCW'sd247;
            12: expected_y = ACCW'sd733;
            13: expected_y = ACCW'sd68;
            14: expected_y = -ACCW'sd28;
            15: expected_y = ACCW'sd238;
          endcase
        end
        94: begin
          case (row)
            0: expected_y = -ACCW'sd208;
            1: expected_y = ACCW'sd118;
            2: expected_y = -ACCW'sd741;
            3: expected_y = ACCW'sd71;
            4: expected_y = -ACCW'sd137;
            5: expected_y = ACCW'sd189;
            6: expected_y = -ACCW'sd365;
            7: expected_y = -ACCW'sd14;
            8: expected_y = -ACCW'sd416;
            9: expected_y = ACCW'sd324;
            10: expected_y = ACCW'sd623;
            11: expected_y = -ACCW'sd272;
            12: expected_y = ACCW'sd992;
            13: expected_y = ACCW'sd916;
            14: expected_y = ACCW'sd240;
            15: expected_y = -ACCW'sd135;
          endcase
        end
        95: begin
          case (row)
            0: expected_y = ACCW'sd16;
            1: expected_y = ACCW'sd559;
            2: expected_y = ACCW'sd337;
            3: expected_y = ACCW'sd403;
            4: expected_y = ACCW'sd223;
            5: expected_y = ACCW'sd666;
            6: expected_y = -ACCW'sd602;
            7: expected_y = ACCW'sd214;
            8: expected_y = -ACCW'sd168;
            9: expected_y = ACCW'sd189;
            10: expected_y = -ACCW'sd220;
            11: expected_y = ACCW'sd473;
            12: expected_y = -ACCW'sd13;
            13: expected_y = -ACCW'sd290;
            14: expected_y = ACCW'sd184;
            15: expected_y = -ACCW'sd53;
          endcase
        end
        96: begin
          case (row)
            0: expected_y = ACCW'sd43;
            1: expected_y = -ACCW'sd386;
            2: expected_y = -ACCW'sd205;
            3: expected_y = ACCW'sd50;
            4: expected_y = ACCW'sd458;
            5: expected_y = ACCW'sd426;
            6: expected_y = -ACCW'sd39;
            7: expected_y = ACCW'sd172;
            8: expected_y = ACCW'sd713;
            9: expected_y = ACCW'sd1013;
            10: expected_y = -ACCW'sd701;
            11: expected_y = ACCW'sd489;
            12: expected_y = -ACCW'sd215;
            13: expected_y = -ACCW'sd284;
            14: expected_y = -ACCW'sd711;
            15: expected_y = -ACCW'sd464;
          endcase
        end
        97: begin
          case (row)
            0: expected_y = ACCW'sd257;
            1: expected_y = -ACCW'sd277;
            2: expected_y = -ACCW'sd229;
            3: expected_y = -ACCW'sd347;
            4: expected_y = ACCW'sd37;
            5: expected_y = ACCW'sd229;
            6: expected_y = -ACCW'sd619;
            7: expected_y = ACCW'sd682;
            8: expected_y = ACCW'sd390;
            9: expected_y = -ACCW'sd480;
            10: expected_y = ACCW'sd95;
            11: expected_y = -ACCW'sd207;
            12: expected_y = ACCW'sd420;
            13: expected_y = ACCW'sd12;
            14: expected_y = -ACCW'sd277;
            15: expected_y = ACCW'sd263;
          endcase
        end
        98: begin
          case (row)
            0: expected_y = -ACCW'sd11;
            1: expected_y = ACCW'sd429;
            2: expected_y = -ACCW'sd95;
            3: expected_y = -ACCW'sd115;
            4: expected_y = ACCW'sd304;
            5: expected_y = ACCW'sd214;
            6: expected_y = ACCW'sd490;
            7: expected_y = ACCW'sd397;
            8: expected_y = ACCW'sd31;
            9: expected_y = ACCW'sd1229;
            10: expected_y = -ACCW'sd414;
            11: expected_y = -ACCW'sd337;
            12: expected_y = ACCW'sd51;
            13: expected_y = ACCW'sd491;
            14: expected_y = ACCW'sd1187;
            15: expected_y = -ACCW'sd440;
          endcase
        end
        99: begin
          case (row)
            0: expected_y = ACCW'sd137;
            1: expected_y = ACCW'sd53;
            2: expected_y = ACCW'sd90;
            3: expected_y = -ACCW'sd321;
            4: expected_y = -ACCW'sd533;
            5: expected_y = ACCW'sd330;
            6: expected_y = ACCW'sd30;
            7: expected_y = ACCW'sd361;
            8: expected_y = -ACCW'sd548;
            9: expected_y = -ACCW'sd409;
            10: expected_y = -ACCW'sd27;
            11: expected_y = -ACCW'sd686;
            12: expected_y = -ACCW'sd33;
            13: expected_y = ACCW'sd9;
            14: expected_y = -ACCW'sd492;
            15: expected_y = ACCW'sd523;
          endcase
        end
        100: begin
          case (row)
            0: expected_y = -ACCW'sd544;
            1: expected_y = -ACCW'sd184;
            2: expected_y = ACCW'sd956;
            3: expected_y = -ACCW'sd496;
            4: expected_y = -ACCW'sd814;
            5: expected_y = ACCW'sd947;
            6: expected_y = ACCW'sd350;
            7: expected_y = -ACCW'sd138;
            8: expected_y = -ACCW'sd34;
            9: expected_y = -ACCW'sd267;
            10: expected_y = -ACCW'sd226;
            11: expected_y = -ACCW'sd382;
            12: expected_y = -ACCW'sd45;
            13: expected_y = -ACCW'sd165;
            14: expected_y = ACCW'sd76;
            15: expected_y = ACCW'sd342;
          endcase
        end
        101: begin
          case (row)
            0: expected_y = ACCW'sd154;
            1: expected_y = ACCW'sd155;
            2: expected_y = -ACCW'sd17;
            3: expected_y = -ACCW'sd181;
            4: expected_y = ACCW'sd903;
            5: expected_y = -ACCW'sd175;
            6: expected_y = ACCW'sd17;
            7: expected_y = ACCW'sd610;
            8: expected_y = ACCW'sd494;
            9: expected_y = -ACCW'sd452;
            10: expected_y = -ACCW'sd297;
            11: expected_y = -ACCW'sd499;
            12: expected_y = -ACCW'sd816;
            13: expected_y = ACCW'sd99;
            14: expected_y = ACCW'sd432;
            15: expected_y = -ACCW'sd290;
          endcase
        end
        102: begin
          case (row)
            0: expected_y = -ACCW'sd400;
            1: expected_y = -ACCW'sd14;
            2: expected_y = ACCW'sd227;
            3: expected_y = -ACCW'sd244;
            4: expected_y = -ACCW'sd541;
            5: expected_y = ACCW'sd245;
            6: expected_y = ACCW'sd331;
            7: expected_y = -ACCW'sd228;
            8: expected_y = -ACCW'sd946;
            9: expected_y = ACCW'sd545;
            10: expected_y = ACCW'sd561;
            11: expected_y = ACCW'sd125;
            12: expected_y = ACCW'sd95;
            13: expected_y = -ACCW'sd43;
            14: expected_y = ACCW'sd430;
            15: expected_y = ACCW'sd412;
          endcase
        end
        103: begin
          case (row)
            0: expected_y = ACCW'sd165;
            1: expected_y = ACCW'sd178;
            2: expected_y = ACCW'sd28;
            3: expected_y = ACCW'sd135;
            4: expected_y = -ACCW'sd162;
            5: expected_y = -ACCW'sd206;
            6: expected_y = ACCW'sd154;
            7: expected_y = -ACCW'sd261;
            8: expected_y = ACCW'sd1055;
            9: expected_y = ACCW'sd155;
            10: expected_y = -ACCW'sd585;
            11: expected_y = ACCW'sd164;
            12: expected_y = ACCW'sd43;
            13: expected_y = -ACCW'sd1197;
            14: expected_y = -ACCW'sd541;
            15: expected_y = -ACCW'sd432;
          endcase
        end
        104: begin
          case (row)
            0: expected_y = ACCW'sd171;
            1: expected_y = -ACCW'sd241;
            2: expected_y = ACCW'sd310;
            3: expected_y = -ACCW'sd289;
            4: expected_y = ACCW'sd35;
            5: expected_y = ACCW'sd616;
            6: expected_y = -ACCW'sd195;
            7: expected_y = -ACCW'sd2;
            8: expected_y = ACCW'sd823;
            9: expected_y = ACCW'sd636;
            10: expected_y = ACCW'sd532;
            11: expected_y = ACCW'sd205;
            12: expected_y = ACCW'sd0;
            13: expected_y = -ACCW'sd632;
            14: expected_y = ACCW'sd373;
            15: expected_y = -ACCW'sd69;
          endcase
        end
        105: begin
          case (row)
            0: expected_y = -ACCW'sd274;
            1: expected_y = ACCW'sd580;
            2: expected_y = ACCW'sd891;
            3: expected_y = ACCW'sd484;
            4: expected_y = -ACCW'sd459;
            5: expected_y = ACCW'sd237;
            6: expected_y = ACCW'sd877;
            7: expected_y = ACCW'sd158;
            8: expected_y = -ACCW'sd356;
            9: expected_y = -ACCW'sd71;
            10: expected_y = -ACCW'sd147;
            11: expected_y = -ACCW'sd338;
            12: expected_y = -ACCW'sd757;
            13: expected_y = ACCW'sd102;
            14: expected_y = ACCW'sd333;
            15: expected_y = ACCW'sd354;
          endcase
        end
        106: begin
          case (row)
            0: expected_y = ACCW'sd208;
            1: expected_y = ACCW'sd75;
            2: expected_y = -ACCW'sd17;
            3: expected_y = -ACCW'sd124;
            4: expected_y = -ACCW'sd219;
            5: expected_y = ACCW'sd743;
            6: expected_y = -ACCW'sd74;
            7: expected_y = -ACCW'sd457;
            8: expected_y = -ACCW'sd527;
            9: expected_y = -ACCW'sd259;
            10: expected_y = ACCW'sd395;
            11: expected_y = ACCW'sd210;
            12: expected_y = -ACCW'sd325;
            13: expected_y = ACCW'sd363;
            14: expected_y = ACCW'sd122;
            15: expected_y = -ACCW'sd472;
          endcase
        end
        107: begin
          case (row)
            0: expected_y = ACCW'sd260;
            1: expected_y = ACCW'sd6;
            2: expected_y = -ACCW'sd398;
            3: expected_y = -ACCW'sd15;
            4: expected_y = -ACCW'sd396;
            5: expected_y = -ACCW'sd34;
            6: expected_y = -ACCW'sd464;
            7: expected_y = -ACCW'sd1061;
            8: expected_y = ACCW'sd1223;
            9: expected_y = -ACCW'sd206;
            10: expected_y = ACCW'sd213;
            11: expected_y = ACCW'sd149;
            12: expected_y = ACCW'sd347;
            13: expected_y = -ACCW'sd1100;
            14: expected_y = -ACCW'sd288;
            15: expected_y = -ACCW'sd137;
          endcase
        end
        108: begin
          case (row)
            0: expected_y = -ACCW'sd96;
            1: expected_y = -ACCW'sd470;
            2: expected_y = ACCW'sd190;
            3: expected_y = -ACCW'sd366;
            4: expected_y = -ACCW'sd378;
            5: expected_y = ACCW'sd13;
            6: expected_y = ACCW'sd86;
            7: expected_y = -ACCW'sd768;
            8: expected_y = -ACCW'sd622;
            9: expected_y = ACCW'sd448;
            10: expected_y = -ACCW'sd322;
            11: expected_y = -ACCW'sd677;
            12: expected_y = -ACCW'sd212;
            13: expected_y = -ACCW'sd108;
            14: expected_y = -ACCW'sd372;
            15: expected_y = -ACCW'sd817;
          endcase
        end
        109: begin
          case (row)
            0: expected_y = -ACCW'sd110;
            1: expected_y = ACCW'sd22;
            2: expected_y = ACCW'sd259;
            3: expected_y = -ACCW'sd269;
            4: expected_y = -ACCW'sd659;
            5: expected_y = ACCW'sd126;
            6: expected_y = ACCW'sd310;
            7: expected_y = -ACCW'sd525;
            8: expected_y = ACCW'sd135;
            9: expected_y = ACCW'sd244;
            10: expected_y = ACCW'sd1039;
            11: expected_y = -ACCW'sd1119;
            12: expected_y = ACCW'sd172;
            13: expected_y = -ACCW'sd153;
            14: expected_y = ACCW'sd57;
            15: expected_y = -ACCW'sd740;
          endcase
        end
      endcase
    end
  endfunction
  initial begin
    int errors;
    int checks;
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
    for (int r = 0; r < M; r++) begin
      if ($signed(y_direct[r*ACCW +: ACCW]) !== expected_y(0, r)) begin
        $display("DIRECT_MISMATCH tc=0 row=%0d got=%0d exp=%0d", r, $signed(y_direct[r*ACCW +: ACCW]), expected_y(0, r));
        errors++;
      end else begin
        checks++;
      end
      if ($signed(y_pair[r*ACCW +: ACCW]) !== expected_y(0, r)) begin
        $display("PAIR_MISMATCH tc=0 row=%0d got=%0d exp=%0d", r, $signed(y_pair[r*ACCW +: ACCW]), expected_y(0, r));
        errors++;
      end else begin
        checks++;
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
    for (int r = 0; r < M; r++) begin
      if ($signed(y_direct[r*ACCW +: ACCW]) !== expected_y(1, r)) begin
        $display("DIRECT_MISMATCH tc=1 row=%0d got=%0d exp=%0d", r, $signed(y_direct[r*ACCW +: ACCW]), expected_y(1, r));
        errors++;
      end else begin
        checks++;
      end
      if ($signed(y_pair[r*ACCW +: ACCW]) !== expected_y(1, r)) begin
        $display("PAIR_MISMATCH tc=1 row=%0d got=%0d exp=%0d", r, $signed(y_pair[r*ACCW +: ACCW]), expected_y(1, r));
        errors++;
      end else begin
        checks++;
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
    for (int r = 0; r < M; r++) begin
      if ($signed(y_direct[r*ACCW +: ACCW]) !== expected_y(2, r)) begin
        $display("DIRECT_MISMATCH tc=2 row=%0d got=%0d exp=%0d", r, $signed(y_direct[r*ACCW +: ACCW]), expected_y(2, r));
        errors++;
      end else begin
        checks++;
      end
      if ($signed(y_pair[r*ACCW +: ACCW]) !== expected_y(2, r)) begin
        $display("PAIR_MISMATCH tc=2 row=%0d got=%0d exp=%0d", r, $signed(y_pair[r*ACCW +: ACCW]), expected_y(2, r));
        errors++;
      end else begin
        checks++;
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
    for (int r = 0; r < M; r++) begin
      if ($signed(y_direct[r*ACCW +: ACCW]) !== expected_y(3, r)) begin
        $display("DIRECT_MISMATCH tc=3 row=%0d got=%0d exp=%0d", r, $signed(y_direct[r*ACCW +: ACCW]), expected_y(3, r));
        errors++;
      end else begin
        checks++;
      end
      if ($signed(y_pair[r*ACCW +: ACCW]) !== expected_y(3, r)) begin
        $display("PAIR_MISMATCH tc=3 row=%0d got=%0d exp=%0d", r, $signed(y_pair[r*ACCW +: ACCW]), expected_y(3, r));
        errors++;
      end else begin
        checks++;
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
    set_x(20, -63);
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
    set_x(42, 103);
    set_x(43, 0);
    set_x(44, -21);
    set_x(45, 0);
    set_x(46, 0);
    set_x(47, 0);
    set_x(48, 0);
    set_x(49, 0);
    set_x(50, -8);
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
    for (int r = 0; r < M; r++) begin
      if ($signed(y_direct[r*ACCW +: ACCW]) !== expected_y(4, r)) begin
        $display("DIRECT_MISMATCH tc=4 row=%0d got=%0d exp=%0d", r, $signed(y_direct[r*ACCW +: ACCW]), expected_y(4, r));
        errors++;
      end else begin
        checks++;
      end
      if ($signed(y_pair[r*ACCW +: ACCW]) !== expected_y(4, r)) begin
        $display("PAIR_MISMATCH tc=4 row=%0d got=%0d exp=%0d", r, $signed(y_pair[r*ACCW +: ACCW]), expected_y(4, r));
        errors++;
      end else begin
        checks++;
      end
    end
    i_x_flat = '0;
    set_x(0, 102);
    set_x(1, -6);
    set_x(2, -67);
    set_x(3, 41);
    set_x(4, -16);
    set_x(5, 112);
    set_x(6, 2);
    set_x(7, 86);
    set_x(8, 18);
    set_x(9, 0);
    set_x(10, -40);
    set_x(11, -120);
    set_x(12, 28);
    set_x(13, -19);
    set_x(14, 36);
    set_x(15, -51);
    set_x(16, -97);
    set_x(17, 105);
    set_x(18, -33);
    set_x(19, 49);
    set_x(20, 47);
    set_x(21, -4);
    set_x(22, -62);
    set_x(23, 120);
    set_x(24, -27);
    set_x(25, 75);
    set_x(26, 33);
    set_x(27, -118);
    set_x(28, 25);
    set_x(29, -51);
    set_x(30, -5);
    set_x(31, 83);
    set_x(32, -48);
    set_x(33, -51);
    set_x(34, -55);
    set_x(35, 80);
    set_x(36, -75);
    set_x(37, 83);
    set_x(38, 40);
    set_x(39, -105);
    set_x(40, 81);
    set_x(41, 87);
    set_x(42, 118);
    set_x(43, -61);
    set_x(44, -17);
    set_x(45, -7);
    set_x(46, 123);
    set_x(47, 14);
    set_x(48, 98);
    set_x(49, -33);
    set_x(50, -60);
    set_x(51, 66);
    set_x(52, -70);
    set_x(53, 33);
    set_x(54, -6);
    set_x(55, 81);
    set_x(56, 55);
    set_x(57, -110);
    set_x(58, 80);
    set_x(59, 100);
    set_x(60, -80);
    set_x(61, 79);
    set_x(62, -116);
    set_x(63, -125);
    #1;
    for (int r = 0; r < M; r++) begin
      if ($signed(y_direct[r*ACCW +: ACCW]) !== expected_y(5, r)) begin
        $display("DIRECT_MISMATCH tc=5 row=%0d got=%0d exp=%0d", r, $signed(y_direct[r*ACCW +: ACCW]), expected_y(5, r));
        errors++;
      end else begin
        checks++;
      end
      if ($signed(y_pair[r*ACCW +: ACCW]) !== expected_y(5, r)) begin
        $display("PAIR_MISMATCH tc=5 row=%0d got=%0d exp=%0d", r, $signed(y_pair[r*ACCW +: ACCW]), expected_y(5, r));
        errors++;
      end else begin
        checks++;
      end
    end
    i_x_flat = '0;
    set_x(0, 53);
    set_x(1, -9);
    set_x(2, -121);
    set_x(3, 18);
    set_x(4, -67);
    set_x(5, -36);
    set_x(6, 121);
    set_x(7, 109);
    set_x(8, -41);
    set_x(9, -67);
    set_x(10, 103);
    set_x(11, -118);
    set_x(12, 119);
    set_x(13, -71);
    set_x(14, -94);
    set_x(15, -39);
    set_x(16, 80);
    set_x(17, 74);
    set_x(18, -69);
    set_x(19, -70);
    set_x(20, 18);
    set_x(21, 37);
    set_x(22, 40);
    set_x(23, 42);
    set_x(24, 71);
    set_x(25, -56);
    set_x(26, -23);
    set_x(27, 31);
    set_x(28, 106);
    set_x(29, 50);
    set_x(30, -103);
    set_x(31, -91);
    set_x(32, 125);
    set_x(33, 49);
    set_x(34, 126);
    set_x(35, -44);
    set_x(36, 73);
    set_x(37, 88);
    set_x(38, -64);
    set_x(39, 21);
    set_x(40, 13);
    set_x(41, -107);
    set_x(42, -18);
    set_x(43, 102);
    set_x(44, -93);
    set_x(45, 37);
    set_x(46, -43);
    set_x(47, -46);
    set_x(48, 100);
    set_x(49, 94);
    set_x(50, 58);
    set_x(51, -32);
    set_x(52, 4);
    set_x(53, 19);
    set_x(54, 50);
    set_x(55, 86);
    set_x(56, 119);
    set_x(57, -63);
    set_x(58, -46);
    set_x(59, 52);
    set_x(60, 107);
    set_x(61, 37);
    set_x(62, 97);
    set_x(63, 33);
    #1;
    for (int r = 0; r < M; r++) begin
      if ($signed(y_direct[r*ACCW +: ACCW]) !== expected_y(6, r)) begin
        $display("DIRECT_MISMATCH tc=6 row=%0d got=%0d exp=%0d", r, $signed(y_direct[r*ACCW +: ACCW]), expected_y(6, r));
        errors++;
      end else begin
        checks++;
      end
      if ($signed(y_pair[r*ACCW +: ACCW]) !== expected_y(6, r)) begin
        $display("PAIR_MISMATCH tc=6 row=%0d got=%0d exp=%0d", r, $signed(y_pair[r*ACCW +: ACCW]), expected_y(6, r));
        errors++;
      end else begin
        checks++;
      end
    end
    i_x_flat = '0;
    set_x(0, 84);
    set_x(1, -9);
    set_x(2, -22);
    set_x(3, 4);
    set_x(4, -120);
    set_x(5, -100);
    set_x(6, 82);
    set_x(7, 112);
    set_x(8, 81);
    set_x(9, 119);
    set_x(10, -107);
    set_x(11, 70);
    set_x(12, 1);
    set_x(13, -87);
    set_x(14, 73);
    set_x(15, 7);
    set_x(16, 9);
    set_x(17, -45);
    set_x(18, -106);
    set_x(19, 124);
    set_x(20, 24);
    set_x(21, -82);
    set_x(22, 60);
    set_x(23, 121);
    set_x(24, 15);
    set_x(25, 45);
    set_x(26, 50);
    set_x(27, 75);
    set_x(28, -109);
    set_x(29, 58);
    set_x(30, 127);
    set_x(31, -6);
    set_x(32, -41);
    set_x(33, -98);
    set_x(34, 46);
    set_x(35, -13);
    set_x(36, -89);
    set_x(37, 125);
    set_x(38, 58);
    set_x(39, 45);
    set_x(40, 10);
    set_x(41, -23);
    set_x(42, -66);
    set_x(43, -93);
    set_x(44, 56);
    set_x(45, -125);
    set_x(46, 17);
    set_x(47, 19);
    set_x(48, 52);
    set_x(49, -70);
    set_x(50, -30);
    set_x(51, -107);
    set_x(52, 28);
    set_x(53, 125);
    set_x(54, -22);
    set_x(55, -112);
    set_x(56, 32);
    set_x(57, 81);
    set_x(58, 16);
    set_x(59, -19);
    set_x(60, 11);
    set_x(61, 64);
    set_x(62, 102);
    set_x(63, -122);
    #1;
    for (int r = 0; r < M; r++) begin
      if ($signed(y_direct[r*ACCW +: ACCW]) !== expected_y(7, r)) begin
        $display("DIRECT_MISMATCH tc=7 row=%0d got=%0d exp=%0d", r, $signed(y_direct[r*ACCW +: ACCW]), expected_y(7, r));
        errors++;
      end else begin
        checks++;
      end
      if ($signed(y_pair[r*ACCW +: ACCW]) !== expected_y(7, r)) begin
        $display("PAIR_MISMATCH tc=7 row=%0d got=%0d exp=%0d", r, $signed(y_pair[r*ACCW +: ACCW]), expected_y(7, r));
        errors++;
      end else begin
        checks++;
      end
    end
    i_x_flat = '0;
    set_x(0, -17738);
    set_x(1, -3961);
    set_x(2, 5686);
    set_x(3, -28683);
    set_x(4, -28627);
    set_x(5, -30503);
    set_x(6, 27112);
    set_x(7, 13057);
    set_x(8, -11220);
    set_x(9, -11498);
    set_x(10, -8211);
    set_x(11, 19467);
    set_x(12, -2767);
    set_x(13, 15094);
    set_x(14, -9243);
    set_x(15, 26233);
    set_x(16, -7450);
    set_x(17, -23640);
    set_x(18, 27620);
    set_x(19, -16782);
    set_x(20, -24945);
    set_x(21, 22510);
    set_x(22, -17894);
    set_x(23, 113);
    set_x(24, -561);
    set_x(25, 13309);
    set_x(26, -29163);
    set_x(27, -9187);
    set_x(28, -6106);
    set_x(29, -3856);
    set_x(30, 32531);
    set_x(31, -28469);
    set_x(32, 22950);
    set_x(33, 18699);
    set_x(34, 5014);
    set_x(35, 27806);
    set_x(36, 29458);
    set_x(37, 2235);
    set_x(38, 18952);
    set_x(39, 23067);
    set_x(40, -12693);
    set_x(41, 2386);
    set_x(42, -11385);
    set_x(43, 15753);
    set_x(44, 23322);
    set_x(45, 7795);
    set_x(46, -26582);
    set_x(47, 18854);
    set_x(48, -1113);
    set_x(49, -5351);
    set_x(50, 8884);
    set_x(51, 13389);
    set_x(52, 24946);
    set_x(53, -32604);
    set_x(54, 8438);
    set_x(55, -10774);
    set_x(56, -14358);
    set_x(57, 11226);
    set_x(58, -8004);
    set_x(59, -31226);
    set_x(60, 22672);
    set_x(61, 21829);
    set_x(62, -1053);
    set_x(63, 30930);
    #1;
    for (int r = 0; r < M; r++) begin
      if ($signed(y_direct[r*ACCW +: ACCW]) !== expected_y(8, r)) begin
        $display("DIRECT_MISMATCH tc=8 row=%0d got=%0d exp=%0d", r, $signed(y_direct[r*ACCW +: ACCW]), expected_y(8, r));
        errors++;
      end else begin
        checks++;
      end
      if ($signed(y_pair[r*ACCW +: ACCW]) !== expected_y(8, r)) begin
        $display("PAIR_MISMATCH tc=8 row=%0d got=%0d exp=%0d", r, $signed(y_pair[r*ACCW +: ACCW]), expected_y(8, r));
        errors++;
      end else begin
        checks++;
      end
    end
    i_x_flat = '0;
    set_x(0, 2326);
    set_x(1, 1890);
    set_x(2, -6307);
    set_x(3, 25678);
    set_x(4, 16165);
    set_x(5, 6641);
    set_x(6, 26619);
    set_x(7, 13037);
    set_x(8, 918);
    set_x(9, 23601);
    set_x(10, -22300);
    set_x(11, -23096);
    set_x(12, -31018);
    set_x(13, -31343);
    set_x(14, -19351);
    set_x(15, -32561);
    set_x(16, -1475);
    set_x(17, -13969);
    set_x(18, 16578);
    set_x(19, -20526);
    set_x(20, -26555);
    set_x(21, 21415);
    set_x(22, 29076);
    set_x(23, -27412);
    set_x(24, -14745);
    set_x(25, -8074);
    set_x(26, 49);
    set_x(27, 15980);
    set_x(28, -19919);
    set_x(29, 18274);
    set_x(30, 30492);
    set_x(31, 3789);
    set_x(32, 30074);
    set_x(33, 1533);
    set_x(34, 20947);
    set_x(35, -18251);
    set_x(36, -6613);
    set_x(37, -17659);
    set_x(38, 25468);
    set_x(39, 22149);
    set_x(40, 12831);
    set_x(41, 22494);
    set_x(42, -2282);
    set_x(43, 3694);
    set_x(44, -6582);
    set_x(45, -25169);
    set_x(46, 24342);
    set_x(47, 26104);
    set_x(48, -16520);
    set_x(49, 12801);
    set_x(50, 23512);
    set_x(51, -17783);
    set_x(52, -24985);
    set_x(53, -17464);
    set_x(54, 12380);
    set_x(55, -12577);
    set_x(56, -27810);
    set_x(57, 32233);
    set_x(58, 24952);
    set_x(59, 8582);
    set_x(60, 9935);
    set_x(61, -3185);
    set_x(62, -3632);
    set_x(63, -7930);
    #1;
    for (int r = 0; r < M; r++) begin
      if ($signed(y_direct[r*ACCW +: ACCW]) !== expected_y(9, r)) begin
        $display("DIRECT_MISMATCH tc=9 row=%0d got=%0d exp=%0d", r, $signed(y_direct[r*ACCW +: ACCW]), expected_y(9, r));
        errors++;
      end else begin
        checks++;
      end
      if ($signed(y_pair[r*ACCW +: ACCW]) !== expected_y(9, r)) begin
        $display("PAIR_MISMATCH tc=9 row=%0d got=%0d exp=%0d", r, $signed(y_pair[r*ACCW +: ACCW]), expected_y(9, r));
        errors++;
      end else begin
        checks++;
      end
    end
    i_x_flat = '0;
    set_x(0, 35);
    set_x(1, 123);
    set_x(2, 92);
    set_x(3, -5);
    set_x(4, -23);
    set_x(5, 13);
    set_x(6, -96);
    set_x(7, 23);
    set_x(8, 113);
    set_x(9, 21);
    set_x(10, 1);
    set_x(11, -59);
    set_x(12, 117);
    set_x(13, 31);
    set_x(14, 12);
    set_x(15, -48);
    set_x(16, 0);
    set_x(17, 94);
    set_x(18, -70);
    set_x(19, -5);
    set_x(20, 64);
    set_x(21, -46);
    set_x(22, -53);
    set_x(23, -14);
    set_x(24, 98);
    set_x(25, 76);
    set_x(26, -125);
    set_x(27, 1);
    set_x(28, -78);
    set_x(29, 14);
    set_x(30, 71);
    set_x(31, 35);
    set_x(32, 2);
    set_x(33, -40);
    set_x(34, 78);
    set_x(35, -10);
    set_x(36, -110);
    set_x(37, -111);
    set_x(38, -46);
    set_x(39, 94);
    set_x(40, 117);
    set_x(41, -7);
    set_x(42, -16);
    set_x(43, -52);
    set_x(44, -126);
    set_x(45, 29);
    set_x(46, -51);
    set_x(47, -31);
    set_x(48, -46);
    set_x(49, 32);
    set_x(50, 100);
    set_x(51, 52);
    set_x(52, 63);
    set_x(53, 73);
    set_x(54, -69);
    set_x(55, -42);
    set_x(56, -39);
    set_x(57, -15);
    set_x(58, 122);
    set_x(59, -60);
    set_x(60, -45);
    set_x(61, -53);
    set_x(62, -24);
    set_x(63, 64);
    #1;
    for (int r = 0; r < M; r++) begin
      if ($signed(y_direct[r*ACCW +: ACCW]) !== expected_y(10, r)) begin
        $display("DIRECT_MISMATCH tc=10 row=%0d got=%0d exp=%0d", r, $signed(y_direct[r*ACCW +: ACCW]), expected_y(10, r));
        errors++;
      end else begin
        checks++;
      end
      if ($signed(y_pair[r*ACCW +: ACCW]) !== expected_y(10, r)) begin
        $display("PAIR_MISMATCH tc=10 row=%0d got=%0d exp=%0d", r, $signed(y_pair[r*ACCW +: ACCW]), expected_y(10, r));
        errors++;
      end else begin
        checks++;
      end
    end
    i_x_flat = '0;
    set_x(0, -112);
    set_x(1, 117);
    set_x(2, -2);
    set_x(3, 124);
    set_x(4, 29);
    set_x(5, 65);
    set_x(6, 13);
    set_x(7, -72);
    set_x(8, -53);
    set_x(9, -75);
    set_x(10, -43);
    set_x(11, 34);
    set_x(12, 29);
    set_x(13, 68);
    set_x(14, 12);
    set_x(15, -27);
    set_x(16, 117);
    set_x(17, 90);
    set_x(18, 81);
    set_x(19, -126);
    set_x(20, -9);
    set_x(21, -21);
    set_x(22, 115);
    set_x(23, 112);
    set_x(24, 125);
    set_x(25, 38);
    set_x(26, 93);
    set_x(27, 62);
    set_x(28, -32);
    set_x(29, 116);
    set_x(30, -68);
    set_x(31, 114);
    set_x(32, -77);
    set_x(33, -55);
    set_x(34, -82);
    set_x(35, -87);
    set_x(36, -54);
    set_x(37, 5);
    set_x(38, -104);
    set_x(39, 23);
    set_x(40, -89);
    set_x(41, -110);
    set_x(42, -84);
    set_x(43, 108);
    set_x(44, -13);
    set_x(45, 9);
    set_x(46, -81);
    set_x(47, 29);
    set_x(48, -15);
    set_x(49, -123);
    set_x(50, 103);
    set_x(51, -53);
    set_x(52, -99);
    set_x(53, 114);
    set_x(54, 10);
    set_x(55, -39);
    set_x(56, -117);
    set_x(57, -46);
    set_x(58, 114);
    set_x(59, -117);
    set_x(60, -76);
    set_x(61, 6);
    set_x(62, 83);
    set_x(63, 90);
    #1;
    for (int r = 0; r < M; r++) begin
      if ($signed(y_direct[r*ACCW +: ACCW]) !== expected_y(11, r)) begin
        $display("DIRECT_MISMATCH tc=11 row=%0d got=%0d exp=%0d", r, $signed(y_direct[r*ACCW +: ACCW]), expected_y(11, r));
        errors++;
      end else begin
        checks++;
      end
      if ($signed(y_pair[r*ACCW +: ACCW]) !== expected_y(11, r)) begin
        $display("PAIR_MISMATCH tc=11 row=%0d got=%0d exp=%0d", r, $signed(y_pair[r*ACCW +: ACCW]), expected_y(11, r));
        errors++;
      end else begin
        checks++;
      end
    end
    i_x_flat = '0;
    set_x(0, 83);
    set_x(1, 83);
    set_x(2, 31);
    set_x(3, 30);
    set_x(4, -47);
    set_x(5, -98);
    set_x(6, -85);
    set_x(7, 110);
    set_x(8, 8);
    set_x(9, 24);
    set_x(10, -30);
    set_x(11, 9);
    set_x(12, -37);
    set_x(13, 86);
    set_x(14, -4);
    set_x(15, 39);
    set_x(16, 19);
    set_x(17, 56);
    set_x(18, 12);
    set_x(19, 51);
    set_x(20, 15);
    set_x(21, 112);
    set_x(22, -1);
    set_x(23, -79);
    set_x(24, 85);
    set_x(25, 86);
    set_x(26, 47);
    set_x(27, -63);
    set_x(28, -35);
    set_x(29, 4);
    set_x(30, 2);
    set_x(31, 49);
    set_x(32, -65);
    set_x(33, -21);
    set_x(34, -71);
    set_x(35, 63);
    set_x(36, -11);
    set_x(37, 21);
    set_x(38, 122);
    set_x(39, -20);
    set_x(40, 113);
    set_x(41, -38);
    set_x(42, 116);
    set_x(43, -21);
    set_x(44, 58);
    set_x(45, -46);
    set_x(46, 25);
    set_x(47, 59);
    set_x(48, 4);
    set_x(49, 84);
    set_x(50, 85);
    set_x(51, -10);
    set_x(52, -125);
    set_x(53, -22);
    set_x(54, -26);
    set_x(55, -3);
    set_x(56, -15);
    set_x(57, 103);
    set_x(58, -6);
    set_x(59, -29);
    set_x(60, -48);
    set_x(61, -37);
    set_x(62, -34);
    set_x(63, -10);
    #1;
    for (int r = 0; r < M; r++) begin
      if ($signed(y_direct[r*ACCW +: ACCW]) !== expected_y(12, r)) begin
        $display("DIRECT_MISMATCH tc=12 row=%0d got=%0d exp=%0d", r, $signed(y_direct[r*ACCW +: ACCW]), expected_y(12, r));
        errors++;
      end else begin
        checks++;
      end
      if ($signed(y_pair[r*ACCW +: ACCW]) !== expected_y(12, r)) begin
        $display("PAIR_MISMATCH tc=12 row=%0d got=%0d exp=%0d", r, $signed(y_pair[r*ACCW +: ACCW]), expected_y(12, r));
        errors++;
      end else begin
        checks++;
      end
    end
    i_x_flat = '0;
    set_x(0, 9);
    set_x(1, -62);
    set_x(2, -63);
    set_x(3, 86);
    set_x(4, -118);
    set_x(5, 42);
    set_x(6, -98);
    set_x(7, 44);
    set_x(8, 76);
    set_x(9, -75);
    set_x(10, 42);
    set_x(11, -2);
    set_x(12, -76);
    set_x(13, -98);
    set_x(14, -128);
    set_x(15, -70);
    set_x(16, 46);
    set_x(17, -23);
    set_x(18, 121);
    set_x(19, 3);
    set_x(20, -45);
    set_x(21, 82);
    set_x(22, 26);
    set_x(23, -56);
    set_x(24, -96);
    set_x(25, -90);
    set_x(26, -47);
    set_x(27, 40);
    set_x(28, -84);
    set_x(29, -42);
    set_x(30, 20);
    set_x(31, -40);
    set_x(32, -103);
    set_x(33, -6);
    set_x(34, 11);
    set_x(35, 61);
    set_x(36, -121);
    set_x(37, -111);
    set_x(38, -13);
    set_x(39, -29);
    set_x(40, 74);
    set_x(41, -23);
    set_x(42, 34);
    set_x(43, 5);
    set_x(44, -91);
    set_x(45, 73);
    set_x(46, 79);
    set_x(47, -64);
    set_x(48, 39);
    set_x(49, -1);
    set_x(50, 81);
    set_x(51, -39);
    set_x(52, -61);
    set_x(53, 59);
    set_x(54, -32);
    set_x(55, 26);
    set_x(56, -23);
    set_x(57, -8);
    set_x(58, -100);
    set_x(59, 60);
    set_x(60, -94);
    set_x(61, 23);
    set_x(62, 30);
    set_x(63, 71);
    #1;
    for (int r = 0; r < M; r++) begin
      if ($signed(y_direct[r*ACCW +: ACCW]) !== expected_y(13, r)) begin
        $display("DIRECT_MISMATCH tc=13 row=%0d got=%0d exp=%0d", r, $signed(y_direct[r*ACCW +: ACCW]), expected_y(13, r));
        errors++;
      end else begin
        checks++;
      end
      if ($signed(y_pair[r*ACCW +: ACCW]) !== expected_y(13, r)) begin
        $display("PAIR_MISMATCH tc=13 row=%0d got=%0d exp=%0d", r, $signed(y_pair[r*ACCW +: ACCW]), expected_y(13, r));
        errors++;
      end else begin
        checks++;
      end
    end
    i_x_flat = '0;
    set_x(0, 25);
    set_x(1, -20);
    set_x(2, 0);
    set_x(3, -104);
    set_x(4, -40);
    set_x(5, 52);
    set_x(6, -10);
    set_x(7, -21);
    set_x(8, 6);
    set_x(9, -120);
    set_x(10, -2);
    set_x(11, 103);
    set_x(12, 93);
    set_x(13, -68);
    set_x(14, 14);
    set_x(15, 47);
    set_x(16, 97);
    set_x(17, -112);
    set_x(18, -127);
    set_x(19, 74);
    set_x(20, 98);
    set_x(21, 26);
    set_x(22, -101);
    set_x(23, -116);
    set_x(24, -109);
    set_x(25, 107);
    set_x(26, 70);
    set_x(27, -1);
    set_x(28, 15);
    set_x(29, -115);
    set_x(30, 5);
    set_x(31, -55);
    set_x(32, 18);
    set_x(33, -116);
    set_x(34, 126);
    set_x(35, 125);
    set_x(36, 60);
    set_x(37, 62);
    set_x(38, -68);
    set_x(39, 0);
    set_x(40, 66);
    set_x(41, 112);
    set_x(42, 66);
    set_x(43, -90);
    set_x(44, 67);
    set_x(45, -33);
    set_x(46, -37);
    set_x(47, 11);
    set_x(48, 61);
    set_x(49, 39);
    set_x(50, 22);
    set_x(51, 103);
    set_x(52, 91);
    set_x(53, 6);
    set_x(54, -76);
    set_x(55, 124);
    set_x(56, -96);
    set_x(57, 45);
    set_x(58, -14);
    set_x(59, -85);
    set_x(60, 34);
    set_x(61, 7);
    set_x(62, -22);
    set_x(63, 36);
    #1;
    for (int r = 0; r < M; r++) begin
      if ($signed(y_direct[r*ACCW +: ACCW]) !== expected_y(14, r)) begin
        $display("DIRECT_MISMATCH tc=14 row=%0d got=%0d exp=%0d", r, $signed(y_direct[r*ACCW +: ACCW]), expected_y(14, r));
        errors++;
      end else begin
        checks++;
      end
      if ($signed(y_pair[r*ACCW +: ACCW]) !== expected_y(14, r)) begin
        $display("PAIR_MISMATCH tc=14 row=%0d got=%0d exp=%0d", r, $signed(y_pair[r*ACCW +: ACCW]), expected_y(14, r));
        errors++;
      end else begin
        checks++;
      end
    end
    i_x_flat = '0;
    set_x(0, 68);
    set_x(1, 102);
    set_x(2, -16);
    set_x(3, -78);
    set_x(4, -47);
    set_x(5, 53);
    set_x(6, -90);
    set_x(7, -1);
    set_x(8, 110);
    set_x(9, -126);
    set_x(10, 10);
    set_x(11, -122);
    set_x(12, -68);
    set_x(13, -69);
    set_x(14, -32);
    set_x(15, -64);
    set_x(16, 90);
    set_x(17, -92);
    set_x(18, 86);
    set_x(19, -128);
    set_x(20, -121);
    set_x(21, 87);
    set_x(22, -25);
    set_x(23, -94);
    set_x(24, 62);
    set_x(25, -1);
    set_x(26, -83);
    set_x(27, -104);
    set_x(28, 121);
    set_x(29, -72);
    set_x(30, 46);
    set_x(31, -17);
    set_x(32, 1);
    set_x(33, 30);
    set_x(34, -86);
    set_x(35, 5);
    set_x(36, -89);
    set_x(37, 97);
    set_x(38, -5);
    set_x(39, 79);
    set_x(40, 32);
    set_x(41, -124);
    set_x(42, -59);
    set_x(43, -26);
    set_x(44, 26);
    set_x(45, 29);
    set_x(46, -28);
    set_x(47, -13);
    set_x(48, 1);
    set_x(49, -110);
    set_x(50, -115);
    set_x(51, -35);
    set_x(52, -40);
    set_x(53, 46);
    set_x(54, 62);
    set_x(55, 26);
    set_x(56, -19);
    set_x(57, 1);
    set_x(58, 37);
    set_x(59, -114);
    set_x(60, 105);
    set_x(61, 33);
    set_x(62, 51);
    set_x(63, -37);
    #1;
    for (int r = 0; r < M; r++) begin
      if ($signed(y_direct[r*ACCW +: ACCW]) !== expected_y(15, r)) begin
        $display("DIRECT_MISMATCH tc=15 row=%0d got=%0d exp=%0d", r, $signed(y_direct[r*ACCW +: ACCW]), expected_y(15, r));
        errors++;
      end else begin
        checks++;
      end
      if ($signed(y_pair[r*ACCW +: ACCW]) !== expected_y(15, r)) begin
        $display("PAIR_MISMATCH tc=15 row=%0d got=%0d exp=%0d", r, $signed(y_pair[r*ACCW +: ACCW]), expected_y(15, r));
        errors++;
      end else begin
        checks++;
      end
    end
    i_x_flat = '0;
    set_x(0, -97);
    set_x(1, 90);
    set_x(2, -41);
    set_x(3, -29);
    set_x(4, 58);
    set_x(5, -127);
    set_x(6, -18);
    set_x(7, 9);
    set_x(8, 22);
    set_x(9, -36);
    set_x(10, -9);
    set_x(11, -55);
    set_x(12, -90);
    set_x(13, -13);
    set_x(14, -89);
    set_x(15, 84);
    set_x(16, 57);
    set_x(17, 35);
    set_x(18, 11);
    set_x(19, -76);
    set_x(20, -60);
    set_x(21, 6);
    set_x(22, -2);
    set_x(23, -35);
    set_x(24, 81);
    set_x(25, 116);
    set_x(26, 113);
    set_x(27, -86);
    set_x(28, 119);
    set_x(29, -25);
    set_x(30, 6);
    set_x(31, -34);
    set_x(32, 75);
    set_x(33, -23);
    set_x(34, 101);
    set_x(35, -32);
    set_x(36, 74);
    set_x(37, -42);
    set_x(38, -7);
    set_x(39, -59);
    set_x(40, -52);
    set_x(41, 40);
    set_x(42, 122);
    set_x(43, 56);
    set_x(44, -119);
    set_x(45, 30);
    set_x(46, 52);
    set_x(47, -18);
    set_x(48, 71);
    set_x(49, -106);
    set_x(50, 83);
    set_x(51, 49);
    set_x(52, -115);
    set_x(53, -62);
    set_x(54, 5);
    set_x(55, 42);
    set_x(56, 120);
    set_x(57, 0);
    set_x(58, 45);
    set_x(59, -76);
    set_x(60, -83);
    set_x(61, 15);
    set_x(62, -12);
    set_x(63, 120);
    #1;
    for (int r = 0; r < M; r++) begin
      if ($signed(y_direct[r*ACCW +: ACCW]) !== expected_y(16, r)) begin
        $display("DIRECT_MISMATCH tc=16 row=%0d got=%0d exp=%0d", r, $signed(y_direct[r*ACCW +: ACCW]), expected_y(16, r));
        errors++;
      end else begin
        checks++;
      end
      if ($signed(y_pair[r*ACCW +: ACCW]) !== expected_y(16, r)) begin
        $display("PAIR_MISMATCH tc=16 row=%0d got=%0d exp=%0d", r, $signed(y_pair[r*ACCW +: ACCW]), expected_y(16, r));
        errors++;
      end else begin
        checks++;
      end
    end
    i_x_flat = '0;
    set_x(0, -5);
    set_x(1, 50);
    set_x(2, -16);
    set_x(3, 68);
    set_x(4, 24);
    set_x(5, -86);
    set_x(6, 39);
    set_x(7, 76);
    set_x(8, -94);
    set_x(9, -122);
    set_x(10, 45);
    set_x(11, 110);
    set_x(12, -12);
    set_x(13, -111);
    set_x(14, -8);
    set_x(15, 62);
    set_x(16, -83);
    set_x(17, -118);
    set_x(18, -112);
    set_x(19, 46);
    set_x(20, 100);
    set_x(21, -45);
    set_x(22, 127);
    set_x(23, 23);
    set_x(24, -57);
    set_x(25, -15);
    set_x(26, -2);
    set_x(27, -30);
    set_x(28, -113);
    set_x(29, -25);
    set_x(30, 116);
    set_x(31, -93);
    set_x(32, -50);
    set_x(33, 13);
    set_x(34, 122);
    set_x(35, -101);
    set_x(36, -13);
    set_x(37, 94);
    set_x(38, 56);
    set_x(39, 77);
    set_x(40, -11);
    set_x(41, -53);
    set_x(42, 107);
    set_x(43, -59);
    set_x(44, 3);
    set_x(45, -12);
    set_x(46, -88);
    set_x(47, -66);
    set_x(48, -120);
    set_x(49, 68);
    set_x(50, -75);
    set_x(51, 23);
    set_x(52, 115);
    set_x(53, -111);
    set_x(54, 4);
    set_x(55, -88);
    set_x(56, -104);
    set_x(57, 110);
    set_x(58, 86);
    set_x(59, -119);
    set_x(60, 0);
    set_x(61, 46);
    set_x(62, -118);
    set_x(63, -33);
    #1;
    for (int r = 0; r < M; r++) begin
      if ($signed(y_direct[r*ACCW +: ACCW]) !== expected_y(17, r)) begin
        $display("DIRECT_MISMATCH tc=17 row=%0d got=%0d exp=%0d", r, $signed(y_direct[r*ACCW +: ACCW]), expected_y(17, r));
        errors++;
      end else begin
        checks++;
      end
      if ($signed(y_pair[r*ACCW +: ACCW]) !== expected_y(17, r)) begin
        $display("PAIR_MISMATCH tc=17 row=%0d got=%0d exp=%0d", r, $signed(y_pair[r*ACCW +: ACCW]), expected_y(17, r));
        errors++;
      end else begin
        checks++;
      end
    end
    i_x_flat = '0;
    set_x(0, 31);
    set_x(1, 59);
    set_x(2, 31);
    set_x(3, 126);
    set_x(4, -88);
    set_x(5, -103);
    set_x(6, 54);
    set_x(7, 18);
    set_x(8, 112);
    set_x(9, 107);
    set_x(10, -117);
    set_x(11, 16);
    set_x(12, 85);
    set_x(13, 127);
    set_x(14, -75);
    set_x(15, 94);
    set_x(16, -87);
    set_x(17, -51);
    set_x(18, 99);
    set_x(19, -111);
    set_x(20, -6);
    set_x(21, 111);
    set_x(22, 49);
    set_x(23, -78);
    set_x(24, 54);
    set_x(25, -62);
    set_x(26, 101);
    set_x(27, 105);
    set_x(28, -6);
    set_x(29, 56);
    set_x(30, -87);
    set_x(31, -87);
    set_x(32, -16);
    set_x(33, 124);
    set_x(34, 28);
    set_x(35, -26);
    set_x(36, 18);
    set_x(37, 80);
    set_x(38, -56);
    set_x(39, -54);
    set_x(40, 10);
    set_x(41, -109);
    set_x(42, -48);
    set_x(43, -35);
    set_x(44, 80);
    set_x(45, 76);
    set_x(46, 123);
    set_x(47, 16);
    set_x(48, 106);
    set_x(49, 92);
    set_x(50, -35);
    set_x(51, 111);
    set_x(52, -17);
    set_x(53, -89);
    set_x(54, -122);
    set_x(55, 82);
    set_x(56, 120);
    set_x(57, 38);
    set_x(58, -12);
    set_x(59, -121);
    set_x(60, 26);
    set_x(61, -75);
    set_x(62, 56);
    set_x(63, -27);
    #1;
    for (int r = 0; r < M; r++) begin
      if ($signed(y_direct[r*ACCW +: ACCW]) !== expected_y(18, r)) begin
        $display("DIRECT_MISMATCH tc=18 row=%0d got=%0d exp=%0d", r, $signed(y_direct[r*ACCW +: ACCW]), expected_y(18, r));
        errors++;
      end else begin
        checks++;
      end
      if ($signed(y_pair[r*ACCW +: ACCW]) !== expected_y(18, r)) begin
        $display("PAIR_MISMATCH tc=18 row=%0d got=%0d exp=%0d", r, $signed(y_pair[r*ACCW +: ACCW]), expected_y(18, r));
        errors++;
      end else begin
        checks++;
      end
    end
    i_x_flat = '0;
    set_x(0, 101);
    set_x(1, 30);
    set_x(2, 2);
    set_x(3, 127);
    set_x(4, 78);
    set_x(5, -122);
    set_x(6, -119);
    set_x(7, 109);
    set_x(8, 85);
    set_x(9, -67);
    set_x(10, 87);
    set_x(11, -18);
    set_x(12, 99);
    set_x(13, 57);
    set_x(14, 117);
    set_x(15, 62);
    set_x(16, 88);
    set_x(17, -87);
    set_x(18, -49);
    set_x(19, 35);
    set_x(20, -115);
    set_x(21, 3);
    set_x(22, -53);
    set_x(23, 99);
    set_x(24, -35);
    set_x(25, -50);
    set_x(26, 28);
    set_x(27, 56);
    set_x(28, -92);
    set_x(29, -95);
    set_x(30, -122);
    set_x(31, 19);
    set_x(32, 90);
    set_x(33, -49);
    set_x(34, 47);
    set_x(35, 57);
    set_x(36, 99);
    set_x(37, -15);
    set_x(38, 49);
    set_x(39, -17);
    set_x(40, -102);
    set_x(41, -53);
    set_x(42, 80);
    set_x(43, -101);
    set_x(44, -94);
    set_x(45, -14);
    set_x(46, -118);
    set_x(47, -53);
    set_x(48, 37);
    set_x(49, -8);
    set_x(50, -52);
    set_x(51, 116);
    set_x(52, -79);
    set_x(53, 16);
    set_x(54, 30);
    set_x(55, 34);
    set_x(56, 22);
    set_x(57, -83);
    set_x(58, 39);
    set_x(59, -109);
    set_x(60, 6);
    set_x(61, 82);
    set_x(62, 27);
    set_x(63, 84);
    #1;
    for (int r = 0; r < M; r++) begin
      if ($signed(y_direct[r*ACCW +: ACCW]) !== expected_y(19, r)) begin
        $display("DIRECT_MISMATCH tc=19 row=%0d got=%0d exp=%0d", r, $signed(y_direct[r*ACCW +: ACCW]), expected_y(19, r));
        errors++;
      end else begin
        checks++;
      end
      if ($signed(y_pair[r*ACCW +: ACCW]) !== expected_y(19, r)) begin
        $display("PAIR_MISMATCH tc=19 row=%0d got=%0d exp=%0d", r, $signed(y_pair[r*ACCW +: ACCW]), expected_y(19, r));
        errors++;
      end else begin
        checks++;
      end
    end
    i_x_flat = '0;
    set_x(0, 76);
    set_x(1, 93);
    set_x(2, -38);
    set_x(3, -75);
    set_x(4, 104);
    set_x(5, 57);
    set_x(6, 124);
    set_x(7, -125);
    set_x(8, 112);
    set_x(9, -46);
    set_x(10, -28);
    set_x(11, 17);
    set_x(12, 37);
    set_x(13, -98);
    set_x(14, 26);
    set_x(15, 4);
    set_x(16, -71);
    set_x(17, 20);
    set_x(18, -103);
    set_x(19, 75);
    set_x(20, -45);
    set_x(21, 126);
    set_x(22, -9);
    set_x(23, 63);
    set_x(24, 109);
    set_x(25, 19);
    set_x(26, -18);
    set_x(27, -77);
    set_x(28, -111);
    set_x(29, -9);
    set_x(30, -50);
    set_x(31, -71);
    set_x(32, 76);
    set_x(33, 116);
    set_x(34, 39);
    set_x(35, -110);
    set_x(36, 8);
    set_x(37, 17);
    set_x(38, 3);
    set_x(39, -118);
    set_x(40, -101);
    set_x(41, -50);
    set_x(42, 91);
    set_x(43, -9);
    set_x(44, -116);
    set_x(45, -59);
    set_x(46, -43);
    set_x(47, 88);
    set_x(48, -39);
    set_x(49, -56);
    set_x(50, -72);
    set_x(51, -82);
    set_x(52, 85);
    set_x(53, -19);
    set_x(54, 123);
    set_x(55, -18);
    set_x(56, 37);
    set_x(57, -27);
    set_x(58, 51);
    set_x(59, -29);
    set_x(60, 38);
    set_x(61, 10);
    set_x(62, -8);
    set_x(63, 112);
    #1;
    for (int r = 0; r < M; r++) begin
      if ($signed(y_direct[r*ACCW +: ACCW]) !== expected_y(20, r)) begin
        $display("DIRECT_MISMATCH tc=20 row=%0d got=%0d exp=%0d", r, $signed(y_direct[r*ACCW +: ACCW]), expected_y(20, r));
        errors++;
      end else begin
        checks++;
      end
      if ($signed(y_pair[r*ACCW +: ACCW]) !== expected_y(20, r)) begin
        $display("PAIR_MISMATCH tc=20 row=%0d got=%0d exp=%0d", r, $signed(y_pair[r*ACCW +: ACCW]), expected_y(20, r));
        errors++;
      end else begin
        checks++;
      end
    end
    i_x_flat = '0;
    set_x(0, 12);
    set_x(1, 101);
    set_x(2, -49);
    set_x(3, 59);
    set_x(4, 82);
    set_x(5, -82);
    set_x(6, -42);
    set_x(7, -25);
    set_x(8, 56);
    set_x(9, 83);
    set_x(10, -112);
    set_x(11, 24);
    set_x(12, -1);
    set_x(13, 68);
    set_x(14, -117);
    set_x(15, 73);
    set_x(16, -115);
    set_x(17, -36);
    set_x(18, 92);
    set_x(19, -47);
    set_x(20, -104);
    set_x(21, -95);
    set_x(22, 29);
    set_x(23, 94);
    set_x(24, 111);
    set_x(25, -46);
    set_x(26, -99);
    set_x(27, -71);
    set_x(28, 62);
    set_x(29, 80);
    set_x(30, -57);
    set_x(31, -89);
    set_x(32, 75);
    set_x(33, 77);
    set_x(34, -102);
    set_x(35, 113);
    set_x(36, 2);
    set_x(37, 57);
    set_x(38, 12);
    set_x(39, -90);
    set_x(40, 32);
    set_x(41, -48);
    set_x(42, 14);
    set_x(43, 99);
    set_x(44, 59);
    set_x(45, 103);
    set_x(46, 15);
    set_x(47, 57);
    set_x(48, -55);
    set_x(49, 1);
    set_x(50, 23);
    set_x(51, -69);
    set_x(52, 27);
    set_x(53, -48);
    set_x(54, 123);
    set_x(55, -62);
    set_x(56, -36);
    set_x(57, 29);
    set_x(58, 87);
    set_x(59, 33);
    set_x(60, -94);
    set_x(61, 109);
    set_x(62, -70);
    set_x(63, -21);
    #1;
    for (int r = 0; r < M; r++) begin
      if ($signed(y_direct[r*ACCW +: ACCW]) !== expected_y(21, r)) begin
        $display("DIRECT_MISMATCH tc=21 row=%0d got=%0d exp=%0d", r, $signed(y_direct[r*ACCW +: ACCW]), expected_y(21, r));
        errors++;
      end else begin
        checks++;
      end
      if ($signed(y_pair[r*ACCW +: ACCW]) !== expected_y(21, r)) begin
        $display("PAIR_MISMATCH tc=21 row=%0d got=%0d exp=%0d", r, $signed(y_pair[r*ACCW +: ACCW]), expected_y(21, r));
        errors++;
      end else begin
        checks++;
      end
    end
    i_x_flat = '0;
    set_x(0, -35);
    set_x(1, 104);
    set_x(2, -44);
    set_x(3, 102);
    set_x(4, -101);
    set_x(5, 9);
    set_x(6, -97);
    set_x(7, 2);
    set_x(8, -100);
    set_x(9, 81);
    set_x(10, 24);
    set_x(11, -6);
    set_x(12, 82);
    set_x(13, -114);
    set_x(14, 84);
    set_x(15, -127);
    set_x(16, 56);
    set_x(17, 7);
    set_x(18, -15);
    set_x(19, -8);
    set_x(20, -10);
    set_x(21, 61);
    set_x(22, 52);
    set_x(23, -36);
    set_x(24, -75);
    set_x(25, 102);
    set_x(26, 2);
    set_x(27, -45);
    set_x(28, 116);
    set_x(29, -22);
    set_x(30, 68);
    set_x(31, -50);
    set_x(32, 104);
    set_x(33, 44);
    set_x(34, 77);
    set_x(35, 11);
    set_x(36, -100);
    set_x(37, 16);
    set_x(38, -24);
    set_x(39, -101);
    set_x(40, -12);
    set_x(41, 58);
    set_x(42, -39);
    set_x(43, -16);
    set_x(44, 83);
    set_x(45, 51);
    set_x(46, -119);
    set_x(47, -22);
    set_x(48, -39);
    set_x(49, -37);
    set_x(50, -40);
    set_x(51, -81);
    set_x(52, 75);
    set_x(53, 21);
    set_x(54, -117);
    set_x(55, -22);
    set_x(56, -108);
    set_x(57, -95);
    set_x(58, 32);
    set_x(59, -35);
    set_x(60, -14);
    set_x(61, -30);
    set_x(62, 15);
    set_x(63, 22);
    #1;
    for (int r = 0; r < M; r++) begin
      if ($signed(y_direct[r*ACCW +: ACCW]) !== expected_y(22, r)) begin
        $display("DIRECT_MISMATCH tc=22 row=%0d got=%0d exp=%0d", r, $signed(y_direct[r*ACCW +: ACCW]), expected_y(22, r));
        errors++;
      end else begin
        checks++;
      end
      if ($signed(y_pair[r*ACCW +: ACCW]) !== expected_y(22, r)) begin
        $display("PAIR_MISMATCH tc=22 row=%0d got=%0d exp=%0d", r, $signed(y_pair[r*ACCW +: ACCW]), expected_y(22, r));
        errors++;
      end else begin
        checks++;
      end
    end
    i_x_flat = '0;
    set_x(0, -109);
    set_x(1, 101);
    set_x(2, 64);
    set_x(3, -11);
    set_x(4, 68);
    set_x(5, -111);
    set_x(6, -48);
    set_x(7, 90);
    set_x(8, -25);
    set_x(9, -77);
    set_x(10, -37);
    set_x(11, 35);
    set_x(12, -114);
    set_x(13, -44);
    set_x(14, 92);
    set_x(15, 117);
    set_x(16, 43);
    set_x(17, -11);
    set_x(18, -112);
    set_x(19, -76);
    set_x(20, 88);
    set_x(21, -102);
    set_x(22, 22);
    set_x(23, 90);
    set_x(24, 71);
    set_x(25, -120);
    set_x(26, 34);
    set_x(27, 39);
    set_x(28, -26);
    set_x(29, -51);
    set_x(30, -55);
    set_x(31, -82);
    set_x(32, -33);
    set_x(33, 80);
    set_x(34, -49);
    set_x(35, 104);
    set_x(36, 45);
    set_x(37, 119);
    set_x(38, -34);
    set_x(39, 95);
    set_x(40, 115);
    set_x(41, -24);
    set_x(42, -56);
    set_x(43, 71);
    set_x(44, 64);
    set_x(45, -47);
    set_x(46, 95);
    set_x(47, 4);
    set_x(48, -44);
    set_x(49, -41);
    set_x(50, 40);
    set_x(51, 23);
    set_x(52, 11);
    set_x(53, 24);
    set_x(54, 124);
    set_x(55, 54);
    set_x(56, 26);
    set_x(57, -128);
    set_x(58, 25);
    set_x(59, 48);
    set_x(60, -7);
    set_x(61, 30);
    set_x(62, 62);
    set_x(63, 20);
    #1;
    for (int r = 0; r < M; r++) begin
      if ($signed(y_direct[r*ACCW +: ACCW]) !== expected_y(23, r)) begin
        $display("DIRECT_MISMATCH tc=23 row=%0d got=%0d exp=%0d", r, $signed(y_direct[r*ACCW +: ACCW]), expected_y(23, r));
        errors++;
      end else begin
        checks++;
      end
      if ($signed(y_pair[r*ACCW +: ACCW]) !== expected_y(23, r)) begin
        $display("PAIR_MISMATCH tc=23 row=%0d got=%0d exp=%0d", r, $signed(y_pair[r*ACCW +: ACCW]), expected_y(23, r));
        errors++;
      end else begin
        checks++;
      end
    end
    i_x_flat = '0;
    set_x(0, -117);
    set_x(1, -60);
    set_x(2, -16);
    set_x(3, 38);
    set_x(4, 38);
    set_x(5, 80);
    set_x(6, 123);
    set_x(7, -24);
    set_x(8, -6);
    set_x(9, 126);
    set_x(10, -95);
    set_x(11, 14);
    set_x(12, -72);
    set_x(13, 83);
    set_x(14, 47);
    set_x(15, -44);
    set_x(16, -100);
    set_x(17, -46);
    set_x(18, -14);
    set_x(19, -38);
    set_x(20, 5);
    set_x(21, -35);
    set_x(22, 91);
    set_x(23, -65);
    set_x(24, -15);
    set_x(25, -13);
    set_x(26, 21);
    set_x(27, 108);
    set_x(28, -48);
    set_x(29, -31);
    set_x(30, 51);
    set_x(31, 85);
    set_x(32, -28);
    set_x(33, 33);
    set_x(34, -77);
    set_x(35, 51);
    set_x(36, -49);
    set_x(37, 52);
    set_x(38, 98);
    set_x(39, 69);
    set_x(40, 21);
    set_x(41, 116);
    set_x(42, -28);
    set_x(43, -87);
    set_x(44, 17);
    set_x(45, 72);
    set_x(46, 71);
    set_x(47, -55);
    set_x(48, -14);
    set_x(49, -47);
    set_x(50, 122);
    set_x(51, 39);
    set_x(52, -79);
    set_x(53, 2);
    set_x(54, 60);
    set_x(55, 65);
    set_x(56, -108);
    set_x(57, 51);
    set_x(58, -98);
    set_x(59, -113);
    set_x(60, -81);
    set_x(61, 97);
    set_x(62, -9);
    set_x(63, 117);
    #1;
    for (int r = 0; r < M; r++) begin
      if ($signed(y_direct[r*ACCW +: ACCW]) !== expected_y(24, r)) begin
        $display("DIRECT_MISMATCH tc=24 row=%0d got=%0d exp=%0d", r, $signed(y_direct[r*ACCW +: ACCW]), expected_y(24, r));
        errors++;
      end else begin
        checks++;
      end
      if ($signed(y_pair[r*ACCW +: ACCW]) !== expected_y(24, r)) begin
        $display("PAIR_MISMATCH tc=24 row=%0d got=%0d exp=%0d", r, $signed(y_pair[r*ACCW +: ACCW]), expected_y(24, r));
        errors++;
      end else begin
        checks++;
      end
    end
    i_x_flat = '0;
    set_x(0, -39);
    set_x(1, -127);
    set_x(2, -1);
    set_x(3, 51);
    set_x(4, 116);
    set_x(5, 115);
    set_x(6, 11);
    set_x(7, 90);
    set_x(8, -97);
    set_x(9, 45);
    set_x(10, 82);
    set_x(11, 47);
    set_x(12, -22);
    set_x(13, 74);
    set_x(14, -44);
    set_x(15, -97);
    set_x(16, 43);
    set_x(17, 114);
    set_x(18, -60);
    set_x(19, 8);
    set_x(20, 64);
    set_x(21, -69);
    set_x(22, -85);
    set_x(23, -60);
    set_x(24, -27);
    set_x(25, 127);
    set_x(26, 37);
    set_x(27, 101);
    set_x(28, -26);
    set_x(29, 29);
    set_x(30, 50);
    set_x(31, -34);
    set_x(32, -12);
    set_x(33, 55);
    set_x(34, -34);
    set_x(35, -87);
    set_x(36, -9);
    set_x(37, -105);
    set_x(38, -27);
    set_x(39, 26);
    set_x(40, -64);
    set_x(41, 26);
    set_x(42, -67);
    set_x(43, 11);
    set_x(44, -80);
    set_x(45, 30);
    set_x(46, 5);
    set_x(47, -120);
    set_x(48, 31);
    set_x(49, -90);
    set_x(50, -37);
    set_x(51, -12);
    set_x(52, 65);
    set_x(53, 22);
    set_x(54, 18);
    set_x(55, 125);
    set_x(56, 91);
    set_x(57, 84);
    set_x(58, 36);
    set_x(59, -99);
    set_x(60, 32);
    set_x(61, -125);
    set_x(62, 62);
    set_x(63, -30);
    #1;
    for (int r = 0; r < M; r++) begin
      if ($signed(y_direct[r*ACCW +: ACCW]) !== expected_y(25, r)) begin
        $display("DIRECT_MISMATCH tc=25 row=%0d got=%0d exp=%0d", r, $signed(y_direct[r*ACCW +: ACCW]), expected_y(25, r));
        errors++;
      end else begin
        checks++;
      end
      if ($signed(y_pair[r*ACCW +: ACCW]) !== expected_y(25, r)) begin
        $display("PAIR_MISMATCH tc=25 row=%0d got=%0d exp=%0d", r, $signed(y_pair[r*ACCW +: ACCW]), expected_y(25, r));
        errors++;
      end else begin
        checks++;
      end
    end
    i_x_flat = '0;
    set_x(0, -92);
    set_x(1, -46);
    set_x(2, 77);
    set_x(3, -27);
    set_x(4, -62);
    set_x(5, -59);
    set_x(6, -75);
    set_x(7, -39);
    set_x(8, 70);
    set_x(9, 12);
    set_x(10, 120);
    set_x(11, -126);
    set_x(12, -70);
    set_x(13, 75);
    set_x(14, -25);
    set_x(15, 54);
    set_x(16, -24);
    set_x(17, 37);
    set_x(18, 127);
    set_x(19, 51);
    set_x(20, 53);
    set_x(21, -78);
    set_x(22, 13);
    set_x(23, 42);
    set_x(24, 9);
    set_x(25, 64);
    set_x(26, 22);
    set_x(27, -40);
    set_x(28, -12);
    set_x(29, 119);
    set_x(30, -49);
    set_x(31, -20);
    set_x(32, -65);
    set_x(33, -17);
    set_x(34, 9);
    set_x(35, 123);
    set_x(36, 0);
    set_x(37, -66);
    set_x(38, 29);
    set_x(39, 85);
    set_x(40, 70);
    set_x(41, 9);
    set_x(42, 15);
    set_x(43, 114);
    set_x(44, 26);
    set_x(45, -23);
    set_x(46, 36);
    set_x(47, 49);
    set_x(48, -102);
    set_x(49, -34);
    set_x(50, 80);
    set_x(51, 44);
    set_x(52, -123);
    set_x(53, -126);
    set_x(54, -91);
    set_x(55, 42);
    set_x(56, 119);
    set_x(57, 31);
    set_x(58, 123);
    set_x(59, 126);
    set_x(60, 50);
    set_x(61, 38);
    set_x(62, -69);
    set_x(63, -8);
    #1;
    for (int r = 0; r < M; r++) begin
      if ($signed(y_direct[r*ACCW +: ACCW]) !== expected_y(26, r)) begin
        $display("DIRECT_MISMATCH tc=26 row=%0d got=%0d exp=%0d", r, $signed(y_direct[r*ACCW +: ACCW]), expected_y(26, r));
        errors++;
      end else begin
        checks++;
      end
      if ($signed(y_pair[r*ACCW +: ACCW]) !== expected_y(26, r)) begin
        $display("PAIR_MISMATCH tc=26 row=%0d got=%0d exp=%0d", r, $signed(y_pair[r*ACCW +: ACCW]), expected_y(26, r));
        errors++;
      end else begin
        checks++;
      end
    end
    i_x_flat = '0;
    set_x(0, 121);
    set_x(1, -26);
    set_x(2, -11);
    set_x(3, 89);
    set_x(4, -26);
    set_x(5, 110);
    set_x(6, 16);
    set_x(7, 106);
    set_x(8, -116);
    set_x(9, -118);
    set_x(10, 61);
    set_x(11, 99);
    set_x(12, 127);
    set_x(13, -101);
    set_x(14, -34);
    set_x(15, -64);
    set_x(16, 106);
    set_x(17, -55);
    set_x(18, 54);
    set_x(19, 127);
    set_x(20, -33);
    set_x(21, 101);
    set_x(22, -81);
    set_x(23, 3);
    set_x(24, 7);
    set_x(25, -76);
    set_x(26, 120);
    set_x(27, -86);
    set_x(28, 67);
    set_x(29, 39);
    set_x(30, -15);
    set_x(31, 95);
    set_x(32, -33);
    set_x(33, -63);
    set_x(34, -93);
    set_x(35, -31);
    set_x(36, 42);
    set_x(37, 12);
    set_x(38, 84);
    set_x(39, -84);
    set_x(40, 98);
    set_x(41, -74);
    set_x(42, -112);
    set_x(43, 47);
    set_x(44, 45);
    set_x(45, 111);
    set_x(46, 23);
    set_x(47, 27);
    set_x(48, -89);
    set_x(49, -80);
    set_x(50, 61);
    set_x(51, -68);
    set_x(52, 33);
    set_x(53, 112);
    set_x(54, -78);
    set_x(55, -38);
    set_x(56, 80);
    set_x(57, 39);
    set_x(58, -66);
    set_x(59, 78);
    set_x(60, 64);
    set_x(61, -104);
    set_x(62, 4);
    set_x(63, 41);
    #1;
    for (int r = 0; r < M; r++) begin
      if ($signed(y_direct[r*ACCW +: ACCW]) !== expected_y(27, r)) begin
        $display("DIRECT_MISMATCH tc=27 row=%0d got=%0d exp=%0d", r, $signed(y_direct[r*ACCW +: ACCW]), expected_y(27, r));
        errors++;
      end else begin
        checks++;
      end
      if ($signed(y_pair[r*ACCW +: ACCW]) !== expected_y(27, r)) begin
        $display("PAIR_MISMATCH tc=27 row=%0d got=%0d exp=%0d", r, $signed(y_pair[r*ACCW +: ACCW]), expected_y(27, r));
        errors++;
      end else begin
        checks++;
      end
    end
    i_x_flat = '0;
    set_x(0, 24);
    set_x(1, 82);
    set_x(2, 83);
    set_x(3, -95);
    set_x(4, 64);
    set_x(5, 78);
    set_x(6, -36);
    set_x(7, -34);
    set_x(8, -96);
    set_x(9, -85);
    set_x(10, 58);
    set_x(11, -78);
    set_x(12, 66);
    set_x(13, -113);
    set_x(14, -59);
    set_x(15, 57);
    set_x(16, 118);
    set_x(17, -127);
    set_x(18, 121);
    set_x(19, -60);
    set_x(20, 46);
    set_x(21, 80);
    set_x(22, -72);
    set_x(23, 14);
    set_x(24, -128);
    set_x(25, 57);
    set_x(26, -100);
    set_x(27, 33);
    set_x(28, -24);
    set_x(29, 34);
    set_x(30, -117);
    set_x(31, -59);
    set_x(32, -67);
    set_x(33, 19);
    set_x(34, 22);
    set_x(35, -85);
    set_x(36, 88);
    set_x(37, -83);
    set_x(38, 119);
    set_x(39, 97);
    set_x(40, -37);
    set_x(41, 107);
    set_x(42, -39);
    set_x(43, 70);
    set_x(44, -68);
    set_x(45, 34);
    set_x(46, 13);
    set_x(47, -41);
    set_x(48, -28);
    set_x(49, 73);
    set_x(50, -37);
    set_x(51, -72);
    set_x(52, -23);
    set_x(53, 18);
    set_x(54, 26);
    set_x(55, -50);
    set_x(56, -73);
    set_x(57, -60);
    set_x(58, -91);
    set_x(59, -43);
    set_x(60, -48);
    set_x(61, -21);
    set_x(62, -67);
    set_x(63, 36);
    #1;
    for (int r = 0; r < M; r++) begin
      if ($signed(y_direct[r*ACCW +: ACCW]) !== expected_y(28, r)) begin
        $display("DIRECT_MISMATCH tc=28 row=%0d got=%0d exp=%0d", r, $signed(y_direct[r*ACCW +: ACCW]), expected_y(28, r));
        errors++;
      end else begin
        checks++;
      end
      if ($signed(y_pair[r*ACCW +: ACCW]) !== expected_y(28, r)) begin
        $display("PAIR_MISMATCH tc=28 row=%0d got=%0d exp=%0d", r, $signed(y_pair[r*ACCW +: ACCW]), expected_y(28, r));
        errors++;
      end else begin
        checks++;
      end
    end
    i_x_flat = '0;
    set_x(0, -112);
    set_x(1, -126);
    set_x(2, 44);
    set_x(3, -85);
    set_x(4, 70);
    set_x(5, 79);
    set_x(6, -119);
    set_x(7, -79);
    set_x(8, 37);
    set_x(9, -89);
    set_x(10, -122);
    set_x(11, 94);
    set_x(12, 96);
    set_x(13, -27);
    set_x(14, -32);
    set_x(15, -97);
    set_x(16, 26);
    set_x(17, -78);
    set_x(18, 70);
    set_x(19, -116);
    set_x(20, -69);
    set_x(21, -15);
    set_x(22, 25);
    set_x(23, -121);
    set_x(24, 73);
    set_x(25, 27);
    set_x(26, -69);
    set_x(27, 66);
    set_x(28, -71);
    set_x(29, 79);
    set_x(30, -121);
    set_x(31, 14);
    set_x(32, 81);
    set_x(33, -46);
    set_x(34, 60);
    set_x(35, 7);
    set_x(36, -32);
    set_x(37, -10);
    set_x(38, -63);
    set_x(39, 5);
    set_x(40, -45);
    set_x(41, -57);
    set_x(42, 117);
    set_x(43, -17);
    set_x(44, -32);
    set_x(45, 99);
    set_x(46, 47);
    set_x(47, 63);
    set_x(48, 95);
    set_x(49, -75);
    set_x(50, 44);
    set_x(51, 17);
    set_x(52, 40);
    set_x(53, -71);
    set_x(54, -77);
    set_x(55, -83);
    set_x(56, 127);
    set_x(57, -77);
    set_x(58, 71);
    set_x(59, -81);
    set_x(60, -63);
    set_x(61, 76);
    set_x(62, -35);
    set_x(63, 99);
    #1;
    for (int r = 0; r < M; r++) begin
      if ($signed(y_direct[r*ACCW +: ACCW]) !== expected_y(29, r)) begin
        $display("DIRECT_MISMATCH tc=29 row=%0d got=%0d exp=%0d", r, $signed(y_direct[r*ACCW +: ACCW]), expected_y(29, r));
        errors++;
      end else begin
        checks++;
      end
      if ($signed(y_pair[r*ACCW +: ACCW]) !== expected_y(29, r)) begin
        $display("PAIR_MISMATCH tc=29 row=%0d got=%0d exp=%0d", r, $signed(y_pair[r*ACCW +: ACCW]), expected_y(29, r));
        errors++;
      end else begin
        checks++;
      end
    end
    i_x_flat = '0;
    set_x(0, -19);
    set_x(1, -65);
    set_x(2, -91);
    set_x(3, 76);
    set_x(4, -51);
    set_x(5, -87);
    set_x(6, 113);
    set_x(7, 38);
    set_x(8, -31);
    set_x(9, -82);
    set_x(10, 102);
    set_x(11, 69);
    set_x(12, 31);
    set_x(13, 17);
    set_x(14, 37);
    set_x(15, -82);
    set_x(16, 112);
    set_x(17, -12);
    set_x(18, -94);
    set_x(19, -85);
    set_x(20, 103);
    set_x(21, -41);
    set_x(22, -12);
    set_x(23, 99);
    set_x(24, -20);
    set_x(25, -115);
    set_x(26, -30);
    set_x(27, 77);
    set_x(28, -67);
    set_x(29, 29);
    set_x(30, -94);
    set_x(31, 6);
    set_x(32, -3);
    set_x(33, -77);
    set_x(34, 116);
    set_x(35, -80);
    set_x(36, 70);
    set_x(37, 111);
    set_x(38, 88);
    set_x(39, 12);
    set_x(40, -94);
    set_x(41, -28);
    set_x(42, -60);
    set_x(43, -3);
    set_x(44, 109);
    set_x(45, -118);
    set_x(46, 78);
    set_x(47, -7);
    set_x(48, -79);
    set_x(49, -61);
    set_x(50, -127);
    set_x(51, -2);
    set_x(52, 114);
    set_x(53, -39);
    set_x(54, 42);
    set_x(55, -33);
    set_x(56, -96);
    set_x(57, -16);
    set_x(58, -5);
    set_x(59, -47);
    set_x(60, -64);
    set_x(61, -54);
    set_x(62, 90);
    set_x(63, 121);
    #1;
    for (int r = 0; r < M; r++) begin
      if ($signed(y_direct[r*ACCW +: ACCW]) !== expected_y(30, r)) begin
        $display("DIRECT_MISMATCH tc=30 row=%0d got=%0d exp=%0d", r, $signed(y_direct[r*ACCW +: ACCW]), expected_y(30, r));
        errors++;
      end else begin
        checks++;
      end
      if ($signed(y_pair[r*ACCW +: ACCW]) !== expected_y(30, r)) begin
        $display("PAIR_MISMATCH tc=30 row=%0d got=%0d exp=%0d", r, $signed(y_pair[r*ACCW +: ACCW]), expected_y(30, r));
        errors++;
      end else begin
        checks++;
      end
    end
    i_x_flat = '0;
    set_x(0, -122);
    set_x(1, 97);
    set_x(2, 71);
    set_x(3, 121);
    set_x(4, -69);
    set_x(5, -12);
    set_x(6, -14);
    set_x(7, 40);
    set_x(8, -126);
    set_x(9, 114);
    set_x(10, -58);
    set_x(11, -52);
    set_x(12, -85);
    set_x(13, 28);
    set_x(14, -127);
    set_x(15, 36);
    set_x(16, -88);
    set_x(17, 35);
    set_x(18, -105);
    set_x(19, 98);
    set_x(20, -109);
    set_x(21, -25);
    set_x(22, 17);
    set_x(23, -125);
    set_x(24, 70);
    set_x(25, -49);
    set_x(26, -6);
    set_x(27, 7);
    set_x(28, 104);
    set_x(29, -117);
    set_x(30, 118);
    set_x(31, 122);
    set_x(32, -85);
    set_x(33, -69);
    set_x(34, -60);
    set_x(35, 73);
    set_x(36, -4);
    set_x(37, -5);
    set_x(38, -125);
    set_x(39, 28);
    set_x(40, 42);
    set_x(41, -28);
    set_x(42, -28);
    set_x(43, -113);
    set_x(44, 101);
    set_x(45, -101);
    set_x(46, -10);
    set_x(47, 106);
    set_x(48, -33);
    set_x(49, 108);
    set_x(50, 114);
    set_x(51, -52);
    set_x(52, -57);
    set_x(53, -3);
    set_x(54, -121);
    set_x(55, 91);
    set_x(56, 124);
    set_x(57, 20);
    set_x(58, -61);
    set_x(59, 16);
    set_x(60, 34);
    set_x(61, -92);
    set_x(62, -10);
    set_x(63, 126);
    #1;
    for (int r = 0; r < M; r++) begin
      if ($signed(y_direct[r*ACCW +: ACCW]) !== expected_y(31, r)) begin
        $display("DIRECT_MISMATCH tc=31 row=%0d got=%0d exp=%0d", r, $signed(y_direct[r*ACCW +: ACCW]), expected_y(31, r));
        errors++;
      end else begin
        checks++;
      end
      if ($signed(y_pair[r*ACCW +: ACCW]) !== expected_y(31, r)) begin
        $display("PAIR_MISMATCH tc=31 row=%0d got=%0d exp=%0d", r, $signed(y_pair[r*ACCW +: ACCW]), expected_y(31, r));
        errors++;
      end else begin
        checks++;
      end
    end
    i_x_flat = '0;
    set_x(0, 86);
    set_x(1, 3);
    set_x(2, -34);
    set_x(3, -92);
    set_x(4, 111);
    set_x(5, 123);
    set_x(6, -50);
    set_x(7, 85);
    set_x(8, 123);
    set_x(9, -3);
    set_x(10, 81);
    set_x(11, 10);
    set_x(12, -70);
    set_x(13, -123);
    set_x(14, -128);
    set_x(15, -54);
    set_x(16, 10);
    set_x(17, 9);
    set_x(18, -14);
    set_x(19, -99);
    set_x(20, 77);
    set_x(21, -75);
    set_x(22, -72);
    set_x(23, 62);
    set_x(24, 100);
    set_x(25, -78);
    set_x(26, -43);
    set_x(27, 14);
    set_x(28, -123);
    set_x(29, 73);
    set_x(30, 117);
    set_x(31, 53);
    set_x(32, -87);
    set_x(33, 0);
    set_x(34, 112);
    set_x(35, -46);
    set_x(36, -1);
    set_x(37, -94);
    set_x(38, -1);
    set_x(39, -9);
    set_x(40, 88);
    set_x(41, 81);
    set_x(42, 80);
    set_x(43, 69);
    set_x(44, -94);
    set_x(45, -79);
    set_x(46, -50);
    set_x(47, 102);
    set_x(48, 62);
    set_x(49, -58);
    set_x(50, -93);
    set_x(51, -22);
    set_x(52, -124);
    set_x(53, 52);
    set_x(54, -81);
    set_x(55, 77);
    set_x(56, 21);
    set_x(57, 83);
    set_x(58, 27);
    set_x(59, -114);
    set_x(60, 27);
    set_x(61, -45);
    set_x(62, -40);
    set_x(63, 88);
    #1;
    for (int r = 0; r < M; r++) begin
      if ($signed(y_direct[r*ACCW +: ACCW]) !== expected_y(32, r)) begin
        $display("DIRECT_MISMATCH tc=32 row=%0d got=%0d exp=%0d", r, $signed(y_direct[r*ACCW +: ACCW]), expected_y(32, r));
        errors++;
      end else begin
        checks++;
      end
      if ($signed(y_pair[r*ACCW +: ACCW]) !== expected_y(32, r)) begin
        $display("PAIR_MISMATCH tc=32 row=%0d got=%0d exp=%0d", r, $signed(y_pair[r*ACCW +: ACCW]), expected_y(32, r));
        errors++;
      end else begin
        checks++;
      end
    end
    i_x_flat = '0;
    set_x(0, -55);
    set_x(1, 125);
    set_x(2, -90);
    set_x(3, -65);
    set_x(4, -58);
    set_x(5, -48);
    set_x(6, -111);
    set_x(7, -95);
    set_x(8, 32);
    set_x(9, 92);
    set_x(10, -10);
    set_x(11, 50);
    set_x(12, 18);
    set_x(13, 115);
    set_x(14, -46);
    set_x(15, -35);
    set_x(16, -44);
    set_x(17, -82);
    set_x(18, 101);
    set_x(19, -30);
    set_x(20, 79);
    set_x(21, -5);
    set_x(22, 21);
    set_x(23, -80);
    set_x(24, 43);
    set_x(25, 105);
    set_x(26, -51);
    set_x(27, 102);
    set_x(28, -7);
    set_x(29, 73);
    set_x(30, 113);
    set_x(31, 91);
    set_x(32, -3);
    set_x(33, -95);
    set_x(34, 89);
    set_x(35, -87);
    set_x(36, 53);
    set_x(37, -40);
    set_x(38, -47);
    set_x(39, 71);
    set_x(40, -24);
    set_x(41, -82);
    set_x(42, -23);
    set_x(43, -93);
    set_x(44, 111);
    set_x(45, 83);
    set_x(46, 66);
    set_x(47, -14);
    set_x(48, -63);
    set_x(49, 79);
    set_x(50, 110);
    set_x(51, 114);
    set_x(52, 116);
    set_x(53, 65);
    set_x(54, 27);
    set_x(55, 108);
    set_x(56, -80);
    set_x(57, 81);
    set_x(58, -93);
    set_x(59, -32);
    set_x(60, -26);
    set_x(61, -84);
    set_x(62, 80);
    set_x(63, -92);
    #1;
    for (int r = 0; r < M; r++) begin
      if ($signed(y_direct[r*ACCW +: ACCW]) !== expected_y(33, r)) begin
        $display("DIRECT_MISMATCH tc=33 row=%0d got=%0d exp=%0d", r, $signed(y_direct[r*ACCW +: ACCW]), expected_y(33, r));
        errors++;
      end else begin
        checks++;
      end
      if ($signed(y_pair[r*ACCW +: ACCW]) !== expected_y(33, r)) begin
        $display("PAIR_MISMATCH tc=33 row=%0d got=%0d exp=%0d", r, $signed(y_pair[r*ACCW +: ACCW]), expected_y(33, r));
        errors++;
      end else begin
        checks++;
      end
    end
    i_x_flat = '0;
    set_x(0, 98);
    set_x(1, 106);
    set_x(2, -40);
    set_x(3, -40);
    set_x(4, 124);
    set_x(5, 81);
    set_x(6, -45);
    set_x(7, -106);
    set_x(8, -4);
    set_x(9, 15);
    set_x(10, 73);
    set_x(11, -86);
    set_x(12, 61);
    set_x(13, -108);
    set_x(14, -123);
    set_x(15, 94);
    set_x(16, -2);
    set_x(17, 111);
    set_x(18, -88);
    set_x(19, -98);
    set_x(20, -98);
    set_x(21, -78);
    set_x(22, 113);
    set_x(23, 126);
    set_x(24, 122);
    set_x(25, 5);
    set_x(26, 78);
    set_x(27, -123);
    set_x(28, -124);
    set_x(29, 25);
    set_x(30, -110);
    set_x(31, -29);
    set_x(32, -34);
    set_x(33, 1);
    set_x(34, -99);
    set_x(35, -72);
    set_x(36, -93);
    set_x(37, -106);
    set_x(38, 67);
    set_x(39, 40);
    set_x(40, -120);
    set_x(41, -60);
    set_x(42, 38);
    set_x(43, 19);
    set_x(44, -55);
    set_x(45, 103);
    set_x(46, 98);
    set_x(47, 63);
    set_x(48, 32);
    set_x(49, -117);
    set_x(50, -76);
    set_x(51, 70);
    set_x(52, -107);
    set_x(53, -26);
    set_x(54, -121);
    set_x(55, -28);
    set_x(56, 70);
    set_x(57, 110);
    set_x(58, -31);
    set_x(59, 117);
    set_x(60, 14);
    set_x(61, -90);
    set_x(62, -21);
    set_x(63, 88);
    #1;
    for (int r = 0; r < M; r++) begin
      if ($signed(y_direct[r*ACCW +: ACCW]) !== expected_y(34, r)) begin
        $display("DIRECT_MISMATCH tc=34 row=%0d got=%0d exp=%0d", r, $signed(y_direct[r*ACCW +: ACCW]), expected_y(34, r));
        errors++;
      end else begin
        checks++;
      end
      if ($signed(y_pair[r*ACCW +: ACCW]) !== expected_y(34, r)) begin
        $display("PAIR_MISMATCH tc=34 row=%0d got=%0d exp=%0d", r, $signed(y_pair[r*ACCW +: ACCW]), expected_y(34, r));
        errors++;
      end else begin
        checks++;
      end
    end
    i_x_flat = '0;
    set_x(0, 66);
    set_x(1, -118);
    set_x(2, -23);
    set_x(3, -56);
    set_x(4, 9);
    set_x(5, -47);
    set_x(6, 50);
    set_x(7, -7);
    set_x(8, -36);
    set_x(9, -71);
    set_x(10, 84);
    set_x(11, -122);
    set_x(12, 125);
    set_x(13, 88);
    set_x(14, 108);
    set_x(15, -125);
    set_x(16, 67);
    set_x(17, -11);
    set_x(18, 82);
    set_x(19, 75);
    set_x(20, 97);
    set_x(21, -36);
    set_x(22, -59);
    set_x(23, 58);
    set_x(24, -32);
    set_x(25, 106);
    set_x(26, -77);
    set_x(27, 53);
    set_x(28, 95);
    set_x(29, -112);
    set_x(30, 56);
    set_x(31, 106);
    set_x(32, -63);
    set_x(33, 15);
    set_x(34, 76);
    set_x(35, 107);
    set_x(36, 83);
    set_x(37, 5);
    set_x(38, -32);
    set_x(39, -128);
    set_x(40, 117);
    set_x(41, -22);
    set_x(42, -4);
    set_x(43, -60);
    set_x(44, -5);
    set_x(45, -28);
    set_x(46, 39);
    set_x(47, -86);
    set_x(48, -104);
    set_x(49, -54);
    set_x(50, 87);
    set_x(51, -106);
    set_x(52, 110);
    set_x(53, -39);
    set_x(54, 94);
    set_x(55, -66);
    set_x(56, 0);
    set_x(57, 85);
    set_x(58, -91);
    set_x(59, 70);
    set_x(60, -89);
    set_x(61, 121);
    set_x(62, 33);
    set_x(63, -70);
    #1;
    for (int r = 0; r < M; r++) begin
      if ($signed(y_direct[r*ACCW +: ACCW]) !== expected_y(35, r)) begin
        $display("DIRECT_MISMATCH tc=35 row=%0d got=%0d exp=%0d", r, $signed(y_direct[r*ACCW +: ACCW]), expected_y(35, r));
        errors++;
      end else begin
        checks++;
      end
      if ($signed(y_pair[r*ACCW +: ACCW]) !== expected_y(35, r)) begin
        $display("PAIR_MISMATCH tc=35 row=%0d got=%0d exp=%0d", r, $signed(y_pair[r*ACCW +: ACCW]), expected_y(35, r));
        errors++;
      end else begin
        checks++;
      end
    end
    i_x_flat = '0;
    set_x(0, 33);
    set_x(1, 21);
    set_x(2, -33);
    set_x(3, -27);
    set_x(4, 86);
    set_x(5, -49);
    set_x(6, 9);
    set_x(7, -93);
    set_x(8, 60);
    set_x(9, -4);
    set_x(10, 20);
    set_x(11, 1);
    set_x(12, 87);
    set_x(13, -117);
    set_x(14, 26);
    set_x(15, 7);
    set_x(16, -86);
    set_x(17, 103);
    set_x(18, -12);
    set_x(19, 122);
    set_x(20, 43);
    set_x(21, -10);
    set_x(22, 7);
    set_x(23, -20);
    set_x(24, -115);
    set_x(25, -24);
    set_x(26, 26);
    set_x(27, 7);
    set_x(28, 80);
    set_x(29, -5);
    set_x(30, -107);
    set_x(31, -77);
    set_x(32, -73);
    set_x(33, -27);
    set_x(34, -112);
    set_x(35, 46);
    set_x(36, -82);
    set_x(37, 73);
    set_x(38, 53);
    set_x(39, 4);
    set_x(40, -79);
    set_x(41, 41);
    set_x(42, 14);
    set_x(43, 14);
    set_x(44, -127);
    set_x(45, 120);
    set_x(46, 89);
    set_x(47, 15);
    set_x(48, 108);
    set_x(49, -4);
    set_x(50, -16);
    set_x(51, 120);
    set_x(52, -41);
    set_x(53, -45);
    set_x(54, -103);
    set_x(55, -39);
    set_x(56, 17);
    set_x(57, -88);
    set_x(58, 123);
    set_x(59, 6);
    set_x(60, -82);
    set_x(61, 84);
    set_x(62, 87);
    set_x(63, 61);
    #1;
    for (int r = 0; r < M; r++) begin
      if ($signed(y_direct[r*ACCW +: ACCW]) !== expected_y(36, r)) begin
        $display("DIRECT_MISMATCH tc=36 row=%0d got=%0d exp=%0d", r, $signed(y_direct[r*ACCW +: ACCW]), expected_y(36, r));
        errors++;
      end else begin
        checks++;
      end
      if ($signed(y_pair[r*ACCW +: ACCW]) !== expected_y(36, r)) begin
        $display("PAIR_MISMATCH tc=36 row=%0d got=%0d exp=%0d", r, $signed(y_pair[r*ACCW +: ACCW]), expected_y(36, r));
        errors++;
      end else begin
        checks++;
      end
    end
    i_x_flat = '0;
    set_x(0, -46);
    set_x(1, 78);
    set_x(2, 98);
    set_x(3, 86);
    set_x(4, 63);
    set_x(5, 82);
    set_x(6, -49);
    set_x(7, -45);
    set_x(8, -104);
    set_x(9, 0);
    set_x(10, 106);
    set_x(11, -95);
    set_x(12, 13);
    set_x(13, 38);
    set_x(14, -59);
    set_x(15, -17);
    set_x(16, -14);
    set_x(17, -115);
    set_x(18, -115);
    set_x(19, -101);
    set_x(20, 120);
    set_x(21, -118);
    set_x(22, -39);
    set_x(23, -87);
    set_x(24, -120);
    set_x(25, -18);
    set_x(26, -95);
    set_x(27, 111);
    set_x(28, -128);
    set_x(29, 41);
    set_x(30, 48);
    set_x(31, -74);
    set_x(32, -70);
    set_x(33, 108);
    set_x(34, -71);
    set_x(35, -37);
    set_x(36, 104);
    set_x(37, -89);
    set_x(38, -122);
    set_x(39, -41);
    set_x(40, -16);
    set_x(41, 121);
    set_x(42, 7);
    set_x(43, -97);
    set_x(44, -113);
    set_x(45, -65);
    set_x(46, -104);
    set_x(47, -108);
    set_x(48, 4);
    set_x(49, 17);
    set_x(50, 26);
    set_x(51, -66);
    set_x(52, -93);
    set_x(53, -116);
    set_x(54, -18);
    set_x(55, 44);
    set_x(56, -84);
    set_x(57, 72);
    set_x(58, -45);
    set_x(59, 63);
    set_x(60, 29);
    set_x(61, 44);
    set_x(62, -23);
    set_x(63, 96);
    #1;
    for (int r = 0; r < M; r++) begin
      if ($signed(y_direct[r*ACCW +: ACCW]) !== expected_y(37, r)) begin
        $display("DIRECT_MISMATCH tc=37 row=%0d got=%0d exp=%0d", r, $signed(y_direct[r*ACCW +: ACCW]), expected_y(37, r));
        errors++;
      end else begin
        checks++;
      end
      if ($signed(y_pair[r*ACCW +: ACCW]) !== expected_y(37, r)) begin
        $display("PAIR_MISMATCH tc=37 row=%0d got=%0d exp=%0d", r, $signed(y_pair[r*ACCW +: ACCW]), expected_y(37, r));
        errors++;
      end else begin
        checks++;
      end
    end
    i_x_flat = '0;
    set_x(0, 17);
    set_x(1, 71);
    set_x(2, -108);
    set_x(3, -119);
    set_x(4, 114);
    set_x(5, 89);
    set_x(6, 24);
    set_x(7, -116);
    set_x(8, -25);
    set_x(9, -89);
    set_x(10, 98);
    set_x(11, 127);
    set_x(12, 95);
    set_x(13, 21);
    set_x(14, -92);
    set_x(15, -64);
    set_x(16, 32);
    set_x(17, 10);
    set_x(18, -110);
    set_x(19, -103);
    set_x(20, 97);
    set_x(21, 116);
    set_x(22, 30);
    set_x(23, 98);
    set_x(24, 86);
    set_x(25, -96);
    set_x(26, -74);
    set_x(27, 109);
    set_x(28, 46);
    set_x(29, 89);
    set_x(30, 7);
    set_x(31, 62);
    set_x(32, 51);
    set_x(33, 119);
    set_x(34, -120);
    set_x(35, 85);
    set_x(36, 127);
    set_x(37, 57);
    set_x(38, 32);
    set_x(39, 8);
    set_x(40, -16);
    set_x(41, 16);
    set_x(42, -22);
    set_x(43, -94);
    set_x(44, 4);
    set_x(45, -11);
    set_x(46, 1);
    set_x(47, 54);
    set_x(48, -27);
    set_x(49, 96);
    set_x(50, 71);
    set_x(51, 41);
    set_x(52, 45);
    set_x(53, -33);
    set_x(54, 30);
    set_x(55, -33);
    set_x(56, -26);
    set_x(57, 54);
    set_x(58, -91);
    set_x(59, -56);
    set_x(60, 40);
    set_x(61, -48);
    set_x(62, 115);
    set_x(63, 70);
    #1;
    for (int r = 0; r < M; r++) begin
      if ($signed(y_direct[r*ACCW +: ACCW]) !== expected_y(38, r)) begin
        $display("DIRECT_MISMATCH tc=38 row=%0d got=%0d exp=%0d", r, $signed(y_direct[r*ACCW +: ACCW]), expected_y(38, r));
        errors++;
      end else begin
        checks++;
      end
      if ($signed(y_pair[r*ACCW +: ACCW]) !== expected_y(38, r)) begin
        $display("PAIR_MISMATCH tc=38 row=%0d got=%0d exp=%0d", r, $signed(y_pair[r*ACCW +: ACCW]), expected_y(38, r));
        errors++;
      end else begin
        checks++;
      end
    end
    i_x_flat = '0;
    set_x(0, -46);
    set_x(1, -33);
    set_x(2, 118);
    set_x(3, 87);
    set_x(4, -27);
    set_x(5, -11);
    set_x(6, 85);
    set_x(7, 45);
    set_x(8, -24);
    set_x(9, 57);
    set_x(10, -119);
    set_x(11, -98);
    set_x(12, -24);
    set_x(13, 124);
    set_x(14, 70);
    set_x(15, 63);
    set_x(16, -18);
    set_x(17, 40);
    set_x(18, 55);
    set_x(19, 6);
    set_x(20, -52);
    set_x(21, 15);
    set_x(22, 121);
    set_x(23, -75);
    set_x(24, -60);
    set_x(25, -90);
    set_x(26, -88);
    set_x(27, 88);
    set_x(28, -66);
    set_x(29, 18);
    set_x(30, 19);
    set_x(31, 5);
    set_x(32, -20);
    set_x(33, 123);
    set_x(34, -87);
    set_x(35, -88);
    set_x(36, -69);
    set_x(37, -92);
    set_x(38, -39);
    set_x(39, 101);
    set_x(40, -120);
    set_x(41, 64);
    set_x(42, 118);
    set_x(43, -53);
    set_x(44, -4);
    set_x(45, 109);
    set_x(46, -24);
    set_x(47, 10);
    set_x(48, 102);
    set_x(49, -126);
    set_x(50, -83);
    set_x(51, 90);
    set_x(52, -116);
    set_x(53, -112);
    set_x(54, 63);
    set_x(55, 1);
    set_x(56, -83);
    set_x(57, -48);
    set_x(58, 52);
    set_x(59, -75);
    set_x(60, -126);
    set_x(61, -104);
    set_x(62, 70);
    set_x(63, 30);
    #1;
    for (int r = 0; r < M; r++) begin
      if ($signed(y_direct[r*ACCW +: ACCW]) !== expected_y(39, r)) begin
        $display("DIRECT_MISMATCH tc=39 row=%0d got=%0d exp=%0d", r, $signed(y_direct[r*ACCW +: ACCW]), expected_y(39, r));
        errors++;
      end else begin
        checks++;
      end
      if ($signed(y_pair[r*ACCW +: ACCW]) !== expected_y(39, r)) begin
        $display("PAIR_MISMATCH tc=39 row=%0d got=%0d exp=%0d", r, $signed(y_pair[r*ACCW +: ACCW]), expected_y(39, r));
        errors++;
      end else begin
        checks++;
      end
    end
    i_x_flat = '0;
    set_x(0, 84);
    set_x(1, -8);
    set_x(2, -108);
    set_x(3, -56);
    set_x(4, -5);
    set_x(5, 55);
    set_x(6, -94);
    set_x(7, 1);
    set_x(8, 2);
    set_x(9, -80);
    set_x(10, 22);
    set_x(11, -126);
    set_x(12, -71);
    set_x(13, 6);
    set_x(14, -35);
    set_x(15, -34);
    set_x(16, -104);
    set_x(17, 114);
    set_x(18, 31);
    set_x(19, -17);
    set_x(20, 118);
    set_x(21, 97);
    set_x(22, -89);
    set_x(23, -70);
    set_x(24, 94);
    set_x(25, -102);
    set_x(26, -15);
    set_x(27, 9);
    set_x(28, -117);
    set_x(29, -18);
    set_x(30, 41);
    set_x(31, -26);
    set_x(32, 11);
    set_x(33, 100);
    set_x(34, -25);
    set_x(35, -98);
    set_x(36, -27);
    set_x(37, 39);
    set_x(38, -69);
    set_x(39, 63);
    set_x(40, 4);
    set_x(41, 17);
    set_x(42, -19);
    set_x(43, 119);
    set_x(44, 87);
    set_x(45, 14);
    set_x(46, -81);
    set_x(47, -122);
    set_x(48, 124);
    set_x(49, -14);
    set_x(50, -2);
    set_x(51, -90);
    set_x(52, 116);
    set_x(53, 19);
    set_x(54, 7);
    set_x(55, 6);
    set_x(56, 87);
    set_x(57, -18);
    set_x(58, 57);
    set_x(59, 17);
    set_x(60, 119);
    set_x(61, -127);
    set_x(62, -108);
    set_x(63, 92);
    #1;
    for (int r = 0; r < M; r++) begin
      if ($signed(y_direct[r*ACCW +: ACCW]) !== expected_y(40, r)) begin
        $display("DIRECT_MISMATCH tc=40 row=%0d got=%0d exp=%0d", r, $signed(y_direct[r*ACCW +: ACCW]), expected_y(40, r));
        errors++;
      end else begin
        checks++;
      end
      if ($signed(y_pair[r*ACCW +: ACCW]) !== expected_y(40, r)) begin
        $display("PAIR_MISMATCH tc=40 row=%0d got=%0d exp=%0d", r, $signed(y_pair[r*ACCW +: ACCW]), expected_y(40, r));
        errors++;
      end else begin
        checks++;
      end
    end
    i_x_flat = '0;
    set_x(0, 92);
    set_x(1, 113);
    set_x(2, 36);
    set_x(3, 16);
    set_x(4, -103);
    set_x(5, 72);
    set_x(6, 5);
    set_x(7, -105);
    set_x(8, -56);
    set_x(9, 1);
    set_x(10, 56);
    set_x(11, 98);
    set_x(12, -8);
    set_x(13, -7);
    set_x(14, -70);
    set_x(15, 77);
    set_x(16, -21);
    set_x(17, 89);
    set_x(18, -44);
    set_x(19, -108);
    set_x(20, -56);
    set_x(21, -98);
    set_x(22, 111);
    set_x(23, 118);
    set_x(24, -48);
    set_x(25, -7);
    set_x(26, 40);
    set_x(27, -20);
    set_x(28, -81);
    set_x(29, -44);
    set_x(30, 65);
    set_x(31, -70);
    set_x(32, -11);
    set_x(33, -100);
    set_x(34, -119);
    set_x(35, 117);
    set_x(36, -40);
    set_x(37, -106);
    set_x(38, 83);
    set_x(39, 1);
    set_x(40, 40);
    set_x(41, 66);
    set_x(42, -79);
    set_x(43, 38);
    set_x(44, 53);
    set_x(45, -93);
    set_x(46, -99);
    set_x(47, 120);
    set_x(48, 23);
    set_x(49, -5);
    set_x(50, -92);
    set_x(51, -16);
    set_x(52, -104);
    set_x(53, -11);
    set_x(54, 79);
    set_x(55, 54);
    set_x(56, -32);
    set_x(57, 23);
    set_x(58, 93);
    set_x(59, -73);
    set_x(60, -30);
    set_x(61, 54);
    set_x(62, 76);
    set_x(63, -98);
    #1;
    for (int r = 0; r < M; r++) begin
      if ($signed(y_direct[r*ACCW +: ACCW]) !== expected_y(41, r)) begin
        $display("DIRECT_MISMATCH tc=41 row=%0d got=%0d exp=%0d", r, $signed(y_direct[r*ACCW +: ACCW]), expected_y(41, r));
        errors++;
      end else begin
        checks++;
      end
      if ($signed(y_pair[r*ACCW +: ACCW]) !== expected_y(41, r)) begin
        $display("PAIR_MISMATCH tc=41 row=%0d got=%0d exp=%0d", r, $signed(y_pair[r*ACCW +: ACCW]), expected_y(41, r));
        errors++;
      end else begin
        checks++;
      end
    end
    i_x_flat = '0;
    set_x(0, 55);
    set_x(1, -122);
    set_x(2, 8);
    set_x(3, -78);
    set_x(4, -107);
    set_x(5, 12);
    set_x(6, 81);
    set_x(7, -60);
    set_x(8, 83);
    set_x(9, -22);
    set_x(10, 24);
    set_x(11, -41);
    set_x(12, -48);
    set_x(13, 117);
    set_x(14, 71);
    set_x(15, 71);
    set_x(16, 4);
    set_x(17, -65);
    set_x(18, -57);
    set_x(19, 4);
    set_x(20, -116);
    set_x(21, -66);
    set_x(22, 110);
    set_x(23, -100);
    set_x(24, 12);
    set_x(25, -68);
    set_x(26, -58);
    set_x(27, -21);
    set_x(28, -82);
    set_x(29, 89);
    set_x(30, -116);
    set_x(31, -94);
    set_x(32, 78);
    set_x(33, 70);
    set_x(34, 21);
    set_x(35, -60);
    set_x(36, 78);
    set_x(37, -71);
    set_x(38, -9);
    set_x(39, 53);
    set_x(40, 54);
    set_x(41, -116);
    set_x(42, -108);
    set_x(43, 2);
    set_x(44, -13);
    set_x(45, 47);
    set_x(46, -2);
    set_x(47, -5);
    set_x(48, -11);
    set_x(49, 89);
    set_x(50, 1);
    set_x(51, -59);
    set_x(52, 85);
    set_x(53, -93);
    set_x(54, -111);
    set_x(55, 26);
    set_x(56, 125);
    set_x(57, -114);
    set_x(58, -82);
    set_x(59, 69);
    set_x(60, 53);
    set_x(61, -122);
    set_x(62, 96);
    set_x(63, 36);
    #1;
    for (int r = 0; r < M; r++) begin
      if ($signed(y_direct[r*ACCW +: ACCW]) !== expected_y(42, r)) begin
        $display("DIRECT_MISMATCH tc=42 row=%0d got=%0d exp=%0d", r, $signed(y_direct[r*ACCW +: ACCW]), expected_y(42, r));
        errors++;
      end else begin
        checks++;
      end
      if ($signed(y_pair[r*ACCW +: ACCW]) !== expected_y(42, r)) begin
        $display("PAIR_MISMATCH tc=42 row=%0d got=%0d exp=%0d", r, $signed(y_pair[r*ACCW +: ACCW]), expected_y(42, r));
        errors++;
      end else begin
        checks++;
      end
    end
    i_x_flat = '0;
    set_x(0, -109);
    set_x(1, 107);
    set_x(2, 15);
    set_x(3, 111);
    set_x(4, 61);
    set_x(5, -124);
    set_x(6, -52);
    set_x(7, 51);
    set_x(8, -94);
    set_x(9, -44);
    set_x(10, -105);
    set_x(11, -67);
    set_x(12, 25);
    set_x(13, 121);
    set_x(14, 102);
    set_x(15, -29);
    set_x(16, -61);
    set_x(17, 118);
    set_x(18, -128);
    set_x(19, -34);
    set_x(20, -91);
    set_x(21, -72);
    set_x(22, -46);
    set_x(23, 26);
    set_x(24, -124);
    set_x(25, 30);
    set_x(26, -74);
    set_x(27, 69);
    set_x(28, -12);
    set_x(29, -53);
    set_x(30, -39);
    set_x(31, 104);
    set_x(32, -69);
    set_x(33, -96);
    set_x(34, -101);
    set_x(35, -120);
    set_x(36, 75);
    set_x(37, -74);
    set_x(38, -90);
    set_x(39, -54);
    set_x(40, -128);
    set_x(41, 76);
    set_x(42, 93);
    set_x(43, 118);
    set_x(44, 50);
    set_x(45, -33);
    set_x(46, -109);
    set_x(47, -31);
    set_x(48, -14);
    set_x(49, -117);
    set_x(50, -100);
    set_x(51, 100);
    set_x(52, 72);
    set_x(53, 95);
    set_x(54, 9);
    set_x(55, 73);
    set_x(56, -42);
    set_x(57, -90);
    set_x(58, 27);
    set_x(59, -96);
    set_x(60, 4);
    set_x(61, -80);
    set_x(62, 110);
    set_x(63, -128);
    #1;
    for (int r = 0; r < M; r++) begin
      if ($signed(y_direct[r*ACCW +: ACCW]) !== expected_y(43, r)) begin
        $display("DIRECT_MISMATCH tc=43 row=%0d got=%0d exp=%0d", r, $signed(y_direct[r*ACCW +: ACCW]), expected_y(43, r));
        errors++;
      end else begin
        checks++;
      end
      if ($signed(y_pair[r*ACCW +: ACCW]) !== expected_y(43, r)) begin
        $display("PAIR_MISMATCH tc=43 row=%0d got=%0d exp=%0d", r, $signed(y_pair[r*ACCW +: ACCW]), expected_y(43, r));
        errors++;
      end else begin
        checks++;
      end
    end
    i_x_flat = '0;
    set_x(0, -88);
    set_x(1, -74);
    set_x(2, -34);
    set_x(3, -24);
    set_x(4, 78);
    set_x(5, -99);
    set_x(6, 60);
    set_x(7, 113);
    set_x(8, 89);
    set_x(9, 48);
    set_x(10, 22);
    set_x(11, -4);
    set_x(12, -89);
    set_x(13, 117);
    set_x(14, 71);
    set_x(15, 50);
    set_x(16, 11);
    set_x(17, -3);
    set_x(18, 80);
    set_x(19, -20);
    set_x(20, -79);
    set_x(21, 25);
    set_x(22, -98);
    set_x(23, -54);
    set_x(24, 112);
    set_x(25, -117);
    set_x(26, 37);
    set_x(27, 45);
    set_x(28, 94);
    set_x(29, -108);
    set_x(30, 81);
    set_x(31, -24);
    set_x(32, -106);
    set_x(33, -115);
    set_x(34, -11);
    set_x(35, -10);
    set_x(36, -18);
    set_x(37, -45);
    set_x(38, 16);
    set_x(39, 20);
    set_x(40, -120);
    set_x(41, -68);
    set_x(42, 38);
    set_x(43, 81);
    set_x(44, 17);
    set_x(45, -97);
    set_x(46, -84);
    set_x(47, -128);
    set_x(48, -55);
    set_x(49, -96);
    set_x(50, 121);
    set_x(51, 53);
    set_x(52, -51);
    set_x(53, -106);
    set_x(54, 76);
    set_x(55, 39);
    set_x(56, -127);
    set_x(57, -50);
    set_x(58, -119);
    set_x(59, -14);
    set_x(60, -112);
    set_x(61, -50);
    set_x(62, -107);
    set_x(63, 57);
    #1;
    for (int r = 0; r < M; r++) begin
      if ($signed(y_direct[r*ACCW +: ACCW]) !== expected_y(44, r)) begin
        $display("DIRECT_MISMATCH tc=44 row=%0d got=%0d exp=%0d", r, $signed(y_direct[r*ACCW +: ACCW]), expected_y(44, r));
        errors++;
      end else begin
        checks++;
      end
      if ($signed(y_pair[r*ACCW +: ACCW]) !== expected_y(44, r)) begin
        $display("PAIR_MISMATCH tc=44 row=%0d got=%0d exp=%0d", r, $signed(y_pair[r*ACCW +: ACCW]), expected_y(44, r));
        errors++;
      end else begin
        checks++;
      end
    end
    i_x_flat = '0;
    set_x(0, 104);
    set_x(1, -49);
    set_x(2, 7);
    set_x(3, -106);
    set_x(4, -116);
    set_x(5, 25);
    set_x(6, -26);
    set_x(7, 41);
    set_x(8, 10);
    set_x(9, -100);
    set_x(10, -110);
    set_x(11, 48);
    set_x(12, 112);
    set_x(13, -61);
    set_x(14, 55);
    set_x(15, -40);
    set_x(16, -86);
    set_x(17, 108);
    set_x(18, 14);
    set_x(19, 64);
    set_x(20, 121);
    set_x(21, -88);
    set_x(22, 27);
    set_x(23, -99);
    set_x(24, -97);
    set_x(25, -2);
    set_x(26, 18);
    set_x(27, -80);
    set_x(28, -103);
    set_x(29, 6);
    set_x(30, 4);
    set_x(31, 84);
    set_x(32, -59);
    set_x(33, 57);
    set_x(34, -105);
    set_x(35, -60);
    set_x(36, 75);
    set_x(37, 124);
    set_x(38, 113);
    set_x(39, -87);
    set_x(40, 75);
    set_x(41, -54);
    set_x(42, 94);
    set_x(43, 122);
    set_x(44, -121);
    set_x(45, -20);
    set_x(46, 17);
    set_x(47, -107);
    set_x(48, 79);
    set_x(49, 105);
    set_x(50, 50);
    set_x(51, 12);
    set_x(52, 105);
    set_x(53, -93);
    set_x(54, -57);
    set_x(55, -100);
    set_x(56, -9);
    set_x(57, -65);
    set_x(58, 32);
    set_x(59, 85);
    set_x(60, 27);
    set_x(61, 75);
    set_x(62, 47);
    set_x(63, 123);
    #1;
    for (int r = 0; r < M; r++) begin
      if ($signed(y_direct[r*ACCW +: ACCW]) !== expected_y(45, r)) begin
        $display("DIRECT_MISMATCH tc=45 row=%0d got=%0d exp=%0d", r, $signed(y_direct[r*ACCW +: ACCW]), expected_y(45, r));
        errors++;
      end else begin
        checks++;
      end
      if ($signed(y_pair[r*ACCW +: ACCW]) !== expected_y(45, r)) begin
        $display("PAIR_MISMATCH tc=45 row=%0d got=%0d exp=%0d", r, $signed(y_pair[r*ACCW +: ACCW]), expected_y(45, r));
        errors++;
      end else begin
        checks++;
      end
    end
    i_x_flat = '0;
    set_x(0, 109);
    set_x(1, -39);
    set_x(2, 117);
    set_x(3, 40);
    set_x(4, -124);
    set_x(5, -111);
    set_x(6, 4);
    set_x(7, 67);
    set_x(8, -61);
    set_x(9, 92);
    set_x(10, -85);
    set_x(11, -83);
    set_x(12, 78);
    set_x(13, -84);
    set_x(14, -87);
    set_x(15, -109);
    set_x(16, -96);
    set_x(17, 67);
    set_x(18, 56);
    set_x(19, 97);
    set_x(20, 5);
    set_x(21, -101);
    set_x(22, -13);
    set_x(23, 37);
    set_x(24, 88);
    set_x(25, -104);
    set_x(26, -33);
    set_x(27, -85);
    set_x(28, 74);
    set_x(29, 69);
    set_x(30, -37);
    set_x(31, -14);
    set_x(32, -10);
    set_x(33, 57);
    set_x(34, 75);
    set_x(35, 25);
    set_x(36, -18);
    set_x(37, 35);
    set_x(38, 119);
    set_x(39, -33);
    set_x(40, 45);
    set_x(41, 85);
    set_x(42, -128);
    set_x(43, 50);
    set_x(44, -97);
    set_x(45, -97);
    set_x(46, 87);
    set_x(47, 21);
    set_x(48, -84);
    set_x(49, -63);
    set_x(50, -46);
    set_x(51, 46);
    set_x(52, 19);
    set_x(53, -40);
    set_x(54, 37);
    set_x(55, -2);
    set_x(56, -118);
    set_x(57, 57);
    set_x(58, -93);
    set_x(59, 53);
    set_x(60, 110);
    set_x(61, -65);
    set_x(62, 29);
    set_x(63, -31);
    #1;
    for (int r = 0; r < M; r++) begin
      if ($signed(y_direct[r*ACCW +: ACCW]) !== expected_y(46, r)) begin
        $display("DIRECT_MISMATCH tc=46 row=%0d got=%0d exp=%0d", r, $signed(y_direct[r*ACCW +: ACCW]), expected_y(46, r));
        errors++;
      end else begin
        checks++;
      end
      if ($signed(y_pair[r*ACCW +: ACCW]) !== expected_y(46, r)) begin
        $display("PAIR_MISMATCH tc=46 row=%0d got=%0d exp=%0d", r, $signed(y_pair[r*ACCW +: ACCW]), expected_y(46, r));
        errors++;
      end else begin
        checks++;
      end
    end
    i_x_flat = '0;
    set_x(0, -98);
    set_x(1, -81);
    set_x(2, -93);
    set_x(3, -95);
    set_x(4, -113);
    set_x(5, -102);
    set_x(6, 33);
    set_x(7, 58);
    set_x(8, 5);
    set_x(9, 88);
    set_x(10, -31);
    set_x(11, 12);
    set_x(12, -62);
    set_x(13, 62);
    set_x(14, -75);
    set_x(15, -97);
    set_x(16, -103);
    set_x(17, 119);
    set_x(18, 66);
    set_x(19, -110);
    set_x(20, -92);
    set_x(21, -98);
    set_x(22, 90);
    set_x(23, -9);
    set_x(24, -57);
    set_x(25, 70);
    set_x(26, 45);
    set_x(27, 45);
    set_x(28, 80);
    set_x(29, 109);
    set_x(30, -114);
    set_x(31, 70);
    set_x(32, 63);
    set_x(33, -103);
    set_x(34, -39);
    set_x(35, 96);
    set_x(36, 57);
    set_x(37, 68);
    set_x(38, 46);
    set_x(39, -15);
    set_x(40, -14);
    set_x(41, 103);
    set_x(42, 68);
    set_x(43, -71);
    set_x(44, -94);
    set_x(45, 32);
    set_x(46, 116);
    set_x(47, -52);
    set_x(48, 42);
    set_x(49, -9);
    set_x(50, 87);
    set_x(51, 108);
    set_x(52, 22);
    set_x(53, 71);
    set_x(54, 25);
    set_x(55, 50);
    set_x(56, -117);
    set_x(57, -50);
    set_x(58, 105);
    set_x(59, 95);
    set_x(60, 34);
    set_x(61, 4);
    set_x(62, -86);
    set_x(63, -18);
    #1;
    for (int r = 0; r < M; r++) begin
      if ($signed(y_direct[r*ACCW +: ACCW]) !== expected_y(47, r)) begin
        $display("DIRECT_MISMATCH tc=47 row=%0d got=%0d exp=%0d", r, $signed(y_direct[r*ACCW +: ACCW]), expected_y(47, r));
        errors++;
      end else begin
        checks++;
      end
      if ($signed(y_pair[r*ACCW +: ACCW]) !== expected_y(47, r)) begin
        $display("PAIR_MISMATCH tc=47 row=%0d got=%0d exp=%0d", r, $signed(y_pair[r*ACCW +: ACCW]), expected_y(47, r));
        errors++;
      end else begin
        checks++;
      end
    end
    i_x_flat = '0;
    set_x(0, -51);
    set_x(1, 16);
    set_x(2, -105);
    set_x(3, 13);
    set_x(4, 83);
    set_x(5, 29);
    set_x(6, -71);
    set_x(7, -41);
    set_x(8, -93);
    set_x(9, -13);
    set_x(10, 87);
    set_x(11, -98);
    set_x(12, 127);
    set_x(13, -51);
    set_x(14, -31);
    set_x(15, 127);
    set_x(16, 74);
    set_x(17, 2);
    set_x(18, 22);
    set_x(19, -118);
    set_x(20, -56);
    set_x(21, 61);
    set_x(22, -85);
    set_x(23, 25);
    set_x(24, -32);
    set_x(25, 30);
    set_x(26, -117);
    set_x(27, 25);
    set_x(28, -15);
    set_x(29, 100);
    set_x(30, -47);
    set_x(31, -28);
    set_x(32, -54);
    set_x(33, 49);
    set_x(34, 21);
    set_x(35, -43);
    set_x(36, 3);
    set_x(37, -74);
    set_x(38, 51);
    set_x(39, 63);
    set_x(40, -98);
    set_x(41, -79);
    set_x(42, -33);
    set_x(43, -88);
    set_x(44, 19);
    set_x(45, -84);
    set_x(46, -30);
    set_x(47, 8);
    set_x(48, 121);
    set_x(49, -47);
    set_x(50, -113);
    set_x(51, -70);
    set_x(52, -8);
    set_x(53, -3);
    set_x(54, -85);
    set_x(55, -32);
    set_x(56, 96);
    set_x(57, -60);
    set_x(58, 63);
    set_x(59, -78);
    set_x(60, -13);
    set_x(61, 3);
    set_x(62, -93);
    set_x(63, -34);
    #1;
    for (int r = 0; r < M; r++) begin
      if ($signed(y_direct[r*ACCW +: ACCW]) !== expected_y(48, r)) begin
        $display("DIRECT_MISMATCH tc=48 row=%0d got=%0d exp=%0d", r, $signed(y_direct[r*ACCW +: ACCW]), expected_y(48, r));
        errors++;
      end else begin
        checks++;
      end
      if ($signed(y_pair[r*ACCW +: ACCW]) !== expected_y(48, r)) begin
        $display("PAIR_MISMATCH tc=48 row=%0d got=%0d exp=%0d", r, $signed(y_pair[r*ACCW +: ACCW]), expected_y(48, r));
        errors++;
      end else begin
        checks++;
      end
    end
    i_x_flat = '0;
    set_x(0, 96);
    set_x(1, -120);
    set_x(2, 26);
    set_x(3, -37);
    set_x(4, 35);
    set_x(5, 127);
    set_x(6, -5);
    set_x(7, 93);
    set_x(8, -91);
    set_x(9, 52);
    set_x(10, -40);
    set_x(11, 104);
    set_x(12, 75);
    set_x(13, 16);
    set_x(14, 51);
    set_x(15, -78);
    set_x(16, 37);
    set_x(17, -82);
    set_x(18, 108);
    set_x(19, 37);
    set_x(20, 20);
    set_x(21, -18);
    set_x(22, 72);
    set_x(23, -78);
    set_x(24, 31);
    set_x(25, 105);
    set_x(26, -39);
    set_x(27, -26);
    set_x(28, 5);
    set_x(29, 52);
    set_x(30, -9);
    set_x(31, -45);
    set_x(32, -88);
    set_x(33, -29);
    set_x(34, -112);
    set_x(35, -16);
    set_x(36, 125);
    set_x(37, 89);
    set_x(38, 39);
    set_x(39, -91);
    set_x(40, -126);
    set_x(41, -94);
    set_x(42, 33);
    set_x(43, 37);
    set_x(44, 58);
    set_x(45, 39);
    set_x(46, -82);
    set_x(47, 20);
    set_x(48, 70);
    set_x(49, 114);
    set_x(50, 4);
    set_x(51, -121);
    set_x(52, -81);
    set_x(53, -121);
    set_x(54, -61);
    set_x(55, 33);
    set_x(56, -86);
    set_x(57, -117);
    set_x(58, -12);
    set_x(59, 83);
    set_x(60, -32);
    set_x(61, -88);
    set_x(62, -96);
    set_x(63, -126);
    #1;
    for (int r = 0; r < M; r++) begin
      if ($signed(y_direct[r*ACCW +: ACCW]) !== expected_y(49, r)) begin
        $display("DIRECT_MISMATCH tc=49 row=%0d got=%0d exp=%0d", r, $signed(y_direct[r*ACCW +: ACCW]), expected_y(49, r));
        errors++;
      end else begin
        checks++;
      end
      if ($signed(y_pair[r*ACCW +: ACCW]) !== expected_y(49, r)) begin
        $display("PAIR_MISMATCH tc=49 row=%0d got=%0d exp=%0d", r, $signed(y_pair[r*ACCW +: ACCW]), expected_y(49, r));
        errors++;
      end else begin
        checks++;
      end
    end
    i_x_flat = '0;
    set_x(0, -52);
    set_x(1, 89);
    set_x(2, -76);
    set_x(3, 110);
    set_x(4, 107);
    set_x(5, 83);
    set_x(6, 100);
    set_x(7, 126);
    set_x(8, 21);
    set_x(9, 63);
    set_x(10, -89);
    set_x(11, 69);
    set_x(12, 29);
    set_x(13, -51);
    set_x(14, -29);
    set_x(15, 37);
    set_x(16, -14);
    set_x(17, 127);
    set_x(18, -11);
    set_x(19, 64);
    set_x(20, -87);
    set_x(21, -75);
    set_x(22, -8);
    set_x(23, 102);
    set_x(24, -55);
    set_x(25, 28);
    set_x(26, -104);
    set_x(27, -92);
    set_x(28, 39);
    set_x(29, -114);
    set_x(30, -104);
    set_x(31, 6);
    set_x(32, 20);
    set_x(33, 89);
    set_x(34, 91);
    set_x(35, -3);
    set_x(36, -126);
    set_x(37, 27);
    set_x(38, 95);
    set_x(39, -126);
    set_x(40, 8);
    set_x(41, -79);
    set_x(42, 48);
    set_x(43, -110);
    set_x(44, -80);
    set_x(45, -81);
    set_x(46, 58);
    set_x(47, 29);
    set_x(48, -79);
    set_x(49, -125);
    set_x(50, 84);
    set_x(51, 40);
    set_x(52, 127);
    set_x(53, 27);
    set_x(54, 61);
    set_x(55, -116);
    set_x(56, 18);
    set_x(57, -127);
    set_x(58, 116);
    set_x(59, 18);
    set_x(60, 14);
    set_x(61, -60);
    set_x(62, -121);
    set_x(63, -96);
    #1;
    for (int r = 0; r < M; r++) begin
      if ($signed(y_direct[r*ACCW +: ACCW]) !== expected_y(50, r)) begin
        $display("DIRECT_MISMATCH tc=50 row=%0d got=%0d exp=%0d", r, $signed(y_direct[r*ACCW +: ACCW]), expected_y(50, r));
        errors++;
      end else begin
        checks++;
      end
      if ($signed(y_pair[r*ACCW +: ACCW]) !== expected_y(50, r)) begin
        $display("PAIR_MISMATCH tc=50 row=%0d got=%0d exp=%0d", r, $signed(y_pair[r*ACCW +: ACCW]), expected_y(50, r));
        errors++;
      end else begin
        checks++;
      end
    end
    i_x_flat = '0;
    set_x(0, 85);
    set_x(1, -111);
    set_x(2, -44);
    set_x(3, 123);
    set_x(4, 123);
    set_x(5, 11);
    set_x(6, 10);
    set_x(7, -9);
    set_x(8, -110);
    set_x(9, -37);
    set_x(10, -93);
    set_x(11, 114);
    set_x(12, 39);
    set_x(13, 91);
    set_x(14, 51);
    set_x(15, 34);
    set_x(16, -95);
    set_x(17, 121);
    set_x(18, -49);
    set_x(19, 27);
    set_x(20, 15);
    set_x(21, -114);
    set_x(22, -24);
    set_x(23, -21);
    set_x(24, 54);
    set_x(25, 83);
    set_x(26, -58);
    set_x(27, 41);
    set_x(28, 7);
    set_x(29, -120);
    set_x(30, 80);
    set_x(31, -75);
    set_x(32, -8);
    set_x(33, 73);
    set_x(34, -103);
    set_x(35, 118);
    set_x(36, 50);
    set_x(37, 105);
    set_x(38, 47);
    set_x(39, -12);
    set_x(40, -51);
    set_x(41, 0);
    set_x(42, -7);
    set_x(43, 16);
    set_x(44, 123);
    set_x(45, 45);
    set_x(46, 19);
    set_x(47, 48);
    set_x(48, 29);
    set_x(49, 29);
    set_x(50, 82);
    set_x(51, -57);
    set_x(52, 81);
    set_x(53, -17);
    set_x(54, 73);
    set_x(55, 66);
    set_x(56, -7);
    set_x(57, -56);
    set_x(58, -113);
    set_x(59, 103);
    set_x(60, 51);
    set_x(61, -118);
    set_x(62, -22);
    set_x(63, -3);
    #1;
    for (int r = 0; r < M; r++) begin
      if ($signed(y_direct[r*ACCW +: ACCW]) !== expected_y(51, r)) begin
        $display("DIRECT_MISMATCH tc=51 row=%0d got=%0d exp=%0d", r, $signed(y_direct[r*ACCW +: ACCW]), expected_y(51, r));
        errors++;
      end else begin
        checks++;
      end
      if ($signed(y_pair[r*ACCW +: ACCW]) !== expected_y(51, r)) begin
        $display("PAIR_MISMATCH tc=51 row=%0d got=%0d exp=%0d", r, $signed(y_pair[r*ACCW +: ACCW]), expected_y(51, r));
        errors++;
      end else begin
        checks++;
      end
    end
    i_x_flat = '0;
    set_x(0, -74);
    set_x(1, -106);
    set_x(2, 86);
    set_x(3, -18);
    set_x(4, -87);
    set_x(5, -33);
    set_x(6, -69);
    set_x(7, 6);
    set_x(8, 125);
    set_x(9, -38);
    set_x(10, 99);
    set_x(11, 43);
    set_x(12, -95);
    set_x(13, 47);
    set_x(14, -103);
    set_x(15, -23);
    set_x(16, -65);
    set_x(17, 23);
    set_x(18, -26);
    set_x(19, -43);
    set_x(20, 112);
    set_x(21, -20);
    set_x(22, 106);
    set_x(23, 50);
    set_x(24, -8);
    set_x(25, -51);
    set_x(26, 37);
    set_x(27, -74);
    set_x(28, -82);
    set_x(29, -126);
    set_x(30, 35);
    set_x(31, 45);
    set_x(32, -108);
    set_x(33, -61);
    set_x(34, 41);
    set_x(35, 84);
    set_x(36, -100);
    set_x(37, 87);
    set_x(38, 20);
    set_x(39, 6);
    set_x(40, 96);
    set_x(41, 13);
    set_x(42, -90);
    set_x(43, -38);
    set_x(44, 24);
    set_x(45, -35);
    set_x(46, 79);
    set_x(47, -18);
    set_x(48, -117);
    set_x(49, 61);
    set_x(50, 100);
    set_x(51, -116);
    set_x(52, -86);
    set_x(53, -73);
    set_x(54, -22);
    set_x(55, -3);
    set_x(56, 89);
    set_x(57, 83);
    set_x(58, 63);
    set_x(59, -112);
    set_x(60, -52);
    set_x(61, -90);
    set_x(62, 103);
    set_x(63, -14);
    #1;
    for (int r = 0; r < M; r++) begin
      if ($signed(y_direct[r*ACCW +: ACCW]) !== expected_y(52, r)) begin
        $display("DIRECT_MISMATCH tc=52 row=%0d got=%0d exp=%0d", r, $signed(y_direct[r*ACCW +: ACCW]), expected_y(52, r));
        errors++;
      end else begin
        checks++;
      end
      if ($signed(y_pair[r*ACCW +: ACCW]) !== expected_y(52, r)) begin
        $display("PAIR_MISMATCH tc=52 row=%0d got=%0d exp=%0d", r, $signed(y_pair[r*ACCW +: ACCW]), expected_y(52, r));
        errors++;
      end else begin
        checks++;
      end
    end
    i_x_flat = '0;
    set_x(0, -10);
    set_x(1, -13);
    set_x(2, -33);
    set_x(3, 34);
    set_x(4, -104);
    set_x(5, -66);
    set_x(6, -7);
    set_x(7, -3);
    set_x(8, -81);
    set_x(9, -126);
    set_x(10, -89);
    set_x(11, -18);
    set_x(12, 31);
    set_x(13, 92);
    set_x(14, 21);
    set_x(15, -13);
    set_x(16, 11);
    set_x(17, -52);
    set_x(18, -9);
    set_x(19, 44);
    set_x(20, -1);
    set_x(21, 48);
    set_x(22, 98);
    set_x(23, -41);
    set_x(24, 55);
    set_x(25, -94);
    set_x(26, -58);
    set_x(27, 55);
    set_x(28, 79);
    set_x(29, 85);
    set_x(30, 104);
    set_x(31, -15);
    set_x(32, -128);
    set_x(33, -111);
    set_x(34, -114);
    set_x(35, -44);
    set_x(36, 4);
    set_x(37, 62);
    set_x(38, 4);
    set_x(39, -106);
    set_x(40, 96);
    set_x(41, -75);
    set_x(42, -27);
    set_x(43, 7);
    set_x(44, -14);
    set_x(45, 3);
    set_x(46, 109);
    set_x(47, 108);
    set_x(48, 102);
    set_x(49, 99);
    set_x(50, 69);
    set_x(51, 43);
    set_x(52, -75);
    set_x(53, -27);
    set_x(54, -50);
    set_x(55, -109);
    set_x(56, -41);
    set_x(57, -61);
    set_x(58, -2);
    set_x(59, 72);
    set_x(60, 93);
    set_x(61, 45);
    set_x(62, 64);
    set_x(63, 82);
    #1;
    for (int r = 0; r < M; r++) begin
      if ($signed(y_direct[r*ACCW +: ACCW]) !== expected_y(53, r)) begin
        $display("DIRECT_MISMATCH tc=53 row=%0d got=%0d exp=%0d", r, $signed(y_direct[r*ACCW +: ACCW]), expected_y(53, r));
        errors++;
      end else begin
        checks++;
      end
      if ($signed(y_pair[r*ACCW +: ACCW]) !== expected_y(53, r)) begin
        $display("PAIR_MISMATCH tc=53 row=%0d got=%0d exp=%0d", r, $signed(y_pair[r*ACCW +: ACCW]), expected_y(53, r));
        errors++;
      end else begin
        checks++;
      end
    end
    i_x_flat = '0;
    set_x(0, 98);
    set_x(1, 7);
    set_x(2, -77);
    set_x(3, 42);
    set_x(4, 5);
    set_x(5, 118);
    set_x(6, -30);
    set_x(7, 44);
    set_x(8, -98);
    set_x(9, -117);
    set_x(10, -125);
    set_x(11, -48);
    set_x(12, 60);
    set_x(13, 84);
    set_x(14, -113);
    set_x(15, -61);
    set_x(16, -65);
    set_x(17, -118);
    set_x(18, 89);
    set_x(19, 122);
    set_x(20, 117);
    set_x(21, 74);
    set_x(22, -52);
    set_x(23, -18);
    set_x(24, -40);
    set_x(25, -31);
    set_x(26, 55);
    set_x(27, 54);
    set_x(28, -127);
    set_x(29, -119);
    set_x(30, 51);
    set_x(31, -87);
    set_x(32, 67);
    set_x(33, 0);
    set_x(34, 54);
    set_x(35, -18);
    set_x(36, -69);
    set_x(37, -24);
    set_x(38, -125);
    set_x(39, 88);
    set_x(40, -75);
    set_x(41, 124);
    set_x(42, -60);
    set_x(43, 82);
    set_x(44, -59);
    set_x(45, -3);
    set_x(46, 71);
    set_x(47, -14);
    set_x(48, -41);
    set_x(49, 28);
    set_x(50, -2);
    set_x(51, -63);
    set_x(52, 2);
    set_x(53, 126);
    set_x(54, 33);
    set_x(55, 114);
    set_x(56, 45);
    set_x(57, 104);
    set_x(58, -101);
    set_x(59, 8);
    set_x(60, 77);
    set_x(61, -37);
    set_x(62, 83);
    set_x(63, 28);
    #1;
    for (int r = 0; r < M; r++) begin
      if ($signed(y_direct[r*ACCW +: ACCW]) !== expected_y(54, r)) begin
        $display("DIRECT_MISMATCH tc=54 row=%0d got=%0d exp=%0d", r, $signed(y_direct[r*ACCW +: ACCW]), expected_y(54, r));
        errors++;
      end else begin
        checks++;
      end
      if ($signed(y_pair[r*ACCW +: ACCW]) !== expected_y(54, r)) begin
        $display("PAIR_MISMATCH tc=54 row=%0d got=%0d exp=%0d", r, $signed(y_pair[r*ACCW +: ACCW]), expected_y(54, r));
        errors++;
      end else begin
        checks++;
      end
    end
    i_x_flat = '0;
    set_x(0, -62);
    set_x(1, -65);
    set_x(2, -72);
    set_x(3, 69);
    set_x(4, 18);
    set_x(5, 98);
    set_x(6, 97);
    set_x(7, 115);
    set_x(8, -22);
    set_x(9, -36);
    set_x(10, 76);
    set_x(11, 62);
    set_x(12, 45);
    set_x(13, 7);
    set_x(14, 48);
    set_x(15, 15);
    set_x(16, 106);
    set_x(17, 3);
    set_x(18, -112);
    set_x(19, 99);
    set_x(20, -8);
    set_x(21, 62);
    set_x(22, 90);
    set_x(23, -107);
    set_x(24, -19);
    set_x(25, 38);
    set_x(26, -119);
    set_x(27, 13);
    set_x(28, -88);
    set_x(29, 44);
    set_x(30, -33);
    set_x(31, -35);
    set_x(32, 97);
    set_x(33, 119);
    set_x(34, 125);
    set_x(35, -16);
    set_x(36, 5);
    set_x(37, -114);
    set_x(38, -45);
    set_x(39, 126);
    set_x(40, -91);
    set_x(41, -100);
    set_x(42, -44);
    set_x(43, -33);
    set_x(44, -126);
    set_x(45, -24);
    set_x(46, -84);
    set_x(47, -127);
    set_x(48, -104);
    set_x(49, 71);
    set_x(50, 29);
    set_x(51, 73);
    set_x(52, -67);
    set_x(53, 10);
    set_x(54, 74);
    set_x(55, 4);
    set_x(56, -119);
    set_x(57, -72);
    set_x(58, 46);
    set_x(59, 104);
    set_x(60, -8);
    set_x(61, 0);
    set_x(62, -119);
    set_x(63, -42);
    #1;
    for (int r = 0; r < M; r++) begin
      if ($signed(y_direct[r*ACCW +: ACCW]) !== expected_y(55, r)) begin
        $display("DIRECT_MISMATCH tc=55 row=%0d got=%0d exp=%0d", r, $signed(y_direct[r*ACCW +: ACCW]), expected_y(55, r));
        errors++;
      end else begin
        checks++;
      end
      if ($signed(y_pair[r*ACCW +: ACCW]) !== expected_y(55, r)) begin
        $display("PAIR_MISMATCH tc=55 row=%0d got=%0d exp=%0d", r, $signed(y_pair[r*ACCW +: ACCW]), expected_y(55, r));
        errors++;
      end else begin
        checks++;
      end
    end
    i_x_flat = '0;
    set_x(0, -88);
    set_x(1, 74);
    set_x(2, 23);
    set_x(3, -126);
    set_x(4, -118);
    set_x(5, -121);
    set_x(6, -39);
    set_x(7, 124);
    set_x(8, -73);
    set_x(9, -44);
    set_x(10, 50);
    set_x(11, 107);
    set_x(12, -51);
    set_x(13, -108);
    set_x(14, 111);
    set_x(15, -93);
    set_x(16, -36);
    set_x(17, -48);
    set_x(18, 18);
    set_x(19, -118);
    set_x(20, -34);
    set_x(21, -104);
    set_x(22, -22);
    set_x(23, -69);
    set_x(24, -9);
    set_x(25, -101);
    set_x(26, -108);
    set_x(27, -16);
    set_x(28, -81);
    set_x(29, -4);
    set_x(30, -5);
    set_x(31, 17);
    set_x(32, 54);
    set_x(33, -8);
    set_x(34, 89);
    set_x(35, 43);
    set_x(36, -121);
    set_x(37, -76);
    set_x(38, -24);
    set_x(39, -100);
    set_x(40, 30);
    set_x(41, 12);
    set_x(42, 64);
    set_x(43, -110);
    set_x(44, -48);
    set_x(45, 38);
    set_x(46, 54);
    set_x(47, -11);
    set_x(48, -61);
    set_x(49, -84);
    set_x(50, -127);
    set_x(51, -73);
    set_x(52, -97);
    set_x(53, 47);
    set_x(54, -58);
    set_x(55, -29);
    set_x(56, 55);
    set_x(57, 78);
    set_x(58, 85);
    set_x(59, -94);
    set_x(60, 91);
    set_x(61, -96);
    set_x(62, 77);
    set_x(63, -64);
    #1;
    for (int r = 0; r < M; r++) begin
      if ($signed(y_direct[r*ACCW +: ACCW]) !== expected_y(56, r)) begin
        $display("DIRECT_MISMATCH tc=56 row=%0d got=%0d exp=%0d", r, $signed(y_direct[r*ACCW +: ACCW]), expected_y(56, r));
        errors++;
      end else begin
        checks++;
      end
      if ($signed(y_pair[r*ACCW +: ACCW]) !== expected_y(56, r)) begin
        $display("PAIR_MISMATCH tc=56 row=%0d got=%0d exp=%0d", r, $signed(y_pair[r*ACCW +: ACCW]), expected_y(56, r));
        errors++;
      end else begin
        checks++;
      end
    end
    i_x_flat = '0;
    set_x(0, -64);
    set_x(1, -1);
    set_x(2, -36);
    set_x(3, -66);
    set_x(4, 11);
    set_x(5, 0);
    set_x(6, -72);
    set_x(7, 110);
    set_x(8, 87);
    set_x(9, -100);
    set_x(10, -25);
    set_x(11, -91);
    set_x(12, 19);
    set_x(13, -17);
    set_x(14, 101);
    set_x(15, -26);
    set_x(16, 123);
    set_x(17, 66);
    set_x(18, 71);
    set_x(19, -72);
    set_x(20, -86);
    set_x(21, -58);
    set_x(22, -52);
    set_x(23, -115);
    set_x(24, -60);
    set_x(25, 12);
    set_x(26, 59);
    set_x(27, -15);
    set_x(28, 54);
    set_x(29, -126);
    set_x(30, -79);
    set_x(31, -99);
    set_x(32, 106);
    set_x(33, 49);
    set_x(34, 45);
    set_x(35, 7);
    set_x(36, 96);
    set_x(37, 50);
    set_x(38, 55);
    set_x(39, -76);
    set_x(40, 4);
    set_x(41, 37);
    set_x(42, 47);
    set_x(43, -62);
    set_x(44, 90);
    set_x(45, -31);
    set_x(46, 88);
    set_x(47, -83);
    set_x(48, -97);
    set_x(49, -4);
    set_x(50, 83);
    set_x(51, 90);
    set_x(52, -73);
    set_x(53, -120);
    set_x(54, -27);
    set_x(55, 90);
    set_x(56, 77);
    set_x(57, 63);
    set_x(58, -8);
    set_x(59, -100);
    set_x(60, -64);
    set_x(61, -45);
    set_x(62, 37);
    set_x(63, 94);
    #1;
    for (int r = 0; r < M; r++) begin
      if ($signed(y_direct[r*ACCW +: ACCW]) !== expected_y(57, r)) begin
        $display("DIRECT_MISMATCH tc=57 row=%0d got=%0d exp=%0d", r, $signed(y_direct[r*ACCW +: ACCW]), expected_y(57, r));
        errors++;
      end else begin
        checks++;
      end
      if ($signed(y_pair[r*ACCW +: ACCW]) !== expected_y(57, r)) begin
        $display("PAIR_MISMATCH tc=57 row=%0d got=%0d exp=%0d", r, $signed(y_pair[r*ACCW +: ACCW]), expected_y(57, r));
        errors++;
      end else begin
        checks++;
      end
    end
    i_x_flat = '0;
    set_x(0, 22);
    set_x(1, 4);
    set_x(2, -76);
    set_x(3, -100);
    set_x(4, 7);
    set_x(5, -38);
    set_x(6, -9);
    set_x(7, -55);
    set_x(8, 85);
    set_x(9, 119);
    set_x(10, -85);
    set_x(11, -41);
    set_x(12, 104);
    set_x(13, -37);
    set_x(14, 116);
    set_x(15, 111);
    set_x(16, -10);
    set_x(17, 41);
    set_x(18, 125);
    set_x(19, 44);
    set_x(20, 20);
    set_x(21, -55);
    set_x(22, -54);
    set_x(23, 6);
    set_x(24, -15);
    set_x(25, -66);
    set_x(26, 11);
    set_x(27, 82);
    set_x(28, -44);
    set_x(29, 3);
    set_x(30, 26);
    set_x(31, -99);
    set_x(32, -70);
    set_x(33, 43);
    set_x(34, 75);
    set_x(35, 45);
    set_x(36, -104);
    set_x(37, -15);
    set_x(38, 81);
    set_x(39, -92);
    set_x(40, 72);
    set_x(41, -67);
    set_x(42, 49);
    set_x(43, -29);
    set_x(44, 109);
    set_x(45, -66);
    set_x(46, -33);
    set_x(47, 14);
    set_x(48, 47);
    set_x(49, 48);
    set_x(50, 34);
    set_x(51, -3);
    set_x(52, 36);
    set_x(53, -70);
    set_x(54, -14);
    set_x(55, 122);
    set_x(56, 125);
    set_x(57, -57);
    set_x(58, -84);
    set_x(59, 122);
    set_x(60, 91);
    set_x(61, 121);
    set_x(62, -31);
    set_x(63, -79);
    #1;
    for (int r = 0; r < M; r++) begin
      if ($signed(y_direct[r*ACCW +: ACCW]) !== expected_y(58, r)) begin
        $display("DIRECT_MISMATCH tc=58 row=%0d got=%0d exp=%0d", r, $signed(y_direct[r*ACCW +: ACCW]), expected_y(58, r));
        errors++;
      end else begin
        checks++;
      end
      if ($signed(y_pair[r*ACCW +: ACCW]) !== expected_y(58, r)) begin
        $display("PAIR_MISMATCH tc=58 row=%0d got=%0d exp=%0d", r, $signed(y_pair[r*ACCW +: ACCW]), expected_y(58, r));
        errors++;
      end else begin
        checks++;
      end
    end
    i_x_flat = '0;
    set_x(0, -115);
    set_x(1, -34);
    set_x(2, -12);
    set_x(3, 92);
    set_x(4, 113);
    set_x(5, 6);
    set_x(6, 123);
    set_x(7, -39);
    set_x(8, -14);
    set_x(9, -110);
    set_x(10, -33);
    set_x(11, 54);
    set_x(12, -108);
    set_x(13, 58);
    set_x(14, 43);
    set_x(15, 74);
    set_x(16, -5);
    set_x(17, 46);
    set_x(18, 84);
    set_x(19, 98);
    set_x(20, 121);
    set_x(21, 46);
    set_x(22, 61);
    set_x(23, -101);
    set_x(24, -51);
    set_x(25, -2);
    set_x(26, -112);
    set_x(27, 31);
    set_x(28, -121);
    set_x(29, -11);
    set_x(30, -96);
    set_x(31, 42);
    set_x(32, 67);
    set_x(33, 94);
    set_x(34, 75);
    set_x(35, -12);
    set_x(36, -103);
    set_x(37, -38);
    set_x(38, -93);
    set_x(39, 90);
    set_x(40, -33);
    set_x(41, 4);
    set_x(42, 30);
    set_x(43, 7);
    set_x(44, -25);
    set_x(45, -6);
    set_x(46, -72);
    set_x(47, 54);
    set_x(48, 96);
    set_x(49, -61);
    set_x(50, -4);
    set_x(51, -92);
    set_x(52, 118);
    set_x(53, -23);
    set_x(54, -43);
    set_x(55, 36);
    set_x(56, -1);
    set_x(57, 64);
    set_x(58, 69);
    set_x(59, 40);
    set_x(60, -50);
    set_x(61, -20);
    set_x(62, 35);
    set_x(63, -58);
    #1;
    for (int r = 0; r < M; r++) begin
      if ($signed(y_direct[r*ACCW +: ACCW]) !== expected_y(59, r)) begin
        $display("DIRECT_MISMATCH tc=59 row=%0d got=%0d exp=%0d", r, $signed(y_direct[r*ACCW +: ACCW]), expected_y(59, r));
        errors++;
      end else begin
        checks++;
      end
      if ($signed(y_pair[r*ACCW +: ACCW]) !== expected_y(59, r)) begin
        $display("PAIR_MISMATCH tc=59 row=%0d got=%0d exp=%0d", r, $signed(y_pair[r*ACCW +: ACCW]), expected_y(59, r));
        errors++;
      end else begin
        checks++;
      end
    end
    i_x_flat = '0;
    set_x(0, -112);
    set_x(1, 68);
    set_x(2, -56);
    set_x(3, -6);
    set_x(4, 83);
    set_x(5, 119);
    set_x(6, -105);
    set_x(7, -29);
    set_x(8, -101);
    set_x(9, 63);
    set_x(10, -76);
    set_x(11, 44);
    set_x(12, 33);
    set_x(13, 95);
    set_x(14, -34);
    set_x(15, -30);
    set_x(16, 56);
    set_x(17, -89);
    set_x(18, 126);
    set_x(19, 89);
    set_x(20, 78);
    set_x(21, 118);
    set_x(22, -112);
    set_x(23, 70);
    set_x(24, -72);
    set_x(25, -111);
    set_x(26, 47);
    set_x(27, -124);
    set_x(28, -77);
    set_x(29, -109);
    set_x(30, -17);
    set_x(31, -94);
    set_x(32, -61);
    set_x(33, -18);
    set_x(34, 8);
    set_x(35, -104);
    set_x(36, 89);
    set_x(37, -72);
    set_x(38, -44);
    set_x(39, 24);
    set_x(40, -3);
    set_x(41, -72);
    set_x(42, -75);
    set_x(43, 35);
    set_x(44, 90);
    set_x(45, 116);
    set_x(46, -124);
    set_x(47, -79);
    set_x(48, -120);
    set_x(49, 23);
    set_x(50, 44);
    set_x(51, 122);
    set_x(52, -23);
    set_x(53, 90);
    set_x(54, 127);
    set_x(55, -47);
    set_x(56, -34);
    set_x(57, -82);
    set_x(58, 106);
    set_x(59, 15);
    set_x(60, -30);
    set_x(61, 111);
    set_x(62, -116);
    set_x(63, 2);
    #1;
    for (int r = 0; r < M; r++) begin
      if ($signed(y_direct[r*ACCW +: ACCW]) !== expected_y(60, r)) begin
        $display("DIRECT_MISMATCH tc=60 row=%0d got=%0d exp=%0d", r, $signed(y_direct[r*ACCW +: ACCW]), expected_y(60, r));
        errors++;
      end else begin
        checks++;
      end
      if ($signed(y_pair[r*ACCW +: ACCW]) !== expected_y(60, r)) begin
        $display("PAIR_MISMATCH tc=60 row=%0d got=%0d exp=%0d", r, $signed(y_pair[r*ACCW +: ACCW]), expected_y(60, r));
        errors++;
      end else begin
        checks++;
      end
    end
    i_x_flat = '0;
    set_x(0, 24);
    set_x(1, -30);
    set_x(2, 28);
    set_x(3, 26);
    set_x(4, 50);
    set_x(5, -37);
    set_x(6, 102);
    set_x(7, 104);
    set_x(8, 87);
    set_x(9, -63);
    set_x(10, 79);
    set_x(11, 96);
    set_x(12, -114);
    set_x(13, 19);
    set_x(14, -57);
    set_x(15, -94);
    set_x(16, -86);
    set_x(17, 4);
    set_x(18, -86);
    set_x(19, -11);
    set_x(20, 37);
    set_x(21, 12);
    set_x(22, 31);
    set_x(23, -112);
    set_x(24, 3);
    set_x(25, 124);
    set_x(26, -120);
    set_x(27, 55);
    set_x(28, 102);
    set_x(29, 42);
    set_x(30, 118);
    set_x(31, -79);
    set_x(32, 14);
    set_x(33, -79);
    set_x(34, -17);
    set_x(35, 24);
    set_x(36, -119);
    set_x(37, 125);
    set_x(38, -16);
    set_x(39, -117);
    set_x(40, 125);
    set_x(41, 117);
    set_x(42, -118);
    set_x(43, -63);
    set_x(44, 81);
    set_x(45, -85);
    set_x(46, -81);
    set_x(47, -61);
    set_x(48, 33);
    set_x(49, -57);
    set_x(50, 16);
    set_x(51, 53);
    set_x(52, 36);
    set_x(53, -88);
    set_x(54, -25);
    set_x(55, 91);
    set_x(56, 103);
    set_x(57, 107);
    set_x(58, -72);
    set_x(59, -110);
    set_x(60, 92);
    set_x(61, 99);
    set_x(62, 75);
    set_x(63, 38);
    #1;
    for (int r = 0; r < M; r++) begin
      if ($signed(y_direct[r*ACCW +: ACCW]) !== expected_y(61, r)) begin
        $display("DIRECT_MISMATCH tc=61 row=%0d got=%0d exp=%0d", r, $signed(y_direct[r*ACCW +: ACCW]), expected_y(61, r));
        errors++;
      end else begin
        checks++;
      end
      if ($signed(y_pair[r*ACCW +: ACCW]) !== expected_y(61, r)) begin
        $display("PAIR_MISMATCH tc=61 row=%0d got=%0d exp=%0d", r, $signed(y_pair[r*ACCW +: ACCW]), expected_y(61, r));
        errors++;
      end else begin
        checks++;
      end
    end
    i_x_flat = '0;
    set_x(0, -122);
    set_x(1, -60);
    set_x(2, 92);
    set_x(3, 77);
    set_x(4, 58);
    set_x(5, 56);
    set_x(6, 92);
    set_x(7, 11);
    set_x(8, 12);
    set_x(9, -13);
    set_x(10, -112);
    set_x(11, 42);
    set_x(12, 125);
    set_x(13, -123);
    set_x(14, -91);
    set_x(15, 51);
    set_x(16, -125);
    set_x(17, 12);
    set_x(18, -55);
    set_x(19, 119);
    set_x(20, 33);
    set_x(21, 2);
    set_x(22, -120);
    set_x(23, -125);
    set_x(24, -90);
    set_x(25, 111);
    set_x(26, 33);
    set_x(27, 98);
    set_x(28, 53);
    set_x(29, -105);
    set_x(30, 82);
    set_x(31, 68);
    set_x(32, 26);
    set_x(33, -17);
    set_x(34, 81);
    set_x(35, -5);
    set_x(36, -5);
    set_x(37, -84);
    set_x(38, 64);
    set_x(39, 74);
    set_x(40, -47);
    set_x(41, 82);
    set_x(42, 25);
    set_x(43, 111);
    set_x(44, 52);
    set_x(45, 23);
    set_x(46, -72);
    set_x(47, -44);
    set_x(48, -45);
    set_x(49, 93);
    set_x(50, -88);
    set_x(51, 36);
    set_x(52, -111);
    set_x(53, 67);
    set_x(54, 13);
    set_x(55, -65);
    set_x(56, 8);
    set_x(57, 111);
    set_x(58, -50);
    set_x(59, -98);
    set_x(60, -6);
    set_x(61, -10);
    set_x(62, -20);
    set_x(63, 14);
    #1;
    for (int r = 0; r < M; r++) begin
      if ($signed(y_direct[r*ACCW +: ACCW]) !== expected_y(62, r)) begin
        $display("DIRECT_MISMATCH tc=62 row=%0d got=%0d exp=%0d", r, $signed(y_direct[r*ACCW +: ACCW]), expected_y(62, r));
        errors++;
      end else begin
        checks++;
      end
      if ($signed(y_pair[r*ACCW +: ACCW]) !== expected_y(62, r)) begin
        $display("PAIR_MISMATCH tc=62 row=%0d got=%0d exp=%0d", r, $signed(y_pair[r*ACCW +: ACCW]), expected_y(62, r));
        errors++;
      end else begin
        checks++;
      end
    end
    i_x_flat = '0;
    set_x(0, 83);
    set_x(1, 36);
    set_x(2, -51);
    set_x(3, 50);
    set_x(4, 12);
    set_x(5, 50);
    set_x(6, 71);
    set_x(7, 121);
    set_x(8, 100);
    set_x(9, 23);
    set_x(10, -41);
    set_x(11, -124);
    set_x(12, 87);
    set_x(13, 118);
    set_x(14, -127);
    set_x(15, -111);
    set_x(16, 26);
    set_x(17, 122);
    set_x(18, 47);
    set_x(19, -62);
    set_x(20, -84);
    set_x(21, -108);
    set_x(22, -50);
    set_x(23, -109);
    set_x(24, 53);
    set_x(25, -47);
    set_x(26, 89);
    set_x(27, 24);
    set_x(28, 110);
    set_x(29, -96);
    set_x(30, 20);
    set_x(31, -128);
    set_x(32, 26);
    set_x(33, 82);
    set_x(34, -120);
    set_x(35, 79);
    set_x(36, 24);
    set_x(37, -113);
    set_x(38, 55);
    set_x(39, 35);
    set_x(40, -55);
    set_x(41, -70);
    set_x(42, 108);
    set_x(43, 99);
    set_x(44, -62);
    set_x(45, 118);
    set_x(46, 91);
    set_x(47, -127);
    set_x(48, -52);
    set_x(49, 126);
    set_x(50, -99);
    set_x(51, -91);
    set_x(52, 40);
    set_x(53, 27);
    set_x(54, 37);
    set_x(55, -59);
    set_x(56, 14);
    set_x(57, -107);
    set_x(58, -35);
    set_x(59, 73);
    set_x(60, 72);
    set_x(61, -104);
    set_x(62, -83);
    set_x(63, -72);
    #1;
    for (int r = 0; r < M; r++) begin
      if ($signed(y_direct[r*ACCW +: ACCW]) !== expected_y(63, r)) begin
        $display("DIRECT_MISMATCH tc=63 row=%0d got=%0d exp=%0d", r, $signed(y_direct[r*ACCW +: ACCW]), expected_y(63, r));
        errors++;
      end else begin
        checks++;
      end
      if ($signed(y_pair[r*ACCW +: ACCW]) !== expected_y(63, r)) begin
        $display("PAIR_MISMATCH tc=63 row=%0d got=%0d exp=%0d", r, $signed(y_pair[r*ACCW +: ACCW]), expected_y(63, r));
        errors++;
      end else begin
        checks++;
      end
    end
    i_x_flat = '0;
    set_x(0, 101);
    set_x(1, -11);
    set_x(2, 24);
    set_x(3, -24);
    set_x(4, 118);
    set_x(5, -72);
    set_x(6, -85);
    set_x(7, 48);
    set_x(8, 93);
    set_x(9, -113);
    set_x(10, 123);
    set_x(11, -40);
    set_x(12, -51);
    set_x(13, -123);
    set_x(14, -16);
    set_x(15, 113);
    set_x(16, 10);
    set_x(17, -49);
    set_x(18, 59);
    set_x(19, 6);
    set_x(20, -31);
    set_x(21, -95);
    set_x(22, -6);
    set_x(23, 11);
    set_x(24, 124);
    set_x(25, -74);
    set_x(26, -77);
    set_x(27, 14);
    set_x(28, -31);
    set_x(29, 42);
    set_x(30, -60);
    set_x(31, -125);
    set_x(32, 88);
    set_x(33, -128);
    set_x(34, -80);
    set_x(35, -93);
    set_x(36, 33);
    set_x(37, 25);
    set_x(38, 9);
    set_x(39, 71);
    set_x(40, 41);
    set_x(41, -33);
    set_x(42, -45);
    set_x(43, -127);
    set_x(44, 37);
    set_x(45, -46);
    set_x(46, -116);
    set_x(47, 20);
    set_x(48, -116);
    set_x(49, -1);
    set_x(50, -32);
    set_x(51, -13);
    set_x(52, 120);
    set_x(53, -65);
    set_x(54, 40);
    set_x(55, 66);
    set_x(56, -12);
    set_x(57, 84);
    set_x(58, 55);
    set_x(59, -115);
    set_x(60, 111);
    set_x(61, 124);
    set_x(62, -128);
    set_x(63, -97);
    #1;
    for (int r = 0; r < M; r++) begin
      if ($signed(y_direct[r*ACCW +: ACCW]) !== expected_y(64, r)) begin
        $display("DIRECT_MISMATCH tc=64 row=%0d got=%0d exp=%0d", r, $signed(y_direct[r*ACCW +: ACCW]), expected_y(64, r));
        errors++;
      end else begin
        checks++;
      end
      if ($signed(y_pair[r*ACCW +: ACCW]) !== expected_y(64, r)) begin
        $display("PAIR_MISMATCH tc=64 row=%0d got=%0d exp=%0d", r, $signed(y_pair[r*ACCW +: ACCW]), expected_y(64, r));
        errors++;
      end else begin
        checks++;
      end
    end
    i_x_flat = '0;
    set_x(0, -6);
    set_x(1, -78);
    set_x(2, 33);
    set_x(3, 1);
    set_x(4, 13);
    set_x(5, 127);
    set_x(6, 8);
    set_x(7, 108);
    set_x(8, -48);
    set_x(9, 81);
    set_x(10, 40);
    set_x(11, -94);
    set_x(12, -53);
    set_x(13, 54);
    set_x(14, 38);
    set_x(15, 114);
    set_x(16, -68);
    set_x(17, 49);
    set_x(18, 122);
    set_x(19, -73);
    set_x(20, -121);
    set_x(21, 15);
    set_x(22, 108);
    set_x(23, 57);
    set_x(24, 4);
    set_x(25, 126);
    set_x(26, -128);
    set_x(27, 13);
    set_x(28, -102);
    set_x(29, 104);
    set_x(30, 80);
    set_x(31, 126);
    set_x(32, 10);
    set_x(33, 119);
    set_x(34, -89);
    set_x(35, -108);
    set_x(36, 127);
    set_x(37, 95);
    set_x(38, 54);
    set_x(39, 41);
    set_x(40, 57);
    set_x(41, -33);
    set_x(42, -70);
    set_x(43, -106);
    set_x(44, 16);
    set_x(45, 49);
    set_x(46, -103);
    set_x(47, 33);
    set_x(48, 93);
    set_x(49, 71);
    set_x(50, -62);
    set_x(51, 74);
    set_x(52, 91);
    set_x(53, -14);
    set_x(54, -66);
    set_x(55, 111);
    set_x(56, 3);
    set_x(57, -43);
    set_x(58, -43);
    set_x(59, -99);
    set_x(60, -117);
    set_x(61, -13);
    set_x(62, 127);
    set_x(63, -97);
    #1;
    for (int r = 0; r < M; r++) begin
      if ($signed(y_direct[r*ACCW +: ACCW]) !== expected_y(65, r)) begin
        $display("DIRECT_MISMATCH tc=65 row=%0d got=%0d exp=%0d", r, $signed(y_direct[r*ACCW +: ACCW]), expected_y(65, r));
        errors++;
      end else begin
        checks++;
      end
      if ($signed(y_pair[r*ACCW +: ACCW]) !== expected_y(65, r)) begin
        $display("PAIR_MISMATCH tc=65 row=%0d got=%0d exp=%0d", r, $signed(y_pair[r*ACCW +: ACCW]), expected_y(65, r));
        errors++;
      end else begin
        checks++;
      end
    end
    i_x_flat = '0;
    set_x(0, 13);
    set_x(1, 16);
    set_x(2, -8);
    set_x(3, -93);
    set_x(4, -97);
    set_x(5, 83);
    set_x(6, 72);
    set_x(7, 51);
    set_x(8, -37);
    set_x(9, -91);
    set_x(10, 114);
    set_x(11, 63);
    set_x(12, -67);
    set_x(13, 6);
    set_x(14, 96);
    set_x(15, -128);
    set_x(16, 52);
    set_x(17, 11);
    set_x(18, -6);
    set_x(19, 115);
    set_x(20, 20);
    set_x(21, -112);
    set_x(22, 62);
    set_x(23, 56);
    set_x(24, -41);
    set_x(25, 30);
    set_x(26, -45);
    set_x(27, 16);
    set_x(28, -128);
    set_x(29, -84);
    set_x(30, 70);
    set_x(31, -107);
    set_x(32, 13);
    set_x(33, 99);
    set_x(34, 117);
    set_x(35, 55);
    set_x(36, 59);
    set_x(37, 80);
    set_x(38, 59);
    set_x(39, -4);
    set_x(40, 120);
    set_x(41, 8);
    set_x(42, -13);
    set_x(43, -25);
    set_x(44, 24);
    set_x(45, -126);
    set_x(46, 14);
    set_x(47, -68);
    set_x(48, 124);
    set_x(49, -68);
    set_x(50, -85);
    set_x(51, -91);
    set_x(52, -31);
    set_x(53, -68);
    set_x(54, -28);
    set_x(55, -39);
    set_x(56, 22);
    set_x(57, 54);
    set_x(58, 107);
    set_x(59, -91);
    set_x(60, 126);
    set_x(61, -22);
    set_x(62, 0);
    set_x(63, -18);
    #1;
    for (int r = 0; r < M; r++) begin
      if ($signed(y_direct[r*ACCW +: ACCW]) !== expected_y(66, r)) begin
        $display("DIRECT_MISMATCH tc=66 row=%0d got=%0d exp=%0d", r, $signed(y_direct[r*ACCW +: ACCW]), expected_y(66, r));
        errors++;
      end else begin
        checks++;
      end
      if ($signed(y_pair[r*ACCW +: ACCW]) !== expected_y(66, r)) begin
        $display("PAIR_MISMATCH tc=66 row=%0d got=%0d exp=%0d", r, $signed(y_pair[r*ACCW +: ACCW]), expected_y(66, r));
        errors++;
      end else begin
        checks++;
      end
    end
    i_x_flat = '0;
    set_x(0, -40);
    set_x(1, -127);
    set_x(2, -73);
    set_x(3, -94);
    set_x(4, -83);
    set_x(5, -103);
    set_x(6, 29);
    set_x(7, 43);
    set_x(8, -84);
    set_x(9, -76);
    set_x(10, -7);
    set_x(11, -123);
    set_x(12, 109);
    set_x(13, -73);
    set_x(14, 40);
    set_x(15, 21);
    set_x(16, 104);
    set_x(17, -65);
    set_x(18, 18);
    set_x(19, -69);
    set_x(20, -65);
    set_x(21, -62);
    set_x(22, 39);
    set_x(23, -57);
    set_x(24, 0);
    set_x(25, -68);
    set_x(26, -79);
    set_x(27, -81);
    set_x(28, 105);
    set_x(29, -90);
    set_x(30, -58);
    set_x(31, 92);
    set_x(32, -70);
    set_x(33, 40);
    set_x(34, 55);
    set_x(35, 41);
    set_x(36, 62);
    set_x(37, 58);
    set_x(38, -66);
    set_x(39, 49);
    set_x(40, -80);
    set_x(41, 104);
    set_x(42, 126);
    set_x(43, -107);
    set_x(44, 81);
    set_x(45, -52);
    set_x(46, -79);
    set_x(47, -3);
    set_x(48, 50);
    set_x(49, 49);
    set_x(50, 79);
    set_x(51, 119);
    set_x(52, 50);
    set_x(53, -47);
    set_x(54, 63);
    set_x(55, 109);
    set_x(56, 95);
    set_x(57, -105);
    set_x(58, -108);
    set_x(59, -77);
    set_x(60, 23);
    set_x(61, -87);
    set_x(62, -7);
    set_x(63, -52);
    #1;
    for (int r = 0; r < M; r++) begin
      if ($signed(y_direct[r*ACCW +: ACCW]) !== expected_y(67, r)) begin
        $display("DIRECT_MISMATCH tc=67 row=%0d got=%0d exp=%0d", r, $signed(y_direct[r*ACCW +: ACCW]), expected_y(67, r));
        errors++;
      end else begin
        checks++;
      end
      if ($signed(y_pair[r*ACCW +: ACCW]) !== expected_y(67, r)) begin
        $display("PAIR_MISMATCH tc=67 row=%0d got=%0d exp=%0d", r, $signed(y_pair[r*ACCW +: ACCW]), expected_y(67, r));
        errors++;
      end else begin
        checks++;
      end
    end
    i_x_flat = '0;
    set_x(0, -92);
    set_x(1, 32);
    set_x(2, -67);
    set_x(3, -28);
    set_x(4, -40);
    set_x(5, 33);
    set_x(6, -44);
    set_x(7, 63);
    set_x(8, -23);
    set_x(9, 20);
    set_x(10, -37);
    set_x(11, -22);
    set_x(12, -47);
    set_x(13, -95);
    set_x(14, -87);
    set_x(15, -68);
    set_x(16, -109);
    set_x(17, -106);
    set_x(18, 114);
    set_x(19, 82);
    set_x(20, -106);
    set_x(21, -45);
    set_x(22, 69);
    set_x(23, -5);
    set_x(24, -34);
    set_x(25, 54);
    set_x(26, 108);
    set_x(27, 13);
    set_x(28, -60);
    set_x(29, 81);
    set_x(30, 58);
    set_x(31, 94);
    set_x(32, 115);
    set_x(33, 67);
    set_x(34, 108);
    set_x(35, -85);
    set_x(36, 88);
    set_x(37, 77);
    set_x(38, 8);
    set_x(39, -36);
    set_x(40, 45);
    set_x(41, -42);
    set_x(42, 127);
    set_x(43, -90);
    set_x(44, -73);
    set_x(45, 117);
    set_x(46, 16);
    set_x(47, 58);
    set_x(48, 39);
    set_x(49, -125);
    set_x(50, -71);
    set_x(51, -24);
    set_x(52, -66);
    set_x(53, -54);
    set_x(54, -44);
    set_x(55, -4);
    set_x(56, -89);
    set_x(57, -23);
    set_x(58, -123);
    set_x(59, 94);
    set_x(60, -127);
    set_x(61, -71);
    set_x(62, -106);
    set_x(63, 92);
    #1;
    for (int r = 0; r < M; r++) begin
      if ($signed(y_direct[r*ACCW +: ACCW]) !== expected_y(68, r)) begin
        $display("DIRECT_MISMATCH tc=68 row=%0d got=%0d exp=%0d", r, $signed(y_direct[r*ACCW +: ACCW]), expected_y(68, r));
        errors++;
      end else begin
        checks++;
      end
      if ($signed(y_pair[r*ACCW +: ACCW]) !== expected_y(68, r)) begin
        $display("PAIR_MISMATCH tc=68 row=%0d got=%0d exp=%0d", r, $signed(y_pair[r*ACCW +: ACCW]), expected_y(68, r));
        errors++;
      end else begin
        checks++;
      end
    end
    i_x_flat = '0;
    set_x(0, -6);
    set_x(1, 105);
    set_x(2, 3);
    set_x(3, -59);
    set_x(4, 95);
    set_x(5, -35);
    set_x(6, 12);
    set_x(7, -91);
    set_x(8, 99);
    set_x(9, -18);
    set_x(10, -32);
    set_x(11, -118);
    set_x(12, -77);
    set_x(13, 116);
    set_x(14, 2);
    set_x(15, 80);
    set_x(16, -87);
    set_x(17, -37);
    set_x(18, 88);
    set_x(19, 44);
    set_x(20, -89);
    set_x(21, 87);
    set_x(22, 4);
    set_x(23, -124);
    set_x(24, -83);
    set_x(25, -79);
    set_x(26, 4);
    set_x(27, -71);
    set_x(28, -106);
    set_x(29, -89);
    set_x(30, 53);
    set_x(31, -90);
    set_x(32, 117);
    set_x(33, 93);
    set_x(34, -68);
    set_x(35, -40);
    set_x(36, 44);
    set_x(37, 100);
    set_x(38, 67);
    set_x(39, 120);
    set_x(40, 65);
    set_x(41, -76);
    set_x(42, -20);
    set_x(43, 16);
    set_x(44, 79);
    set_x(45, -81);
    set_x(46, 111);
    set_x(47, 53);
    set_x(48, 101);
    set_x(49, 126);
    set_x(50, -105);
    set_x(51, 56);
    set_x(52, -8);
    set_x(53, 68);
    set_x(54, -46);
    set_x(55, -119);
    set_x(56, -53);
    set_x(57, -42);
    set_x(58, 105);
    set_x(59, 70);
    set_x(60, -78);
    set_x(61, 93);
    set_x(62, -118);
    set_x(63, 85);
    #1;
    for (int r = 0; r < M; r++) begin
      if ($signed(y_direct[r*ACCW +: ACCW]) !== expected_y(69, r)) begin
        $display("DIRECT_MISMATCH tc=69 row=%0d got=%0d exp=%0d", r, $signed(y_direct[r*ACCW +: ACCW]), expected_y(69, r));
        errors++;
      end else begin
        checks++;
      end
      if ($signed(y_pair[r*ACCW +: ACCW]) !== expected_y(69, r)) begin
        $display("PAIR_MISMATCH tc=69 row=%0d got=%0d exp=%0d", r, $signed(y_pair[r*ACCW +: ACCW]), expected_y(69, r));
        errors++;
      end else begin
        checks++;
      end
    end
    i_x_flat = '0;
    set_x(0, 73);
    set_x(1, 103);
    set_x(2, 37);
    set_x(3, 106);
    set_x(4, 82);
    set_x(5, 93);
    set_x(6, 94);
    set_x(7, -62);
    set_x(8, 32);
    set_x(9, 119);
    set_x(10, -113);
    set_x(11, 47);
    set_x(12, 121);
    set_x(13, 74);
    set_x(14, -19);
    set_x(15, -86);
    set_x(16, 67);
    set_x(17, 95);
    set_x(18, -24);
    set_x(19, 7);
    set_x(20, 53);
    set_x(21, -124);
    set_x(22, -74);
    set_x(23, 60);
    set_x(24, -50);
    set_x(25, -91);
    set_x(26, 88);
    set_x(27, 40);
    set_x(28, -117);
    set_x(29, 106);
    set_x(30, 54);
    set_x(31, -74);
    set_x(32, -117);
    set_x(33, -116);
    set_x(34, -105);
    set_x(35, -75);
    set_x(36, 80);
    set_x(37, 55);
    set_x(38, -92);
    set_x(39, -58);
    set_x(40, 2);
    set_x(41, -17);
    set_x(42, -54);
    set_x(43, 109);
    set_x(44, 81);
    set_x(45, -112);
    set_x(46, 94);
    set_x(47, 83);
    set_x(48, 44);
    set_x(49, -67);
    set_x(50, 94);
    set_x(51, 52);
    set_x(52, -43);
    set_x(53, -31);
    set_x(54, 34);
    set_x(55, -18);
    set_x(56, -104);
    set_x(57, 41);
    set_x(58, 70);
    set_x(59, -4);
    set_x(60, -6);
    set_x(61, -93);
    set_x(62, -14);
    set_x(63, 3);
    #1;
    for (int r = 0; r < M; r++) begin
      if ($signed(y_direct[r*ACCW +: ACCW]) !== expected_y(70, r)) begin
        $display("DIRECT_MISMATCH tc=70 row=%0d got=%0d exp=%0d", r, $signed(y_direct[r*ACCW +: ACCW]), expected_y(70, r));
        errors++;
      end else begin
        checks++;
      end
      if ($signed(y_pair[r*ACCW +: ACCW]) !== expected_y(70, r)) begin
        $display("PAIR_MISMATCH tc=70 row=%0d got=%0d exp=%0d", r, $signed(y_pair[r*ACCW +: ACCW]), expected_y(70, r));
        errors++;
      end else begin
        checks++;
      end
    end
    i_x_flat = '0;
    set_x(0, -10);
    set_x(1, 16);
    set_x(2, -21);
    set_x(3, 67);
    set_x(4, 79);
    set_x(5, 68);
    set_x(6, 1);
    set_x(7, 118);
    set_x(8, -88);
    set_x(9, 33);
    set_x(10, -125);
    set_x(11, -33);
    set_x(12, -34);
    set_x(13, -114);
    set_x(14, 56);
    set_x(15, -61);
    set_x(16, -68);
    set_x(17, 86);
    set_x(18, -95);
    set_x(19, -53);
    set_x(20, -61);
    set_x(21, 48);
    set_x(22, -10);
    set_x(23, 34);
    set_x(24, 32);
    set_x(25, 60);
    set_x(26, 94);
    set_x(27, 102);
    set_x(28, 66);
    set_x(29, 32);
    set_x(30, 39);
    set_x(31, 23);
    set_x(32, -3);
    set_x(33, -1);
    set_x(34, -38);
    set_x(35, -97);
    set_x(36, -90);
    set_x(37, -103);
    set_x(38, -120);
    set_x(39, -119);
    set_x(40, -87);
    set_x(41, -8);
    set_x(42, -39);
    set_x(43, 55);
    set_x(44, -116);
    set_x(45, 109);
    set_x(46, -119);
    set_x(47, 64);
    set_x(48, -77);
    set_x(49, -70);
    set_x(50, 80);
    set_x(51, -91);
    set_x(52, 51);
    set_x(53, 74);
    set_x(54, 107);
    set_x(55, -78);
    set_x(56, 9);
    set_x(57, -116);
    set_x(58, -4);
    set_x(59, -105);
    set_x(60, -46);
    set_x(61, 5);
    set_x(62, -105);
    set_x(63, -126);
    #1;
    for (int r = 0; r < M; r++) begin
      if ($signed(y_direct[r*ACCW +: ACCW]) !== expected_y(71, r)) begin
        $display("DIRECT_MISMATCH tc=71 row=%0d got=%0d exp=%0d", r, $signed(y_direct[r*ACCW +: ACCW]), expected_y(71, r));
        errors++;
      end else begin
        checks++;
      end
      if ($signed(y_pair[r*ACCW +: ACCW]) !== expected_y(71, r)) begin
        $display("PAIR_MISMATCH tc=71 row=%0d got=%0d exp=%0d", r, $signed(y_pair[r*ACCW +: ACCW]), expected_y(71, r));
        errors++;
      end else begin
        checks++;
      end
    end
    i_x_flat = '0;
    set_x(0, -77);
    set_x(1, 111);
    set_x(2, -59);
    set_x(3, -42);
    set_x(4, 125);
    set_x(5, -16);
    set_x(6, -35);
    set_x(7, 51);
    set_x(8, -30);
    set_x(9, -38);
    set_x(10, -70);
    set_x(11, 98);
    set_x(12, -95);
    set_x(13, -67);
    set_x(14, 88);
    set_x(15, -25);
    set_x(16, -117);
    set_x(17, 78);
    set_x(18, -96);
    set_x(19, 35);
    set_x(20, 109);
    set_x(21, 116);
    set_x(22, 42);
    set_x(23, 8);
    set_x(24, 15);
    set_x(25, -54);
    set_x(26, -76);
    set_x(27, 7);
    set_x(28, 109);
    set_x(29, 95);
    set_x(30, -61);
    set_x(31, -91);
    set_x(32, 127);
    set_x(33, 96);
    set_x(34, -21);
    set_x(35, -50);
    set_x(36, -89);
    set_x(37, 116);
    set_x(38, -121);
    set_x(39, -118);
    set_x(40, -63);
    set_x(41, 2);
    set_x(42, -120);
    set_x(43, -108);
    set_x(44, 112);
    set_x(45, -58);
    set_x(46, -75);
    set_x(47, -108);
    set_x(48, -83);
    set_x(49, -57);
    set_x(50, 90);
    set_x(51, 2);
    set_x(52, -72);
    set_x(53, -7);
    set_x(54, 98);
    set_x(55, -104);
    set_x(56, 86);
    set_x(57, -59);
    set_x(58, 8);
    set_x(59, 3);
    set_x(60, 123);
    set_x(61, 96);
    set_x(62, 44);
    set_x(63, 25);
    #1;
    for (int r = 0; r < M; r++) begin
      if ($signed(y_direct[r*ACCW +: ACCW]) !== expected_y(72, r)) begin
        $display("DIRECT_MISMATCH tc=72 row=%0d got=%0d exp=%0d", r, $signed(y_direct[r*ACCW +: ACCW]), expected_y(72, r));
        errors++;
      end else begin
        checks++;
      end
      if ($signed(y_pair[r*ACCW +: ACCW]) !== expected_y(72, r)) begin
        $display("PAIR_MISMATCH tc=72 row=%0d got=%0d exp=%0d", r, $signed(y_pair[r*ACCW +: ACCW]), expected_y(72, r));
        errors++;
      end else begin
        checks++;
      end
    end
    i_x_flat = '0;
    set_x(0, -77);
    set_x(1, 73);
    set_x(2, 90);
    set_x(3, 109);
    set_x(4, -22);
    set_x(5, -13);
    set_x(6, 119);
    set_x(7, -12);
    set_x(8, -120);
    set_x(9, 72);
    set_x(10, 31);
    set_x(11, 112);
    set_x(12, 95);
    set_x(13, 52);
    set_x(14, 38);
    set_x(15, -11);
    set_x(16, 102);
    set_x(17, -62);
    set_x(18, -128);
    set_x(19, 100);
    set_x(20, -26);
    set_x(21, 3);
    set_x(22, -119);
    set_x(23, 57);
    set_x(24, 57);
    set_x(25, -1);
    set_x(26, 124);
    set_x(27, -35);
    set_x(28, 24);
    set_x(29, -79);
    set_x(30, 118);
    set_x(31, 45);
    set_x(32, 33);
    set_x(33, -93);
    set_x(34, 49);
    set_x(35, 6);
    set_x(36, 41);
    set_x(37, -112);
    set_x(38, 90);
    set_x(39, 74);
    set_x(40, 10);
    set_x(41, 83);
    set_x(42, 121);
    set_x(43, 92);
    set_x(44, 76);
    set_x(45, 33);
    set_x(46, -127);
    set_x(47, -114);
    set_x(48, 81);
    set_x(49, -20);
    set_x(50, -28);
    set_x(51, -96);
    set_x(52, 98);
    set_x(53, -65);
    set_x(54, 82);
    set_x(55, 23);
    set_x(56, 113);
    set_x(57, 35);
    set_x(58, -96);
    set_x(59, 19);
    set_x(60, 80);
    set_x(61, -10);
    set_x(62, 70);
    set_x(63, 96);
    #1;
    for (int r = 0; r < M; r++) begin
      if ($signed(y_direct[r*ACCW +: ACCW]) !== expected_y(73, r)) begin
        $display("DIRECT_MISMATCH tc=73 row=%0d got=%0d exp=%0d", r, $signed(y_direct[r*ACCW +: ACCW]), expected_y(73, r));
        errors++;
      end else begin
        checks++;
      end
      if ($signed(y_pair[r*ACCW +: ACCW]) !== expected_y(73, r)) begin
        $display("PAIR_MISMATCH tc=73 row=%0d got=%0d exp=%0d", r, $signed(y_pair[r*ACCW +: ACCW]), expected_y(73, r));
        errors++;
      end else begin
        checks++;
      end
    end
    i_x_flat = '0;
    set_x(0, 5);
    set_x(1, -86);
    set_x(2, 53);
    set_x(3, 60);
    set_x(4, 114);
    set_x(5, -5);
    set_x(6, -121);
    set_x(7, -2);
    set_x(8, -68);
    set_x(9, 26);
    set_x(10, 70);
    set_x(11, -28);
    set_x(12, 38);
    set_x(13, 69);
    set_x(14, -31);
    set_x(15, -101);
    set_x(16, 54);
    set_x(17, 113);
    set_x(18, 119);
    set_x(19, 57);
    set_x(20, 92);
    set_x(21, -54);
    set_x(22, -79);
    set_x(23, 127);
    set_x(24, -76);
    set_x(25, -98);
    set_x(26, -61);
    set_x(27, -69);
    set_x(28, 53);
    set_x(29, 79);
    set_x(30, -20);
    set_x(31, -102);
    set_x(32, 14);
    set_x(33, 117);
    set_x(34, 43);
    set_x(35, 13);
    set_x(36, -58);
    set_x(37, -31);
    set_x(38, 10);
    set_x(39, 118);
    set_x(40, 29);
    set_x(41, -52);
    set_x(42, 11);
    set_x(43, 22);
    set_x(44, 105);
    set_x(45, -12);
    set_x(46, -88);
    set_x(47, 88);
    set_x(48, 54);
    set_x(49, -104);
    set_x(50, -86);
    set_x(51, -121);
    set_x(52, 81);
    set_x(53, 94);
    set_x(54, -99);
    set_x(55, 92);
    set_x(56, -29);
    set_x(57, -74);
    set_x(58, -54);
    set_x(59, -69);
    set_x(60, 43);
    set_x(61, 37);
    set_x(62, -116);
    set_x(63, -18);
    #1;
    for (int r = 0; r < M; r++) begin
      if ($signed(y_direct[r*ACCW +: ACCW]) !== expected_y(74, r)) begin
        $display("DIRECT_MISMATCH tc=74 row=%0d got=%0d exp=%0d", r, $signed(y_direct[r*ACCW +: ACCW]), expected_y(74, r));
        errors++;
      end else begin
        checks++;
      end
      if ($signed(y_pair[r*ACCW +: ACCW]) !== expected_y(74, r)) begin
        $display("PAIR_MISMATCH tc=74 row=%0d got=%0d exp=%0d", r, $signed(y_pair[r*ACCW +: ACCW]), expected_y(74, r));
        errors++;
      end else begin
        checks++;
      end
    end
    i_x_flat = '0;
    set_x(0, -103);
    set_x(1, 68);
    set_x(2, 8);
    set_x(3, -47);
    set_x(4, 84);
    set_x(5, -30);
    set_x(6, -69);
    set_x(7, 4);
    set_x(8, 109);
    set_x(9, 0);
    set_x(10, -20);
    set_x(11, 7);
    set_x(12, 120);
    set_x(13, -63);
    set_x(14, 62);
    set_x(15, -57);
    set_x(16, 45);
    set_x(17, -72);
    set_x(18, 11);
    set_x(19, -31);
    set_x(20, 49);
    set_x(21, 8);
    set_x(22, -34);
    set_x(23, -20);
    set_x(24, 62);
    set_x(25, -111);
    set_x(26, -65);
    set_x(27, -73);
    set_x(28, 73);
    set_x(29, 105);
    set_x(30, -9);
    set_x(31, 107);
    set_x(32, -71);
    set_x(33, 43);
    set_x(34, 95);
    set_x(35, 92);
    set_x(36, 70);
    set_x(37, 55);
    set_x(38, 44);
    set_x(39, 83);
    set_x(40, -62);
    set_x(41, 37);
    set_x(42, 94);
    set_x(43, -9);
    set_x(44, 0);
    set_x(45, -94);
    set_x(46, -63);
    set_x(47, -91);
    set_x(48, -111);
    set_x(49, -76);
    set_x(50, 88);
    set_x(51, 7);
    set_x(52, -6);
    set_x(53, -72);
    set_x(54, -95);
    set_x(55, 103);
    set_x(56, 81);
    set_x(57, 110);
    set_x(58, -62);
    set_x(59, 86);
    set_x(60, 46);
    set_x(61, -47);
    set_x(62, 78);
    set_x(63, -116);
    #1;
    for (int r = 0; r < M; r++) begin
      if ($signed(y_direct[r*ACCW +: ACCW]) !== expected_y(75, r)) begin
        $display("DIRECT_MISMATCH tc=75 row=%0d got=%0d exp=%0d", r, $signed(y_direct[r*ACCW +: ACCW]), expected_y(75, r));
        errors++;
      end else begin
        checks++;
      end
      if ($signed(y_pair[r*ACCW +: ACCW]) !== expected_y(75, r)) begin
        $display("PAIR_MISMATCH tc=75 row=%0d got=%0d exp=%0d", r, $signed(y_pair[r*ACCW +: ACCW]), expected_y(75, r));
        errors++;
      end else begin
        checks++;
      end
    end
    i_x_flat = '0;
    set_x(0, -37);
    set_x(1, -15);
    set_x(2, 66);
    set_x(3, -43);
    set_x(4, 96);
    set_x(5, 120);
    set_x(6, 67);
    set_x(7, 23);
    set_x(8, -6);
    set_x(9, 2);
    set_x(10, 55);
    set_x(11, -92);
    set_x(12, -109);
    set_x(13, 125);
    set_x(14, 91);
    set_x(15, -121);
    set_x(16, -53);
    set_x(17, 100);
    set_x(18, 45);
    set_x(19, 45);
    set_x(20, 67);
    set_x(21, 12);
    set_x(22, 74);
    set_x(23, 35);
    set_x(24, -43);
    set_x(25, -7);
    set_x(26, -32);
    set_x(27, 13);
    set_x(28, -77);
    set_x(29, 0);
    set_x(30, -70);
    set_x(31, -119);
    set_x(32, 49);
    set_x(33, 42);
    set_x(34, -5);
    set_x(35, -45);
    set_x(36, -21);
    set_x(37, -15);
    set_x(38, -16);
    set_x(39, 64);
    set_x(40, -13);
    set_x(41, -127);
    set_x(42, 17);
    set_x(43, -50);
    set_x(44, -115);
    set_x(45, 64);
    set_x(46, 6);
    set_x(47, -83);
    set_x(48, 104);
    set_x(49, -34);
    set_x(50, 18);
    set_x(51, 24);
    set_x(52, 36);
    set_x(53, -5);
    set_x(54, 67);
    set_x(55, -4);
    set_x(56, 69);
    set_x(57, 47);
    set_x(58, 14);
    set_x(59, 111);
    set_x(60, -15);
    set_x(61, -26);
    set_x(62, -29);
    set_x(63, 20);
    #1;
    for (int r = 0; r < M; r++) begin
      if ($signed(y_direct[r*ACCW +: ACCW]) !== expected_y(76, r)) begin
        $display("DIRECT_MISMATCH tc=76 row=%0d got=%0d exp=%0d", r, $signed(y_direct[r*ACCW +: ACCW]), expected_y(76, r));
        errors++;
      end else begin
        checks++;
      end
      if ($signed(y_pair[r*ACCW +: ACCW]) !== expected_y(76, r)) begin
        $display("PAIR_MISMATCH tc=76 row=%0d got=%0d exp=%0d", r, $signed(y_pair[r*ACCW +: ACCW]), expected_y(76, r));
        errors++;
      end else begin
        checks++;
      end
    end
    i_x_flat = '0;
    set_x(0, 20);
    set_x(1, -16);
    set_x(2, -81);
    set_x(3, 86);
    set_x(4, 58);
    set_x(5, 33);
    set_x(6, 114);
    set_x(7, 18);
    set_x(8, -51);
    set_x(9, -33);
    set_x(10, -44);
    set_x(11, -7);
    set_x(12, 103);
    set_x(13, 4);
    set_x(14, -77);
    set_x(15, 19);
    set_x(16, -79);
    set_x(17, 3);
    set_x(18, -21);
    set_x(19, 77);
    set_x(20, -115);
    set_x(21, -21);
    set_x(22, 123);
    set_x(23, 105);
    set_x(24, 121);
    set_x(25, -36);
    set_x(26, 55);
    set_x(27, -105);
    set_x(28, -38);
    set_x(29, 68);
    set_x(30, 84);
    set_x(31, -107);
    set_x(32, -8);
    set_x(33, 103);
    set_x(34, -67);
    set_x(35, -47);
    set_x(36, -22);
    set_x(37, 25);
    set_x(38, -63);
    set_x(39, 96);
    set_x(40, 12);
    set_x(41, 17);
    set_x(42, 76);
    set_x(43, 15);
    set_x(44, -96);
    set_x(45, -16);
    set_x(46, 121);
    set_x(47, -85);
    set_x(48, 41);
    set_x(49, 2);
    set_x(50, 60);
    set_x(51, -122);
    set_x(52, 55);
    set_x(53, 104);
    set_x(54, -13);
    set_x(55, -4);
    set_x(56, -68);
    set_x(57, 124);
    set_x(58, -55);
    set_x(59, 86);
    set_x(60, -21);
    set_x(61, 124);
    set_x(62, 62);
    set_x(63, -105);
    #1;
    for (int r = 0; r < M; r++) begin
      if ($signed(y_direct[r*ACCW +: ACCW]) !== expected_y(77, r)) begin
        $display("DIRECT_MISMATCH tc=77 row=%0d got=%0d exp=%0d", r, $signed(y_direct[r*ACCW +: ACCW]), expected_y(77, r));
        errors++;
      end else begin
        checks++;
      end
      if ($signed(y_pair[r*ACCW +: ACCW]) !== expected_y(77, r)) begin
        $display("PAIR_MISMATCH tc=77 row=%0d got=%0d exp=%0d", r, $signed(y_pair[r*ACCW +: ACCW]), expected_y(77, r));
        errors++;
      end else begin
        checks++;
      end
    end
    i_x_flat = '0;
    set_x(0, -94);
    set_x(1, 53);
    set_x(2, 81);
    set_x(3, 53);
    set_x(4, -104);
    set_x(5, -18);
    set_x(6, 118);
    set_x(7, -34);
    set_x(8, -110);
    set_x(9, 91);
    set_x(10, -92);
    set_x(11, 108);
    set_x(12, 115);
    set_x(13, -116);
    set_x(14, 60);
    set_x(15, -32);
    set_x(16, -47);
    set_x(17, 92);
    set_x(18, 62);
    set_x(19, -60);
    set_x(20, 88);
    set_x(21, -50);
    set_x(22, -127);
    set_x(23, -24);
    set_x(24, -110);
    set_x(25, -66);
    set_x(26, 57);
    set_x(27, 78);
    set_x(28, -13);
    set_x(29, 24);
    set_x(30, 103);
    set_x(31, -51);
    set_x(32, 76);
    set_x(33, 34);
    set_x(34, -49);
    set_x(35, 25);
    set_x(36, 13);
    set_x(37, -75);
    set_x(38, -19);
    set_x(39, -39);
    set_x(40, -124);
    set_x(41, 6);
    set_x(42, -127);
    set_x(43, -73);
    set_x(44, -40);
    set_x(45, -78);
    set_x(46, -67);
    set_x(47, 126);
    set_x(48, -61);
    set_x(49, -45);
    set_x(50, 127);
    set_x(51, -5);
    set_x(52, 122);
    set_x(53, 28);
    set_x(54, 16);
    set_x(55, 79);
    set_x(56, -53);
    set_x(57, 20);
    set_x(58, -25);
    set_x(59, 26);
    set_x(60, -54);
    set_x(61, -82);
    set_x(62, 61);
    set_x(63, 85);
    #1;
    for (int r = 0; r < M; r++) begin
      if ($signed(y_direct[r*ACCW +: ACCW]) !== expected_y(78, r)) begin
        $display("DIRECT_MISMATCH tc=78 row=%0d got=%0d exp=%0d", r, $signed(y_direct[r*ACCW +: ACCW]), expected_y(78, r));
        errors++;
      end else begin
        checks++;
      end
      if ($signed(y_pair[r*ACCW +: ACCW]) !== expected_y(78, r)) begin
        $display("PAIR_MISMATCH tc=78 row=%0d got=%0d exp=%0d", r, $signed(y_pair[r*ACCW +: ACCW]), expected_y(78, r));
        errors++;
      end else begin
        checks++;
      end
    end
    i_x_flat = '0;
    set_x(0, -85);
    set_x(1, -116);
    set_x(2, 119);
    set_x(3, 82);
    set_x(4, 14);
    set_x(5, 66);
    set_x(6, 28);
    set_x(7, -20);
    set_x(8, 123);
    set_x(9, -87);
    set_x(10, 18);
    set_x(11, 22);
    set_x(12, -99);
    set_x(13, -92);
    set_x(14, 114);
    set_x(15, -106);
    set_x(16, 127);
    set_x(17, -51);
    set_x(18, -90);
    set_x(19, 11);
    set_x(20, -122);
    set_x(21, 55);
    set_x(22, -18);
    set_x(23, 103);
    set_x(24, -26);
    set_x(25, 72);
    set_x(26, 5);
    set_x(27, 81);
    set_x(28, -50);
    set_x(29, -86);
    set_x(30, 77);
    set_x(31, -116);
    set_x(32, -1);
    set_x(33, 111);
    set_x(34, 38);
    set_x(35, 26);
    set_x(36, -33);
    set_x(37, -48);
    set_x(38, 97);
    set_x(39, 110);
    set_x(40, 114);
    set_x(41, -64);
    set_x(42, -92);
    set_x(43, -57);
    set_x(44, -39);
    set_x(45, 110);
    set_x(46, -123);
    set_x(47, 71);
    set_x(48, -63);
    set_x(49, -23);
    set_x(50, 127);
    set_x(51, 118);
    set_x(52, 37);
    set_x(53, -44);
    set_x(54, 24);
    set_x(55, -112);
    set_x(56, -96);
    set_x(57, 65);
    set_x(58, -83);
    set_x(59, 40);
    set_x(60, 75);
    set_x(61, 96);
    set_x(62, 63);
    set_x(63, -115);
    #1;
    for (int r = 0; r < M; r++) begin
      if ($signed(y_direct[r*ACCW +: ACCW]) !== expected_y(79, r)) begin
        $display("DIRECT_MISMATCH tc=79 row=%0d got=%0d exp=%0d", r, $signed(y_direct[r*ACCW +: ACCW]), expected_y(79, r));
        errors++;
      end else begin
        checks++;
      end
      if ($signed(y_pair[r*ACCW +: ACCW]) !== expected_y(79, r)) begin
        $display("PAIR_MISMATCH tc=79 row=%0d got=%0d exp=%0d", r, $signed(y_pair[r*ACCW +: ACCW]), expected_y(79, r));
        errors++;
      end else begin
        checks++;
      end
    end
    i_x_flat = '0;
    set_x(0, 15);
    set_x(1, 92);
    set_x(2, 111);
    set_x(3, 105);
    set_x(4, -104);
    set_x(5, -64);
    set_x(6, -58);
    set_x(7, -80);
    set_x(8, -87);
    set_x(9, 24);
    set_x(10, 17);
    set_x(11, -63);
    set_x(12, 94);
    set_x(13, 86);
    set_x(14, 61);
    set_x(15, 87);
    set_x(16, 26);
    set_x(17, -63);
    set_x(18, -76);
    set_x(19, -66);
    set_x(20, -1);
    set_x(21, -87);
    set_x(22, -70);
    set_x(23, 26);
    set_x(24, 122);
    set_x(25, 104);
    set_x(26, -20);
    set_x(27, -54);
    set_x(28, -53);
    set_x(29, -124);
    set_x(30, -23);
    set_x(31, -126);
    set_x(32, 60);
    set_x(33, 59);
    set_x(34, -89);
    set_x(35, 41);
    set_x(36, -90);
    set_x(37, -99);
    set_x(38, -63);
    set_x(39, -87);
    set_x(40, -36);
    set_x(41, 54);
    set_x(42, 71);
    set_x(43, -97);
    set_x(44, 22);
    set_x(45, -117);
    set_x(46, 69);
    set_x(47, -20);
    set_x(48, -39);
    set_x(49, -89);
    set_x(50, 72);
    set_x(51, -74);
    set_x(52, -80);
    set_x(53, 21);
    set_x(54, -106);
    set_x(55, -102);
    set_x(56, 28);
    set_x(57, 36);
    set_x(58, 121);
    set_x(59, 73);
    set_x(60, 49);
    set_x(61, 9);
    set_x(62, -71);
    set_x(63, -16);
    #1;
    for (int r = 0; r < M; r++) begin
      if ($signed(y_direct[r*ACCW +: ACCW]) !== expected_y(80, r)) begin
        $display("DIRECT_MISMATCH tc=80 row=%0d got=%0d exp=%0d", r, $signed(y_direct[r*ACCW +: ACCW]), expected_y(80, r));
        errors++;
      end else begin
        checks++;
      end
      if ($signed(y_pair[r*ACCW +: ACCW]) !== expected_y(80, r)) begin
        $display("PAIR_MISMATCH tc=80 row=%0d got=%0d exp=%0d", r, $signed(y_pair[r*ACCW +: ACCW]), expected_y(80, r));
        errors++;
      end else begin
        checks++;
      end
    end
    i_x_flat = '0;
    set_x(0, 13);
    set_x(1, -25);
    set_x(2, 59);
    set_x(3, 112);
    set_x(4, 86);
    set_x(5, -22);
    set_x(6, 82);
    set_x(7, -73);
    set_x(8, 93);
    set_x(9, -38);
    set_x(10, 25);
    set_x(11, -11);
    set_x(12, 115);
    set_x(13, 100);
    set_x(14, -14);
    set_x(15, -114);
    set_x(16, 15);
    set_x(17, 32);
    set_x(18, -88);
    set_x(19, 109);
    set_x(20, 72);
    set_x(21, 15);
    set_x(22, -49);
    set_x(23, -54);
    set_x(24, -117);
    set_x(25, 94);
    set_x(26, 37);
    set_x(27, -59);
    set_x(28, 50);
    set_x(29, 90);
    set_x(30, -86);
    set_x(31, -3);
    set_x(32, 61);
    set_x(33, 24);
    set_x(34, -97);
    set_x(35, 91);
    set_x(36, -16);
    set_x(37, 43);
    set_x(38, 35);
    set_x(39, 81);
    set_x(40, -30);
    set_x(41, -41);
    set_x(42, -72);
    set_x(43, 26);
    set_x(44, -54);
    set_x(45, -88);
    set_x(46, -99);
    set_x(47, 117);
    set_x(48, 6);
    set_x(49, -80);
    set_x(50, 31);
    set_x(51, 34);
    set_x(52, 58);
    set_x(53, -83);
    set_x(54, -14);
    set_x(55, -47);
    set_x(56, -18);
    set_x(57, -40);
    set_x(58, -49);
    set_x(59, 125);
    set_x(60, 43);
    set_x(61, 96);
    set_x(62, -72);
    set_x(63, -12);
    #1;
    for (int r = 0; r < M; r++) begin
      if ($signed(y_direct[r*ACCW +: ACCW]) !== expected_y(81, r)) begin
        $display("DIRECT_MISMATCH tc=81 row=%0d got=%0d exp=%0d", r, $signed(y_direct[r*ACCW +: ACCW]), expected_y(81, r));
        errors++;
      end else begin
        checks++;
      end
      if ($signed(y_pair[r*ACCW +: ACCW]) !== expected_y(81, r)) begin
        $display("PAIR_MISMATCH tc=81 row=%0d got=%0d exp=%0d", r, $signed(y_pair[r*ACCW +: ACCW]), expected_y(81, r));
        errors++;
      end else begin
        checks++;
      end
    end
    i_x_flat = '0;
    set_x(0, 40);
    set_x(1, 10);
    set_x(2, -87);
    set_x(3, -122);
    set_x(4, 21);
    set_x(5, -115);
    set_x(6, 89);
    set_x(7, -82);
    set_x(8, -75);
    set_x(9, 83);
    set_x(10, -24);
    set_x(11, -72);
    set_x(12, 25);
    set_x(13, -39);
    set_x(14, 35);
    set_x(15, 119);
    set_x(16, -64);
    set_x(17, 67);
    set_x(18, 127);
    set_x(19, 66);
    set_x(20, -127);
    set_x(21, 62);
    set_x(22, -34);
    set_x(23, 4);
    set_x(24, 11);
    set_x(25, -24);
    set_x(26, -123);
    set_x(27, 70);
    set_x(28, 22);
    set_x(29, 62);
    set_x(30, 29);
    set_x(31, -89);
    set_x(32, 122);
    set_x(33, -27);
    set_x(34, 53);
    set_x(35, 79);
    set_x(36, -84);
    set_x(37, 13);
    set_x(38, 26);
    set_x(39, 80);
    set_x(40, 24);
    set_x(41, -113);
    set_x(42, -67);
    set_x(43, 8);
    set_x(44, 109);
    set_x(45, -43);
    set_x(46, 112);
    set_x(47, 9);
    set_x(48, 1);
    set_x(49, 122);
    set_x(50, -84);
    set_x(51, 81);
    set_x(52, -84);
    set_x(53, -5);
    set_x(54, -36);
    set_x(55, -16);
    set_x(56, -37);
    set_x(57, -103);
    set_x(58, -96);
    set_x(59, -97);
    set_x(60, -92);
    set_x(61, 106);
    set_x(62, 95);
    set_x(63, 54);
    #1;
    for (int r = 0; r < M; r++) begin
      if ($signed(y_direct[r*ACCW +: ACCW]) !== expected_y(82, r)) begin
        $display("DIRECT_MISMATCH tc=82 row=%0d got=%0d exp=%0d", r, $signed(y_direct[r*ACCW +: ACCW]), expected_y(82, r));
        errors++;
      end else begin
        checks++;
      end
      if ($signed(y_pair[r*ACCW +: ACCW]) !== expected_y(82, r)) begin
        $display("PAIR_MISMATCH tc=82 row=%0d got=%0d exp=%0d", r, $signed(y_pair[r*ACCW +: ACCW]), expected_y(82, r));
        errors++;
      end else begin
        checks++;
      end
    end
    i_x_flat = '0;
    set_x(0, 34);
    set_x(1, -54);
    set_x(2, 102);
    set_x(3, 44);
    set_x(4, 108);
    set_x(5, -112);
    set_x(6, -25);
    set_x(7, -64);
    set_x(8, 13);
    set_x(9, -12);
    set_x(10, -107);
    set_x(11, 21);
    set_x(12, -31);
    set_x(13, -110);
    set_x(14, 72);
    set_x(15, 93);
    set_x(16, 111);
    set_x(17, -114);
    set_x(18, 111);
    set_x(19, 66);
    set_x(20, 34);
    set_x(21, -18);
    set_x(22, -79);
    set_x(23, 106);
    set_x(24, -52);
    set_x(25, 6);
    set_x(26, 33);
    set_x(27, 39);
    set_x(28, -42);
    set_x(29, 55);
    set_x(30, -53);
    set_x(31, -13);
    set_x(32, 21);
    set_x(33, 93);
    set_x(34, 7);
    set_x(35, -1);
    set_x(36, -36);
    set_x(37, -15);
    set_x(38, 84);
    set_x(39, -62);
    set_x(40, 24);
    set_x(41, 71);
    set_x(42, -20);
    set_x(43, -90);
    set_x(44, -34);
    set_x(45, 0);
    set_x(46, 38);
    set_x(47, -111);
    set_x(48, 98);
    set_x(49, -22);
    set_x(50, 5);
    set_x(51, -107);
    set_x(52, 70);
    set_x(53, -117);
    set_x(54, 78);
    set_x(55, 46);
    set_x(56, -128);
    set_x(57, 96);
    set_x(58, -20);
    set_x(59, 89);
    set_x(60, 60);
    set_x(61, -81);
    set_x(62, 64);
    set_x(63, -17);
    #1;
    for (int r = 0; r < M; r++) begin
      if ($signed(y_direct[r*ACCW +: ACCW]) !== expected_y(83, r)) begin
        $display("DIRECT_MISMATCH tc=83 row=%0d got=%0d exp=%0d", r, $signed(y_direct[r*ACCW +: ACCW]), expected_y(83, r));
        errors++;
      end else begin
        checks++;
      end
      if ($signed(y_pair[r*ACCW +: ACCW]) !== expected_y(83, r)) begin
        $display("PAIR_MISMATCH tc=83 row=%0d got=%0d exp=%0d", r, $signed(y_pair[r*ACCW +: ACCW]), expected_y(83, r));
        errors++;
      end else begin
        checks++;
      end
    end
    i_x_flat = '0;
    set_x(0, -61);
    set_x(1, -11);
    set_x(2, -109);
    set_x(3, 75);
    set_x(4, -72);
    set_x(5, 66);
    set_x(6, 9);
    set_x(7, 9);
    set_x(8, -1);
    set_x(9, 111);
    set_x(10, 53);
    set_x(11, 90);
    set_x(12, -34);
    set_x(13, 111);
    set_x(14, 107);
    set_x(15, 120);
    set_x(16, -61);
    set_x(17, -91);
    set_x(18, -87);
    set_x(19, 117);
    set_x(20, 1);
    set_x(21, 69);
    set_x(22, -19);
    set_x(23, -25);
    set_x(24, 15);
    set_x(25, -80);
    set_x(26, -68);
    set_x(27, 104);
    set_x(28, 46);
    set_x(29, 9);
    set_x(30, -124);
    set_x(31, 79);
    set_x(32, -17);
    set_x(33, 48);
    set_x(34, 54);
    set_x(35, 3);
    set_x(36, -58);
    set_x(37, -119);
    set_x(38, -79);
    set_x(39, 68);
    set_x(40, 106);
    set_x(41, 109);
    set_x(42, 110);
    set_x(43, 71);
    set_x(44, 83);
    set_x(45, 115);
    set_x(46, 34);
    set_x(47, -36);
    set_x(48, -79);
    set_x(49, -41);
    set_x(50, 70);
    set_x(51, 59);
    set_x(52, -33);
    set_x(53, 119);
    set_x(54, -40);
    set_x(55, 65);
    set_x(56, 99);
    set_x(57, 42);
    set_x(58, 17);
    set_x(59, -53);
    set_x(60, 50);
    set_x(61, 22);
    set_x(62, -25);
    set_x(63, 44);
    #1;
    for (int r = 0; r < M; r++) begin
      if ($signed(y_direct[r*ACCW +: ACCW]) !== expected_y(84, r)) begin
        $display("DIRECT_MISMATCH tc=84 row=%0d got=%0d exp=%0d", r, $signed(y_direct[r*ACCW +: ACCW]), expected_y(84, r));
        errors++;
      end else begin
        checks++;
      end
      if ($signed(y_pair[r*ACCW +: ACCW]) !== expected_y(84, r)) begin
        $display("PAIR_MISMATCH tc=84 row=%0d got=%0d exp=%0d", r, $signed(y_pair[r*ACCW +: ACCW]), expected_y(84, r));
        errors++;
      end else begin
        checks++;
      end
    end
    i_x_flat = '0;
    set_x(0, 60);
    set_x(1, 43);
    set_x(2, -39);
    set_x(3, -108);
    set_x(4, 43);
    set_x(5, 9);
    set_x(6, -55);
    set_x(7, 74);
    set_x(8, 36);
    set_x(9, -5);
    set_x(10, -123);
    set_x(11, -109);
    set_x(12, -104);
    set_x(13, -48);
    set_x(14, 79);
    set_x(15, -90);
    set_x(16, -14);
    set_x(17, -38);
    set_x(18, 51);
    set_x(19, -45);
    set_x(20, 103);
    set_x(21, -27);
    set_x(22, 10);
    set_x(23, 106);
    set_x(24, -116);
    set_x(25, -9);
    set_x(26, 34);
    set_x(27, -79);
    set_x(28, -127);
    set_x(29, 78);
    set_x(30, 89);
    set_x(31, 73);
    set_x(32, -67);
    set_x(33, 43);
    set_x(34, 92);
    set_x(35, -68);
    set_x(36, -106);
    set_x(37, 107);
    set_x(38, -90);
    set_x(39, -79);
    set_x(40, 116);
    set_x(41, 95);
    set_x(42, 49);
    set_x(43, -11);
    set_x(44, 6);
    set_x(45, -39);
    set_x(46, -62);
    set_x(47, -49);
    set_x(48, -6);
    set_x(49, 61);
    set_x(50, -50);
    set_x(51, -125);
    set_x(52, 5);
    set_x(53, -45);
    set_x(54, -99);
    set_x(55, -90);
    set_x(56, 10);
    set_x(57, 76);
    set_x(58, -53);
    set_x(59, -70);
    set_x(60, 44);
    set_x(61, 13);
    set_x(62, -65);
    set_x(63, 19);
    #1;
    for (int r = 0; r < M; r++) begin
      if ($signed(y_direct[r*ACCW +: ACCW]) !== expected_y(85, r)) begin
        $display("DIRECT_MISMATCH tc=85 row=%0d got=%0d exp=%0d", r, $signed(y_direct[r*ACCW +: ACCW]), expected_y(85, r));
        errors++;
      end else begin
        checks++;
      end
      if ($signed(y_pair[r*ACCW +: ACCW]) !== expected_y(85, r)) begin
        $display("PAIR_MISMATCH tc=85 row=%0d got=%0d exp=%0d", r, $signed(y_pair[r*ACCW +: ACCW]), expected_y(85, r));
        errors++;
      end else begin
        checks++;
      end
    end
    i_x_flat = '0;
    set_x(0, -19);
    set_x(1, -85);
    set_x(2, 74);
    set_x(3, -99);
    set_x(4, -32);
    set_x(5, -39);
    set_x(6, -104);
    set_x(7, -91);
    set_x(8, 122);
    set_x(9, 108);
    set_x(10, 112);
    set_x(11, -54);
    set_x(12, -63);
    set_x(13, 102);
    set_x(14, 3);
    set_x(15, -12);
    set_x(16, 15);
    set_x(17, -80);
    set_x(18, 70);
    set_x(19, 18);
    set_x(20, 58);
    set_x(21, 122);
    set_x(22, 122);
    set_x(23, -19);
    set_x(24, 68);
    set_x(25, -120);
    set_x(26, 33);
    set_x(27, 76);
    set_x(28, -80);
    set_x(29, 70);
    set_x(30, 7);
    set_x(31, 113);
    set_x(32, -5);
    set_x(33, -124);
    set_x(34, 30);
    set_x(35, -105);
    set_x(36, 47);
    set_x(37, -10);
    set_x(38, -128);
    set_x(39, 54);
    set_x(40, -65);
    set_x(41, -105);
    set_x(42, -59);
    set_x(43, -75);
    set_x(44, 72);
    set_x(45, 3);
    set_x(46, 30);
    set_x(47, 52);
    set_x(48, -17);
    set_x(49, 21);
    set_x(50, 52);
    set_x(51, 107);
    set_x(52, 76);
    set_x(53, 111);
    set_x(54, 57);
    set_x(55, 114);
    set_x(56, 115);
    set_x(57, 72);
    set_x(58, -80);
    set_x(59, -35);
    set_x(60, -31);
    set_x(61, -29);
    set_x(62, -101);
    set_x(63, 8);
    #1;
    for (int r = 0; r < M; r++) begin
      if ($signed(y_direct[r*ACCW +: ACCW]) !== expected_y(86, r)) begin
        $display("DIRECT_MISMATCH tc=86 row=%0d got=%0d exp=%0d", r, $signed(y_direct[r*ACCW +: ACCW]), expected_y(86, r));
        errors++;
      end else begin
        checks++;
      end
      if ($signed(y_pair[r*ACCW +: ACCW]) !== expected_y(86, r)) begin
        $display("PAIR_MISMATCH tc=86 row=%0d got=%0d exp=%0d", r, $signed(y_pair[r*ACCW +: ACCW]), expected_y(86, r));
        errors++;
      end else begin
        checks++;
      end
    end
    i_x_flat = '0;
    set_x(0, 2);
    set_x(1, 58);
    set_x(2, -105);
    set_x(3, -1);
    set_x(4, -64);
    set_x(5, 73);
    set_x(6, -78);
    set_x(7, 30);
    set_x(8, -53);
    set_x(9, -40);
    set_x(10, 60);
    set_x(11, 102);
    set_x(12, 20);
    set_x(13, -75);
    set_x(14, 36);
    set_x(15, -56);
    set_x(16, -4);
    set_x(17, -89);
    set_x(18, 36);
    set_x(19, -86);
    set_x(20, -3);
    set_x(21, 58);
    set_x(22, 10);
    set_x(23, 48);
    set_x(24, -32);
    set_x(25, 62);
    set_x(26, -8);
    set_x(27, 31);
    set_x(28, 123);
    set_x(29, -5);
    set_x(30, 57);
    set_x(31, 89);
    set_x(32, -75);
    set_x(33, 68);
    set_x(34, -28);
    set_x(35, 23);
    set_x(36, 56);
    set_x(37, -57);
    set_x(38, -107);
    set_x(39, -5);
    set_x(40, -47);
    set_x(41, -76);
    set_x(42, -28);
    set_x(43, -115);
    set_x(44, 1);
    set_x(45, -89);
    set_x(46, -67);
    set_x(47, 111);
    set_x(48, 107);
    set_x(49, -115);
    set_x(50, -60);
    set_x(51, -124);
    set_x(52, 3);
    set_x(53, -32);
    set_x(54, 5);
    set_x(55, -90);
    set_x(56, -107);
    set_x(57, 108);
    set_x(58, 18);
    set_x(59, 22);
    set_x(60, 38);
    set_x(61, -73);
    set_x(62, 66);
    set_x(63, 80);
    #1;
    for (int r = 0; r < M; r++) begin
      if ($signed(y_direct[r*ACCW +: ACCW]) !== expected_y(87, r)) begin
        $display("DIRECT_MISMATCH tc=87 row=%0d got=%0d exp=%0d", r, $signed(y_direct[r*ACCW +: ACCW]), expected_y(87, r));
        errors++;
      end else begin
        checks++;
      end
      if ($signed(y_pair[r*ACCW +: ACCW]) !== expected_y(87, r)) begin
        $display("PAIR_MISMATCH tc=87 row=%0d got=%0d exp=%0d", r, $signed(y_pair[r*ACCW +: ACCW]), expected_y(87, r));
        errors++;
      end else begin
        checks++;
      end
    end
    i_x_flat = '0;
    set_x(0, 2);
    set_x(1, 12);
    set_x(2, 101);
    set_x(3, 14);
    set_x(4, 108);
    set_x(5, -47);
    set_x(6, -5);
    set_x(7, -91);
    set_x(8, 95);
    set_x(9, 80);
    set_x(10, -108);
    set_x(11, -10);
    set_x(12, 34);
    set_x(13, 11);
    set_x(14, 72);
    set_x(15, -79);
    set_x(16, 87);
    set_x(17, -83);
    set_x(18, 87);
    set_x(19, 109);
    set_x(20, -105);
    set_x(21, -113);
    set_x(22, 77);
    set_x(23, 68);
    set_x(24, -76);
    set_x(25, -21);
    set_x(26, 32);
    set_x(27, 66);
    set_x(28, -115);
    set_x(29, -46);
    set_x(30, -99);
    set_x(31, 92);
    set_x(32, -46);
    set_x(33, -1);
    set_x(34, 47);
    set_x(35, 103);
    set_x(36, 0);
    set_x(37, 112);
    set_x(38, -33);
    set_x(39, -26);
    set_x(40, 90);
    set_x(41, 32);
    set_x(42, -91);
    set_x(43, -87);
    set_x(44, -84);
    set_x(45, 68);
    set_x(46, 87);
    set_x(47, 125);
    set_x(48, 6);
    set_x(49, -62);
    set_x(50, -127);
    set_x(51, 21);
    set_x(52, 10);
    set_x(53, -1);
    set_x(54, -67);
    set_x(55, 41);
    set_x(56, 101);
    set_x(57, -62);
    set_x(58, 67);
    set_x(59, -36);
    set_x(60, 63);
    set_x(61, 23);
    set_x(62, -118);
    set_x(63, 35);
    #1;
    for (int r = 0; r < M; r++) begin
      if ($signed(y_direct[r*ACCW +: ACCW]) !== expected_y(88, r)) begin
        $display("DIRECT_MISMATCH tc=88 row=%0d got=%0d exp=%0d", r, $signed(y_direct[r*ACCW +: ACCW]), expected_y(88, r));
        errors++;
      end else begin
        checks++;
      end
      if ($signed(y_pair[r*ACCW +: ACCW]) !== expected_y(88, r)) begin
        $display("PAIR_MISMATCH tc=88 row=%0d got=%0d exp=%0d", r, $signed(y_pair[r*ACCW +: ACCW]), expected_y(88, r));
        errors++;
      end else begin
        checks++;
      end
    end
    i_x_flat = '0;
    set_x(0, 117);
    set_x(1, 6);
    set_x(2, -112);
    set_x(3, 41);
    set_x(4, 18);
    set_x(5, 69);
    set_x(6, 68);
    set_x(7, 1);
    set_x(8, 64);
    set_x(9, -51);
    set_x(10, 47);
    set_x(11, 67);
    set_x(12, -128);
    set_x(13, 54);
    set_x(14, -104);
    set_x(15, -83);
    set_x(16, 51);
    set_x(17, -7);
    set_x(18, -32);
    set_x(19, 73);
    set_x(20, -26);
    set_x(21, -41);
    set_x(22, -101);
    set_x(23, -12);
    set_x(24, -19);
    set_x(25, 57);
    set_x(26, -55);
    set_x(27, 0);
    set_x(28, 9);
    set_x(29, -63);
    set_x(30, -38);
    set_x(31, 67);
    set_x(32, 126);
    set_x(33, -75);
    set_x(34, 10);
    set_x(35, -21);
    set_x(36, 65);
    set_x(37, -42);
    set_x(38, -1);
    set_x(39, -43);
    set_x(40, 35);
    set_x(41, -43);
    set_x(42, -47);
    set_x(43, -90);
    set_x(44, 53);
    set_x(45, 106);
    set_x(46, 48);
    set_x(47, 27);
    set_x(48, -115);
    set_x(49, -98);
    set_x(50, -10);
    set_x(51, 80);
    set_x(52, 2);
    set_x(53, -65);
    set_x(54, 93);
    set_x(55, -34);
    set_x(56, -2);
    set_x(57, -100);
    set_x(58, 17);
    set_x(59, 20);
    set_x(60, 53);
    set_x(61, 83);
    set_x(62, -34);
    set_x(63, 79);
    #1;
    for (int r = 0; r < M; r++) begin
      if ($signed(y_direct[r*ACCW +: ACCW]) !== expected_y(89, r)) begin
        $display("DIRECT_MISMATCH tc=89 row=%0d got=%0d exp=%0d", r, $signed(y_direct[r*ACCW +: ACCW]), expected_y(89, r));
        errors++;
      end else begin
        checks++;
      end
      if ($signed(y_pair[r*ACCW +: ACCW]) !== expected_y(89, r)) begin
        $display("PAIR_MISMATCH tc=89 row=%0d got=%0d exp=%0d", r, $signed(y_pair[r*ACCW +: ACCW]), expected_y(89, r));
        errors++;
      end else begin
        checks++;
      end
    end
    i_x_flat = '0;
    set_x(0, -60);
    set_x(1, -92);
    set_x(2, 45);
    set_x(3, -99);
    set_x(4, -96);
    set_x(5, 102);
    set_x(6, -112);
    set_x(7, -116);
    set_x(8, 71);
    set_x(9, -34);
    set_x(10, 119);
    set_x(11, -9);
    set_x(12, 8);
    set_x(13, -90);
    set_x(14, -120);
    set_x(15, 55);
    set_x(16, -122);
    set_x(17, 68);
    set_x(18, 42);
    set_x(19, 40);
    set_x(20, -109);
    set_x(21, 33);
    set_x(22, -42);
    set_x(23, -40);
    set_x(24, -4);
    set_x(25, 76);
    set_x(26, -107);
    set_x(27, -54);
    set_x(28, -59);
    set_x(29, -120);
    set_x(30, 12);
    set_x(31, 18);
    set_x(32, 8);
    set_x(33, 102);
    set_x(34, -4);
    set_x(35, 4);
    set_x(36, -5);
    set_x(37, -69);
    set_x(38, 126);
    set_x(39, 101);
    set_x(40, -6);
    set_x(41, -28);
    set_x(42, -80);
    set_x(43, 24);
    set_x(44, -41);
    set_x(45, -93);
    set_x(46, 89);
    set_x(47, 67);
    set_x(48, -59);
    set_x(49, -108);
    set_x(50, 56);
    set_x(51, -46);
    set_x(52, 88);
    set_x(53, -84);
    set_x(54, -95);
    set_x(55, -70);
    set_x(56, -58);
    set_x(57, -78);
    set_x(58, -34);
    set_x(59, -92);
    set_x(60, -75);
    set_x(61, 96);
    set_x(62, -81);
    set_x(63, -17);
    #1;
    for (int r = 0; r < M; r++) begin
      if ($signed(y_direct[r*ACCW +: ACCW]) !== expected_y(90, r)) begin
        $display("DIRECT_MISMATCH tc=90 row=%0d got=%0d exp=%0d", r, $signed(y_direct[r*ACCW +: ACCW]), expected_y(90, r));
        errors++;
      end else begin
        checks++;
      end
      if ($signed(y_pair[r*ACCW +: ACCW]) !== expected_y(90, r)) begin
        $display("PAIR_MISMATCH tc=90 row=%0d got=%0d exp=%0d", r, $signed(y_pair[r*ACCW +: ACCW]), expected_y(90, r));
        errors++;
      end else begin
        checks++;
      end
    end
    i_x_flat = '0;
    set_x(0, 12);
    set_x(1, 121);
    set_x(2, -59);
    set_x(3, 35);
    set_x(4, 96);
    set_x(5, 12);
    set_x(6, 11);
    set_x(7, -43);
    set_x(8, -5);
    set_x(9, 28);
    set_x(10, 58);
    set_x(11, 4);
    set_x(12, -109);
    set_x(13, 99);
    set_x(14, 89);
    set_x(15, -62);
    set_x(16, 10);
    set_x(17, 84);
    set_x(18, 111);
    set_x(19, -57);
    set_x(20, -126);
    set_x(21, 87);
    set_x(22, -20);
    set_x(23, 79);
    set_x(24, -125);
    set_x(25, -88);
    set_x(26, -79);
    set_x(27, 34);
    set_x(28, -111);
    set_x(29, 73);
    set_x(30, 66);
    set_x(31, 99);
    set_x(32, 56);
    set_x(33, -111);
    set_x(34, -16);
    set_x(35, 20);
    set_x(36, 23);
    set_x(37, -57);
    set_x(38, -107);
    set_x(39, -89);
    set_x(40, 112);
    set_x(41, -71);
    set_x(42, -25);
    set_x(43, 1);
    set_x(44, -1);
    set_x(45, -122);
    set_x(46, -104);
    set_x(47, -6);
    set_x(48, 44);
    set_x(49, -128);
    set_x(50, -11);
    set_x(51, 113);
    set_x(52, 106);
    set_x(53, -67);
    set_x(54, 55);
    set_x(55, 30);
    set_x(56, 114);
    set_x(57, -61);
    set_x(58, 68);
    set_x(59, 115);
    set_x(60, -96);
    set_x(61, 105);
    set_x(62, 19);
    set_x(63, 4);
    #1;
    for (int r = 0; r < M; r++) begin
      if ($signed(y_direct[r*ACCW +: ACCW]) !== expected_y(91, r)) begin
        $display("DIRECT_MISMATCH tc=91 row=%0d got=%0d exp=%0d", r, $signed(y_direct[r*ACCW +: ACCW]), expected_y(91, r));
        errors++;
      end else begin
        checks++;
      end
      if ($signed(y_pair[r*ACCW +: ACCW]) !== expected_y(91, r)) begin
        $display("PAIR_MISMATCH tc=91 row=%0d got=%0d exp=%0d", r, $signed(y_pair[r*ACCW +: ACCW]), expected_y(91, r));
        errors++;
      end else begin
        checks++;
      end
    end
    i_x_flat = '0;
    set_x(0, -27);
    set_x(1, 59);
    set_x(2, 47);
    set_x(3, 118);
    set_x(4, 88);
    set_x(5, 72);
    set_x(6, 99);
    set_x(7, 101);
    set_x(8, -28);
    set_x(9, -14);
    set_x(10, -15);
    set_x(11, -110);
    set_x(12, 50);
    set_x(13, 120);
    set_x(14, -67);
    set_x(15, 72);
    set_x(16, -91);
    set_x(17, 87);
    set_x(18, -8);
    set_x(19, 46);
    set_x(20, -55);
    set_x(21, -44);
    set_x(22, -4);
    set_x(23, 49);
    set_x(24, -13);
    set_x(25, 21);
    set_x(26, -124);
    set_x(27, 34);
    set_x(28, 1);
    set_x(29, -113);
    set_x(30, 83);
    set_x(31, 22);
    set_x(32, 51);
    set_x(33, 26);
    set_x(34, -113);
    set_x(35, -123);
    set_x(36, 62);
    set_x(37, -120);
    set_x(38, -5);
    set_x(39, 121);
    set_x(40, 38);
    set_x(41, -27);
    set_x(42, 71);
    set_x(43, -58);
    set_x(44, -88);
    set_x(45, 68);
    set_x(46, 72);
    set_x(47, 27);
    set_x(48, 48);
    set_x(49, -91);
    set_x(50, -95);
    set_x(51, 73);
    set_x(52, -62);
    set_x(53, 16);
    set_x(54, -29);
    set_x(55, 14);
    set_x(56, 94);
    set_x(57, -94);
    set_x(58, -45);
    set_x(59, 0);
    set_x(60, -38);
    set_x(61, 114);
    set_x(62, 72);
    set_x(63, 108);
    #1;
    for (int r = 0; r < M; r++) begin
      if ($signed(y_direct[r*ACCW +: ACCW]) !== expected_y(92, r)) begin
        $display("DIRECT_MISMATCH tc=92 row=%0d got=%0d exp=%0d", r, $signed(y_direct[r*ACCW +: ACCW]), expected_y(92, r));
        errors++;
      end else begin
        checks++;
      end
      if ($signed(y_pair[r*ACCW +: ACCW]) !== expected_y(92, r)) begin
        $display("PAIR_MISMATCH tc=92 row=%0d got=%0d exp=%0d", r, $signed(y_pair[r*ACCW +: ACCW]), expected_y(92, r));
        errors++;
      end else begin
        checks++;
      end
    end
    i_x_flat = '0;
    set_x(0, 26);
    set_x(1, -38);
    set_x(2, -111);
    set_x(3, -76);
    set_x(4, -90);
    set_x(5, 57);
    set_x(6, 60);
    set_x(7, -128);
    set_x(8, 97);
    set_x(9, -59);
    set_x(10, 86);
    set_x(11, 54);
    set_x(12, 3);
    set_x(13, -85);
    set_x(14, -31);
    set_x(15, -72);
    set_x(16, -49);
    set_x(17, -55);
    set_x(18, 107);
    set_x(19, -35);
    set_x(20, -92);
    set_x(21, 53);
    set_x(22, 84);
    set_x(23, 9);
    set_x(24, 43);
    set_x(25, -76);
    set_x(26, -62);
    set_x(27, -69);
    set_x(28, -125);
    set_x(29, -35);
    set_x(30, 5);
    set_x(31, -30);
    set_x(32, 8);
    set_x(33, 50);
    set_x(34, -126);
    set_x(35, 54);
    set_x(36, -29);
    set_x(37, 28);
    set_x(38, 25);
    set_x(39, 16);
    set_x(40, 40);
    set_x(41, -18);
    set_x(42, 37);
    set_x(43, 36);
    set_x(44, 68);
    set_x(45, 77);
    set_x(46, 110);
    set_x(47, 73);
    set_x(48, 68);
    set_x(49, -31);
    set_x(50, 119);
    set_x(51, -128);
    set_x(52, 119);
    set_x(53, 22);
    set_x(54, -127);
    set_x(55, 77);
    set_x(56, 15);
    set_x(57, -11);
    set_x(58, 77);
    set_x(59, -105);
    set_x(60, 32);
    set_x(61, -45);
    set_x(62, 10);
    set_x(63, -91);
    #1;
    for (int r = 0; r < M; r++) begin
      if ($signed(y_direct[r*ACCW +: ACCW]) !== expected_y(93, r)) begin
        $display("DIRECT_MISMATCH tc=93 row=%0d got=%0d exp=%0d", r, $signed(y_direct[r*ACCW +: ACCW]), expected_y(93, r));
        errors++;
      end else begin
        checks++;
      end
      if ($signed(y_pair[r*ACCW +: ACCW]) !== expected_y(93, r)) begin
        $display("PAIR_MISMATCH tc=93 row=%0d got=%0d exp=%0d", r, $signed(y_pair[r*ACCW +: ACCW]), expected_y(93, r));
        errors++;
      end else begin
        checks++;
      end
    end
    i_x_flat = '0;
    set_x(0, 64);
    set_x(1, -79);
    set_x(2, 15);
    set_x(3, -37);
    set_x(4, -17);
    set_x(5, 38);
    set_x(6, 89);
    set_x(7, 114);
    set_x(8, 105);
    set_x(9, -83);
    set_x(10, -1);
    set_x(11, 65);
    set_x(12, -38);
    set_x(13, 127);
    set_x(14, 117);
    set_x(15, -113);
    set_x(16, -42);
    set_x(17, -23);
    set_x(18, 92);
    set_x(19, -16);
    set_x(20, 54);
    set_x(21, 76);
    set_x(22, 97);
    set_x(23, 71);
    set_x(24, -37);
    set_x(25, -1);
    set_x(26, 35);
    set_x(27, 86);
    set_x(28, -117);
    set_x(29, 20);
    set_x(30, -80);
    set_x(31, -69);
    set_x(32, 10);
    set_x(33, -40);
    set_x(34, 80);
    set_x(35, -102);
    set_x(36, 115);
    set_x(37, -52);
    set_x(38, 29);
    set_x(39, -74);
    set_x(40, 98);
    set_x(41, -76);
    set_x(42, 1);
    set_x(43, -68);
    set_x(44, -128);
    set_x(45, -105);
    set_x(46, 57);
    set_x(47, -96);
    set_x(48, -51);
    set_x(49, 6);
    set_x(50, 6);
    set_x(51, -61);
    set_x(52, -119);
    set_x(53, 26);
    set_x(54, -2);
    set_x(55, -84);
    set_x(56, -1);
    set_x(57, 84);
    set_x(58, 51);
    set_x(59, -18);
    set_x(60, 61);
    set_x(61, 32);
    set_x(62, -79);
    set_x(63, -126);
    #1;
    for (int r = 0; r < M; r++) begin
      if ($signed(y_direct[r*ACCW +: ACCW]) !== expected_y(94, r)) begin
        $display("DIRECT_MISMATCH tc=94 row=%0d got=%0d exp=%0d", r, $signed(y_direct[r*ACCW +: ACCW]), expected_y(94, r));
        errors++;
      end else begin
        checks++;
      end
      if ($signed(y_pair[r*ACCW +: ACCW]) !== expected_y(94, r)) begin
        $display("PAIR_MISMATCH tc=94 row=%0d got=%0d exp=%0d", r, $signed(y_pair[r*ACCW +: ACCW]), expected_y(94, r));
        errors++;
      end else begin
        checks++;
      end
    end
    i_x_flat = '0;
    set_x(0, -70);
    set_x(1, 123);
    set_x(2, 77);
    set_x(3, -74);
    set_x(4, -95);
    set_x(5, -87);
    set_x(6, -33);
    set_x(7, -7);
    set_x(8, -12);
    set_x(9, 37);
    set_x(10, -106);
    set_x(11, 55);
    set_x(12, 63);
    set_x(13, -50);
    set_x(14, 117);
    set_x(15, -2);
    set_x(16, -66);
    set_x(17, 95);
    set_x(18, 39);
    set_x(19, 14);
    set_x(20, -122);
    set_x(21, -66);
    set_x(22, 41);
    set_x(23, 72);
    set_x(24, -117);
    set_x(25, -86);
    set_x(26, -77);
    set_x(27, 44);
    set_x(28, -18);
    set_x(29, -117);
    set_x(30, -39);
    set_x(31, -43);
    set_x(32, 118);
    set_x(33, 59);
    set_x(34, 112);
    set_x(35, -116);
    set_x(36, -110);
    set_x(37, -43);
    set_x(38, -128);
    set_x(39, -128);
    set_x(40, 117);
    set_x(41, 100);
    set_x(42, 113);
    set_x(43, -27);
    set_x(44, 84);
    set_x(45, -103);
    set_x(46, 51);
    set_x(47, 104);
    set_x(48, -12);
    set_x(49, 43);
    set_x(50, -30);
    set_x(51, 22);
    set_x(52, 59);
    set_x(53, -18);
    set_x(54, -6);
    set_x(55, 46);
    set_x(56, 25);
    set_x(57, -49);
    set_x(58, -88);
    set_x(59, 33);
    set_x(60, 30);
    set_x(61, -90);
    set_x(62, -87);
    set_x(63, 64);
    #1;
    for (int r = 0; r < M; r++) begin
      if ($signed(y_direct[r*ACCW +: ACCW]) !== expected_y(95, r)) begin
        $display("DIRECT_MISMATCH tc=95 row=%0d got=%0d exp=%0d", r, $signed(y_direct[r*ACCW +: ACCW]), expected_y(95, r));
        errors++;
      end else begin
        checks++;
      end
      if ($signed(y_pair[r*ACCW +: ACCW]) !== expected_y(95, r)) begin
        $display("PAIR_MISMATCH tc=95 row=%0d got=%0d exp=%0d", r, $signed(y_pair[r*ACCW +: ACCW]), expected_y(95, r));
        errors++;
      end else begin
        checks++;
      end
    end
    i_x_flat = '0;
    set_x(0, -49);
    set_x(1, -66);
    set_x(2, -23);
    set_x(3, -99);
    set_x(4, -23);
    set_x(5, 22);
    set_x(6, -119);
    set_x(7, -8);
    set_x(8, -96);
    set_x(9, 107);
    set_x(10, -32);
    set_x(11, -25);
    set_x(12, 108);
    set_x(13, -104);
    set_x(14, -9);
    set_x(15, 42);
    set_x(16, -45);
    set_x(17, -52);
    set_x(18, -68);
    set_x(19, -99);
    set_x(20, 118);
    set_x(21, 111);
    set_x(22, -37);
    set_x(23, 120);
    set_x(24, -15);
    set_x(25, 61);
    set_x(26, 82);
    set_x(27, 29);
    set_x(28, -15);
    set_x(29, -101);
    set_x(30, 31);
    set_x(31, 41);
    set_x(32, 44);
    set_x(33, -84);
    set_x(34, 120);
    set_x(35, 42);
    set_x(36, 117);
    set_x(37, -15);
    set_x(38, 50);
    set_x(39, 16);
    set_x(40, 20);
    set_x(41, 74);
    set_x(42, 72);
    set_x(43, 68);
    set_x(44, 39);
    set_x(45, 59);
    set_x(46, 46);
    set_x(47, -83);
    set_x(48, 1);
    set_x(49, -45);
    set_x(50, -10);
    set_x(51, 33);
    set_x(52, 84);
    set_x(53, 26);
    set_x(54, -31);
    set_x(55, 14);
    set_x(56, -57);
    set_x(57, -53);
    set_x(58, -87);
    set_x(59, -65);
    set_x(60, -34);
    set_x(61, 111);
    set_x(62, 53);
    set_x(63, 4);
    #1;
    for (int r = 0; r < M; r++) begin
      if ($signed(y_direct[r*ACCW +: ACCW]) !== expected_y(96, r)) begin
        $display("DIRECT_MISMATCH tc=96 row=%0d got=%0d exp=%0d", r, $signed(y_direct[r*ACCW +: ACCW]), expected_y(96, r));
        errors++;
      end else begin
        checks++;
      end
      if ($signed(y_pair[r*ACCW +: ACCW]) !== expected_y(96, r)) begin
        $display("PAIR_MISMATCH tc=96 row=%0d got=%0d exp=%0d", r, $signed(y_pair[r*ACCW +: ACCW]), expected_y(96, r));
        errors++;
      end else begin
        checks++;
      end
    end
    i_x_flat = '0;
    set_x(0, -64);
    set_x(1, 118);
    set_x(2, 4);
    set_x(3, 56);
    set_x(4, 123);
    set_x(5, 68);
    set_x(6, 55);
    set_x(7, 21);
    set_x(8, -23);
    set_x(9, -38);
    set_x(10, -19);
    set_x(11, 64);
    set_x(12, -95);
    set_x(13, 7);
    set_x(14, -48);
    set_x(15, -60);
    set_x(16, -105);
    set_x(17, -64);
    set_x(18, -118);
    set_x(19, 80);
    set_x(20, -65);
    set_x(21, 121);
    set_x(22, 126);
    set_x(23, -43);
    set_x(24, 90);
    set_x(25, -102);
    set_x(26, -26);
    set_x(27, -118);
    set_x(28, 109);
    set_x(29, 32);
    set_x(30, 40);
    set_x(31, 10);
    set_x(32, 83);
    set_x(33, -91);
    set_x(34, -105);
    set_x(35, -9);
    set_x(36, -117);
    set_x(37, 63);
    set_x(38, 56);
    set_x(39, -118);
    set_x(40, 43);
    set_x(41, 72);
    set_x(42, -117);
    set_x(43, 11);
    set_x(44, 38);
    set_x(45, -51);
    set_x(46, 26);
    set_x(47, -29);
    set_x(48, 39);
    set_x(49, -24);
    set_x(50, 58);
    set_x(51, -128);
    set_x(52, 24);
    set_x(53, -9);
    set_x(54, 47);
    set_x(55, -100);
    set_x(56, -74);
    set_x(57, -37);
    set_x(58, 11);
    set_x(59, -116);
    set_x(60, -41);
    set_x(61, 100);
    set_x(62, 83);
    set_x(63, -42);
    #1;
    for (int r = 0; r < M; r++) begin
      if ($signed(y_direct[r*ACCW +: ACCW]) !== expected_y(97, r)) begin
        $display("DIRECT_MISMATCH tc=97 row=%0d got=%0d exp=%0d", r, $signed(y_direct[r*ACCW +: ACCW]), expected_y(97, r));
        errors++;
      end else begin
        checks++;
      end
      if ($signed(y_pair[r*ACCW +: ACCW]) !== expected_y(97, r)) begin
        $display("PAIR_MISMATCH tc=97 row=%0d got=%0d exp=%0d", r, $signed(y_pair[r*ACCW +: ACCW]), expected_y(97, r));
        errors++;
      end else begin
        checks++;
      end
    end
    i_x_flat = '0;
    set_x(0, -22);
    set_x(1, 87);
    set_x(2, 38);
    set_x(3, 28);
    set_x(4, 59);
    set_x(5, 95);
    set_x(6, -119);
    set_x(7, 56);
    set_x(8, -29);
    set_x(9, 120);
    set_x(10, 20);
    set_x(11, 91);
    set_x(12, 21);
    set_x(13, -56);
    set_x(14, 125);
    set_x(15, 115);
    set_x(16, 99);
    set_x(17, -115);
    set_x(18, 82);
    set_x(19, 66);
    set_x(20, -25);
    set_x(21, -115);
    set_x(22, 81);
    set_x(23, 47);
    set_x(24, -100);
    set_x(25, 43);
    set_x(26, 99);
    set_x(27, -119);
    set_x(28, 6);
    set_x(29, -22);
    set_x(30, -120);
    set_x(31, -80);
    set_x(32, -103);
    set_x(33, 2);
    set_x(34, 112);
    set_x(35, 48);
    set_x(36, 73);
    set_x(37, 98);
    set_x(38, -68);
    set_x(39, 113);
    set_x(40, 53);
    set_x(41, -49);
    set_x(42, -128);
    set_x(43, -48);
    set_x(44, -43);
    set_x(45, -12);
    set_x(46, -28);
    set_x(47, 3);
    set_x(48, 24);
    set_x(49, -82);
    set_x(50, -83);
    set_x(51, -5);
    set_x(52, -31);
    set_x(53, 60);
    set_x(54, 13);
    set_x(55, 91);
    set_x(56, 99);
    set_x(57, -30);
    set_x(58, 25);
    set_x(59, -77);
    set_x(60, 109);
    set_x(61, -65);
    set_x(62, 16);
    set_x(63, -59);
    #1;
    for (int r = 0; r < M; r++) begin
      if ($signed(y_direct[r*ACCW +: ACCW]) !== expected_y(98, r)) begin
        $display("DIRECT_MISMATCH tc=98 row=%0d got=%0d exp=%0d", r, $signed(y_direct[r*ACCW +: ACCW]), expected_y(98, r));
        errors++;
      end else begin
        checks++;
      end
      if ($signed(y_pair[r*ACCW +: ACCW]) !== expected_y(98, r)) begin
        $display("PAIR_MISMATCH tc=98 row=%0d got=%0d exp=%0d", r, $signed(y_pair[r*ACCW +: ACCW]), expected_y(98, r));
        errors++;
      end else begin
        checks++;
      end
    end
    i_x_flat = '0;
    set_x(0, 120);
    set_x(1, 12);
    set_x(2, 111);
    set_x(3, 119);
    set_x(4, 114);
    set_x(5, 75);
    set_x(6, 72);
    set_x(7, -13);
    set_x(8, 54);
    set_x(9, -35);
    set_x(10, 98);
    set_x(11, -98);
    set_x(12, 97);
    set_x(13, -49);
    set_x(14, 88);
    set_x(15, 7);
    set_x(16, 0);
    set_x(17, 86);
    set_x(18, -14);
    set_x(19, 108);
    set_x(20, -57);
    set_x(21, 20);
    set_x(22, 68);
    set_x(23, -104);
    set_x(24, -78);
    set_x(25, 61);
    set_x(26, -56);
    set_x(27, -61);
    set_x(28, -105);
    set_x(29, 124);
    set_x(30, -86);
    set_x(31, 88);
    set_x(32, -13);
    set_x(33, -98);
    set_x(34, -121);
    set_x(35, 87);
    set_x(36, -122);
    set_x(37, 57);
    set_x(38, 118);
    set_x(39, -51);
    set_x(40, -54);
    set_x(41, 26);
    set_x(42, 45);
    set_x(43, 46);
    set_x(44, 5);
    set_x(45, 78);
    set_x(46, -57);
    set_x(47, -92);
    set_x(48, 11);
    set_x(49, -96);
    set_x(50, 39);
    set_x(51, 93);
    set_x(52, -49);
    set_x(53, 17);
    set_x(54, 114);
    set_x(55, 51);
    set_x(56, -101);
    set_x(57, 67);
    set_x(58, 72);
    set_x(59, 58);
    set_x(60, -109);
    set_x(61, 21);
    set_x(62, 19);
    set_x(63, -109);
    #1;
    for (int r = 0; r < M; r++) begin
      if ($signed(y_direct[r*ACCW +: ACCW]) !== expected_y(99, r)) begin
        $display("DIRECT_MISMATCH tc=99 row=%0d got=%0d exp=%0d", r, $signed(y_direct[r*ACCW +: ACCW]), expected_y(99, r));
        errors++;
      end else begin
        checks++;
      end
      if ($signed(y_pair[r*ACCW +: ACCW]) !== expected_y(99, r)) begin
        $display("PAIR_MISMATCH tc=99 row=%0d got=%0d exp=%0d", r, $signed(y_pair[r*ACCW +: ACCW]), expected_y(99, r));
        errors++;
      end else begin
        checks++;
      end
    end
    i_x_flat = '0;
    set_x(0, -41);
    set_x(1, 124);
    set_x(2, 103);
    set_x(3, 74);
    set_x(4, 86);
    set_x(5, -67);
    set_x(6, 57);
    set_x(7, -106);
    set_x(8, -21);
    set_x(9, 117);
    set_x(10, 127);
    set_x(11, -16);
    set_x(12, -72);
    set_x(13, -65);
    set_x(14, 58);
    set_x(15, -22);
    set_x(16, -108);
    set_x(17, 63);
    set_x(18, -86);
    set_x(19, -94);
    set_x(20, 89);
    set_x(21, 30);
    set_x(22, 47);
    set_x(23, 123);
    set_x(24, -104);
    set_x(25, 31);
    set_x(26, -94);
    set_x(27, -81);
    set_x(28, -57);
    set_x(29, 65);
    set_x(30, -6);
    set_x(31, -7);
    set_x(32, -16);
    set_x(33, 99);
    set_x(34, 8);
    set_x(35, -15);
    set_x(36, -5);
    set_x(37, -61);
    set_x(38, -115);
    set_x(39, 119);
    set_x(40, -120);
    set_x(41, 66);
    set_x(42, 18);
    set_x(43, 58);
    set_x(44, -105);
    set_x(45, -104);
    set_x(46, -111);
    set_x(47, -67);
    set_x(48, -125);
    set_x(49, -25);
    set_x(50, 56);
    set_x(51, -26);
    set_x(52, 49);
    set_x(53, 26);
    set_x(54, -35);
    set_x(55, 74);
    set_x(56, -40);
    set_x(57, -63);
    set_x(58, 96);
    set_x(59, 86);
    set_x(60, 27);
    set_x(61, 24);
    set_x(62, 70);
    set_x(63, 90);
    #1;
    for (int r = 0; r < M; r++) begin
      if ($signed(y_direct[r*ACCW +: ACCW]) !== expected_y(100, r)) begin
        $display("DIRECT_MISMATCH tc=100 row=%0d got=%0d exp=%0d", r, $signed(y_direct[r*ACCW +: ACCW]), expected_y(100, r));
        errors++;
      end else begin
        checks++;
      end
      if ($signed(y_pair[r*ACCW +: ACCW]) !== expected_y(100, r)) begin
        $display("PAIR_MISMATCH tc=100 row=%0d got=%0d exp=%0d", r, $signed(y_pair[r*ACCW +: ACCW]), expected_y(100, r));
        errors++;
      end else begin
        checks++;
      end
    end
    i_x_flat = '0;
    set_x(0, -11);
    set_x(1, -120);
    set_x(2, -101);
    set_x(3, 121);
    set_x(4, 71);
    set_x(5, -28);
    set_x(6, -19);
    set_x(7, 111);
    set_x(8, 99);
    set_x(9, 57);
    set_x(10, -103);
    set_x(11, -127);
    set_x(12, -121);
    set_x(13, -10);
    set_x(14, -37);
    set_x(15, -29);
    set_x(16, 49);
    set_x(17, -12);
    set_x(18, -117);
    set_x(19, 14);
    set_x(20, -68);
    set_x(21, 16);
    set_x(22, 1);
    set_x(23, -116);
    set_x(24, 13);
    set_x(25, 32);
    set_x(26, -46);
    set_x(27, 123);
    set_x(28, 70);
    set_x(29, 119);
    set_x(30, 5);
    set_x(31, -109);
    set_x(32, -25);
    set_x(33, -114);
    set_x(34, 106);
    set_x(35, -39);
    set_x(36, -61);
    set_x(37, -87);
    set_x(38, -37);
    set_x(39, 88);
    set_x(40, -88);
    set_x(41, -14);
    set_x(42, -78);
    set_x(43, -41);
    set_x(44, 81);
    set_x(45, 56);
    set_x(46, 118);
    set_x(47, 91);
    set_x(48, 64);
    set_x(49, 39);
    set_x(50, 127);
    set_x(51, 28);
    set_x(52, -16);
    set_x(53, -79);
    set_x(54, 44);
    set_x(55, 23);
    set_x(56, -124);
    set_x(57, 9);
    set_x(58, 47);
    set_x(59, -77);
    set_x(60, -67);
    set_x(61, -18);
    set_x(62, -113);
    set_x(63, 47);
    #1;
    for (int r = 0; r < M; r++) begin
      if ($signed(y_direct[r*ACCW +: ACCW]) !== expected_y(101, r)) begin
        $display("DIRECT_MISMATCH tc=101 row=%0d got=%0d exp=%0d", r, $signed(y_direct[r*ACCW +: ACCW]), expected_y(101, r));
        errors++;
      end else begin
        checks++;
      end
      if ($signed(y_pair[r*ACCW +: ACCW]) !== expected_y(101, r)) begin
        $display("PAIR_MISMATCH tc=101 row=%0d got=%0d exp=%0d", r, $signed(y_pair[r*ACCW +: ACCW]), expected_y(101, r));
        errors++;
      end else begin
        checks++;
      end
    end
    i_x_flat = '0;
    set_x(0, -79);
    set_x(1, 80);
    set_x(2, 100);
    set_x(3, 86);
    set_x(4, -68);
    set_x(5, 42);
    set_x(6, 1);
    set_x(7, 126);
    set_x(8, -78);
    set_x(9, -119);
    set_x(10, 68);
    set_x(11, -34);
    set_x(12, 94);
    set_x(13, 112);
    set_x(14, 53);
    set_x(15, 14);
    set_x(16, -37);
    set_x(17, 29);
    set_x(18, 95);
    set_x(19, 62);
    set_x(20, 109);
    set_x(21, -68);
    set_x(22, 64);
    set_x(23, 56);
    set_x(24, 66);
    set_x(25, 0);
    set_x(26, -1);
    set_x(27, 17);
    set_x(28, -30);
    set_x(29, -114);
    set_x(30, -97);
    set_x(31, -71);
    set_x(32, -43);
    set_x(33, -9);
    set_x(34, 21);
    set_x(35, 5);
    set_x(36, 19);
    set_x(37, 73);
    set_x(38, 25);
    set_x(39, 80);
    set_x(40, -32);
    set_x(41, -77);
    set_x(42, 81);
    set_x(43, -101);
    set_x(44, -63);
    set_x(45, -33);
    set_x(46, -81);
    set_x(47, -63);
    set_x(48, -31);
    set_x(49, 101);
    set_x(50, -54);
    set_x(51, -95);
    set_x(52, 91);
    set_x(53, -64);
    set_x(54, -29);
    set_x(55, -58);
    set_x(56, -61);
    set_x(57, 10);
    set_x(58, -97);
    set_x(59, 31);
    set_x(60, 81);
    set_x(61, 6);
    set_x(62, 110);
    set_x(63, -42);
    #1;
    for (int r = 0; r < M; r++) begin
      if ($signed(y_direct[r*ACCW +: ACCW]) !== expected_y(102, r)) begin
        $display("DIRECT_MISMATCH tc=102 row=%0d got=%0d exp=%0d", r, $signed(y_direct[r*ACCW +: ACCW]), expected_y(102, r));
        errors++;
      end else begin
        checks++;
      end
      if ($signed(y_pair[r*ACCW +: ACCW]) !== expected_y(102, r)) begin
        $display("PAIR_MISMATCH tc=102 row=%0d got=%0d exp=%0d", r, $signed(y_pair[r*ACCW +: ACCW]), expected_y(102, r));
        errors++;
      end else begin
        checks++;
      end
    end
    i_x_flat = '0;
    set_x(0, -118);
    set_x(1, 36);
    set_x(2, 119);
    set_x(3, -123);
    set_x(4, -106);
    set_x(5, 101);
    set_x(6, -111);
    set_x(7, -45);
    set_x(8, 78);
    set_x(9, 91);
    set_x(10, 59);
    set_x(11, -127);
    set_x(12, 108);
    set_x(13, 37);
    set_x(14, -89);
    set_x(15, 104);
    set_x(16, 126);
    set_x(17, 76);
    set_x(18, -88);
    set_x(19, 102);
    set_x(20, 105);
    set_x(21, -25);
    set_x(22, 53);
    set_x(23, 91);
    set_x(24, -31);
    set_x(25, -121);
    set_x(26, 76);
    set_x(27, -7);
    set_x(28, 1);
    set_x(29, -118);
    set_x(30, -19);
    set_x(31, 1);
    set_x(32, -63);
    set_x(33, 20);
    set_x(34, 50);
    set_x(35, 22);
    set_x(36, 12);
    set_x(37, 98);
    set_x(38, 104);
    set_x(39, 11);
    set_x(40, -112);
    set_x(41, 101);
    set_x(42, 117);
    set_x(43, -125);
    set_x(44, 40);
    set_x(45, 47);
    set_x(46, -37);
    set_x(47, 67);
    set_x(48, -61);
    set_x(49, 82);
    set_x(50, 109);
    set_x(51, -15);
    set_x(52, -73);
    set_x(53, 24);
    set_x(54, 65);
    set_x(55, -25);
    set_x(56, -7);
    set_x(57, 51);
    set_x(58, -123);
    set_x(59, -85);
    set_x(60, 92);
    set_x(61, 99);
    set_x(62, -98);
    set_x(63, 56);
    #1;
    for (int r = 0; r < M; r++) begin
      if ($signed(y_direct[r*ACCW +: ACCW]) !== expected_y(103, r)) begin
        $display("DIRECT_MISMATCH tc=103 row=%0d got=%0d exp=%0d", r, $signed(y_direct[r*ACCW +: ACCW]), expected_y(103, r));
        errors++;
      end else begin
        checks++;
      end
      if ($signed(y_pair[r*ACCW +: ACCW]) !== expected_y(103, r)) begin
        $display("PAIR_MISMATCH tc=103 row=%0d got=%0d exp=%0d", r, $signed(y_pair[r*ACCW +: ACCW]), expected_y(103, r));
        errors++;
      end else begin
        checks++;
      end
    end
    i_x_flat = '0;
    set_x(0, -96);
    set_x(1, 18);
    set_x(2, 3);
    set_x(3, -28);
    set_x(4, 33);
    set_x(5, 93);
    set_x(6, -69);
    set_x(7, -49);
    set_x(8, -87);
    set_x(9, 18);
    set_x(10, 92);
    set_x(11, -111);
    set_x(12, 47);
    set_x(13, 111);
    set_x(14, 110);
    set_x(15, -1);
    set_x(16, -34);
    set_x(17, 33);
    set_x(18, -106);
    set_x(19, 105);
    set_x(20, -23);
    set_x(21, 109);
    set_x(22, -45);
    set_x(23, -44);
    set_x(24, -111);
    set_x(25, -31);
    set_x(26, 96);
    set_x(27, -91);
    set_x(28, 120);
    set_x(29, -60);
    set_x(30, -69);
    set_x(31, -63);
    set_x(32, 77);
    set_x(33, -22);
    set_x(34, 42);
    set_x(35, 65);
    set_x(36, 65);
    set_x(37, -113);
    set_x(38, -101);
    set_x(39, 55);
    set_x(40, -108);
    set_x(41, -20);
    set_x(42, 33);
    set_x(43, -120);
    set_x(44, 57);
    set_x(45, -110);
    set_x(46, -86);
    set_x(47, -99);
    set_x(48, 11);
    set_x(49, 83);
    set_x(50, 83);
    set_x(51, -56);
    set_x(52, 111);
    set_x(53, -26);
    set_x(54, -61);
    set_x(55, 105);
    set_x(56, -90);
    set_x(57, -64);
    set_x(58, 15);
    set_x(59, -99);
    set_x(60, 117);
    set_x(61, 63);
    set_x(62, -22);
    set_x(63, -104);
    #1;
    for (int r = 0; r < M; r++) begin
      if ($signed(y_direct[r*ACCW +: ACCW]) !== expected_y(104, r)) begin
        $display("DIRECT_MISMATCH tc=104 row=%0d got=%0d exp=%0d", r, $signed(y_direct[r*ACCW +: ACCW]), expected_y(104, r));
        errors++;
      end else begin
        checks++;
      end
      if ($signed(y_pair[r*ACCW +: ACCW]) !== expected_y(104, r)) begin
        $display("PAIR_MISMATCH tc=104 row=%0d got=%0d exp=%0d", r, $signed(y_pair[r*ACCW +: ACCW]), expected_y(104, r));
        errors++;
      end else begin
        checks++;
      end
    end
    i_x_flat = '0;
    set_x(0, -10);
    set_x(1, 88);
    set_x(2, -120);
    set_x(3, -26);
    set_x(4, -6);
    set_x(5, -65);
    set_x(6, -104);
    set_x(7, -89);
    set_x(8, -74);
    set_x(9, 121);
    set_x(10, -56);
    set_x(11, 8);
    set_x(12, -40);
    set_x(13, -57);
    set_x(14, -52);
    set_x(15, 19);
    set_x(16, 72);
    set_x(17, 51);
    set_x(18, 88);
    set_x(19, 62);
    set_x(20, 122);
    set_x(21, -5);
    set_x(22, 125);
    set_x(23, 59);
    set_x(24, 11);
    set_x(25, 3);
    set_x(26, 68);
    set_x(27, 12);
    set_x(28, -106);
    set_x(29, -55);
    set_x(30, -51);
    set_x(31, -90);
    set_x(32, -44);
    set_x(33, 103);
    set_x(34, 27);
    set_x(35, 112);
    set_x(36, -115);
    set_x(37, -22);
    set_x(38, -55);
    set_x(39, 89);
    set_x(40, -55);
    set_x(41, -117);
    set_x(42, -9);
    set_x(43, -99);
    set_x(44, 33);
    set_x(45, 95);
    set_x(46, 2);
    set_x(47, 65);
    set_x(48, 80);
    set_x(49, -105);
    set_x(50, 19);
    set_x(51, 30);
    set_x(52, 52);
    set_x(53, -57);
    set_x(54, 7);
    set_x(55, -112);
    set_x(56, -7);
    set_x(57, 94);
    set_x(58, 12);
    set_x(59, 123);
    set_x(60, 32);
    set_x(61, -29);
    set_x(62, 62);
    set_x(63, -84);
    #1;
    for (int r = 0; r < M; r++) begin
      if ($signed(y_direct[r*ACCW +: ACCW]) !== expected_y(105, r)) begin
        $display("DIRECT_MISMATCH tc=105 row=%0d got=%0d exp=%0d", r, $signed(y_direct[r*ACCW +: ACCW]), expected_y(105, r));
        errors++;
      end else begin
        checks++;
      end
      if ($signed(y_pair[r*ACCW +: ACCW]) !== expected_y(105, r)) begin
        $display("PAIR_MISMATCH tc=105 row=%0d got=%0d exp=%0d", r, $signed(y_pair[r*ACCW +: ACCW]), expected_y(105, r));
        errors++;
      end else begin
        checks++;
      end
    end
    i_x_flat = '0;
    set_x(0, -107);
    set_x(1, -55);
    set_x(2, 46);
    set_x(3, 43);
    set_x(4, -66);
    set_x(5, -33);
    set_x(6, 22);
    set_x(7, 105);
    set_x(8, -112);
    set_x(9, 103);
    set_x(10, -27);
    set_x(11, -86);
    set_x(12, -52);
    set_x(13, -69);
    set_x(14, 43);
    set_x(15, -116);
    set_x(16, 78);
    set_x(17, 99);
    set_x(18, -50);
    set_x(19, 15);
    set_x(20, -113);
    set_x(21, 21);
    set_x(22, -93);
    set_x(23, -96);
    set_x(24, -50);
    set_x(25, -25);
    set_x(26, -21);
    set_x(27, 48);
    set_x(28, -36);
    set_x(29, 36);
    set_x(30, -121);
    set_x(31, -60);
    set_x(32, -114);
    set_x(33, -113);
    set_x(34, -12);
    set_x(35, 27);
    set_x(36, -63);
    set_x(37, 107);
    set_x(38, 13);
    set_x(39, -33);
    set_x(40, 124);
    set_x(41, -114);
    set_x(42, 117);
    set_x(43, 8);
    set_x(44, -79);
    set_x(45, 27);
    set_x(46, -18);
    set_x(47, -104);
    set_x(48, 121);
    set_x(49, 82);
    set_x(50, 40);
    set_x(51, 76);
    set_x(52, -21);
    set_x(53, 30);
    set_x(54, 77);
    set_x(55, -47);
    set_x(56, -11);
    set_x(57, 49);
    set_x(58, 105);
    set_x(59, 114);
    set_x(60, 45);
    set_x(61, -2);
    set_x(62, -20);
    set_x(63, -35);
    #1;
    for (int r = 0; r < M; r++) begin
      if ($signed(y_direct[r*ACCW +: ACCW]) !== expected_y(106, r)) begin
        $display("DIRECT_MISMATCH tc=106 row=%0d got=%0d exp=%0d", r, $signed(y_direct[r*ACCW +: ACCW]), expected_y(106, r));
        errors++;
      end else begin
        checks++;
      end
      if ($signed(y_pair[r*ACCW +: ACCW]) !== expected_y(106, r)) begin
        $display("PAIR_MISMATCH tc=106 row=%0d got=%0d exp=%0d", r, $signed(y_pair[r*ACCW +: ACCW]), expected_y(106, r));
        errors++;
      end else begin
        checks++;
      end
    end
    i_x_flat = '0;
    set_x(0, -39);
    set_x(1, 16);
    set_x(2, 41);
    set_x(3, -113);
    set_x(4, 88);
    set_x(5, 87);
    set_x(6, -128);
    set_x(7, 49);
    set_x(8, -118);
    set_x(9, 106);
    set_x(10, -100);
    set_x(11, 0);
    set_x(12, -86);
    set_x(13, 116);
    set_x(14, -117);
    set_x(15, -68);
    set_x(16, -110);
    set_x(17, -101);
    set_x(18, 4);
    set_x(19, -54);
    set_x(20, -98);
    set_x(21, 69);
    set_x(22, -113);
    set_x(23, 45);
    set_x(24, -97);
    set_x(25, -119);
    set_x(26, 39);
    set_x(27, -13);
    set_x(28, -78);
    set_x(29, -124);
    set_x(30, -67);
    set_x(31, 11);
    set_x(32, -93);
    set_x(33, 20);
    set_x(34, -16);
    set_x(35, 71);
    set_x(36, -70);
    set_x(37, 51);
    set_x(38, 64);
    set_x(39, 7);
    set_x(40, -126);
    set_x(41, 30);
    set_x(42, -119);
    set_x(43, -86);
    set_x(44, 53);
    set_x(45, -106);
    set_x(46, 93);
    set_x(47, -6);
    set_x(48, 71);
    set_x(49, 114);
    set_x(50, -44);
    set_x(51, 65);
    set_x(52, 16);
    set_x(53, 25);
    set_x(54, 8);
    set_x(55, 70);
    set_x(56, 7);
    set_x(57, -58);
    set_x(58, -26);
    set_x(59, -39);
    set_x(60, 70);
    set_x(61, 123);
    set_x(62, 55);
    set_x(63, 76);
    #1;
    for (int r = 0; r < M; r++) begin
      if ($signed(y_direct[r*ACCW +: ACCW]) !== expected_y(107, r)) begin
        $display("DIRECT_MISMATCH tc=107 row=%0d got=%0d exp=%0d", r, $signed(y_direct[r*ACCW +: ACCW]), expected_y(107, r));
        errors++;
      end else begin
        checks++;
      end
      if ($signed(y_pair[r*ACCW +: ACCW]) !== expected_y(107, r)) begin
        $display("PAIR_MISMATCH tc=107 row=%0d got=%0d exp=%0d", r, $signed(y_pair[r*ACCW +: ACCW]), expected_y(107, r));
        errors++;
      end else begin
        checks++;
      end
    end
    i_x_flat = '0;
    set_x(0, -69);
    set_x(1, 6);
    set_x(2, 43);
    set_x(3, -44);
    set_x(4, -44);
    set_x(5, 21);
    set_x(6, -101);
    set_x(7, -1);
    set_x(8, 22);
    set_x(9, 82);
    set_x(10, -58);
    set_x(11, 5);
    set_x(12, -45);
    set_x(13, -19);
    set_x(14, -126);
    set_x(15, -123);
    set_x(16, -112);
    set_x(17, 12);
    set_x(18, -31);
    set_x(19, -101);
    set_x(20, -112);
    set_x(21, -95);
    set_x(22, 82);
    set_x(23, -24);
    set_x(24, 90);
    set_x(25, 124);
    set_x(26, -69);
    set_x(27, 93);
    set_x(28, 90);
    set_x(29, -46);
    set_x(30, 120);
    set_x(31, -90);
    set_x(32, -112);
    set_x(33, -70);
    set_x(34, -80);
    set_x(35, 17);
    set_x(36, -95);
    set_x(37, -15);
    set_x(38, -93);
    set_x(39, 48);
    set_x(40, -87);
    set_x(41, 71);
    set_x(42, 96);
    set_x(43, 16);
    set_x(44, -84);
    set_x(45, -8);
    set_x(46, -97);
    set_x(47, -79);
    set_x(48, -125);
    set_x(49, 4);
    set_x(50, -127);
    set_x(51, -46);
    set_x(52, 104);
    set_x(53, -15);
    set_x(54, 47);
    set_x(55, 36);
    set_x(56, -23);
    set_x(57, -85);
    set_x(58, 4);
    set_x(59, -80);
    set_x(60, 28);
    set_x(61, -32);
    set_x(62, 97);
    set_x(63, 85);
    #1;
    for (int r = 0; r < M; r++) begin
      if ($signed(y_direct[r*ACCW +: ACCW]) !== expected_y(108, r)) begin
        $display("DIRECT_MISMATCH tc=108 row=%0d got=%0d exp=%0d", r, $signed(y_direct[r*ACCW +: ACCW]), expected_y(108, r));
        errors++;
      end else begin
        checks++;
      end
      if ($signed(y_pair[r*ACCW +: ACCW]) !== expected_y(108, r)) begin
        $display("PAIR_MISMATCH tc=108 row=%0d got=%0d exp=%0d", r, $signed(y_pair[r*ACCW +: ACCW]), expected_y(108, r));
        errors++;
      end else begin
        checks++;
      end
    end
    i_x_flat = '0;
    set_x(0, 92);
    set_x(1, -67);
    set_x(2, 101);
    set_x(3, 114);
    set_x(4, 50);
    set_x(5, -29);
    set_x(6, -72);
    set_x(7, -92);
    set_x(8, 46);
    set_x(9, 11);
    set_x(10, -108);
    set_x(11, 118);
    set_x(12, -16);
    set_x(13, 120);
    set_x(14, 72);
    set_x(15, -10);
    set_x(16, -32);
    set_x(17, -47);
    set_x(18, 99);
    set_x(19, -1);
    set_x(20, 55);
    set_x(21, -103);
    set_x(22, 99);
    set_x(23, -122);
    set_x(24, -104);
    set_x(25, 69);
    set_x(26, -50);
    set_x(27, -17);
    set_x(28, 88);
    set_x(29, -82);
    set_x(30, 74);
    set_x(31, 38);
    set_x(32, 127);
    set_x(33, -103);
    set_x(34, -82);
    set_x(35, -17);
    set_x(36, -60);
    set_x(37, -90);
    set_x(38, -1);
    set_x(39, 64);
    set_x(40, -64);
    set_x(41, -71);
    set_x(42, -9);
    set_x(43, -123);
    set_x(44, -115);
    set_x(45, -123);
    set_x(46, -63);
    set_x(47, -101);
    set_x(48, -87);
    set_x(49, 101);
    set_x(50, -72);
    set_x(51, -14);
    set_x(52, -115);
    set_x(53, -79);
    set_x(54, 88);
    set_x(55, 0);
    set_x(56, 48);
    set_x(57, 6);
    set_x(58, 79);
    set_x(59, 6);
    set_x(60, -7);
    set_x(61, -5);
    set_x(62, -101);
    set_x(63, -32);
    #1;
    for (int r = 0; r < M; r++) begin
      if ($signed(y_direct[r*ACCW +: ACCW]) !== expected_y(109, r)) begin
        $display("DIRECT_MISMATCH tc=109 row=%0d got=%0d exp=%0d", r, $signed(y_direct[r*ACCW +: ACCW]), expected_y(109, r));
        errors++;
      end else begin
        checks++;
      end
      if ($signed(y_pair[r*ACCW +: ACCW]) !== expected_y(109, r)) begin
        $display("PAIR_MISMATCH tc=109 row=%0d got=%0d exp=%0d", r, $signed(y_pair[r*ACCW +: ACCW]), expected_y(109, r));
        errors++;
      end else begin
        checks++;
      end
    end
    if (errors == 0) begin
      $display("HARDWIRE_RTL_VALIDATION_PASS checks=%0d", checks);
    end else begin
      $display("HARDWIRE_RTL_VALIDATION_FAIL errors=%0d checks=%0d", errors, checks);
      $fatal(1, "hardwire RTL validation failed");
    end
    $finish;
  end
endmodule
