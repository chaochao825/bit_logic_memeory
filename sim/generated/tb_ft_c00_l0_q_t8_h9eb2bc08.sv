`timescale 1ns/1ps
module tb_ft_c00_l0_q_t8_h9eb2bc08;
  localparam int XW = 8;
  localparam int ACCW = 32;
  localparam int N = 64;
  localparam int M = 16;
  logic signed [N*XW-1:0] i_x_flat;
  logic signed [M*ACCW-1:0] y_direct;
  logic signed [M*ACCW-1:0] y_pair;
  logic signed [M*ACCW-1:0] y_cse;

  ft_c00_l0_q_t8_h9eb2bc08_direct u_direct (
      .i_x_flat(i_x_flat),
      .o_y_flat(y_direct)
  );
  ft_c00_l0_q_t8_h9eb2bc08_copyneg u_pair (
      .i_x_flat(i_x_flat),
      .o_y_flat(y_pair)
  );
  ft_c00_l0_q_t8_h9eb2bc08_signed_cse u_cse (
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
            0: expected_y = 32'sd246;
            1: expected_y = 32'sd177;
            2: expected_y = 32'sd12;
            3: expected_y = 32'sd123;
            4: expected_y = 32'sd198;
            5: expected_y = -32'sd15;
            6: expected_y = -32'sd129;
            7: expected_y = 32'sd246;
            8: expected_y = -32'sd117;
            9: expected_y = -32'sd63;
            10: expected_y = -32'sd60;
            11: expected_y = 32'sd51;
            12: expected_y = -32'sd51;
            13: expected_y = -32'sd108;
            14: expected_y = 32'sd15;
            15: expected_y = -32'sd129;
            default: expected_y = '0;
          endcase
        end
        5: begin
          case (row)
            0: expected_y = -32'sd872;
            1: expected_y = -32'sd319;
            2: expected_y = -32'sd804;
            3: expected_y = 32'sd48;
            4: expected_y = 32'sd100;
            5: expected_y = -32'sd699;
            6: expected_y = -32'sd1024;
            7: expected_y = 32'sd178;
            8: expected_y = -32'sd410;
            9: expected_y = 32'sd280;
            10: expected_y = 32'sd766;
            11: expected_y = 32'sd276;
            12: expected_y = -32'sd605;
            13: expected_y = -32'sd225;
            14: expected_y = 32'sd798;
            15: expected_y = 32'sd617;
            default: expected_y = '0;
          endcase
        end
        6: begin
          case (row)
            0: expected_y = -32'sd668;
            1: expected_y = 32'sd342;
            2: expected_y = -32'sd160;
            3: expected_y = 32'sd177;
            4: expected_y = 32'sd398;
            5: expected_y = 32'sd493;
            6: expected_y = -32'sd435;
            7: expected_y = -32'sd779;
            8: expected_y = -32'sd469;
            9: expected_y = 32'sd470;
            10: expected_y = 32'sd417;
            11: expected_y = 32'sd133;
            12: expected_y = 32'sd128;
            13: expected_y = -32'sd531;
            14: expected_y = 32'sd141;
            15: expected_y = 32'sd1162;
            default: expected_y = '0;
          endcase
        end
        7: begin
          case (row)
            0: expected_y = -32'sd4;
            1: expected_y = -32'sd335;
            2: expected_y = 32'sd71;
            3: expected_y = -32'sd422;
            4: expected_y = -32'sd207;
            5: expected_y = -32'sd29;
            6: expected_y = 32'sd601;
            7: expected_y = -32'sd366;
            8: expected_y = -32'sd109;
            9: expected_y = -32'sd431;
            10: expected_y = -32'sd307;
            11: expected_y = 32'sd1056;
            12: expected_y = -32'sd393;
            13: expected_y = 32'sd137;
            14: expected_y = 32'sd569;
            15: expected_y = 32'sd221;
            default: expected_y = '0;
          endcase
        end
        8: begin
          case (row)
            0: expected_y = -32'sd909;
            1: expected_y = -32'sd1214;
            2: expected_y = -32'sd445;
            3: expected_y = 32'sd191;
            4: expected_y = 32'sd346;
            5: expected_y = -32'sd199;
            6: expected_y = 32'sd438;
            7: expected_y = -32'sd106;
            8: expected_y = -32'sd791;
            9: expected_y = 32'sd316;
            10: expected_y = 32'sd88;
            11: expected_y = 32'sd489;
            12: expected_y = -32'sd115;
            13: expected_y = -32'sd144;
            14: expected_y = -32'sd167;
            15: expected_y = -32'sd75;
            default: expected_y = '0;
          endcase
        end
        9: begin
          case (row)
            0: expected_y = -32'sd204;
            1: expected_y = -32'sd861;
            2: expected_y = -32'sd681;
            3: expected_y = -32'sd45;
            4: expected_y = 32'sd648;
            5: expected_y = -32'sd50;
            6: expected_y = 32'sd327;
            7: expected_y = -32'sd306;
            8: expected_y = -32'sd661;
            9: expected_y = -32'sd347;
            10: expected_y = 32'sd421;
            11: expected_y = 32'sd106;
            12: expected_y = 32'sd657;
            13: expected_y = 32'sd756;
            14: expected_y = -32'sd283;
            15: expected_y = 32'sd533;
            default: expected_y = '0;
          endcase
        end
        10: begin
          case (row)
            0: expected_y = 32'sd537;
            1: expected_y = -32'sd126;
            2: expected_y = 32'sd484;
            3: expected_y = 32'sd63;
            4: expected_y = 32'sd486;
            5: expected_y = -32'sd192;
            6: expected_y = 32'sd246;
            7: expected_y = 32'sd532;
            8: expected_y = 32'sd535;
            9: expected_y = -32'sd309;
            10: expected_y = -32'sd766;
            11: expected_y = 32'sd58;
            12: expected_y = -32'sd267;
            13: expected_y = 32'sd40;
            14: expected_y = -32'sd501;
            15: expected_y = -32'sd697;
            default: expected_y = '0;
          endcase
        end
        11: begin
          case (row)
            0: expected_y = -32'sd184;
            1: expected_y = -32'sd735;
            2: expected_y = 32'sd290;
            3: expected_y = -32'sd736;
            4: expected_y = -32'sd235;
            5: expected_y = -32'sd392;
            6: expected_y = 32'sd291;
            7: expected_y = 32'sd402;
            8: expected_y = 32'sd668;
            9: expected_y = 32'sd40;
            10: expected_y = -32'sd722;
            11: expected_y = -32'sd69;
            12: expected_y = -32'sd421;
            13: expected_y = 32'sd552;
            14: expected_y = -32'sd235;
            15: expected_y = 32'sd374;
            default: expected_y = '0;
          endcase
        end
        12: begin
          case (row)
            0: expected_y = 32'sd338;
            1: expected_y = 32'sd68;
            2: expected_y = 32'sd572;
            3: expected_y = 32'sd143;
            4: expected_y = -32'sd423;
            5: expected_y = -32'sd852;
            6: expected_y = -32'sd1228;
            7: expected_y = -32'sd391;
            8: expected_y = 32'sd145;
            9: expected_y = -32'sd461;
            10: expected_y = 32'sd687;
            11: expected_y = -32'sd328;
            12: expected_y = 32'sd778;
            13: expected_y = -32'sd516;
            14: expected_y = 32'sd524;
            15: expected_y = 32'sd1236;
            default: expected_y = '0;
          endcase
        end
        13: begin
          case (row)
            0: expected_y = -32'sd78;
            1: expected_y = 32'sd178;
            2: expected_y = 32'sd453;
            3: expected_y = 32'sd95;
            4: expected_y = -32'sd322;
            5: expected_y = 32'sd421;
            6: expected_y = 32'sd558;
            7: expected_y = 32'sd431;
            8: expected_y = -32'sd1107;
            9: expected_y = 32'sd156;
            10: expected_y = -32'sd217;
            11: expected_y = -32'sd84;
            12: expected_y = 32'sd702;
            13: expected_y = -32'sd488;
            14: expected_y = 32'sd225;
            15: expected_y = 32'sd128;
            default: expected_y = '0;
          endcase
        end
        14: begin
          case (row)
            0: expected_y = -32'sd147;
            1: expected_y = -32'sd460;
            2: expected_y = -32'sd131;
            3: expected_y = -32'sd497;
            4: expected_y = 32'sd413;
            5: expected_y = -32'sd433;
            6: expected_y = -32'sd108;
            7: expected_y = 32'sd98;
            8: expected_y = 32'sd698;
            9: expected_y = 32'sd393;
            10: expected_y = 32'sd643;
            11: expected_y = -32'sd154;
            12: expected_y = 32'sd241;
            13: expected_y = -32'sd334;
            14: expected_y = 32'sd92;
            15: expected_y = 32'sd128;
            default: expected_y = '0;
          endcase
        end
        15: begin
          case (row)
            0: expected_y = 32'sd202;
            1: expected_y = 32'sd490;
            2: expected_y = 32'sd582;
            3: expected_y = 32'sd431;
            4: expected_y = 32'sd157;
            5: expected_y = 32'sd347;
            6: expected_y = 32'sd439;
            7: expected_y = 32'sd727;
            8: expected_y = 32'sd47;
            9: expected_y = 32'sd37;
            10: expected_y = -32'sd57;
            11: expected_y = 32'sd264;
            12: expected_y = 32'sd28;
            13: expected_y = 32'sd326;
            14: expected_y = 32'sd225;
            15: expected_y = 32'sd75;
            default: expected_y = '0;
          endcase
        end
        16: begin
          case (row)
            0: expected_y = -32'sd473;
            1: expected_y = 32'sd572;
            2: expected_y = -32'sd405;
            3: expected_y = -32'sd1;
            4: expected_y = -32'sd450;
            5: expected_y = 32'sd409;
            6: expected_y = 32'sd456;
            7: expected_y = -32'sd286;
            8: expected_y = 32'sd811;
            9: expected_y = 32'sd622;
            10: expected_y = 32'sd117;
            11: expected_y = -32'sd458;
            12: expected_y = 32'sd47;
            13: expected_y = -32'sd534;
            14: expected_y = 32'sd459;
            15: expected_y = -32'sd349;
            default: expected_y = '0;
          endcase
        end
        17: begin
          case (row)
            0: expected_y = -32'sd287;
            1: expected_y = 32'sd383;
            2: expected_y = -32'sd726;
            3: expected_y = -32'sd357;
            4: expected_y = -32'sd869;
            5: expected_y = 32'sd39;
            6: expected_y = -32'sd136;
            7: expected_y = -32'sd678;
            8: expected_y = -32'sd866;
            9: expected_y = 32'sd54;
            10: expected_y = -32'sd1069;
            11: expected_y = 32'sd99;
            12: expected_y = -32'sd267;
            13: expected_y = -32'sd576;
            14: expected_y = 32'sd121;
            15: expected_y = 32'sd58;
            default: expected_y = '0;
          endcase
        end
        18: begin
          case (row)
            0: expected_y = -32'sd593;
            1: expected_y = 32'sd139;
            2: expected_y = 32'sd123;
            3: expected_y = 32'sd433;
            4: expected_y = 32'sd392;
            5: expected_y = 32'sd875;
            6: expected_y = 32'sd154;
            7: expected_y = 32'sd278;
            8: expected_y = -32'sd517;
            9: expected_y = 32'sd720;
            10: expected_y = 32'sd478;
            11: expected_y = 32'sd162;
            12: expected_y = -32'sd11;
            13: expected_y = -32'sd362;
            14: expected_y = -32'sd474;
            15: expected_y = -32'sd435;
            default: expected_y = '0;
          endcase
        end
        19: begin
          case (row)
            0: expected_y = 32'sd294;
            1: expected_y = 32'sd356;
            2: expected_y = -32'sd402;
            3: expected_y = -32'sd365;
            4: expected_y = -32'sd38;
            5: expected_y = -32'sd572;
            6: expected_y = 32'sd634;
            7: expected_y = 32'sd257;
            8: expected_y = 32'sd634;
            9: expected_y = 32'sd122;
            10: expected_y = -32'sd104;
            11: expected_y = 32'sd454;
            12: expected_y = -32'sd730;
            13: expected_y = 32'sd39;
            14: expected_y = 32'sd337;
            15: expected_y = -32'sd93;
            default: expected_y = '0;
          endcase
        end
        20: begin
          case (row)
            0: expected_y = -32'sd576;
            1: expected_y = 32'sd237;
            2: expected_y = 32'sd255;
            3: expected_y = 32'sd450;
            4: expected_y = -32'sd847;
            5: expected_y = -32'sd30;
            6: expected_y = -32'sd934;
            7: expected_y = -32'sd557;
            8: expected_y = 32'sd149;
            9: expected_y = 32'sd258;
            10: expected_y = 32'sd237;
            11: expected_y = 32'sd1238;
            12: expected_y = -32'sd215;
            13: expected_y = -32'sd1361;
            14: expected_y = -32'sd148;
            15: expected_y = 32'sd280;
            default: expected_y = '0;
          endcase
        end
        21: begin
          case (row)
            0: expected_y = -32'sd412;
            1: expected_y = -32'sd331;
            2: expected_y = 32'sd976;
            3: expected_y = -32'sd231;
            4: expected_y = 32'sd892;
            5: expected_y = 32'sd279;
            6: expected_y = 32'sd216;
            7: expected_y = -32'sd211;
            8: expected_y = -32'sd494;
            9: expected_y = 32'sd1053;
            10: expected_y = -32'sd184;
            11: expected_y = -32'sd369;
            12: expected_y = 32'sd191;
            13: expected_y = -32'sd788;
            14: expected_y = 32'sd61;
            15: expected_y = -32'sd55;
            default: expected_y = '0;
          endcase
        end
        22: begin
          case (row)
            0: expected_y = -32'sd623;
            1: expected_y = -32'sd24;
            2: expected_y = 32'sd294;
            3: expected_y = 32'sd1133;
            4: expected_y = -32'sd219;
            5: expected_y = 32'sd91;
            6: expected_y = -32'sd1037;
            7: expected_y = 32'sd253;
            8: expected_y = 32'sd441;
            9: expected_y = 32'sd307;
            10: expected_y = 32'sd456;
            11: expected_y = 32'sd37;
            12: expected_y = -32'sd326;
            13: expected_y = -32'sd427;
            14: expected_y = 32'sd443;
            15: expected_y = 32'sd358;
            default: expected_y = '0;
          endcase
        end
        23: begin
          case (row)
            0: expected_y = -32'sd166;
            1: expected_y = -32'sd179;
            2: expected_y = -32'sd208;
            3: expected_y = 32'sd37;
            4: expected_y = 32'sd460;
            5: expected_y = 32'sd440;
            6: expected_y = -32'sd30;
            7: expected_y = 32'sd19;
            8: expected_y = -32'sd125;
            9: expected_y = 32'sd681;
            10: expected_y = -32'sd391;
            11: expected_y = -32'sd310;
            12: expected_y = -32'sd72;
            13: expected_y = 32'sd554;
            14: expected_y = 32'sd275;
            15: expected_y = 32'sd38;
            default: expected_y = '0;
          endcase
        end
        24: begin
          case (row)
            0: expected_y = -32'sd781;
            1: expected_y = -32'sd303;
            2: expected_y = 32'sd1168;
            3: expected_y = -32'sd335;
            4: expected_y = 32'sd207;
            5: expected_y = 32'sd448;
            6: expected_y = 32'sd385;
            7: expected_y = -32'sd807;
            8: expected_y = -32'sd241;
            9: expected_y = -32'sd485;
            10: expected_y = -32'sd744;
            11: expected_y = -32'sd281;
            12: expected_y = 32'sd358;
            13: expected_y = 32'sd133;
            14: expected_y = -32'sd397;
            15: expected_y = -32'sd587;
            default: expected_y = '0;
          endcase
        end
        25: begin
          case (row)
            0: expected_y = -32'sd549;
            1: expected_y = 32'sd259;
            2: expected_y = -32'sd105;
            3: expected_y = -32'sd984;
            4: expected_y = -32'sd17;
            5: expected_y = 32'sd238;
            6: expected_y = 32'sd930;
            7: expected_y = 32'sd393;
            8: expected_y = -32'sd121;
            9: expected_y = 32'sd362;
            10: expected_y = 32'sd238;
            11: expected_y = 32'sd32;
            12: expected_y = 32'sd27;
            13: expected_y = 32'sd455;
            14: expected_y = -32'sd169;
            15: expected_y = 32'sd124;
            default: expected_y = '0;
          endcase
        end
        26: begin
          case (row)
            0: expected_y = -32'sd415;
            1: expected_y = 32'sd173;
            2: expected_y = -32'sd142;
            3: expected_y = -32'sd239;
            4: expected_y = -32'sd47;
            5: expected_y = 32'sd570;
            6: expected_y = -32'sd178;
            7: expected_y = -32'sd576;
            8: expected_y = -32'sd327;
            9: expected_y = -32'sd326;
            10: expected_y = -32'sd936;
            11: expected_y = -32'sd77;
            12: expected_y = 32'sd152;
            13: expected_y = 32'sd281;
            14: expected_y = -32'sd355;
            15: expected_y = -32'sd653;
            default: expected_y = '0;
          endcase
        end
        27: begin
          case (row)
            0: expected_y = -32'sd9;
            1: expected_y = -32'sd580;
            2: expected_y = 32'sd226;
            3: expected_y = -32'sd380;
            4: expected_y = -32'sd34;
            5: expected_y = -32'sd352;
            6: expected_y = 32'sd390;
            7: expected_y = -32'sd665;
            8: expected_y = -32'sd71;
            9: expected_y = -32'sd57;
            10: expected_y = -32'sd510;
            11: expected_y = 32'sd805;
            12: expected_y = -32'sd475;
            13: expected_y = 32'sd161;
            14: expected_y = 32'sd701;
            15: expected_y = -32'sd244;
            default: expected_y = '0;
          endcase
        end
        28: begin
          case (row)
            0: expected_y = -32'sd461;
            1: expected_y = -32'sd340;
            2: expected_y = -32'sd13;
            3: expected_y = -32'sd236;
            4: expected_y = -32'sd293;
            5: expected_y = -32'sd448;
            6: expected_y = 32'sd1039;
            7: expected_y = -32'sd239;
            8: expected_y = 32'sd157;
            9: expected_y = -32'sd81;
            10: expected_y = -32'sd293;
            11: expected_y = 32'sd422;
            12: expected_y = -32'sd772;
            13: expected_y = 32'sd520;
            14: expected_y = -32'sd69;
            15: expected_y = 32'sd120;
            default: expected_y = '0;
          endcase
        end
        29: begin
          case (row)
            0: expected_y = 32'sd437;
            1: expected_y = -32'sd255;
            2: expected_y = 32'sd514;
            3: expected_y = -32'sd35;
            4: expected_y = 32'sd74;
            5: expected_y = -32'sd594;
            6: expected_y = -32'sd194;
            7: expected_y = 32'sd113;
            8: expected_y = 32'sd27;
            9: expected_y = -32'sd554;
            10: expected_y = -32'sd36;
            11: expected_y = -32'sd61;
            12: expected_y = 32'sd169;
            13: expected_y = 32'sd243;
            14: expected_y = 32'sd138;
            15: expected_y = 32'sd2;
            default: expected_y = '0;
          endcase
        end
        30: begin
          case (row)
            0: expected_y = -32'sd453;
            1: expected_y = -32'sd399;
            2: expected_y = 32'sd445;
            3: expected_y = 32'sd160;
            4: expected_y = -32'sd140;
            5: expected_y = -32'sd28;
            6: expected_y = 32'sd484;
            7: expected_y = -32'sd217;
            8: expected_y = -32'sd422;
            9: expected_y = -32'sd1196;
            10: expected_y = 32'sd196;
            11: expected_y = 32'sd893;
            12: expected_y = -32'sd411;
            13: expected_y = 32'sd198;
            14: expected_y = -32'sd264;
            15: expected_y = 32'sd305;
            default: expected_y = '0;
          endcase
        end
        31: begin
          case (row)
            0: expected_y = -32'sd818;
            1: expected_y = 32'sd166;
            2: expected_y = -32'sd380;
            3: expected_y = -32'sd295;
            4: expected_y = -32'sd690;
            5: expected_y = 32'sd98;
            6: expected_y = 32'sd367;
            7: expected_y = -32'sd752;
            8: expected_y = 32'sd281;
            9: expected_y = -32'sd596;
            10: expected_y = 32'sd770;
            11: expected_y = 32'sd1208;
            12: expected_y = 32'sd219;
            13: expected_y = -32'sd273;
            14: expected_y = 32'sd151;
            15: expected_y = 32'sd750;
            default: expected_y = '0;
          endcase
        end
        32: begin
          case (row)
            0: expected_y = 32'sd603;
            1: expected_y = -32'sd165;
            2: expected_y = 32'sd277;
            3: expected_y = 32'sd16;
            4: expected_y = -32'sd41;
            5: expected_y = 32'sd522;
            6: expected_y = 32'sd944;
            7: expected_y = 32'sd498;
            8: expected_y = -32'sd596;
            9: expected_y = -32'sd738;
            10: expected_y = -32'sd579;
            11: expected_y = -32'sd47;
            12: expected_y = 32'sd246;
            13: expected_y = 32'sd194;
            14: expected_y = -32'sd617;
            15: expected_y = -32'sd840;
            default: expected_y = '0;
          endcase
        end
        33: begin
          case (row)
            0: expected_y = 32'sd206;
            1: expected_y = 32'sd388;
            2: expected_y = -32'sd73;
            3: expected_y = -32'sd236;
            4: expected_y = -32'sd503;
            5: expected_y = 32'sd438;
            6: expected_y = 32'sd45;
            7: expected_y = -32'sd168;
            8: expected_y = 32'sd45;
            9: expected_y = -32'sd182;
            10: expected_y = -32'sd520;
            11: expected_y = 32'sd100;
            12: expected_y = 32'sd60;
            13: expected_y = 32'sd657;
            14: expected_y = -32'sd261;
            15: expected_y = -32'sd712;
            default: expected_y = '0;
          endcase
        end
        34: begin
          case (row)
            0: expected_y = -32'sd373;
            1: expected_y = 32'sd4;
            2: expected_y = 32'sd1070;
            3: expected_y = 32'sd5;
            4: expected_y = -32'sd325;
            5: expected_y = -32'sd1071;
            6: expected_y = -32'sd125;
            7: expected_y = -32'sd85;
            8: expected_y = 32'sd185;
            9: expected_y = 32'sd311;
            10: expected_y = -32'sd166;
            11: expected_y = -32'sd138;
            12: expected_y = -32'sd305;
            13: expected_y = 32'sd17;
            14: expected_y = -32'sd39;
            15: expected_y = 32'sd106;
            default: expected_y = '0;
          endcase
        end
        35: begin
          case (row)
            0: expected_y = 32'sd456;
            1: expected_y = -32'sd224;
            2: expected_y = 32'sd1;
            3: expected_y = -32'sd283;
            4: expected_y = -32'sd494;
            5: expected_y = -32'sd827;
            6: expected_y = 32'sd57;
            7: expected_y = 32'sd224;
            8: expected_y = 32'sd529;
            9: expected_y = 32'sd49;
            10: expected_y = -32'sd395;
            11: expected_y = -32'sd115;
            12: expected_y = -32'sd320;
            13: expected_y = -32'sd618;
            14: expected_y = 32'sd128;
            15: expected_y = 32'sd478;
            default: expected_y = '0;
          endcase
        end
        36: begin
          case (row)
            0: expected_y = 32'sd5;
            1: expected_y = -32'sd136;
            2: expected_y = 32'sd277;
            3: expected_y = -32'sd50;
            4: expected_y = 32'sd292;
            5: expected_y = -32'sd195;
            6: expected_y = -32'sd920;
            7: expected_y = -32'sd1090;
            8: expected_y = 32'sd327;
            9: expected_y = 32'sd671;
            10: expected_y = 32'sd378;
            11: expected_y = 32'sd141;
            12: expected_y = 32'sd97;
            13: expected_y = -32'sd1269;
            14: expected_y = 32'sd469;
            15: expected_y = 32'sd739;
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
    set_x(4, -57);
    set_x(5, 0);
    set_x(6, 0);
    set_x(7, -120);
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
    set_x(27, -72);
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
    set_x(54, 69);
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
    set_x(0, -63);
    set_x(1, -69);
    set_x(2, 89);
    set_x(3, 93);
    set_x(4, -31);
    set_x(5, -51);
    set_x(6, -27);
    set_x(7, -10);
    set_x(8, 103);
    set_x(9, -93);
    set_x(10, 2);
    set_x(11, -102);
    set_x(12, 18);
    set_x(13, -124);
    set_x(14, 95);
    set_x(15, 40);
    set_x(16, 107);
    set_x(17, -121);
    set_x(18, -67);
    set_x(19, -24);
    set_x(20, -29);
    set_x(21, -51);
    set_x(22, -96);
    set_x(23, -8);
    set_x(24, 94);
    set_x(25, -117);
    set_x(26, 89);
    set_x(27, -73);
    set_x(28, -3);
    set_x(29, -103);
    set_x(30, -101);
    set_x(31, -82);
    set_x(32, -67);
    set_x(33, -42);
    set_x(34, -112);
    set_x(35, -80);
    set_x(36, -103);
    set_x(37, -36);
    set_x(38, -63);
    set_x(39, -33);
    set_x(40, 94);
    set_x(41, 64);
    set_x(42, 109);
    set_x(43, 109);
    set_x(44, 35);
    set_x(45, -39);
    set_x(46, 52);
    set_x(47, -21);
    set_x(48, 12);
    set_x(49, -121);
    set_x(50, -4);
    set_x(51, 91);
    set_x(52, -96);
    set_x(53, 83);
    set_x(54, 108);
    set_x(55, 70);
    set_x(56, -35);
    set_x(57, -5);
    set_x(58, -88);
    set_x(59, 5);
    set_x(60, -30);
    set_x(61, -52);
    set_x(62, 67);
    set_x(63, 106);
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
    set_x(0, -51);
    set_x(1, -46);
    set_x(2, 115);
    set_x(3, 33);
    set_x(4, -44);
    set_x(5, 60);
    set_x(6, -95);
    set_x(7, -53);
    set_x(8, -65);
    set_x(9, 18);
    set_x(10, -23);
    set_x(11, 67);
    set_x(12, 9);
    set_x(13, 53);
    set_x(14, 67);
    set_x(15, -108);
    set_x(16, -44);
    set_x(17, -68);
    set_x(18, 69);
    set_x(19, -57);
    set_x(20, -116);
    set_x(21, 86);
    set_x(22, -118);
    set_x(23, 46);
    set_x(24, 113);
    set_x(25, 22);
    set_x(26, 95);
    set_x(27, 124);
    set_x(28, -104);
    set_x(29, -66);
    set_x(30, -85);
    set_x(31, -78);
    set_x(32, 9);
    set_x(33, 22);
    set_x(34, -34);
    set_x(35, -70);
    set_x(36, -101);
    set_x(37, -67);
    set_x(38, -86);
    set_x(39, 74);
    set_x(40, -117);
    set_x(41, 44);
    set_x(42, 35);
    set_x(43, 83);
    set_x(44, 9);
    set_x(45, -106);
    set_x(46, -103);
    set_x(47, 17);
    set_x(48, 4);
    set_x(49, 73);
    set_x(50, 20);
    set_x(51, -21);
    set_x(52, -28);
    set_x(53, -111);
    set_x(54, -35);
    set_x(55, -83);
    set_x(56, 108);
    set_x(57, -69);
    set_x(58, 116);
    set_x(59, 50);
    set_x(60, -54);
    set_x(61, -46);
    set_x(62, -24);
    set_x(63, -73);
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
    set_x(0, -38);
    set_x(1, -59);
    set_x(2, -10);
    set_x(3, -17);
    set_x(4, 33);
    set_x(5, -100);
    set_x(6, 115);
    set_x(7, -107);
    set_x(8, -67);
    set_x(9, -77);
    set_x(10, -118);
    set_x(11, -58);
    set_x(12, 84);
    set_x(13, -87);
    set_x(14, -73);
    set_x(15, 56);
    set_x(16, -128);
    set_x(17, -63);
    set_x(18, 48);
    set_x(19, -87);
    set_x(20, 56);
    set_x(21, -116);
    set_x(22, 43);
    set_x(23, -15);
    set_x(24, -24);
    set_x(25, -66);
    set_x(26, 35);
    set_x(27, 95);
    set_x(28, -73);
    set_x(29, 117);
    set_x(30, 21);
    set_x(31, -24);
    set_x(32, 27);
    set_x(33, 54);
    set_x(34, 37);
    set_x(35, 74);
    set_x(36, 122);
    set_x(37, -98);
    set_x(38, -52);
    set_x(39, -77);
    set_x(40, -88);
    set_x(41, -15);
    set_x(42, 56);
    set_x(43, 15);
    set_x(44, -54);
    set_x(45, -94);
    set_x(46, -115);
    set_x(47, 48);
    set_x(48, -25);
    set_x(49, -112);
    set_x(50, -53);
    set_x(51, -111);
    set_x(52, 29);
    set_x(53, -109);
    set_x(54, -102);
    set_x(55, -122);
    set_x(56, 47);
    set_x(57, -76);
    set_x(58, 21);
    set_x(59, 112);
    set_x(60, 41);
    set_x(61, -15);
    set_x(62, 91);
    set_x(63, -111);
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
    set_x(0, 102);
    set_x(1, 106);
    set_x(2, 41);
    set_x(3, 98);
    set_x(4, 20);
    set_x(5, -26);
    set_x(6, -7);
    set_x(7, -11);
    set_x(8, 28);
    set_x(9, 41);
    set_x(10, 84);
    set_x(11, -15);
    set_x(12, 15);
    set_x(13, -7);
    set_x(14, -37);
    set_x(15, -78);
    set_x(16, 61);
    set_x(17, -110);
    set_x(18, 114);
    set_x(19, -93);
    set_x(20, -24);
    set_x(21, -21);
    set_x(22, 127);
    set_x(23, -92);
    set_x(24, 120);
    set_x(25, -77);
    set_x(26, 127);
    set_x(27, 25);
    set_x(28, -64);
    set_x(29, -111);
    set_x(30, -90);
    set_x(31, -91);
    set_x(32, 118);
    set_x(33, -106);
    set_x(34, 36);
    set_x(35, 39);
    set_x(36, 24);
    set_x(37, 45);
    set_x(38, -71);
    set_x(39, 21);
    set_x(40, 62);
    set_x(41, 79);
    set_x(42, 74);
    set_x(43, 54);
    set_x(44, 89);
    set_x(45, 67);
    set_x(46, 32);
    set_x(47, 106);
    set_x(48, -27);
    set_x(49, -119);
    set_x(50, 123);
    set_x(51, 49);
    set_x(52, -112);
    set_x(53, 82);
    set_x(54, -117);
    set_x(55, -31);
    set_x(56, -62);
    set_x(57, -124);
    set_x(58, 28);
    set_x(59, -26);
    set_x(60, -4);
    set_x(61, -88);
    set_x(62, -113);
    set_x(63, -45);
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
    set_x(0, 102);
    set_x(1, -91);
    set_x(2, 96);
    set_x(3, 117);
    set_x(4, -105);
    set_x(5, 112);
    set_x(6, 67);
    set_x(7, 107);
    set_x(8, -47);
    set_x(9, 114);
    set_x(10, 106);
    set_x(11, 59);
    set_x(12, -121);
    set_x(13, 68);
    set_x(14, -45);
    set_x(15, 113);
    set_x(16, -2);
    set_x(17, -85);
    set_x(18, -40);
    set_x(19, -32);
    set_x(20, 29);
    set_x(21, -86);
    set_x(22, 66);
    set_x(23, -79);
    set_x(24, 46);
    set_x(25, 2);
    set_x(26, 7);
    set_x(27, 8);
    set_x(28, -13);
    set_x(29, -120);
    set_x(30, -36);
    set_x(31, 123);
    set_x(32, -40);
    set_x(33, 71);
    set_x(34, 114);
    set_x(35, 83);
    set_x(36, -25);
    set_x(37, -39);
    set_x(38, -33);
    set_x(39, 15);
    set_x(40, -106);
    set_x(41, 115);
    set_x(42, -80);
    set_x(43, 109);
    set_x(44, -93);
    set_x(45, 110);
    set_x(46, -9);
    set_x(47, -91);
    set_x(48, 58);
    set_x(49, 78);
    set_x(50, 66);
    set_x(51, -49);
    set_x(52, 52);
    set_x(53, 98);
    set_x(54, -105);
    set_x(55, -49);
    set_x(56, -58);
    set_x(57, -65);
    set_x(58, 106);
    set_x(59, 126);
    set_x(60, -105);
    set_x(61, -74);
    set_x(62, 24);
    set_x(63, -27);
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
    set_x(0, -104);
    set_x(1, 17);
    set_x(2, 124);
    set_x(3, -41);
    set_x(4, 54);
    set_x(5, -100);
    set_x(6, 78);
    set_x(7, -98);
    set_x(8, -79);
    set_x(9, -18);
    set_x(10, -32);
    set_x(11, -10);
    set_x(12, -86);
    set_x(13, 53);
    set_x(14, -124);
    set_x(15, 22);
    set_x(16, 49);
    set_x(17, -123);
    set_x(18, -3);
    set_x(19, 126);
    set_x(20, 59);
    set_x(21, -82);
    set_x(22, 115);
    set_x(23, 53);
    set_x(24, -79);
    set_x(25, 2);
    set_x(26, 61);
    set_x(27, -63);
    set_x(28, 14);
    set_x(29, 114);
    set_x(30, -58);
    set_x(31, -52);
    set_x(32, 33);
    set_x(33, -99);
    set_x(34, -102);
    set_x(35, 118);
    set_x(36, 115);
    set_x(37, -62);
    set_x(38, -73);
    set_x(39, 3);
    set_x(40, 28);
    set_x(41, 14);
    set_x(42, 2);
    set_x(43, -16);
    set_x(44, 125);
    set_x(45, 33);
    set_x(46, -128);
    set_x(47, 66);
    set_x(48, 79);
    set_x(49, -23);
    set_x(50, 122);
    set_x(51, 42);
    set_x(52, 102);
    set_x(53, -114);
    set_x(54, -91);
    set_x(55, 33);
    set_x(56, 110);
    set_x(57, -105);
    set_x(58, 101);
    set_x(59, -34);
    set_x(60, 105);
    set_x(61, 100);
    set_x(62, -56);
    set_x(63, 85);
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
    set_x(1, 19);
    set_x(2, -88);
    set_x(3, -49);
    set_x(4, 41);
    set_x(5, -33);
    set_x(6, 72);
    set_x(7, 108);
    set_x(8, 2);
    set_x(9, 111);
    set_x(10, 51);
    set_x(11, 29);
    set_x(12, -67);
    set_x(13, 120);
    set_x(14, -79);
    set_x(15, 12);
    set_x(16, -44);
    set_x(17, -26);
    set_x(18, 104);
    set_x(19, 108);
    set_x(20, 111);
    set_x(21, -52);
    set_x(22, -7);
    set_x(23, -13);
    set_x(24, 29);
    set_x(25, -121);
    set_x(26, 118);
    set_x(27, 109);
    set_x(28, 52);
    set_x(29, -27);
    set_x(30, 60);
    set_x(31, 90);
    set_x(32, 119);
    set_x(33, 108);
    set_x(34, -16);
    set_x(35, -14);
    set_x(36, -101);
    set_x(37, -25);
    set_x(38, 11);
    set_x(39, -105);
    set_x(40, 71);
    set_x(41, 55);
    set_x(42, -29);
    set_x(43, 55);
    set_x(44, 62);
    set_x(45, -105);
    set_x(46, -48);
    set_x(47, 10);
    set_x(48, 61);
    set_x(49, -77);
    set_x(50, 38);
    set_x(51, -98);
    set_x(52, 110);
    set_x(53, -95);
    set_x(54, 8);
    set_x(55, -15);
    set_x(56, -111);
    set_x(57, 45);
    set_x(58, 83);
    set_x(59, -41);
    set_x(60, 25);
    set_x(61, -6);
    set_x(62, -28);
    set_x(63, 114);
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
    set_x(0, 29);
    set_x(1, -85);
    set_x(2, -118);
    set_x(3, -60);
    set_x(4, -12);
    set_x(5, -13);
    set_x(6, 71);
    set_x(7, 54);
    set_x(8, 27);
    set_x(9, -74);
    set_x(10, -46);
    set_x(11, -79);
    set_x(12, 19);
    set_x(13, -60);
    set_x(14, 122);
    set_x(15, -51);
    set_x(16, -69);
    set_x(17, -126);
    set_x(18, -57);
    set_x(19, -115);
    set_x(20, -30);
    set_x(21, 101);
    set_x(22, 59);
    set_x(23, 73);
    set_x(24, 121);
    set_x(25, 27);
    set_x(26, 6);
    set_x(27, -2);
    set_x(28, -27);
    set_x(29, -93);
    set_x(30, 49);
    set_x(31, -17);
    set_x(32, -12);
    set_x(33, -80);
    set_x(34, -13);
    set_x(35, -95);
    set_x(36, 63);
    set_x(37, -10);
    set_x(38, 104);
    set_x(39, -90);
    set_x(40, -109);
    set_x(41, 125);
    set_x(42, 107);
    set_x(43, 118);
    set_x(44, 126);
    set_x(45, 47);
    set_x(46, -109);
    set_x(47, 20);
    set_x(48, 115);
    set_x(49, -77);
    set_x(50, 47);
    set_x(51, -47);
    set_x(52, 54);
    set_x(53, -23);
    set_x(54, -10);
    set_x(55, -50);
    set_x(56, 31);
    set_x(57, 39);
    set_x(58, -38);
    set_x(59, 46);
    set_x(60, 120);
    set_x(61, -94);
    set_x(62, 9);
    set_x(63, -109);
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
    set_x(1, -98);
    set_x(2, 28);
    set_x(3, -7);
    set_x(4, -14);
    set_x(5, 33);
    set_x(6, -36);
    set_x(7, 6);
    set_x(8, 45);
    set_x(9, -96);
    set_x(10, -84);
    set_x(11, 98);
    set_x(12, -82);
    set_x(13, 9);
    set_x(14, -66);
    set_x(15, -103);
    set_x(16, -26);
    set_x(17, 83);
    set_x(18, -43);
    set_x(19, -3);
    set_x(20, -42);
    set_x(21, 72);
    set_x(22, -26);
    set_x(23, -43);
    set_x(24, -17);
    set_x(25, 14);
    set_x(26, 18);
    set_x(27, 91);
    set_x(28, -105);
    set_x(29, -114);
    set_x(30, -2);
    set_x(31, -21);
    set_x(32, 99);
    set_x(33, -59);
    set_x(34, 65);
    set_x(35, -98);
    set_x(36, 74);
    set_x(37, -124);
    set_x(38, 54);
    set_x(39, -59);
    set_x(40, 13);
    set_x(41, 116);
    set_x(42, 49);
    set_x(43, -52);
    set_x(44, 95);
    set_x(45, 48);
    set_x(46, 61);
    set_x(47, 13);
    set_x(48, -9);
    set_x(49, 6);
    set_x(50, 102);
    set_x(51, 99);
    set_x(52, 59);
    set_x(53, 9);
    set_x(54, 88);
    set_x(55, -75);
    set_x(56, -34);
    set_x(57, -84);
    set_x(58, 20);
    set_x(59, 34);
    set_x(60, -114);
    set_x(61, 44);
    set_x(62, -10);
    set_x(63, -121);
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
    set_x(0, -67);
    set_x(1, 20);
    set_x(2, 12);
    set_x(3, 113);
    set_x(4, -86);
    set_x(5, -67);
    set_x(6, 81);
    set_x(7, 45);
    set_x(8, 94);
    set_x(9, 102);
    set_x(10, 18);
    set_x(11, 97);
    set_x(12, -34);
    set_x(13, -67);
    set_x(14, -27);
    set_x(15, -107);
    set_x(16, 123);
    set_x(17, -26);
    set_x(18, 41);
    set_x(19, -60);
    set_x(20, 78);
    set_x(21, 30);
    set_x(22, -32);
    set_x(23, 70);
    set_x(24, 118);
    set_x(25, -45);
    set_x(26, -35);
    set_x(27, -128);
    set_x(28, -55);
    set_x(29, -30);
    set_x(30, -83);
    set_x(31, 90);
    set_x(32, 55);
    set_x(33, -85);
    set_x(34, 88);
    set_x(35, 88);
    set_x(36, -97);
    set_x(37, -10);
    set_x(38, 40);
    set_x(39, -87);
    set_x(40, 17);
    set_x(41, 126);
    set_x(42, -44);
    set_x(43, 11);
    set_x(44, -20);
    set_x(45, -5);
    set_x(46, -9);
    set_x(47, 20);
    set_x(48, -9);
    set_x(49, 33);
    set_x(50, 93);
    set_x(51, -15);
    set_x(52, 101);
    set_x(53, -47);
    set_x(54, -53);
    set_x(55, -43);
    set_x(56, -54);
    set_x(57, -89);
    set_x(58, -87);
    set_x(59, -15);
    set_x(60, -20);
    set_x(61, -48);
    set_x(62, 116);
    set_x(63, 7);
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
    set_x(0, -115);
    set_x(1, -108);
    set_x(2, -58);
    set_x(3, -30);
    set_x(4, -37);
    set_x(5, 73);
    set_x(6, -65);
    set_x(7, -112);
    set_x(8, -128);
    set_x(9, -17);
    set_x(10, 62);
    set_x(11, -76);
    set_x(12, 0);
    set_x(13, -62);
    set_x(14, 116);
    set_x(15, 104);
    set_x(16, -13);
    set_x(17, 52);
    set_x(18, 36);
    set_x(19, 10);
    set_x(20, 119);
    set_x(21, 92);
    set_x(22, 91);
    set_x(23, 4);
    set_x(24, 59);
    set_x(25, -42);
    set_x(26, 127);
    set_x(27, -113);
    set_x(28, -91);
    set_x(29, 125);
    set_x(30, -57);
    set_x(31, 100);
    set_x(32, 44);
    set_x(33, 96);
    set_x(34, 38);
    set_x(35, -64);
    set_x(36, 81);
    set_x(37, -54);
    set_x(38, -101);
    set_x(39, 85);
    set_x(40, 124);
    set_x(41, 113);
    set_x(42, -83);
    set_x(43, -29);
    set_x(44, -60);
    set_x(45, 13);
    set_x(46, 38);
    set_x(47, -87);
    set_x(48, -95);
    set_x(49, 38);
    set_x(50, 31);
    set_x(51, 65);
    set_x(52, 33);
    set_x(53, 38);
    set_x(54, -20);
    set_x(55, -8);
    set_x(56, 57);
    set_x(57, 51);
    set_x(58, 111);
    set_x(59, 89);
    set_x(60, 19);
    set_x(61, -106);
    set_x(62, 33);
    set_x(63, 75);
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
    set_x(0, -67);
    set_x(1, 75);
    set_x(2, -18);
    set_x(3, 14);
    set_x(4, 39);
    set_x(5, 104);
    set_x(6, -105);
    set_x(7, 110);
    set_x(8, 97);
    set_x(9, -37);
    set_x(10, -58);
    set_x(11, 49);
    set_x(12, 126);
    set_x(13, -57);
    set_x(14, 0);
    set_x(15, -69);
    set_x(16, 103);
    set_x(17, 113);
    set_x(18, 76);
    set_x(19, -100);
    set_x(20, 8);
    set_x(21, 32);
    set_x(22, -77);
    set_x(23, 101);
    set_x(24, -64);
    set_x(25, 57);
    set_x(26, -82);
    set_x(27, -7);
    set_x(28, -109);
    set_x(29, -33);
    set_x(30, -10);
    set_x(31, -12);
    set_x(32, 115);
    set_x(33, 84);
    set_x(34, 66);
    set_x(35, -26);
    set_x(36, -62);
    set_x(37, 113);
    set_x(38, -77);
    set_x(39, -46);
    set_x(40, 98);
    set_x(41, -17);
    set_x(42, 68);
    set_x(43, -72);
    set_x(44, 38);
    set_x(45, 10);
    set_x(46, 119);
    set_x(47, 93);
    set_x(48, -121);
    set_x(49, 13);
    set_x(50, 4);
    set_x(51, 9);
    set_x(52, 119);
    set_x(53, -33);
    set_x(54, 34);
    set_x(55, 72);
    set_x(56, 43);
    set_x(57, 68);
    set_x(58, 23);
    set_x(59, 94);
    set_x(60, -40);
    set_x(61, -51);
    set_x(62, -10);
    set_x(63, -41);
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
    set_x(0, 91);
    set_x(1, -113);
    set_x(2, 110);
    set_x(3, -118);
    set_x(4, 117);
    set_x(5, -64);
    set_x(6, -81);
    set_x(7, -22);
    set_x(8, 99);
    set_x(9, 34);
    set_x(10, 78);
    set_x(11, 124);
    set_x(12, -28);
    set_x(13, -92);
    set_x(14, -73);
    set_x(15, 120);
    set_x(16, -115);
    set_x(17, 40);
    set_x(18, -2);
    set_x(19, -110);
    set_x(20, -14);
    set_x(21, -38);
    set_x(22, -93);
    set_x(23, 57);
    set_x(24, 97);
    set_x(25, 45);
    set_x(26, -115);
    set_x(27, 42);
    set_x(28, -88);
    set_x(29, -24);
    set_x(30, -35);
    set_x(31, 61);
    set_x(32, -70);
    set_x(33, -9);
    set_x(34, -124);
    set_x(35, -4);
    set_x(36, 94);
    set_x(37, 11);
    set_x(38, -117);
    set_x(39, 117);
    set_x(40, 90);
    set_x(41, -86);
    set_x(42, 92);
    set_x(43, -71);
    set_x(44, -12);
    set_x(45, -89);
    set_x(46, 62);
    set_x(47, 77);
    set_x(48, -9);
    set_x(49, -97);
    set_x(50, -127);
    set_x(51, 52);
    set_x(52, 27);
    set_x(53, -22);
    set_x(54, 28);
    set_x(55, -85);
    set_x(56, -69);
    set_x(57, 83);
    set_x(58, -27);
    set_x(59, 77);
    set_x(60, -47);
    set_x(61, 58);
    set_x(62, -18);
    set_x(63, 27);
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
    set_x(0, 36);
    set_x(1, -1);
    set_x(2, -78);
    set_x(3, 122);
    set_x(4, -79);
    set_x(5, -13);
    set_x(6, 114);
    set_x(7, 59);
    set_x(8, -54);
    set_x(9, -17);
    set_x(10, -48);
    set_x(11, -66);
    set_x(12, 124);
    set_x(13, 2);
    set_x(14, -69);
    set_x(15, -89);
    set_x(16, 122);
    set_x(17, 91);
    set_x(18, -21);
    set_x(19, -101);
    set_x(20, -32);
    set_x(21, 123);
    set_x(22, 64);
    set_x(23, -74);
    set_x(24, 118);
    set_x(25, -8);
    set_x(26, -26);
    set_x(27, -18);
    set_x(28, 96);
    set_x(29, -79);
    set_x(30, -111);
    set_x(31, -28);
    set_x(32, -114);
    set_x(33, -91);
    set_x(34, 67);
    set_x(35, 56);
    set_x(36, 30);
    set_x(37, -81);
    set_x(38, -22);
    set_x(39, 62);
    set_x(40, -2);
    set_x(41, 11);
    set_x(42, -45);
    set_x(43, -88);
    set_x(44, 30);
    set_x(45, 125);
    set_x(46, -30);
    set_x(47, 38);
    set_x(48, -18);
    set_x(49, -46);
    set_x(50, 66);
    set_x(51, 113);
    set_x(52, 58);
    set_x(53, -74);
    set_x(54, -79);
    set_x(55, 90);
    set_x(56, -63);
    set_x(57, 53);
    set_x(58, -52);
    set_x(59, 49);
    set_x(60, -62);
    set_x(61, 58);
    set_x(62, -97);
    set_x(63, -38);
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
    set_x(0, -128);
    set_x(1, -92);
    set_x(2, -74);
    set_x(3, 127);
    set_x(4, 8);
    set_x(5, -96);
    set_x(6, -7);
    set_x(7, -60);
    set_x(8, -53);
    set_x(9, 10);
    set_x(10, -7);
    set_x(11, 78);
    set_x(12, -28);
    set_x(13, -68);
    set_x(14, 100);
    set_x(15, 35);
    set_x(16, 107);
    set_x(17, -40);
    set_x(18, 122);
    set_x(19, 27);
    set_x(20, -119);
    set_x(21, 125);
    set_x(22, 45);
    set_x(23, 69);
    set_x(24, -18);
    set_x(25, -29);
    set_x(26, -47);
    set_x(27, -117);
    set_x(28, 100);
    set_x(29, 79);
    set_x(30, -83);
    set_x(31, -104);
    set_x(32, 91);
    set_x(33, 114);
    set_x(34, -120);
    set_x(35, -29);
    set_x(36, -42);
    set_x(37, -63);
    set_x(38, 72);
    set_x(39, -16);
    set_x(40, -76);
    set_x(41, -5);
    set_x(42, 117);
    set_x(43, -14);
    set_x(44, 64);
    set_x(45, -65);
    set_x(46, 67);
    set_x(47, 123);
    set_x(48, -16);
    set_x(49, 55);
    set_x(50, 73);
    set_x(51, -79);
    set_x(52, 124);
    set_x(53, -110);
    set_x(54, 68);
    set_x(55, -26);
    set_x(56, -68);
    set_x(57, -45);
    set_x(58, -110);
    set_x(59, 48);
    set_x(60, -65);
    set_x(61, -22);
    set_x(62, 15);
    set_x(63, -57);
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
    set_x(0, 7);
    set_x(1, 102);
    set_x(2, -87);
    set_x(3, 12);
    set_x(4, -14);
    set_x(5, 107);
    set_x(6, 19);
    set_x(7, -55);
    set_x(8, 114);
    set_x(9, -105);
    set_x(10, -87);
    set_x(11, -105);
    set_x(12, 0);
    set_x(13, 94);
    set_x(14, -11);
    set_x(15, -27);
    set_x(16, -101);
    set_x(17, 118);
    set_x(18, -22);
    set_x(19, -114);
    set_x(20, 108);
    set_x(21, -40);
    set_x(22, -103);
    set_x(23, -42);
    set_x(24, 21);
    set_x(25, 33);
    set_x(26, 93);
    set_x(27, 26);
    set_x(28, -5);
    set_x(29, 39);
    set_x(30, -91);
    set_x(31, -102);
    set_x(32, 20);
    set_x(33, -61);
    set_x(34, -123);
    set_x(35, -123);
    set_x(36, 27);
    set_x(37, -2);
    set_x(38, -1);
    set_x(39, 4);
    set_x(40, -23);
    set_x(41, 8);
    set_x(42, 40);
    set_x(43, -90);
    set_x(44, -88);
    set_x(45, -127);
    set_x(46, -111);
    set_x(47, -82);
    set_x(48, -67);
    set_x(49, -83);
    set_x(50, 36);
    set_x(51, 117);
    set_x(52, -45);
    set_x(53, 124);
    set_x(54, -87);
    set_x(55, -16);
    set_x(56, -51);
    set_x(57, 100);
    set_x(58, -48);
    set_x(59, -59);
    set_x(60, 119);
    set_x(61, -116);
    set_x(62, -14);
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
    set_x(0, 17);
    set_x(1, 80);
    set_x(2, -98);
    set_x(3, -91);
    set_x(4, -114);
    set_x(5, -46);
    set_x(6, -66);
    set_x(7, 14);
    set_x(8, -11);
    set_x(9, -7);
    set_x(10, 99);
    set_x(11, 75);
    set_x(12, -15);
    set_x(13, -11);
    set_x(14, 67);
    set_x(15, -104);
    set_x(16, -95);
    set_x(17, 124);
    set_x(18, 97);
    set_x(19, 15);
    set_x(20, 53);
    set_x(21, 50);
    set_x(22, 122);
    set_x(23, 17);
    set_x(24, -63);
    set_x(25, -16);
    set_x(26, 29);
    set_x(27, -51);
    set_x(28, -105);
    set_x(29, -70);
    set_x(30, -108);
    set_x(31, -35);
    set_x(32, 62);
    set_x(33, -24);
    set_x(34, 93);
    set_x(35, 23);
    set_x(36, 54);
    set_x(37, 110);
    set_x(38, -120);
    set_x(39, -52);
    set_x(40, -10);
    set_x(41, -118);
    set_x(42, 92);
    set_x(43, -29);
    set_x(44, -26);
    set_x(45, 24);
    set_x(46, 123);
    set_x(47, -41);
    set_x(48, 114);
    set_x(49, -109);
    set_x(50, 123);
    set_x(51, 5);
    set_x(52, -108);
    set_x(53, -54);
    set_x(54, 34);
    set_x(55, 51);
    set_x(56, -63);
    set_x(57, -67);
    set_x(58, 110);
    set_x(59, 35);
    set_x(60, -112);
    set_x(61, -54);
    set_x(62, 35);
    set_x(63, -42);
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
    set_x(0, -91);
    set_x(1, -9);
    set_x(2, -87);
    set_x(3, 126);
    set_x(4, 84);
    set_x(5, -115);
    set_x(6, 126);
    set_x(7, -125);
    set_x(8, 57);
    set_x(9, -114);
    set_x(10, -82);
    set_x(11, 117);
    set_x(12, 2);
    set_x(13, 53);
    set_x(14, 90);
    set_x(15, -109);
    set_x(16, -104);
    set_x(17, -46);
    set_x(18, -31);
    set_x(19, -6);
    set_x(20, 18);
    set_x(21, -32);
    set_x(22, 85);
    set_x(23, -34);
    set_x(24, -26);
    set_x(25, 40);
    set_x(26, -28);
    set_x(27, -2);
    set_x(28, -35);
    set_x(29, -96);
    set_x(30, -17);
    set_x(31, -57);
    set_x(32, 61);
    set_x(33, -126);
    set_x(34, 86);
    set_x(35, 89);
    set_x(36, -118);
    set_x(37, 74);
    set_x(38, -44);
    set_x(39, 39);
    set_x(40, -56);
    set_x(41, -62);
    set_x(42, -85);
    set_x(43, 72);
    set_x(44, 108);
    set_x(45, -53);
    set_x(46, 18);
    set_x(47, 10);
    set_x(48, 48);
    set_x(49, -25);
    set_x(50, 27);
    set_x(51, 106);
    set_x(52, -1);
    set_x(53, -107);
    set_x(54, -103);
    set_x(55, 78);
    set_x(56, 1);
    set_x(57, 105);
    set_x(58, 9);
    set_x(59, 93);
    set_x(60, -116);
    set_x(61, -109);
    set_x(62, -29);
    set_x(63, 115);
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
    set_x(0, -75);
    set_x(1, -86);
    set_x(2, 124);
    set_x(3, 19);
    set_x(4, -16);
    set_x(5, 73);
    set_x(6, 26);
    set_x(7, 16);
    set_x(8, 55);
    set_x(9, 123);
    set_x(10, 6);
    set_x(11, 81);
    set_x(12, 18);
    set_x(13, -40);
    set_x(14, -94);
    set_x(15, -2);
    set_x(16, 120);
    set_x(17, -71);
    set_x(18, 104);
    set_x(19, -16);
    set_x(20, 8);
    set_x(21, -7);
    set_x(22, 35);
    set_x(23, 37);
    set_x(24, 106);
    set_x(25, 71);
    set_x(26, 85);
    set_x(27, -71);
    set_x(28, -82);
    set_x(29, 74);
    set_x(30, 14);
    set_x(31, 104);
    set_x(32, -5);
    set_x(33, -40);
    set_x(34, 103);
    set_x(35, -41);
    set_x(36, -37);
    set_x(37, -115);
    set_x(38, -22);
    set_x(39, -58);
    set_x(40, -96);
    set_x(41, 9);
    set_x(42, 27);
    set_x(43, -39);
    set_x(44, -7);
    set_x(45, -86);
    set_x(46, 111);
    set_x(47, 20);
    set_x(48, -7);
    set_x(49, 118);
    set_x(50, 51);
    set_x(51, 96);
    set_x(52, 10);
    set_x(53, -33);
    set_x(54, 65);
    set_x(55, 15);
    set_x(56, 53);
    set_x(57, 108);
    set_x(58, 126);
    set_x(59, 22);
    set_x(60, -87);
    set_x(61, -46);
    set_x(62, 77);
    set_x(63, -75);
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
    set_x(0, -120);
    set_x(1, -55);
    set_x(2, -90);
    set_x(3, -9);
    set_x(4, -25);
    set_x(5, 113);
    set_x(6, -99);
    set_x(7, 104);
    set_x(8, 49);
    set_x(9, 42);
    set_x(10, -2);
    set_x(11, -63);
    set_x(12, 27);
    set_x(13, -27);
    set_x(14, 6);
    set_x(15, 60);
    set_x(16, 110);
    set_x(17, 101);
    set_x(18, -67);
    set_x(19, 34);
    set_x(20, -74);
    set_x(21, -32);
    set_x(22, 103);
    set_x(23, -15);
    set_x(24, 89);
    set_x(25, 100);
    set_x(26, -80);
    set_x(27, 26);
    set_x(28, 62);
    set_x(29, 94);
    set_x(30, -98);
    set_x(31, 98);
    set_x(32, 56);
    set_x(33, 9);
    set_x(34, 119);
    set_x(35, -60);
    set_x(36, 103);
    set_x(37, -17);
    set_x(38, 0);
    set_x(39, -44);
    set_x(40, 107);
    set_x(41, 35);
    set_x(42, 126);
    set_x(43, -100);
    set_x(44, 86);
    set_x(45, 22);
    set_x(46, -73);
    set_x(47, 49);
    set_x(48, 118);
    set_x(49, 96);
    set_x(50, -79);
    set_x(51, -118);
    set_x(52, -63);
    set_x(53, -9);
    set_x(54, -17);
    set_x(55, -118);
    set_x(56, -127);
    set_x(57, -31);
    set_x(58, 104);
    set_x(59, -80);
    set_x(60, 2);
    set_x(61, 48);
    set_x(62, -103);
    set_x(63, 89);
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
    set_x(0, 16);
    set_x(1, -113);
    set_x(2, 39);
    set_x(3, -78);
    set_x(4, -57);
    set_x(5, 91);
    set_x(6, -45);
    set_x(7, 61);
    set_x(8, -78);
    set_x(9, 108);
    set_x(10, 19);
    set_x(11, -125);
    set_x(12, 63);
    set_x(13, -99);
    set_x(14, -78);
    set_x(15, 5);
    set_x(16, 123);
    set_x(17, 92);
    set_x(18, 27);
    set_x(19, 73);
    set_x(20, 86);
    set_x(21, 29);
    set_x(22, 37);
    set_x(23, 29);
    set_x(24, -90);
    set_x(25, -52);
    set_x(26, -22);
    set_x(27, 92);
    set_x(28, -57);
    set_x(29, -88);
    set_x(30, -8);
    set_x(31, -5);
    set_x(32, 96);
    set_x(33, 124);
    set_x(34, -11);
    set_x(35, -31);
    set_x(36, 36);
    set_x(37, 2);
    set_x(38, 13);
    set_x(39, 8);
    set_x(40, 107);
    set_x(41, 24);
    set_x(42, 77);
    set_x(43, -35);
    set_x(44, 3);
    set_x(45, 17);
    set_x(46, -89);
    set_x(47, 49);
    set_x(48, -79);
    set_x(49, 62);
    set_x(50, -96);
    set_x(51, -30);
    set_x(52, -48);
    set_x(53, 44);
    set_x(54, -45);
    set_x(55, 27);
    set_x(56, -26);
    set_x(57, 15);
    set_x(58, -25);
    set_x(59, -87);
    set_x(60, -120);
    set_x(61, 4);
    set_x(62, 52);
    set_x(63, 69);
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
    set_x(0, -35);
    set_x(1, -104);
    set_x(2, -33);
    set_x(3, 22);
    set_x(4, 36);
    set_x(5, 75);
    set_x(6, -3);
    set_x(7, 102);
    set_x(8, 36);
    set_x(9, 29);
    set_x(10, 92);
    set_x(11, 14);
    set_x(12, -50);
    set_x(13, 32);
    set_x(14, -128);
    set_x(15, 39);
    set_x(16, 74);
    set_x(17, -58);
    set_x(18, 18);
    set_x(19, 79);
    set_x(20, 14);
    set_x(21, -111);
    set_x(22, 107);
    set_x(23, -39);
    set_x(24, -44);
    set_x(25, 117);
    set_x(26, -115);
    set_x(27, 109);
    set_x(28, -7);
    set_x(29, -76);
    set_x(30, -42);
    set_x(31, 127);
    set_x(32, -22);
    set_x(33, -38);
    set_x(34, -59);
    set_x(35, 25);
    set_x(36, 102);
    set_x(37, -44);
    set_x(38, 18);
    set_x(39, 34);
    set_x(40, -50);
    set_x(41, -52);
    set_x(42, -3);
    set_x(43, 98);
    set_x(44, -108);
    set_x(45, -64);
    set_x(46, -14);
    set_x(47, 56);
    set_x(48, 33);
    set_x(49, -24);
    set_x(50, -16);
    set_x(51, 32);
    set_x(52, 42);
    set_x(53, -86);
    set_x(54, -89);
    set_x(55, 13);
    set_x(56, -60);
    set_x(57, 119);
    set_x(58, 13);
    set_x(59, -73);
    set_x(60, 8);
    set_x(61, 12);
    set_x(62, -16);
    set_x(63, 112);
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
    set_x(0, -87);
    set_x(1, 75);
    set_x(2, -124);
    set_x(3, 122);
    set_x(4, -13);
    set_x(5, 63);
    set_x(6, 33);
    set_x(7, -125);
    set_x(8, -90);
    set_x(9, -57);
    set_x(10, 119);
    set_x(11, -57);
    set_x(12, 115);
    set_x(13, -79);
    set_x(14, -127);
    set_x(15, -5);
    set_x(16, -17);
    set_x(17, 79);
    set_x(18, -89);
    set_x(19, -85);
    set_x(20, -71);
    set_x(21, -82);
    set_x(22, 12);
    set_x(23, -14);
    set_x(24, 11);
    set_x(25, -97);
    set_x(26, -78);
    set_x(27, -1);
    set_x(28, 17);
    set_x(29, 120);
    set_x(30, -96);
    set_x(31, 95);
    set_x(32, -18);
    set_x(33, -45);
    set_x(34, 126);
    set_x(35, 89);
    set_x(36, -103);
    set_x(37, 41);
    set_x(38, -119);
    set_x(39, -81);
    set_x(40, -8);
    set_x(41, -69);
    set_x(42, 96);
    set_x(43, 108);
    set_x(44, -70);
    set_x(45, -25);
    set_x(46, -104);
    set_x(47, 118);
    set_x(48, -43);
    set_x(49, -77);
    set_x(50, 40);
    set_x(51, -101);
    set_x(52, 18);
    set_x(53, -101);
    set_x(54, 21);
    set_x(55, -8);
    set_x(56, -51);
    set_x(57, -17);
    set_x(58, -124);
    set_x(59, -100);
    set_x(60, 13);
    set_x(61, -12);
    set_x(62, 58);
    set_x(63, -70);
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
    set_x(0, 21);
    set_x(1, -59);
    set_x(2, -57);
    set_x(3, -34);
    set_x(4, 64);
    set_x(5, -14);
    set_x(6, -53);
    set_x(7, -51);
    set_x(8, -84);
    set_x(9, -2);
    set_x(10, 88);
    set_x(11, 79);
    set_x(12, 95);
    set_x(13, 58);
    set_x(14, -47);
    set_x(15, 40);
    set_x(16, -113);
    set_x(17, 116);
    set_x(18, 76);
    set_x(19, -116);
    set_x(20, -112);
    set_x(21, -12);
    set_x(22, 58);
    set_x(23, -67);
    set_x(24, -3);
    set_x(25, 28);
    set_x(26, 77);
    set_x(27, 0);
    set_x(28, 28);
    set_x(29, -99);
    set_x(30, -44);
    set_x(31, 39);
    set_x(32, -29);
    set_x(33, 126);
    set_x(34, 74);
    set_x(35, 97);
    set_x(36, -44);
    set_x(37, 34);
    set_x(38, -89);
    set_x(39, 17);
    set_x(40, -39);
    set_x(41, -89);
    set_x(42, -34);
    set_x(43, 70);
    set_x(44, 49);
    set_x(45, -95);
    set_x(46, -28);
    set_x(47, 32);
    set_x(48, -39);
    set_x(49, 73);
    set_x(50, 115);
    set_x(51, -127);
    set_x(52, -60);
    set_x(53, 106);
    set_x(54, -121);
    set_x(55, -123);
    set_x(56, 35);
    set_x(57, 35);
    set_x(58, 59);
    set_x(59, 68);
    set_x(60, -87);
    set_x(61, -10);
    set_x(62, 109);
    set_x(63, 77);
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
    set_x(0, 28);
    set_x(1, 72);
    set_x(2, 48);
    set_x(3, 82);
    set_x(4, 21);
    set_x(5, 14);
    set_x(6, -122);
    set_x(7, -64);
    set_x(8, -51);
    set_x(9, 27);
    set_x(10, -8);
    set_x(11, -114);
    set_x(12, -77);
    set_x(13, 106);
    set_x(14, 24);
    set_x(15, -112);
    set_x(16, -46);
    set_x(17, -63);
    set_x(18, -60);
    set_x(19, 104);
    set_x(20, 32);
    set_x(21, 108);
    set_x(22, 28);
    set_x(23, 20);
    set_x(24, 57);
    set_x(25, 47);
    set_x(26, 15);
    set_x(27, 5);
    set_x(28, 112);
    set_x(29, -7);
    set_x(30, 64);
    set_x(31, 19);
    set_x(32, 106);
    set_x(33, -125);
    set_x(34, 117);
    set_x(35, 102);
    set_x(36, -55);
    set_x(37, 42);
    set_x(38, -23);
    set_x(39, 14);
    set_x(40, -24);
    set_x(41, -119);
    set_x(42, -11);
    set_x(43, 105);
    set_x(44, 112);
    set_x(45, 30);
    set_x(46, -103);
    set_x(47, -85);
    set_x(48, -15);
    set_x(49, 12);
    set_x(50, 35);
    set_x(51, -93);
    set_x(52, 106);
    set_x(53, -112);
    set_x(54, 112);
    set_x(55, -66);
    set_x(56, -107);
    set_x(57, -33);
    set_x(58, -47);
    set_x(59, 22);
    set_x(60, 101);
    set_x(61, -76);
    set_x(62, 83);
    set_x(63, -95);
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
    set_x(0, 123);
    set_x(1, -100);
    set_x(2, -87);
    set_x(3, 11);
    set_x(4, 69);
    set_x(5, -24);
    set_x(6, -7);
    set_x(7, -25);
    set_x(8, 120);
    set_x(9, -47);
    set_x(10, 124);
    set_x(11, -23);
    set_x(12, -8);
    set_x(13, 97);
    set_x(14, 63);
    set_x(15, 60);
    set_x(16, 10);
    set_x(17, 32);
    set_x(18, -102);
    set_x(19, -117);
    set_x(20, -88);
    set_x(21, 91);
    set_x(22, 76);
    set_x(23, -36);
    set_x(24, -84);
    set_x(25, -49);
    set_x(26, 32);
    set_x(27, -79);
    set_x(28, -13);
    set_x(29, -39);
    set_x(30, 12);
    set_x(31, -114);
    set_x(32, 43);
    set_x(33, -11);
    set_x(34, 54);
    set_x(35, -26);
    set_x(36, -102);
    set_x(37, 58);
    set_x(38, 39);
    set_x(39, 9);
    set_x(40, -89);
    set_x(41, 35);
    set_x(42, 73);
    set_x(43, -114);
    set_x(44, 51);
    set_x(45, -11);
    set_x(46, -10);
    set_x(47, -26);
    set_x(48, -124);
    set_x(49, 52);
    set_x(50, -64);
    set_x(51, -121);
    set_x(52, -31);
    set_x(53, 46);
    set_x(54, -103);
    set_x(55, -119);
    set_x(56, -112);
    set_x(57, -35);
    set_x(58, 107);
    set_x(59, 71);
    set_x(60, 38);
    set_x(61, 104);
    set_x(62, 114);
    set_x(63, 121);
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
    set_x(0, -121);
    set_x(1, 1);
    set_x(2, -60);
    set_x(3, -22);
    set_x(4, 118);
    set_x(5, -28);
    set_x(6, 71);
    set_x(7, -74);
    set_x(8, 108);
    set_x(9, 114);
    set_x(10, 113);
    set_x(11, -79);
    set_x(12, 71);
    set_x(13, 52);
    set_x(14, -106);
    set_x(15, 112);
    set_x(16, -7);
    set_x(17, 78);
    set_x(18, -54);
    set_x(19, -3);
    set_x(20, -101);
    set_x(21, 27);
    set_x(22, -124);
    set_x(23, -16);
    set_x(24, -127);
    set_x(25, -71);
    set_x(26, -77);
    set_x(27, -29);
    set_x(28, -71);
    set_x(29, -53);
    set_x(30, 57);
    set_x(31, -97);
    set_x(32, 87);
    set_x(33, 98);
    set_x(34, 121);
    set_x(35, -29);
    set_x(36, -10);
    set_x(37, 114);
    set_x(38, 96);
    set_x(39, 103);
    set_x(40, -14);
    set_x(41, 100);
    set_x(42, -119);
    set_x(43, -43);
    set_x(44, -77);
    set_x(45, 86);
    set_x(46, -32);
    set_x(47, -25);
    set_x(48, 105);
    set_x(49, 7);
    set_x(50, -54);
    set_x(51, -14);
    set_x(52, -3);
    set_x(53, 117);
    set_x(54, -88);
    set_x(55, -114);
    set_x(56, 63);
    set_x(57, 125);
    set_x(58, 40);
    set_x(59, 89);
    set_x(60, -46);
    set_x(61, 56);
    set_x(62, 74);
    set_x(63, -88);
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
    set_x(0, -41);
    set_x(1, -19);
    set_x(2, -39);
    set_x(3, -66);
    set_x(4, -125);
    set_x(5, 88);
    set_x(6, -80);
    set_x(7, -23);
    set_x(8, -103);
    set_x(9, 68);
    set_x(10, 107);
    set_x(11, 86);
    set_x(12, 26);
    set_x(13, 89);
    set_x(14, 111);
    set_x(15, 116);
    set_x(16, -6);
    set_x(17, 65);
    set_x(18, -113);
    set_x(19, 78);
    set_x(20, -10);
    set_x(21, 11);
    set_x(22, 121);
    set_x(23, -120);
    set_x(24, -79);
    set_x(25, -3);
    set_x(26, -5);
    set_x(27, 111);
    set_x(28, -26);
    set_x(29, 50);
    set_x(30, -63);
    set_x(31, -50);
    set_x(32, 4);
    set_x(33, -73);
    set_x(34, -97);
    set_x(35, 76);
    set_x(36, 69);
    set_x(37, 124);
    set_x(38, -57);
    set_x(39, -6);
    set_x(40, -100);
    set_x(41, 62);
    set_x(42, -110);
    set_x(43, -108);
    set_x(44, -45);
    set_x(45, 90);
    set_x(46, 52);
    set_x(47, 95);
    set_x(48, -68);
    set_x(49, -93);
    set_x(50, -40);
    set_x(51, -89);
    set_x(52, -43);
    set_x(53, 9);
    set_x(54, -52);
    set_x(55, 43);
    set_x(56, -55);
    set_x(57, -2);
    set_x(58, -52);
    set_x(59, 51);
    set_x(60, 21);
    set_x(61, 86);
    set_x(62, 28);
    set_x(63, 52);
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
    set_x(0, 38);
    set_x(1, -103);
    set_x(2, -89);
    set_x(3, 100);
    set_x(4, 111);
    set_x(5, -78);
    set_x(6, 76);
    set_x(7, -2);
    set_x(8, 46);
    set_x(9, -108);
    set_x(10, -8);
    set_x(11, 2);
    set_x(12, -1);
    set_x(13, -107);
    set_x(14, 70);
    set_x(15, 90);
    set_x(16, 118);
    set_x(17, 108);
    set_x(18, 33);
    set_x(19, 88);
    set_x(20, -5);
    set_x(21, 40);
    set_x(22, 77);
    set_x(23, 87);
    set_x(24, -69);
    set_x(25, 121);
    set_x(26, -45);
    set_x(27, 51);
    set_x(28, -89);
    set_x(29, 103);
    set_x(30, 12);
    set_x(31, -19);
    set_x(32, -114);
    set_x(33, -47);
    set_x(34, -36);
    set_x(35, -20);
    set_x(36, -79);
    set_x(37, -16);
    set_x(38, -30);
    set_x(39, -34);
    set_x(40, -70);
    set_x(41, -75);
    set_x(42, 105);
    set_x(43, -95);
    set_x(44, -51);
    set_x(45, -90);
    set_x(46, 65);
    set_x(47, 86);
    set_x(48, 98);
    set_x(49, -55);
    set_x(50, 17);
    set_x(51, 104);
    set_x(52, 53);
    set_x(53, 101);
    set_x(54, 17);
    set_x(55, -4);
    set_x(56, 3);
    set_x(57, 8);
    set_x(58, 87);
    set_x(59, -64);
    set_x(60, 55);
    set_x(61, -97);
    set_x(62, -108);
    set_x(63, 6);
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
    set_x(0, 19);
    set_x(1, 33);
    set_x(2, -25);
    set_x(3, -111);
    set_x(4, 84);
    set_x(5, -47);
    set_x(6, 110);
    set_x(7, 126);
    set_x(8, 85);
    set_x(9, -42);
    set_x(10, 13);
    set_x(11, -104);
    set_x(12, 46);
    set_x(13, -101);
    set_x(14, -94);
    set_x(15, 71);
    set_x(16, -109);
    set_x(17, 99);
    set_x(18, -88);
    set_x(19, -45);
    set_x(20, 14);
    set_x(21, -55);
    set_x(22, -39);
    set_x(23, -70);
    set_x(24, 88);
    set_x(25, 106);
    set_x(26, 127);
    set_x(27, 32);
    set_x(28, 28);
    set_x(29, -44);
    set_x(30, 20);
    set_x(31, -33);
    set_x(32, 59);
    set_x(33, -40);
    set_x(34, 23);
    set_x(35, 81);
    set_x(36, 122);
    set_x(37, 1);
    set_x(38, 60);
    set_x(39, 16);
    set_x(40, 107);
    set_x(41, -124);
    set_x(42, 34);
    set_x(43, -8);
    set_x(44, 92);
    set_x(45, 54);
    set_x(46, 13);
    set_x(47, -79);
    set_x(48, 24);
    set_x(49, -53);
    set_x(50, 117);
    set_x(51, -14);
    set_x(52, -68);
    set_x(53, -18);
    set_x(54, 3);
    set_x(55, -85);
    set_x(56, 19);
    set_x(57, 36);
    set_x(58, -117);
    set_x(59, -101);
    set_x(60, 90);
    set_x(61, 121);
    set_x(62, 7);
    set_x(63, 85);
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
    set_x(0, 11);
    set_x(1, 118);
    set_x(2, -20);
    set_x(3, -62);
    set_x(4, 84);
    set_x(5, -22);
    set_x(6, 8);
    set_x(7, -97);
    set_x(8, 122);
    set_x(9, -104);
    set_x(10, 73);
    set_x(11, 98);
    set_x(12, 85);
    set_x(13, 10);
    set_x(14, -52);
    set_x(15, 25);
    set_x(16, 16);
    set_x(17, -64);
    set_x(18, -3);
    set_x(19, -42);
    set_x(20, 63);
    set_x(21, 108);
    set_x(22, -35);
    set_x(23, 56);
    set_x(24, 66);
    set_x(25, -54);
    set_x(26, -89);
    set_x(27, -38);
    set_x(28, -18);
    set_x(29, -91);
    set_x(30, -103);
    set_x(31, 62);
    set_x(32, 59);
    set_x(33, 5);
    set_x(34, -40);
    set_x(35, 34);
    set_x(36, -80);
    set_x(37, -42);
    set_x(38, -113);
    set_x(39, -79);
    set_x(40, 125);
    set_x(41, 46);
    set_x(42, 4);
    set_x(43, 42);
    set_x(44, 97);
    set_x(45, 27);
    set_x(46, 18);
    set_x(47, 79);
    set_x(48, 21);
    set_x(49, 28);
    set_x(50, -16);
    set_x(51, 5);
    set_x(52, 60);
    set_x(53, -88);
    set_x(54, 41);
    set_x(55, -61);
    set_x(56, 7);
    set_x(57, -1);
    set_x(58, -48);
    set_x(59, -24);
    set_x(60, -8);
    set_x(61, 91);
    set_x(62, 99);
    set_x(63, -43);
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
    set_x(0, -68);
    set_x(1, 106);
    set_x(2, 25);
    set_x(3, -91);
    set_x(4, -80);
    set_x(5, -42);
    set_x(6, 31);
    set_x(7, 23);
    set_x(8, -48);
    set_x(9, -27);
    set_x(10, -82);
    set_x(11, 33);
    set_x(12, -43);
    set_x(13, -68);
    set_x(14, -112);
    set_x(15, -119);
    set_x(16, -47);
    set_x(17, -95);
    set_x(18, -105);
    set_x(19, 15);
    set_x(20, 81);
    set_x(21, -120);
    set_x(22, -88);
    set_x(23, 55);
    set_x(24, -7);
    set_x(25, -46);
    set_x(26, -116);
    set_x(27, -39);
    set_x(28, 108);
    set_x(29, -70);
    set_x(30, -6);
    set_x(31, -25);
    set_x(32, -74);
    set_x(33, -108);
    set_x(34, -28);
    set_x(35, -98);
    set_x(36, -45);
    set_x(37, -117);
    set_x(38, -111);
    set_x(39, -22);
    set_x(40, 10);
    set_x(41, 36);
    set_x(42, 121);
    set_x(43, -2);
    set_x(44, -64);
    set_x(45, -64);
    set_x(46, -94);
    set_x(47, -69);
    set_x(48, 0);
    set_x(49, 16);
    set_x(50, -50);
    set_x(51, -84);
    set_x(52, -108);
    set_x(53, -69);
    set_x(54, -120);
    set_x(55, 70);
    set_x(56, 97);
    set_x(57, 99);
    set_x(58, 96);
    set_x(59, 89);
    set_x(60, -10);
    set_x(61, -53);
    set_x(62, 126);
    set_x(63, -51);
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
