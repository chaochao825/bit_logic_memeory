`timescale 1ns/1ps
module tb_ft_c11_l20_dn_t8_heeacc5f9;
  localparam int XW = 8;
  localparam int ACCW = 32;
  localparam int N = 64;
  localparam int M = 16;
  logic signed [N*XW-1:0] i_x_flat;
  logic signed [M*ACCW-1:0] y_direct;
  logic signed [M*ACCW-1:0] y_pair;
  logic signed [M*ACCW-1:0] y_cse;

  ft_c11_l20_dn_t8_heeacc5f9_direct u_direct (
      .i_x_flat(i_x_flat),
      .o_y_flat(y_direct)
  );
  ft_c11_l20_dn_t8_heeacc5f9_copyneg u_pair (
      .i_x_flat(i_x_flat),
      .o_y_flat(y_pair)
  );
  ft_c11_l20_dn_t8_heeacc5f9_signed_cse u_cse (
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
            0: expected_y = 32'sd181;
            1: expected_y = -32'sd27;
            2: expected_y = 32'sd27;
            3: expected_y = -32'sd54;
            4: expected_y = -32'sd65;
            5: expected_y = -32'sd170;
            6: expected_y = 32'sd154;
            7: expected_y = -32'sd130;
            8: expected_y = -32'sd54;
            9: expected_y = -32'sd105;
            10: expected_y = -32'sd54;
            11: expected_y = -32'sd65;
            12: expected_y = 32'sd232;
            13: expected_y = -32'sd65;
            14: expected_y = -32'sd76;
            15: expected_y = -32'sd167;
            default: expected_y = '0;
          endcase
        end
        5: begin
          case (row)
            0: expected_y = -32'sd142;
            1: expected_y = -32'sd738;
            2: expected_y = 32'sd199;
            3: expected_y = 32'sd597;
            4: expected_y = -32'sd34;
            5: expected_y = -32'sd359;
            6: expected_y = -32'sd89;
            7: expected_y = -32'sd140;
            8: expected_y = 32'sd821;
            9: expected_y = 32'sd434;
            10: expected_y = -32'sd494;
            11: expected_y = 32'sd213;
            12: expected_y = -32'sd145;
            13: expected_y = 32'sd330;
            14: expected_y = 32'sd115;
            15: expected_y = -32'sd230;
            default: expected_y = '0;
          endcase
        end
        6: begin
          case (row)
            0: expected_y = -32'sd41;
            1: expected_y = 32'sd200;
            2: expected_y = 32'sd316;
            3: expected_y = -32'sd164;
            4: expected_y = 32'sd220;
            5: expected_y = -32'sd190;
            6: expected_y = 32'sd387;
            7: expected_y = 32'sd279;
            8: expected_y = -32'sd243;
            9: expected_y = 32'sd282;
            10: expected_y = -32'sd49;
            11: expected_y = -32'sd263;
            12: expected_y = -32'sd542;
            13: expected_y = -32'sd355;
            14: expected_y = 32'sd362;
            15: expected_y = 32'sd30;
            default: expected_y = '0;
          endcase
        end
        7: begin
          case (row)
            0: expected_y = -32'sd153;
            1: expected_y = 32'sd127;
            2: expected_y = -32'sd911;
            3: expected_y = 32'sd108;
            4: expected_y = 32'sd317;
            5: expected_y = 32'sd796;
            6: expected_y = 32'sd789;
            7: expected_y = -32'sd1004;
            8: expected_y = 32'sd47;
            9: expected_y = 32'sd260;
            10: expected_y = 32'sd237;
            11: expected_y = 32'sd156;
            12: expected_y = 32'sd135;
            13: expected_y = 32'sd57;
            14: expected_y = -32'sd559;
            15: expected_y = 32'sd326;
            default: expected_y = '0;
          endcase
        end
        8: begin
          case (row)
            0: expected_y = 32'sd922;
            1: expected_y = 32'sd178;
            2: expected_y = -32'sd28;
            3: expected_y = 32'sd28;
            4: expected_y = 32'sd196;
            5: expected_y = -32'sd575;
            6: expected_y = -32'sd421;
            7: expected_y = -32'sd322;
            8: expected_y = -32'sd401;
            9: expected_y = 32'sd649;
            10: expected_y = -32'sd412;
            11: expected_y = -32'sd470;
            12: expected_y = 32'sd144;
            13: expected_y = -32'sd652;
            14: expected_y = 32'sd971;
            15: expected_y = -32'sd46;
            default: expected_y = '0;
          endcase
        end
        9: begin
          case (row)
            0: expected_y = 32'sd343;
            1: expected_y = 32'sd120;
            2: expected_y = 32'sd43;
            3: expected_y = 32'sd1258;
            4: expected_y = 32'sd123;
            5: expected_y = 32'sd67;
            6: expected_y = 32'sd930;
            7: expected_y = -32'sd845;
            8: expected_y = 32'sd155;
            9: expected_y = 32'sd325;
            10: expected_y = -32'sd372;
            11: expected_y = -32'sd89;
            12: expected_y = -32'sd10;
            13: expected_y = 32'sd10;
            14: expected_y = 32'sd76;
            15: expected_y = -32'sd374;
            default: expected_y = '0;
          endcase
        end
        10: begin
          case (row)
            0: expected_y = -32'sd142;
            1: expected_y = 32'sd429;
            2: expected_y = -32'sd573;
            3: expected_y = 32'sd376;
            4: expected_y = 32'sd490;
            5: expected_y = -32'sd233;
            6: expected_y = -32'sd709;
            7: expected_y = -32'sd483;
            8: expected_y = -32'sd473;
            9: expected_y = -32'sd589;
            10: expected_y = 32'sd139;
            11: expected_y = 32'sd292;
            12: expected_y = 32'sd601;
            13: expected_y = 32'sd588;
            14: expected_y = -32'sd232;
            15: expected_y = -32'sd334;
            default: expected_y = '0;
          endcase
        end
        11: begin
          case (row)
            0: expected_y = 32'sd357;
            1: expected_y = 32'sd386;
            2: expected_y = -32'sd608;
            3: expected_y = -32'sd118;
            4: expected_y = 32'sd57;
            5: expected_y = -32'sd913;
            6: expected_y = 32'sd384;
            7: expected_y = 32'sd558;
            8: expected_y = -32'sd846;
            9: expected_y = -32'sd142;
            10: expected_y = -32'sd224;
            11: expected_y = -32'sd37;
            12: expected_y = 32'sd304;
            13: expected_y = -32'sd143;
            14: expected_y = 32'sd25;
            15: expected_y = -32'sd312;
            default: expected_y = '0;
          endcase
        end
        12: begin
          case (row)
            0: expected_y = -32'sd317;
            1: expected_y = -32'sd142;
            2: expected_y = 32'sd4;
            3: expected_y = 32'sd365;
            4: expected_y = -32'sd391;
            5: expected_y = 32'sd481;
            6: expected_y = 32'sd32;
            7: expected_y = -32'sd140;
            8: expected_y = -32'sd270;
            9: expected_y = -32'sd576;
            10: expected_y = -32'sd516;
            11: expected_y = -32'sd35;
            12: expected_y = 32'sd562;
            13: expected_y = 32'sd398;
            14: expected_y = -32'sd110;
            15: expected_y = 32'sd529;
            default: expected_y = '0;
          endcase
        end
        13: begin
          case (row)
            0: expected_y = -32'sd254;
            1: expected_y = -32'sd450;
            2: expected_y = -32'sd876;
            3: expected_y = 32'sd192;
            4: expected_y = 32'sd662;
            5: expected_y = -32'sd1179;
            6: expected_y = -32'sd54;
            7: expected_y = 32'sd552;
            8: expected_y = -32'sd515;
            9: expected_y = -32'sd854;
            10: expected_y = -32'sd842;
            11: expected_y = -32'sd767;
            12: expected_y = -32'sd203;
            13: expected_y = -32'sd23;
            14: expected_y = 32'sd566;
            15: expected_y = 32'sd37;
            default: expected_y = '0;
          endcase
        end
        14: begin
          case (row)
            0: expected_y = -32'sd656;
            1: expected_y = 32'sd121;
            2: expected_y = -32'sd64;
            3: expected_y = 32'sd510;
            4: expected_y = -32'sd274;
            5: expected_y = 32'sd861;
            6: expected_y = -32'sd89;
            7: expected_y = -32'sd593;
            8: expected_y = 32'sd20;
            9: expected_y = -32'sd31;
            10: expected_y = -32'sd168;
            11: expected_y = 32'sd318;
            12: expected_y = 32'sd586;
            13: expected_y = 32'sd103;
            14: expected_y = -32'sd326;
            15: expected_y = -32'sd305;
            default: expected_y = '0;
          endcase
        end
        15: begin
          case (row)
            0: expected_y = 32'sd59;
            1: expected_y = -32'sd754;
            2: expected_y = -32'sd126;
            3: expected_y = 32'sd112;
            4: expected_y = 32'sd382;
            5: expected_y = 32'sd840;
            6: expected_y = -32'sd498;
            7: expected_y = -32'sd339;
            8: expected_y = -32'sd115;
            9: expected_y = 32'sd113;
            10: expected_y = 32'sd180;
            11: expected_y = 32'sd204;
            12: expected_y = -32'sd166;
            13: expected_y = -32'sd85;
            14: expected_y = -32'sd252;
            15: expected_y = 32'sd1111;
            default: expected_y = '0;
          endcase
        end
        16: begin
          case (row)
            0: expected_y = -32'sd274;
            1: expected_y = 32'sd24;
            2: expected_y = -32'sd446;
            3: expected_y = -32'sd629;
            4: expected_y = 32'sd681;
            5: expected_y = -32'sd77;
            6: expected_y = 32'sd917;
            7: expected_y = 32'sd894;
            8: expected_y = -32'sd492;
            9: expected_y = 32'sd122;
            10: expected_y = -32'sd51;
            11: expected_y = 32'sd345;
            12: expected_y = 32'sd4;
            13: expected_y = -32'sd75;
            14: expected_y = -32'sd733;
            15: expected_y = 32'sd784;
            default: expected_y = '0;
          endcase
        end
        17: begin
          case (row)
            0: expected_y = -32'sd178;
            1: expected_y = -32'sd464;
            2: expected_y = -32'sd463;
            3: expected_y = 32'sd1448;
            4: expected_y = 32'sd165;
            5: expected_y = 32'sd485;
            6: expected_y = -32'sd258;
            7: expected_y = 32'sd120;
            8: expected_y = 32'sd878;
            9: expected_y = 32'sd92;
            10: expected_y = 32'sd462;
            11: expected_y = 32'sd220;
            12: expected_y = 32'sd923;
            13: expected_y = 32'sd666;
            14: expected_y = -32'sd91;
            15: expected_y = -32'sd305;
            default: expected_y = '0;
          endcase
        end
        18: begin
          case (row)
            0: expected_y = 32'sd132;
            1: expected_y = 32'sd1576;
            2: expected_y = -32'sd333;
            3: expected_y = 32'sd692;
            4: expected_y = 32'sd632;
            5: expected_y = 32'sd64;
            6: expected_y = -32'sd438;
            7: expected_y = -32'sd941;
            8: expected_y = -32'sd331;
            9: expected_y = -32'sd52;
            10: expected_y = -32'sd294;
            11: expected_y = 32'sd194;
            12: expected_y = -32'sd74;
            13: expected_y = 32'sd200;
            14: expected_y = -32'sd259;
            15: expected_y = -32'sd331;
            default: expected_y = '0;
          endcase
        end
        19: begin
          case (row)
            0: expected_y = 32'sd122;
            1: expected_y = 32'sd481;
            2: expected_y = -32'sd92;
            3: expected_y = -32'sd308;
            4: expected_y = -32'sd383;
            5: expected_y = 32'sd1018;
            6: expected_y = -32'sd4;
            7: expected_y = 32'sd712;
            8: expected_y = -32'sd22;
            9: expected_y = 32'sd142;
            10: expected_y = 32'sd963;
            11: expected_y = -32'sd614;
            12: expected_y = 32'sd354;
            13: expected_y = 32'sd138;
            14: expected_y = 32'sd462;
            15: expected_y = -32'sd97;
            default: expected_y = '0;
          endcase
        end
        20: begin
          case (row)
            0: expected_y = 32'sd1037;
            1: expected_y = -32'sd97;
            2: expected_y = 32'sd190;
            3: expected_y = 32'sd461;
            4: expected_y = -32'sd202;
            5: expected_y = -32'sd591;
            6: expected_y = 32'sd144;
            7: expected_y = -32'sd884;
            8: expected_y = -32'sd230;
            9: expected_y = 32'sd534;
            10: expected_y = -32'sd376;
            11: expected_y = 32'sd47;
            12: expected_y = 32'sd1252;
            13: expected_y = 32'sd650;
            14: expected_y = -32'sd649;
            15: expected_y = 32'sd100;
            default: expected_y = '0;
          endcase
        end
        21: begin
          case (row)
            0: expected_y = -32'sd51;
            1: expected_y = -32'sd947;
            2: expected_y = -32'sd358;
            3: expected_y = -32'sd835;
            4: expected_y = 32'sd386;
            5: expected_y = -32'sd442;
            6: expected_y = 32'sd132;
            7: expected_y = 32'sd66;
            8: expected_y = -32'sd536;
            9: expected_y = -32'sd597;
            10: expected_y = -32'sd549;
            11: expected_y = 32'sd268;
            12: expected_y = 32'sd332;
            13: expected_y = 32'sd826;
            14: expected_y = 32'sd171;
            15: expected_y = 32'sd795;
            default: expected_y = '0;
          endcase
        end
        22: begin
          case (row)
            0: expected_y = -32'sd56;
            1: expected_y = 32'sd452;
            2: expected_y = 32'sd264;
            3: expected_y = -32'sd34;
            4: expected_y = -32'sd78;
            5: expected_y = -32'sd775;
            6: expected_y = -32'sd256;
            7: expected_y = 32'sd376;
            8: expected_y = 32'sd125;
            9: expected_y = -32'sd612;
            10: expected_y = -32'sd159;
            11: expected_y = 32'sd446;
            12: expected_y = -32'sd111;
            13: expected_y = 32'sd192;
            14: expected_y = 32'sd367;
            15: expected_y = -32'sd764;
            default: expected_y = '0;
          endcase
        end
        23: begin
          case (row)
            0: expected_y = 32'sd533;
            1: expected_y = 32'sd868;
            2: expected_y = 32'sd25;
            3: expected_y = 32'sd655;
            4: expected_y = -32'sd218;
            5: expected_y = -32'sd471;
            6: expected_y = 32'sd406;
            7: expected_y = -32'sd109;
            8: expected_y = -32'sd628;
            9: expected_y = 32'sd893;
            10: expected_y = 32'sd340;
            11: expected_y = -32'sd629;
            12: expected_y = -32'sd219;
            13: expected_y = -32'sd451;
            14: expected_y = 32'sd469;
            15: expected_y = 32'sd338;
            default: expected_y = '0;
          endcase
        end
        24: begin
          case (row)
            0: expected_y = -32'sd102;
            1: expected_y = 32'sd205;
            2: expected_y = -32'sd314;
            3: expected_y = -32'sd236;
            4: expected_y = 32'sd355;
            5: expected_y = 32'sd1005;
            6: expected_y = 32'sd302;
            7: expected_y = 32'sd352;
            8: expected_y = 32'sd404;
            9: expected_y = 32'sd440;
            10: expected_y = 32'sd506;
            11: expected_y = 32'sd411;
            12: expected_y = 32'sd410;
            13: expected_y = -32'sd369;
            14: expected_y = -32'sd437;
            15: expected_y = -32'sd453;
            default: expected_y = '0;
          endcase
        end
        25: begin
          case (row)
            0: expected_y = 32'sd631;
            1: expected_y = 32'sd691;
            2: expected_y = 32'sd439;
            3: expected_y = -32'sd382;
            4: expected_y = -32'sd323;
            5: expected_y = -32'sd80;
            6: expected_y = 32'sd560;
            7: expected_y = 32'sd440;
            8: expected_y = 32'sd163;
            9: expected_y = -32'sd114;
            10: expected_y = 32'sd336;
            11: expected_y = -32'sd13;
            12: expected_y = -32'sd66;
            13: expected_y = -32'sd326;
            14: expected_y = -32'sd539;
            15: expected_y = -32'sd59;
            default: expected_y = '0;
          endcase
        end
        26: begin
          case (row)
            0: expected_y = -32'sd263;
            1: expected_y = 32'sd158;
            2: expected_y = -32'sd113;
            3: expected_y = 32'sd670;
            4: expected_y = 32'sd389;
            5: expected_y = -32'sd46;
            6: expected_y = -32'sd212;
            7: expected_y = -32'sd623;
            8: expected_y = -32'sd184;
            9: expected_y = 32'sd175;
            10: expected_y = -32'sd443;
            11: expected_y = 32'sd99;
            12: expected_y = 32'sd41;
            13: expected_y = -32'sd156;
            14: expected_y = -32'sd145;
            15: expected_y = -32'sd112;
            default: expected_y = '0;
          endcase
        end
        27: begin
          case (row)
            0: expected_y = -32'sd195;
            1: expected_y = 32'sd23;
            2: expected_y = 32'sd282;
            3: expected_y = 32'sd323;
            4: expected_y = -32'sd122;
            5: expected_y = 32'sd955;
            6: expected_y = 32'sd18;
            7: expected_y = -32'sd1522;
            8: expected_y = 32'sd122;
            9: expected_y = -32'sd313;
            10: expected_y = -32'sd423;
            11: expected_y = -32'sd228;
            12: expected_y = 32'sd400;
            13: expected_y = -32'sd279;
            14: expected_y = 32'sd44;
            15: expected_y = 32'sd146;
            default: expected_y = '0;
          endcase
        end
        28: begin
          case (row)
            0: expected_y = 32'sd612;
            1: expected_y = -32'sd750;
            2: expected_y = 32'sd721;
            3: expected_y = 32'sd96;
            4: expected_y = 32'sd121;
            5: expected_y = -32'sd82;
            6: expected_y = -32'sd309;
            7: expected_y = 32'sd380;
            8: expected_y = 32'sd95;
            9: expected_y = 32'sd170;
            10: expected_y = -32'sd416;
            11: expected_y = 32'sd452;
            12: expected_y = -32'sd465;
            13: expected_y = 32'sd122;
            14: expected_y = 32'sd245;
            15: expected_y = 32'sd870;
            default: expected_y = '0;
          endcase
        end
        29: begin
          case (row)
            0: expected_y = -32'sd651;
            1: expected_y = -32'sd473;
            2: expected_y = -32'sd576;
            3: expected_y = 32'sd57;
            4: expected_y = -32'sd940;
            5: expected_y = -32'sd157;
            6: expected_y = 32'sd838;
            7: expected_y = 32'sd306;
            8: expected_y = -32'sd995;
            9: expected_y = -32'sd596;
            10: expected_y = -32'sd311;
            11: expected_y = -32'sd1314;
            12: expected_y = 32'sd115;
            13: expected_y = -32'sd206;
            14: expected_y = 32'sd265;
            15: expected_y = -32'sd513;
            default: expected_y = '0;
          endcase
        end
        30: begin
          case (row)
            0: expected_y = 32'sd141;
            1: expected_y = 32'sd85;
            2: expected_y = 32'sd156;
            3: expected_y = -32'sd90;
            4: expected_y = -32'sd252;
            5: expected_y = -32'sd147;
            6: expected_y = -32'sd625;
            7: expected_y = 32'sd1466;
            8: expected_y = -32'sd9;
            9: expected_y = 32'sd502;
            10: expected_y = -32'sd142;
            11: expected_y = 32'sd233;
            12: expected_y = 32'sd217;
            13: expected_y = -32'sd514;
            14: expected_y = -32'sd338;
            15: expected_y = 32'sd419;
            default: expected_y = '0;
          endcase
        end
        31: begin
          case (row)
            0: expected_y = 32'sd693;
            1: expected_y = -32'sd576;
            2: expected_y = -32'sd363;
            3: expected_y = 32'sd94;
            4: expected_y = 32'sd210;
            5: expected_y = 32'sd230;
            6: expected_y = 32'sd97;
            7: expected_y = -32'sd697;
            8: expected_y = 32'sd541;
            9: expected_y = 32'sd363;
            10: expected_y = 32'sd471;
            11: expected_y = 32'sd568;
            12: expected_y = 32'sd83;
            13: expected_y = 32'sd344;
            14: expected_y = 32'sd157;
            15: expected_y = 32'sd434;
            default: expected_y = '0;
          endcase
        end
        32: begin
          case (row)
            0: expected_y = -32'sd207;
            1: expected_y = 32'sd434;
            2: expected_y = -32'sd245;
            3: expected_y = -32'sd103;
            4: expected_y = 32'sd305;
            5: expected_y = -32'sd295;
            6: expected_y = -32'sd82;
            7: expected_y = -32'sd213;
            8: expected_y = 32'sd248;
            9: expected_y = 32'sd452;
            10: expected_y = 32'sd147;
            11: expected_y = -32'sd28;
            12: expected_y = -32'sd3;
            13: expected_y = 32'sd67;
            14: expected_y = 32'sd394;
            15: expected_y = 32'sd450;
            default: expected_y = '0;
          endcase
        end
        33: begin
          case (row)
            0: expected_y = -32'sd413;
            1: expected_y = -32'sd390;
            2: expected_y = -32'sd148;
            3: expected_y = -32'sd459;
            4: expected_y = 32'sd358;
            5: expected_y = -32'sd407;
            6: expected_y = -32'sd20;
            7: expected_y = 32'sd73;
            8: expected_y = -32'sd900;
            9: expected_y = -32'sd693;
            10: expected_y = -32'sd577;
            11: expected_y = -32'sd299;
            12: expected_y = 32'sd85;
            13: expected_y = 32'sd83;
            14: expected_y = -32'sd561;
            15: expected_y = 32'sd25;
            default: expected_y = '0;
          endcase
        end
        34: begin
          case (row)
            0: expected_y = -32'sd930;
            1: expected_y = -32'sd427;
            2: expected_y = 32'sd14;
            3: expected_y = -32'sd267;
            4: expected_y = -32'sd107;
            5: expected_y = 32'sd437;
            6: expected_y = -32'sd41;
            7: expected_y = 32'sd237;
            8: expected_y = -32'sd962;
            9: expected_y = -32'sd207;
            10: expected_y = -32'sd948;
            11: expected_y = 32'sd846;
            12: expected_y = 32'sd79;
            13: expected_y = 32'sd33;
            14: expected_y = 32'sd758;
            15: expected_y = -32'sd370;
            default: expected_y = '0;
          endcase
        end
        35: begin
          case (row)
            0: expected_y = 32'sd71;
            1: expected_y = 32'sd178;
            2: expected_y = 32'sd313;
            3: expected_y = 32'sd119;
            4: expected_y = 32'sd256;
            5: expected_y = 32'sd976;
            6: expected_y = 32'sd599;
            7: expected_y = -32'sd360;
            8: expected_y = -32'sd296;
            9: expected_y = 32'sd838;
            10: expected_y = 32'sd678;
            11: expected_y = 32'sd204;
            12: expected_y = 32'sd669;
            13: expected_y = 32'sd535;
            14: expected_y = -32'sd666;
            15: expected_y = 32'sd65;
            default: expected_y = '0;
          endcase
        end
        36: begin
          case (row)
            0: expected_y = 32'sd332;
            1: expected_y = 32'sd437;
            2: expected_y = -32'sd405;
            3: expected_y = 32'sd718;
            4: expected_y = 32'sd369;
            5: expected_y = -32'sd271;
            6: expected_y = 32'sd1274;
            7: expected_y = -32'sd749;
            8: expected_y = 32'sd141;
            9: expected_y = 32'sd193;
            10: expected_y = -32'sd890;
            11: expected_y = 32'sd180;
            12: expected_y = 32'sd55;
            13: expected_y = 32'sd115;
            14: expected_y = -32'sd527;
            15: expected_y = -32'sd390;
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
    set_x(5, -78);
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
    set_x(18, 27);
    set_x(19, 0);
    set_x(20, 0);
    set_x(21, 0);
    set_x(22, 65);
    set_x(23, 0);
    set_x(24, 0);
    set_x(25, 0);
    set_x(26, 116);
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
    set_x(0, 19);
    set_x(1, 59);
    set_x(2, 53);
    set_x(3, -125);
    set_x(4, -36);
    set_x(5, -33);
    set_x(6, -104);
    set_x(7, 68);
    set_x(8, 67);
    set_x(9, -82);
    set_x(10, -84);
    set_x(11, -82);
    set_x(12, 54);
    set_x(13, -57);
    set_x(14, 27);
    set_x(15, -16);
    set_x(16, -84);
    set_x(17, 65);
    set_x(18, 121);
    set_x(19, -128);
    set_x(20, 119);
    set_x(21, 60);
    set_x(22, -8);
    set_x(23, -98);
    set_x(24, 37);
    set_x(25, 97);
    set_x(26, -27);
    set_x(27, 53);
    set_x(28, -33);
    set_x(29, -77);
    set_x(30, -86);
    set_x(31, 35);
    set_x(32, 44);
    set_x(33, -105);
    set_x(34, 5);
    set_x(35, 80);
    set_x(36, 61);
    set_x(37, -48);
    set_x(38, 61);
    set_x(39, 33);
    set_x(40, 84);
    set_x(41, -88);
    set_x(42, 98);
    set_x(43, -14);
    set_x(44, 109);
    set_x(45, -16);
    set_x(46, 114);
    set_x(47, -29);
    set_x(48, -82);
    set_x(49, -49);
    set_x(50, 38);
    set_x(51, -3);
    set_x(52, -47);
    set_x(53, 51);
    set_x(54, 94);
    set_x(55, 108);
    set_x(56, -86);
    set_x(57, 106);
    set_x(58, 46);
    set_x(59, -33);
    set_x(60, -120);
    set_x(61, 3);
    set_x(62, -62);
    set_x(63, 30);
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
    set_x(0, 59);
    set_x(1, 104);
    set_x(2, 85);
    set_x(3, -25);
    set_x(4, 36);
    set_x(5, -91);
    set_x(6, -19);
    set_x(7, -61);
    set_x(8, 55);
    set_x(9, -91);
    set_x(10, -37);
    set_x(11, -34);
    set_x(12, 106);
    set_x(13, -56);
    set_x(14, 127);
    set_x(15, -107);
    set_x(16, -56);
    set_x(17, 54);
    set_x(18, 70);
    set_x(19, -17);
    set_x(20, -124);
    set_x(21, 24);
    set_x(22, -4);
    set_x(23, -109);
    set_x(24, -43);
    set_x(25, 64);
    set_x(26, 106);
    set_x(27, -17);
    set_x(28, 27);
    set_x(29, -37);
    set_x(30, -6);
    set_x(31, -36);
    set_x(32, -46);
    set_x(33, 92);
    set_x(34, 50);
    set_x(35, 48);
    set_x(36, 1);
    set_x(37, 53);
    set_x(38, -100);
    set_x(39, 68);
    set_x(40, -114);
    set_x(41, -7);
    set_x(42, 43);
    set_x(43, 92);
    set_x(44, 5);
    set_x(45, 43);
    set_x(46, 124);
    set_x(47, -105);
    set_x(48, 77);
    set_x(49, -18);
    set_x(50, -6);
    set_x(51, 35);
    set_x(52, -101);
    set_x(53, -89);
    set_x(54, 74);
    set_x(55, 79);
    set_x(56, -28);
    set_x(57, 122);
    set_x(58, -125);
    set_x(59, -18);
    set_x(60, -37);
    set_x(61, 6);
    set_x(62, 105);
    set_x(63, -22);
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
    set_x(0, 23);
    set_x(1, -57);
    set_x(2, 100);
    set_x(3, 104);
    set_x(4, 1);
    set_x(5, -114);
    set_x(6, -29);
    set_x(7, -47);
    set_x(8, -57);
    set_x(9, 3);
    set_x(10, -74);
    set_x(11, -96);
    set_x(12, 82);
    set_x(13, 23);
    set_x(14, 43);
    set_x(15, -17);
    set_x(16, -125);
    set_x(17, -77);
    set_x(18, -28);
    set_x(19, -12);
    set_x(20, 47);
    set_x(21, 111);
    set_x(22, 38);
    set_x(23, 110);
    set_x(24, -87);
    set_x(25, -123);
    set_x(26, 45);
    set_x(27, -93);
    set_x(28, -14);
    set_x(29, 55);
    set_x(30, 48);
    set_x(31, 46);
    set_x(32, 19);
    set_x(33, 104);
    set_x(34, -26);
    set_x(35, 68);
    set_x(36, -81);
    set_x(37, -120);
    set_x(38, -27);
    set_x(39, 14);
    set_x(40, 22);
    set_x(41, -107);
    set_x(42, -54);
    set_x(43, -39);
    set_x(44, 83);
    set_x(45, -70);
    set_x(46, 4);
    set_x(47, 31);
    set_x(48, -104);
    set_x(49, -107);
    set_x(50, -92);
    set_x(51, 88);
    set_x(52, 84);
    set_x(53, 6);
    set_x(54, 25);
    set_x(55, -56);
    set_x(56, 98);
    set_x(57, -2);
    set_x(58, -45);
    set_x(59, -32);
    set_x(60, -82);
    set_x(61, 102);
    set_x(62, -39);
    set_x(63, 126);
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
    set_x(0, 7);
    set_x(1, 94);
    set_x(2, -122);
    set_x(3, 95);
    set_x(4, -4);
    set_x(5, -21);
    set_x(6, -40);
    set_x(7, -71);
    set_x(8, -56);
    set_x(9, 106);
    set_x(10, -12);
    set_x(11, 106);
    set_x(12, -12);
    set_x(13, 114);
    set_x(14, -49);
    set_x(15, -100);
    set_x(16, 123);
    set_x(17, -57);
    set_x(18, 43);
    set_x(19, 16);
    set_x(20, -26);
    set_x(21, -60);
    set_x(22, 57);
    set_x(23, -125);
    set_x(24, -115);
    set_x(25, 116);
    set_x(26, -111);
    set_x(27, 95);
    set_x(28, -62);
    set_x(29, 38);
    set_x(30, 124);
    set_x(31, 100);
    set_x(32, 1);
    set_x(33, 118);
    set_x(34, 58);
    set_x(35, 16);
    set_x(36, 86);
    set_x(37, 30);
    set_x(38, -13);
    set_x(39, 113);
    set_x(40, -100);
    set_x(41, -35);
    set_x(42, -94);
    set_x(43, 11);
    set_x(44, -97);
    set_x(45, 73);
    set_x(46, -97);
    set_x(47, -42);
    set_x(48, 10);
    set_x(49, -21);
    set_x(50, -87);
    set_x(51, 40);
    set_x(52, 41);
    set_x(53, -61);
    set_x(54, -105);
    set_x(55, 79);
    set_x(56, -56);
    set_x(57, -42);
    set_x(58, 23);
    set_x(59, 1);
    set_x(60, -117);
    set_x(61, 55);
    set_x(62, -99);
    set_x(63, 49);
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
    set_x(0, 71);
    set_x(1, 127);
    set_x(2, -36);
    set_x(3, 18);
    set_x(4, 75);
    set_x(5, 20);
    set_x(6, 104);
    set_x(7, -4);
    set_x(8, -58);
    set_x(9, 14);
    set_x(10, -80);
    set_x(11, -1);
    set_x(12, -103);
    set_x(13, -114);
    set_x(14, 80);
    set_x(15, -32);
    set_x(16, 106);
    set_x(17, -55);
    set_x(18, -104);
    set_x(19, -65);
    set_x(20, 69);
    set_x(21, -125);
    set_x(22, -88);
    set_x(23, 30);
    set_x(24, 20);
    set_x(25, 85);
    set_x(26, 102);
    set_x(27, -40);
    set_x(28, 56);
    set_x(29, -28);
    set_x(30, -80);
    set_x(31, -105);
    set_x(32, 1);
    set_x(33, 103);
    set_x(34, -84);
    set_x(35, -59);
    set_x(36, 60);
    set_x(37, 88);
    set_x(38, -64);
    set_x(39, 1);
    set_x(40, 119);
    set_x(41, -49);
    set_x(42, 122);
    set_x(43, 85);
    set_x(44, 105);
    set_x(45, 28);
    set_x(46, -52);
    set_x(47, -44);
    set_x(48, 112);
    set_x(49, -67);
    set_x(50, 10);
    set_x(51, -39);
    set_x(52, -28);
    set_x(53, -34);
    set_x(54, -51);
    set_x(55, -63);
    set_x(56, -10);
    set_x(57, 125);
    set_x(58, -55);
    set_x(59, 12);
    set_x(60, -108);
    set_x(61, 72);
    set_x(62, -58);
    set_x(63, -34);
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
    set_x(0, -95);
    set_x(1, 92);
    set_x(2, 30);
    set_x(3, -124);
    set_x(4, 53);
    set_x(5, 6);
    set_x(6, 23);
    set_x(7, 0);
    set_x(8, -120);
    set_x(9, -86);
    set_x(10, -8);
    set_x(11, 13);
    set_x(12, -27);
    set_x(13, 16);
    set_x(14, -123);
    set_x(15, -116);
    set_x(16, 12);
    set_x(17, 90);
    set_x(18, -93);
    set_x(19, -56);
    set_x(20, -90);
    set_x(21, -106);
    set_x(22, -55);
    set_x(23, -70);
    set_x(24, -124);
    set_x(25, -35);
    set_x(26, 40);
    set_x(27, -28);
    set_x(28, 37);
    set_x(29, -27);
    set_x(30, 123);
    set_x(31, 10);
    set_x(32, 54);
    set_x(33, -8);
    set_x(34, -28);
    set_x(35, 85);
    set_x(36, -57);
    set_x(37, 7);
    set_x(38, -73);
    set_x(39, 43);
    set_x(40, 100);
    set_x(41, 16);
    set_x(42, 71);
    set_x(43, 52);
    set_x(44, -101);
    set_x(45, 81);
    set_x(46, -35);
    set_x(47, 50);
    set_x(48, 70);
    set_x(49, -6);
    set_x(50, -51);
    set_x(51, 120);
    set_x(52, -81);
    set_x(53, -58);
    set_x(54, 49);
    set_x(55, -105);
    set_x(56, 27);
    set_x(57, -32);
    set_x(58, -61);
    set_x(59, 124);
    set_x(60, 99);
    set_x(61, -123);
    set_x(62, 125);
    set_x(63, 53);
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
    set_x(0, -65);
    set_x(1, 74);
    set_x(2, -73);
    set_x(3, 45);
    set_x(4, 74);
    set_x(5, -38);
    set_x(6, 5);
    set_x(7, 54);
    set_x(8, -54);
    set_x(9, 27);
    set_x(10, 78);
    set_x(11, 30);
    set_x(12, -72);
    set_x(13, 99);
    set_x(14, 109);
    set_x(15, -54);
    set_x(16, -23);
    set_x(17, 18);
    set_x(18, 32);
    set_x(19, -83);
    set_x(20, -26);
    set_x(21, -79);
    set_x(22, 121);
    set_x(23, 66);
    set_x(24, -80);
    set_x(25, 61);
    set_x(26, -110);
    set_x(27, 70);
    set_x(28, -68);
    set_x(29, -91);
    set_x(30, 73);
    set_x(31, 55);
    set_x(32, 104);
    set_x(33, 108);
    set_x(34, 71);
    set_x(35, -42);
    set_x(36, 1);
    set_x(37, -3);
    set_x(38, 79);
    set_x(39, -49);
    set_x(40, 92);
    set_x(41, 66);
    set_x(42, -82);
    set_x(43, -81);
    set_x(44, 71);
    set_x(45, 18);
    set_x(46, -27);
    set_x(47, 83);
    set_x(48, 31);
    set_x(49, 116);
    set_x(50, -91);
    set_x(51, -23);
    set_x(52, 30);
    set_x(53, 104);
    set_x(54, -122);
    set_x(55, -72);
    set_x(56, 122);
    set_x(57, 9);
    set_x(58, -75);
    set_x(59, 79);
    set_x(60, 9);
    set_x(61, -30);
    set_x(62, -6);
    set_x(63, 87);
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
    set_x(0, 33);
    set_x(1, 50);
    set_x(2, -76);
    set_x(3, -21);
    set_x(4, 33);
    set_x(5, -44);
    set_x(6, 25);
    set_x(7, 42);
    set_x(8, -50);
    set_x(9, -95);
    set_x(10, 59);
    set_x(11, -42);
    set_x(12, -39);
    set_x(13, -113);
    set_x(14, 53);
    set_x(15, -48);
    set_x(16, 52);
    set_x(17, 63);
    set_x(18, -112);
    set_x(19, 7);
    set_x(20, 111);
    set_x(21, 110);
    set_x(22, 16);
    set_x(23, -106);
    set_x(24, 109);
    set_x(25, 47);
    set_x(26, 71);
    set_x(27, -93);
    set_x(28, -36);
    set_x(29, 20);
    set_x(30, -109);
    set_x(31, -63);
    set_x(32, 38);
    set_x(33, -88);
    set_x(34, 84);
    set_x(35, -85);
    set_x(36, 8);
    set_x(37, -19);
    set_x(38, -32);
    set_x(39, 86);
    set_x(40, -117);
    set_x(41, -64);
    set_x(42, 123);
    set_x(43, 31);
    set_x(44, -89);
    set_x(45, -108);
    set_x(46, -118);
    set_x(47, 30);
    set_x(48, 32);
    set_x(49, -14);
    set_x(50, 79);
    set_x(51, -128);
    set_x(52, -51);
    set_x(53, -76);
    set_x(54, 59);
    set_x(55, -110);
    set_x(56, 70);
    set_x(57, 14);
    set_x(58, -107);
    set_x(59, 127);
    set_x(60, 116);
    set_x(61, 67);
    set_x(62, 100);
    set_x(63, -10);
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
    set_x(0, 21);
    set_x(1, 24);
    set_x(2, 68);
    set_x(3, -7);
    set_x(4, -6);
    set_x(5, -110);
    set_x(6, 105);
    set_x(7, 119);
    set_x(8, -96);
    set_x(9, -127);
    set_x(10, 109);
    set_x(11, 105);
    set_x(12, 39);
    set_x(13, 30);
    set_x(14, 41);
    set_x(15, -127);
    set_x(16, 35);
    set_x(17, -22);
    set_x(18, 113);
    set_x(19, -37);
    set_x(20, -35);
    set_x(21, 16);
    set_x(22, -22);
    set_x(23, 49);
    set_x(24, -101);
    set_x(25, 110);
    set_x(26, -52);
    set_x(27, -53);
    set_x(28, 66);
    set_x(29, -125);
    set_x(30, -69);
    set_x(31, 96);
    set_x(32, 79);
    set_x(33, 121);
    set_x(34, -96);
    set_x(35, 33);
    set_x(36, -69);
    set_x(37, -51);
    set_x(38, -89);
    set_x(39, -27);
    set_x(40, -40);
    set_x(41, -98);
    set_x(42, 0);
    set_x(43, 47);
    set_x(44, -128);
    set_x(45, 12);
    set_x(46, 93);
    set_x(47, -87);
    set_x(48, 84);
    set_x(49, 59);
    set_x(50, -76);
    set_x(51, -111);
    set_x(52, -26);
    set_x(53, 105);
    set_x(54, 117);
    set_x(55, 70);
    set_x(56, -17);
    set_x(57, 61);
    set_x(58, 5);
    set_x(59, -92);
    set_x(60, -89);
    set_x(61, -121);
    set_x(62, -121);
    set_x(63, 118);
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
    set_x(0, 45);
    set_x(1, -71);
    set_x(2, -117);
    set_x(3, -125);
    set_x(4, -105);
    set_x(5, 113);
    set_x(6, 79);
    set_x(7, -7);
    set_x(8, 100);
    set_x(9, -88);
    set_x(10, -53);
    set_x(11, -72);
    set_x(12, -60);
    set_x(13, 90);
    set_x(14, -62);
    set_x(15, 8);
    set_x(16, 48);
    set_x(17, -123);
    set_x(18, -56);
    set_x(19, 27);
    set_x(20, 115);
    set_x(21, 106);
    set_x(22, -120);
    set_x(23, -80);
    set_x(24, 3);
    set_x(25, 104);
    set_x(26, 47);
    set_x(27, 110);
    set_x(28, -25);
    set_x(29, 16);
    set_x(30, 32);
    set_x(31, -107);
    set_x(32, 119);
    set_x(33, -124);
    set_x(34, 41);
    set_x(35, 11);
    set_x(36, -82);
    set_x(37, 29);
    set_x(38, 45);
    set_x(39, 110);
    set_x(40, 3);
    set_x(41, -12);
    set_x(42, -64);
    set_x(43, -70);
    set_x(44, 98);
    set_x(45, 40);
    set_x(46, -72);
    set_x(47, -48);
    set_x(48, -42);
    set_x(49, 1);
    set_x(50, -14);
    set_x(51, 7);
    set_x(52, 81);
    set_x(53, -113);
    set_x(54, 52);
    set_x(55, -34);
    set_x(56, 110);
    set_x(57, 56);
    set_x(58, -53);
    set_x(59, 111);
    set_x(60, 49);
    set_x(61, 66);
    set_x(62, 16);
    set_x(63, -118);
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
    set_x(0, 41);
    set_x(1, 119);
    set_x(2, -77);
    set_x(3, -45);
    set_x(4, 39);
    set_x(5, 42);
    set_x(6, -68);
    set_x(7, 102);
    set_x(8, -108);
    set_x(9, 43);
    set_x(10, -75);
    set_x(11, -2);
    set_x(12, 25);
    set_x(13, 100);
    set_x(14, -75);
    set_x(15, -84);
    set_x(16, 101);
    set_x(17, -88);
    set_x(18, 110);
    set_x(19, 126);
    set_x(20, -113);
    set_x(21, 102);
    set_x(22, -45);
    set_x(23, -92);
    set_x(24, 62);
    set_x(25, -105);
    set_x(26, -45);
    set_x(27, -78);
    set_x(28, 39);
    set_x(29, -56);
    set_x(30, 50);
    set_x(31, 19);
    set_x(32, 22);
    set_x(33, -112);
    set_x(34, 12);
    set_x(35, -7);
    set_x(36, -107);
    set_x(37, 15);
    set_x(38, -121);
    set_x(39, 50);
    set_x(40, -121);
    set_x(41, 64);
    set_x(42, 95);
    set_x(43, -122);
    set_x(44, 90);
    set_x(45, 34);
    set_x(46, 5);
    set_x(47, -70);
    set_x(48, 70);
    set_x(49, -48);
    set_x(50, -109);
    set_x(51, 41);
    set_x(52, 71);
    set_x(53, -87);
    set_x(54, -11);
    set_x(55, -94);
    set_x(56, -84);
    set_x(57, -102);
    set_x(58, 2);
    set_x(59, 18);
    set_x(60, -123);
    set_x(61, -94);
    set_x(62, 86);
    set_x(63, -44);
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
    set_x(0, 63);
    set_x(1, -119);
    set_x(2, 76);
    set_x(3, 80);
    set_x(4, 30);
    set_x(5, 3);
    set_x(6, 76);
    set_x(7, 29);
    set_x(8, 22);
    set_x(9, -36);
    set_x(10, 78);
    set_x(11, 8);
    set_x(12, 11);
    set_x(13, -90);
    set_x(14, 40);
    set_x(15, -105);
    set_x(16, -51);
    set_x(17, -55);
    set_x(18, -46);
    set_x(19, 113);
    set_x(20, 9);
    set_x(21, 91);
    set_x(22, 83);
    set_x(23, -70);
    set_x(24, 73);
    set_x(25, 102);
    set_x(26, -95);
    set_x(27, -67);
    set_x(28, 17);
    set_x(29, -55);
    set_x(30, -100);
    set_x(31, -85);
    set_x(32, -21);
    set_x(33, 13);
    set_x(34, -45);
    set_x(35, -16);
    set_x(36, 74);
    set_x(37, -117);
    set_x(38, -87);
    set_x(39, -15);
    set_x(40, -15);
    set_x(41, 78);
    set_x(42, 45);
    set_x(43, -34);
    set_x(44, -99);
    set_x(45, -74);
    set_x(46, -20);
    set_x(47, 72);
    set_x(48, -40);
    set_x(49, -65);
    set_x(50, -88);
    set_x(51, 85);
    set_x(52, 34);
    set_x(53, -16);
    set_x(54, -10);
    set_x(55, -52);
    set_x(56, 86);
    set_x(57, 75);
    set_x(58, -9);
    set_x(59, -107);
    set_x(60, 97);
    set_x(61, 24);
    set_x(62, -103);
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
    set_x(0, -5);
    set_x(1, 40);
    set_x(2, -91);
    set_x(3, 44);
    set_x(4, -114);
    set_x(5, -78);
    set_x(6, -125);
    set_x(7, -69);
    set_x(8, -106);
    set_x(9, -37);
    set_x(10, 89);
    set_x(11, -70);
    set_x(12, -66);
    set_x(13, -87);
    set_x(14, -73);
    set_x(15, -80);
    set_x(16, -73);
    set_x(17, 47);
    set_x(18, -107);
    set_x(19, -10);
    set_x(20, 89);
    set_x(21, 86);
    set_x(22, -79);
    set_x(23, 38);
    set_x(24, 127);
    set_x(25, 83);
    set_x(26, 120);
    set_x(27, 14);
    set_x(28, 25);
    set_x(29, -67);
    set_x(30, -35);
    set_x(31, 6);
    set_x(32, -81);
    set_x(33, -68);
    set_x(34, 110);
    set_x(35, 21);
    set_x(36, -111);
    set_x(37, -30);
    set_x(38, 83);
    set_x(39, -40);
    set_x(40, -15);
    set_x(41, -55);
    set_x(42, 70);
    set_x(43, -33);
    set_x(44, 43);
    set_x(45, -94);
    set_x(46, -109);
    set_x(47, 107);
    set_x(48, 111);
    set_x(49, 114);
    set_x(50, -78);
    set_x(51, 7);
    set_x(52, 105);
    set_x(53, -9);
    set_x(54, 32);
    set_x(55, 39);
    set_x(56, -124);
    set_x(57, -95);
    set_x(58, 47);
    set_x(59, -9);
    set_x(60, -27);
    set_x(61, -58);
    set_x(62, 19);
    set_x(63, 88);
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
    set_x(0, 62);
    set_x(1, 6);
    set_x(2, -50);
    set_x(3, 61);
    set_x(4, -71);
    set_x(5, 27);
    set_x(6, 92);
    set_x(7, 114);
    set_x(8, 29);
    set_x(9, -87);
    set_x(10, -26);
    set_x(11, 14);
    set_x(12, -22);
    set_x(13, -78);
    set_x(14, -2);
    set_x(15, 94);
    set_x(16, -53);
    set_x(17, 107);
    set_x(18, -120);
    set_x(19, -26);
    set_x(20, 50);
    set_x(21, -102);
    set_x(22, -67);
    set_x(23, -98);
    set_x(24, -96);
    set_x(25, -83);
    set_x(26, 46);
    set_x(27, -124);
    set_x(28, -47);
    set_x(29, 85);
    set_x(30, 45);
    set_x(31, 116);
    set_x(32, 1);
    set_x(33, 102);
    set_x(34, 45);
    set_x(35, -109);
    set_x(36, 26);
    set_x(37, -117);
    set_x(38, -110);
    set_x(39, 84);
    set_x(40, 64);
    set_x(41, -57);
    set_x(42, 121);
    set_x(43, -15);
    set_x(44, 78);
    set_x(45, -107);
    set_x(46, -93);
    set_x(47, 64);
    set_x(48, -100);
    set_x(49, -32);
    set_x(50, -34);
    set_x(51, 80);
    set_x(52, -15);
    set_x(53, -88);
    set_x(54, -126);
    set_x(55, -71);
    set_x(56, -51);
    set_x(57, -92);
    set_x(58, 21);
    set_x(59, -30);
    set_x(60, 89);
    set_x(61, -63);
    set_x(62, -67);
    set_x(63, -18);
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
    set_x(0, 105);
    set_x(1, -13);
    set_x(2, -128);
    set_x(3, 105);
    set_x(4, 109);
    set_x(5, 4);
    set_x(6, -13);
    set_x(7, 85);
    set_x(8, 79);
    set_x(9, -43);
    set_x(10, 70);
    set_x(11, 126);
    set_x(12, -79);
    set_x(13, -69);
    set_x(14, -87);
    set_x(15, -42);
    set_x(16, 28);
    set_x(17, -13);
    set_x(18, -125);
    set_x(19, 98);
    set_x(20, 57);
    set_x(21, 48);
    set_x(22, -120);
    set_x(23, 106);
    set_x(24, -49);
    set_x(25, -74);
    set_x(26, -67);
    set_x(27, 125);
    set_x(28, -79);
    set_x(29, -76);
    set_x(30, 59);
    set_x(31, -41);
    set_x(32, 104);
    set_x(33, -15);
    set_x(34, 120);
    set_x(35, -77);
    set_x(36, 73);
    set_x(37, -123);
    set_x(38, -86);
    set_x(39, -36);
    set_x(40, -20);
    set_x(41, 5);
    set_x(42, -66);
    set_x(43, -61);
    set_x(44, -20);
    set_x(45, 92);
    set_x(46, -49);
    set_x(47, -24);
    set_x(48, 82);
    set_x(49, 44);
    set_x(50, 96);
    set_x(51, -72);
    set_x(52, -79);
    set_x(53, 0);
    set_x(54, 108);
    set_x(55, -124);
    set_x(56, -36);
    set_x(57, -101);
    set_x(58, 115);
    set_x(59, 19);
    set_x(60, -92);
    set_x(61, -106);
    set_x(62, 99);
    set_x(63, -13);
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
    set_x(0, 118);
    set_x(1, 1);
    set_x(2, -101);
    set_x(3, 36);
    set_x(4, -97);
    set_x(5, -52);
    set_x(6, -122);
    set_x(7, 54);
    set_x(8, 43);
    set_x(9, 123);
    set_x(10, -75);
    set_x(11, -124);
    set_x(12, 16);
    set_x(13, 26);
    set_x(14, -40);
    set_x(15, -101);
    set_x(16, 80);
    set_x(17, 123);
    set_x(18, 0);
    set_x(19, 9);
    set_x(20, -19);
    set_x(21, -116);
    set_x(22, 14);
    set_x(23, -55);
    set_x(24, 31);
    set_x(25, 21);
    set_x(26, 87);
    set_x(27, 104);
    set_x(28, -126);
    set_x(29, 44);
    set_x(30, -128);
    set_x(31, 84);
    set_x(32, 108);
    set_x(33, -22);
    set_x(34, 68);
    set_x(35, -100);
    set_x(36, -111);
    set_x(37, 14);
    set_x(38, -52);
    set_x(39, -36);
    set_x(40, 110);
    set_x(41, -58);
    set_x(42, -128);
    set_x(43, 20);
    set_x(44, -54);
    set_x(45, -128);
    set_x(46, -90);
    set_x(47, 21);
    set_x(48, -123);
    set_x(49, 32);
    set_x(50, 14);
    set_x(51, 20);
    set_x(52, -67);
    set_x(53, 78);
    set_x(54, -78);
    set_x(55, -109);
    set_x(56, -54);
    set_x(57, -126);
    set_x(58, 63);
    set_x(59, 5);
    set_x(60, -61);
    set_x(61, -38);
    set_x(62, -127);
    set_x(63, -34);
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
    set_x(0, 15);
    set_x(1, 105);
    set_x(2, -20);
    set_x(3, -77);
    set_x(4, -48);
    set_x(5, -111);
    set_x(6, 60);
    set_x(7, -127);
    set_x(8, -34);
    set_x(9, 40);
    set_x(10, -103);
    set_x(11, -110);
    set_x(12, -13);
    set_x(13, 41);
    set_x(14, -58);
    set_x(15, -111);
    set_x(16, 41);
    set_x(17, -90);
    set_x(18, -39);
    set_x(19, -1);
    set_x(20, 31);
    set_x(21, -13);
    set_x(22, 32);
    set_x(23, -123);
    set_x(24, 115);
    set_x(25, -66);
    set_x(26, -86);
    set_x(27, -71);
    set_x(28, -55);
    set_x(29, -102);
    set_x(30, 96);
    set_x(31, -64);
    set_x(32, -60);
    set_x(33, -28);
    set_x(34, 47);
    set_x(35, -4);
    set_x(36, -75);
    set_x(37, 13);
    set_x(38, 43);
    set_x(39, -80);
    set_x(40, -81);
    set_x(41, 7);
    set_x(42, -62);
    set_x(43, -19);
    set_x(44, -108);
    set_x(45, -123);
    set_x(46, 110);
    set_x(47, -7);
    set_x(48, -60);
    set_x(49, -22);
    set_x(50, -55);
    set_x(51, -116);
    set_x(52, -76);
    set_x(53, 94);
    set_x(54, 47);
    set_x(55, -33);
    set_x(56, 18);
    set_x(57, 106);
    set_x(58, -10);
    set_x(59, -74);
    set_x(60, 50);
    set_x(61, -47);
    set_x(62, 11);
    set_x(63, 22);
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
    set_x(0, -16);
    set_x(1, -56);
    set_x(2, 28);
    set_x(3, 5);
    set_x(4, -29);
    set_x(5, -76);
    set_x(6, 57);
    set_x(7, -72);
    set_x(8, 88);
    set_x(9, -79);
    set_x(10, -120);
    set_x(11, -66);
    set_x(12, -71);
    set_x(13, -99);
    set_x(14, 126);
    set_x(15, 2);
    set_x(16, 93);
    set_x(17, 57);
    set_x(18, 110);
    set_x(19, -28);
    set_x(20, 77);
    set_x(21, -72);
    set_x(22, -117);
    set_x(23, 51);
    set_x(24, 25);
    set_x(25, -108);
    set_x(26, 93);
    set_x(27, 77);
    set_x(28, 122);
    set_x(29, 88);
    set_x(30, -3);
    set_x(31, 63);
    set_x(32, -104);
    set_x(33, 53);
    set_x(34, 88);
    set_x(35, 127);
    set_x(36, -52);
    set_x(37, -107);
    set_x(38, 102);
    set_x(39, 12);
    set_x(40, 58);
    set_x(41, 98);
    set_x(42, -97);
    set_x(43, -36);
    set_x(44, -100);
    set_x(45, 124);
    set_x(46, -100);
    set_x(47, 103);
    set_x(48, 20);
    set_x(49, -15);
    set_x(50, -45);
    set_x(51, -122);
    set_x(52, -101);
    set_x(53, 107);
    set_x(54, -115);
    set_x(55, 20);
    set_x(56, -29);
    set_x(57, 40);
    set_x(58, -7);
    set_x(59, -69);
    set_x(60, 31);
    set_x(61, 57);
    set_x(62, 101);
    set_x(63, -120);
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
    set_x(0, 65);
    set_x(1, -4);
    set_x(2, -8);
    set_x(3, 84);
    set_x(4, -33);
    set_x(5, 3);
    set_x(6, -124);
    set_x(7, -26);
    set_x(8, -19);
    set_x(9, -114);
    set_x(10, -30);
    set_x(11, 105);
    set_x(12, 99);
    set_x(13, 4);
    set_x(14, -125);
    set_x(15, 88);
    set_x(16, -13);
    set_x(17, 106);
    set_x(18, 116);
    set_x(19, -37);
    set_x(20, -121);
    set_x(21, -56);
    set_x(22, -10);
    set_x(23, 98);
    set_x(24, -86);
    set_x(25, -34);
    set_x(26, -100);
    set_x(27, 13);
    set_x(28, -86);
    set_x(29, -74);
    set_x(30, 81);
    set_x(31, -110);
    set_x(32, 90);
    set_x(33, 59);
    set_x(34, 50);
    set_x(35, -15);
    set_x(36, 64);
    set_x(37, 13);
    set_x(38, 2);
    set_x(39, 42);
    set_x(40, 97);
    set_x(41, 83);
    set_x(42, -50);
    set_x(43, 11);
    set_x(44, -99);
    set_x(45, 69);
    set_x(46, 6);
    set_x(47, 39);
    set_x(48, 48);
    set_x(49, -103);
    set_x(50, -110);
    set_x(51, 31);
    set_x(52, -89);
    set_x(53, -124);
    set_x(54, -21);
    set_x(55, -21);
    set_x(56, -41);
    set_x(57, -112);
    set_x(58, -48);
    set_x(59, -31);
    set_x(60, -98);
    set_x(61, -38);
    set_x(62, -126);
    set_x(63, 81);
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
    set_x(0, 23);
    set_x(1, -127);
    set_x(2, -85);
    set_x(3, -13);
    set_x(4, 34);
    set_x(5, 54);
    set_x(6, 82);
    set_x(7, 124);
    set_x(8, -83);
    set_x(9, -81);
    set_x(10, -3);
    set_x(11, -80);
    set_x(12, 2);
    set_x(13, 107);
    set_x(14, 7);
    set_x(15, -49);
    set_x(16, -48);
    set_x(17, -78);
    set_x(18, -61);
    set_x(19, 119);
    set_x(20, -57);
    set_x(21, 19);
    set_x(22, -60);
    set_x(23, -40);
    set_x(24, -54);
    set_x(25, 28);
    set_x(26, 9);
    set_x(27, 55);
    set_x(28, 127);
    set_x(29, 84);
    set_x(30, -16);
    set_x(31, -31);
    set_x(32, 70);
    set_x(33, 41);
    set_x(34, -13);
    set_x(35, 104);
    set_x(36, -95);
    set_x(37, 4);
    set_x(38, 124);
    set_x(39, 59);
    set_x(40, -69);
    set_x(41, 104);
    set_x(42, -25);
    set_x(43, -72);
    set_x(44, 35);
    set_x(45, -29);
    set_x(46, -60);
    set_x(47, -5);
    set_x(48, 87);
    set_x(49, -116);
    set_x(50, 108);
    set_x(51, 10);
    set_x(52, 2);
    set_x(53, -89);
    set_x(54, -126);
    set_x(55, 12);
    set_x(56, 108);
    set_x(57, 110);
    set_x(58, 43);
    set_x(59, 28);
    set_x(60, 15);
    set_x(61, 56);
    set_x(62, -68);
    set_x(63, 54);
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
    set_x(0, -25);
    set_x(1, -93);
    set_x(2, 100);
    set_x(3, 70);
    set_x(4, 57);
    set_x(5, -91);
    set_x(6, -122);
    set_x(7, -46);
    set_x(8, 6);
    set_x(9, -14);
    set_x(10, 58);
    set_x(11, -19);
    set_x(12, -44);
    set_x(13, 80);
    set_x(14, 37);
    set_x(15, -35);
    set_x(16, 60);
    set_x(17, -110);
    set_x(18, 119);
    set_x(19, 119);
    set_x(20, 60);
    set_x(21, 46);
    set_x(22, -44);
    set_x(23, 10);
    set_x(24, -46);
    set_x(25, -69);
    set_x(26, 52);
    set_x(27, -89);
    set_x(28, 108);
    set_x(29, 102);
    set_x(30, -57);
    set_x(31, -101);
    set_x(32, -64);
    set_x(33, 48);
    set_x(34, 63);
    set_x(35, -88);
    set_x(36, 94);
    set_x(37, -48);
    set_x(38, 119);
    set_x(39, 90);
    set_x(40, 41);
    set_x(41, 115);
    set_x(42, -7);
    set_x(43, 43);
    set_x(44, 34);
    set_x(45, -57);
    set_x(46, -107);
    set_x(47, -52);
    set_x(48, -30);
    set_x(49, 35);
    set_x(50, 59);
    set_x(51, 11);
    set_x(52, -98);
    set_x(53, 91);
    set_x(54, -81);
    set_x(55, 22);
    set_x(56, 27);
    set_x(57, -72);
    set_x(58, -18);
    set_x(59, -128);
    set_x(60, -42);
    set_x(61, -38);
    set_x(62, 113);
    set_x(63, 3);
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
    set_x(0, -32);
    set_x(1, 26);
    set_x(2, 26);
    set_x(3, 82);
    set_x(4, -88);
    set_x(5, 8);
    set_x(6, -20);
    set_x(7, -100);
    set_x(8, -40);
    set_x(9, -61);
    set_x(10, 111);
    set_x(11, -59);
    set_x(12, 123);
    set_x(13, -85);
    set_x(14, -29);
    set_x(15, -62);
    set_x(16, -2);
    set_x(17, 76);
    set_x(18, -53);
    set_x(19, -77);
    set_x(20, -53);
    set_x(21, 22);
    set_x(22, 64);
    set_x(23, 39);
    set_x(24, 53);
    set_x(25, 58);
    set_x(26, 12);
    set_x(27, -58);
    set_x(28, 112);
    set_x(29, 48);
    set_x(30, 58);
    set_x(31, -31);
    set_x(32, 68);
    set_x(33, -89);
    set_x(34, 111);
    set_x(35, 49);
    set_x(36, -33);
    set_x(37, 31);
    set_x(38, -93);
    set_x(39, 26);
    set_x(40, -16);
    set_x(41, 13);
    set_x(42, -21);
    set_x(43, 31);
    set_x(44, 43);
    set_x(45, -66);
    set_x(46, -109);
    set_x(47, -35);
    set_x(48, -54);
    set_x(49, 113);
    set_x(50, -116);
    set_x(51, 19);
    set_x(52, -110);
    set_x(53, -71);
    set_x(54, 109);
    set_x(55, 69);
    set_x(56, -36);
    set_x(57, 4);
    set_x(58, -36);
    set_x(59, 70);
    set_x(60, -110);
    set_x(61, -84);
    set_x(62, -21);
    set_x(63, -48);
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
    set_x(1, -63);
    set_x(2, -112);
    set_x(3, 108);
    set_x(4, -95);
    set_x(5, 0);
    set_x(6, -11);
    set_x(7, -90);
    set_x(8, -119);
    set_x(9, -100);
    set_x(10, -61);
    set_x(11, -7);
    set_x(12, -30);
    set_x(13, 91);
    set_x(14, -89);
    set_x(15, 36);
    set_x(16, 105);
    set_x(17, -66);
    set_x(18, -67);
    set_x(19, 125);
    set_x(20, 82);
    set_x(21, -110);
    set_x(22, 116);
    set_x(23, -87);
    set_x(24, -43);
    set_x(25, -112);
    set_x(26, -73);
    set_x(27, -97);
    set_x(28, 123);
    set_x(29, 21);
    set_x(30, 13);
    set_x(31, 27);
    set_x(32, 120);
    set_x(33, -41);
    set_x(34, -95);
    set_x(35, 87);
    set_x(36, -76);
    set_x(37, 66);
    set_x(38, -101);
    set_x(39, 8);
    set_x(40, 58);
    set_x(41, 7);
    set_x(42, 26);
    set_x(43, 65);
    set_x(44, -4);
    set_x(45, -93);
    set_x(46, -92);
    set_x(47, -45);
    set_x(48, 73);
    set_x(49, -116);
    set_x(50, 99);
    set_x(51, -49);
    set_x(52, -5);
    set_x(53, -123);
    set_x(54, -19);
    set_x(55, 48);
    set_x(56, -54);
    set_x(57, -90);
    set_x(58, 74);
    set_x(59, 41);
    set_x(60, -29);
    set_x(61, 37);
    set_x(62, -73);
    set_x(63, -60);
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
    set_x(0, -20);
    set_x(1, 5);
    set_x(2, 44);
    set_x(3, 80);
    set_x(4, 111);
    set_x(5, -41);
    set_x(6, -111);
    set_x(7, -97);
    set_x(8, 40);
    set_x(9, 113);
    set_x(10, -119);
    set_x(11, -20);
    set_x(12, -14);
    set_x(13, 94);
    set_x(14, -103);
    set_x(15, -17);
    set_x(16, 84);
    set_x(17, -20);
    set_x(18, -10);
    set_x(19, 6);
    set_x(20, -46);
    set_x(21, -99);
    set_x(22, -124);
    set_x(23, 90);
    set_x(24, 40);
    set_x(25, -62);
    set_x(26, -72);
    set_x(27, 103);
    set_x(28, -26);
    set_x(29, -107);
    set_x(30, 0);
    set_x(31, -12);
    set_x(32, -93);
    set_x(33, -28);
    set_x(34, -62);
    set_x(35, -62);
    set_x(36, -43);
    set_x(37, 55);
    set_x(38, 37);
    set_x(39, -57);
    set_x(40, -56);
    set_x(41, 94);
    set_x(42, 30);
    set_x(43, -126);
    set_x(44, -72);
    set_x(45, -66);
    set_x(46, -56);
    set_x(47, -123);
    set_x(48, -23);
    set_x(49, 18);
    set_x(50, -7);
    set_x(51, -68);
    set_x(52, -2);
    set_x(53, -98);
    set_x(54, 55);
    set_x(55, 91);
    set_x(56, -111);
    set_x(57, -89);
    set_x(58, -51);
    set_x(59, -20);
    set_x(60, 107);
    set_x(61, -100);
    set_x(62, 20);
    set_x(63, -84);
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
    set_x(1, 0);
    set_x(2, 6);
    set_x(3, -31);
    set_x(4, -84);
    set_x(5, -115);
    set_x(6, 122);
    set_x(7, -37);
    set_x(8, -37);
    set_x(9, 25);
    set_x(10, 35);
    set_x(11, 98);
    set_x(12, 127);
    set_x(13, 99);
    set_x(14, -63);
    set_x(15, 87);
    set_x(16, 108);
    set_x(17, -31);
    set_x(18, -121);
    set_x(19, -34);
    set_x(20, 66);
    set_x(21, -15);
    set_x(22, 73);
    set_x(23, 11);
    set_x(24, -27);
    set_x(25, 20);
    set_x(26, -109);
    set_x(27, -85);
    set_x(28, -62);
    set_x(29, -68);
    set_x(30, -115);
    set_x(31, -3);
    set_x(32, 30);
    set_x(33, 111);
    set_x(34, -54);
    set_x(35, 18);
    set_x(36, -64);
    set_x(37, 56);
    set_x(38, 64);
    set_x(39, -119);
    set_x(40, -17);
    set_x(41, -77);
    set_x(42, -34);
    set_x(43, -120);
    set_x(44, -74);
    set_x(45, 94);
    set_x(46, 113);
    set_x(47, -103);
    set_x(48, 45);
    set_x(49, 5);
    set_x(50, -88);
    set_x(51, -51);
    set_x(52, -11);
    set_x(53, 45);
    set_x(54, -118);
    set_x(55, -123);
    set_x(56, 66);
    set_x(57, 106);
    set_x(58, -112);
    set_x(59, 67);
    set_x(60, -107);
    set_x(61, 13);
    set_x(62, -96);
    set_x(63, -124);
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
    set_x(0, 113);
    set_x(1, 51);
    set_x(2, 24);
    set_x(3, 0);
    set_x(4, -17);
    set_x(5, -99);
    set_x(6, -124);
    set_x(7, -18);
    set_x(8, 72);
    set_x(9, 79);
    set_x(10, 57);
    set_x(11, -26);
    set_x(12, -36);
    set_x(13, -24);
    set_x(14, 16);
    set_x(15, -81);
    set_x(16, 0);
    set_x(17, -2);
    set_x(18, 126);
    set_x(19, -100);
    set_x(20, -81);
    set_x(21, 76);
    set_x(22, -33);
    set_x(23, -79);
    set_x(24, 46);
    set_x(25, 105);
    set_x(26, -13);
    set_x(27, -3);
    set_x(28, 111);
    set_x(29, 86);
    set_x(30, 37);
    set_x(31, -49);
    set_x(32, 49);
    set_x(33, 114);
    set_x(34, 52);
    set_x(35, 13);
    set_x(36, -17);
    set_x(37, -110);
    set_x(38, -20);
    set_x(39, 62);
    set_x(40, -128);
    set_x(41, -78);
    set_x(42, 120);
    set_x(43, -57);
    set_x(44, 57);
    set_x(45, -5);
    set_x(46, 127);
    set_x(47, -57);
    set_x(48, 84);
    set_x(49, 42);
    set_x(50, -16);
    set_x(51, -64);
    set_x(52, -45);
    set_x(53, 123);
    set_x(54, -100);
    set_x(55, -44);
    set_x(56, -62);
    set_x(57, -119);
    set_x(58, 57);
    set_x(59, -110);
    set_x(60, 69);
    set_x(61, 105);
    set_x(62, -90);
    set_x(63, 9);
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
    set_x(0, -94);
    set_x(1, -17);
    set_x(2, -35);
    set_x(3, -65);
    set_x(4, 62);
    set_x(5, 74);
    set_x(6, 115);
    set_x(7, -63);
    set_x(8, -67);
    set_x(9, 66);
    set_x(10, -78);
    set_x(11, -12);
    set_x(12, -120);
    set_x(13, 116);
    set_x(14, -57);
    set_x(15, 78);
    set_x(16, -32);
    set_x(17, 44);
    set_x(18, 108);
    set_x(19, 92);
    set_x(20, 30);
    set_x(21, 51);
    set_x(22, -28);
    set_x(23, -65);
    set_x(24, 15);
    set_x(25, 75);
    set_x(26, -2);
    set_x(27, 16);
    set_x(28, -96);
    set_x(29, -101);
    set_x(30, 64);
    set_x(31, -101);
    set_x(32, -16);
    set_x(33, 63);
    set_x(34, -113);
    set_x(35, -82);
    set_x(36, -113);
    set_x(37, 64);
    set_x(38, -22);
    set_x(39, -113);
    set_x(40, 44);
    set_x(41, 60);
    set_x(42, -81);
    set_x(43, 9);
    set_x(44, 116);
    set_x(45, -85);
    set_x(46, -98);
    set_x(47, 92);
    set_x(48, 16);
    set_x(49, -68);
    set_x(50, 126);
    set_x(51, 9);
    set_x(52, 80);
    set_x(53, 17);
    set_x(54, 102);
    set_x(55, -47);
    set_x(56, -39);
    set_x(57, -114);
    set_x(58, 58);
    set_x(59, -76);
    set_x(60, -71);
    set_x(61, -64);
    set_x(62, -102);
    set_x(63, 74);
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
    set_x(0, 86);
    set_x(1, -41);
    set_x(2, -33);
    set_x(3, 91);
    set_x(4, 91);
    set_x(5, 105);
    set_x(6, -16);
    set_x(7, 85);
    set_x(8, 41);
    set_x(9, -100);
    set_x(10, 98);
    set_x(11, -69);
    set_x(12, 34);
    set_x(13, -82);
    set_x(14, -21);
    set_x(15, -73);
    set_x(16, 71);
    set_x(17, 76);
    set_x(18, 67);
    set_x(19, -94);
    set_x(20, 30);
    set_x(21, 77);
    set_x(22, -94);
    set_x(23, 24);
    set_x(24, -19);
    set_x(25, 82);
    set_x(26, -23);
    set_x(27, 81);
    set_x(28, -11);
    set_x(29, 119);
    set_x(30, 24);
    set_x(31, 92);
    set_x(32, -25);
    set_x(33, 77);
    set_x(34, -81);
    set_x(35, 2);
    set_x(36, -117);
    set_x(37, -53);
    set_x(38, 33);
    set_x(39, 99);
    set_x(40, -27);
    set_x(41, 77);
    set_x(42, -59);
    set_x(43, 88);
    set_x(44, -108);
    set_x(45, 12);
    set_x(46, 75);
    set_x(47, 112);
    set_x(48, -95);
    set_x(49, -32);
    set_x(50, 124);
    set_x(51, -14);
    set_x(52, -57);
    set_x(53, 13);
    set_x(54, -63);
    set_x(55, 117);
    set_x(56, 16);
    set_x(57, 70);
    set_x(58, -44);
    set_x(59, -59);
    set_x(60, -81);
    set_x(61, 58);
    set_x(62, 64);
    set_x(63, 93);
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
    set_x(0, -69);
    set_x(1, -49);
    set_x(2, 35);
    set_x(3, 31);
    set_x(4, -96);
    set_x(5, -80);
    set_x(6, 43);
    set_x(7, 9);
    set_x(8, 113);
    set_x(9, -95);
    set_x(10, -84);
    set_x(11, -22);
    set_x(12, 48);
    set_x(13, -5);
    set_x(14, -1);
    set_x(15, -80);
    set_x(16, -36);
    set_x(17, 119);
    set_x(18, 18);
    set_x(19, 50);
    set_x(20, -93);
    set_x(21, 7);
    set_x(22, 88);
    set_x(23, 12);
    set_x(24, -16);
    set_x(25, -58);
    set_x(26, -55);
    set_x(27, -63);
    set_x(28, -76);
    set_x(29, -42);
    set_x(30, -48);
    set_x(31, -16);
    set_x(32, -42);
    set_x(33, 44);
    set_x(34, 92);
    set_x(35, -42);
    set_x(36, -83);
    set_x(37, -113);
    set_x(38, 87);
    set_x(39, -72);
    set_x(40, 94);
    set_x(41, -94);
    set_x(42, -15);
    set_x(43, -15);
    set_x(44, -26);
    set_x(45, -40);
    set_x(46, -61);
    set_x(47, -83);
    set_x(48, -16);
    set_x(49, -34);
    set_x(50, -94);
    set_x(51, -56);
    set_x(52, -76);
    set_x(53, 72);
    set_x(54, 94);
    set_x(55, 79);
    set_x(56, 61);
    set_x(57, 76);
    set_x(58, 8);
    set_x(59, -8);
    set_x(60, 57);
    set_x(61, -89);
    set_x(62, 99);
    set_x(63, -69);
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
    set_x(0, 97);
    set_x(1, -60);
    set_x(2, 15);
    set_x(3, -109);
    set_x(4, -9);
    set_x(5, -99);
    set_x(6, 103);
    set_x(7, -109);
    set_x(8, 42);
    set_x(9, 38);
    set_x(10, 103);
    set_x(11, -98);
    set_x(12, 18);
    set_x(13, 19);
    set_x(14, -8);
    set_x(15, 78);
    set_x(16, -103);
    set_x(17, -44);
    set_x(18, -36);
    set_x(19, -20);
    set_x(20, 56);
    set_x(21, 97);
    set_x(22, 93);
    set_x(23, -26);
    set_x(24, -95);
    set_x(25, 118);
    set_x(26, -123);
    set_x(27, 39);
    set_x(28, 14);
    set_x(29, -74);
    set_x(30, 119);
    set_x(31, 38);
    set_x(32, 1);
    set_x(33, -83);
    set_x(34, -10);
    set_x(35, 8);
    set_x(36, -59);
    set_x(37, 63);
    set_x(38, -82);
    set_x(39, -54);
    set_x(40, 40);
    set_x(41, -99);
    set_x(42, 80);
    set_x(43, -77);
    set_x(44, 50);
    set_x(45, 93);
    set_x(46, -21);
    set_x(47, -5);
    set_x(48, 18);
    set_x(49, -75);
    set_x(50, 72);
    set_x(51, -76);
    set_x(52, 41);
    set_x(53, -69);
    set_x(54, 46);
    set_x(55, -88);
    set_x(56, 56);
    set_x(57, 119);
    set_x(58, 93);
    set_x(59, -6);
    set_x(60, 119);
    set_x(61, -73);
    set_x(62, -127);
    set_x(63, -23);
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
    set_x(0, 88);
    set_x(1, 12);
    set_x(2, -123);
    set_x(3, 81);
    set_x(4, -91);
    set_x(5, 94);
    set_x(6, -105);
    set_x(7, 40);
    set_x(8, 0);
    set_x(9, 97);
    set_x(10, -75);
    set_x(11, -128);
    set_x(12, 111);
    set_x(13, 54);
    set_x(14, 41);
    set_x(15, -16);
    set_x(16, -107);
    set_x(17, 60);
    set_x(18, -123);
    set_x(19, 86);
    set_x(20, -80);
    set_x(21, 121);
    set_x(22, -42);
    set_x(23, -69);
    set_x(24, -99);
    set_x(25, 9);
    set_x(26, -19);
    set_x(27, 1);
    set_x(28, -63);
    set_x(29, -6);
    set_x(30, -4);
    set_x(31, -69);
    set_x(32, -1);
    set_x(33, -48);
    set_x(34, -106);
    set_x(35, 47);
    set_x(36, -127);
    set_x(37, -73);
    set_x(38, -17);
    set_x(39, 29);
    set_x(40, 106);
    set_x(41, 47);
    set_x(42, -114);
    set_x(43, 120);
    set_x(44, 25);
    set_x(45, 40);
    set_x(46, 64);
    set_x(47, 8);
    set_x(48, 59);
    set_x(49, 58);
    set_x(50, -114);
    set_x(51, 90);
    set_x(52, 108);
    set_x(53, 28);
    set_x(54, 49);
    set_x(55, -75);
    set_x(56, 18);
    set_x(57, 21);
    set_x(58, 107);
    set_x(59, 97);
    set_x(60, -65);
    set_x(61, -95);
    set_x(62, -25);
    set_x(63, 1);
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
    set_x(0, -100);
    set_x(1, -50);
    set_x(2, -123);
    set_x(3, 26);
    set_x(4, -77);
    set_x(5, 127);
    set_x(6, -41);
    set_x(7, 46);
    set_x(8, 31);
    set_x(9, -22);
    set_x(10, -58);
    set_x(11, -92);
    set_x(12, -75);
    set_x(13, 17);
    set_x(14, 123);
    set_x(15, 24);
    set_x(16, 13);
    set_x(17, 115);
    set_x(18, 8);
    set_x(19, -36);
    set_x(20, 95);
    set_x(21, -110);
    set_x(22, 57);
    set_x(23, 3);
    set_x(24, -90);
    set_x(25, 105);
    set_x(26, 117);
    set_x(27, -82);
    set_x(28, 60);
    set_x(29, -118);
    set_x(30, 49);
    set_x(31, 38);
    set_x(32, 17);
    set_x(33, 45);
    set_x(34, -78);
    set_x(35, 91);
    set_x(36, -8);
    set_x(37, 1);
    set_x(38, -58);
    set_x(39, -92);
    set_x(40, 79);
    set_x(41, 51);
    set_x(42, -56);
    set_x(43, 12);
    set_x(44, -3);
    set_x(45, -98);
    set_x(46, 83);
    set_x(47, -2);
    set_x(48, -106);
    set_x(49, 38);
    set_x(50, -46);
    set_x(51, 74);
    set_x(52, 10);
    set_x(53, -69);
    set_x(54, -37);
    set_x(55, 19);
    set_x(56, -40);
    set_x(57, 116);
    set_x(58, -49);
    set_x(59, -73);
    set_x(60, -21);
    set_x(61, -53);
    set_x(62, -98);
    set_x(63, -41);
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
