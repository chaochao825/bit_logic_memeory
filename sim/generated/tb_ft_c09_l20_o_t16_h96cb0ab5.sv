`timescale 1ns/1ps
module tb_ft_c09_l20_o_t16_h96cb0ab5;
  localparam int XW = 8;
  localparam int ACCW = 32;
  localparam int N = 64;
  localparam int M = 16;
  logic signed [N*XW-1:0] i_x_flat;
  logic signed [M*ACCW-1:0] y_direct;
  logic signed [M*ACCW-1:0] y_pair;
  logic signed [M*ACCW-1:0] y_cse;

  ft_c09_l20_o_t16_h96cb0ab5_direct u_direct (
      .i_x_flat(i_x_flat),
      .o_y_flat(y_direct)
  );
  ft_c09_l20_o_t16_h96cb0ab5_copyneg u_pair (
      .i_x_flat(i_x_flat),
      .o_y_flat(y_pair)
  );
  ft_c09_l20_o_t16_h96cb0ab5_signed_cse u_cse (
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
            0: expected_y = -32'sd254;
            1: expected_y = -32'sd508;
            2: expected_y = -32'sd381;
            3: expected_y = 32'sd254;
            4: expected_y = 32'sd1270;
            5: expected_y = 32'sd635;
            6: expected_y = -32'sd1016;
            7: expected_y = -32'sd889;
            8: expected_y = -32'sd762;
            9: expected_y = -32'sd508;
            10: expected_y = -32'sd1016;
            11: expected_y = -32'sd1143;
            12: expected_y = 32'sd508;
            13: expected_y = -32'sd1143;
            14: expected_y = 32'sd0;
            15: expected_y = 32'sd127;
            default: expected_y = '0;
          endcase
        end
        2: begin
          case (row)
            0: expected_y = 32'sd256;
            1: expected_y = 32'sd512;
            2: expected_y = 32'sd384;
            3: expected_y = -32'sd256;
            4: expected_y = -32'sd1280;
            5: expected_y = -32'sd640;
            6: expected_y = 32'sd1024;
            7: expected_y = 32'sd896;
            8: expected_y = 32'sd768;
            9: expected_y = 32'sd512;
            10: expected_y = 32'sd1024;
            11: expected_y = 32'sd1152;
            12: expected_y = -32'sd512;
            13: expected_y = 32'sd1152;
            14: expected_y = 32'sd0;
            15: expected_y = -32'sd128;
            default: expected_y = '0;
          endcase
        end
        3: begin
          case (row)
            0: expected_y = 32'sd256;
            1: expected_y = -32'sd253;
            2: expected_y = -32'sd636;
            3: expected_y = 32'sd1274;
            4: expected_y = 32'sd505;
            5: expected_y = -32'sd130;
            6: expected_y = 32'sd259;
            7: expected_y = 32'sd896;
            8: expected_y = -32'sd762;
            9: expected_y = -32'sd763;
            10: expected_y = 32'sd2044;
            11: expected_y = -32'sd378;
            12: expected_y = 32'sd763;
            13: expected_y = 32'sd387;
            14: expected_y = -32'sd255;
            15: expected_y = -32'sd383;
            default: expected_y = '0;
          endcase
        end
        4: begin
          case (row)
            0: expected_y = 32'sd17;
            1: expected_y = 32'sd0;
            2: expected_y = -32'sd73;
            3: expected_y = -32'sd107;
            4: expected_y = -32'sd110;
            5: expected_y = -32'sd16;
            6: expected_y = 32'sd0;
            7: expected_y = 32'sd87;
            8: expected_y = -32'sd211;
            9: expected_y = -32'sd124;
            10: expected_y = 32'sd33;
            11: expected_y = -32'sd106;
            12: expected_y = 32'sd107;
            13: expected_y = 32'sd35;
            14: expected_y = 32'sd0;
            15: expected_y = -32'sd108;
            default: expected_y = '0;
          endcase
        end
        5: begin
          case (row)
            0: expected_y = 32'sd246;
            1: expected_y = -32'sd478;
            2: expected_y = -32'sd321;
            3: expected_y = -32'sd107;
            4: expected_y = 32'sd177;
            5: expected_y = 32'sd181;
            6: expected_y = -32'sd882;
            7: expected_y = -32'sd56;
            8: expected_y = 32'sd280;
            9: expected_y = -32'sd190;
            10: expected_y = 32'sd67;
            11: expected_y = 32'sd217;
            12: expected_y = -32'sd234;
            13: expected_y = 32'sd325;
            14: expected_y = 32'sd293;
            15: expected_y = 32'sd147;
            default: expected_y = '0;
          endcase
        end
        6: begin
          case (row)
            0: expected_y = -32'sd458;
            1: expected_y = -32'sd630;
            2: expected_y = 32'sd72;
            3: expected_y = 32'sd463;
            4: expected_y = 32'sd42;
            5: expected_y = 32'sd234;
            6: expected_y = 32'sd901;
            7: expected_y = -32'sd252;
            8: expected_y = 32'sd73;
            9: expected_y = -32'sd18;
            10: expected_y = -32'sd338;
            11: expected_y = -32'sd400;
            12: expected_y = 32'sd334;
            13: expected_y = -32'sd91;
            14: expected_y = -32'sd197;
            15: expected_y = 32'sd183;
            default: expected_y = '0;
          endcase
        end
        7: begin
          case (row)
            0: expected_y = -32'sd904;
            1: expected_y = 32'sd1368;
            2: expected_y = -32'sd595;
            3: expected_y = -32'sd223;
            4: expected_y = -32'sd1241;
            5: expected_y = -32'sd232;
            6: expected_y = 32'sd628;
            7: expected_y = -32'sd233;
            8: expected_y = 32'sd318;
            9: expected_y = 32'sd919;
            10: expected_y = 32'sd401;
            11: expected_y = 32'sd951;
            12: expected_y = -32'sd401;
            13: expected_y = 32'sd236;
            14: expected_y = -32'sd627;
            15: expected_y = 32'sd122;
            default: expected_y = '0;
          endcase
        end
        8: begin
          case (row)
            0: expected_y = 32'sd127;
            1: expected_y = -32'sd133;
            2: expected_y = 32'sd197;
            3: expected_y = 32'sd145;
            4: expected_y = 32'sd155;
            5: expected_y = 32'sd133;
            6: expected_y = -32'sd597;
            7: expected_y = 32'sd156;
            8: expected_y = -32'sd937;
            9: expected_y = -32'sd357;
            10: expected_y = 32'sd788;
            11: expected_y = -32'sd337;
            12: expected_y = 32'sd774;
            13: expected_y = 32'sd367;
            14: expected_y = 32'sd1396;
            15: expected_y = -32'sd190;
            default: expected_y = '0;
          endcase
        end
        9: begin
          case (row)
            0: expected_y = 32'sd295;
            1: expected_y = 32'sd281;
            2: expected_y = -32'sd70;
            3: expected_y = 32'sd24;
            4: expected_y = 32'sd662;
            5: expected_y = -32'sd793;
            6: expected_y = -32'sd757;
            7: expected_y = -32'sd72;
            8: expected_y = -32'sd273;
            9: expected_y = 32'sd33;
            10: expected_y = -32'sd291;
            11: expected_y = -32'sd78;
            12: expected_y = 32'sd811;
            13: expected_y = -32'sd200;
            14: expected_y = 32'sd410;
            15: expected_y = 32'sd233;
            default: expected_y = '0;
          endcase
        end
        10: begin
          case (row)
            0: expected_y = 32'sd135;
            1: expected_y = 32'sd968;
            2: expected_y = 32'sd99;
            3: expected_y = 32'sd393;
            4: expected_y = 32'sd13;
            5: expected_y = -32'sd145;
            6: expected_y = 32'sd343;
            7: expected_y = -32'sd415;
            8: expected_y = -32'sd273;
            9: expected_y = 32'sd700;
            10: expected_y = 32'sd183;
            11: expected_y = -32'sd515;
            12: expected_y = -32'sd47;
            13: expected_y = 32'sd35;
            14: expected_y = 32'sd243;
            15: expected_y = 32'sd115;
            default: expected_y = '0;
          endcase
        end
        11: begin
          case (row)
            0: expected_y = 32'sd96;
            1: expected_y = 32'sd460;
            2: expected_y = 32'sd606;
            3: expected_y = 32'sd241;
            4: expected_y = 32'sd105;
            5: expected_y = 32'sd281;
            6: expected_y = -32'sd87;
            7: expected_y = 32'sd153;
            8: expected_y = -32'sd710;
            9: expected_y = -32'sd192;
            10: expected_y = -32'sd496;
            11: expected_y = 32'sd168;
            12: expected_y = -32'sd597;
            13: expected_y = 32'sd266;
            14: expected_y = 32'sd88;
            15: expected_y = -32'sd506;
            default: expected_y = '0;
          endcase
        end
        12: begin
          case (row)
            0: expected_y = 32'sd69;
            1: expected_y = 32'sd641;
            2: expected_y = -32'sd393;
            3: expected_y = -32'sd22;
            4: expected_y = 32'sd305;
            5: expected_y = -32'sd447;
            6: expected_y = -32'sd326;
            7: expected_y = -32'sd307;
            8: expected_y = -32'sd243;
            9: expected_y = -32'sd186;
            10: expected_y = -32'sd376;
            11: expected_y = -32'sd35;
            12: expected_y = -32'sd125;
            13: expected_y = 32'sd79;
            14: expected_y = 32'sd194;
            15: expected_y = -32'sd550;
            default: expected_y = '0;
          endcase
        end
        13: begin
          case (row)
            0: expected_y = 32'sd305;
            1: expected_y = 32'sd113;
            2: expected_y = 32'sd73;
            3: expected_y = 32'sd575;
            4: expected_y = -32'sd147;
            5: expected_y = 32'sd1089;
            6: expected_y = -32'sd121;
            7: expected_y = -32'sd122;
            8: expected_y = -32'sd341;
            9: expected_y = -32'sd346;
            10: expected_y = 32'sd547;
            11: expected_y = 32'sd344;
            12: expected_y = -32'sd310;
            13: expected_y = 32'sd1466;
            14: expected_y = -32'sd154;
            15: expected_y = 32'sd443;
            default: expected_y = '0;
          endcase
        end
        14: begin
          case (row)
            0: expected_y = 32'sd63;
            1: expected_y = 32'sd115;
            2: expected_y = -32'sd311;
            3: expected_y = 32'sd196;
            4: expected_y = 32'sd33;
            5: expected_y = 32'sd483;
            6: expected_y = -32'sd133;
            7: expected_y = -32'sd720;
            8: expected_y = -32'sd837;
            9: expected_y = -32'sd450;
            10: expected_y = -32'sd153;
            11: expected_y = 32'sd352;
            12: expected_y = -32'sd144;
            13: expected_y = 32'sd140;
            14: expected_y = 32'sd459;
            15: expected_y = 32'sd605;
            default: expected_y = '0;
          endcase
        end
        15: begin
          case (row)
            0: expected_y = -32'sd257;
            1: expected_y = -32'sd81;
            2: expected_y = -32'sd262;
            3: expected_y = 32'sd53;
            4: expected_y = 32'sd945;
            5: expected_y = -32'sd5;
            6: expected_y = -32'sd347;
            7: expected_y = 32'sd227;
            8: expected_y = -32'sd687;
            9: expected_y = -32'sd609;
            10: expected_y = -32'sd405;
            11: expected_y = -32'sd625;
            12: expected_y = 32'sd186;
            13: expected_y = 32'sd263;
            14: expected_y = 32'sd101;
            15: expected_y = 32'sd606;
            default: expected_y = '0;
          endcase
        end
        16: begin
          case (row)
            0: expected_y = 32'sd104;
            1: expected_y = -32'sd361;
            2: expected_y = -32'sd34;
            3: expected_y = -32'sd535;
            4: expected_y = 32'sd305;
            5: expected_y = -32'sd455;
            6: expected_y = -32'sd620;
            7: expected_y = -32'sd36;
            8: expected_y = -32'sd586;
            9: expected_y = -32'sd576;
            10: expected_y = 32'sd580;
            11: expected_y = -32'sd52;
            12: expected_y = 32'sd101;
            13: expected_y = 32'sd107;
            14: expected_y = -32'sd46;
            15: expected_y = -32'sd358;
            default: expected_y = '0;
          endcase
        end
        17: begin
          case (row)
            0: expected_y = -32'sd293;
            1: expected_y = -32'sd45;
            2: expected_y = -32'sd193;
            3: expected_y = 32'sd98;
            4: expected_y = -32'sd570;
            5: expected_y = 32'sd189;
            6: expected_y = 32'sd574;
            7: expected_y = -32'sd402;
            8: expected_y = -32'sd85;
            9: expected_y = 32'sd116;
            10: expected_y = 32'sd649;
            11: expected_y = 32'sd82;
            12: expected_y = -32'sd381;
            13: expected_y = 32'sd436;
            14: expected_y = 32'sd73;
            15: expected_y = -32'sd169;
            default: expected_y = '0;
          endcase
        end
        18: begin
          case (row)
            0: expected_y = -32'sd209;
            1: expected_y = -32'sd485;
            2: expected_y = -32'sd487;
            3: expected_y = -32'sd834;
            4: expected_y = -32'sd667;
            5: expected_y = 32'sd140;
            6: expected_y = 32'sd770;
            7: expected_y = -32'sd120;
            8: expected_y = 32'sd786;
            9: expected_y = 32'sd985;
            10: expected_y = 32'sd1275;
            11: expected_y = 32'sd871;
            12: expected_y = 32'sd302;
            13: expected_y = -32'sd705;
            14: expected_y = -32'sd165;
            15: expected_y = 32'sd804;
            default: expected_y = '0;
          endcase
        end
        19: begin
          case (row)
            0: expected_y = 32'sd620;
            1: expected_y = -32'sd754;
            2: expected_y = 32'sd610;
            3: expected_y = -32'sd322;
            4: expected_y = 32'sd118;
            5: expected_y = -32'sd234;
            6: expected_y = -32'sd485;
            7: expected_y = 32'sd55;
            8: expected_y = -32'sd946;
            9: expected_y = -32'sd221;
            10: expected_y = 32'sd222;
            11: expected_y = 32'sd70;
            12: expected_y = 32'sd238;
            13: expected_y = -32'sd2;
            14: expected_y = -32'sd41;
            15: expected_y = -32'sd751;
            default: expected_y = '0;
          endcase
        end
        20: begin
          case (row)
            0: expected_y = -32'sd433;
            1: expected_y = 32'sd111;
            2: expected_y = -32'sd752;
            3: expected_y = 32'sd609;
            4: expected_y = 32'sd233;
            5: expected_y = 32'sd401;
            6: expected_y = 32'sd1039;
            7: expected_y = -32'sd51;
            8: expected_y = -32'sd78;
            9: expected_y = 32'sd344;
            10: expected_y = 32'sd176;
            11: expected_y = 32'sd201;
            12: expected_y = -32'sd102;
            13: expected_y = -32'sd190;
            14: expected_y = -32'sd514;
            15: expected_y = 32'sd41;
            default: expected_y = '0;
          endcase
        end
        21: begin
          case (row)
            0: expected_y = 32'sd37;
            1: expected_y = 32'sd665;
            2: expected_y = -32'sd362;
            3: expected_y = 32'sd135;
            4: expected_y = -32'sd569;
            5: expected_y = -32'sd541;
            6: expected_y = 32'sd382;
            7: expected_y = 32'sd499;
            8: expected_y = -32'sd184;
            9: expected_y = 32'sd416;
            10: expected_y = 32'sd413;
            11: expected_y = 32'sd30;
            12: expected_y = 32'sd457;
            13: expected_y = -32'sd405;
            14: expected_y = 32'sd507;
            15: expected_y = 32'sd410;
            default: expected_y = '0;
          endcase
        end
        22: begin
          case (row)
            0: expected_y = 32'sd185;
            1: expected_y = -32'sd712;
            2: expected_y = -32'sd342;
            3: expected_y = 32'sd384;
            4: expected_y = 32'sd5;
            5: expected_y = 32'sd232;
            6: expected_y = 32'sd389;
            7: expected_y = 32'sd82;
            8: expected_y = 32'sd78;
            9: expected_y = 32'sd491;
            10: expected_y = -32'sd285;
            11: expected_y = -32'sd125;
            12: expected_y = 32'sd236;
            13: expected_y = -32'sd133;
            14: expected_y = 32'sd327;
            15: expected_y = -32'sd70;
            default: expected_y = '0;
          endcase
        end
        23: begin
          case (row)
            0: expected_y = -32'sd491;
            1: expected_y = 32'sd951;
            2: expected_y = -32'sd16;
            3: expected_y = 32'sd562;
            4: expected_y = 32'sd20;
            5: expected_y = -32'sd211;
            6: expected_y = 32'sd440;
            7: expected_y = -32'sd334;
            8: expected_y = 32'sd1027;
            9: expected_y = 32'sd540;
            10: expected_y = -32'sd1039;
            11: expected_y = 32'sd266;
            12: expected_y = 32'sd725;
            13: expected_y = -32'sd22;
            14: expected_y = -32'sd234;
            15: expected_y = 32'sd278;
            default: expected_y = '0;
          endcase
        end
        24: begin
          case (row)
            0: expected_y = -32'sd180;
            1: expected_y = -32'sd28;
            2: expected_y = -32'sd212;
            3: expected_y = 32'sd92;
            4: expected_y = -32'sd88;
            5: expected_y = -32'sd177;
            6: expected_y = 32'sd149;
            7: expected_y = 32'sd57;
            8: expected_y = 32'sd1265;
            9: expected_y = 32'sd219;
            10: expected_y = 32'sd596;
            11: expected_y = -32'sd42;
            12: expected_y = 32'sd44;
            13: expected_y = 32'sd343;
            14: expected_y = 32'sd215;
            15: expected_y = 32'sd118;
            default: expected_y = '0;
          endcase
        end
        25: begin
          case (row)
            0: expected_y = -32'sd615;
            1: expected_y = -32'sd87;
            2: expected_y = -32'sd292;
            3: expected_y = 32'sd123;
            4: expected_y = -32'sd457;
            5: expected_y = 32'sd55;
            6: expected_y = 32'sd957;
            7: expected_y = 32'sd6;
            8: expected_y = -32'sd896;
            9: expected_y = 32'sd154;
            10: expected_y = -32'sd119;
            11: expected_y = 32'sd189;
            12: expected_y = 32'sd306;
            13: expected_y = -32'sd308;
            14: expected_y = -32'sd141;
            15: expected_y = 32'sd334;
            default: expected_y = '0;
          endcase
        end
        26: begin
          case (row)
            0: expected_y = 32'sd90;
            1: expected_y = 32'sd236;
            2: expected_y = -32'sd145;
            3: expected_y = -32'sd314;
            4: expected_y = 32'sd668;
            5: expected_y = -32'sd94;
            6: expected_y = -32'sd968;
            7: expected_y = -32'sd107;
            8: expected_y = -32'sd220;
            9: expected_y = -32'sd291;
            10: expected_y = 32'sd299;
            11: expected_y = -32'sd240;
            12: expected_y = -32'sd23;
            13: expected_y = -32'sd109;
            14: expected_y = 32'sd149;
            15: expected_y = 32'sd71;
            default: expected_y = '0;
          endcase
        end
        27: begin
          case (row)
            0: expected_y = -32'sd437;
            1: expected_y = 32'sd212;
            2: expected_y = 32'sd130;
            3: expected_y = -32'sd220;
            4: expected_y = 32'sd70;
            5: expected_y = -32'sd440;
            6: expected_y = 32'sd66;
            7: expected_y = 32'sd322;
            8: expected_y = 32'sd607;
            9: expected_y = 32'sd460;
            10: expected_y = -32'sd976;
            11: expected_y = 32'sd296;
            12: expected_y = 32'sd830;
            13: expected_y = 32'sd253;
            14: expected_y = -32'sd94;
            15: expected_y = -32'sd165;
            default: expected_y = '0;
          endcase
        end
        28: begin
          case (row)
            0: expected_y = -32'sd509;
            1: expected_y = -32'sd948;
            2: expected_y = 32'sd108;
            3: expected_y = 32'sd101;
            4: expected_y = -32'sd72;
            5: expected_y = -32'sd147;
            6: expected_y = -32'sd365;
            7: expected_y = 32'sd673;
            8: expected_y = -32'sd155;
            9: expected_y = 32'sd259;
            10: expected_y = -32'sd521;
            11: expected_y = 32'sd61;
            12: expected_y = 32'sd162;
            13: expected_y = 32'sd347;
            14: expected_y = -32'sd391;
            15: expected_y = 32'sd1121;
            default: expected_y = '0;
          endcase
        end
        29: begin
          case (row)
            0: expected_y = -32'sd161;
            1: expected_y = -32'sd190;
            2: expected_y = 32'sd206;
            3: expected_y = 32'sd138;
            4: expected_y = -32'sd227;
            5: expected_y = 32'sd196;
            6: expected_y = 32'sd344;
            7: expected_y = -32'sd186;
            8: expected_y = 32'sd846;
            9: expected_y = 32'sd791;
            10: expected_y = 32'sd779;
            11: expected_y = 32'sd660;
            12: expected_y = -32'sd569;
            13: expected_y = 32'sd721;
            14: expected_y = -32'sd456;
            15: expected_y = -32'sd420;
            default: expected_y = '0;
          endcase
        end
        30: begin
          case (row)
            0: expected_y = -32'sd74;
            1: expected_y = 32'sd400;
            2: expected_y = -32'sd517;
            3: expected_y = -32'sd257;
            4: expected_y = -32'sd93;
            5: expected_y = 32'sd319;
            6: expected_y = 32'sd548;
            7: expected_y = 32'sd359;
            8: expected_y = -32'sd10;
            9: expected_y = 32'sd127;
            10: expected_y = 32'sd516;
            11: expected_y = -32'sd215;
            12: expected_y = -32'sd139;
            13: expected_y = -32'sd921;
            14: expected_y = -32'sd1035;
            15: expected_y = 32'sd471;
            default: expected_y = '0;
          endcase
        end
        31: begin
          case (row)
            0: expected_y = 32'sd134;
            1: expected_y = 32'sd743;
            2: expected_y = 32'sd39;
            3: expected_y = -32'sd76;
            4: expected_y = -32'sd100;
            5: expected_y = 32'sd207;
            6: expected_y = 32'sd542;
            7: expected_y = -32'sd124;
            8: expected_y = -32'sd7;
            9: expected_y = 32'sd130;
            10: expected_y = -32'sd138;
            11: expected_y = 32'sd304;
            12: expected_y = -32'sd471;
            13: expected_y = 32'sd180;
            14: expected_y = -32'sd329;
            15: expected_y = 32'sd200;
            default: expected_y = '0;
          endcase
        end
        32: begin
          case (row)
            0: expected_y = 32'sd162;
            1: expected_y = -32'sd21;
            2: expected_y = -32'sd207;
            3: expected_y = 32'sd356;
            4: expected_y = -32'sd552;
            5: expected_y = 32'sd701;
            6: expected_y = -32'sd52;
            7: expected_y = -32'sd116;
            8: expected_y = -32'sd150;
            9: expected_y = -32'sd571;
            10: expected_y = -32'sd75;
            11: expected_y = 32'sd443;
            12: expected_y = 32'sd6;
            13: expected_y = -32'sd92;
            14: expected_y = -32'sd91;
            15: expected_y = 32'sd278;
            default: expected_y = '0;
          endcase
        end
        33: begin
          case (row)
            0: expected_y = 32'sd354;
            1: expected_y = -32'sd396;
            2: expected_y = -32'sd845;
            3: expected_y = 32'sd121;
            4: expected_y = 32'sd159;
            5: expected_y = -32'sd291;
            6: expected_y = 32'sd420;
            7: expected_y = 32'sd177;
            8: expected_y = -32'sd13;
            9: expected_y = -32'sd588;
            10: expected_y = 32'sd582;
            11: expected_y = -32'sd214;
            12: expected_y = -32'sd73;
            13: expected_y = 32'sd673;
            14: expected_y = -32'sd912;
            15: expected_y = -32'sd73;
            default: expected_y = '0;
          endcase
        end
        34: begin
          case (row)
            0: expected_y = -32'sd229;
            1: expected_y = 32'sd416;
            2: expected_y = 32'sd307;
            3: expected_y = 32'sd89;
            4: expected_y = 32'sd146;
            5: expected_y = -32'sd308;
            6: expected_y = 32'sd609;
            7: expected_y = 32'sd461;
            8: expected_y = 32'sd533;
            9: expected_y = -32'sd513;
            10: expected_y = -32'sd1051;
            11: expected_y = -32'sd351;
            12: expected_y = 32'sd89;
            13: expected_y = 32'sd64;
            14: expected_y = -32'sd387;
            15: expected_y = -32'sd224;
            default: expected_y = '0;
          endcase
        end
        35: begin
          case (row)
            0: expected_y = -32'sd59;
            1: expected_y = -32'sd449;
            2: expected_y = 32'sd101;
            3: expected_y = -32'sd298;
            4: expected_y = -32'sd112;
            5: expected_y = 32'sd189;
            6: expected_y = 32'sd637;
            7: expected_y = -32'sd225;
            8: expected_y = -32'sd670;
            9: expected_y = 32'sd24;
            10: expected_y = 32'sd2;
            11: expected_y = 32'sd137;
            12: expected_y = -32'sd487;
            13: expected_y = 32'sd199;
            14: expected_y = -32'sd484;
            15: expected_y = -32'sd67;
            default: expected_y = '0;
          endcase
        end
        36: begin
          case (row)
            0: expected_y = -32'sd20;
            1: expected_y = -32'sd76;
            2: expected_y = 32'sd917;
            3: expected_y = -32'sd77;
            4: expected_y = -32'sd348;
            5: expected_y = 32'sd151;
            6: expected_y = -32'sd447;
            7: expected_y = -32'sd1306;
            8: expected_y = 32'sd252;
            9: expected_y = -32'sd179;
            10: expected_y = 32'sd524;
            11: expected_y = -32'sd395;
            12: expected_y = 32'sd412;
            13: expected_y = 32'sd572;
            14: expected_y = 32'sd201;
            15: expected_y = -32'sd186;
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
    set_x(0, 108);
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
    set_x(13, 89);
    set_x(14, 0);
    set_x(15, 0);
    set_x(16, 0);
    set_x(17, 0);
    set_x(18, 0);
    set_x(19, 0);
    set_x(20, 0);
    set_x(21, 0);
    set_x(22, -2);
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
    set_x(61, -16);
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
    set_x(0, 7);
    set_x(1, -128);
    set_x(2, 65);
    set_x(3, 9);
    set_x(4, -23);
    set_x(5, -29);
    set_x(6, -114);
    set_x(7, 92);
    set_x(8, -22);
    set_x(9, 94);
    set_x(10, 42);
    set_x(11, -124);
    set_x(12, 12);
    set_x(13, -44);
    set_x(14, -3);
    set_x(15, 15);
    set_x(16, -15);
    set_x(17, 109);
    set_x(18, 87);
    set_x(19, -125);
    set_x(20, -39);
    set_x(21, -104);
    set_x(22, -100);
    set_x(23, 75);
    set_x(24, -6);
    set_x(25, -74);
    set_x(26, 117);
    set_x(27, -70);
    set_x(28, 4);
    set_x(29, 103);
    set_x(30, 105);
    set_x(31, -90);
    set_x(32, -80);
    set_x(33, -15);
    set_x(34, 13);
    set_x(35, -2);
    set_x(36, 81);
    set_x(37, -2);
    set_x(38, 54);
    set_x(39, 79);
    set_x(40, 85);
    set_x(41, 101);
    set_x(42, -6);
    set_x(43, 85);
    set_x(44, 71);
    set_x(45, -14);
    set_x(46, -90);
    set_x(47, -15);
    set_x(48, 50);
    set_x(49, -123);
    set_x(50, -9);
    set_x(51, 18);
    set_x(52, 95);
    set_x(53, 11);
    set_x(54, 89);
    set_x(55, -115);
    set_x(56, -11);
    set_x(57, -72);
    set_x(58, 16);
    set_x(59, -126);
    set_x(60, -26);
    set_x(61, 65);
    set_x(62, 26);
    set_x(63, 20);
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
    set_x(0, -110);
    set_x(1, 7);
    set_x(2, 126);
    set_x(3, 102);
    set_x(4, -54);
    set_x(5, -85);
    set_x(6, -117);
    set_x(7, -28);
    set_x(8, 20);
    set_x(9, -21);
    set_x(10, -90);
    set_x(11, -113);
    set_x(12, 67);
    set_x(13, 94);
    set_x(14, 10);
    set_x(15, -10);
    set_x(16, 112);
    set_x(17, -48);
    set_x(18, 33);
    set_x(19, -99);
    set_x(20, -57);
    set_x(21, 29);
    set_x(22, -2);
    set_x(23, -119);
    set_x(24, 24);
    set_x(25, 114);
    set_x(26, 126);
    set_x(27, 61);
    set_x(28, 15);
    set_x(29, 4);
    set_x(30, 125);
    set_x(31, -54);
    set_x(32, -81);
    set_x(33, -115);
    set_x(34, 54);
    set_x(35, -114);
    set_x(36, -119);
    set_x(37, 113);
    set_x(38, -100);
    set_x(39, -108);
    set_x(40, -32);
    set_x(41, 116);
    set_x(42, 90);
    set_x(43, 100);
    set_x(44, -101);
    set_x(45, -10);
    set_x(46, 114);
    set_x(47, -107);
    set_x(48, 80);
    set_x(49, 107);
    set_x(50, -8);
    set_x(51, 27);
    set_x(52, -33);
    set_x(53, -117);
    set_x(54, 103);
    set_x(55, 28);
    set_x(56, 56);
    set_x(57, -85);
    set_x(58, -45);
    set_x(59, -55);
    set_x(60, 110);
    set_x(61, -74);
    set_x(62, 28);
    set_x(63, -14);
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
    set_x(0, 79);
    set_x(1, 122);
    set_x(2, -91);
    set_x(3, -92);
    set_x(4, -47);
    set_x(5, -123);
    set_x(6, -34);
    set_x(7, -116);
    set_x(8, 68);
    set_x(9, 112);
    set_x(10, -79);
    set_x(11, -100);
    set_x(12, 10);
    set_x(13, 100);
    set_x(14, -64);
    set_x(15, 9);
    set_x(16, -68);
    set_x(17, -82);
    set_x(18, 106);
    set_x(19, 120);
    set_x(20, 95);
    set_x(21, -118);
    set_x(22, -87);
    set_x(23, 68);
    set_x(24, -114);
    set_x(25, -41);
    set_x(26, -35);
    set_x(27, 40);
    set_x(28, 40);
    set_x(29, 121);
    set_x(30, 51);
    set_x(31, -75);
    set_x(32, 121);
    set_x(33, 23);
    set_x(34, 45);
    set_x(35, -126);
    set_x(36, 34);
    set_x(37, -109);
    set_x(38, 83);
    set_x(39, 72);
    set_x(40, -74);
    set_x(41, -79);
    set_x(42, 92);
    set_x(43, -12);
    set_x(44, 19);
    set_x(45, 110);
    set_x(46, -118);
    set_x(47, -48);
    set_x(48, -118);
    set_x(49, 23);
    set_x(50, 11);
    set_x(51, -89);
    set_x(52, -76);
    set_x(53, -48);
    set_x(54, 108);
    set_x(55, 74);
    set_x(56, 3);
    set_x(57, -126);
    set_x(58, -28);
    set_x(59, 59);
    set_x(60, -83);
    set_x(61, 6);
    set_x(62, 20);
    set_x(63, 65);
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
    set_x(0, 127);
    set_x(1, -124);
    set_x(2, -32);
    set_x(3, -82);
    set_x(4, 13);
    set_x(5, 69);
    set_x(6, 83);
    set_x(7, 29);
    set_x(8, 119);
    set_x(9, -83);
    set_x(10, -57);
    set_x(11, 110);
    set_x(12, 105);
    set_x(13, -36);
    set_x(14, 108);
    set_x(15, -69);
    set_x(16, 2);
    set_x(17, 42);
    set_x(18, -28);
    set_x(19, -115);
    set_x(20, 80);
    set_x(21, 21);
    set_x(22, 91);
    set_x(23, 52);
    set_x(24, 65);
    set_x(25, 18);
    set_x(26, 76);
    set_x(27, -96);
    set_x(28, 51);
    set_x(29, 102);
    set_x(30, 83);
    set_x(31, 49);
    set_x(32, -101);
    set_x(33, -43);
    set_x(34, -66);
    set_x(35, -33);
    set_x(36, -116);
    set_x(37, 34);
    set_x(38, 73);
    set_x(39, 122);
    set_x(40, 108);
    set_x(41, -100);
    set_x(42, 91);
    set_x(43, 24);
    set_x(44, 19);
    set_x(45, -66);
    set_x(46, -21);
    set_x(47, -63);
    set_x(48, -3);
    set_x(49, 55);
    set_x(50, 3);
    set_x(51, 40);
    set_x(52, 83);
    set_x(53, 112);
    set_x(54, 29);
    set_x(55, -116);
    set_x(56, 13);
    set_x(57, -37);
    set_x(58, -70);
    set_x(59, 125);
    set_x(60, 9);
    set_x(61, -119);
    set_x(62, 5);
    set_x(63, -102);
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
    set_x(0, -66);
    set_x(1, 17);
    set_x(2, 120);
    set_x(3, -25);
    set_x(4, 82);
    set_x(5, 21);
    set_x(6, 123);
    set_x(7, 94);
    set_x(8, -118);
    set_x(9, 52);
    set_x(10, 73);
    set_x(11, 106);
    set_x(12, 38);
    set_x(13, 97);
    set_x(14, -49);
    set_x(15, -50);
    set_x(16, -86);
    set_x(17, -36);
    set_x(18, -71);
    set_x(19, -126);
    set_x(20, 69);
    set_x(21, 75);
    set_x(22, 25);
    set_x(23, -61);
    set_x(24, -70);
    set_x(25, -96);
    set_x(26, -69);
    set_x(27, -7);
    set_x(28, 65);
    set_x(29, -46);
    set_x(30, -48);
    set_x(31, -43);
    set_x(32, 35);
    set_x(33, 109);
    set_x(34, 43);
    set_x(35, 13);
    set_x(36, -1);
    set_x(37, -29);
    set_x(38, 96);
    set_x(39, 46);
    set_x(40, 23);
    set_x(41, 93);
    set_x(42, 93);
    set_x(43, -93);
    set_x(44, 29);
    set_x(45, -48);
    set_x(46, 69);
    set_x(47, 32);
    set_x(48, -20);
    set_x(49, -82);
    set_x(50, -119);
    set_x(51, -108);
    set_x(52, -16);
    set_x(53, 4);
    set_x(54, 87);
    set_x(55, -86);
    set_x(56, 12);
    set_x(57, 13);
    set_x(58, -125);
    set_x(59, 111);
    set_x(60, 50);
    set_x(61, -126);
    set_x(62, -94);
    set_x(63, 52);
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
    set_x(0, 41);
    set_x(1, 115);
    set_x(2, -91);
    set_x(3, -69);
    set_x(4, 123);
    set_x(5, -6);
    set_x(6, -6);
    set_x(7, -100);
    set_x(8, -127);
    set_x(9, -119);
    set_x(10, -108);
    set_x(11, 71);
    set_x(12, 45);
    set_x(13, -80);
    set_x(14, -89);
    set_x(15, -105);
    set_x(16, -86);
    set_x(17, -40);
    set_x(18, -83);
    set_x(19, -38);
    set_x(20, -102);
    set_x(21, -72);
    set_x(22, -26);
    set_x(23, -14);
    set_x(24, -123);
    set_x(25, -128);
    set_x(26, -60);
    set_x(27, 126);
    set_x(28, -1);
    set_x(29, -56);
    set_x(30, -80);
    set_x(31, -6);
    set_x(32, 33);
    set_x(33, -88);
    set_x(34, -81);
    set_x(35, -22);
    set_x(36, 5);
    set_x(37, -78);
    set_x(38, -6);
    set_x(39, -5);
    set_x(40, 42);
    set_x(41, 86);
    set_x(42, -104);
    set_x(43, -116);
    set_x(44, 122);
    set_x(45, 48);
    set_x(46, -101);
    set_x(47, 86);
    set_x(48, -26);
    set_x(49, -32);
    set_x(50, -24);
    set_x(51, 87);
    set_x(52, -38);
    set_x(53, 30);
    set_x(54, 36);
    set_x(55, -92);
    set_x(56, 107);
    set_x(57, -77);
    set_x(58, -111);
    set_x(59, 45);
    set_x(60, -16);
    set_x(61, 59);
    set_x(62, -94);
    set_x(63, -18);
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
    set_x(0, 53);
    set_x(1, -127);
    set_x(2, 46);
    set_x(3, -101);
    set_x(4, 111);
    set_x(5, 63);
    set_x(6, 95);
    set_x(7, -115);
    set_x(8, -15);
    set_x(9, 76);
    set_x(10, 56);
    set_x(11, -60);
    set_x(12, 1);
    set_x(13, -53);
    set_x(14, 96);
    set_x(15, 95);
    set_x(16, -123);
    set_x(17, -29);
    set_x(18, -100);
    set_x(19, -18);
    set_x(20, -87);
    set_x(21, 66);
    set_x(22, 107);
    set_x(23, -119);
    set_x(24, -83);
    set_x(25, 107);
    set_x(26, 94);
    set_x(27, -46);
    set_x(28, -19);
    set_x(29, 50);
    set_x(30, -84);
    set_x(31, 104);
    set_x(32, -110);
    set_x(33, -9);
    set_x(34, 78);
    set_x(35, 15);
    set_x(36, -42);
    set_x(37, -57);
    set_x(38, -24);
    set_x(39, -34);
    set_x(40, -35);
    set_x(41, 64);
    set_x(42, 105);
    set_x(43, 24);
    set_x(44, -68);
    set_x(45, -72);
    set_x(46, -65);
    set_x(47, -85);
    set_x(48, 96);
    set_x(49, -109);
    set_x(50, -7);
    set_x(51, 47);
    set_x(52, -58);
    set_x(53, 112);
    set_x(54, 89);
    set_x(55, -123);
    set_x(56, -119);
    set_x(57, 119);
    set_x(58, 110);
    set_x(59, 24);
    set_x(60, 48);
    set_x(61, -102);
    set_x(62, -91);
    set_x(63, 60);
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
    set_x(0, -86);
    set_x(1, -108);
    set_x(2, -4);
    set_x(3, -109);
    set_x(4, -86);
    set_x(5, -50);
    set_x(6, -108);
    set_x(7, -91);
    set_x(8, 51);
    set_x(9, -65);
    set_x(10, -89);
    set_x(11, 110);
    set_x(12, 89);
    set_x(13, -54);
    set_x(14, 122);
    set_x(15, 72);
    set_x(16, -19);
    set_x(17, -64);
    set_x(18, 5);
    set_x(19, -124);
    set_x(20, 82);
    set_x(21, 65);
    set_x(22, -70);
    set_x(23, -16);
    set_x(24, -84);
    set_x(25, 71);
    set_x(26, 76);
    set_x(27, -8);
    set_x(28, -66);
    set_x(29, -69);
    set_x(30, 9);
    set_x(31, -60);
    set_x(32, 2);
    set_x(33, 18);
    set_x(34, 51);
    set_x(35, -11);
    set_x(36, 108);
    set_x(37, 39);
    set_x(38, 123);
    set_x(39, -99);
    set_x(40, -101);
    set_x(41, 116);
    set_x(42, -16);
    set_x(43, 5);
    set_x(44, 23);
    set_x(45, 22);
    set_x(46, 58);
    set_x(47, -81);
    set_x(48, -120);
    set_x(49, -4);
    set_x(50, -44);
    set_x(51, -126);
    set_x(52, 44);
    set_x(53, 54);
    set_x(54, -14);
    set_x(55, 4);
    set_x(56, -47);
    set_x(57, 75);
    set_x(58, -17);
    set_x(59, 26);
    set_x(60, 77);
    set_x(61, -115);
    set_x(62, 59);
    set_x(63, 91);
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
    set_x(0, 105);
    set_x(1, 73);
    set_x(2, -13);
    set_x(3, 4);
    set_x(4, 126);
    set_x(5, -60);
    set_x(6, 10);
    set_x(7, -31);
    set_x(8, -19);
    set_x(9, 44);
    set_x(10, -113);
    set_x(11, -107);
    set_x(12, -110);
    set_x(13, 53);
    set_x(14, -15);
    set_x(15, -60);
    set_x(16, -62);
    set_x(17, -75);
    set_x(18, -114);
    set_x(19, -48);
    set_x(20, -44);
    set_x(21, 118);
    set_x(22, 115);
    set_x(23, -75);
    set_x(24, -106);
    set_x(25, 68);
    set_x(26, 126);
    set_x(27, 113);
    set_x(28, -10);
    set_x(29, 79);
    set_x(30, -89);
    set_x(31, -121);
    set_x(32, -57);
    set_x(33, 26);
    set_x(34, -70);
    set_x(35, -118);
    set_x(36, -10);
    set_x(37, 45);
    set_x(38, 77);
    set_x(39, 53);
    set_x(40, 12);
    set_x(41, -74);
    set_x(42, 67);
    set_x(43, 76);
    set_x(44, 48);
    set_x(45, -100);
    set_x(46, -49);
    set_x(47, 75);
    set_x(48, 119);
    set_x(49, -37);
    set_x(50, 20);
    set_x(51, 101);
    set_x(52, -2);
    set_x(53, 66);
    set_x(54, -123);
    set_x(55, 7);
    set_x(56, -9);
    set_x(57, -76);
    set_x(58, -48);
    set_x(59, -106);
    set_x(60, 81);
    set_x(61, -86);
    set_x(62, 31);
    set_x(63, -22);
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
    set_x(0, -97);
    set_x(1, -43);
    set_x(2, -7);
    set_x(3, -91);
    set_x(4, 94);
    set_x(5, -80);
    set_x(6, -4);
    set_x(7, 98);
    set_x(8, 39);
    set_x(9, 83);
    set_x(10, 29);
    set_x(11, 105);
    set_x(12, 68);
    set_x(13, 6);
    set_x(14, -70);
    set_x(15, 18);
    set_x(16, -95);
    set_x(17, -46);
    set_x(18, -121);
    set_x(19, 60);
    set_x(20, -76);
    set_x(21, 46);
    set_x(22, 77);
    set_x(23, 118);
    set_x(24, -18);
    set_x(25, 69);
    set_x(26, -31);
    set_x(27, -126);
    set_x(28, 48);
    set_x(29, 55);
    set_x(30, 92);
    set_x(31, -110);
    set_x(32, 83);
    set_x(33, 17);
    set_x(34, -26);
    set_x(35, 113);
    set_x(36, 68);
    set_x(37, 58);
    set_x(38, 120);
    set_x(39, -15);
    set_x(40, -2);
    set_x(41, -67);
    set_x(42, 109);
    set_x(43, -54);
    set_x(44, 25);
    set_x(45, 16);
    set_x(46, -15);
    set_x(47, 5);
    set_x(48, -93);
    set_x(49, 54);
    set_x(50, -75);
    set_x(51, 73);
    set_x(52, -82);
    set_x(53, 98);
    set_x(54, -57);
    set_x(55, -92);
    set_x(56, 34);
    set_x(57, -58);
    set_x(58, -56);
    set_x(59, 45);
    set_x(60, -26);
    set_x(61, 56);
    set_x(62, -57);
    set_x(63, 90);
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
    set_x(0, -98);
    set_x(1, -7);
    set_x(2, 19);
    set_x(3, 46);
    set_x(4, 88);
    set_x(5, 32);
    set_x(6, 58);
    set_x(7, -30);
    set_x(8, 93);
    set_x(9, 17);
    set_x(10, 55);
    set_x(11, 49);
    set_x(12, 108);
    set_x(13, 68);
    set_x(14, -9);
    set_x(15, -25);
    set_x(16, -125);
    set_x(17, -66);
    set_x(18, -17);
    set_x(19, -40);
    set_x(20, 50);
    set_x(21, -82);
    set_x(22, 41);
    set_x(23, 107);
    set_x(24, -63);
    set_x(25, 18);
    set_x(26, 4);
    set_x(27, -12);
    set_x(28, 10);
    set_x(29, -63);
    set_x(30, -23);
    set_x(31, -28);
    set_x(32, 118);
    set_x(33, 91);
    set_x(34, 111);
    set_x(35, 27);
    set_x(36, -60);
    set_x(37, -21);
    set_x(38, 3);
    set_x(39, -24);
    set_x(40, 11);
    set_x(41, 79);
    set_x(42, 125);
    set_x(43, 44);
    set_x(44, -99);
    set_x(45, -6);
    set_x(46, 84);
    set_x(47, -82);
    set_x(48, 45);
    set_x(49, -60);
    set_x(50, -12);
    set_x(51, 14);
    set_x(52, 83);
    set_x(53, 95);
    set_x(54, -100);
    set_x(55, 76);
    set_x(56, 88);
    set_x(57, 6);
    set_x(58, 68);
    set_x(59, 53);
    set_x(60, -91);
    set_x(61, -80);
    set_x(62, -103);
    set_x(63, -55);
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
    set_x(0, 86);
    set_x(1, 47);
    set_x(2, -93);
    set_x(3, -78);
    set_x(4, -72);
    set_x(5, -75);
    set_x(6, -14);
    set_x(7, -5);
    set_x(8, 87);
    set_x(9, 48);
    set_x(10, 99);
    set_x(11, 20);
    set_x(12, -14);
    set_x(13, 87);
    set_x(14, 110);
    set_x(15, -88);
    set_x(16, -2);
    set_x(17, -102);
    set_x(18, 121);
    set_x(19, -117);
    set_x(20, 19);
    set_x(21, 113);
    set_x(22, -110);
    set_x(23, 46);
    set_x(24, -9);
    set_x(25, 74);
    set_x(26, 45);
    set_x(27, 110);
    set_x(28, 106);
    set_x(29, 119);
    set_x(30, -96);
    set_x(31, 29);
    set_x(32, 2);
    set_x(33, 80);
    set_x(34, -125);
    set_x(35, 104);
    set_x(36, -55);
    set_x(37, 67);
    set_x(38, -111);
    set_x(39, 96);
    set_x(40, 107);
    set_x(41, -38);
    set_x(42, -18);
    set_x(43, 99);
    set_x(44, 68);
    set_x(45, -61);
    set_x(46, -20);
    set_x(47, -65);
    set_x(48, 107);
    set_x(49, -60);
    set_x(50, -42);
    set_x(51, -11);
    set_x(52, -60);
    set_x(53, 40);
    set_x(54, 5);
    set_x(55, -91);
    set_x(56, -73);
    set_x(57, 39);
    set_x(58, 109);
    set_x(59, -71);
    set_x(60, 104);
    set_x(61, -111);
    set_x(62, -86);
    set_x(63, 96);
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
    set_x(0, 63);
    set_x(1, 9);
    set_x(2, -20);
    set_x(3, 26);
    set_x(4, -114);
    set_x(5, -42);
    set_x(6, -85);
    set_x(7, -105);
    set_x(8, 118);
    set_x(9, -76);
    set_x(10, 94);
    set_x(11, -37);
    set_x(12, -48);
    set_x(13, 53);
    set_x(14, -30);
    set_x(15, -30);
    set_x(16, -18);
    set_x(17, 50);
    set_x(18, -22);
    set_x(19, 49);
    set_x(20, -63);
    set_x(21, 96);
    set_x(22, -28);
    set_x(23, 88);
    set_x(24, -91);
    set_x(25, 18);
    set_x(26, -99);
    set_x(27, -103);
    set_x(28, -50);
    set_x(29, 58);
    set_x(30, 101);
    set_x(31, -63);
    set_x(32, 16);
    set_x(33, 9);
    set_x(34, 74);
    set_x(35, -68);
    set_x(36, 119);
    set_x(37, -4);
    set_x(38, -33);
    set_x(39, 82);
    set_x(40, 53);
    set_x(41, 62);
    set_x(42, 5);
    set_x(43, 25);
    set_x(44, -60);
    set_x(45, -45);
    set_x(46, -91);
    set_x(47, -19);
    set_x(48, -7);
    set_x(49, 72);
    set_x(50, 71);
    set_x(51, 1);
    set_x(52, -77);
    set_x(53, 38);
    set_x(54, 40);
    set_x(55, 33);
    set_x(56, -23);
    set_x(57, -51);
    set_x(58, 4);
    set_x(59, -107);
    set_x(60, -125);
    set_x(61, -63);
    set_x(62, 79);
    set_x(63, -42);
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
    set_x(0, -113);
    set_x(1, -44);
    set_x(2, 100);
    set_x(3, -49);
    set_x(4, -24);
    set_x(5, 70);
    set_x(6, -5);
    set_x(7, -10);
    set_x(8, -27);
    set_x(9, 51);
    set_x(10, -13);
    set_x(11, 5);
    set_x(12, -27);
    set_x(13, 37);
    set_x(14, -113);
    set_x(15, 98);
    set_x(16, -3);
    set_x(17, -66);
    set_x(18, 16);
    set_x(19, -14);
    set_x(20, 44);
    set_x(21, -30);
    set_x(22, 20);
    set_x(23, 55);
    set_x(24, 27);
    set_x(25, -71);
    set_x(26, -118);
    set_x(27, -65);
    set_x(28, 122);
    set_x(29, 93);
    set_x(30, 113);
    set_x(31, -23);
    set_x(32, -128);
    set_x(33, -65);
    set_x(34, 44);
    set_x(35, -123);
    set_x(36, -112);
    set_x(37, 112);
    set_x(38, -84);
    set_x(39, 120);
    set_x(40, -109);
    set_x(41, -31);
    set_x(42, -26);
    set_x(43, 0);
    set_x(44, 119);
    set_x(45, 100);
    set_x(46, -78);
    set_x(47, -12);
    set_x(48, 95);
    set_x(49, 105);
    set_x(50, -81);
    set_x(51, 0);
    set_x(52, 57);
    set_x(53, -35);
    set_x(54, -3);
    set_x(55, -104);
    set_x(56, -117);
    set_x(57, -54);
    set_x(58, -55);
    set_x(59, 17);
    set_x(60, -44);
    set_x(61, -80);
    set_x(62, 88);
    set_x(63, -35);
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
    set_x(0, 0);
    set_x(1, -72);
    set_x(2, 12);
    set_x(3, 61);
    set_x(4, 103);
    set_x(5, -24);
    set_x(6, 103);
    set_x(7, -93);
    set_x(8, 78);
    set_x(9, 120);
    set_x(10, -120);
    set_x(11, 111);
    set_x(12, -71);
    set_x(13, 55);
    set_x(14, 66);
    set_x(15, -105);
    set_x(16, -8);
    set_x(17, -77);
    set_x(18, 109);
    set_x(19, 84);
    set_x(20, 63);
    set_x(21, -21);
    set_x(22, 34);
    set_x(23, -119);
    set_x(24, 121);
    set_x(25, -31);
    set_x(26, -122);
    set_x(27, -128);
    set_x(28, 0);
    set_x(29, 75);
    set_x(30, -17);
    set_x(31, 54);
    set_x(32, 16);
    set_x(33, 47);
    set_x(34, -84);
    set_x(35, 71);
    set_x(36, -28);
    set_x(37, -58);
    set_x(38, 112);
    set_x(39, 105);
    set_x(40, -47);
    set_x(41, 96);
    set_x(42, -39);
    set_x(43, 22);
    set_x(44, 85);
    set_x(45, 80);
    set_x(46, 114);
    set_x(47, -93);
    set_x(48, 46);
    set_x(49, -31);
    set_x(50, 58);
    set_x(51, 98);
    set_x(52, -49);
    set_x(53, 4);
    set_x(54, 17);
    set_x(55, -65);
    set_x(56, 36);
    set_x(57, -100);
    set_x(58, 88);
    set_x(59, 38);
    set_x(60, 124);
    set_x(61, 3);
    set_x(62, -117);
    set_x(63, -2);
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
    set_x(0, -44);
    set_x(1, -2);
    set_x(2, 38);
    set_x(3, -36);
    set_x(4, 66);
    set_x(5, 26);
    set_x(6, -66);
    set_x(7, -79);
    set_x(8, 126);
    set_x(9, -24);
    set_x(10, -36);
    set_x(11, 31);
    set_x(12, 99);
    set_x(13, -31);
    set_x(14, -66);
    set_x(15, 57);
    set_x(16, -113);
    set_x(17, -66);
    set_x(18, 86);
    set_x(19, -36);
    set_x(20, -41);
    set_x(21, 30);
    set_x(22, 106);
    set_x(23, 7);
    set_x(24, -26);
    set_x(25, 79);
    set_x(26, -28);
    set_x(27, 107);
    set_x(28, 22);
    set_x(29, -100);
    set_x(30, -53);
    set_x(31, 36);
    set_x(32, 111);
    set_x(33, -119);
    set_x(34, 82);
    set_x(35, -106);
    set_x(36, -66);
    set_x(37, -23);
    set_x(38, 69);
    set_x(39, 120);
    set_x(40, -8);
    set_x(41, -82);
    set_x(42, -97);
    set_x(43, -69);
    set_x(44, -8);
    set_x(45, -20);
    set_x(46, 21);
    set_x(47, 70);
    set_x(48, -124);
    set_x(49, 55);
    set_x(50, 92);
    set_x(51, -121);
    set_x(52, 72);
    set_x(53, -101);
    set_x(54, 37);
    set_x(55, 69);
    set_x(56, 122);
    set_x(57, -37);
    set_x(58, 62);
    set_x(59, -21);
    set_x(60, -22);
    set_x(61, 78);
    set_x(62, -94);
    set_x(63, -35);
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
    set_x(0, 116);
    set_x(1, 106);
    set_x(2, 67);
    set_x(3, -71);
    set_x(4, -59);
    set_x(5, 0);
    set_x(6, -78);
    set_x(7, 27);
    set_x(8, -87);
    set_x(9, -8);
    set_x(10, -33);
    set_x(11, 36);
    set_x(12, 67);
    set_x(13, 107);
    set_x(14, 121);
    set_x(15, -1);
    set_x(16, 84);
    set_x(17, -82);
    set_x(18, 87);
    set_x(19, -57);
    set_x(20, -78);
    set_x(21, 28);
    set_x(22, -48);
    set_x(23, -105);
    set_x(24, -56);
    set_x(25, -121);
    set_x(26, -68);
    set_x(27, -83);
    set_x(28, 86);
    set_x(29, -75);
    set_x(30, 87);
    set_x(31, 103);
    set_x(32, 30);
    set_x(33, -4);
    set_x(34, -122);
    set_x(35, -28);
    set_x(36, -5);
    set_x(37, 53);
    set_x(38, 99);
    set_x(39, 79);
    set_x(40, -22);
    set_x(41, -70);
    set_x(42, -57);
    set_x(43, 123);
    set_x(44, 63);
    set_x(45, 63);
    set_x(46, 83);
    set_x(47, -40);
    set_x(48, 31);
    set_x(49, 85);
    set_x(50, -104);
    set_x(51, -65);
    set_x(52, 113);
    set_x(53, 62);
    set_x(54, 56);
    set_x(55, 87);
    set_x(56, -119);
    set_x(57, -54);
    set_x(58, -86);
    set_x(59, -88);
    set_x(60, -84);
    set_x(61, 79);
    set_x(62, -111);
    set_x(63, 64);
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
    set_x(0, -74);
    set_x(1, -100);
    set_x(2, 49);
    set_x(3, -38);
    set_x(4, -57);
    set_x(5, 108);
    set_x(6, -94);
    set_x(7, -108);
    set_x(8, -20);
    set_x(9, 91);
    set_x(10, -108);
    set_x(11, 65);
    set_x(12, 65);
    set_x(13, -96);
    set_x(14, -121);
    set_x(15, -18);
    set_x(16, -59);
    set_x(17, -90);
    set_x(18, 114);
    set_x(19, -40);
    set_x(20, 17);
    set_x(21, 26);
    set_x(22, 26);
    set_x(23, 16);
    set_x(24, -30);
    set_x(25, -46);
    set_x(26, -67);
    set_x(27, -28);
    set_x(28, 124);
    set_x(29, 125);
    set_x(30, -110);
    set_x(31, -10);
    set_x(32, -113);
    set_x(33, -126);
    set_x(34, -93);
    set_x(35, -5);
    set_x(36, -64);
    set_x(37, -27);
    set_x(38, -54);
    set_x(39, -81);
    set_x(40, 11);
    set_x(41, 31);
    set_x(42, 36);
    set_x(43, -42);
    set_x(44, 23);
    set_x(45, -98);
    set_x(46, 94);
    set_x(47, -39);
    set_x(48, 68);
    set_x(49, 25);
    set_x(50, -41);
    set_x(51, 92);
    set_x(52, 109);
    set_x(53, 70);
    set_x(54, -2);
    set_x(55, -81);
    set_x(56, 72);
    set_x(57, -125);
    set_x(58, 1);
    set_x(59, -3);
    set_x(60, 74);
    set_x(61, 99);
    set_x(62, 114);
    set_x(63, -124);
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
    set_x(0, -105);
    set_x(1, 105);
    set_x(2, 93);
    set_x(3, -19);
    set_x(4, 16);
    set_x(5, -62);
    set_x(6, -47);
    set_x(7, 73);
    set_x(8, -116);
    set_x(9, -33);
    set_x(10, -71);
    set_x(11, -28);
    set_x(12, 46);
    set_x(13, -55);
    set_x(14, 1);
    set_x(15, 119);
    set_x(16, -83);
    set_x(17, -72);
    set_x(18, -12);
    set_x(19, 28);
    set_x(20, 74);
    set_x(21, -127);
    set_x(22, -103);
    set_x(23, 97);
    set_x(24, 8);
    set_x(25, -98);
    set_x(26, 20);
    set_x(27, 62);
    set_x(28, 94);
    set_x(29, -122);
    set_x(30, -125);
    set_x(31, 125);
    set_x(32, -40);
    set_x(33, 28);
    set_x(34, 15);
    set_x(35, -70);
    set_x(36, 13);
    set_x(37, -65);
    set_x(38, -98);
    set_x(39, 101);
    set_x(40, -11);
    set_x(41, -5);
    set_x(42, 90);
    set_x(43, 106);
    set_x(44, -26);
    set_x(45, -58);
    set_x(46, -9);
    set_x(47, 75);
    set_x(48, -125);
    set_x(49, 25);
    set_x(50, 77);
    set_x(51, 96);
    set_x(52, 86);
    set_x(53, -58);
    set_x(54, 123);
    set_x(55, 98);
    set_x(56, -43);
    set_x(57, 19);
    set_x(58, -64);
    set_x(59, -54);
    set_x(60, 98);
    set_x(61, 70);
    set_x(62, 115);
    set_x(63, 119);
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
    set_x(0, -83);
    set_x(1, 85);
    set_x(2, 53);
    set_x(3, 119);
    set_x(4, 40);
    set_x(5, -34);
    set_x(6, -31);
    set_x(7, -122);
    set_x(8, -49);
    set_x(9, -98);
    set_x(10, 20);
    set_x(11, -105);
    set_x(12, -75);
    set_x(13, -43);
    set_x(14, 38);
    set_x(15, -80);
    set_x(16, 39);
    set_x(17, -31);
    set_x(18, 117);
    set_x(19, 92);
    set_x(20, -3);
    set_x(21, -60);
    set_x(22, -107);
    set_x(23, -103);
    set_x(24, 127);
    set_x(25, -42);
    set_x(26, 69);
    set_x(27, -44);
    set_x(28, -31);
    set_x(29, -16);
    set_x(30, 13);
    set_x(31, 96);
    set_x(32, -60);
    set_x(33, -39);
    set_x(34, -124);
    set_x(35, -99);
    set_x(36, -89);
    set_x(37, -120);
    set_x(38, -43);
    set_x(39, -121);
    set_x(40, -35);
    set_x(41, -61);
    set_x(42, -35);
    set_x(43, -31);
    set_x(44, -15);
    set_x(45, 54);
    set_x(46, 33);
    set_x(47, -34);
    set_x(48, 45);
    set_x(49, 69);
    set_x(50, -120);
    set_x(51, -39);
    set_x(52, 98);
    set_x(53, 75);
    set_x(54, -114);
    set_x(55, 121);
    set_x(56, 45);
    set_x(57, -84);
    set_x(58, -121);
    set_x(59, 107);
    set_x(60, -68);
    set_x(61, 6);
    set_x(62, 44);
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
    set_x(0, -109);
    set_x(1, 112);
    set_x(2, -109);
    set_x(3, -111);
    set_x(4, 3);
    set_x(5, 44);
    set_x(6, 60);
    set_x(7, -30);
    set_x(8, 28);
    set_x(9, 74);
    set_x(10, -30);
    set_x(11, -3);
    set_x(12, 76);
    set_x(13, 0);
    set_x(14, -77);
    set_x(15, 121);
    set_x(16, 122);
    set_x(17, 31);
    set_x(18, 111);
    set_x(19, -14);
    set_x(20, -46);
    set_x(21, -15);
    set_x(22, -15);
    set_x(23, 119);
    set_x(24, 6);
    set_x(25, 68);
    set_x(26, -44);
    set_x(27, -64);
    set_x(28, 98);
    set_x(29, -128);
    set_x(30, 74);
    set_x(31, -57);
    set_x(32, 54);
    set_x(33, 16);
    set_x(34, 29);
    set_x(35, -56);
    set_x(36, 1);
    set_x(37, 105);
    set_x(38, -45);
    set_x(39, -110);
    set_x(40, -97);
    set_x(41, 29);
    set_x(42, 106);
    set_x(43, -27);
    set_x(44, 17);
    set_x(45, -115);
    set_x(46, -102);
    set_x(47, -76);
    set_x(48, 79);
    set_x(49, -69);
    set_x(50, 80);
    set_x(51, 89);
    set_x(52, 107);
    set_x(53, 32);
    set_x(54, 7);
    set_x(55, -95);
    set_x(56, 70);
    set_x(57, 60);
    set_x(58, -9);
    set_x(59, -3);
    set_x(60, -120);
    set_x(61, -88);
    set_x(62, 13);
    set_x(63, -40);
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
    set_x(1, -8);
    set_x(2, -7);
    set_x(3, 50);
    set_x(4, 22);
    set_x(5, 62);
    set_x(6, 49);
    set_x(7, 68);
    set_x(8, -53);
    set_x(9, -28);
    set_x(10, -73);
    set_x(11, -20);
    set_x(12, -59);
    set_x(13, -9);
    set_x(14, 92);
    set_x(15, 27);
    set_x(16, 74);
    set_x(17, -84);
    set_x(18, -81);
    set_x(19, -57);
    set_x(20, 44);
    set_x(21, 76);
    set_x(22, 117);
    set_x(23, 123);
    set_x(24, 30);
    set_x(25, 4);
    set_x(26, 50);
    set_x(27, 36);
    set_x(28, -124);
    set_x(29, -50);
    set_x(30, -128);
    set_x(31, -49);
    set_x(32, 33);
    set_x(33, 69);
    set_x(34, -31);
    set_x(35, 26);
    set_x(36, 77);
    set_x(37, 35);
    set_x(38, -27);
    set_x(39, 92);
    set_x(40, -8);
    set_x(41, 21);
    set_x(42, -66);
    set_x(43, 58);
    set_x(44, 103);
    set_x(45, 85);
    set_x(46, -86);
    set_x(47, 57);
    set_x(48, -59);
    set_x(49, -64);
    set_x(50, 111);
    set_x(51, -11);
    set_x(52, 87);
    set_x(53, 95);
    set_x(54, -46);
    set_x(55, 29);
    set_x(56, 39);
    set_x(57, 81);
    set_x(58, 52);
    set_x(59, 127);
    set_x(60, -91);
    set_x(61, 63);
    set_x(62, -114);
    set_x(63, -17);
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
    set_x(0, -54);
    set_x(1, -41);
    set_x(2, -91);
    set_x(3, 44);
    set_x(4, -32);
    set_x(5, 113);
    set_x(6, 23);
    set_x(7, -34);
    set_x(8, 95);
    set_x(9, -36);
    set_x(10, -69);
    set_x(11, -59);
    set_x(12, -89);
    set_x(13, -64);
    set_x(14, -34);
    set_x(15, 102);
    set_x(16, 127);
    set_x(17, 117);
    set_x(18, -48);
    set_x(19, 83);
    set_x(20, -83);
    set_x(21, -35);
    set_x(22, -8);
    set_x(23, 113);
    set_x(24, 47);
    set_x(25, -26);
    set_x(26, 125);
    set_x(27, -69);
    set_x(28, 49);
    set_x(29, -67);
    set_x(30, 65);
    set_x(31, -36);
    set_x(32, -86);
    set_x(33, -14);
    set_x(34, -91);
    set_x(35, -117);
    set_x(36, 112);
    set_x(37, -106);
    set_x(38, 65);
    set_x(39, -80);
    set_x(40, -89);
    set_x(41, -60);
    set_x(42, -25);
    set_x(43, -14);
    set_x(44, 44);
    set_x(45, -77);
    set_x(46, -27);
    set_x(47, 57);
    set_x(48, -52);
    set_x(49, 72);
    set_x(50, -113);
    set_x(51, 35);
    set_x(52, -123);
    set_x(53, -54);
    set_x(54, 105);
    set_x(55, 108);
    set_x(56, 76);
    set_x(57, 45);
    set_x(58, 91);
    set_x(59, -112);
    set_x(60, 40);
    set_x(61, -57);
    set_x(62, -43);
    set_x(63, -82);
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
    set_x(1, 80);
    set_x(2, 78);
    set_x(3, 108);
    set_x(4, -54);
    set_x(5, 62);
    set_x(6, 126);
    set_x(7, 81);
    set_x(8, 67);
    set_x(9, -92);
    set_x(10, 92);
    set_x(11, 17);
    set_x(12, 40);
    set_x(13, -25);
    set_x(14, -59);
    set_x(15, -106);
    set_x(16, -61);
    set_x(17, -34);
    set_x(18, 74);
    set_x(19, 3);
    set_x(20, -39);
    set_x(21, -104);
    set_x(22, 69);
    set_x(23, 47);
    set_x(24, -64);
    set_x(25, 15);
    set_x(26, -36);
    set_x(27, 59);
    set_x(28, -120);
    set_x(29, 118);
    set_x(30, 114);
    set_x(31, -11);
    set_x(32, -89);
    set_x(33, 118);
    set_x(34, 32);
    set_x(35, -111);
    set_x(36, -44);
    set_x(37, 69);
    set_x(38, -13);
    set_x(39, 20);
    set_x(40, -28);
    set_x(41, -59);
    set_x(42, 123);
    set_x(43, 5);
    set_x(44, -92);
    set_x(45, -66);
    set_x(46, 118);
    set_x(47, -95);
    set_x(48, -117);
    set_x(49, -93);
    set_x(50, 59);
    set_x(51, 113);
    set_x(52, -127);
    set_x(53, 58);
    set_x(54, -15);
    set_x(55, -95);
    set_x(56, 38);
    set_x(57, 4);
    set_x(58, 90);
    set_x(59, -104);
    set_x(60, -116);
    set_x(61, -17);
    set_x(62, -90);
    set_x(63, -6);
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
    set_x(0, 116);
    set_x(1, 84);
    set_x(2, 58);
    set_x(3, 27);
    set_x(4, 104);
    set_x(5, -107);
    set_x(6, 67);
    set_x(7, -80);
    set_x(8, -83);
    set_x(9, 58);
    set_x(10, 52);
    set_x(11, -112);
    set_x(12, -103);
    set_x(13, -81);
    set_x(14, -108);
    set_x(15, -56);
    set_x(16, -21);
    set_x(17, -26);
    set_x(18, -15);
    set_x(19, 76);
    set_x(20, 85);
    set_x(21, -95);
    set_x(22, -5);
    set_x(23, 125);
    set_x(24, -13);
    set_x(25, 26);
    set_x(26, 30);
    set_x(27, -14);
    set_x(28, 109);
    set_x(29, 127);
    set_x(30, 109);
    set_x(31, 107);
    set_x(32, 63);
    set_x(33, 50);
    set_x(34, -26);
    set_x(35, 85);
    set_x(36, -68);
    set_x(37, -122);
    set_x(38, -103);
    set_x(39, 44);
    set_x(40, -4);
    set_x(41, -117);
    set_x(42, -18);
    set_x(43, 113);
    set_x(44, -97);
    set_x(45, -55);
    set_x(46, -125);
    set_x(47, 23);
    set_x(48, -21);
    set_x(49, 88);
    set_x(50, -56);
    set_x(51, -77);
    set_x(52, -79);
    set_x(53, -61);
    set_x(54, -117);
    set_x(55, -63);
    set_x(56, 70);
    set_x(57, 57);
    set_x(58, 104);
    set_x(59, -93);
    set_x(60, 87);
    set_x(61, 119);
    set_x(62, -33);
    set_x(63, 120);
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
    set_x(0, 104);
    set_x(1, 31);
    set_x(2, 96);
    set_x(3, -69);
    set_x(4, 63);
    set_x(5, -85);
    set_x(6, -5);
    set_x(7, -107);
    set_x(8, -71);
    set_x(9, -15);
    set_x(10, 122);
    set_x(11, 20);
    set_x(12, 86);
    set_x(13, 73);
    set_x(14, 30);
    set_x(15, -38);
    set_x(16, 115);
    set_x(17, -107);
    set_x(18, -100);
    set_x(19, 32);
    set_x(20, 13);
    set_x(21, -80);
    set_x(22, 85);
    set_x(23, 63);
    set_x(24, -54);
    set_x(25, -79);
    set_x(26, -56);
    set_x(27, -36);
    set_x(28, 114);
    set_x(29, -51);
    set_x(30, -72);
    set_x(31, -74);
    set_x(32, 120);
    set_x(33, -48);
    set_x(34, -107);
    set_x(35, -38);
    set_x(36, -86);
    set_x(37, 66);
    set_x(38, -67);
    set_x(39, 57);
    set_x(40, 29);
    set_x(41, -56);
    set_x(42, 58);
    set_x(43, -32);
    set_x(44, 102);
    set_x(45, 46);
    set_x(46, 18);
    set_x(47, -20);
    set_x(48, 116);
    set_x(49, -90);
    set_x(50, -70);
    set_x(51, 18);
    set_x(52, -112);
    set_x(53, 9);
    set_x(54, 112);
    set_x(55, -105);
    set_x(56, 9);
    set_x(57, 72);
    set_x(58, -78);
    set_x(59, -51);
    set_x(60, 29);
    set_x(61, 115);
    set_x(62, 119);
    set_x(63, 13);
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
    set_x(0, -2);
    set_x(1, -73);
    set_x(2, 69);
    set_x(3, 19);
    set_x(4, 74);
    set_x(5, -127);
    set_x(6, 41);
    set_x(7, -50);
    set_x(8, -122);
    set_x(9, -17);
    set_x(10, -125);
    set_x(11, -47);
    set_x(12, -2);
    set_x(13, 114);
    set_x(14, -17);
    set_x(15, -82);
    set_x(16, 14);
    set_x(17, -121);
    set_x(18, -106);
    set_x(19, -76);
    set_x(20, -121);
    set_x(21, 50);
    set_x(22, -106);
    set_x(23, -105);
    set_x(24, -80);
    set_x(25, 109);
    set_x(26, -74);
    set_x(27, 13);
    set_x(28, 8);
    set_x(29, 74);
    set_x(30, 63);
    set_x(31, -14);
    set_x(32, 43);
    set_x(33, -34);
    set_x(34, 41);
    set_x(35, 41);
    set_x(36, 13);
    set_x(37, -115);
    set_x(38, -66);
    set_x(39, -41);
    set_x(40, -80);
    set_x(41, 48);
    set_x(42, 0);
    set_x(43, -52);
    set_x(44, -57);
    set_x(45, 56);
    set_x(46, 69);
    set_x(47, 38);
    set_x(48, -81);
    set_x(49, -98);
    set_x(50, -60);
    set_x(51, -67);
    set_x(52, -50);
    set_x(53, 87);
    set_x(54, -97);
    set_x(55, 122);
    set_x(56, 63);
    set_x(57, -56);
    set_x(58, 34);
    set_x(59, -25);
    set_x(60, -112);
    set_x(61, 96);
    set_x(62, -56);
    set_x(63, -5);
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
    set_x(0, 10);
    set_x(1, 113);
    set_x(2, -18);
    set_x(3, 21);
    set_x(4, 92);
    set_x(5, 18);
    set_x(6, 38);
    set_x(7, 99);
    set_x(8, 25);
    set_x(9, 123);
    set_x(10, 5);
    set_x(11, -107);
    set_x(12, -19);
    set_x(13, -88);
    set_x(14, 46);
    set_x(15, -41);
    set_x(16, 85);
    set_x(17, -124);
    set_x(18, -72);
    set_x(19, -5);
    set_x(20, -17);
    set_x(21, -38);
    set_x(22, -50);
    set_x(23, 8);
    set_x(24, 2);
    set_x(25, -20);
    set_x(26, 82);
    set_x(27, 93);
    set_x(28, -108);
    set_x(29, 34);
    set_x(30, 74);
    set_x(31, 0);
    set_x(32, 70);
    set_x(33, 91);
    set_x(34, -94);
    set_x(35, -83);
    set_x(36, 97);
    set_x(37, 69);
    set_x(38, 43);
    set_x(39, 26);
    set_x(40, 107);
    set_x(41, -90);
    set_x(42, 78);
    set_x(43, -37);
    set_x(44, 5);
    set_x(45, 26);
    set_x(46, 34);
    set_x(47, 19);
    set_x(48, 79);
    set_x(49, -104);
    set_x(50, -37);
    set_x(51, -23);
    set_x(52, 95);
    set_x(53, -121);
    set_x(54, -36);
    set_x(55, -63);
    set_x(56, -64);
    set_x(57, 22);
    set_x(58, 79);
    set_x(59, -24);
    set_x(60, -85);
    set_x(61, 86);
    set_x(62, -4);
    set_x(63, 59);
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
    set_x(0, 124);
    set_x(1, 82);
    set_x(2, 54);
    set_x(3, 113);
    set_x(4, 119);
    set_x(5, -93);
    set_x(6, -120);
    set_x(7, -32);
    set_x(8, 46);
    set_x(9, 17);
    set_x(10, 18);
    set_x(11, -79);
    set_x(12, -34);
    set_x(13, -119);
    set_x(14, 58);
    set_x(15, 27);
    set_x(16, -51);
    set_x(17, -118);
    set_x(18, -15);
    set_x(19, -36);
    set_x(20, -109);
    set_x(21, 72);
    set_x(22, -34);
    set_x(23, -27);
    set_x(24, 39);
    set_x(25, -21);
    set_x(26, 4);
    set_x(27, -87);
    set_x(28, 5);
    set_x(29, 36);
    set_x(30, -97);
    set_x(31, -112);
    set_x(32, 11);
    set_x(33, -51);
    set_x(34, 34);
    set_x(35, -45);
    set_x(36, -33);
    set_x(37, -99);
    set_x(38, -100);
    set_x(39, -79);
    set_x(40, -128);
    set_x(41, -24);
    set_x(42, -1);
    set_x(43, -22);
    set_x(44, 76);
    set_x(45, 125);
    set_x(46, 67);
    set_x(47, -54);
    set_x(48, -48);
    set_x(49, -38);
    set_x(50, 104);
    set_x(51, 57);
    set_x(52, -57);
    set_x(53, 80);
    set_x(54, -75);
    set_x(55, 67);
    set_x(56, -32);
    set_x(57, 7);
    set_x(58, 64);
    set_x(59, 56);
    set_x(60, 100);
    set_x(61, -125);
    set_x(62, 121);
    set_x(63, -36);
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
    set_x(0, 51);
    set_x(1, 63);
    set_x(2, -28);
    set_x(3, -65);
    set_x(4, -109);
    set_x(5, 5);
    set_x(6, -74);
    set_x(7, 66);
    set_x(8, 96);
    set_x(9, -114);
    set_x(10, -68);
    set_x(11, 10);
    set_x(12, 81);
    set_x(13, -76);
    set_x(14, 66);
    set_x(15, 110);
    set_x(16, -73);
    set_x(17, 116);
    set_x(18, -115);
    set_x(19, -81);
    set_x(20, -125);
    set_x(21, -8);
    set_x(22, -60);
    set_x(23, -96);
    set_x(24, 4);
    set_x(25, -9);
    set_x(26, -1);
    set_x(27, 88);
    set_x(28, -78);
    set_x(29, -117);
    set_x(30, -83);
    set_x(31, 15);
    set_x(32, -79);
    set_x(33, 18);
    set_x(34, -68);
    set_x(35, 21);
    set_x(36, -111);
    set_x(37, -59);
    set_x(38, -42);
    set_x(39, 91);
    set_x(40, 39);
    set_x(41, -97);
    set_x(42, -3);
    set_x(43, -113);
    set_x(44, 87);
    set_x(45, 16);
    set_x(46, 1);
    set_x(47, 43);
    set_x(48, -123);
    set_x(49, 63);
    set_x(50, -106);
    set_x(51, -5);
    set_x(52, -36);
    set_x(53, -101);
    set_x(54, -109);
    set_x(55, 67);
    set_x(56, 48);
    set_x(57, -72);
    set_x(58, 86);
    set_x(59, 1);
    set_x(60, -24);
    set_x(61, -14);
    set_x(62, 76);
    set_x(63, 47);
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
    set_x(0, -81);
    set_x(1, 10);
    set_x(2, -128);
    set_x(3, 87);
    set_x(4, -91);
    set_x(5, -116);
    set_x(6, -38);
    set_x(7, 44);
    set_x(8, 38);
    set_x(9, 55);
    set_x(10, 91);
    set_x(11, 67);
    set_x(12, 58);
    set_x(13, 63);
    set_x(14, 72);
    set_x(15, 110);
    set_x(16, -68);
    set_x(17, -45);
    set_x(18, -9);
    set_x(19, 67);
    set_x(20, -127);
    set_x(21, 43);
    set_x(22, 28);
    set_x(23, -53);
    set_x(24, -25);
    set_x(25, 126);
    set_x(26, -52);
    set_x(27, -90);
    set_x(28, 62);
    set_x(29, 95);
    set_x(30, -59);
    set_x(31, 92);
    set_x(32, -11);
    set_x(33, 13);
    set_x(34, 18);
    set_x(35, 82);
    set_x(36, -117);
    set_x(37, 24);
    set_x(38, -27);
    set_x(39, 94);
    set_x(40, -117);
    set_x(41, 108);
    set_x(42, -47);
    set_x(43, -52);
    set_x(44, -39);
    set_x(45, 10);
    set_x(46, 75);
    set_x(47, -67);
    set_x(48, 78);
    set_x(49, 69);
    set_x(50, 121);
    set_x(51, -60);
    set_x(52, 58);
    set_x(53, 116);
    set_x(54, -86);
    set_x(55, 34);
    set_x(56, 96);
    set_x(57, -85);
    set_x(58, 60);
    set_x(59, -128);
    set_x(60, -28);
    set_x(61, -15);
    set_x(62, -27);
    set_x(63, 112);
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
    set_x(1, 52);
    set_x(2, 64);
    set_x(3, -21);
    set_x(4, -104);
    set_x(5, -6);
    set_x(6, 32);
    set_x(7, 95);
    set_x(8, -75);
    set_x(9, 1);
    set_x(10, 33);
    set_x(11, -70);
    set_x(12, -119);
    set_x(13, -53);
    set_x(14, -32);
    set_x(15, 54);
    set_x(16, 67);
    set_x(17, -104);
    set_x(18, -83);
    set_x(19, 91);
    set_x(20, -104);
    set_x(21, 30);
    set_x(22, -81);
    set_x(23, 22);
    set_x(24, 124);
    set_x(25, 83);
    set_x(26, 34);
    set_x(27, 94);
    set_x(28, -89);
    set_x(29, -98);
    set_x(30, 35);
    set_x(31, -75);
    set_x(32, -49);
    set_x(33, -113);
    set_x(34, 102);
    set_x(35, 76);
    set_x(36, 62);
    set_x(37, -42);
    set_x(38, 93);
    set_x(39, 101);
    set_x(40, 103);
    set_x(41, -73);
    set_x(42, -14);
    set_x(43, 28);
    set_x(44, 88);
    set_x(45, 32);
    set_x(46, -49);
    set_x(47, 104);
    set_x(48, 101);
    set_x(49, 6);
    set_x(50, -47);
    set_x(51, -42);
    set_x(52, 4);
    set_x(53, -90);
    set_x(54, 117);
    set_x(55, -27);
    set_x(56, 93);
    set_x(57, -125);
    set_x(58, -102);
    set_x(59, 45);
    set_x(60, 104);
    set_x(61, -74);
    set_x(62, -82);
    set_x(63, 65);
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
