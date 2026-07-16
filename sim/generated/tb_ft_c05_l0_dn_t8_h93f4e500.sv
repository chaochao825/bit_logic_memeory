`timescale 1ns/1ps
module tb_ft_c05_l0_dn_t8_h93f4e500;
  localparam int XW = 8;
  localparam int ACCW = 32;
  localparam int N = 64;
  localparam int M = 16;
  logic signed [N*XW-1:0] i_x_flat;
  logic signed [M*ACCW-1:0] y_direct;
  logic signed [M*ACCW-1:0] y_pair;
  logic signed [M*ACCW-1:0] y_cse;

  ft_c05_l0_dn_t8_h93f4e500_direct u_direct (
      .i_x_flat(i_x_flat),
      .o_y_flat(y_direct)
  );
  ft_c05_l0_dn_t8_h93f4e500_copyneg u_pair (
      .i_x_flat(i_x_flat),
      .o_y_flat(y_pair)
  );
  ft_c05_l0_dn_t8_h93f4e500_signed_cse u_cse (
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
            0: expected_y = 32'sd100;
            1: expected_y = 32'sd11;
            2: expected_y = 32'sd44;
            3: expected_y = 32'sd104;
            4: expected_y = -32'sd213;
            5: expected_y = 32'sd56;
            6: expected_y = -32'sd118;
            7: expected_y = -32'sd118;
            8: expected_y = 32'sd65;
            9: expected_y = 32'sd0;
            10: expected_y = 32'sd65;
            11: expected_y = 32'sd151;
            12: expected_y = -32'sd153;
            13: expected_y = -32'sd65;
            14: expected_y = 32'sd102;
            15: expected_y = 32'sd222;
            default: expected_y = '0;
          endcase
        end
        5: begin
          case (row)
            0: expected_y = 32'sd49;
            1: expected_y = 32'sd347;
            2: expected_y = -32'sd281;
            3: expected_y = 32'sd305;
            4: expected_y = -32'sd445;
            5: expected_y = -32'sd506;
            6: expected_y = -32'sd305;
            7: expected_y = -32'sd64;
            8: expected_y = -32'sd518;
            9: expected_y = -32'sd310;
            10: expected_y = 32'sd70;
            11: expected_y = 32'sd101;
            12: expected_y = -32'sd829;
            13: expected_y = -32'sd24;
            14: expected_y = 32'sd508;
            15: expected_y = 32'sd817;
            default: expected_y = '0;
          endcase
        end
        6: begin
          case (row)
            0: expected_y = 32'sd188;
            1: expected_y = 32'sd250;
            2: expected_y = -32'sd75;
            3: expected_y = 32'sd470;
            4: expected_y = -32'sd172;
            5: expected_y = 32'sd469;
            6: expected_y = 32'sd204;
            7: expected_y = -32'sd384;
            8: expected_y = -32'sd3;
            9: expected_y = 32'sd172;
            10: expected_y = 32'sd398;
            11: expected_y = -32'sd1293;
            12: expected_y = -32'sd125;
            13: expected_y = 32'sd32;
            14: expected_y = 32'sd319;
            15: expected_y = -32'sd239;
            default: expected_y = '0;
          endcase
        end
        7: begin
          case (row)
            0: expected_y = -32'sd676;
            1: expected_y = -32'sd66;
            2: expected_y = 32'sd477;
            3: expected_y = -32'sd453;
            4: expected_y = 32'sd181;
            5: expected_y = -32'sd201;
            6: expected_y = 32'sd427;
            7: expected_y = -32'sd222;
            8: expected_y = -32'sd830;
            9: expected_y = -32'sd424;
            10: expected_y = 32'sd680;
            11: expected_y = 32'sd292;
            12: expected_y = 32'sd379;
            13: expected_y = -32'sd679;
            14: expected_y = 32'sd80;
            15: expected_y = -32'sd78;
            default: expected_y = '0;
          endcase
        end
        8: begin
          case (row)
            0: expected_y = -32'sd373;
            1: expected_y = -32'sd344;
            2: expected_y = 32'sd564;
            3: expected_y = -32'sd774;
            4: expected_y = 32'sd540;
            5: expected_y = -32'sd294;
            6: expected_y = 32'sd567;
            7: expected_y = 32'sd243;
            8: expected_y = -32'sd691;
            9: expected_y = 32'sd5;
            10: expected_y = -32'sd115;
            11: expected_y = -32'sd403;
            12: expected_y = 32'sd5;
            13: expected_y = -32'sd497;
            14: expected_y = 32'sd314;
            15: expected_y = 32'sd282;
            default: expected_y = '0;
          endcase
        end
        9: begin
          case (row)
            0: expected_y = 32'sd236;
            1: expected_y = -32'sd998;
            2: expected_y = 32'sd381;
            3: expected_y = 32'sd421;
            4: expected_y = 32'sd550;
            5: expected_y = -32'sd745;
            6: expected_y = 32'sd358;
            7: expected_y = -32'sd41;
            8: expected_y = -32'sd1025;
            9: expected_y = 32'sd574;
            10: expected_y = -32'sd441;
            11: expected_y = 32'sd48;
            12: expected_y = 32'sd155;
            13: expected_y = 32'sd542;
            14: expected_y = -32'sd205;
            15: expected_y = 32'sd707;
            default: expected_y = '0;
          endcase
        end
        10: begin
          case (row)
            0: expected_y = -32'sd294;
            1: expected_y = -32'sd305;
            2: expected_y = 32'sd590;
            3: expected_y = 32'sd559;
            4: expected_y = -32'sd113;
            5: expected_y = -32'sd615;
            6: expected_y = -32'sd613;
            7: expected_y = 32'sd423;
            8: expected_y = -32'sd189;
            9: expected_y = 32'sd143;
            10: expected_y = -32'sd1008;
            11: expected_y = 32'sd22;
            12: expected_y = 32'sd315;
            13: expected_y = 32'sd173;
            14: expected_y = 32'sd568;
            15: expected_y = 32'sd553;
            default: expected_y = '0;
          endcase
        end
        11: begin
          case (row)
            0: expected_y = 32'sd169;
            1: expected_y = -32'sd537;
            2: expected_y = -32'sd245;
            3: expected_y = -32'sd478;
            4: expected_y = 32'sd508;
            5: expected_y = 32'sd573;
            6: expected_y = -32'sd293;
            7: expected_y = -32'sd360;
            8: expected_y = 32'sd347;
            9: expected_y = 32'sd106;
            10: expected_y = -32'sd573;
            11: expected_y = 32'sd399;
            12: expected_y = 32'sd547;
            13: expected_y = -32'sd350;
            14: expected_y = -32'sd185;
            15: expected_y = -32'sd769;
            default: expected_y = '0;
          endcase
        end
        12: begin
          case (row)
            0: expected_y = 32'sd666;
            1: expected_y = 32'sd584;
            2: expected_y = 32'sd41;
            3: expected_y = -32'sd759;
            4: expected_y = 32'sd603;
            5: expected_y = -32'sd384;
            6: expected_y = 32'sd41;
            7: expected_y = 32'sd151;
            8: expected_y = -32'sd25;
            9: expected_y = 32'sd177;
            10: expected_y = -32'sd708;
            11: expected_y = -32'sd192;
            12: expected_y = -32'sd610;
            13: expected_y = 32'sd367;
            14: expected_y = 32'sd113;
            15: expected_y = 32'sd97;
            default: expected_y = '0;
          endcase
        end
        13: begin
          case (row)
            0: expected_y = -32'sd21;
            1: expected_y = -32'sd678;
            2: expected_y = 32'sd289;
            3: expected_y = 32'sd569;
            4: expected_y = -32'sd221;
            5: expected_y = -32'sd415;
            6: expected_y = 32'sd731;
            7: expected_y = 32'sd442;
            8: expected_y = 32'sd311;
            9: expected_y = 32'sd1062;
            10: expected_y = 32'sd378;
            11: expected_y = 32'sd10;
            12: expected_y = -32'sd1136;
            13: expected_y = -32'sd184;
            14: expected_y = 32'sd64;
            15: expected_y = 32'sd219;
            default: expected_y = '0;
          endcase
        end
        14: begin
          case (row)
            0: expected_y = -32'sd63;
            1: expected_y = -32'sd383;
            2: expected_y = 32'sd1165;
            3: expected_y = -32'sd42;
            4: expected_y = -32'sd712;
            5: expected_y = 32'sd214;
            6: expected_y = 32'sd24;
            7: expected_y = -32'sd315;
            8: expected_y = 32'sd511;
            9: expected_y = -32'sd99;
            10: expected_y = 32'sd260;
            11: expected_y = 32'sd453;
            12: expected_y = -32'sd795;
            13: expected_y = -32'sd627;
            14: expected_y = 32'sd45;
            15: expected_y = 32'sd618;
            default: expected_y = '0;
          endcase
        end
        15: begin
          case (row)
            0: expected_y = -32'sd462;
            1: expected_y = -32'sd264;
            2: expected_y = 32'sd61;
            3: expected_y = -32'sd403;
            4: expected_y = 32'sd333;
            5: expected_y = 32'sd59;
            6: expected_y = -32'sd206;
            7: expected_y = -32'sd11;
            8: expected_y = 32'sd319;
            9: expected_y = 32'sd819;
            10: expected_y = 32'sd170;
            11: expected_y = -32'sd145;
            12: expected_y = -32'sd728;
            13: expected_y = -32'sd344;
            14: expected_y = 32'sd53;
            15: expected_y = -32'sd12;
            default: expected_y = '0;
          endcase
        end
        16: begin
          case (row)
            0: expected_y = -32'sd153;
            1: expected_y = 32'sd744;
            2: expected_y = 32'sd242;
            3: expected_y = -32'sd49;
            4: expected_y = -32'sd243;
            5: expected_y = 32'sd792;
            6: expected_y = -32'sd276;
            7: expected_y = -32'sd702;
            8: expected_y = 32'sd947;
            9: expected_y = -32'sd680;
            10: expected_y = 32'sd875;
            11: expected_y = -32'sd792;
            12: expected_y = -32'sd891;
            13: expected_y = 32'sd654;
            14: expected_y = 32'sd479;
            15: expected_y = -32'sd375;
            default: expected_y = '0;
          endcase
        end
        17: begin
          case (row)
            0: expected_y = -32'sd660;
            1: expected_y = 32'sd55;
            2: expected_y = 32'sd106;
            3: expected_y = -32'sd180;
            4: expected_y = 32'sd567;
            5: expected_y = 32'sd441;
            6: expected_y = -32'sd496;
            7: expected_y = -32'sd878;
            8: expected_y = -32'sd551;
            9: expected_y = 32'sd104;
            10: expected_y = 32'sd12;
            11: expected_y = -32'sd789;
            12: expected_y = -32'sd550;
            13: expected_y = -32'sd442;
            14: expected_y = 32'sd432;
            15: expected_y = 32'sd278;
            default: expected_y = '0;
          endcase
        end
        18: begin
          case (row)
            0: expected_y = -32'sd296;
            1: expected_y = -32'sd585;
            2: expected_y = 32'sd757;
            3: expected_y = 32'sd977;
            4: expected_y = 32'sd202;
            5: expected_y = -32'sd272;
            6: expected_y = -32'sd280;
            7: expected_y = -32'sd863;
            8: expected_y = -32'sd427;
            9: expected_y = -32'sd245;
            10: expected_y = -32'sd73;
            11: expected_y = -32'sd136;
            12: expected_y = -32'sd446;
            13: expected_y = 32'sd107;
            14: expected_y = -32'sd322;
            15: expected_y = 32'sd1182;
            default: expected_y = '0;
          endcase
        end
        19: begin
          case (row)
            0: expected_y = 32'sd33;
            1: expected_y = 32'sd189;
            2: expected_y = 32'sd57;
            3: expected_y = 32'sd119;
            4: expected_y = -32'sd404;
            5: expected_y = -32'sd386;
            6: expected_y = 32'sd478;
            7: expected_y = 32'sd620;
            8: expected_y = -32'sd274;
            9: expected_y = 32'sd22;
            10: expected_y = 32'sd78;
            11: expected_y = -32'sd379;
            12: expected_y = 32'sd146;
            13: expected_y = -32'sd807;
            14: expected_y = 32'sd86;
            15: expected_y = 32'sd442;
            default: expected_y = '0;
          endcase
        end
        20: begin
          case (row)
            0: expected_y = 32'sd27;
            1: expected_y = 32'sd1132;
            2: expected_y = -32'sd85;
            3: expected_y = 32'sd213;
            4: expected_y = -32'sd895;
            5: expected_y = -32'sd22;
            6: expected_y = -32'sd207;
            7: expected_y = 32'sd429;
            8: expected_y = -32'sd13;
            9: expected_y = -32'sd438;
            10: expected_y = 32'sd263;
            11: expected_y = 32'sd174;
            12: expected_y = -32'sd409;
            13: expected_y = -32'sd349;
            14: expected_y = -32'sd259;
            15: expected_y = -32'sd282;
            default: expected_y = '0;
          endcase
        end
        21: begin
          case (row)
            0: expected_y = -32'sd356;
            1: expected_y = 32'sd328;
            2: expected_y = -32'sd388;
            3: expected_y = 32'sd426;
            4: expected_y = -32'sd564;
            5: expected_y = 32'sd247;
            6: expected_y = 32'sd203;
            7: expected_y = 32'sd771;
            8: expected_y = 32'sd273;
            9: expected_y = -32'sd414;
            10: expected_y = -32'sd323;
            11: expected_y = 32'sd231;
            12: expected_y = -32'sd593;
            13: expected_y = 32'sd172;
            14: expected_y = 32'sd386;
            15: expected_y = -32'sd533;
            default: expected_y = '0;
          endcase
        end
        22: begin
          case (row)
            0: expected_y = -32'sd35;
            1: expected_y = -32'sd957;
            2: expected_y = 32'sd474;
            3: expected_y = -32'sd472;
            4: expected_y = 32'sd291;
            5: expected_y = -32'sd56;
            6: expected_y = 32'sd475;
            7: expected_y = -32'sd613;
            8: expected_y = 32'sd325;
            9: expected_y = 32'sd568;
            10: expected_y = 32'sd260;
            11: expected_y = 32'sd324;
            12: expected_y = -32'sd283;
            13: expected_y = -32'sd37;
            14: expected_y = 32'sd230;
            15: expected_y = 32'sd89;
            default: expected_y = '0;
          endcase
        end
        23: begin
          case (row)
            0: expected_y = 32'sd537;
            1: expected_y = 32'sd1157;
            2: expected_y = 32'sd168;
            3: expected_y = 32'sd438;
            4: expected_y = 32'sd93;
            5: expected_y = 32'sd110;
            6: expected_y = -32'sd426;
            7: expected_y = 32'sd316;
            8: expected_y = 32'sd27;
            9: expected_y = -32'sd649;
            10: expected_y = 32'sd134;
            11: expected_y = 32'sd323;
            12: expected_y = -32'sd96;
            13: expected_y = 32'sd207;
            14: expected_y = -32'sd358;
            15: expected_y = -32'sd125;
            default: expected_y = '0;
          endcase
        end
        24: begin
          case (row)
            0: expected_y = 32'sd233;
            1: expected_y = 32'sd380;
            2: expected_y = -32'sd1218;
            3: expected_y = 32'sd342;
            4: expected_y = -32'sd704;
            5: expected_y = -32'sd119;
            6: expected_y = 32'sd316;
            7: expected_y = 32'sd1199;
            8: expected_y = 32'sd432;
            9: expected_y = -32'sd467;
            10: expected_y = 32'sd251;
            11: expected_y = 32'sd144;
            12: expected_y = 32'sd272;
            13: expected_y = -32'sd128;
            14: expected_y = 32'sd1146;
            15: expected_y = 32'sd320;
            default: expected_y = '0;
          endcase
        end
        25: begin
          case (row)
            0: expected_y = 32'sd209;
            1: expected_y = -32'sd280;
            2: expected_y = 32'sd311;
            3: expected_y = -32'sd410;
            4: expected_y = 32'sd56;
            5: expected_y = 32'sd118;
            6: expected_y = -32'sd405;
            7: expected_y = 32'sd151;
            8: expected_y = 32'sd334;
            9: expected_y = 32'sd443;
            10: expected_y = 32'sd620;
            11: expected_y = -32'sd494;
            12: expected_y = -32'sd18;
            13: expected_y = 32'sd86;
            14: expected_y = -32'sd1107;
            15: expected_y = 32'sd286;
            default: expected_y = '0;
          endcase
        end
        26: begin
          case (row)
            0: expected_y = 32'sd312;
            1: expected_y = -32'sd429;
            2: expected_y = -32'sd175;
            3: expected_y = -32'sd466;
            4: expected_y = 32'sd479;
            5: expected_y = 32'sd449;
            6: expected_y = 32'sd55;
            7: expected_y = -32'sd561;
            8: expected_y = 32'sd131;
            9: expected_y = 32'sd62;
            10: expected_y = -32'sd579;
            11: expected_y = 32'sd485;
            12: expected_y = -32'sd376;
            13: expected_y = 32'sd523;
            14: expected_y = 32'sd497;
            15: expected_y = 32'sd35;
            default: expected_y = '0;
          endcase
        end
        27: begin
          case (row)
            0: expected_y = 32'sd689;
            1: expected_y = 32'sd606;
            2: expected_y = 32'sd41;
            3: expected_y = 32'sd66;
            4: expected_y = -32'sd271;
            5: expected_y = -32'sd372;
            6: expected_y = 32'sd433;
            7: expected_y = 32'sd697;
            8: expected_y = 32'sd58;
            9: expected_y = 32'sd55;
            10: expected_y = -32'sd18;
            11: expected_y = 32'sd33;
            12: expected_y = -32'sd468;
            13: expected_y = 32'sd210;
            14: expected_y = 32'sd504;
            15: expected_y = -32'sd24;
            default: expected_y = '0;
          endcase
        end
        28: begin
          case (row)
            0: expected_y = 32'sd282;
            1: expected_y = -32'sd602;
            2: expected_y = -32'sd745;
            3: expected_y = 32'sd545;
            4: expected_y = -32'sd197;
            5: expected_y = -32'sd466;
            6: expected_y = 32'sd8;
            7: expected_y = -32'sd517;
            8: expected_y = 32'sd318;
            9: expected_y = 32'sd206;
            10: expected_y = -32'sd16;
            11: expected_y = -32'sd43;
            12: expected_y = 32'sd237;
            13: expected_y = -32'sd75;
            14: expected_y = -32'sd1124;
            15: expected_y = 32'sd247;
            default: expected_y = '0;
          endcase
        end
        29: begin
          case (row)
            0: expected_y = 32'sd355;
            1: expected_y = 32'sd1090;
            2: expected_y = -32'sd30;
            3: expected_y = 32'sd192;
            4: expected_y = -32'sd874;
            5: expected_y = -32'sd382;
            6: expected_y = 32'sd85;
            7: expected_y = -32'sd488;
            8: expected_y = 32'sd823;
            9: expected_y = -32'sd199;
            10: expected_y = 32'sd787;
            11: expected_y = 32'sd53;
            12: expected_y = 32'sd288;
            13: expected_y = -32'sd488;
            14: expected_y = 32'sd26;
            15: expected_y = -32'sd148;
            default: expected_y = '0;
          endcase
        end
        30: begin
          case (row)
            0: expected_y = -32'sd750;
            1: expected_y = 32'sd20;
            2: expected_y = 32'sd370;
            3: expected_y = -32'sd57;
            4: expected_y = -32'sd161;
            5: expected_y = 32'sd634;
            6: expected_y = -32'sd160;
            7: expected_y = -32'sd688;
            8: expected_y = -32'sd300;
            9: expected_y = -32'sd341;
            10: expected_y = -32'sd229;
            11: expected_y = 32'sd623;
            12: expected_y = -32'sd24;
            13: expected_y = 32'sd500;
            14: expected_y = -32'sd248;
            15: expected_y = -32'sd175;
            default: expected_y = '0;
          endcase
        end
        31: begin
          case (row)
            0: expected_y = -32'sd825;
            1: expected_y = -32'sd389;
            2: expected_y = 32'sd398;
            3: expected_y = 32'sd87;
            4: expected_y = -32'sd286;
            5: expected_y = -32'sd325;
            6: expected_y = -32'sd287;
            7: expected_y = 32'sd304;
            8: expected_y = -32'sd195;
            9: expected_y = -32'sd88;
            10: expected_y = -32'sd92;
            11: expected_y = 32'sd336;
            12: expected_y = 32'sd602;
            13: expected_y = -32'sd481;
            14: expected_y = 32'sd68;
            15: expected_y = 32'sd171;
            default: expected_y = '0;
          endcase
        end
        32: begin
          case (row)
            0: expected_y = 32'sd673;
            1: expected_y = 32'sd677;
            2: expected_y = -32'sd322;
            3: expected_y = -32'sd90;
            4: expected_y = 32'sd102;
            5: expected_y = 32'sd724;
            6: expected_y = 32'sd212;
            7: expected_y = 32'sd319;
            8: expected_y = -32'sd260;
            9: expected_y = 32'sd130;
            10: expected_y = -32'sd315;
            11: expected_y = -32'sd1296;
            12: expected_y = -32'sd105;
            13: expected_y = 32'sd605;
            14: expected_y = 32'sd617;
            15: expected_y = 32'sd192;
            default: expected_y = '0;
          endcase
        end
        33: begin
          case (row)
            0: expected_y = 32'sd234;
            1: expected_y = -32'sd169;
            2: expected_y = 32'sd143;
            3: expected_y = -32'sd559;
            4: expected_y = -32'sd387;
            5: expected_y = -32'sd552;
            6: expected_y = 32'sd674;
            7: expected_y = 32'sd683;
            8: expected_y = -32'sd160;
            9: expected_y = -32'sd464;
            10: expected_y = 32'sd639;
            11: expected_y = -32'sd470;
            12: expected_y = 32'sd167;
            13: expected_y = 32'sd530;
            14: expected_y = -32'sd79;
            15: expected_y = 32'sd474;
            default: expected_y = '0;
          endcase
        end
        34: begin
          case (row)
            0: expected_y = -32'sd290;
            1: expected_y = -32'sd323;
            2: expected_y = 32'sd1172;
            3: expected_y = -32'sd524;
            4: expected_y = 32'sd240;
            5: expected_y = 32'sd279;
            6: expected_y = -32'sd522;
            7: expected_y = -32'sd472;
            8: expected_y = -32'sd285;
            9: expected_y = 32'sd734;
            10: expected_y = -32'sd170;
            11: expected_y = -32'sd203;
            12: expected_y = 32'sd2;
            13: expected_y = 32'sd283;
            14: expected_y = -32'sd717;
            15: expected_y = 32'sd125;
            default: expected_y = '0;
          endcase
        end
        35: begin
          case (row)
            0: expected_y = -32'sd156;
            1: expected_y = -32'sd334;
            2: expected_y = 32'sd599;
            3: expected_y = -32'sd105;
            4: expected_y = 32'sd387;
            5: expected_y = 32'sd126;
            6: expected_y = 32'sd39;
            7: expected_y = -32'sd159;
            8: expected_y = -32'sd380;
            9: expected_y = -32'sd329;
            10: expected_y = -32'sd987;
            11: expected_y = 32'sd174;
            12: expected_y = 32'sd51;
            13: expected_y = -32'sd263;
            14: expected_y = -32'sd644;
            15: expected_y = -32'sd214;
            default: expected_y = '0;
          endcase
        end
        36: begin
          case (row)
            0: expected_y = 32'sd227;
            1: expected_y = -32'sd17;
            2: expected_y = -32'sd235;
            3: expected_y = 32'sd174;
            4: expected_y = 32'sd364;
            5: expected_y = -32'sd219;
            6: expected_y = -32'sd638;
            7: expected_y = 32'sd558;
            8: expected_y = -32'sd317;
            9: expected_y = 32'sd409;
            10: expected_y = -32'sd572;
            11: expected_y = 32'sd148;
            12: expected_y = 32'sd699;
            13: expected_y = 32'sd711;
            14: expected_y = -32'sd110;
            15: expected_y = -32'sd200;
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
    set_x(1, 53);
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
    set_x(40, -109);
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
    set_x(61, 9);
    set_x(62, 51);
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
    set_x(0, 34);
    set_x(1, 48);
    set_x(2, 55);
    set_x(3, -81);
    set_x(4, 92);
    set_x(5, -78);
    set_x(6, 13);
    set_x(7, -25);
    set_x(8, -62);
    set_x(9, 13);
    set_x(10, -11);
    set_x(11, 113);
    set_x(12, 50);
    set_x(13, 114);
    set_x(14, -40);
    set_x(15, 2);
    set_x(16, -53);
    set_x(17, 62);
    set_x(18, 64);
    set_x(19, 48);
    set_x(20, -30);
    set_x(21, -94);
    set_x(22, -112);
    set_x(23, 0);
    set_x(24, 57);
    set_x(25, 109);
    set_x(26, -19);
    set_x(27, 25);
    set_x(28, 5);
    set_x(29, 125);
    set_x(30, 30);
    set_x(31, 45);
    set_x(32, -59);
    set_x(33, 29);
    set_x(34, 90);
    set_x(35, -81);
    set_x(36, -95);
    set_x(37, 34);
    set_x(38, 9);
    set_x(39, -37);
    set_x(40, -88);
    set_x(41, -121);
    set_x(42, 110);
    set_x(43, -7);
    set_x(44, -14);
    set_x(45, -40);
    set_x(46, -87);
    set_x(47, 81);
    set_x(48, 23);
    set_x(49, -52);
    set_x(50, -12);
    set_x(51, -46);
    set_x(52, 66);
    set_x(53, 20);
    set_x(54, -60);
    set_x(55, 54);
    set_x(56, 15);
    set_x(57, -123);
    set_x(58, 20);
    set_x(59, -10);
    set_x(60, -119);
    set_x(61, 0);
    set_x(62, -19);
    set_x(63, 79);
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
    set_x(0, -68);
    set_x(1, 115);
    set_x(2, -16);
    set_x(3, 112);
    set_x(4, 103);
    set_x(5, 1);
    set_x(6, 74);
    set_x(7, 114);
    set_x(8, -52);
    set_x(9, 3);
    set_x(10, -11);
    set_x(11, 96);
    set_x(12, -35);
    set_x(13, -26);
    set_x(14, 126);
    set_x(15, 41);
    set_x(16, 40);
    set_x(17, 57);
    set_x(18, 115);
    set_x(19, -45);
    set_x(20, 31);
    set_x(21, 7);
    set_x(22, -123);
    set_x(23, -48);
    set_x(24, 82);
    set_x(25, 40);
    set_x(26, 117);
    set_x(27, 100);
    set_x(28, 93);
    set_x(29, -65);
    set_x(30, -54);
    set_x(31, 19);
    set_x(32, -95);
    set_x(33, 62);
    set_x(34, 70);
    set_x(35, -71);
    set_x(36, 3);
    set_x(37, 5);
    set_x(38, 38);
    set_x(39, 76);
    set_x(40, -46);
    set_x(41, -36);
    set_x(42, -71);
    set_x(43, -85);
    set_x(44, -96);
    set_x(45, 57);
    set_x(46, 65);
    set_x(47, -101);
    set_x(48, -78);
    set_x(49, -105);
    set_x(50, -34);
    set_x(51, 57);
    set_x(52, -71);
    set_x(53, -47);
    set_x(54, -15);
    set_x(55, 1);
    set_x(56, -40);
    set_x(57, -13);
    set_x(58, 99);
    set_x(59, 53);
    set_x(60, 45);
    set_x(61, -3);
    set_x(62, -14);
    set_x(63, 114);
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
    set_x(0, 59);
    set_x(1, -72);
    set_x(2, -79);
    set_x(3, 37);
    set_x(4, -46);
    set_x(5, 75);
    set_x(6, -28);
    set_x(7, -84);
    set_x(8, 112);
    set_x(9, -5);
    set_x(10, -9);
    set_x(11, -90);
    set_x(12, 93);
    set_x(13, -83);
    set_x(14, 8);
    set_x(15, -128);
    set_x(16, -15);
    set_x(17, 80);
    set_x(18, 48);
    set_x(19, 39);
    set_x(20, -38);
    set_x(21, -54);
    set_x(22, -50);
    set_x(23, -25);
    set_x(24, -37);
    set_x(25, -24);
    set_x(26, -45);
    set_x(27, -78);
    set_x(28, -22);
    set_x(29, 74);
    set_x(30, -38);
    set_x(31, 62);
    set_x(32, 100);
    set_x(33, 73);
    set_x(34, 45);
    set_x(35, -102);
    set_x(36, -47);
    set_x(37, 110);
    set_x(38, -80);
    set_x(39, 7);
    set_x(40, -54);
    set_x(41, -24);
    set_x(42, 28);
    set_x(43, -108);
    set_x(44, 66);
    set_x(45, 35);
    set_x(46, 86);
    set_x(47, -108);
    set_x(48, -80);
    set_x(49, 78);
    set_x(50, -15);
    set_x(51, 106);
    set_x(52, 115);
    set_x(53, -23);
    set_x(54, 113);
    set_x(55, -22);
    set_x(56, -27);
    set_x(57, -58);
    set_x(58, 57);
    set_x(59, 6);
    set_x(60, 76);
    set_x(61, -67);
    set_x(62, 98);
    set_x(63, -6);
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
    set_x(0, -27);
    set_x(1, -31);
    set_x(2, 1);
    set_x(3, -88);
    set_x(4, 74);
    set_x(5, -74);
    set_x(6, -110);
    set_x(7, -33);
    set_x(8, 43);
    set_x(9, -13);
    set_x(10, 34);
    set_x(11, -87);
    set_x(12, 0);
    set_x(13, -95);
    set_x(14, -109);
    set_x(15, -72);
    set_x(16, -49);
    set_x(17, 63);
    set_x(18, -30);
    set_x(19, -58);
    set_x(20, 55);
    set_x(21, -16);
    set_x(22, -110);
    set_x(23, 71);
    set_x(24, -93);
    set_x(25, -8);
    set_x(26, 93);
    set_x(27, -14);
    set_x(28, -119);
    set_x(29, 17);
    set_x(30, -51);
    set_x(31, 46);
    set_x(32, -15);
    set_x(33, 80);
    set_x(34, -51);
    set_x(35, -62);
    set_x(36, -25);
    set_x(37, -61);
    set_x(38, 123);
    set_x(39, 47);
    set_x(40, 30);
    set_x(41, -13);
    set_x(42, -24);
    set_x(43, -107);
    set_x(44, -84);
    set_x(45, -55);
    set_x(46, -50);
    set_x(47, -40);
    set_x(48, 69);
    set_x(49, -8);
    set_x(50, -19);
    set_x(51, -38);
    set_x(52, -29);
    set_x(53, 17);
    set_x(54, 111);
    set_x(55, 104);
    set_x(56, -53);
    set_x(57, -122);
    set_x(58, -25);
    set_x(59, -127);
    set_x(60, -63);
    set_x(61, 25);
    set_x(62, -117);
    set_x(63, 73);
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
    set_x(0, 89);
    set_x(1, 73);
    set_x(2, -109);
    set_x(3, -72);
    set_x(4, -44);
    set_x(5, -57);
    set_x(6, -104);
    set_x(7, -65);
    set_x(8, 100);
    set_x(9, -110);
    set_x(10, 34);
    set_x(11, -80);
    set_x(12, -118);
    set_x(13, 8);
    set_x(14, -12);
    set_x(15, -31);
    set_x(16, -80);
    set_x(17, -56);
    set_x(18, -125);
    set_x(19, -118);
    set_x(20, 6);
    set_x(21, -30);
    set_x(22, -47);
    set_x(23, -11);
    set_x(24, 124);
    set_x(25, -37);
    set_x(26, -104);
    set_x(27, -49);
    set_x(28, 79);
    set_x(29, -51);
    set_x(30, 20);
    set_x(31, 53);
    set_x(32, 121);
    set_x(33, -65);
    set_x(34, 21);
    set_x(35, 47);
    set_x(36, -45);
    set_x(37, -108);
    set_x(38, 33);
    set_x(39, -75);
    set_x(40, -76);
    set_x(41, -120);
    set_x(42, 83);
    set_x(43, 20);
    set_x(44, -45);
    set_x(45, -48);
    set_x(46, 123);
    set_x(47, 84);
    set_x(48, 105);
    set_x(49, 53);
    set_x(50, -128);
    set_x(51, 123);
    set_x(52, -64);
    set_x(53, 126);
    set_x(54, 126);
    set_x(55, -36);
    set_x(56, -84);
    set_x(57, 76);
    set_x(58, -54);
    set_x(59, -106);
    set_x(60, 34);
    set_x(61, -85);
    set_x(62, -17);
    set_x(63, 85);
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
    set_x(0, -14);
    set_x(1, 73);
    set_x(2, 68);
    set_x(3, -84);
    set_x(4, 30);
    set_x(5, -35);
    set_x(6, -111);
    set_x(7, 12);
    set_x(8, -45);
    set_x(9, -36);
    set_x(10, -2);
    set_x(11, 44);
    set_x(12, -84);
    set_x(13, -40);
    set_x(14, -80);
    set_x(15, -100);
    set_x(16, 61);
    set_x(17, -21);
    set_x(18, 35);
    set_x(19, 69);
    set_x(20, -48);
    set_x(21, 49);
    set_x(22, 65);
    set_x(23, 124);
    set_x(24, -32);
    set_x(25, -21);
    set_x(26, 63);
    set_x(27, 107);
    set_x(28, -62);
    set_x(29, 12);
    set_x(30, -52);
    set_x(31, -73);
    set_x(32, 35);
    set_x(33, -29);
    set_x(34, 14);
    set_x(35, 79);
    set_x(36, 42);
    set_x(37, -128);
    set_x(38, 70);
    set_x(39, -82);
    set_x(40, 94);
    set_x(41, -125);
    set_x(42, -126);
    set_x(43, 52);
    set_x(44, 15);
    set_x(45, 13);
    set_x(46, -77);
    set_x(47, 39);
    set_x(48, 34);
    set_x(49, 117);
    set_x(50, -88);
    set_x(51, 4);
    set_x(52, -53);
    set_x(53, 56);
    set_x(54, -115);
    set_x(55, -95);
    set_x(56, -95);
    set_x(57, 45);
    set_x(58, -43);
    set_x(59, -12);
    set_x(60, -99);
    set_x(61, -61);
    set_x(62, -21);
    set_x(63, -46);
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
    set_x(0, 5);
    set_x(1, -97);
    set_x(2, 18);
    set_x(3, -34);
    set_x(4, 99);
    set_x(5, 60);
    set_x(6, 46);
    set_x(7, 87);
    set_x(8, -45);
    set_x(9, 71);
    set_x(10, -102);
    set_x(11, 83);
    set_x(12, 101);
    set_x(13, 109);
    set_x(14, 83);
    set_x(15, 22);
    set_x(16, -67);
    set_x(17, 77);
    set_x(18, -95);
    set_x(19, -77);
    set_x(20, -105);
    set_x(21, 56);
    set_x(22, -13);
    set_x(23, 30);
    set_x(24, -42);
    set_x(25, 53);
    set_x(26, -40);
    set_x(27, 53);
    set_x(28, -48);
    set_x(29, 54);
    set_x(30, -106);
    set_x(31, -7);
    set_x(32, -119);
    set_x(33, -8);
    set_x(34, -44);
    set_x(35, 51);
    set_x(36, 28);
    set_x(37, -80);
    set_x(38, -124);
    set_x(39, 33);
    set_x(40, 35);
    set_x(41, -23);
    set_x(42, -86);
    set_x(43, -111);
    set_x(44, 36);
    set_x(45, -75);
    set_x(46, 122);
    set_x(47, -114);
    set_x(48, -99);
    set_x(49, -14);
    set_x(50, -33);
    set_x(51, 39);
    set_x(52, 6);
    set_x(53, 61);
    set_x(54, -75);
    set_x(55, -76);
    set_x(56, 72);
    set_x(57, -40);
    set_x(58, 58);
    set_x(59, 49);
    set_x(60, 79);
    set_x(61, 10);
    set_x(62, -61);
    set_x(63, -8);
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
    set_x(0, -75);
    set_x(1, 21);
    set_x(2, 74);
    set_x(3, -114);
    set_x(4, 28);
    set_x(5, -18);
    set_x(6, -68);
    set_x(7, 106);
    set_x(8, 62);
    set_x(9, 81);
    set_x(10, -110);
    set_x(11, -54);
    set_x(12, -74);
    set_x(13, -82);
    set_x(14, 67);
    set_x(15, -52);
    set_x(16, -47);
    set_x(17, -50);
    set_x(18, -111);
    set_x(19, 122);
    set_x(20, 30);
    set_x(21, -95);
    set_x(22, -126);
    set_x(23, -38);
    set_x(24, -126);
    set_x(25, -47);
    set_x(26, 92);
    set_x(27, -107);
    set_x(28, -8);
    set_x(29, -56);
    set_x(30, 31);
    set_x(31, -29);
    set_x(32, 31);
    set_x(33, 92);
    set_x(34, -105);
    set_x(35, 86);
    set_x(36, 105);
    set_x(37, -31);
    set_x(38, 90);
    set_x(39, -73);
    set_x(40, -2);
    set_x(41, -99);
    set_x(42, -41);
    set_x(43, -107);
    set_x(44, -53);
    set_x(45, 55);
    set_x(46, 109);
    set_x(47, -87);
    set_x(48, 117);
    set_x(49, -83);
    set_x(50, 48);
    set_x(51, 106);
    set_x(52, -99);
    set_x(53, -76);
    set_x(54, -125);
    set_x(55, 2);
    set_x(56, -76);
    set_x(57, -117);
    set_x(58, 53);
    set_x(59, -37);
    set_x(60, 119);
    set_x(61, -74);
    set_x(62, -69);
    set_x(63, -59);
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
    set_x(0, 48);
    set_x(1, 21);
    set_x(2, -30);
    set_x(3, -35);
    set_x(4, 118);
    set_x(5, 22);
    set_x(6, 81);
    set_x(7, 24);
    set_x(8, -9);
    set_x(9, -111);
    set_x(10, -20);
    set_x(11, -100);
    set_x(12, -57);
    set_x(13, -81);
    set_x(14, -73);
    set_x(15, 14);
    set_x(16, -126);
    set_x(17, -118);
    set_x(18, -18);
    set_x(19, -75);
    set_x(20, -5);
    set_x(21, -19);
    set_x(22, -6);
    set_x(23, -38);
    set_x(24, -17);
    set_x(25, 20);
    set_x(26, 31);
    set_x(27, 122);
    set_x(28, 81);
    set_x(29, -107);
    set_x(30, 61);
    set_x(31, 3);
    set_x(32, -119);
    set_x(33, 21);
    set_x(34, 70);
    set_x(35, 26);
    set_x(36, -65);
    set_x(37, 115);
    set_x(38, -21);
    set_x(39, -34);
    set_x(40, -31);
    set_x(41, -119);
    set_x(42, 54);
    set_x(43, 31);
    set_x(44, -104);
    set_x(45, -111);
    set_x(46, -13);
    set_x(47, -60);
    set_x(48, -81);
    set_x(49, 90);
    set_x(50, 111);
    set_x(51, 126);
    set_x(52, -125);
    set_x(53, -104);
    set_x(54, -29);
    set_x(55, 65);
    set_x(56, 5);
    set_x(57, -61);
    set_x(58, -45);
    set_x(59, 44);
    set_x(60, -69);
    set_x(61, -126);
    set_x(62, 123);
    set_x(63, 87);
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
    set_x(0, 48);
    set_x(1, -51);
    set_x(2, -38);
    set_x(3, -54);
    set_x(4, -22);
    set_x(5, -80);
    set_x(6, 116);
    set_x(7, 120);
    set_x(8, -58);
    set_x(9, 69);
    set_x(10, 93);
    set_x(11, 38);
    set_x(12, 16);
    set_x(13, -90);
    set_x(14, 72);
    set_x(15, 62);
    set_x(16, -126);
    set_x(17, -14);
    set_x(18, 45);
    set_x(19, 66);
    set_x(20, -33);
    set_x(21, 62);
    set_x(22, 8);
    set_x(23, -40);
    set_x(24, 113);
    set_x(25, -38);
    set_x(26, 13);
    set_x(27, 124);
    set_x(28, 0);
    set_x(29, 82);
    set_x(30, -3);
    set_x(31, 100);
    set_x(32, -126);
    set_x(33, -45);
    set_x(34, 105);
    set_x(35, 126);
    set_x(36, 83);
    set_x(37, 19);
    set_x(38, 103);
    set_x(39, 35);
    set_x(40, -126);
    set_x(41, 22);
    set_x(42, 93);
    set_x(43, -59);
    set_x(44, 67);
    set_x(45, 108);
    set_x(46, -119);
    set_x(47, 47);
    set_x(48, 48);
    set_x(49, 93);
    set_x(50, 12);
    set_x(51, 13);
    set_x(52, -105);
    set_x(53, 50);
    set_x(54, -39);
    set_x(55, 60);
    set_x(56, 76);
    set_x(57, 21);
    set_x(58, 46);
    set_x(59, 33);
    set_x(60, 106);
    set_x(61, -44);
    set_x(62, -102);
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
    set_x(0, -23);
    set_x(1, 52);
    set_x(2, 42);
    set_x(3, -94);
    set_x(4, 80);
    set_x(5, 30);
    set_x(6, 10);
    set_x(7, -104);
    set_x(8, 28);
    set_x(9, -55);
    set_x(10, 51);
    set_x(11, -46);
    set_x(12, 109);
    set_x(13, 51);
    set_x(14, -93);
    set_x(15, -20);
    set_x(16, -105);
    set_x(17, 44);
    set_x(18, 86);
    set_x(19, 18);
    set_x(20, -22);
    set_x(21, 125);
    set_x(22, -61);
    set_x(23, 60);
    set_x(24, -30);
    set_x(25, 5);
    set_x(26, -51);
    set_x(27, 108);
    set_x(28, -25);
    set_x(29, -102);
    set_x(30, 95);
    set_x(31, 47);
    set_x(32, -99);
    set_x(33, 66);
    set_x(34, 68);
    set_x(35, 41);
    set_x(36, -2);
    set_x(37, 2);
    set_x(38, -99);
    set_x(39, -71);
    set_x(40, -99);
    set_x(41, -62);
    set_x(42, 1);
    set_x(43, -72);
    set_x(44, -105);
    set_x(45, -29);
    set_x(46, 23);
    set_x(47, -84);
    set_x(48, -56);
    set_x(49, -123);
    set_x(50, 95);
    set_x(51, 75);
    set_x(52, -11);
    set_x(53, -18);
    set_x(54, -10);
    set_x(55, 79);
    set_x(56, -106);
    set_x(57, 104);
    set_x(58, 117);
    set_x(59, 78);
    set_x(60, -29);
    set_x(61, 48);
    set_x(62, -8);
    set_x(63, 6);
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
    set_x(0, -71);
    set_x(1, 103);
    set_x(2, -128);
    set_x(3, 4);
    set_x(4, -78);
    set_x(5, 40);
    set_x(6, 115);
    set_x(7, 39);
    set_x(8, 119);
    set_x(9, -54);
    set_x(10, 122);
    set_x(11, 57);
    set_x(12, -111);
    set_x(13, 10);
    set_x(14, -34);
    set_x(15, -44);
    set_x(16, 100);
    set_x(17, -111);
    set_x(18, 115);
    set_x(19, -127);
    set_x(20, -67);
    set_x(21, -121);
    set_x(22, 121);
    set_x(23, -99);
    set_x(24, 99);
    set_x(25, 86);
    set_x(26, 106);
    set_x(27, 45);
    set_x(28, -28);
    set_x(29, 96);
    set_x(30, 64);
    set_x(31, 120);
    set_x(32, -106);
    set_x(33, -3);
    set_x(34, -75);
    set_x(35, -127);
    set_x(36, -47);
    set_x(37, 125);
    set_x(38, 18);
    set_x(39, 104);
    set_x(40, -118);
    set_x(41, 9);
    set_x(42, -85);
    set_x(43, 10);
    set_x(44, -128);
    set_x(45, -2);
    set_x(46, 94);
    set_x(47, 88);
    set_x(48, 121);
    set_x(49, -79);
    set_x(50, 65);
    set_x(51, 94);
    set_x(52, 115);
    set_x(53, -16);
    set_x(54, 61);
    set_x(55, -12);
    set_x(56, 38);
    set_x(57, -32);
    set_x(58, -85);
    set_x(59, 122);
    set_x(60, 118);
    set_x(61, 32);
    set_x(62, -65);
    set_x(63, -28);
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
    set_x(0, -76);
    set_x(1, -81);
    set_x(2, -48);
    set_x(3, -80);
    set_x(4, 5);
    set_x(5, -14);
    set_x(6, -46);
    set_x(7, -125);
    set_x(8, 114);
    set_x(9, 31);
    set_x(10, 125);
    set_x(11, 89);
    set_x(12, 95);
    set_x(13, 72);
    set_x(14, -53);
    set_x(15, -74);
    set_x(16, 30);
    set_x(17, -68);
    set_x(18, 108);
    set_x(19, 51);
    set_x(20, 101);
    set_x(21, -38);
    set_x(22, 92);
    set_x(23, -48);
    set_x(24, 23);
    set_x(25, -16);
    set_x(26, -84);
    set_x(27, 95);
    set_x(28, -62);
    set_x(29, 21);
    set_x(30, 86);
    set_x(31, 24);
    set_x(32, 26);
    set_x(33, -86);
    set_x(34, -75);
    set_x(35, -50);
    set_x(36, 1);
    set_x(37, -67);
    set_x(38, -32);
    set_x(39, -24);
    set_x(40, 51);
    set_x(41, -90);
    set_x(42, -121);
    set_x(43, -96);
    set_x(44, -13);
    set_x(45, 50);
    set_x(46, -56);
    set_x(47, -57);
    set_x(48, 51);
    set_x(49, 95);
    set_x(50, -73);
    set_x(51, -94);
    set_x(52, 65);
    set_x(53, 58);
    set_x(54, 61);
    set_x(55, -75);
    set_x(56, 86);
    set_x(57, -26);
    set_x(58, 41);
    set_x(59, 117);
    set_x(60, -32);
    set_x(61, 75);
    set_x(62, -110);
    set_x(63, -79);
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
    set_x(0, 89);
    set_x(1, 58);
    set_x(2, 23);
    set_x(3, -100);
    set_x(4, 92);
    set_x(5, -40);
    set_x(6, -63);
    set_x(7, 117);
    set_x(8, -61);
    set_x(9, 67);
    set_x(10, -20);
    set_x(11, 121);
    set_x(12, -44);
    set_x(13, 53);
    set_x(14, 125);
    set_x(15, 50);
    set_x(16, -35);
    set_x(17, 119);
    set_x(18, 78);
    set_x(19, 98);
    set_x(20, -27);
    set_x(21, -72);
    set_x(22, -16);
    set_x(23, 84);
    set_x(24, 122);
    set_x(25, -31);
    set_x(26, -55);
    set_x(27, 85);
    set_x(28, -37);
    set_x(29, -85);
    set_x(30, -73);
    set_x(31, 57);
    set_x(32, -61);
    set_x(33, 117);
    set_x(34, -68);
    set_x(35, -120);
    set_x(36, -121);
    set_x(37, 79);
    set_x(38, 26);
    set_x(39, 59);
    set_x(40, -82);
    set_x(41, 76);
    set_x(42, -19);
    set_x(43, -79);
    set_x(44, 125);
    set_x(45, 124);
    set_x(46, -9);
    set_x(47, 105);
    set_x(48, 93);
    set_x(49, 91);
    set_x(50, 6);
    set_x(51, 110);
    set_x(52, 57);
    set_x(53, 46);
    set_x(54, 44);
    set_x(55, -11);
    set_x(56, -121);
    set_x(57, 33);
    set_x(58, 29);
    set_x(59, -19);
    set_x(60, -33);
    set_x(61, -17);
    set_x(62, 51);
    set_x(63, -15);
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
    set_x(0, -86);
    set_x(1, 40);
    set_x(2, -74);
    set_x(3, 91);
    set_x(4, 46);
    set_x(5, 103);
    set_x(6, -50);
    set_x(7, -104);
    set_x(8, -94);
    set_x(9, -106);
    set_x(10, -6);
    set_x(11, -31);
    set_x(12, 56);
    set_x(13, -107);
    set_x(14, -48);
    set_x(15, 0);
    set_x(16, -124);
    set_x(17, 103);
    set_x(18, 46);
    set_x(19, -38);
    set_x(20, -94);
    set_x(21, 1);
    set_x(22, -9);
    set_x(23, -18);
    set_x(24, -82);
    set_x(25, -111);
    set_x(26, 5);
    set_x(27, -8);
    set_x(28, -19);
    set_x(29, 81);
    set_x(30, -79);
    set_x(31, -70);
    set_x(32, 78);
    set_x(33, 28);
    set_x(34, -31);
    set_x(35, -61);
    set_x(36, 127);
    set_x(37, -17);
    set_x(38, 8);
    set_x(39, -62);
    set_x(40, -74);
    set_x(41, -57);
    set_x(42, 0);
    set_x(43, 75);
    set_x(44, 43);
    set_x(45, 79);
    set_x(46, -55);
    set_x(47, 3);
    set_x(48, 99);
    set_x(49, 84);
    set_x(50, -67);
    set_x(51, 106);
    set_x(52, -17);
    set_x(53, -50);
    set_x(54, 126);
    set_x(55, -18);
    set_x(56, 105);
    set_x(57, -104);
    set_x(58, -128);
    set_x(59, -87);
    set_x(60, 57);
    set_x(61, 14);
    set_x(62, -67);
    set_x(63, -100);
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
    set_x(0, -31);
    set_x(1, 110);
    set_x(2, 43);
    set_x(3, 70);
    set_x(4, -2);
    set_x(5, -107);
    set_x(6, 55);
    set_x(7, -119);
    set_x(8, -38);
    set_x(9, -94);
    set_x(10, -27);
    set_x(11, -60);
    set_x(12, 84);
    set_x(13, 22);
    set_x(14, -40);
    set_x(15, 60);
    set_x(16, -108);
    set_x(17, 98);
    set_x(18, 49);
    set_x(19, 52);
    set_x(20, 19);
    set_x(21, -18);
    set_x(22, 79);
    set_x(23, 58);
    set_x(24, -91);
    set_x(25, 8);
    set_x(26, 5);
    set_x(27, -111);
    set_x(28, -15);
    set_x(29, 63);
    set_x(30, -68);
    set_x(31, -113);
    set_x(32, 30);
    set_x(33, 98);
    set_x(34, -43);
    set_x(35, -42);
    set_x(36, 125);
    set_x(37, 24);
    set_x(38, -11);
    set_x(39, -127);
    set_x(40, -81);
    set_x(41, 57);
    set_x(42, -42);
    set_x(43, 50);
    set_x(44, 48);
    set_x(45, -5);
    set_x(46, 9);
    set_x(47, -48);
    set_x(48, 85);
    set_x(49, -26);
    set_x(50, 16);
    set_x(51, -12);
    set_x(52, 55);
    set_x(53, 124);
    set_x(54, -52);
    set_x(55, 116);
    set_x(56, -4);
    set_x(57, 72);
    set_x(58, 54);
    set_x(59, 69);
    set_x(60, -75);
    set_x(61, 92);
    set_x(62, -11);
    set_x(63, 27);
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
    set_x(0, -26);
    set_x(1, 60);
    set_x(2, 127);
    set_x(3, 90);
    set_x(4, -72);
    set_x(5, -78);
    set_x(6, -4);
    set_x(7, -93);
    set_x(8, 119);
    set_x(9, -82);
    set_x(10, 118);
    set_x(11, -95);
    set_x(12, 26);
    set_x(13, -6);
    set_x(14, -112);
    set_x(15, 91);
    set_x(16, 124);
    set_x(17, -56);
    set_x(18, -92);
    set_x(19, -41);
    set_x(20, 108);
    set_x(21, 124);
    set_x(22, -33);
    set_x(23, 32);
    set_x(24, -27);
    set_x(25, -15);
    set_x(26, -4);
    set_x(27, 82);
    set_x(28, -57);
    set_x(29, -49);
    set_x(30, -68);
    set_x(31, -53);
    set_x(32, -110);
    set_x(33, 113);
    set_x(34, 14);
    set_x(35, -49);
    set_x(36, -17);
    set_x(37, 66);
    set_x(38, -25);
    set_x(39, 39);
    set_x(40, -51);
    set_x(41, 37);
    set_x(42, 104);
    set_x(43, -70);
    set_x(44, 45);
    set_x(45, -107);
    set_x(46, 17);
    set_x(47, -27);
    set_x(48, 29);
    set_x(49, 3);
    set_x(50, -57);
    set_x(51, 47);
    set_x(52, 88);
    set_x(53, 87);
    set_x(54, -27);
    set_x(55, 91);
    set_x(56, -111);
    set_x(57, -75);
    set_x(58, 98);
    set_x(59, 122);
    set_x(60, -88);
    set_x(61, 6);
    set_x(62, 4);
    set_x(63, 27);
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
    set_x(0, -119);
    set_x(1, 7);
    set_x(2, -70);
    set_x(3, -100);
    set_x(4, -36);
    set_x(5, 113);
    set_x(6, -18);
    set_x(7, -15);
    set_x(8, -42);
    set_x(9, -47);
    set_x(10, -25);
    set_x(11, 32);
    set_x(12, 76);
    set_x(13, -61);
    set_x(14, 26);
    set_x(15, 49);
    set_x(16, 44);
    set_x(17, 40);
    set_x(18, -93);
    set_x(19, 126);
    set_x(20, -29);
    set_x(21, 96);
    set_x(22, 0);
    set_x(23, 78);
    set_x(24, -113);
    set_x(25, -67);
    set_x(26, -100);
    set_x(27, -70);
    set_x(28, 29);
    set_x(29, -76);
    set_x(30, -54);
    set_x(31, 113);
    set_x(32, -2);
    set_x(33, -75);
    set_x(34, -36);
    set_x(35, -64);
    set_x(36, 3);
    set_x(37, -1);
    set_x(38, -55);
    set_x(39, -29);
    set_x(40, 37);
    set_x(41, -81);
    set_x(42, -73);
    set_x(43, -31);
    set_x(44, -82);
    set_x(45, 85);
    set_x(46, -115);
    set_x(47, -16);
    set_x(48, -14);
    set_x(49, 105);
    set_x(50, 94);
    set_x(51, 72);
    set_x(52, -42);
    set_x(53, -82);
    set_x(54, 114);
    set_x(55, 25);
    set_x(56, 105);
    set_x(57, 26);
    set_x(58, -16);
    set_x(59, 46);
    set_x(60, 44);
    set_x(61, -125);
    set_x(62, 92);
    set_x(63, -118);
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
    set_x(0, 41);
    set_x(1, 123);
    set_x(2, 79);
    set_x(3, -74);
    set_x(4, -103);
    set_x(5, -47);
    set_x(6, -105);
    set_x(7, -23);
    set_x(8, 42);
    set_x(9, 26);
    set_x(10, -110);
    set_x(11, -97);
    set_x(12, 81);
    set_x(13, 64);
    set_x(14, 127);
    set_x(15, 73);
    set_x(16, 80);
    set_x(17, -94);
    set_x(18, -119);
    set_x(19, 98);
    set_x(20, -37);
    set_x(21, -48);
    set_x(22, 39);
    set_x(23, -36);
    set_x(24, -108);
    set_x(25, 11);
    set_x(26, -64);
    set_x(27, -57);
    set_x(28, -27);
    set_x(29, 46);
    set_x(30, 81);
    set_x(31, -21);
    set_x(32, -108);
    set_x(33, -65);
    set_x(34, -44);
    set_x(35, -116);
    set_x(36, 96);
    set_x(37, 46);
    set_x(38, -25);
    set_x(39, -7);
    set_x(40, 97);
    set_x(41, -40);
    set_x(42, 69);
    set_x(43, -25);
    set_x(44, 117);
    set_x(45, -105);
    set_x(46, -8);
    set_x(47, -88);
    set_x(48, 114);
    set_x(49, 67);
    set_x(50, 50);
    set_x(51, 83);
    set_x(52, 46);
    set_x(53, -93);
    set_x(54, -97);
    set_x(55, 125);
    set_x(56, 43);
    set_x(57, 110);
    set_x(58, -52);
    set_x(59, 52);
    set_x(60, -113);
    set_x(61, -58);
    set_x(62, -126);
    set_x(63, 58);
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
    set_x(0, 58);
    set_x(1, 113);
    set_x(2, 109);
    set_x(3, 89);
    set_x(4, -33);
    set_x(5, -71);
    set_x(6, 10);
    set_x(7, -19);
    set_x(8, -71);
    set_x(9, -61);
    set_x(10, 9);
    set_x(11, -119);
    set_x(12, 51);
    set_x(13, -24);
    set_x(14, -8);
    set_x(15, -84);
    set_x(16, 104);
    set_x(17, -41);
    set_x(18, -72);
    set_x(19, -73);
    set_x(20, -92);
    set_x(21, 88);
    set_x(22, -70);
    set_x(23, 56);
    set_x(24, -76);
    set_x(25, -122);
    set_x(26, -39);
    set_x(27, 84);
    set_x(28, -93);
    set_x(29, 18);
    set_x(30, 103);
    set_x(31, -50);
    set_x(32, -32);
    set_x(33, 127);
    set_x(34, 126);
    set_x(35, -58);
    set_x(36, -85);
    set_x(37, -65);
    set_x(38, 88);
    set_x(39, 44);
    set_x(40, -95);
    set_x(41, 33);
    set_x(42, 55);
    set_x(43, 98);
    set_x(44, 33);
    set_x(45, -111);
    set_x(46, -105);
    set_x(47, -95);
    set_x(48, -5);
    set_x(49, -35);
    set_x(50, 4);
    set_x(51, -53);
    set_x(52, 92);
    set_x(53, 46);
    set_x(54, -77);
    set_x(55, 64);
    set_x(56, -127);
    set_x(57, -66);
    set_x(58, -124);
    set_x(59, -3);
    set_x(60, -40);
    set_x(61, 90);
    set_x(62, -39);
    set_x(63, 21);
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
    set_x(0, -106);
    set_x(1, -122);
    set_x(2, 79);
    set_x(3, -82);
    set_x(4, 83);
    set_x(5, 98);
    set_x(6, -23);
    set_x(7, -62);
    set_x(8, 39);
    set_x(9, -96);
    set_x(10, -70);
    set_x(11, -6);
    set_x(12, -28);
    set_x(13, 13);
    set_x(14, -105);
    set_x(15, 68);
    set_x(16, 44);
    set_x(17, 15);
    set_x(18, 17);
    set_x(19, 53);
    set_x(20, 102);
    set_x(21, -42);
    set_x(22, 27);
    set_x(23, -71);
    set_x(24, 104);
    set_x(25, 90);
    set_x(26, 125);
    set_x(27, -39);
    set_x(28, 72);
    set_x(29, 4);
    set_x(30, 52);
    set_x(31, 43);
    set_x(32, 104);
    set_x(33, -37);
    set_x(34, 60);
    set_x(35, 85);
    set_x(36, 67);
    set_x(37, 26);
    set_x(38, 13);
    set_x(39, -22);
    set_x(40, 3);
    set_x(41, 28);
    set_x(42, 71);
    set_x(43, 5);
    set_x(44, 112);
    set_x(45, 42);
    set_x(46, -62);
    set_x(47, -64);
    set_x(48, 6);
    set_x(49, -108);
    set_x(50, -5);
    set_x(51, 46);
    set_x(52, -6);
    set_x(53, -6);
    set_x(54, 118);
    set_x(55, -123);
    set_x(56, 9);
    set_x(57, 89);
    set_x(58, -104);
    set_x(59, 19);
    set_x(60, -99);
    set_x(61, 28);
    set_x(62, 43);
    set_x(63, 127);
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
    set_x(0, -112);
    set_x(1, -113);
    set_x(2, 11);
    set_x(3, 2);
    set_x(4, 100);
    set_x(5, 36);
    set_x(6, -80);
    set_x(7, 72);
    set_x(8, 108);
    set_x(9, -25);
    set_x(10, 123);
    set_x(11, 120);
    set_x(12, 89);
    set_x(13, -1);
    set_x(14, -101);
    set_x(15, -74);
    set_x(16, -12);
    set_x(17, -13);
    set_x(18, 3);
    set_x(19, -1);
    set_x(20, -104);
    set_x(21, -69);
    set_x(22, -78);
    set_x(23, -116);
    set_x(24, 98);
    set_x(25, 32);
    set_x(26, -119);
    set_x(27, -77);
    set_x(28, 100);
    set_x(29, 57);
    set_x(30, -8);
    set_x(31, -26);
    set_x(32, -68);
    set_x(33, -115);
    set_x(34, 82);
    set_x(35, 60);
    set_x(36, -36);
    set_x(37, -100);
    set_x(38, 34);
    set_x(39, 80);
    set_x(40, 11);
    set_x(41, 8);
    set_x(42, -101);
    set_x(43, -95);
    set_x(44, -22);
    set_x(45, -84);
    set_x(46, 106);
    set_x(47, -12);
    set_x(48, -92);
    set_x(49, 52);
    set_x(50, 2);
    set_x(51, 10);
    set_x(52, 107);
    set_x(53, 115);
    set_x(54, 37);
    set_x(55, 34);
    set_x(56, -83);
    set_x(57, 33);
    set_x(58, -89);
    set_x(59, 116);
    set_x(60, 13);
    set_x(61, -55);
    set_x(62, 23);
    set_x(63, 23);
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
    set_x(0, -61);
    set_x(1, 80);
    set_x(2, 40);
    set_x(3, 89);
    set_x(4, 22);
    set_x(5, -27);
    set_x(6, -122);
    set_x(7, -34);
    set_x(8, -66);
    set_x(9, 52);
    set_x(10, 22);
    set_x(11, -71);
    set_x(12, 46);
    set_x(13, -58);
    set_x(14, -72);
    set_x(15, 114);
    set_x(16, 17);
    set_x(17, -19);
    set_x(18, -111);
    set_x(19, 71);
    set_x(20, -100);
    set_x(21, -68);
    set_x(22, 95);
    set_x(23, 50);
    set_x(24, -73);
    set_x(25, -123);
    set_x(26, -78);
    set_x(27, -45);
    set_x(28, -39);
    set_x(29, 105);
    set_x(30, -29);
    set_x(31, -101);
    set_x(32, -48);
    set_x(33, 16);
    set_x(34, 95);
    set_x(35, 51);
    set_x(36, -67);
    set_x(37, 12);
    set_x(38, 90);
    set_x(39, -71);
    set_x(40, -61);
    set_x(41, -56);
    set_x(42, 109);
    set_x(43, 93);
    set_x(44, -17);
    set_x(45, 25);
    set_x(46, 38);
    set_x(47, -41);
    set_x(48, 2);
    set_x(49, -96);
    set_x(50, 16);
    set_x(51, 12);
    set_x(52, -6);
    set_x(53, 28);
    set_x(54, 123);
    set_x(55, 10);
    set_x(56, -127);
    set_x(57, 60);
    set_x(58, 53);
    set_x(59, -14);
    set_x(60, 74);
    set_x(61, -113);
    set_x(62, 44);
    set_x(63, -76);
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
    set_x(0, 20);
    set_x(1, -74);
    set_x(2, -2);
    set_x(3, 112);
    set_x(4, 64);
    set_x(5, -84);
    set_x(6, -80);
    set_x(7, -74);
    set_x(8, -73);
    set_x(9, -35);
    set_x(10, -6);
    set_x(11, 80);
    set_x(12, -128);
    set_x(13, 91);
    set_x(14, 110);
    set_x(15, -38);
    set_x(16, -105);
    set_x(17, 125);
    set_x(18, -119);
    set_x(19, -116);
    set_x(20, -91);
    set_x(21, 47);
    set_x(22, 39);
    set_x(23, -115);
    set_x(24, 75);
    set_x(25, -96);
    set_x(26, -118);
    set_x(27, 51);
    set_x(28, 121);
    set_x(29, -9);
    set_x(30, -40);
    set_x(31, -27);
    set_x(32, 114);
    set_x(33, -22);
    set_x(34, -83);
    set_x(35, 43);
    set_x(36, -112);
    set_x(37, 31);
    set_x(38, -43);
    set_x(39, -102);
    set_x(40, -76);
    set_x(41, 64);
    set_x(42, -12);
    set_x(43, 21);
    set_x(44, 102);
    set_x(45, -22);
    set_x(46, -112);
    set_x(47, 42);
    set_x(48, -60);
    set_x(49, -90);
    set_x(50, 24);
    set_x(51, 93);
    set_x(52, -4);
    set_x(53, 79);
    set_x(54, 1);
    set_x(55, 118);
    set_x(56, -113);
    set_x(57, 54);
    set_x(58, -104);
    set_x(59, -59);
    set_x(60, 3);
    set_x(61, 76);
    set_x(62, 41);
    set_x(63, 1);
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
    set_x(0, -106);
    set_x(1, 57);
    set_x(2, 52);
    set_x(3, 7);
    set_x(4, -13);
    set_x(5, 26);
    set_x(6, -73);
    set_x(7, -60);
    set_x(8, -40);
    set_x(9, -93);
    set_x(10, -78);
    set_x(11, -26);
    set_x(12, -81);
    set_x(13, -105);
    set_x(14, 49);
    set_x(15, 76);
    set_x(16, 127);
    set_x(17, -85);
    set_x(18, 16);
    set_x(19, 70);
    set_x(20, -46);
    set_x(21, -119);
    set_x(22, 98);
    set_x(23, -62);
    set_x(24, -28);
    set_x(25, 95);
    set_x(26, -16);
    set_x(27, -122);
    set_x(28, -127);
    set_x(29, 119);
    set_x(30, -119);
    set_x(31, 63);
    set_x(32, -39);
    set_x(33, -108);
    set_x(34, 30);
    set_x(35, -45);
    set_x(36, 120);
    set_x(37, -17);
    set_x(38, 16);
    set_x(39, 43);
    set_x(40, -53);
    set_x(41, -68);
    set_x(42, 69);
    set_x(43, -81);
    set_x(44, -113);
    set_x(45, 4);
    set_x(46, 100);
    set_x(47, 24);
    set_x(48, -56);
    set_x(49, 86);
    set_x(50, 114);
    set_x(51, -60);
    set_x(52, -90);
    set_x(53, 125);
    set_x(54, -72);
    set_x(55, 116);
    set_x(56, 8);
    set_x(57, 11);
    set_x(58, -57);
    set_x(59, -4);
    set_x(60, 112);
    set_x(61, 69);
    set_x(62, 29);
    set_x(63, -93);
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
    set_x(0, 79);
    set_x(1, -3);
    set_x(2, -95);
    set_x(3, -99);
    set_x(4, 27);
    set_x(5, 44);
    set_x(6, -54);
    set_x(7, 107);
    set_x(8, 51);
    set_x(9, 64);
    set_x(10, 37);
    set_x(11, 0);
    set_x(12, -28);
    set_x(13, -19);
    set_x(14, 13);
    set_x(15, 57);
    set_x(16, -42);
    set_x(17, 119);
    set_x(18, -57);
    set_x(19, 89);
    set_x(20, 35);
    set_x(21, 119);
    set_x(22, 103);
    set_x(23, -119);
    set_x(24, 13);
    set_x(25, -29);
    set_x(26, 27);
    set_x(27, 21);
    set_x(28, -61);
    set_x(29, 101);
    set_x(30, 121);
    set_x(31, 80);
    set_x(32, 32);
    set_x(33, -113);
    set_x(34, 57);
    set_x(35, -116);
    set_x(36, 50);
    set_x(37, 113);
    set_x(38, 10);
    set_x(39, 108);
    set_x(40, -60);
    set_x(41, 58);
    set_x(42, -120);
    set_x(43, 57);
    set_x(44, 113);
    set_x(45, -15);
    set_x(46, 96);
    set_x(47, 85);
    set_x(48, 59);
    set_x(49, 48);
    set_x(50, -115);
    set_x(51, 55);
    set_x(52, 36);
    set_x(53, -56);
    set_x(54, 93);
    set_x(55, 91);
    set_x(56, -107);
    set_x(57, 38);
    set_x(58, -53);
    set_x(59, 116);
    set_x(60, -97);
    set_x(61, 26);
    set_x(62, 21);
    set_x(63, -53);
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
    set_x(0, -3);
    set_x(1, -6);
    set_x(2, 63);
    set_x(3, -4);
    set_x(4, 123);
    set_x(5, 97);
    set_x(6, 27);
    set_x(7, 93);
    set_x(8, 96);
    set_x(9, -60);
    set_x(10, 100);
    set_x(11, -100);
    set_x(12, -69);
    set_x(13, -2);
    set_x(14, -103);
    set_x(15, -88);
    set_x(16, -108);
    set_x(17, -17);
    set_x(18, 67);
    set_x(19, -41);
    set_x(20, -29);
    set_x(21, 89);
    set_x(22, -9);
    set_x(23, 92);
    set_x(24, -99);
    set_x(25, 115);
    set_x(26, -86);
    set_x(27, 121);
    set_x(28, 54);
    set_x(29, 69);
    set_x(30, -103);
    set_x(31, 42);
    set_x(32, -60);
    set_x(33, 14);
    set_x(34, 86);
    set_x(35, 15);
    set_x(36, 15);
    set_x(37, 117);
    set_x(38, -107);
    set_x(39, 123);
    set_x(40, -36);
    set_x(41, -86);
    set_x(42, -9);
    set_x(43, 43);
    set_x(44, 106);
    set_x(45, 111);
    set_x(46, -51);
    set_x(47, 104);
    set_x(48, 23);
    set_x(49, -125);
    set_x(50, -27);
    set_x(51, -28);
    set_x(52, -119);
    set_x(53, 0);
    set_x(54, 24);
    set_x(55, -120);
    set_x(56, 41);
    set_x(57, -121);
    set_x(58, -77);
    set_x(59, -99);
    set_x(60, 96);
    set_x(61, -23);
    set_x(62, 118);
    set_x(63, 50);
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
    set_x(0, -43);
    set_x(1, 44);
    set_x(2, -13);
    set_x(3, 126);
    set_x(4, 34);
    set_x(5, -122);
    set_x(6, -68);
    set_x(7, 107);
    set_x(8, -65);
    set_x(9, -14);
    set_x(10, 55);
    set_x(11, 81);
    set_x(12, -62);
    set_x(13, -53);
    set_x(14, -33);
    set_x(15, 44);
    set_x(16, 37);
    set_x(17, 25);
    set_x(18, -63);
    set_x(19, 115);
    set_x(20, 24);
    set_x(21, -55);
    set_x(22, 83);
    set_x(23, -16);
    set_x(24, -75);
    set_x(25, 15);
    set_x(26, -8);
    set_x(27, 56);
    set_x(28, -25);
    set_x(29, -57);
    set_x(30, 86);
    set_x(31, -92);
    set_x(32, -57);
    set_x(33, -125);
    set_x(34, 109);
    set_x(35, 45);
    set_x(36, 8);
    set_x(37, 66);
    set_x(38, 115);
    set_x(39, -78);
    set_x(40, 52);
    set_x(41, -88);
    set_x(42, -55);
    set_x(43, -41);
    set_x(44, 56);
    set_x(45, 42);
    set_x(46, 40);
    set_x(47, -48);
    set_x(48, 37);
    set_x(49, -123);
    set_x(50, -83);
    set_x(51, -106);
    set_x(52, 102);
    set_x(53, 13);
    set_x(54, 96);
    set_x(55, -28);
    set_x(56, 45);
    set_x(57, -33);
    set_x(58, 75);
    set_x(59, -44);
    set_x(60, 61);
    set_x(61, 74);
    set_x(62, -120);
    set_x(63, -56);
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
    set_x(0, 94);
    set_x(1, 51);
    set_x(2, -108);
    set_x(3, 5);
    set_x(4, -67);
    set_x(5, 14);
    set_x(6, 0);
    set_x(7, -63);
    set_x(8, -123);
    set_x(9, -124);
    set_x(10, 2);
    set_x(11, -122);
    set_x(12, -24);
    set_x(13, 101);
    set_x(14, -79);
    set_x(15, 13);
    set_x(16, -4);
    set_x(17, 25);
    set_x(18, -55);
    set_x(19, -65);
    set_x(20, -25);
    set_x(21, -124);
    set_x(22, 20);
    set_x(23, -24);
    set_x(24, 82);
    set_x(25, -53);
    set_x(26, 59);
    set_x(27, -107);
    set_x(28, -24);
    set_x(29, 39);
    set_x(30, 126);
    set_x(31, 124);
    set_x(32, -38);
    set_x(33, -70);
    set_x(34, -55);
    set_x(35, -89);
    set_x(36, -65);
    set_x(37, 63);
    set_x(38, 60);
    set_x(39, -78);
    set_x(40, 25);
    set_x(41, 74);
    set_x(42, 6);
    set_x(43, -31);
    set_x(44, 109);
    set_x(45, 82);
    set_x(46, -85);
    set_x(47, 18);
    set_x(48, 33);
    set_x(49, -14);
    set_x(50, 63);
    set_x(51, 125);
    set_x(52, 7);
    set_x(53, -44);
    set_x(54, -59);
    set_x(55, -75);
    set_x(56, 73);
    set_x(57, -111);
    set_x(58, 64);
    set_x(59, 21);
    set_x(60, 127);
    set_x(61, -1);
    set_x(62, -70);
    set_x(63, -124);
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
    set_x(0, -49);
    set_x(1, 6);
    set_x(2, -86);
    set_x(3, -29);
    set_x(4, 121);
    set_x(5, 16);
    set_x(6, -112);
    set_x(7, -115);
    set_x(8, 29);
    set_x(9, 34);
    set_x(10, 33);
    set_x(11, -66);
    set_x(12, 115);
    set_x(13, -13);
    set_x(14, -2);
    set_x(15, 49);
    set_x(16, 13);
    set_x(17, 123);
    set_x(18, 42);
    set_x(19, 126);
    set_x(20, -89);
    set_x(21, 105);
    set_x(22, 95);
    set_x(23, -94);
    set_x(24, 62);
    set_x(25, 107);
    set_x(26, 77);
    set_x(27, -28);
    set_x(28, -125);
    set_x(29, -57);
    set_x(30, 31);
    set_x(31, -12);
    set_x(32, -1);
    set_x(33, -111);
    set_x(34, -89);
    set_x(35, 98);
    set_x(36, -95);
    set_x(37, -101);
    set_x(38, -87);
    set_x(39, 83);
    set_x(40, 55);
    set_x(41, 41);
    set_x(42, 15);
    set_x(43, -29);
    set_x(44, 47);
    set_x(45, 53);
    set_x(46, -113);
    set_x(47, 55);
    set_x(48, -71);
    set_x(49, -110);
    set_x(50, 10);
    set_x(51, -9);
    set_x(52, -106);
    set_x(53, -124);
    set_x(54, 11);
    set_x(55, -58);
    set_x(56, -125);
    set_x(57, 34);
    set_x(58, 76);
    set_x(59, 127);
    set_x(60, -45);
    set_x(61, -95);
    set_x(62, 62);
    set_x(63, -34);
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
    set_x(0, -31);
    set_x(1, -52);
    set_x(2, 92);
    set_x(3, 7);
    set_x(4, 13);
    set_x(5, -59);
    set_x(6, -57);
    set_x(7, 38);
    set_x(8, 37);
    set_x(9, 124);
    set_x(10, -32);
    set_x(11, -67);
    set_x(12, 27);
    set_x(13, 100);
    set_x(14, -52);
    set_x(15, -89);
    set_x(16, -115);
    set_x(17, 110);
    set_x(18, 107);
    set_x(19, -81);
    set_x(20, 23);
    set_x(21, 112);
    set_x(22, 85);
    set_x(23, 80);
    set_x(24, -21);
    set_x(25, -29);
    set_x(26, -108);
    set_x(27, 56);
    set_x(28, -12);
    set_x(29, -93);
    set_x(30, -1);
    set_x(31, -82);
    set_x(32, 95);
    set_x(33, 45);
    set_x(34, 14);
    set_x(35, 38);
    set_x(36, -13);
    set_x(37, -18);
    set_x(38, 9);
    set_x(39, -59);
    set_x(40, 35);
    set_x(41, 110);
    set_x(42, -70);
    set_x(43, 70);
    set_x(44, 123);
    set_x(45, 32);
    set_x(46, -82);
    set_x(47, -71);
    set_x(48, -36);
    set_x(49, -54);
    set_x(50, 63);
    set_x(51, 97);
    set_x(52, 24);
    set_x(53, -79);
    set_x(54, 16);
    set_x(55, 110);
    set_x(56, -19);
    set_x(57, 124);
    set_x(58, -8);
    set_x(59, -97);
    set_x(60, 91);
    set_x(61, -122);
    set_x(62, 5);
    set_x(63, 127);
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
    set_x(0, -123);
    set_x(1, -116);
    set_x(2, 109);
    set_x(3, -127);
    set_x(4, -27);
    set_x(5, 105);
    set_x(6, -122);
    set_x(7, -3);
    set_x(8, 57);
    set_x(9, -31);
    set_x(10, -3);
    set_x(11, -7);
    set_x(12, -34);
    set_x(13, -88);
    set_x(14, -21);
    set_x(15, -31);
    set_x(16, 112);
    set_x(17, -105);
    set_x(18, -29);
    set_x(19, 124);
    set_x(20, 8);
    set_x(21, -25);
    set_x(22, -28);
    set_x(23, 95);
    set_x(24, 89);
    set_x(25, 43);
    set_x(26, -18);
    set_x(27, 54);
    set_x(28, 106);
    set_x(29, -42);
    set_x(30, -27);
    set_x(31, -54);
    set_x(32, 94);
    set_x(33, -82);
    set_x(34, 48);
    set_x(35, -81);
    set_x(36, -40);
    set_x(37, -50);
    set_x(38, -103);
    set_x(39, -67);
    set_x(40, 45);
    set_x(41, 1);
    set_x(42, -51);
    set_x(43, 108);
    set_x(44, 82);
    set_x(45, 100);
    set_x(46, 16);
    set_x(47, -30);
    set_x(48, 75);
    set_x(49, -66);
    set_x(50, -102);
    set_x(51, 38);
    set_x(52, -59);
    set_x(53, 97);
    set_x(54, -126);
    set_x(55, 29);
    set_x(56, -107);
    set_x(57, 97);
    set_x(58, -76);
    set_x(59, -115);
    set_x(60, -87);
    set_x(61, -79);
    set_x(62, 33);
    set_x(63, -66);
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
