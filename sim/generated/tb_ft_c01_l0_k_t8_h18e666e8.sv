`timescale 1ns/1ps
module tb_ft_c01_l0_k_t8_h18e666e8;
  localparam int XW = 8;
  localparam int ACCW = 32;
  localparam int N = 64;
  localparam int M = 16;
  logic signed [N*XW-1:0] i_x_flat;
  logic signed [M*ACCW-1:0] y_direct;
  logic signed [M*ACCW-1:0] y_pair;
  logic signed [M*ACCW-1:0] y_cse;

  ft_c01_l0_k_t8_h18e666e8_direct u_direct (
      .i_x_flat(i_x_flat),
      .o_y_flat(y_direct)
  );
  ft_c01_l0_k_t8_h18e666e8_copyneg u_pair (
      .i_x_flat(i_x_flat),
      .o_y_flat(y_pair)
  );
  ft_c01_l0_k_t8_h18e666e8_signed_cse u_cse (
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
            1: expected_y = -32'sd381;
            2: expected_y = 32'sd0;
            3: expected_y = -32'sd381;
            4: expected_y = 32'sd127;
            5: expected_y = 32'sd254;
            6: expected_y = -32'sd889;
            7: expected_y = -32'sd889;
            8: expected_y = 32'sd381;
            9: expected_y = 32'sd1016;
            10: expected_y = 32'sd127;
            11: expected_y = 32'sd127;
            12: expected_y = -32'sd1016;
            13: expected_y = 32'sd1016;
            14: expected_y = 32'sd0;
            15: expected_y = -32'sd1143;
            default: expected_y = '0;
          endcase
        end
        2: begin
          case (row)
            0: expected_y = -32'sd640;
            1: expected_y = 32'sd384;
            2: expected_y = 32'sd0;
            3: expected_y = 32'sd384;
            4: expected_y = -32'sd128;
            5: expected_y = -32'sd256;
            6: expected_y = 32'sd896;
            7: expected_y = 32'sd896;
            8: expected_y = -32'sd384;
            9: expected_y = -32'sd1024;
            10: expected_y = -32'sd128;
            11: expected_y = -32'sd128;
            12: expected_y = 32'sd1024;
            13: expected_y = -32'sd1024;
            14: expected_y = 32'sd0;
            15: expected_y = 32'sd1152;
            default: expected_y = '0;
          endcase
        end
        3: begin
          case (row)
            0: expected_y = 32'sd890;
            1: expected_y = 32'sd1149;
            2: expected_y = 32'sd510;
            3: expected_y = -32'sd126;
            4: expected_y = 32'sd127;
            5: expected_y = -32'sd766;
            6: expected_y = 32'sd131;
            7: expected_y = 32'sd131;
            8: expected_y = 32'sd636;
            9: expected_y = -32'sd514;
            10: expected_y = -32'sd638;
            11: expected_y = -32'sd638;
            12: expected_y = 32'sd514;
            13: expected_y = 32'sd1271;
            14: expected_y = 32'sd0;
            15: expected_y = 32'sd387;
            default: expected_y = '0;
          endcase
        end
        4: begin
          case (row)
            0: expected_y = 32'sd73;
            1: expected_y = -32'sd58;
            2: expected_y = -32'sd108;
            3: expected_y = -32'sd57;
            4: expected_y = 32'sd22;
            5: expected_y = -32'sd35;
            6: expected_y = 32'sd94;
            7: expected_y = -32'sd16;
            8: expected_y = -32'sd166;
            9: expected_y = 32'sd202;
            10: expected_y = -32'sd108;
            11: expected_y = -32'sd73;
            12: expected_y = 32'sd239;
            13: expected_y = 32'sd34;
            14: expected_y = -32'sd132;
            15: expected_y = -32'sd1;
            default: expected_y = '0;
          endcase
        end
        5: begin
          case (row)
            0: expected_y = -32'sd462;
            1: expected_y = 32'sd564;
            2: expected_y = 32'sd263;
            3: expected_y = 32'sd1163;
            4: expected_y = 32'sd151;
            5: expected_y = 32'sd472;
            6: expected_y = -32'sd498;
            7: expected_y = -32'sd1082;
            8: expected_y = -32'sd159;
            9: expected_y = 32'sd78;
            10: expected_y = 32'sd566;
            11: expected_y = -32'sd530;
            12: expected_y = 32'sd302;
            13: expected_y = -32'sd371;
            14: expected_y = -32'sd312;
            15: expected_y = 32'sd422;
            default: expected_y = '0;
          endcase
        end
        6: begin
          case (row)
            0: expected_y = -32'sd291;
            1: expected_y = -32'sd597;
            2: expected_y = 32'sd320;
            3: expected_y = 32'sd376;
            4: expected_y = 32'sd222;
            5: expected_y = 32'sd83;
            6: expected_y = -32'sd223;
            7: expected_y = -32'sd68;
            8: expected_y = -32'sd30;
            9: expected_y = -32'sd703;
            10: expected_y = -32'sd46;
            11: expected_y = 32'sd89;
            12: expected_y = 32'sd470;
            13: expected_y = -32'sd372;
            14: expected_y = 32'sd82;
            15: expected_y = -32'sd174;
            default: expected_y = '0;
          endcase
        end
        7: begin
          case (row)
            0: expected_y = -32'sd407;
            1: expected_y = -32'sd460;
            2: expected_y = 32'sd295;
            3: expected_y = 32'sd838;
            4: expected_y = -32'sd367;
            5: expected_y = 32'sd22;
            6: expected_y = 32'sd626;
            7: expected_y = 32'sd235;
            8: expected_y = 32'sd94;
            9: expected_y = 32'sd400;
            10: expected_y = -32'sd430;
            11: expected_y = -32'sd828;
            12: expected_y = 32'sd795;
            13: expected_y = -32'sd251;
            14: expected_y = -32'sd250;
            15: expected_y = 32'sd269;
            default: expected_y = '0;
          endcase
        end
        8: begin
          case (row)
            0: expected_y = -32'sd105;
            1: expected_y = -32'sd241;
            2: expected_y = -32'sd152;
            3: expected_y = -32'sd169;
            4: expected_y = -32'sd175;
            5: expected_y = -32'sd1;
            6: expected_y = 32'sd944;
            7: expected_y = -32'sd406;
            8: expected_y = -32'sd178;
            9: expected_y = 32'sd683;
            10: expected_y = -32'sd314;
            11: expected_y = -32'sd1141;
            12: expected_y = 32'sd363;
            13: expected_y = 32'sd245;
            14: expected_y = -32'sd666;
            15: expected_y = -32'sd382;
            default: expected_y = '0;
          endcase
        end
        9: begin
          case (row)
            0: expected_y = 32'sd200;
            1: expected_y = 32'sd200;
            2: expected_y = -32'sd806;
            3: expected_y = 32'sd137;
            4: expected_y = 32'sd152;
            5: expected_y = 32'sd1055;
            6: expected_y = 32'sd818;
            7: expected_y = -32'sd167;
            8: expected_y = -32'sd987;
            9: expected_y = 32'sd728;
            10: expected_y = 32'sd517;
            11: expected_y = -32'sd246;
            12: expected_y = -32'sd180;
            13: expected_y = 32'sd15;
            14: expected_y = -32'sd51;
            15: expected_y = -32'sd541;
            default: expected_y = '0;
          endcase
        end
        10: begin
          case (row)
            0: expected_y = 32'sd686;
            1: expected_y = 32'sd501;
            2: expected_y = 32'sd266;
            3: expected_y = 32'sd459;
            4: expected_y = 32'sd456;
            5: expected_y = -32'sd94;
            6: expected_y = 32'sd534;
            7: expected_y = -32'sd453;
            8: expected_y = 32'sd450;
            9: expected_y = 32'sd227;
            10: expected_y = 32'sd316;
            11: expected_y = -32'sd629;
            12: expected_y = 32'sd583;
            13: expected_y = -32'sd201;
            14: expected_y = -32'sd1127;
            15: expected_y = 32'sd160;
            default: expected_y = '0;
          endcase
        end
        11: begin
          case (row)
            0: expected_y = 32'sd560;
            1: expected_y = 32'sd32;
            2: expected_y = -32'sd96;
            3: expected_y = 32'sd78;
            4: expected_y = 32'sd237;
            5: expected_y = 32'sd275;
            6: expected_y = 32'sd285;
            7: expected_y = 32'sd205;
            8: expected_y = -32'sd85;
            9: expected_y = -32'sd253;
            10: expected_y = -32'sd53;
            11: expected_y = -32'sd64;
            12: expected_y = 32'sd197;
            13: expected_y = -32'sd477;
            14: expected_y = 32'sd420;
            15: expected_y = -32'sd295;
            default: expected_y = '0;
          endcase
        end
        12: begin
          case (row)
            0: expected_y = -32'sd824;
            1: expected_y = 32'sd122;
            2: expected_y = 32'sd552;
            3: expected_y = 32'sd543;
            4: expected_y = 32'sd249;
            5: expected_y = -32'sd151;
            6: expected_y = -32'sd233;
            7: expected_y = -32'sd24;
            8: expected_y = 32'sd329;
            9: expected_y = -32'sd409;
            10: expected_y = 32'sd1029;
            11: expected_y = -32'sd362;
            12: expected_y = -32'sd217;
            13: expected_y = -32'sd504;
            14: expected_y = -32'sd682;
            15: expected_y = -32'sd504;
            default: expected_y = '0;
          endcase
        end
        13: begin
          case (row)
            0: expected_y = 32'sd724;
            1: expected_y = 32'sd581;
            2: expected_y = 32'sd1015;
            3: expected_y = -32'sd179;
            4: expected_y = -32'sd323;
            5: expected_y = -32'sd587;
            6: expected_y = 32'sd4;
            7: expected_y = 32'sd295;
            8: expected_y = 32'sd1220;
            9: expected_y = 32'sd56;
            10: expected_y = -32'sd656;
            11: expected_y = -32'sd407;
            12: expected_y = -32'sd577;
            13: expected_y = -32'sd37;
            14: expected_y = -32'sd289;
            15: expected_y = 32'sd39;
            default: expected_y = '0;
          endcase
        end
        14: begin
          case (row)
            0: expected_y = -32'sd338;
            1: expected_y = -32'sd193;
            2: expected_y = 32'sd1109;
            3: expected_y = 32'sd415;
            4: expected_y = 32'sd79;
            5: expected_y = -32'sd379;
            6: expected_y = -32'sd510;
            7: expected_y = 32'sd71;
            8: expected_y = 32'sd784;
            9: expected_y = -32'sd250;
            10: expected_y = -32'sd119;
            11: expected_y = -32'sd300;
            12: expected_y = -32'sd383;
            13: expected_y = 32'sd54;
            14: expected_y = -32'sd805;
            15: expected_y = -32'sd524;
            default: expected_y = '0;
          endcase
        end
        15: begin
          case (row)
            0: expected_y = 32'sd383;
            1: expected_y = 32'sd857;
            2: expected_y = -32'sd145;
            3: expected_y = -32'sd485;
            4: expected_y = 32'sd90;
            5: expected_y = -32'sd566;
            6: expected_y = -32'sd354;
            7: expected_y = 32'sd512;
            8: expected_y = 32'sd693;
            9: expected_y = -32'sd466;
            10: expected_y = -32'sd572;
            11: expected_y = 32'sd588;
            12: expected_y = -32'sd433;
            13: expected_y = 32'sd354;
            14: expected_y = 32'sd575;
            15: expected_y = -32'sd428;
            default: expected_y = '0;
          endcase
        end
        16: begin
          case (row)
            0: expected_y = -32'sd557;
            1: expected_y = -32'sd936;
            2: expected_y = -32'sd101;
            3: expected_y = -32'sd771;
            4: expected_y = -32'sd268;
            5: expected_y = -32'sd949;
            6: expected_y = -32'sd513;
            7: expected_y = 32'sd1055;
            8: expected_y = 32'sd727;
            9: expected_y = -32'sd13;
            10: expected_y = 32'sd750;
            11: expected_y = 32'sd134;
            12: expected_y = -32'sd339;
            13: expected_y = -32'sd362;
            14: expected_y = 32'sd392;
            15: expected_y = 32'sd191;
            default: expected_y = '0;
          endcase
        end
        17: begin
          case (row)
            0: expected_y = 32'sd107;
            1: expected_y = -32'sd301;
            2: expected_y = 32'sd371;
            3: expected_y = -32'sd569;
            4: expected_y = 32'sd2;
            5: expected_y = -32'sd495;
            6: expected_y = 32'sd340;
            7: expected_y = -32'sd175;
            8: expected_y = 32'sd96;
            9: expected_y = 32'sd91;
            10: expected_y = 32'sd222;
            11: expected_y = 32'sd579;
            12: expected_y = -32'sd1337;
            13: expected_y = 32'sd751;
            14: expected_y = 32'sd908;
            15: expected_y = -32'sd95;
            default: expected_y = '0;
          endcase
        end
        18: begin
          case (row)
            0: expected_y = -32'sd100;
            1: expected_y = 32'sd89;
            2: expected_y = -32'sd28;
            3: expected_y = 32'sd754;
            4: expected_y = 32'sd143;
            5: expected_y = 32'sd425;
            6: expected_y = 32'sd449;
            7: expected_y = -32'sd1416;
            8: expected_y = -32'sd415;
            9: expected_y = -32'sd107;
            10: expected_y = 32'sd360;
            11: expected_y = -32'sd180;
            12: expected_y = 32'sd696;
            13: expected_y = -32'sd44;
            14: expected_y = -32'sd743;
            15: expected_y = -32'sd312;
            default: expected_y = '0;
          endcase
        end
        19: begin
          case (row)
            0: expected_y = 32'sd234;
            1: expected_y = 32'sd120;
            2: expected_y = -32'sd907;
            3: expected_y = 32'sd487;
            4: expected_y = 32'sd571;
            5: expected_y = -32'sd41;
            6: expected_y = 32'sd246;
            7: expected_y = -32'sd162;
            8: expected_y = -32'sd523;
            9: expected_y = -32'sd638;
            10: expected_y = -32'sd144;
            11: expected_y = -32'sd190;
            12: expected_y = 32'sd502;
            13: expected_y = 32'sd34;
            14: expected_y = -32'sd171;
            15: expected_y = -32'sd522;
            default: expected_y = '0;
          endcase
        end
        20: begin
          case (row)
            0: expected_y = 32'sd260;
            1: expected_y = -32'sd70;
            2: expected_y = -32'sd505;
            3: expected_y = -32'sd1448;
            4: expected_y = 32'sd218;
            5: expected_y = -32'sd777;
            6: expected_y = -32'sd34;
            7: expected_y = 32'sd322;
            8: expected_y = 32'sd360;
            9: expected_y = -32'sd59;
            10: expected_y = 32'sd43;
            11: expected_y = -32'sd171;
            12: expected_y = -32'sd455;
            13: expected_y = 32'sd194;
            14: expected_y = 32'sd815;
            15: expected_y = 32'sd941;
            default: expected_y = '0;
          endcase
        end
        21: begin
          case (row)
            0: expected_y = 32'sd181;
            1: expected_y = -32'sd368;
            2: expected_y = -32'sd834;
            3: expected_y = -32'sd560;
            4: expected_y = -32'sd876;
            5: expected_y = 32'sd311;
            6: expected_y = -32'sd49;
            7: expected_y = 32'sd423;
            8: expected_y = -32'sd169;
            9: expected_y = -32'sd74;
            10: expected_y = 32'sd420;
            11: expected_y = 32'sd92;
            12: expected_y = -32'sd543;
            13: expected_y = 32'sd776;
            14: expected_y = 32'sd52;
            15: expected_y = 32'sd58;
            default: expected_y = '0;
          endcase
        end
        22: begin
          case (row)
            0: expected_y = 32'sd538;
            1: expected_y = -32'sd52;
            2: expected_y = -32'sd43;
            3: expected_y = -32'sd1027;
            4: expected_y = 32'sd485;
            5: expected_y = -32'sd399;
            6: expected_y = -32'sd48;
            7: expected_y = 32'sd982;
            8: expected_y = 32'sd95;
            9: expected_y = 32'sd187;
            10: expected_y = -32'sd370;
            11: expected_y = 32'sd1143;
            12: expected_y = -32'sd621;
            13: expected_y = 32'sd417;
            14: expected_y = 32'sd89;
            15: expected_y = 32'sd242;
            default: expected_y = '0;
          endcase
        end
        23: begin
          case (row)
            0: expected_y = -32'sd470;
            1: expected_y = -32'sd76;
            2: expected_y = -32'sd170;
            3: expected_y = 32'sd53;
            4: expected_y = -32'sd671;
            5: expected_y = -32'sd8;
            6: expected_y = -32'sd238;
            7: expected_y = 32'sd480;
            8: expected_y = 32'sd855;
            9: expected_y = -32'sd35;
            10: expected_y = -32'sd422;
            11: expected_y = 32'sd223;
            12: expected_y = -32'sd260;
            13: expected_y = -32'sd3;
            14: expected_y = 32'sd800;
            15: expected_y = 32'sd393;
            default: expected_y = '0;
          endcase
        end
        24: begin
          case (row)
            0: expected_y = -32'sd303;
            1: expected_y = -32'sd763;
            2: expected_y = 32'sd630;
            3: expected_y = 32'sd1104;
            4: expected_y = -32'sd549;
            5: expected_y = -32'sd298;
            6: expected_y = 32'sd116;
            7: expected_y = 32'sd261;
            8: expected_y = 32'sd513;
            9: expected_y = -32'sd962;
            10: expected_y = 32'sd268;
            11: expected_y = 32'sd741;
            12: expected_y = -32'sd288;
            13: expected_y = 32'sd178;
            14: expected_y = 32'sd767;
            15: expected_y = -32'sd174;
            default: expected_y = '0;
          endcase
        end
        25: begin
          case (row)
            0: expected_y = 32'sd505;
            1: expected_y = 32'sd271;
            2: expected_y = 32'sd915;
            3: expected_y = -32'sd586;
            4: expected_y = 32'sd523;
            5: expected_y = -32'sd707;
            6: expected_y = 32'sd337;
            7: expected_y = 32'sd1222;
            8: expected_y = 32'sd818;
            9: expected_y = -32'sd712;
            10: expected_y = -32'sd751;
            11: expected_y = -32'sd12;
            12: expected_y = 32'sd396;
            13: expected_y = -32'sd434;
            14: expected_y = 32'sd951;
            15: expected_y = 32'sd102;
            default: expected_y = '0;
          endcase
        end
        26: begin
          case (row)
            0: expected_y = -32'sd289;
            1: expected_y = 32'sd87;
            2: expected_y = 32'sd342;
            3: expected_y = 32'sd184;
            4: expected_y = 32'sd66;
            5: expected_y = 32'sd258;
            6: expected_y = -32'sd233;
            7: expected_y = 32'sd62;
            8: expected_y = 32'sd156;
            9: expected_y = 32'sd191;
            10: expected_y = -32'sd421;
            11: expected_y = 32'sd75;
            12: expected_y = -32'sd132;
            13: expected_y = 32'sd144;
            14: expected_y = -32'sd535;
            15: expected_y = -32'sd266;
            default: expected_y = '0;
          endcase
        end
        27: begin
          case (row)
            0: expected_y = 32'sd841;
            1: expected_y = 32'sd35;
            2: expected_y = 32'sd624;
            3: expected_y = -32'sd358;
            4: expected_y = -32'sd186;
            5: expected_y = 32'sd176;
            6: expected_y = -32'sd295;
            7: expected_y = 32'sd56;
            8: expected_y = 32'sd717;
            9: expected_y = -32'sd428;
            10: expected_y = -32'sd420;
            11: expected_y = -32'sd399;
            12: expected_y = 32'sd299;
            13: expected_y = 32'sd246;
            14: expected_y = -32'sd268;
            15: expected_y = -32'sd160;
            default: expected_y = '0;
          endcase
        end
        28: begin
          case (row)
            0: expected_y = 32'sd450;
            1: expected_y = -32'sd292;
            2: expected_y = -32'sd170;
            3: expected_y = -32'sd513;
            4: expected_y = 32'sd149;
            5: expected_y = -32'sd441;
            6: expected_y = 32'sd117;
            7: expected_y = 32'sd47;
            8: expected_y = -32'sd182;
            9: expected_y = 32'sd562;
            10: expected_y = -32'sd948;
            11: expected_y = -32'sd154;
            12: expected_y = 32'sd195;
            13: expected_y = 32'sd629;
            14: expected_y = 32'sd65;
            15: expected_y = -32'sd729;
            default: expected_y = '0;
          endcase
        end
        29: begin
          case (row)
            0: expected_y = 32'sd92;
            1: expected_y = -32'sd1035;
            2: expected_y = 32'sd223;
            3: expected_y = -32'sd772;
            4: expected_y = 32'sd249;
            5: expected_y = -32'sd285;
            6: expected_y = 32'sd32;
            7: expected_y = 32'sd106;
            8: expected_y = -32'sd169;
            9: expected_y = 32'sd636;
            10: expected_y = -32'sd226;
            11: expected_y = -32'sd50;
            12: expected_y = -32'sd414;
            13: expected_y = -32'sd82;
            14: expected_y = -32'sd495;
            15: expected_y = -32'sd407;
            default: expected_y = '0;
          endcase
        end
        30: begin
          case (row)
            0: expected_y = 32'sd497;
            1: expected_y = 32'sd96;
            2: expected_y = 32'sd53;
            3: expected_y = -32'sd125;
            4: expected_y = 32'sd404;
            5: expected_y = -32'sd373;
            6: expected_y = -32'sd377;
            7: expected_y = 32'sd177;
            8: expected_y = -32'sd103;
            9: expected_y = -32'sd807;
            10: expected_y = -32'sd655;
            11: expected_y = 32'sd893;
            12: expected_y = 32'sd14;
            13: expected_y = -32'sd815;
            14: expected_y = 32'sd911;
            15: expected_y = -32'sd311;
            default: expected_y = '0;
          endcase
        end
        31: begin
          case (row)
            0: expected_y = 32'sd810;
            1: expected_y = 32'sd85;
            2: expected_y = 32'sd401;
            3: expected_y = -32'sd472;
            4: expected_y = 32'sd772;
            5: expected_y = -32'sd590;
            6: expected_y = -32'sd196;
            7: expected_y = -32'sd39;
            8: expected_y = 32'sd144;
            9: expected_y = 32'sd494;
            10: expected_y = -32'sd592;
            11: expected_y = -32'sd107;
            12: expected_y = 32'sd726;
            13: expected_y = -32'sd438;
            14: expected_y = -32'sd254;
            15: expected_y = 32'sd97;
            default: expected_y = '0;
          endcase
        end
        32: begin
          case (row)
            0: expected_y = 32'sd269;
            1: expected_y = -32'sd150;
            2: expected_y = 32'sd81;
            3: expected_y = -32'sd776;
            4: expected_y = 32'sd560;
            5: expected_y = -32'sd484;
            6: expected_y = 32'sd241;
            7: expected_y = 32'sd231;
            8: expected_y = -32'sd61;
            9: expected_y = -32'sd541;
            10: expected_y = -32'sd85;
            11: expected_y = 32'sd388;
            12: expected_y = 32'sd118;
            13: expected_y = 32'sd405;
            14: expected_y = -32'sd474;
            15: expected_y = -32'sd249;
            default: expected_y = '0;
          endcase
        end
        33: begin
          case (row)
            0: expected_y = -32'sd658;
            1: expected_y = 32'sd24;
            2: expected_y = -32'sd69;
            3: expected_y = 32'sd155;
            4: expected_y = 32'sd114;
            5: expected_y = 32'sd29;
            6: expected_y = 32'sd279;
            7: expected_y = -32'sd529;
            8: expected_y = -32'sd75;
            9: expected_y = -32'sd507;
            10: expected_y = -32'sd168;
            11: expected_y = -32'sd269;
            12: expected_y = -32'sd806;
            13: expected_y = 32'sd229;
            14: expected_y = -32'sd118;
            15: expected_y = 32'sd416;
            default: expected_y = '0;
          endcase
        end
        34: begin
          case (row)
            0: expected_y = 32'sd371;
            1: expected_y = 32'sd289;
            2: expected_y = 32'sd594;
            3: expected_y = 32'sd272;
            4: expected_y = -32'sd221;
            5: expected_y = -32'sd527;
            6: expected_y = 32'sd214;
            7: expected_y = -32'sd354;
            8: expected_y = 32'sd783;
            9: expected_y = -32'sd362;
            10: expected_y = -32'sd330;
            11: expected_y = 32'sd218;
            12: expected_y = -32'sd493;
            13: expected_y = -32'sd200;
            14: expected_y = 32'sd345;
            15: expected_y = 32'sd621;
            default: expected_y = '0;
          endcase
        end
        35: begin
          case (row)
            0: expected_y = 32'sd440;
            1: expected_y = 32'sd699;
            2: expected_y = 32'sd224;
            3: expected_y = -32'sd689;
            4: expected_y = 32'sd394;
            5: expected_y = -32'sd444;
            6: expected_y = -32'sd144;
            7: expected_y = -32'sd503;
            8: expected_y = -32'sd188;
            9: expected_y = 32'sd660;
            10: expected_y = 32'sd785;
            11: expected_y = -32'sd298;
            12: expected_y = 32'sd355;
            13: expected_y = 32'sd298;
            14: expected_y = -32'sd679;
            15: expected_y = -32'sd845;
            default: expected_y = '0;
          endcase
        end
        36: begin
          case (row)
            0: expected_y = -32'sd287;
            1: expected_y = -32'sd94;
            2: expected_y = 32'sd61;
            3: expected_y = -32'sd29;
            4: expected_y = 32'sd508;
            5: expected_y = -32'sd32;
            6: expected_y = -32'sd216;
            7: expected_y = -32'sd253;
            8: expected_y = -32'sd207;
            9: expected_y = -32'sd411;
            10: expected_y = -32'sd555;
            11: expected_y = 32'sd333;
            12: expected_y = -32'sd608;
            13: expected_y = -32'sd713;
            14: expected_y = 32'sd845;
            15: expected_y = -32'sd586;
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
    set_x(4, 94);
    set_x(5, 0);
    set_x(6, 73);
    set_x(7, 0);
    set_x(8, 0);
    set_x(9, 0);
    set_x(10, 0);
    set_x(11, 0);
    set_x(12, -72);
    set_x(13, 0);
    set_x(14, 0);
    set_x(15, -35);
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
    set_x(0, 63);
    set_x(1, 44);
    set_x(2, -35);
    set_x(3, 11);
    set_x(4, -106);
    set_x(5, -8);
    set_x(6, -14);
    set_x(7, 76);
    set_x(8, -6);
    set_x(9, 34);
    set_x(10, -84);
    set_x(11, 14);
    set_x(12, -64);
    set_x(13, -73);
    set_x(14, 87);
    set_x(15, 34);
    set_x(16, -63);
    set_x(17, 0);
    set_x(18, -90);
    set_x(19, 69);
    set_x(20, 70);
    set_x(21, -124);
    set_x(22, 0);
    set_x(23, -89);
    set_x(24, 109);
    set_x(25, 79);
    set_x(26, 23);
    set_x(27, -112);
    set_x(28, 114);
    set_x(29, 19);
    set_x(30, 109);
    set_x(31, 43);
    set_x(32, -51);
    set_x(33, 72);
    set_x(34, 73);
    set_x(35, 110);
    set_x(36, 95);
    set_x(37, 87);
    set_x(38, 63);
    set_x(39, 80);
    set_x(40, -23);
    set_x(41, -48);
    set_x(42, 91);
    set_x(43, -76);
    set_x(44, 19);
    set_x(45, -97);
    set_x(46, -124);
    set_x(47, 32);
    set_x(48, 59);
    set_x(49, -48);
    set_x(50, -5);
    set_x(51, 40);
    set_x(52, -54);
    set_x(53, 63);
    set_x(54, -84);
    set_x(55, 80);
    set_x(56, -82);
    set_x(57, -79);
    set_x(58, 48);
    set_x(59, 110);
    set_x(60, -34);
    set_x(61, -67);
    set_x(62, -104);
    set_x(63, -81);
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
    set_x(0, -34);
    set_x(1, 60);
    set_x(2, -44);
    set_x(3, -115);
    set_x(4, 14);
    set_x(5, 27);
    set_x(6, -94);
    set_x(7, -51);
    set_x(8, -64);
    set_x(9, -30);
    set_x(10, 0);
    set_x(11, 103);
    set_x(12, -78);
    set_x(13, 6);
    set_x(14, -92);
    set_x(15, 14);
    set_x(16, -29);
    set_x(17, 74);
    set_x(18, -80);
    set_x(19, 88);
    set_x(20, 14);
    set_x(21, 120);
    set_x(22, 38);
    set_x(23, 3);
    set_x(24, 42);
    set_x(25, 114);
    set_x(26, -54);
    set_x(27, -5);
    set_x(28, 98);
    set_x(29, 100);
    set_x(30, 37);
    set_x(31, -58);
    set_x(32, -80);
    set_x(33, -40);
    set_x(34, -5);
    set_x(35, 39);
    set_x(36, -64);
    set_x(37, 11);
    set_x(38, 43);
    set_x(39, 112);
    set_x(40, 117);
    set_x(41, 54);
    set_x(42, 96);
    set_x(43, 37);
    set_x(44, -27);
    set_x(45, -33);
    set_x(46, -14);
    set_x(47, -81);
    set_x(48, -80);
    set_x(49, -28);
    set_x(50, -45);
    set_x(51, -112);
    set_x(52, 69);
    set_x(53, 65);
    set_x(54, 14);
    set_x(55, -83);
    set_x(56, -9);
    set_x(57, 15);
    set_x(58, 10);
    set_x(59, 83);
    set_x(60, 67);
    set_x(61, 55);
    set_x(62, -19);
    set_x(63, 28);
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
    set_x(0, -40);
    set_x(1, -65);
    set_x(2, -59);
    set_x(3, -39);
    set_x(4, 123);
    set_x(5, 1);
    set_x(6, -9);
    set_x(7, -81);
    set_x(8, 69);
    set_x(9, 0);
    set_x(10, 52);
    set_x(11, -99);
    set_x(12, -93);
    set_x(13, -91);
    set_x(14, -96);
    set_x(15, -40);
    set_x(16, -14);
    set_x(17, 96);
    set_x(18, 28);
    set_x(19, 63);
    set_x(20, 103);
    set_x(21, -42);
    set_x(22, -71);
    set_x(23, 114);
    set_x(24, 24);
    set_x(25, 58);
    set_x(26, -32);
    set_x(27, -6);
    set_x(28, -83);
    set_x(29, -113);
    set_x(30, -96);
    set_x(31, -34);
    set_x(32, -42);
    set_x(33, 39);
    set_x(34, 119);
    set_x(35, 34);
    set_x(36, -120);
    set_x(37, -98);
    set_x(38, -103);
    set_x(39, 88);
    set_x(40, 91);
    set_x(41, -23);
    set_x(42, 69);
    set_x(43, -58);
    set_x(44, -78);
    set_x(45, 7);
    set_x(46, -128);
    set_x(47, -32);
    set_x(48, -127);
    set_x(49, -47);
    set_x(50, 125);
    set_x(51, -65);
    set_x(52, -89);
    set_x(53, -53);
    set_x(54, -113);
    set_x(55, 94);
    set_x(56, 66);
    set_x(57, 97);
    set_x(58, 25);
    set_x(59, 71);
    set_x(60, -100);
    set_x(61, 85);
    set_x(62, -36);
    set_x(63, 9);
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
    set_x(0, 41);
    set_x(1, -92);
    set_x(2, 35);
    set_x(3, -115);
    set_x(4, 110);
    set_x(5, 15);
    set_x(6, 69);
    set_x(7, -55);
    set_x(8, 6);
    set_x(9, 32);
    set_x(10, -38);
    set_x(11, -3);
    set_x(12, 62);
    set_x(13, -98);
    set_x(14, -126);
    set_x(15, -90);
    set_x(16, 58);
    set_x(17, -95);
    set_x(18, 14);
    set_x(19, 106);
    set_x(20, 31);
    set_x(21, 33);
    set_x(22, 74);
    set_x(23, 17);
    set_x(24, -103);
    set_x(25, -115);
    set_x(26, 77);
    set_x(27, -35);
    set_x(28, 33);
    set_x(29, 36);
    set_x(30, 15);
    set_x(31, -74);
    set_x(32, -126);
    set_x(33, 63);
    set_x(34, -114);
    set_x(35, -79);
    set_x(36, 114);
    set_x(37, -50);
    set_x(38, -111);
    set_x(39, 17);
    set_x(40, -84);
    set_x(41, 26);
    set_x(42, -88);
    set_x(43, 113);
    set_x(44, -82);
    set_x(45, 67);
    set_x(46, 100);
    set_x(47, 97);
    set_x(48, 34);
    set_x(49, -33);
    set_x(50, 41);
    set_x(51, 71);
    set_x(52, -76);
    set_x(53, 124);
    set_x(54, -46);
    set_x(55, 89);
    set_x(56, -49);
    set_x(57, 41);
    set_x(58, -38);
    set_x(59, 82);
    set_x(60, 56);
    set_x(61, 69);
    set_x(62, -71);
    set_x(63, -87);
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
    set_x(0, -40);
    set_x(1, -37);
    set_x(2, -33);
    set_x(3, -19);
    set_x(4, 13);
    set_x(5, 93);
    set_x(6, 15);
    set_x(7, 46);
    set_x(8, 71);
    set_x(9, 34);
    set_x(10, 40);
    set_x(11, -73);
    set_x(12, 120);
    set_x(13, 10);
    set_x(14, 65);
    set_x(15, -56);
    set_x(16, 125);
    set_x(17, 21);
    set_x(18, -40);
    set_x(19, -92);
    set_x(20, 76);
    set_x(21, 101);
    set_x(22, -37);
    set_x(23, -3);
    set_x(24, -81);
    set_x(25, -37);
    set_x(26, 9);
    set_x(27, -101);
    set_x(28, -72);
    set_x(29, 47);
    set_x(30, -128);
    set_x(31, -102);
    set_x(32, -91);
    set_x(33, 32);
    set_x(34, -68);
    set_x(35, -87);
    set_x(36, -62);
    set_x(37, 21);
    set_x(38, 18);
    set_x(39, -118);
    set_x(40, -64);
    set_x(41, 95);
    set_x(42, -62);
    set_x(43, 27);
    set_x(44, 55);
    set_x(45, -66);
    set_x(46, 90);
    set_x(47, 60);
    set_x(48, -1);
    set_x(49, 110);
    set_x(50, -3);
    set_x(51, -32);
    set_x(52, -86);
    set_x(53, -61);
    set_x(54, -79);
    set_x(55, -12);
    set_x(56, 123);
    set_x(57, -28);
    set_x(58, -37);
    set_x(59, 99);
    set_x(60, -12);
    set_x(61, 9);
    set_x(62, -114);
    set_x(63, -59);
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
    set_x(0, -44);
    set_x(1, -94);
    set_x(2, -87);
    set_x(3, 36);
    set_x(4, -37);
    set_x(5, -125);
    set_x(6, 46);
    set_x(7, -69);
    set_x(8, -21);
    set_x(9, -23);
    set_x(10, -36);
    set_x(11, 43);
    set_x(12, 119);
    set_x(13, -77);
    set_x(14, 96);
    set_x(15, 110);
    set_x(16, -11);
    set_x(17, 35);
    set_x(18, -44);
    set_x(19, -8);
    set_x(20, 9);
    set_x(21, -14);
    set_x(22, -2);
    set_x(23, -66);
    set_x(24, -78);
    set_x(25, 79);
    set_x(26, -104);
    set_x(27, 45);
    set_x(28, 29);
    set_x(29, -102);
    set_x(30, -105);
    set_x(31, 66);
    set_x(32, -2);
    set_x(33, 101);
    set_x(34, -52);
    set_x(35, 62);
    set_x(36, 127);
    set_x(37, -123);
    set_x(38, 79);
    set_x(39, 124);
    set_x(40, 97);
    set_x(41, 93);
    set_x(42, 64);
    set_x(43, 57);
    set_x(44, 46);
    set_x(45, -53);
    set_x(46, 94);
    set_x(47, 88);
    set_x(48, -1);
    set_x(49, -118);
    set_x(50, 97);
    set_x(51, 31);
    set_x(52, 34);
    set_x(53, 91);
    set_x(54, -54);
    set_x(55, 108);
    set_x(56, 63);
    set_x(57, -121);
    set_x(58, 80);
    set_x(59, 125);
    set_x(60, -8);
    set_x(61, 84);
    set_x(62, -99);
    set_x(63, 54);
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
    set_x(0, -22);
    set_x(1, -3);
    set_x(2, 108);
    set_x(3, 70);
    set_x(4, 34);
    set_x(5, 58);
    set_x(6, 58);
    set_x(7, -73);
    set_x(8, -63);
    set_x(9, -25);
    set_x(10, -45);
    set_x(11, 28);
    set_x(12, 88);
    set_x(13, -110);
    set_x(14, -17);
    set_x(15, 109);
    set_x(16, 21);
    set_x(17, -27);
    set_x(18, 11);
    set_x(19, -35);
    set_x(20, 53);
    set_x(21, -1);
    set_x(22, -42);
    set_x(23, -19);
    set_x(24, 2);
    set_x(25, -11);
    set_x(26, 90);
    set_x(27, -56);
    set_x(28, -16);
    set_x(29, -53);
    set_x(30, 95);
    set_x(31, -119);
    set_x(32, -117);
    set_x(33, 43);
    set_x(34, -69);
    set_x(35, -59);
    set_x(36, -46);
    set_x(37, 37);
    set_x(38, 121);
    set_x(39, -83);
    set_x(40, 68);
    set_x(41, 16);
    set_x(42, -98);
    set_x(43, 117);
    set_x(44, 64);
    set_x(45, -46);
    set_x(46, 110);
    set_x(47, 19);
    set_x(48, 69);
    set_x(49, 122);
    set_x(50, 62);
    set_x(51, -1);
    set_x(52, 59);
    set_x(53, -39);
    set_x(54, 122);
    set_x(55, -14);
    set_x(56, -46);
    set_x(57, -58);
    set_x(58, 45);
    set_x(59, -82);
    set_x(60, -8);
    set_x(61, 82);
    set_x(62, 13);
    set_x(63, -100);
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
    set_x(0, 75);
    set_x(1, 112);
    set_x(2, -60);
    set_x(3, 123);
    set_x(4, -104);
    set_x(5, -78);
    set_x(6, -12);
    set_x(7, -102);
    set_x(8, 56);
    set_x(9, 124);
    set_x(10, -52);
    set_x(11, 106);
    set_x(12, -12);
    set_x(13, 125);
    set_x(14, 55);
    set_x(15, 108);
    set_x(16, 77);
    set_x(17, -124);
    set_x(18, -75);
    set_x(19, 54);
    set_x(20, -64);
    set_x(21, -124);
    set_x(22, 82);
    set_x(23, 99);
    set_x(24, 104);
    set_x(25, -82);
    set_x(26, -3);
    set_x(27, -39);
    set_x(28, 113);
    set_x(29, -94);
    set_x(30, 76);
    set_x(31, 54);
    set_x(32, 23);
    set_x(33, 7);
    set_x(34, 95);
    set_x(35, 64);
    set_x(36, -6);
    set_x(37, -95);
    set_x(38, 0);
    set_x(39, 115);
    set_x(40, -124);
    set_x(41, -117);
    set_x(42, -16);
    set_x(43, -23);
    set_x(44, -106);
    set_x(45, -8);
    set_x(46, -25);
    set_x(47, -108);
    set_x(48, -112);
    set_x(49, -118);
    set_x(50, 76);
    set_x(51, -94);
    set_x(52, -123);
    set_x(53, 24);
    set_x(54, 36);
    set_x(55, -127);
    set_x(56, -97);
    set_x(57, 9);
    set_x(58, -40);
    set_x(59, -14);
    set_x(60, 84);
    set_x(61, 114);
    set_x(62, -42);
    set_x(63, 64);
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
    set_x(0, -13);
    set_x(1, -124);
    set_x(2, 57);
    set_x(3, 44);
    set_x(4, -111);
    set_x(5, 95);
    set_x(6, 36);
    set_x(7, 47);
    set_x(8, 63);
    set_x(9, 34);
    set_x(10, 56);
    set_x(11, -27);
    set_x(12, 26);
    set_x(13, 38);
    set_x(14, -83);
    set_x(15, -71);
    set_x(16, -65);
    set_x(17, -31);
    set_x(18, -44);
    set_x(19, 102);
    set_x(20, 104);
    set_x(21, -34);
    set_x(22, 100);
    set_x(23, -119);
    set_x(24, -109);
    set_x(25, -49);
    set_x(26, -48);
    set_x(27, 104);
    set_x(28, 99);
    set_x(29, 52);
    set_x(30, 43);
    set_x(31, 78);
    set_x(32, 105);
    set_x(33, 49);
    set_x(34, 100);
    set_x(35, 93);
    set_x(36, 95);
    set_x(37, 88);
    set_x(38, -82);
    set_x(39, 125);
    set_x(40, -24);
    set_x(41, 78);
    set_x(42, -79);
    set_x(43, -60);
    set_x(44, 1);
    set_x(45, 120);
    set_x(46, 6);
    set_x(47, -122);
    set_x(48, 52);
    set_x(49, -31);
    set_x(50, 18);
    set_x(51, 104);
    set_x(52, 117);
    set_x(53, -35);
    set_x(54, 78);
    set_x(55, -13);
    set_x(56, 42);
    set_x(57, 88);
    set_x(58, -10);
    set_x(59, -98);
    set_x(60, 51);
    set_x(61, 107);
    set_x(62, -113);
    set_x(63, -6);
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
    set_x(0, 124);
    set_x(1, 107);
    set_x(2, -25);
    set_x(3, -71);
    set_x(4, 34);
    set_x(5, -10);
    set_x(6, 59);
    set_x(7, -112);
    set_x(8, -52);
    set_x(9, -121);
    set_x(10, 67);
    set_x(11, 15);
    set_x(12, -12);
    set_x(13, -65);
    set_x(14, 0);
    set_x(15, 45);
    set_x(16, -68);
    set_x(17, 61);
    set_x(18, -84);
    set_x(19, 59);
    set_x(20, 80);
    set_x(21, -32);
    set_x(22, 79);
    set_x(23, -9);
    set_x(24, 27);
    set_x(25, -49);
    set_x(26, 3);
    set_x(27, -6);
    set_x(28, 115);
    set_x(29, 121);
    set_x(30, 43);
    set_x(31, 4);
    set_x(32, -31);
    set_x(33, -61);
    set_x(34, -52);
    set_x(35, 7);
    set_x(36, -70);
    set_x(37, -43);
    set_x(38, -116);
    set_x(39, 1);
    set_x(40, 48);
    set_x(41, 46);
    set_x(42, 92);
    set_x(43, 70);
    set_x(44, -74);
    set_x(45, 65);
    set_x(46, 89);
    set_x(47, -84);
    set_x(48, 26);
    set_x(49, -10);
    set_x(50, 109);
    set_x(51, -114);
    set_x(52, 74);
    set_x(53, 53);
    set_x(54, -32);
    set_x(55, -7);
    set_x(56, -25);
    set_x(57, -28);
    set_x(58, 66);
    set_x(59, -36);
    set_x(60, -47);
    set_x(61, -25);
    set_x(62, -79);
    set_x(63, 64);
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
    set_x(1, -128);
    set_x(2, -48);
    set_x(3, -28);
    set_x(4, -123);
    set_x(5, -88);
    set_x(6, -22);
    set_x(7, 96);
    set_x(8, -78);
    set_x(9, 114);
    set_x(10, -6);
    set_x(11, -61);
    set_x(12, 38);
    set_x(13, -81);
    set_x(14, -58);
    set_x(15, -50);
    set_x(16, -75);
    set_x(17, -78);
    set_x(18, -34);
    set_x(19, 98);
    set_x(20, -102);
    set_x(21, 112);
    set_x(22, 105);
    set_x(23, -13);
    set_x(24, -51);
    set_x(25, -44);
    set_x(26, -107);
    set_x(27, -57);
    set_x(28, 37);
    set_x(29, 27);
    set_x(30, -44);
    set_x(31, 21);
    set_x(32, 77);
    set_x(33, 32);
    set_x(34, -85);
    set_x(35, -117);
    set_x(36, -84);
    set_x(37, 31);
    set_x(38, 13);
    set_x(39, 15);
    set_x(40, 49);
    set_x(41, 74);
    set_x(42, 14);
    set_x(43, -10);
    set_x(44, 119);
    set_x(45, 70);
    set_x(46, 102);
    set_x(47, -33);
    set_x(48, 103);
    set_x(49, 25);
    set_x(50, -15);
    set_x(51, 111);
    set_x(52, 63);
    set_x(53, -102);
    set_x(54, 57);
    set_x(55, -125);
    set_x(56, -49);
    set_x(57, 42);
    set_x(58, -63);
    set_x(59, 37);
    set_x(60, 58);
    set_x(61, -85);
    set_x(62, 86);
    set_x(63, -38);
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
    set_x(0, -55);
    set_x(1, 112);
    set_x(2, 6);
    set_x(3, -87);
    set_x(4, 74);
    set_x(5, 47);
    set_x(6, -69);
    set_x(7, -49);
    set_x(8, -27);
    set_x(9, 10);
    set_x(10, 3);
    set_x(11, -72);
    set_x(12, -82);
    set_x(13, 81);
    set_x(14, -31);
    set_x(15, 27);
    set_x(16, 41);
    set_x(17, 82);
    set_x(18, -36);
    set_x(19, 36);
    set_x(20, -50);
    set_x(21, -80);
    set_x(22, 27);
    set_x(23, 124);
    set_x(24, 35);
    set_x(25, -122);
    set_x(26, -72);
    set_x(27, 68);
    set_x(28, 42);
    set_x(29, -27);
    set_x(30, -128);
    set_x(31, 30);
    set_x(32, -9);
    set_x(33, -63);
    set_x(34, 73);
    set_x(35, 112);
    set_x(36, -124);
    set_x(37, 27);
    set_x(38, 57);
    set_x(39, 5);
    set_x(40, 79);
    set_x(41, 17);
    set_x(42, -104);
    set_x(43, 41);
    set_x(44, -104);
    set_x(45, 96);
    set_x(46, 82);
    set_x(47, 38);
    set_x(48, -116);
    set_x(49, 110);
    set_x(50, 1);
    set_x(51, 30);
    set_x(52, -1);
    set_x(53, -49);
    set_x(54, -33);
    set_x(55, 102);
    set_x(56, 94);
    set_x(57, -4);
    set_x(58, -75);
    set_x(59, 78);
    set_x(60, 45);
    set_x(61, 50);
    set_x(62, 110);
    set_x(63, -90);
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
    set_x(0, -114);
    set_x(1, 34);
    set_x(2, -89);
    set_x(3, 50);
    set_x(4, -26);
    set_x(5, 69);
    set_x(6, 38);
    set_x(7, -31);
    set_x(8, 77);
    set_x(9, -12);
    set_x(10, 28);
    set_x(11, -114);
    set_x(12, 82);
    set_x(13, -74);
    set_x(14, 112);
    set_x(15, -100);
    set_x(16, 84);
    set_x(17, -31);
    set_x(18, 110);
    set_x(19, 92);
    set_x(20, 29);
    set_x(21, 56);
    set_x(22, 11);
    set_x(23, 41);
    set_x(24, 36);
    set_x(25, 104);
    set_x(26, -13);
    set_x(27, -30);
    set_x(28, 55);
    set_x(29, 93);
    set_x(30, 48);
    set_x(31, 30);
    set_x(32, 98);
    set_x(33, -88);
    set_x(34, 108);
    set_x(35, 8);
    set_x(36, -40);
    set_x(37, -6);
    set_x(38, -98);
    set_x(39, -14);
    set_x(40, -23);
    set_x(41, 41);
    set_x(42, -66);
    set_x(43, 85);
    set_x(44, 10);
    set_x(45, -110);
    set_x(46, -83);
    set_x(47, 118);
    set_x(48, -6);
    set_x(49, -70);
    set_x(50, -22);
    set_x(51, 109);
    set_x(52, -88);
    set_x(53, -68);
    set_x(54, 24);
    set_x(55, -64);
    set_x(56, 112);
    set_x(57, 18);
    set_x(58, 79);
    set_x(59, -20);
    set_x(60, 100);
    set_x(61, -80);
    set_x(62, 98);
    set_x(63, -76);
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
    set_x(0, -77);
    set_x(1, 69);
    set_x(2, 86);
    set_x(3, -75);
    set_x(4, 85);
    set_x(5, -5);
    set_x(6, -95);
    set_x(7, 72);
    set_x(8, 70);
    set_x(9, 44);
    set_x(10, 36);
    set_x(11, 126);
    set_x(12, 3);
    set_x(13, -127);
    set_x(14, 4);
    set_x(15, 64);
    set_x(16, 35);
    set_x(17, 40);
    set_x(18, -63);
    set_x(19, 49);
    set_x(20, -99);
    set_x(21, -18);
    set_x(22, 64);
    set_x(23, -39);
    set_x(24, 34);
    set_x(25, 3);
    set_x(26, 92);
    set_x(27, 49);
    set_x(28, -25);
    set_x(29, -74);
    set_x(30, 81);
    set_x(31, -58);
    set_x(32, 83);
    set_x(33, 30);
    set_x(34, -96);
    set_x(35, 33);
    set_x(36, 114);
    set_x(37, 47);
    set_x(38, -78);
    set_x(39, 39);
    set_x(40, -35);
    set_x(41, -8);
    set_x(42, -48);
    set_x(43, -108);
    set_x(44, 7);
    set_x(45, -64);
    set_x(46, -115);
    set_x(47, -4);
    set_x(48, 62);
    set_x(49, -16);
    set_x(50, 76);
    set_x(51, -36);
    set_x(52, 16);
    set_x(53, 85);
    set_x(54, -69);
    set_x(55, 1);
    set_x(56, 113);
    set_x(57, -27);
    set_x(58, -73);
    set_x(59, 72);
    set_x(60, -45);
    set_x(61, 19);
    set_x(62, -30);
    set_x(63, 118);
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
    set_x(0, 77);
    set_x(1, 120);
    set_x(2, -90);
    set_x(3, 82);
    set_x(4, 52);
    set_x(5, -4);
    set_x(6, 76);
    set_x(7, 42);
    set_x(8, 63);
    set_x(9, -118);
    set_x(10, -87);
    set_x(11, -64);
    set_x(12, -85);
    set_x(13, 69);
    set_x(14, 34);
    set_x(15, 59);
    set_x(16, 103);
    set_x(17, 23);
    set_x(18, -111);
    set_x(19, -87);
    set_x(20, -112);
    set_x(21, 15);
    set_x(22, -35);
    set_x(23, 113);
    set_x(24, 38);
    set_x(25, -53);
    set_x(26, -119);
    set_x(27, -98);
    set_x(28, -124);
    set_x(29, -73);
    set_x(30, 93);
    set_x(31, -120);
    set_x(32, 72);
    set_x(33, -116);
    set_x(34, -112);
    set_x(35, -117);
    set_x(36, 62);
    set_x(37, -53);
    set_x(38, -77);
    set_x(39, -56);
    set_x(40, -12);
    set_x(41, 125);
    set_x(42, 64);
    set_x(43, -63);
    set_x(44, 63);
    set_x(45, -82);
    set_x(46, -75);
    set_x(47, 39);
    set_x(48, 103);
    set_x(49, 56);
    set_x(50, -13);
    set_x(51, -113);
    set_x(52, 89);
    set_x(53, -3);
    set_x(54, 23);
    set_x(55, 81);
    set_x(56, -74);
    set_x(57, 11);
    set_x(58, 106);
    set_x(59, -74);
    set_x(60, 106);
    set_x(61, -87);
    set_x(62, 92);
    set_x(63, -110);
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
    set_x(0, -100);
    set_x(1, -87);
    set_x(2, 75);
    set_x(3, -13);
    set_x(4, 22);
    set_x(5, 47);
    set_x(6, -67);
    set_x(7, 55);
    set_x(8, -37);
    set_x(9, -80);
    set_x(10, -42);
    set_x(11, -92);
    set_x(12, 113);
    set_x(13, -19);
    set_x(14, -67);
    set_x(15, -95);
    set_x(16, -104);
    set_x(17, -25);
    set_x(18, 15);
    set_x(19, 45);
    set_x(20, 44);
    set_x(21, 10);
    set_x(22, -50);
    set_x(23, 81);
    set_x(24, -116);
    set_x(25, -35);
    set_x(26, 121);
    set_x(27, -119);
    set_x(28, 1);
    set_x(29, 62);
    set_x(30, -12);
    set_x(31, -115);
    set_x(32, -48);
    set_x(33, -45);
    set_x(34, 52);
    set_x(35, -10);
    set_x(36, 29);
    set_x(37, 9);
    set_x(38, -72);
    set_x(39, -122);
    set_x(40, 100);
    set_x(41, 39);
    set_x(42, 43);
    set_x(43, 92);
    set_x(44, 103);
    set_x(45, 78);
    set_x(46, 15);
    set_x(47, -51);
    set_x(48, -75);
    set_x(49, 40);
    set_x(50, 21);
    set_x(51, -20);
    set_x(52, -70);
    set_x(53, -54);
    set_x(54, -100);
    set_x(55, 17);
    set_x(56, -109);
    set_x(57, 71);
    set_x(58, -7);
    set_x(59, -10);
    set_x(60, 111);
    set_x(61, -93);
    set_x(62, 107);
    set_x(63, -99);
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
    set_x(0, -55);
    set_x(1, 55);
    set_x(2, 21);
    set_x(3, 125);
    set_x(4, 70);
    set_x(5, -86);
    set_x(6, -51);
    set_x(7, -11);
    set_x(8, 117);
    set_x(9, 20);
    set_x(10, 12);
    set_x(11, -101);
    set_x(12, -38);
    set_x(13, -125);
    set_x(14, -50);
    set_x(15, 17);
    set_x(16, 95);
    set_x(17, -124);
    set_x(18, 84);
    set_x(19, -112);
    set_x(20, 40);
    set_x(21, 44);
    set_x(22, 121);
    set_x(23, 94);
    set_x(24, -73);
    set_x(25, 60);
    set_x(26, 54);
    set_x(27, -7);
    set_x(28, -79);
    set_x(29, 53);
    set_x(30, -101);
    set_x(31, 105);
    set_x(32, 47);
    set_x(33, 41);
    set_x(34, -43);
    set_x(35, -64);
    set_x(36, -88);
    set_x(37, -4);
    set_x(38, -72);
    set_x(39, -118);
    set_x(40, 23);
    set_x(41, 96);
    set_x(42, -126);
    set_x(43, 50);
    set_x(44, 123);
    set_x(45, 80);
    set_x(46, 2);
    set_x(47, -84);
    set_x(48, 23);
    set_x(49, 114);
    set_x(50, -125);
    set_x(51, -54);
    set_x(52, 53);
    set_x(53, -107);
    set_x(54, 73);
    set_x(55, -56);
    set_x(56, -127);
    set_x(57, -55);
    set_x(58, -85);
    set_x(59, -62);
    set_x(60, 115);
    set_x(61, 69);
    set_x(62, -66);
    set_x(63, 69);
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
    set_x(0, -104);
    set_x(1, -127);
    set_x(2, -39);
    set_x(3, 95);
    set_x(4, 57);
    set_x(5, 26);
    set_x(6, -125);
    set_x(7, 36);
    set_x(8, 17);
    set_x(9, -120);
    set_x(10, 65);
    set_x(11, 50);
    set_x(12, -5);
    set_x(13, 34);
    set_x(14, 3);
    set_x(15, -124);
    set_x(16, 8);
    set_x(17, 94);
    set_x(18, 60);
    set_x(19, -59);
    set_x(20, 103);
    set_x(21, -19);
    set_x(22, -104);
    set_x(23, 88);
    set_x(24, -55);
    set_x(25, -40);
    set_x(26, 18);
    set_x(27, 111);
    set_x(28, -31);
    set_x(29, 86);
    set_x(30, 83);
    set_x(31, -38);
    set_x(32, 60);
    set_x(33, -4);
    set_x(34, -4);
    set_x(35, 86);
    set_x(36, 15);
    set_x(37, 50);
    set_x(38, 64);
    set_x(39, 6);
    set_x(40, -119);
    set_x(41, 56);
    set_x(42, -76);
    set_x(43, 67);
    set_x(44, -78);
    set_x(45, 37);
    set_x(46, 11);
    set_x(47, -62);
    set_x(48, 32);
    set_x(49, -2);
    set_x(50, 70);
    set_x(51, 24);
    set_x(52, 63);
    set_x(53, -67);
    set_x(54, 46);
    set_x(55, -15);
    set_x(56, 67);
    set_x(57, 82);
    set_x(58, -55);
    set_x(59, -59);
    set_x(60, -94);
    set_x(61, -94);
    set_x(62, 66);
    set_x(63, 58);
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
    set_x(0, 14);
    set_x(1, 24);
    set_x(2, -33);
    set_x(3, -105);
    set_x(4, -103);
    set_x(5, -119);
    set_x(6, 21);
    set_x(7, 28);
    set_x(8, 41);
    set_x(9, 126);
    set_x(10, -45);
    set_x(11, -113);
    set_x(12, -49);
    set_x(13, 14);
    set_x(14, -25);
    set_x(15, -11);
    set_x(16, 54);
    set_x(17, 72);
    set_x(18, 68);
    set_x(19, -87);
    set_x(20, 19);
    set_x(21, -4);
    set_x(22, -5);
    set_x(23, -40);
    set_x(24, 61);
    set_x(25, 14);
    set_x(26, -41);
    set_x(27, 45);
    set_x(28, -11);
    set_x(29, 1);
    set_x(30, -110);
    set_x(31, -72);
    set_x(32, -100);
    set_x(33, -61);
    set_x(34, 108);
    set_x(35, -86);
    set_x(36, -83);
    set_x(37, -92);
    set_x(38, 95);
    set_x(39, 120);
    set_x(40, 90);
    set_x(41, 24);
    set_x(42, 21);
    set_x(43, 91);
    set_x(44, -45);
    set_x(45, -71);
    set_x(46, 82);
    set_x(47, -44);
    set_x(48, -20);
    set_x(49, -14);
    set_x(50, -63);
    set_x(51, -30);
    set_x(52, 37);
    set_x(53, -77);
    set_x(54, 91);
    set_x(55, -10);
    set_x(56, 25);
    set_x(57, 41);
    set_x(58, 123);
    set_x(59, 105);
    set_x(60, 65);
    set_x(61, 60);
    set_x(62, 125);
    set_x(63, 23);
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
    set_x(0, 103);
    set_x(1, 92);
    set_x(2, -82);
    set_x(3, -30);
    set_x(4, 51);
    set_x(5, 90);
    set_x(6, -104);
    set_x(7, -122);
    set_x(8, 121);
    set_x(9, 83);
    set_x(10, -15);
    set_x(11, -123);
    set_x(12, 38);
    set_x(13, -122);
    set_x(14, -58);
    set_x(15, 48);
    set_x(16, 81);
    set_x(17, -1);
    set_x(18, -6);
    set_x(19, 16);
    set_x(20, -7);
    set_x(21, 25);
    set_x(22, 25);
    set_x(23, -84);
    set_x(24, 107);
    set_x(25, 60);
    set_x(26, -128);
    set_x(27, 84);
    set_x(28, -14);
    set_x(29, 8);
    set_x(30, -121);
    set_x(31, -76);
    set_x(32, 118);
    set_x(33, -56);
    set_x(34, 49);
    set_x(35, -107);
    set_x(36, -121);
    set_x(37, 90);
    set_x(38, 66);
    set_x(39, 24);
    set_x(40, -15);
    set_x(41, -43);
    set_x(42, -122);
    set_x(43, -87);
    set_x(44, 25);
    set_x(45, 84);
    set_x(46, 44);
    set_x(47, 77);
    set_x(48, -29);
    set_x(49, -51);
    set_x(50, 61);
    set_x(51, -95);
    set_x(52, 89);
    set_x(53, -46);
    set_x(54, -54);
    set_x(55, -51);
    set_x(56, -35);
    set_x(57, -10);
    set_x(58, -112);
    set_x(59, -75);
    set_x(60, -81);
    set_x(61, -9);
    set_x(62, 9);
    set_x(63, -35);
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
    set_x(0, 83);
    set_x(1, -110);
    set_x(2, -19);
    set_x(3, 82);
    set_x(4, 66);
    set_x(5, 95);
    set_x(6, 84);
    set_x(7, -112);
    set_x(8, -111);
    set_x(9, 120);
    set_x(10, 51);
    set_x(11, -23);
    set_x(12, 91);
    set_x(13, -104);
    set_x(14, 94);
    set_x(15, 69);
    set_x(16, 98);
    set_x(17, 68);
    set_x(18, 86);
    set_x(19, 96);
    set_x(20, -123);
    set_x(21, 38);
    set_x(22, 1);
    set_x(23, -122);
    set_x(24, -38);
    set_x(25, 81);
    set_x(26, -127);
    set_x(27, 57);
    set_x(28, -112);
    set_x(29, -116);
    set_x(30, -80);
    set_x(31, 38);
    set_x(32, -43);
    set_x(33, -84);
    set_x(34, -85);
    set_x(35, -104);
    set_x(36, -72);
    set_x(37, 68);
    set_x(38, 48);
    set_x(39, -5);
    set_x(40, 22);
    set_x(41, -76);
    set_x(42, -72);
    set_x(43, -54);
    set_x(44, -101);
    set_x(45, -41);
    set_x(46, -9);
    set_x(47, -41);
    set_x(48, -125);
    set_x(49, -20);
    set_x(50, -78);
    set_x(51, 88);
    set_x(52, -31);
    set_x(53, 45);
    set_x(54, -50);
    set_x(55, -12);
    set_x(56, -63);
    set_x(57, -1);
    set_x(58, 56);
    set_x(59, 0);
    set_x(60, 79);
    set_x(61, 39);
    set_x(62, 122);
    set_x(63, -31);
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
    set_x(0, 92);
    set_x(1, -112);
    set_x(2, 23);
    set_x(3, 120);
    set_x(4, 112);
    set_x(5, -54);
    set_x(6, -17);
    set_x(7, 31);
    set_x(8, 80);
    set_x(9, -41);
    set_x(10, -117);
    set_x(11, -118);
    set_x(12, 11);
    set_x(13, 21);
    set_x(14, -45);
    set_x(15, 116);
    set_x(16, -85);
    set_x(17, -55);
    set_x(18, -37);
    set_x(19, 79);
    set_x(20, -3);
    set_x(21, 64);
    set_x(22, 124);
    set_x(23, 32);
    set_x(24, 33);
    set_x(25, -94);
    set_x(26, -31);
    set_x(27, 38);
    set_x(28, 25);
    set_x(29, -1);
    set_x(30, -24);
    set_x(31, 120);
    set_x(32, 88);
    set_x(33, 43);
    set_x(34, -32);
    set_x(35, -113);
    set_x(36, 50);
    set_x(37, -57);
    set_x(38, -23);
    set_x(39, 114);
    set_x(40, -47);
    set_x(41, -1);
    set_x(42, 122);
    set_x(43, -30);
    set_x(44, 44);
    set_x(45, 103);
    set_x(46, -64);
    set_x(47, 87);
    set_x(48, 76);
    set_x(49, 22);
    set_x(50, -61);
    set_x(51, -27);
    set_x(52, -1);
    set_x(53, 67);
    set_x(54, 44);
    set_x(55, 41);
    set_x(56, -116);
    set_x(57, 68);
    set_x(58, 117);
    set_x(59, -96);
    set_x(60, -34);
    set_x(61, -23);
    set_x(62, -48);
    set_x(63, 110);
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
    set_x(0, -47);
    set_x(1, -25);
    set_x(2, 75);
    set_x(3, -18);
    set_x(4, -43);
    set_x(5, -114);
    set_x(6, -66);
    set_x(7, -43);
    set_x(8, 10);
    set_x(9, 4);
    set_x(10, 30);
    set_x(11, -128);
    set_x(12, -45);
    set_x(13, 13);
    set_x(14, 72);
    set_x(15, 11);
    set_x(16, 95);
    set_x(17, 93);
    set_x(18, 14);
    set_x(19, 78);
    set_x(20, 11);
    set_x(21, 68);
    set_x(22, -12);
    set_x(23, -59);
    set_x(24, -10);
    set_x(25, 97);
    set_x(26, 120);
    set_x(27, 80);
    set_x(28, -8);
    set_x(29, 124);
    set_x(30, -69);
    set_x(31, -3);
    set_x(32, 110);
    set_x(33, 82);
    set_x(34, -56);
    set_x(35, -106);
    set_x(36, 85);
    set_x(37, 101);
    set_x(38, 92);
    set_x(39, 41);
    set_x(40, 118);
    set_x(41, -7);
    set_x(42, 11);
    set_x(43, -56);
    set_x(44, -24);
    set_x(45, 78);
    set_x(46, -12);
    set_x(47, -39);
    set_x(48, 4);
    set_x(49, -1);
    set_x(50, 114);
    set_x(51, 115);
    set_x(52, -36);
    set_x(53, -3);
    set_x(54, 57);
    set_x(55, 76);
    set_x(56, 3);
    set_x(57, -33);
    set_x(58, 11);
    set_x(59, -7);
    set_x(60, -75);
    set_x(61, 123);
    set_x(62, -40);
    set_x(63, -25);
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
    set_x(0, 111);
    set_x(1, -54);
    set_x(2, -67);
    set_x(3, 45);
    set_x(4, -71);
    set_x(5, 36);
    set_x(6, 120);
    set_x(7, -83);
    set_x(8, -6);
    set_x(9, 11);
    set_x(10, -15);
    set_x(11, -53);
    set_x(12, 124);
    set_x(13, 125);
    set_x(14, 15);
    set_x(15, -16);
    set_x(16, -49);
    set_x(17, -72);
    set_x(18, 0);
    set_x(19, -89);
    set_x(20, 21);
    set_x(21, 91);
    set_x(22, -3);
    set_x(23, 99);
    set_x(24, -64);
    set_x(25, -72);
    set_x(26, 13);
    set_x(27, -20);
    set_x(28, -80);
    set_x(29, -3);
    set_x(30, 38);
    set_x(31, -80);
    set_x(32, -34);
    set_x(33, 79);
    set_x(34, 121);
    set_x(35, 119);
    set_x(36, 117);
    set_x(37, 13);
    set_x(38, 71);
    set_x(39, -119);
    set_x(40, 127);
    set_x(41, -53);
    set_x(42, -41);
    set_x(43, 45);
    set_x(44, -5);
    set_x(45, -31);
    set_x(46, 106);
    set_x(47, -7);
    set_x(48, 108);
    set_x(49, 55);
    set_x(50, 121);
    set_x(51, 113);
    set_x(52, 113);
    set_x(53, 34);
    set_x(54, -83);
    set_x(55, 58);
    set_x(56, -65);
    set_x(57, 2);
    set_x(58, 85);
    set_x(59, -123);
    set_x(60, -79);
    set_x(61, 16);
    set_x(62, -53);
    set_x(63, 28);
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
    set_x(0, -119);
    set_x(1, -63);
    set_x(2, 110);
    set_x(3, 108);
    set_x(4, 122);
    set_x(5, 14);
    set_x(6, 54);
    set_x(7, -94);
    set_x(8, -106);
    set_x(9, -9);
    set_x(10, -111);
    set_x(11, 29);
    set_x(12, -29);
    set_x(13, 23);
    set_x(14, -106);
    set_x(15, 102);
    set_x(16, 56);
    set_x(17, -108);
    set_x(18, 19);
    set_x(19, -101);
    set_x(20, -64);
    set_x(21, 92);
    set_x(22, 69);
    set_x(23, 1);
    set_x(24, -6);
    set_x(25, -40);
    set_x(26, 14);
    set_x(27, 46);
    set_x(28, -69);
    set_x(29, 121);
    set_x(30, 24);
    set_x(31, 31);
    set_x(32, -83);
    set_x(33, -97);
    set_x(34, 127);
    set_x(35, -25);
    set_x(36, -47);
    set_x(37, -32);
    set_x(38, -97);
    set_x(39, 114);
    set_x(40, 25);
    set_x(41, 28);
    set_x(42, 111);
    set_x(43, -40);
    set_x(44, -62);
    set_x(45, 12);
    set_x(46, -21);
    set_x(47, -76);
    set_x(48, 47);
    set_x(49, -5);
    set_x(50, 80);
    set_x(51, 73);
    set_x(52, 6);
    set_x(53, 72);
    set_x(54, -54);
    set_x(55, -118);
    set_x(56, -78);
    set_x(57, 104);
    set_x(58, -36);
    set_x(59, -35);
    set_x(60, 15);
    set_x(61, 90);
    set_x(62, 101);
    set_x(63, -22);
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
    set_x(0, -47);
    set_x(1, 110);
    set_x(2, 21);
    set_x(3, 81);
    set_x(4, -103);
    set_x(5, 125);
    set_x(6, -100);
    set_x(7, -87);
    set_x(8, -81);
    set_x(9, -35);
    set_x(10, -70);
    set_x(11, 37);
    set_x(12, 5);
    set_x(13, -52);
    set_x(14, 52);
    set_x(15, -51);
    set_x(16, -79);
    set_x(17, 77);
    set_x(18, 85);
    set_x(19, 45);
    set_x(20, -122);
    set_x(21, 124);
    set_x(22, -87);
    set_x(23, 67);
    set_x(24, -34);
    set_x(25, 9);
    set_x(26, -65);
    set_x(27, -87);
    set_x(28, -50);
    set_x(29, -78);
    set_x(30, -61);
    set_x(31, -50);
    set_x(32, 95);
    set_x(33, 34);
    set_x(34, -87);
    set_x(35, -96);
    set_x(36, -117);
    set_x(37, 55);
    set_x(38, 99);
    set_x(39, 37);
    set_x(40, -55);
    set_x(41, -42);
    set_x(42, 92);
    set_x(43, -51);
    set_x(44, -93);
    set_x(45, -101);
    set_x(46, -25);
    set_x(47, -21);
    set_x(48, 98);
    set_x(49, 70);
    set_x(50, -80);
    set_x(51, -11);
    set_x(52, -77);
    set_x(53, -35);
    set_x(54, -28);
    set_x(55, -50);
    set_x(56, -112);
    set_x(57, -117);
    set_x(58, 70);
    set_x(59, 45);
    set_x(60, 7);
    set_x(61, -59);
    set_x(62, 114);
    set_x(63, -109);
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
    set_x(0, 30);
    set_x(1, -59);
    set_x(2, 112);
    set_x(3, 54);
    set_x(4, 17);
    set_x(5, 71);
    set_x(6, 80);
    set_x(7, 100);
    set_x(8, 42);
    set_x(9, 11);
    set_x(10, -100);
    set_x(11, -16);
    set_x(12, 72);
    set_x(13, 106);
    set_x(14, 62);
    set_x(15, 70);
    set_x(16, -22);
    set_x(17, 86);
    set_x(18, 93);
    set_x(19, 112);
    set_x(20, -124);
    set_x(21, -40);
    set_x(22, 71);
    set_x(23, -32);
    set_x(24, -11);
    set_x(25, -80);
    set_x(26, -95);
    set_x(27, 22);
    set_x(28, 10);
    set_x(29, -75);
    set_x(30, -85);
    set_x(31, 86);
    set_x(32, 77);
    set_x(33, 67);
    set_x(34, 58);
    set_x(35, 100);
    set_x(36, 34);
    set_x(37, -47);
    set_x(38, 61);
    set_x(39, 88);
    set_x(40, 71);
    set_x(41, -35);
    set_x(42, 85);
    set_x(43, -90);
    set_x(44, 6);
    set_x(45, -90);
    set_x(46, 62);
    set_x(47, -66);
    set_x(48, -93);
    set_x(49, -34);
    set_x(50, -26);
    set_x(51, 2);
    set_x(52, -3);
    set_x(53, -54);
    set_x(54, 24);
    set_x(55, 66);
    set_x(56, 119);
    set_x(57, 48);
    set_x(58, 48);
    set_x(59, -118);
    set_x(60, -42);
    set_x(61, 95);
    set_x(62, -6);
    set_x(63, -52);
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
    set_x(0, -104);
    set_x(1, -78);
    set_x(2, -81);
    set_x(3, -108);
    set_x(4, 16);
    set_x(5, -62);
    set_x(6, 23);
    set_x(7, 80);
    set_x(8, -69);
    set_x(9, -42);
    set_x(10, 75);
    set_x(11, -63);
    set_x(12, -90);
    set_x(13, -54);
    set_x(14, -35);
    set_x(15, -119);
    set_x(16, 47);
    set_x(17, -119);
    set_x(18, 98);
    set_x(19, 15);
    set_x(20, -128);
    set_x(21, -78);
    set_x(22, 110);
    set_x(23, 126);
    set_x(24, 41);
    set_x(25, -37);
    set_x(26, -101);
    set_x(27, -103);
    set_x(28, -33);
    set_x(29, 116);
    set_x(30, 95);
    set_x(31, -17);
    set_x(32, 78);
    set_x(33, -113);
    set_x(34, -10);
    set_x(35, -31);
    set_x(36, 64);
    set_x(37, -44);
    set_x(38, 121);
    set_x(39, 86);
    set_x(40, 9);
    set_x(41, 13);
    set_x(42, -64);
    set_x(43, -99);
    set_x(44, -28);
    set_x(45, -80);
    set_x(46, 38);
    set_x(47, -18);
    set_x(48, -26);
    set_x(49, -76);
    set_x(50, -29);
    set_x(51, 29);
    set_x(52, 8);
    set_x(53, -2);
    set_x(54, 122);
    set_x(55, 127);
    set_x(56, 89);
    set_x(57, -122);
    set_x(58, 7);
    set_x(59, -84);
    set_x(60, -14);
    set_x(61, -128);
    set_x(62, -9);
    set_x(63, 30);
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
    set_x(0, -28);
    set_x(1, -105);
    set_x(2, -101);
    set_x(3, -92);
    set_x(4, -113);
    set_x(5, 13);
    set_x(6, -125);
    set_x(7, 120);
    set_x(8, -25);
    set_x(9, -77);
    set_x(10, -60);
    set_x(11, -108);
    set_x(12, -12);
    set_x(13, 121);
    set_x(14, -102);
    set_x(15, 43);
    set_x(16, 105);
    set_x(17, -43);
    set_x(18, -100);
    set_x(19, -104);
    set_x(20, 77);
    set_x(21, 95);
    set_x(22, -11);
    set_x(23, -14);
    set_x(24, 72);
    set_x(25, -78);
    set_x(26, 50);
    set_x(27, -119);
    set_x(28, 96);
    set_x(29, 79);
    set_x(30, -36);
    set_x(31, -83);
    set_x(32, 48);
    set_x(33, -30);
    set_x(34, -50);
    set_x(35, -13);
    set_x(36, -15);
    set_x(37, 60);
    set_x(38, -104);
    set_x(39, 92);
    set_x(40, 55);
    set_x(41, 9);
    set_x(42, 9);
    set_x(43, 8);
    set_x(44, 115);
    set_x(45, 88);
    set_x(46, -38);
    set_x(47, -54);
    set_x(48, -31);
    set_x(49, -56);
    set_x(50, 85);
    set_x(51, -108);
    set_x(52, 30);
    set_x(53, -93);
    set_x(54, 48);
    set_x(55, -90);
    set_x(56, -57);
    set_x(57, 18);
    set_x(58, 33);
    set_x(59, -66);
    set_x(60, 72);
    set_x(61, -120);
    set_x(62, -95);
    set_x(63, 96);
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
    set_x(0, 16);
    set_x(1, 124);
    set_x(2, 47);
    set_x(3, 90);
    set_x(4, -39);
    set_x(5, 124);
    set_x(6, 37);
    set_x(7, 45);
    set_x(8, -45);
    set_x(9, 8);
    set_x(10, 42);
    set_x(11, 5);
    set_x(12, 35);
    set_x(13, -8);
    set_x(14, -82);
    set_x(15, 89);
    set_x(16, -89);
    set_x(17, 33);
    set_x(18, 37);
    set_x(19, 27);
    set_x(20, -13);
    set_x(21, -94);
    set_x(22, -12);
    set_x(23, -120);
    set_x(24, -85);
    set_x(25, 40);
    set_x(26, -115);
    set_x(27, -117);
    set_x(28, 81);
    set_x(29, -83);
    set_x(30, 50);
    set_x(31, -112);
    set_x(32, 39);
    set_x(33, -60);
    set_x(34, -88);
    set_x(35, -60);
    set_x(36, 56);
    set_x(37, -42);
    set_x(38, -9);
    set_x(39, 7);
    set_x(40, 115);
    set_x(41, -23);
    set_x(42, -127);
    set_x(43, 127);
    set_x(44, -53);
    set_x(45, -43);
    set_x(46, 17);
    set_x(47, -70);
    set_x(48, 15);
    set_x(49, -36);
    set_x(50, -51);
    set_x(51, -51);
    set_x(52, 89);
    set_x(53, -128);
    set_x(54, -28);
    set_x(55, 113);
    set_x(56, 50);
    set_x(57, 80);
    set_x(58, 104);
    set_x(59, -106);
    set_x(60, -22);
    set_x(61, -67);
    set_x(62, -92);
    set_x(63, 99);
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
    set_x(0, 29);
    set_x(1, -107);
    set_x(2, 87);
    set_x(3, 92);
    set_x(4, -102);
    set_x(5, -89);
    set_x(6, 103);
    set_x(7, 44);
    set_x(8, 103);
    set_x(9, 108);
    set_x(10, 121);
    set_x(11, 104);
    set_x(12, 10);
    set_x(13, 26);
    set_x(14, 53);
    set_x(15, -97);
    set_x(16, 15);
    set_x(17, -112);
    set_x(18, -121);
    set_x(19, 59);
    set_x(20, 28);
    set_x(21, -116);
    set_x(22, 85);
    set_x(23, -22);
    set_x(24, -104);
    set_x(25, -125);
    set_x(26, 6);
    set_x(27, -28);
    set_x(28, -101);
    set_x(29, 125);
    set_x(30, -25);
    set_x(31, -35);
    set_x(32, 72);
    set_x(33, 56);
    set_x(34, 96);
    set_x(35, 114);
    set_x(36, 88);
    set_x(37, 55);
    set_x(38, 118);
    set_x(39, 20);
    set_x(40, 121);
    set_x(41, 113);
    set_x(42, -57);
    set_x(43, 110);
    set_x(44, 50);
    set_x(45, -24);
    set_x(46, 122);
    set_x(47, -14);
    set_x(48, -96);
    set_x(49, -27);
    set_x(50, -55);
    set_x(51, -22);
    set_x(52, -14);
    set_x(53, 33);
    set_x(54, -21);
    set_x(55, -123);
    set_x(56, 26);
    set_x(57, -106);
    set_x(58, -45);
    set_x(59, 125);
    set_x(60, -117);
    set_x(61, 13);
    set_x(62, -40);
    set_x(63, 67);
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
    set_x(0, -102);
    set_x(1, 86);
    set_x(2, 24);
    set_x(3, 43);
    set_x(4, -107);
    set_x(5, 94);
    set_x(6, -57);
    set_x(7, 112);
    set_x(8, -77);
    set_x(9, 114);
    set_x(10, -77);
    set_x(11, -27);
    set_x(12, -24);
    set_x(13, 108);
    set_x(14, 20);
    set_x(15, 28);
    set_x(16, -5);
    set_x(17, -42);
    set_x(18, -118);
    set_x(19, -99);
    set_x(20, -88);
    set_x(21, 113);
    set_x(22, -23);
    set_x(23, 34);
    set_x(24, -107);
    set_x(25, -96);
    set_x(26, -88);
    set_x(27, 68);
    set_x(28, 8);
    set_x(29, -78);
    set_x(30, 10);
    set_x(31, -102);
    set_x(32, 103);
    set_x(33, 9);
    set_x(34, -95);
    set_x(35, -57);
    set_x(36, -4);
    set_x(37, 113);
    set_x(38, -10);
    set_x(39, -16);
    set_x(40, -54);
    set_x(41, 96);
    set_x(42, 79);
    set_x(43, 55);
    set_x(44, 62);
    set_x(45, -64);
    set_x(46, 53);
    set_x(47, 58);
    set_x(48, -46);
    set_x(49, -81);
    set_x(50, -24);
    set_x(51, 64);
    set_x(52, -91);
    set_x(53, 7);
    set_x(54, -46);
    set_x(55, -127);
    set_x(56, 16);
    set_x(57, 105);
    set_x(58, -65);
    set_x(59, -35);
    set_x(60, -53);
    set_x(61, 87);
    set_x(62, 64);
    set_x(63, 56);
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
