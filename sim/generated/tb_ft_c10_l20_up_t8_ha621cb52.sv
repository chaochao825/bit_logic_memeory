`timescale 1ns/1ps
module tb_ft_c10_l20_up_t8_ha621cb52;
  localparam int XW = 8;
  localparam int ACCW = 32;
  localparam int N = 64;
  localparam int M = 16;
  logic signed [N*XW-1:0] i_x_flat;
  logic signed [M*ACCW-1:0] y_direct;
  logic signed [M*ACCW-1:0] y_pair;
  logic signed [M*ACCW-1:0] y_cse;

  ft_c10_l20_up_t8_ha621cb52_direct u_direct (
      .i_x_flat(i_x_flat),
      .o_y_flat(y_direct)
  );
  ft_c10_l20_up_t8_ha621cb52_copyneg u_pair (
      .i_x_flat(i_x_flat),
      .o_y_flat(y_pair)
  );
  ft_c10_l20_up_t8_ha621cb52_signed_cse u_cse (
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
            0: expected_y = 32'sd58;
            1: expected_y = 32'sd110;
            2: expected_y = 32'sd33;
            3: expected_y = 32'sd9;
            4: expected_y = 32'sd17;
            5: expected_y = -32'sd100;
            6: expected_y = 32'sd0;
            7: expected_y = -32'sd16;
            8: expected_y = 32'sd51;
            9: expected_y = -32'sd178;
            10: expected_y = 32'sd0;
            11: expected_y = 32'sd161;
            12: expected_y = 32'sd186;
            13: expected_y = 32'sd67;
            14: expected_y = -32'sd136;
            15: expected_y = -32'sd76;
            default: expected_y = '0;
          endcase
        end
        5: begin
          case (row)
            0: expected_y = -32'sd320;
            1: expected_y = 32'sd289;
            2: expected_y = -32'sd858;
            3: expected_y = 32'sd514;
            4: expected_y = -32'sd466;
            5: expected_y = -32'sd372;
            6: expected_y = 32'sd329;
            7: expected_y = -32'sd319;
            8: expected_y = 32'sd127;
            9: expected_y = -32'sd140;
            10: expected_y = 32'sd0;
            11: expected_y = -32'sd673;
            12: expected_y = -32'sd118;
            13: expected_y = 32'sd96;
            14: expected_y = 32'sd298;
            15: expected_y = 32'sd78;
            default: expected_y = '0;
          endcase
        end
        6: begin
          case (row)
            0: expected_y = 32'sd307;
            1: expected_y = 32'sd718;
            2: expected_y = -32'sd84;
            3: expected_y = -32'sd529;
            4: expected_y = -32'sd77;
            5: expected_y = -32'sd69;
            6: expected_y = -32'sd366;
            7: expected_y = 32'sd76;
            8: expected_y = -32'sd76;
            9: expected_y = -32'sd1030;
            10: expected_y = 32'sd0;
            11: expected_y = -32'sd94;
            12: expected_y = -32'sd146;
            13: expected_y = -32'sd538;
            14: expected_y = -32'sd300;
            15: expected_y = 32'sd182;
            default: expected_y = '0;
          endcase
        end
        7: begin
          case (row)
            0: expected_y = -32'sd485;
            1: expected_y = -32'sd678;
            2: expected_y = -32'sd885;
            3: expected_y = 32'sd633;
            4: expected_y = -32'sd613;
            5: expected_y = -32'sd66;
            6: expected_y = 32'sd409;
            7: expected_y = 32'sd1060;
            8: expected_y = 32'sd24;
            9: expected_y = -32'sd724;
            10: expected_y = 32'sd0;
            11: expected_y = -32'sd640;
            12: expected_y = -32'sd231;
            13: expected_y = -32'sd456;
            14: expected_y = -32'sd760;
            15: expected_y = 32'sd641;
            default: expected_y = '0;
          endcase
        end
        8: begin
          case (row)
            0: expected_y = -32'sd734;
            1: expected_y = 32'sd102;
            2: expected_y = 32'sd221;
            3: expected_y = 32'sd250;
            4: expected_y = 32'sd573;
            5: expected_y = 32'sd562;
            6: expected_y = -32'sd323;
            7: expected_y = 32'sd524;
            8: expected_y = 32'sd462;
            9: expected_y = -32'sd61;
            10: expected_y = 32'sd0;
            11: expected_y = 32'sd69;
            12: expected_y = 32'sd340;
            13: expected_y = -32'sd426;
            14: expected_y = 32'sd1030;
            15: expected_y = -32'sd83;
            default: expected_y = '0;
          endcase
        end
        9: begin
          case (row)
            0: expected_y = 32'sd66;
            1: expected_y = 32'sd217;
            2: expected_y = 32'sd158;
            3: expected_y = 32'sd108;
            4: expected_y = 32'sd485;
            5: expected_y = 32'sd34;
            6: expected_y = -32'sd27;
            7: expected_y = -32'sd681;
            8: expected_y = -32'sd160;
            9: expected_y = -32'sd602;
            10: expected_y = 32'sd0;
            11: expected_y = 32'sd282;
            12: expected_y = -32'sd510;
            13: expected_y = 32'sd288;
            14: expected_y = -32'sd234;
            15: expected_y = 32'sd41;
            default: expected_y = '0;
          endcase
        end
        10: begin
          case (row)
            0: expected_y = 32'sd31;
            1: expected_y = -32'sd40;
            2: expected_y = -32'sd347;
            3: expected_y = 32'sd392;
            4: expected_y = -32'sd527;
            5: expected_y = -32'sd254;
            6: expected_y = -32'sd729;
            7: expected_y = 32'sd378;
            8: expected_y = 32'sd6;
            9: expected_y = -32'sd525;
            10: expected_y = 32'sd0;
            11: expected_y = 32'sd197;
            12: expected_y = -32'sd106;
            13: expected_y = 32'sd293;
            14: expected_y = 32'sd113;
            15: expected_y = 32'sd185;
            default: expected_y = '0;
          endcase
        end
        11: begin
          case (row)
            0: expected_y = -32'sd108;
            1: expected_y = 32'sd531;
            2: expected_y = -32'sd23;
            3: expected_y = -32'sd30;
            4: expected_y = 32'sd12;
            5: expected_y = -32'sd309;
            6: expected_y = 32'sd398;
            7: expected_y = -32'sd511;
            8: expected_y = -32'sd659;
            9: expected_y = -32'sd106;
            10: expected_y = 32'sd0;
            11: expected_y = 32'sd929;
            12: expected_y = -32'sd578;
            13: expected_y = 32'sd395;
            14: expected_y = 32'sd128;
            15: expected_y = 32'sd850;
            default: expected_y = '0;
          endcase
        end
        12: begin
          case (row)
            0: expected_y = -32'sd799;
            1: expected_y = 32'sd848;
            2: expected_y = -32'sd746;
            3: expected_y = -32'sd175;
            4: expected_y = 32'sd175;
            5: expected_y = -32'sd513;
            6: expected_y = -32'sd80;
            7: expected_y = 32'sd400;
            8: expected_y = 32'sd105;
            9: expected_y = -32'sd57;
            10: expected_y = 32'sd0;
            11: expected_y = 32'sd402;
            12: expected_y = 32'sd319;
            13: expected_y = -32'sd582;
            14: expected_y = -32'sd95;
            15: expected_y = 32'sd285;
            default: expected_y = '0;
          endcase
        end
        13: begin
          case (row)
            0: expected_y = 32'sd457;
            1: expected_y = 32'sd315;
            2: expected_y = 32'sd595;
            3: expected_y = -32'sd89;
            4: expected_y = -32'sd345;
            5: expected_y = 32'sd400;
            6: expected_y = -32'sd329;
            7: expected_y = 32'sd61;
            8: expected_y = 32'sd423;
            9: expected_y = -32'sd248;
            10: expected_y = 32'sd0;
            11: expected_y = 32'sd262;
            12: expected_y = 32'sd457;
            13: expected_y = 32'sd404;
            14: expected_y = 32'sd72;
            15: expected_y = 32'sd29;
            default: expected_y = '0;
          endcase
        end
        14: begin
          case (row)
            0: expected_y = 32'sd222;
            1: expected_y = -32'sd410;
            2: expected_y = -32'sd24;
            3: expected_y = 32'sd89;
            4: expected_y = 32'sd354;
            5: expected_y = -32'sd195;
            6: expected_y = -32'sd62;
            7: expected_y = 32'sd356;
            8: expected_y = 32'sd890;
            9: expected_y = -32'sd615;
            10: expected_y = 32'sd0;
            11: expected_y = 32'sd151;
            12: expected_y = 32'sd1;
            13: expected_y = -32'sd446;
            14: expected_y = -32'sd405;
            15: expected_y = -32'sd945;
            default: expected_y = '0;
          endcase
        end
        15: begin
          case (row)
            0: expected_y = 32'sd411;
            1: expected_y = 32'sd131;
            2: expected_y = -32'sd186;
            3: expected_y = -32'sd80;
            4: expected_y = 32'sd103;
            5: expected_y = -32'sd383;
            6: expected_y = -32'sd100;
            7: expected_y = -32'sd194;
            8: expected_y = 32'sd649;
            9: expected_y = 32'sd386;
            10: expected_y = 32'sd0;
            11: expected_y = 32'sd491;
            12: expected_y = 32'sd789;
            13: expected_y = -32'sd561;
            14: expected_y = 32'sd191;
            15: expected_y = -32'sd549;
            default: expected_y = '0;
          endcase
        end
        16: begin
          case (row)
            0: expected_y = -32'sd876;
            1: expected_y = -32'sd220;
            2: expected_y = -32'sd212;
            3: expected_y = -32'sd156;
            4: expected_y = 32'sd192;
            5: expected_y = 32'sd72;
            6: expected_y = 32'sd171;
            7: expected_y = -32'sd19;
            8: expected_y = 32'sd282;
            9: expected_y = -32'sd72;
            10: expected_y = 32'sd0;
            11: expected_y = 32'sd26;
            12: expected_y = 32'sd583;
            13: expected_y = -32'sd409;
            14: expected_y = 32'sd50;
            15: expected_y = 32'sd426;
            default: expected_y = '0;
          endcase
        end
        17: begin
          case (row)
            0: expected_y = 32'sd1070;
            1: expected_y = -32'sd314;
            2: expected_y = 32'sd82;
            3: expected_y = 32'sd487;
            4: expected_y = -32'sd783;
            5: expected_y = 32'sd306;
            6: expected_y = -32'sd67;
            7: expected_y = -32'sd422;
            8: expected_y = 32'sd1197;
            9: expected_y = -32'sd717;
            10: expected_y = 32'sd0;
            11: expected_y = -32'sd466;
            12: expected_y = 32'sd296;
            13: expected_y = 32'sd353;
            14: expected_y = -32'sd685;
            15: expected_y = 32'sd253;
            default: expected_y = '0;
          endcase
        end
        18: begin
          case (row)
            0: expected_y = -32'sd95;
            1: expected_y = -32'sd429;
            2: expected_y = 32'sd118;
            3: expected_y = 32'sd159;
            4: expected_y = -32'sd125;
            5: expected_y = 32'sd129;
            6: expected_y = -32'sd455;
            7: expected_y = 32'sd657;
            8: expected_y = -32'sd489;
            9: expected_y = 32'sd84;
            10: expected_y = 32'sd0;
            11: expected_y = -32'sd340;
            12: expected_y = 32'sd832;
            13: expected_y = -32'sd428;
            14: expected_y = 32'sd573;
            15: expected_y = -32'sd471;
            default: expected_y = '0;
          endcase
        end
        19: begin
          case (row)
            0: expected_y = 32'sd214;
            1: expected_y = -32'sd240;
            2: expected_y = 32'sd437;
            3: expected_y = -32'sd262;
            4: expected_y = -32'sd246;
            5: expected_y = 32'sd219;
            6: expected_y = 32'sd384;
            7: expected_y = -32'sd702;
            8: expected_y = 32'sd301;
            9: expected_y = -32'sd92;
            10: expected_y = 32'sd0;
            11: expected_y = -32'sd311;
            12: expected_y = 32'sd608;
            13: expected_y = 32'sd195;
            14: expected_y = -32'sd127;
            15: expected_y = 32'sd41;
            default: expected_y = '0;
          endcase
        end
        20: begin
          case (row)
            0: expected_y = -32'sd109;
            1: expected_y = -32'sd580;
            2: expected_y = -32'sd55;
            3: expected_y = -32'sd476;
            4: expected_y = 32'sd119;
            5: expected_y = 32'sd196;
            6: expected_y = 32'sd365;
            7: expected_y = 32'sd26;
            8: expected_y = 32'sd788;
            9: expected_y = -32'sd625;
            10: expected_y = 32'sd0;
            11: expected_y = 32'sd186;
            12: expected_y = 32'sd128;
            13: expected_y = 32'sd13;
            14: expected_y = 32'sd29;
            15: expected_y = -32'sd35;
            default: expected_y = '0;
          endcase
        end
        21: begin
          case (row)
            0: expected_y = 32'sd180;
            1: expected_y = -32'sd1410;
            2: expected_y = -32'sd447;
            3: expected_y = -32'sd293;
            4: expected_y = -32'sd370;
            5: expected_y = 32'sd56;
            6: expected_y = -32'sd233;
            7: expected_y = 32'sd175;
            8: expected_y = 32'sd198;
            9: expected_y = 32'sd314;
            10: expected_y = 32'sd0;
            11: expected_y = 32'sd166;
            12: expected_y = 32'sd351;
            13: expected_y = -32'sd108;
            14: expected_y = -32'sd83;
            15: expected_y = -32'sd568;
            default: expected_y = '0;
          endcase
        end
        22: begin
          case (row)
            0: expected_y = -32'sd10;
            1: expected_y = 32'sd90;
            2: expected_y = 32'sd1157;
            3: expected_y = -32'sd435;
            4: expected_y = 32'sd497;
            5: expected_y = -32'sd743;
            6: expected_y = -32'sd729;
            7: expected_y = 32'sd472;
            8: expected_y = 32'sd412;
            9: expected_y = 32'sd60;
            10: expected_y = 32'sd0;
            11: expected_y = 32'sd223;
            12: expected_y = 32'sd330;
            13: expected_y = -32'sd155;
            14: expected_y = -32'sd146;
            15: expected_y = 32'sd149;
            default: expected_y = '0;
          endcase
        end
        23: begin
          case (row)
            0: expected_y = 32'sd96;
            1: expected_y = -32'sd49;
            2: expected_y = -32'sd374;
            3: expected_y = -32'sd611;
            4: expected_y = -32'sd28;
            5: expected_y = 32'sd6;
            6: expected_y = -32'sd550;
            7: expected_y = 32'sd72;
            8: expected_y = 32'sd364;
            9: expected_y = -32'sd549;
            10: expected_y = 32'sd0;
            11: expected_y = 32'sd213;
            12: expected_y = 32'sd486;
            13: expected_y = -32'sd116;
            14: expected_y = -32'sd25;
            15: expected_y = 32'sd378;
            default: expected_y = '0;
          endcase
        end
        24: begin
          case (row)
            0: expected_y = -32'sd401;
            1: expected_y = -32'sd421;
            2: expected_y = 32'sd581;
            3: expected_y = 32'sd499;
            4: expected_y = -32'sd72;
            5: expected_y = 32'sd303;
            6: expected_y = -32'sd285;
            7: expected_y = 32'sd497;
            8: expected_y = 32'sd267;
            9: expected_y = 32'sd96;
            10: expected_y = 32'sd0;
            11: expected_y = -32'sd717;
            12: expected_y = 32'sd625;
            13: expected_y = 32'sd234;
            14: expected_y = -32'sd19;
            15: expected_y = 32'sd301;
            default: expected_y = '0;
          endcase
        end
        25: begin
          case (row)
            0: expected_y = -32'sd6;
            1: expected_y = 32'sd384;
            2: expected_y = 32'sd393;
            3: expected_y = 32'sd168;
            4: expected_y = 32'sd102;
            5: expected_y = -32'sd165;
            6: expected_y = 32'sd87;
            7: expected_y = 32'sd760;
            8: expected_y = 32'sd83;
            9: expected_y = -32'sd224;
            10: expected_y = 32'sd0;
            11: expected_y = -32'sd450;
            12: expected_y = 32'sd218;
            13: expected_y = -32'sd620;
            14: expected_y = 32'sd45;
            15: expected_y = -32'sd314;
            default: expected_y = '0;
          endcase
        end
        26: begin
          case (row)
            0: expected_y = -32'sd905;
            1: expected_y = -32'sd278;
            2: expected_y = -32'sd215;
            3: expected_y = 32'sd452;
            4: expected_y = -32'sd494;
            5: expected_y = -32'sd439;
            6: expected_y = -32'sd570;
            7: expected_y = 32'sd161;
            8: expected_y = -32'sd512;
            9: expected_y = 32'sd627;
            10: expected_y = 32'sd0;
            11: expected_y = -32'sd92;
            12: expected_y = 32'sd110;
            13: expected_y = 32'sd192;
            14: expected_y = -32'sd198;
            15: expected_y = -32'sd251;
            default: expected_y = '0;
          endcase
        end
        27: begin
          case (row)
            0: expected_y = 32'sd367;
            1: expected_y = -32'sd15;
            2: expected_y = 32'sd374;
            3: expected_y = -32'sd308;
            4: expected_y = -32'sd840;
            5: expected_y = -32'sd69;
            6: expected_y = 32'sd76;
            7: expected_y = -32'sd733;
            8: expected_y = 32'sd162;
            9: expected_y = 32'sd9;
            10: expected_y = 32'sd0;
            11: expected_y = 32'sd123;
            12: expected_y = -32'sd49;
            13: expected_y = 32'sd166;
            14: expected_y = -32'sd427;
            15: expected_y = 32'sd343;
            default: expected_y = '0;
          endcase
        end
        28: begin
          case (row)
            0: expected_y = 32'sd392;
            1: expected_y = 32'sd42;
            2: expected_y = -32'sd682;
            3: expected_y = 32'sd331;
            4: expected_y = 32'sd17;
            5: expected_y = 32'sd223;
            6: expected_y = 32'sd399;
            7: expected_y = -32'sd1055;
            8: expected_y = -32'sd525;
            9: expected_y = -32'sd163;
            10: expected_y = 32'sd0;
            11: expected_y = 32'sd328;
            12: expected_y = -32'sd708;
            13: expected_y = -32'sd114;
            14: expected_y = -32'sd352;
            15: expected_y = 32'sd240;
            default: expected_y = '0;
          endcase
        end
        29: begin
          case (row)
            0: expected_y = -32'sd554;
            1: expected_y = 32'sd503;
            2: expected_y = -32'sd14;
            3: expected_y = 32'sd284;
            4: expected_y = 32'sd289;
            5: expected_y = -32'sd622;
            6: expected_y = 32'sd117;
            7: expected_y = -32'sd18;
            8: expected_y = 32'sd735;
            9: expected_y = -32'sd287;
            10: expected_y = 32'sd0;
            11: expected_y = 32'sd246;
            12: expected_y = 32'sd386;
            13: expected_y = -32'sd758;
            14: expected_y = 32'sd134;
            15: expected_y = -32'sd626;
            default: expected_y = '0;
          endcase
        end
        30: begin
          case (row)
            0: expected_y = -32'sd176;
            1: expected_y = -32'sd1223;
            2: expected_y = 32'sd40;
            3: expected_y = 32'sd534;
            4: expected_y = 32'sd151;
            5: expected_y = -32'sd253;
            6: expected_y = 32'sd297;
            7: expected_y = 32'sd564;
            8: expected_y = -32'sd252;
            9: expected_y = 32'sd501;
            10: expected_y = 32'sd0;
            11: expected_y = -32'sd271;
            12: expected_y = 32'sd456;
            13: expected_y = -32'sd296;
            14: expected_y = -32'sd226;
            15: expected_y = -32'sd173;
            default: expected_y = '0;
          endcase
        end
        31: begin
          case (row)
            0: expected_y = -32'sd696;
            1: expected_y = -32'sd12;
            2: expected_y = 32'sd537;
            3: expected_y = 32'sd776;
            4: expected_y = -32'sd244;
            5: expected_y = -32'sd301;
            6: expected_y = -32'sd235;
            7: expected_y = 32'sd509;
            8: expected_y = 32'sd779;
            9: expected_y = 32'sd682;
            10: expected_y = 32'sd0;
            11: expected_y = -32'sd458;
            12: expected_y = 32'sd378;
            13: expected_y = 32'sd190;
            14: expected_y = -32'sd28;
            15: expected_y = 32'sd371;
            default: expected_y = '0;
          endcase
        end
        32: begin
          case (row)
            0: expected_y = -32'sd464;
            1: expected_y = 32'sd612;
            2: expected_y = -32'sd816;
            3: expected_y = 32'sd397;
            4: expected_y = 32'sd493;
            5: expected_y = 32'sd834;
            6: expected_y = -32'sd296;
            7: expected_y = 32'sd190;
            8: expected_y = 32'sd103;
            9: expected_y = -32'sd575;
            10: expected_y = 32'sd0;
            11: expected_y = -32'sd297;
            12: expected_y = -32'sd742;
            13: expected_y = 32'sd681;
            14: expected_y = -32'sd819;
            15: expected_y = 32'sd90;
            default: expected_y = '0;
          endcase
        end
        33: begin
          case (row)
            0: expected_y = 32'sd176;
            1: expected_y = 32'sd16;
            2: expected_y = 32'sd394;
            3: expected_y = 32'sd791;
            4: expected_y = -32'sd125;
            5: expected_y = 32'sd252;
            6: expected_y = -32'sd355;
            7: expected_y = 32'sd146;
            8: expected_y = -32'sd730;
            9: expected_y = 32'sd92;
            10: expected_y = 32'sd0;
            11: expected_y = 32'sd315;
            12: expected_y = -32'sd686;
            13: expected_y = 32'sd255;
            14: expected_y = -32'sd263;
            15: expected_y = -32'sd323;
            default: expected_y = '0;
          endcase
        end
        34: begin
          case (row)
            0: expected_y = 32'sd149;
            1: expected_y = 32'sd835;
            2: expected_y = -32'sd291;
            3: expected_y = 32'sd181;
            4: expected_y = -32'sd39;
            5: expected_y = 32'sd495;
            6: expected_y = 32'sd648;
            7: expected_y = -32'sd384;
            8: expected_y = 32'sd32;
            9: expected_y = -32'sd340;
            10: expected_y = 32'sd0;
            11: expected_y = -32'sd73;
            12: expected_y = 32'sd241;
            13: expected_y = -32'sd379;
            14: expected_y = 32'sd77;
            15: expected_y = 32'sd126;
            default: expected_y = '0;
          endcase
        end
        35: begin
          case (row)
            0: expected_y = -32'sd440;
            1: expected_y = -32'sd732;
            2: expected_y = -32'sd346;
            3: expected_y = 32'sd47;
            4: expected_y = -32'sd171;
            5: expected_y = 32'sd243;
            6: expected_y = 32'sd331;
            7: expected_y = -32'sd91;
            8: expected_y = -32'sd116;
            9: expected_y = 32'sd137;
            10: expected_y = 32'sd0;
            11: expected_y = 32'sd334;
            12: expected_y = 32'sd345;
            13: expected_y = -32'sd360;
            14: expected_y = -32'sd137;
            15: expected_y = -32'sd373;
            default: expected_y = '0;
          endcase
        end
        36: begin
          case (row)
            0: expected_y = -32'sd86;
            1: expected_y = -32'sd386;
            2: expected_y = 32'sd0;
            3: expected_y = -32'sd415;
            4: expected_y = 32'sd746;
            5: expected_y = 32'sd439;
            6: expected_y = 32'sd618;
            7: expected_y = 32'sd220;
            8: expected_y = 32'sd156;
            9: expected_y = 32'sd250;
            10: expected_y = 32'sd0;
            11: expected_y = -32'sd539;
            12: expected_y = -32'sd452;
            13: expected_y = -32'sd576;
            14: expected_y = 32'sd182;
            15: expected_y = 32'sd646;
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
    set_x(16, 0);
    set_x(17, 0);
    set_x(18, 0);
    set_x(19, 0);
    set_x(20, 0);
    set_x(21, 85);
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
    set_x(35, -25);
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
    set_x(48, 42);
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
    set_x(59, -118);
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
    set_x(0, -65);
    set_x(1, 1);
    set_x(2, 36);
    set_x(3, 8);
    set_x(4, -112);
    set_x(5, -17);
    set_x(6, -67);
    set_x(7, 84);
    set_x(8, -32);
    set_x(9, -96);
    set_x(10, 47);
    set_x(11, 18);
    set_x(12, -101);
    set_x(13, 70);
    set_x(14, -20);
    set_x(15, -75);
    set_x(16, -123);
    set_x(17, -28);
    set_x(18, 73);
    set_x(19, 84);
    set_x(20, -13);
    set_x(21, -20);
    set_x(22, 121);
    set_x(23, 3);
    set_x(24, 84);
    set_x(25, 59);
    set_x(26, 39);
    set_x(27, -82);
    set_x(28, 41);
    set_x(29, -61);
    set_x(30, 57);
    set_x(31, -38);
    set_x(32, -19);
    set_x(33, -101);
    set_x(34, -81);
    set_x(35, 44);
    set_x(36, 73);
    set_x(37, -19);
    set_x(38, -60);
    set_x(39, -99);
    set_x(40, -65);
    set_x(41, 56);
    set_x(42, -36);
    set_x(43, -20);
    set_x(44, -60);
    set_x(45, 81);
    set_x(46, 45);
    set_x(47, 23);
    set_x(48, 43);
    set_x(49, -62);
    set_x(50, -29);
    set_x(51, 126);
    set_x(52, 125);
    set_x(53, 67);
    set_x(54, -72);
    set_x(55, 10);
    set_x(56, 3);
    set_x(57, -79);
    set_x(58, -71);
    set_x(59, 102);
    set_x(60, 12);
    set_x(61, 30);
    set_x(62, 76);
    set_x(63, 44);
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
    set_x(0, -86);
    set_x(1, -8);
    set_x(2, 87);
    set_x(3, -86);
    set_x(4, -36);
    set_x(5, 112);
    set_x(6, 25);
    set_x(7, -107);
    set_x(8, 18);
    set_x(9, -89);
    set_x(10, -92);
    set_x(11, -114);
    set_x(12, -53);
    set_x(13, 8);
    set_x(14, -73);
    set_x(15, 99);
    set_x(16, -92);
    set_x(17, 126);
    set_x(18, -92);
    set_x(19, -53);
    set_x(20, -19);
    set_x(21, -19);
    set_x(22, -115);
    set_x(23, -68);
    set_x(24, 111);
    set_x(25, 6);
    set_x(26, 117);
    set_x(27, -98);
    set_x(28, -7);
    set_x(29, -60);
    set_x(30, -48);
    set_x(31, 17);
    set_x(32, -63);
    set_x(33, -111);
    set_x(34, -73);
    set_x(35, 78);
    set_x(36, -5);
    set_x(37, 101);
    set_x(38, 94);
    set_x(39, -5);
    set_x(40, 3);
    set_x(41, 51);
    set_x(42, 121);
    set_x(43, -32);
    set_x(44, 125);
    set_x(45, -7);
    set_x(46, 103);
    set_x(47, -51);
    set_x(48, -69);
    set_x(49, 98);
    set_x(50, 3);
    set_x(51, 70);
    set_x(52, -71);
    set_x(53, -106);
    set_x(54, -51);
    set_x(55, 60);
    set_x(56, -61);
    set_x(57, 12);
    set_x(58, -35);
    set_x(59, 23);
    set_x(60, -44);
    set_x(61, 9);
    set_x(62, 96);
    set_x(63, 113);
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
    set_x(0, -5);
    set_x(1, 91);
    set_x(2, -28);
    set_x(3, -85);
    set_x(4, -101);
    set_x(5, 97);
    set_x(6, 67);
    set_x(7, -91);
    set_x(8, -121);
    set_x(9, -21);
    set_x(10, 67);
    set_x(11, -21);
    set_x(12, 104);
    set_x(13, 70);
    set_x(14, 70);
    set_x(15, 56);
    set_x(16, -7);
    set_x(17, -19);
    set_x(18, 86);
    set_x(19, 21);
    set_x(20, -43);
    set_x(21, 106);
    set_x(22, 92);
    set_x(23, 17);
    set_x(24, 3);
    set_x(25, -79);
    set_x(26, -3);
    set_x(27, -69);
    set_x(28, -106);
    set_x(29, 38);
    set_x(30, -66);
    set_x(31, 23);
    set_x(32, -96);
    set_x(33, 79);
    set_x(34, 56);
    set_x(35, 59);
    set_x(36, -10);
    set_x(37, 34);
    set_x(38, -108);
    set_x(39, 113);
    set_x(40, -110);
    set_x(41, -10);
    set_x(42, 13);
    set_x(43, 19);
    set_x(44, 125);
    set_x(45, -57);
    set_x(46, 108);
    set_x(47, 44);
    set_x(48, 70);
    set_x(49, -34);
    set_x(50, -87);
    set_x(51, -22);
    set_x(52, 126);
    set_x(53, 115);
    set_x(54, 79);
    set_x(55, 30);
    set_x(56, -50);
    set_x(57, -81);
    set_x(58, 31);
    set_x(59, 5);
    set_x(60, -86);
    set_x(61, -82);
    set_x(62, -65);
    set_x(63, -51);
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
    set_x(0, 47);
    set_x(1, 85);
    set_x(2, 120);
    set_x(3, 57);
    set_x(4, -99);
    set_x(5, 126);
    set_x(6, 54);
    set_x(7, 108);
    set_x(8, -51);
    set_x(9, 23);
    set_x(10, -82);
    set_x(11, -91);
    set_x(12, -60);
    set_x(13, -71);
    set_x(14, -94);
    set_x(15, -51);
    set_x(16, -114);
    set_x(17, 86);
    set_x(18, -23);
    set_x(19, 122);
    set_x(20, -23);
    set_x(21, 21);
    set_x(22, -84);
    set_x(23, 87);
    set_x(24, -114);
    set_x(25, -89);
    set_x(26, 88);
    set_x(27, -102);
    set_x(28, -11);
    set_x(29, 90);
    set_x(30, 103);
    set_x(31, -69);
    set_x(32, -74);
    set_x(33, -75);
    set_x(34, -90);
    set_x(35, 121);
    set_x(36, -113);
    set_x(37, -22);
    set_x(38, 86);
    set_x(39, -45);
    set_x(40, 108);
    set_x(41, -3);
    set_x(42, -63);
    set_x(43, 49);
    set_x(44, -117);
    set_x(45, 40);
    set_x(46, -84);
    set_x(47, -94);
    set_x(48, -26);
    set_x(49, 120);
    set_x(50, 98);
    set_x(51, 40);
    set_x(52, 82);
    set_x(53, 83);
    set_x(54, -83);
    set_x(55, -113);
    set_x(56, 64);
    set_x(57, -119);
    set_x(58, 102);
    set_x(59, 94);
    set_x(60, -93);
    set_x(61, -54);
    set_x(62, 88);
    set_x(63, -82);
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
    set_x(0, 94);
    set_x(1, 64);
    set_x(2, -115);
    set_x(3, 30);
    set_x(4, -46);
    set_x(5, -55);
    set_x(6, -84);
    set_x(7, 100);
    set_x(8, 12);
    set_x(9, -88);
    set_x(10, 49);
    set_x(11, -80);
    set_x(12, -24);
    set_x(13, -5);
    set_x(14, -106);
    set_x(15, -73);
    set_x(16, -22);
    set_x(17, 55);
    set_x(18, 107);
    set_x(19, -59);
    set_x(20, -53);
    set_x(21, 123);
    set_x(22, 95);
    set_x(23, 120);
    set_x(24, 74);
    set_x(25, 67);
    set_x(26, -47);
    set_x(27, 91);
    set_x(28, 119);
    set_x(29, -58);
    set_x(30, 49);
    set_x(31, 27);
    set_x(32, -104);
    set_x(33, -48);
    set_x(34, -11);
    set_x(35, -24);
    set_x(36, -73);
    set_x(37, -64);
    set_x(38, 102);
    set_x(39, -22);
    set_x(40, 35);
    set_x(41, 89);
    set_x(42, 127);
    set_x(43, -82);
    set_x(44, -59);
    set_x(45, 113);
    set_x(46, 1);
    set_x(47, 33);
    set_x(48, 63);
    set_x(49, -115);
    set_x(50, 7);
    set_x(51, -111);
    set_x(52, -61);
    set_x(53, -49);
    set_x(54, 100);
    set_x(55, 47);
    set_x(56, 123);
    set_x(57, 83);
    set_x(58, 36);
    set_x(59, -56);
    set_x(60, -116);
    set_x(61, -117);
    set_x(62, 102);
    set_x(63, 72);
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
    set_x(0, -31);
    set_x(1, -95);
    set_x(2, -41);
    set_x(3, 10);
    set_x(4, -104);
    set_x(5, 85);
    set_x(6, -26);
    set_x(7, 45);
    set_x(8, -90);
    set_x(9, -75);
    set_x(10, 92);
    set_x(11, -119);
    set_x(12, -25);
    set_x(13, -11);
    set_x(14, -111);
    set_x(15, -4);
    set_x(16, 67);
    set_x(17, 94);
    set_x(18, 108);
    set_x(19, -68);
    set_x(20, 18);
    set_x(21, 121);
    set_x(22, -86);
    set_x(23, -41);
    set_x(24, 78);
    set_x(25, -106);
    set_x(26, 126);
    set_x(27, -7);
    set_x(28, -63);
    set_x(29, -111);
    set_x(30, -53);
    set_x(31, 59);
    set_x(32, 85);
    set_x(33, -89);
    set_x(34, -61);
    set_x(35, -77);
    set_x(36, 66);
    set_x(37, 12);
    set_x(38, 60);
    set_x(39, -71);
    set_x(40, -41);
    set_x(41, -53);
    set_x(42, 80);
    set_x(43, -29);
    set_x(44, -115);
    set_x(45, -105);
    set_x(46, 55);
    set_x(47, 75);
    set_x(48, -14);
    set_x(49, 116);
    set_x(50, 82);
    set_x(51, 27);
    set_x(52, 124);
    set_x(53, -76);
    set_x(54, 97);
    set_x(55, 36);
    set_x(56, -100);
    set_x(57, 12);
    set_x(58, 116);
    set_x(59, -36);
    set_x(60, 2);
    set_x(61, -39);
    set_x(62, -27);
    set_x(63, -58);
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
    set_x(0, 57);
    set_x(1, 8);
    set_x(2, -45);
    set_x(3, 56);
    set_x(4, 59);
    set_x(5, -86);
    set_x(6, 31);
    set_x(7, 119);
    set_x(8, 87);
    set_x(9, -39);
    set_x(10, 32);
    set_x(11, 66);
    set_x(12, -95);
    set_x(13, -39);
    set_x(14, -52);
    set_x(15, 109);
    set_x(16, 75);
    set_x(17, 36);
    set_x(18, 98);
    set_x(19, -86);
    set_x(20, 52);
    set_x(21, 92);
    set_x(22, -108);
    set_x(23, 26);
    set_x(24, 113);
    set_x(25, 109);
    set_x(26, 8);
    set_x(27, -85);
    set_x(28, -68);
    set_x(29, -115);
    set_x(30, 51);
    set_x(31, -8);
    set_x(32, -106);
    set_x(33, 39);
    set_x(34, -78);
    set_x(35, -13);
    set_x(36, -71);
    set_x(37, -103);
    set_x(38, -19);
    set_x(39, -20);
    set_x(40, 35);
    set_x(41, 90);
    set_x(42, -3);
    set_x(43, 33);
    set_x(44, -65);
    set_x(45, -126);
    set_x(46, -109);
    set_x(47, -57);
    set_x(48, 42);
    set_x(49, -83);
    set_x(50, -70);
    set_x(51, 124);
    set_x(52, 117);
    set_x(53, 20);
    set_x(54, 72);
    set_x(55, -87);
    set_x(56, 59);
    set_x(57, -63);
    set_x(58, -104);
    set_x(59, 60);
    set_x(60, -128);
    set_x(61, -100);
    set_x(62, -6);
    set_x(63, -37);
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
    set_x(0, -68);
    set_x(1, 15);
    set_x(2, 45);
    set_x(3, 3);
    set_x(4, 29);
    set_x(5, -52);
    set_x(6, 78);
    set_x(7, -27);
    set_x(8, 13);
    set_x(9, 89);
    set_x(10, -28);
    set_x(11, 79);
    set_x(12, -23);
    set_x(13, -40);
    set_x(14, 101);
    set_x(15, 127);
    set_x(16, -98);
    set_x(17, 80);
    set_x(18, -29);
    set_x(19, 80);
    set_x(20, 122);
    set_x(21, 51);
    set_x(22, -53);
    set_x(23, 7);
    set_x(24, -4);
    set_x(25, 42);
    set_x(26, 54);
    set_x(27, -110);
    set_x(28, 29);
    set_x(29, -62);
    set_x(30, -91);
    set_x(31, -52);
    set_x(32, 122);
    set_x(33, -20);
    set_x(34, 28);
    set_x(35, 61);
    set_x(36, 103);
    set_x(37, 22);
    set_x(38, -25);
    set_x(39, -63);
    set_x(40, -112);
    set_x(41, 77);
    set_x(42, 74);
    set_x(43, 7);
    set_x(44, 103);
    set_x(45, -67);
    set_x(46, -58);
    set_x(47, -70);
    set_x(48, 10);
    set_x(49, 81);
    set_x(50, 1);
    set_x(51, 122);
    set_x(52, -52);
    set_x(53, 11);
    set_x(54, 115);
    set_x(55, 78);
    set_x(56, -38);
    set_x(57, 114);
    set_x(58, -38);
    set_x(59, 53);
    set_x(60, -20);
    set_x(61, -4);
    set_x(62, 8);
    set_x(63, 31);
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
    set_x(0, 82);
    set_x(1, 59);
    set_x(2, -14);
    set_x(3, 66);
    set_x(4, 116);
    set_x(5, 39);
    set_x(6, -47);
    set_x(7, 57);
    set_x(8, 31);
    set_x(9, 72);
    set_x(10, -61);
    set_x(11, -61);
    set_x(12, 51);
    set_x(13, -55);
    set_x(14, 101);
    set_x(15, 37);
    set_x(16, -122);
    set_x(17, -54);
    set_x(18, -28);
    set_x(19, 48);
    set_x(20, -61);
    set_x(21, 117);
    set_x(22, 40);
    set_x(23, 13);
    set_x(24, -29);
    set_x(25, 25);
    set_x(26, 80);
    set_x(27, 33);
    set_x(28, -3);
    set_x(29, 64);
    set_x(30, -86);
    set_x(31, -99);
    set_x(32, -8);
    set_x(33, 56);
    set_x(34, 77);
    set_x(35, 49);
    set_x(36, -26);
    set_x(37, 111);
    set_x(38, 61);
    set_x(39, 89);
    set_x(40, 80);
    set_x(41, -106);
    set_x(42, -21);
    set_x(43, -85);
    set_x(44, -29);
    set_x(45, -48);
    set_x(46, -94);
    set_x(47, -97);
    set_x(48, -123);
    set_x(49, 58);
    set_x(50, -18);
    set_x(51, -60);
    set_x(52, 109);
    set_x(53, -126);
    set_x(54, -92);
    set_x(55, -30);
    set_x(56, 48);
    set_x(57, -67);
    set_x(58, -111);
    set_x(59, 2);
    set_x(60, -65);
    set_x(61, 92);
    set_x(62, 49);
    set_x(63, -42);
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
    set_x(0, -98);
    set_x(1, 34);
    set_x(2, 84);
    set_x(3, -56);
    set_x(4, -19);
    set_x(5, 40);
    set_x(6, 102);
    set_x(7, -77);
    set_x(8, 38);
    set_x(9, 126);
    set_x(10, -56);
    set_x(11, 83);
    set_x(12, 69);
    set_x(13, -4);
    set_x(14, 38);
    set_x(15, -74);
    set_x(16, -21);
    set_x(17, 65);
    set_x(18, 33);
    set_x(19, -80);
    set_x(20, 28);
    set_x(21, 75);
    set_x(22, 80);
    set_x(23, -73);
    set_x(24, -22);
    set_x(25, 26);
    set_x(26, 61);
    set_x(27, 63);
    set_x(28, 92);
    set_x(29, 60);
    set_x(30, -25);
    set_x(31, -96);
    set_x(32, 3);
    set_x(33, -114);
    set_x(34, -11);
    set_x(35, -53);
    set_x(36, -84);
    set_x(37, -40);
    set_x(38, 107);
    set_x(39, -123);
    set_x(40, 56);
    set_x(41, -76);
    set_x(42, -83);
    set_x(43, -22);
    set_x(44, -4);
    set_x(45, 32);
    set_x(46, -83);
    set_x(47, -12);
    set_x(48, -25);
    set_x(49, -82);
    set_x(50, -47);
    set_x(51, -74);
    set_x(52, 33);
    set_x(53, -83);
    set_x(54, -61);
    set_x(55, 120);
    set_x(56, -23);
    set_x(57, -72);
    set_x(58, 64);
    set_x(59, -126);
    set_x(60, 84);
    set_x(61, -107);
    set_x(62, 73);
    set_x(63, 92);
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
    set_x(0, -13);
    set_x(1, -93);
    set_x(2, 92);
    set_x(3, 120);
    set_x(4, -25);
    set_x(5, 10);
    set_x(6, 105);
    set_x(7, 27);
    set_x(8, -84);
    set_x(9, 118);
    set_x(10, 100);
    set_x(11, -74);
    set_x(12, -4);
    set_x(13, 99);
    set_x(14, 60);
    set_x(15, -98);
    set_x(16, -127);
    set_x(17, -7);
    set_x(18, 99);
    set_x(19, 81);
    set_x(20, 3);
    set_x(21, -85);
    set_x(22, -7);
    set_x(23, 109);
    set_x(24, -3);
    set_x(25, -120);
    set_x(26, 94);
    set_x(27, 73);
    set_x(28, -101);
    set_x(29, -13);
    set_x(30, -21);
    set_x(31, -20);
    set_x(32, -70);
    set_x(33, -125);
    set_x(34, 122);
    set_x(35, -37);
    set_x(36, 24);
    set_x(37, 26);
    set_x(38, -52);
    set_x(39, -98);
    set_x(40, 105);
    set_x(41, -19);
    set_x(42, 36);
    set_x(43, 19);
    set_x(44, 29);
    set_x(45, -29);
    set_x(46, -16);
    set_x(47, 17);
    set_x(48, 79);
    set_x(49, -28);
    set_x(50, -57);
    set_x(51, -52);
    set_x(52, -55);
    set_x(53, 114);
    set_x(54, -121);
    set_x(55, -19);
    set_x(56, -21);
    set_x(57, -96);
    set_x(58, 70);
    set_x(59, -78);
    set_x(60, -101);
    set_x(61, 54);
    set_x(62, 118);
    set_x(63, 56);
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
    set_x(0, -85);
    set_x(1, 124);
    set_x(2, 35);
    set_x(3, -39);
    set_x(4, 40);
    set_x(5, 117);
    set_x(6, -43);
    set_x(7, 92);
    set_x(8, 87);
    set_x(9, 62);
    set_x(10, 35);
    set_x(11, 64);
    set_x(12, 17);
    set_x(13, 124);
    set_x(14, -53);
    set_x(15, -75);
    set_x(16, -5);
    set_x(17, 31);
    set_x(18, -7);
    set_x(19, -103);
    set_x(20, 23);
    set_x(21, 57);
    set_x(22, -21);
    set_x(23, 103);
    set_x(24, 88);
    set_x(25, -54);
    set_x(26, 26);
    set_x(27, -94);
    set_x(28, 119);
    set_x(29, 4);
    set_x(30, 74);
    set_x(31, -115);
    set_x(32, -66);
    set_x(33, -20);
    set_x(34, 55);
    set_x(35, -45);
    set_x(36, 82);
    set_x(37, 18);
    set_x(38, 84);
    set_x(39, -74);
    set_x(40, -62);
    set_x(41, 113);
    set_x(42, -1);
    set_x(43, -57);
    set_x(44, 35);
    set_x(45, -116);
    set_x(46, -21);
    set_x(47, -37);
    set_x(48, -105);
    set_x(49, -84);
    set_x(50, 79);
    set_x(51, -83);
    set_x(52, -44);
    set_x(53, 37);
    set_x(54, 67);
    set_x(55, -76);
    set_x(56, 66);
    set_x(57, 91);
    set_x(58, -54);
    set_x(59, -106);
    set_x(60, -13);
    set_x(61, -102);
    set_x(62, -50);
    set_x(63, 7);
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
    set_x(0, 28);
    set_x(1, -89);
    set_x(2, 48);
    set_x(3, 82);
    set_x(4, -125);
    set_x(5, -3);
    set_x(6, -45);
    set_x(7, 108);
    set_x(8, 88);
    set_x(9, -112);
    set_x(10, -115);
    set_x(11, 18);
    set_x(12, 117);
    set_x(13, -113);
    set_x(14, -16);
    set_x(15, -97);
    set_x(16, 83);
    set_x(17, 106);
    set_x(18, 96);
    set_x(19, 114);
    set_x(20, -59);
    set_x(21, 99);
    set_x(22, 67);
    set_x(23, -58);
    set_x(24, 52);
    set_x(25, -65);
    set_x(26, -51);
    set_x(27, 97);
    set_x(28, 6);
    set_x(29, -121);
    set_x(30, 59);
    set_x(31, 69);
    set_x(32, -8);
    set_x(33, -75);
    set_x(34, 28);
    set_x(35, 58);
    set_x(36, -102);
    set_x(37, -1);
    set_x(38, -117);
    set_x(39, -94);
    set_x(40, -44);
    set_x(41, 6);
    set_x(42, 32);
    set_x(43, -96);
    set_x(44, 78);
    set_x(45, -105);
    set_x(46, 89);
    set_x(47, 9);
    set_x(48, -5);
    set_x(49, 93);
    set_x(50, 40);
    set_x(51, -127);
    set_x(52, 86);
    set_x(53, -82);
    set_x(54, -99);
    set_x(55, 88);
    set_x(56, -33);
    set_x(57, -94);
    set_x(58, -27);
    set_x(59, -49);
    set_x(60, -6);
    set_x(61, 65);
    set_x(62, -104);
    set_x(63, -7);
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
    set_x(0, 100);
    set_x(1, 2);
    set_x(2, 24);
    set_x(3, 39);
    set_x(4, -70);
    set_x(5, 61);
    set_x(6, -121);
    set_x(7, 88);
    set_x(8, -99);
    set_x(9, 68);
    set_x(10, -22);
    set_x(11, 72);
    set_x(12, 27);
    set_x(13, -15);
    set_x(14, 79);
    set_x(15, -104);
    set_x(16, -39);
    set_x(17, -23);
    set_x(18, 60);
    set_x(19, 78);
    set_x(20, -3);
    set_x(21, 42);
    set_x(22, -124);
    set_x(23, -92);
    set_x(24, -89);
    set_x(25, -80);
    set_x(26, -10);
    set_x(27, -9);
    set_x(28, -74);
    set_x(29, 53);
    set_x(30, -3);
    set_x(31, 61);
    set_x(32, 114);
    set_x(33, 90);
    set_x(34, -79);
    set_x(35, 13);
    set_x(36, -78);
    set_x(37, -14);
    set_x(38, 51);
    set_x(39, 61);
    set_x(40, 33);
    set_x(41, -60);
    set_x(42, 10);
    set_x(43, 58);
    set_x(44, -83);
    set_x(45, 8);
    set_x(46, -21);
    set_x(47, 56);
    set_x(48, 30);
    set_x(49, 125);
    set_x(50, -9);
    set_x(51, 127);
    set_x(52, -14);
    set_x(53, -63);
    set_x(54, -92);
    set_x(55, -20);
    set_x(56, 30);
    set_x(57, 0);
    set_x(58, 103);
    set_x(59, 83);
    set_x(60, 0);
    set_x(61, -65);
    set_x(62, -14);
    set_x(63, 124);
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
    set_x(0, -37);
    set_x(1, 7);
    set_x(2, 127);
    set_x(3, 75);
    set_x(4, -71);
    set_x(5, 118);
    set_x(6, 125);
    set_x(7, -22);
    set_x(8, 33);
    set_x(9, -115);
    set_x(10, -28);
    set_x(11, -9);
    set_x(12, 121);
    set_x(13, 88);
    set_x(14, -46);
    set_x(15, -103);
    set_x(16, 116);
    set_x(17, 50);
    set_x(18, -28);
    set_x(19, -12);
    set_x(20, -77);
    set_x(21, -128);
    set_x(22, -99);
    set_x(23, 93);
    set_x(24, 36);
    set_x(25, 36);
    set_x(26, 83);
    set_x(27, 114);
    set_x(28, 24);
    set_x(29, 7);
    set_x(30, 54);
    set_x(31, 72);
    set_x(32, -19);
    set_x(33, 96);
    set_x(34, -77);
    set_x(35, -93);
    set_x(36, -84);
    set_x(37, -125);
    set_x(38, -127);
    set_x(39, 12);
    set_x(40, -42);
    set_x(41, -91);
    set_x(42, 88);
    set_x(43, 50);
    set_x(44, 47);
    set_x(45, -60);
    set_x(46, 64);
    set_x(47, 95);
    set_x(48, -63);
    set_x(49, 19);
    set_x(50, 64);
    set_x(51, 57);
    set_x(52, -115);
    set_x(53, -42);
    set_x(54, 3);
    set_x(55, -37);
    set_x(56, -126);
    set_x(57, -85);
    set_x(58, 40);
    set_x(59, 33);
    set_x(60, 61);
    set_x(61, -58);
    set_x(62, 26);
    set_x(63, 21);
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
    set_x(0, -70);
    set_x(1, 23);
    set_x(2, -16);
    set_x(3, 34);
    set_x(4, -108);
    set_x(5, 54);
    set_x(6, 64);
    set_x(7, 66);
    set_x(8, 84);
    set_x(9, -52);
    set_x(10, 80);
    set_x(11, -98);
    set_x(12, 5);
    set_x(13, 71);
    set_x(14, -22);
    set_x(15, -73);
    set_x(16, -36);
    set_x(17, 6);
    set_x(18, 59);
    set_x(19, 75);
    set_x(20, -23);
    set_x(21, -101);
    set_x(22, 8);
    set_x(23, -75);
    set_x(24, 91);
    set_x(25, 32);
    set_x(26, 94);
    set_x(27, 119);
    set_x(28, 37);
    set_x(29, -1);
    set_x(30, 7);
    set_x(31, 16);
    set_x(32, 64);
    set_x(33, -76);
    set_x(34, 30);
    set_x(35, 95);
    set_x(36, 90);
    set_x(37, -65);
    set_x(38, 120);
    set_x(39, -92);
    set_x(40, 38);
    set_x(41, -54);
    set_x(42, 103);
    set_x(43, -103);
    set_x(44, -7);
    set_x(45, 2);
    set_x(46, 108);
    set_x(47, 77);
    set_x(48, -25);
    set_x(49, -16);
    set_x(50, -88);
    set_x(51, -49);
    set_x(52, 32);
    set_x(53, 86);
    set_x(54, 45);
    set_x(55, 11);
    set_x(56, 110);
    set_x(57, 30);
    set_x(58, 55);
    set_x(59, -40);
    set_x(60, -26);
    set_x(61, -100);
    set_x(62, -76);
    set_x(63, -60);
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
    set_x(0, 85);
    set_x(1, 29);
    set_x(2, -73);
    set_x(3, -75);
    set_x(4, 20);
    set_x(5, 85);
    set_x(6, 52);
    set_x(7, 117);
    set_x(8, 58);
    set_x(9, 107);
    set_x(10, 65);
    set_x(11, -116);
    set_x(12, -25);
    set_x(13, 102);
    set_x(14, 98);
    set_x(15, -28);
    set_x(16, -6);
    set_x(17, -95);
    set_x(18, 124);
    set_x(19, -47);
    set_x(20, -52);
    set_x(21, -62);
    set_x(22, -93);
    set_x(23, -15);
    set_x(24, 51);
    set_x(25, -41);
    set_x(26, 115);
    set_x(27, -54);
    set_x(28, -108);
    set_x(29, 62);
    set_x(30, 5);
    set_x(31, 90);
    set_x(32, 34);
    set_x(33, -15);
    set_x(34, 59);
    set_x(35, 78);
    set_x(36, -90);
    set_x(37, 3);
    set_x(38, 46);
    set_x(39, 9);
    set_x(40, -16);
    set_x(41, -73);
    set_x(42, -124);
    set_x(43, -114);
    set_x(44, 36);
    set_x(45, 89);
    set_x(46, -2);
    set_x(47, -10);
    set_x(48, -34);
    set_x(49, -25);
    set_x(50, -54);
    set_x(51, 43);
    set_x(52, -104);
    set_x(53, -51);
    set_x(54, -74);
    set_x(55, -62);
    set_x(56, -113);
    set_x(57, -5);
    set_x(58, 83);
    set_x(59, -14);
    set_x(60, -49);
    set_x(61, -8);
    set_x(62, -72);
    set_x(63, -46);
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
    set_x(0, 39);
    set_x(1, 105);
    set_x(2, -46);
    set_x(3, 93);
    set_x(4, 66);
    set_x(5, -104);
    set_x(6, -101);
    set_x(7, 62);
    set_x(8, 66);
    set_x(9, 72);
    set_x(10, 13);
    set_x(11, -106);
    set_x(12, 85);
    set_x(13, -15);
    set_x(14, 13);
    set_x(15, -91);
    set_x(16, -3);
    set_x(17, 93);
    set_x(18, -98);
    set_x(19, 31);
    set_x(20, 94);
    set_x(21, 15);
    set_x(22, -115);
    set_x(23, 7);
    set_x(24, -113);
    set_x(25, -105);
    set_x(26, 39);
    set_x(27, -74);
    set_x(28, -12);
    set_x(29, -71);
    set_x(30, -94);
    set_x(31, -110);
    set_x(32, -101);
    set_x(33, -91);
    set_x(34, 53);
    set_x(35, 60);
    set_x(36, -19);
    set_x(37, -84);
    set_x(38, -25);
    set_x(39, -42);
    set_x(40, -22);
    set_x(41, 51);
    set_x(42, 62);
    set_x(43, -88);
    set_x(44, -49);
    set_x(45, 29);
    set_x(46, 58);
    set_x(47, 13);
    set_x(48, 34);
    set_x(49, 107);
    set_x(50, -49);
    set_x(51, -23);
    set_x(52, -2);
    set_x(53, -94);
    set_x(54, 3);
    set_x(55, -38);
    set_x(56, 72);
    set_x(57, -29);
    set_x(58, 8);
    set_x(59, -54);
    set_x(60, 25);
    set_x(61, -80);
    set_x(62, -102);
    set_x(63, -71);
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
    set_x(0, 12);
    set_x(1, -30);
    set_x(2, 31);
    set_x(3, 73);
    set_x(4, -104);
    set_x(5, -60);
    set_x(6, 122);
    set_x(7, 112);
    set_x(8, 60);
    set_x(9, 95);
    set_x(10, -125);
    set_x(11, -74);
    set_x(12, -116);
    set_x(13, -80);
    set_x(14, -41);
    set_x(15, -8);
    set_x(16, 44);
    set_x(17, -63);
    set_x(18, -108);
    set_x(19, -121);
    set_x(20, 101);
    set_x(21, 102);
    set_x(22, 5);
    set_x(23, -125);
    set_x(24, -105);
    set_x(25, -43);
    set_x(26, 98);
    set_x(27, -21);
    set_x(28, 92);
    set_x(29, -120);
    set_x(30, 10);
    set_x(31, -69);
    set_x(32, 33);
    set_x(33, 95);
    set_x(34, -39);
    set_x(35, -3);
    set_x(36, -65);
    set_x(37, 74);
    set_x(38, 112);
    set_x(39, 28);
    set_x(40, 17);
    set_x(41, -48);
    set_x(42, -104);
    set_x(43, -37);
    set_x(44, -22);
    set_x(45, 69);
    set_x(46, -51);
    set_x(47, 43);
    set_x(48, -1);
    set_x(49, -30);
    set_x(50, 42);
    set_x(51, 90);
    set_x(52, -62);
    set_x(53, -125);
    set_x(54, 127);
    set_x(55, 70);
    set_x(56, 96);
    set_x(57, -98);
    set_x(58, -123);
    set_x(59, 120);
    set_x(60, -85);
    set_x(61, 41);
    set_x(62, -51);
    set_x(63, 70);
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
    set_x(0, 61);
    set_x(1, 118);
    set_x(2, 106);
    set_x(3, 78);
    set_x(4, 45);
    set_x(5, -123);
    set_x(6, 42);
    set_x(7, 64);
    set_x(8, 81);
    set_x(9, 7);
    set_x(10, 87);
    set_x(11, 26);
    set_x(12, 89);
    set_x(13, 5);
    set_x(14, 119);
    set_x(15, -77);
    set_x(16, -48);
    set_x(17, -94);
    set_x(18, 33);
    set_x(19, -79);
    set_x(20, -13);
    set_x(21, 125);
    set_x(22, 74);
    set_x(23, 12);
    set_x(24, 25);
    set_x(25, -3);
    set_x(26, -126);
    set_x(27, 20);
    set_x(28, 12);
    set_x(29, 26);
    set_x(30, 89);
    set_x(31, -78);
    set_x(32, -54);
    set_x(33, -27);
    set_x(34, 100);
    set_x(35, 54);
    set_x(36, -61);
    set_x(37, -27);
    set_x(38, -20);
    set_x(39, -80);
    set_x(40, -114);
    set_x(41, -58);
    set_x(42, 38);
    set_x(43, -118);
    set_x(44, -97);
    set_x(45, 10);
    set_x(46, 71);
    set_x(47, 19);
    set_x(48, 72);
    set_x(49, 104);
    set_x(50, 113);
    set_x(51, -117);
    set_x(52, 52);
    set_x(53, 103);
    set_x(54, -112);
    set_x(55, -67);
    set_x(56, 49);
    set_x(57, -19);
    set_x(58, -12);
    set_x(59, -1);
    set_x(60, 102);
    set_x(61, -46);
    set_x(62, -22);
    set_x(63, 16);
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
    set_x(0, 35);
    set_x(1, 119);
    set_x(2, -124);
    set_x(3, 110);
    set_x(4, -118);
    set_x(5, -32);
    set_x(6, 115);
    set_x(7, -114);
    set_x(8, -5);
    set_x(9, 72);
    set_x(10, -53);
    set_x(11, -77);
    set_x(12, 87);
    set_x(13, 40);
    set_x(14, -107);
    set_x(15, -49);
    set_x(16, -111);
    set_x(17, 20);
    set_x(18, 38);
    set_x(19, -25);
    set_x(20, -1);
    set_x(21, 86);
    set_x(22, -15);
    set_x(23, -96);
    set_x(24, -27);
    set_x(25, -10);
    set_x(26, -99);
    set_x(27, 51);
    set_x(28, -119);
    set_x(29, 17);
    set_x(30, -43);
    set_x(31, 95);
    set_x(32, 116);
    set_x(33, -68);
    set_x(34, 24);
    set_x(35, -79);
    set_x(36, -14);
    set_x(37, -20);
    set_x(38, 61);
    set_x(39, -29);
    set_x(40, -57);
    set_x(41, 124);
    set_x(42, 85);
    set_x(43, -118);
    set_x(44, 96);
    set_x(45, 49);
    set_x(46, -28);
    set_x(47, -43);
    set_x(48, 106);
    set_x(49, 120);
    set_x(50, -1);
    set_x(51, -15);
    set_x(52, -90);
    set_x(53, 89);
    set_x(54, 29);
    set_x(55, 38);
    set_x(56, -29);
    set_x(57, 41);
    set_x(58, 64);
    set_x(59, -9);
    set_x(60, -4);
    set_x(61, -122);
    set_x(62, 14);
    set_x(63, 117);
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
    set_x(0, -79);
    set_x(1, -92);
    set_x(2, -22);
    set_x(3, 80);
    set_x(4, -46);
    set_x(5, 55);
    set_x(6, -61);
    set_x(7, 48);
    set_x(8, -69);
    set_x(9, -6);
    set_x(10, 97);
    set_x(11, -119);
    set_x(12, 82);
    set_x(13, -120);
    set_x(14, 59);
    set_x(15, 80);
    set_x(16, 23);
    set_x(17, -122);
    set_x(18, -20);
    set_x(19, -1);
    set_x(20, -19);
    set_x(21, 54);
    set_x(22, -56);
    set_x(23, 86);
    set_x(24, -68);
    set_x(25, -60);
    set_x(26, 18);
    set_x(27, -125);
    set_x(28, -22);
    set_x(29, 20);
    set_x(30, 7);
    set_x(31, -68);
    set_x(32, -22);
    set_x(33, 56);
    set_x(34, -111);
    set_x(35, 71);
    set_x(36, 92);
    set_x(37, 5);
    set_x(38, -61);
    set_x(39, 109);
    set_x(40, 18);
    set_x(41, -127);
    set_x(42, -117);
    set_x(43, 65);
    set_x(44, 65);
    set_x(45, 58);
    set_x(46, -81);
    set_x(47, -99);
    set_x(48, 62);
    set_x(49, 63);
    set_x(50, -5);
    set_x(51, 93);
    set_x(52, 3);
    set_x(53, 78);
    set_x(54, 109);
    set_x(55, 64);
    set_x(56, 96);
    set_x(57, 46);
    set_x(58, -114);
    set_x(59, -4);
    set_x(60, 34);
    set_x(61, 31);
    set_x(62, -69);
    set_x(63, 25);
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
    set_x(0, 46);
    set_x(1, -112);
    set_x(2, -57);
    set_x(3, -115);
    set_x(4, -77);
    set_x(5, -109);
    set_x(6, 30);
    set_x(7, 45);
    set_x(8, 21);
    set_x(9, -101);
    set_x(10, -77);
    set_x(11, 8);
    set_x(12, -52);
    set_x(13, 13);
    set_x(14, -46);
    set_x(15, -100);
    set_x(16, 103);
    set_x(17, 115);
    set_x(18, -116);
    set_x(19, 117);
    set_x(20, 114);
    set_x(21, -111);
    set_x(22, 126);
    set_x(23, -80);
    set_x(24, 68);
    set_x(25, -53);
    set_x(26, -58);
    set_x(27, 64);
    set_x(28, 65);
    set_x(29, 69);
    set_x(30, 48);
    set_x(31, -73);
    set_x(32, -60);
    set_x(33, 34);
    set_x(34, 100);
    set_x(35, -117);
    set_x(36, 96);
    set_x(37, -43);
    set_x(38, -18);
    set_x(39, 122);
    set_x(40, -47);
    set_x(41, 49);
    set_x(42, 67);
    set_x(43, -83);
    set_x(44, -20);
    set_x(45, -2);
    set_x(46, -77);
    set_x(47, -65);
    set_x(48, 90);
    set_x(49, -96);
    set_x(50, 33);
    set_x(51, -65);
    set_x(52, -8);
    set_x(53, -128);
    set_x(54, 99);
    set_x(55, 116);
    set_x(56, 60);
    set_x(57, -114);
    set_x(58, -30);
    set_x(59, 114);
    set_x(60, 93);
    set_x(61, -12);
    set_x(62, 90);
    set_x(63, -72);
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
    set_x(0, -87);
    set_x(1, -33);
    set_x(2, -8);
    set_x(3, -99);
    set_x(4, 109);
    set_x(5, 58);
    set_x(6, -55);
    set_x(7, 83);
    set_x(8, -34);
    set_x(9, -18);
    set_x(10, -4);
    set_x(11, -70);
    set_x(12, -105);
    set_x(13, -114);
    set_x(14, -126);
    set_x(15, -56);
    set_x(16, -3);
    set_x(17, 37);
    set_x(18, 60);
    set_x(19, 1);
    set_x(20, -61);
    set_x(21, 7);
    set_x(22, 27);
    set_x(23, -56);
    set_x(24, 119);
    set_x(25, -38);
    set_x(26, -122);
    set_x(27, 46);
    set_x(28, -2);
    set_x(29, -116);
    set_x(30, -96);
    set_x(31, -97);
    set_x(32, 66);
    set_x(33, 12);
    set_x(34, 46);
    set_x(35, -36);
    set_x(36, 86);
    set_x(37, -19);
    set_x(38, 90);
    set_x(39, 56);
    set_x(40, -99);
    set_x(41, 2);
    set_x(42, -73);
    set_x(43, -13);
    set_x(44, -16);
    set_x(45, 21);
    set_x(46, -58);
    set_x(47, 81);
    set_x(48, -118);
    set_x(49, -77);
    set_x(50, -126);
    set_x(51, -3);
    set_x(52, 86);
    set_x(53, 44);
    set_x(54, -26);
    set_x(55, -6);
    set_x(56, 103);
    set_x(57, -16);
    set_x(58, 22);
    set_x(59, 58);
    set_x(60, -82);
    set_x(61, 24);
    set_x(62, 7);
    set_x(63, -76);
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
    set_x(0, -109);
    set_x(1, 71);
    set_x(2, -68);
    set_x(3, -82);
    set_x(4, 101);
    set_x(5, 25);
    set_x(6, 126);
    set_x(7, -12);
    set_x(8, -23);
    set_x(9, -82);
    set_x(10, 4);
    set_x(11, -108);
    set_x(12, 46);
    set_x(13, -18);
    set_x(14, -100);
    set_x(15, -84);
    set_x(16, -78);
    set_x(17, -100);
    set_x(18, -15);
    set_x(19, 12);
    set_x(20, 114);
    set_x(21, 106);
    set_x(22, 41);
    set_x(23, 33);
    set_x(24, 37);
    set_x(25, -9);
    set_x(26, -106);
    set_x(27, -71);
    set_x(28, 70);
    set_x(29, -15);
    set_x(30, -18);
    set_x(31, -12);
    set_x(32, 71);
    set_x(33, -128);
    set_x(34, 13);
    set_x(35, 95);
    set_x(36, -23);
    set_x(37, -15);
    set_x(38, -114);
    set_x(39, -3);
    set_x(40, 45);
    set_x(41, 88);
    set_x(42, 66);
    set_x(43, 121);
    set_x(44, 9);
    set_x(45, 50);
    set_x(46, -108);
    set_x(47, 86);
    set_x(48, -37);
    set_x(49, 38);
    set_x(50, -90);
    set_x(51, -45);
    set_x(52, -88);
    set_x(53, 35);
    set_x(54, -119);
    set_x(55, 92);
    set_x(56, -50);
    set_x(57, 77);
    set_x(58, 41);
    set_x(59, -112);
    set_x(60, 58);
    set_x(61, -41);
    set_x(62, 11);
    set_x(63, 118);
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
    set_x(0, -13);
    set_x(1, -56);
    set_x(2, 42);
    set_x(3, 105);
    set_x(4, 23);
    set_x(5, -128);
    set_x(6, 36);
    set_x(7, 50);
    set_x(8, 53);
    set_x(9, -99);
    set_x(10, 84);
    set_x(11, 2);
    set_x(12, 70);
    set_x(13, 31);
    set_x(14, -42);
    set_x(15, -13);
    set_x(16, 99);
    set_x(17, -14);
    set_x(18, 86);
    set_x(19, -87);
    set_x(20, 112);
    set_x(21, -84);
    set_x(22, 55);
    set_x(23, -9);
    set_x(24, 45);
    set_x(25, -84);
    set_x(26, 43);
    set_x(27, 54);
    set_x(28, -79);
    set_x(29, 124);
    set_x(30, -64);
    set_x(31, 81);
    set_x(32, -37);
    set_x(33, -106);
    set_x(34, 35);
    set_x(35, 11);
    set_x(36, 70);
    set_x(37, 120);
    set_x(38, -114);
    set_x(39, -60);
    set_x(40, -108);
    set_x(41, -115);
    set_x(42, -121);
    set_x(43, -78);
    set_x(44, -62);
    set_x(45, 0);
    set_x(46, 51);
    set_x(47, 108);
    set_x(48, 101);
    set_x(49, 103);
    set_x(50, -21);
    set_x(51, -29);
    set_x(52, -17);
    set_x(53, 32);
    set_x(54, 62);
    set_x(55, -105);
    set_x(56, 116);
    set_x(57, -64);
    set_x(58, -21);
    set_x(59, -39);
    set_x(60, -24);
    set_x(61, -113);
    set_x(62, -59);
    set_x(63, -17);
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
    set_x(0, -47);
    set_x(1, 95);
    set_x(2, 119);
    set_x(3, 99);
    set_x(4, 125);
    set_x(5, -125);
    set_x(6, -119);
    set_x(7, 123);
    set_x(8, 89);
    set_x(9, 47);
    set_x(10, 111);
    set_x(11, 76);
    set_x(12, -19);
    set_x(13, 4);
    set_x(14, 77);
    set_x(15, -125);
    set_x(16, 28);
    set_x(17, -61);
    set_x(18, -117);
    set_x(19, 58);
    set_x(20, 74);
    set_x(21, 101);
    set_x(22, 64);
    set_x(23, 100);
    set_x(24, 4);
    set_x(25, 69);
    set_x(26, -42);
    set_x(27, -124);
    set_x(28, -69);
    set_x(29, 48);
    set_x(30, -76);
    set_x(31, 13);
    set_x(32, -30);
    set_x(33, 91);
    set_x(34, 53);
    set_x(35, 100);
    set_x(36, 127);
    set_x(37, -125);
    set_x(38, -125);
    set_x(39, 39);
    set_x(40, -90);
    set_x(41, 106);
    set_x(42, 57);
    set_x(43, 73);
    set_x(44, -51);
    set_x(45, -86);
    set_x(46, 44);
    set_x(47, -114);
    set_x(48, -41);
    set_x(49, 38);
    set_x(50, 96);
    set_x(51, -68);
    set_x(52, 104);
    set_x(53, -118);
    set_x(54, -16);
    set_x(55, 120);
    set_x(56, -88);
    set_x(57, -91);
    set_x(58, -45);
    set_x(59, 108);
    set_x(60, 99);
    set_x(61, -65);
    set_x(62, -113);
    set_x(63, -108);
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
    set_x(0, -29);
    set_x(1, 37);
    set_x(2, 3);
    set_x(3, 7);
    set_x(4, -25);
    set_x(5, 41);
    set_x(6, 18);
    set_x(7, -119);
    set_x(8, 108);
    set_x(9, -108);
    set_x(10, -93);
    set_x(11, -4);
    set_x(12, 31);
    set_x(13, -10);
    set_x(14, 123);
    set_x(15, 81);
    set_x(16, 11);
    set_x(17, 126);
    set_x(18, 78);
    set_x(19, 82);
    set_x(20, -46);
    set_x(21, 75);
    set_x(22, -31);
    set_x(23, -119);
    set_x(24, 33);
    set_x(25, 7);
    set_x(26, -100);
    set_x(27, -115);
    set_x(28, -111);
    set_x(29, -87);
    set_x(30, 70);
    set_x(31, -54);
    set_x(32, -17);
    set_x(33, -76);
    set_x(34, 41);
    set_x(35, 86);
    set_x(36, 125);
    set_x(37, 17);
    set_x(38, -38);
    set_x(39, 24);
    set_x(40, 111);
    set_x(41, -120);
    set_x(42, -76);
    set_x(43, 28);
    set_x(44, 9);
    set_x(45, 92);
    set_x(46, 85);
    set_x(47, -24);
    set_x(48, 86);
    set_x(49, -100);
    set_x(50, -64);
    set_x(51, 12);
    set_x(52, 56);
    set_x(53, -65);
    set_x(54, 24);
    set_x(55, 100);
    set_x(56, -84);
    set_x(57, -81);
    set_x(58, 113);
    set_x(59, 84);
    set_x(60, -115);
    set_x(61, -123);
    set_x(62, 37);
    set_x(63, -93);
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
    set_x(0, 123);
    set_x(1, -41);
    set_x(2, 42);
    set_x(3, -13);
    set_x(4, 6);
    set_x(5, -109);
    set_x(6, 12);
    set_x(7, -9);
    set_x(8, 59);
    set_x(9, -28);
    set_x(10, -88);
    set_x(11, -44);
    set_x(12, 40);
    set_x(13, -3);
    set_x(14, 40);
    set_x(15, 124);
    set_x(16, 55);
    set_x(17, -104);
    set_x(18, 112);
    set_x(19, -77);
    set_x(20, -31);
    set_x(21, 34);
    set_x(22, 3);
    set_x(23, 21);
    set_x(24, 60);
    set_x(25, 83);
    set_x(26, 61);
    set_x(27, 116);
    set_x(28, -101);
    set_x(29, 109);
    set_x(30, -70);
    set_x(31, 4);
    set_x(32, -25);
    set_x(33, 70);
    set_x(34, -116);
    set_x(35, 59);
    set_x(36, -23);
    set_x(37, 76);
    set_x(38, 97);
    set_x(39, -47);
    set_x(40, -61);
    set_x(41, -48);
    set_x(42, 110);
    set_x(43, 74);
    set_x(44, -12);
    set_x(45, -11);
    set_x(46, -31);
    set_x(47, -15);
    set_x(48, -24);
    set_x(49, -114);
    set_x(50, 126);
    set_x(51, -94);
    set_x(52, 81);
    set_x(53, -7);
    set_x(54, -84);
    set_x(55, 87);
    set_x(56, -45);
    set_x(57, -4);
    set_x(58, -29);
    set_x(59, -6);
    set_x(60, -41);
    set_x(61, -8);
    set_x(62, -60);
    set_x(63, -23);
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
    set_x(0, -107);
    set_x(1, 113);
    set_x(2, -34);
    set_x(3, -100);
    set_x(4, 76);
    set_x(5, 4);
    set_x(6, 33);
    set_x(7, -83);
    set_x(8, 9);
    set_x(9, 35);
    set_x(10, -87);
    set_x(11, 62);
    set_x(12, -15);
    set_x(13, -32);
    set_x(14, -35);
    set_x(15, -84);
    set_x(16, -55);
    set_x(17, 116);
    set_x(18, -28);
    set_x(19, 86);
    set_x(20, 14);
    set_x(21, -51);
    set_x(22, 58);
    set_x(23, 46);
    set_x(24, 14);
    set_x(25, -40);
    set_x(26, -116);
    set_x(27, 93);
    set_x(28, -7);
    set_x(29, -24);
    set_x(30, -86);
    set_x(31, 52);
    set_x(32, 119);
    set_x(33, 121);
    set_x(34, -93);
    set_x(35, -29);
    set_x(36, 120);
    set_x(37, 81);
    set_x(38, 42);
    set_x(39, 37);
    set_x(40, 37);
    set_x(41, -63);
    set_x(42, 74);
    set_x(43, -60);
    set_x(44, -104);
    set_x(45, -76);
    set_x(46, -68);
    set_x(47, 61);
    set_x(48, 87);
    set_x(49, 11);
    set_x(50, 116);
    set_x(51, -74);
    set_x(52, -23);
    set_x(53, 107);
    set_x(54, -84);
    set_x(55, 125);
    set_x(56, 69);
    set_x(57, -96);
    set_x(58, -113);
    set_x(59, -117);
    set_x(60, -54);
    set_x(61, -10);
    set_x(62, 119);
    set_x(63, 116);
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
    set_x(0, -83);
    set_x(1, 100);
    set_x(2, -125);
    set_x(3, -67);
    set_x(4, 36);
    set_x(5, -90);
    set_x(6, 59);
    set_x(7, 82);
    set_x(8, 47);
    set_x(9, 73);
    set_x(10, -16);
    set_x(11, -59);
    set_x(12, 19);
    set_x(13, 58);
    set_x(14, 42);
    set_x(15, 72);
    set_x(16, 98);
    set_x(17, 127);
    set_x(18, -18);
    set_x(19, -108);
    set_x(20, 68);
    set_x(21, -91);
    set_x(22, -115);
    set_x(23, 22);
    set_x(24, 64);
    set_x(25, -72);
    set_x(26, -103);
    set_x(27, -46);
    set_x(28, 42);
    set_x(29, 63);
    set_x(30, 45);
    set_x(31, 93);
    set_x(32, -95);
    set_x(33, 96);
    set_x(34, -69);
    set_x(35, 38);
    set_x(36, 92);
    set_x(37, -78);
    set_x(38, 10);
    set_x(39, -122);
    set_x(40, 15);
    set_x(41, -28);
    set_x(42, -111);
    set_x(43, -107);
    set_x(44, -15);
    set_x(45, 37);
    set_x(46, -33);
    set_x(47, -113);
    set_x(48, -42);
    set_x(49, 99);
    set_x(50, -105);
    set_x(51, 67);
    set_x(52, -58);
    set_x(53, 51);
    set_x(54, -109);
    set_x(55, -92);
    set_x(56, 29);
    set_x(57, -110);
    set_x(58, -4);
    set_x(59, 117);
    set_x(60, 106);
    set_x(61, -110);
    set_x(62, 16);
    set_x(63, 123);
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
    set_x(0, -22);
    set_x(1, 50);
    set_x(2, 61);
    set_x(3, -32);
    set_x(4, 90);
    set_x(5, -5);
    set_x(6, 115);
    set_x(7, 1);
    set_x(8, -58);
    set_x(9, -93);
    set_x(10, -28);
    set_x(11, 63);
    set_x(12, 122);
    set_x(13, -100);
    set_x(14, -125);
    set_x(15, -44);
    set_x(16, 101);
    set_x(17, -121);
    set_x(18, 2);
    set_x(19, -25);
    set_x(20, 16);
    set_x(21, -56);
    set_x(22, 105);
    set_x(23, -95);
    set_x(24, -72);
    set_x(25, -113);
    set_x(26, -21);
    set_x(27, 109);
    set_x(28, 57);
    set_x(29, -8);
    set_x(30, -8);
    set_x(31, -68);
    set_x(32, -81);
    set_x(33, -31);
    set_x(34, 36);
    set_x(35, 71);
    set_x(36, -52);
    set_x(37, 93);
    set_x(38, -114);
    set_x(39, 127);
    set_x(40, 2);
    set_x(41, 109);
    set_x(42, 68);
    set_x(43, -87);
    set_x(44, -48);
    set_x(45, 22);
    set_x(46, 6);
    set_x(47, -127);
    set_x(48, 30);
    set_x(49, 23);
    set_x(50, 102);
    set_x(51, 105);
    set_x(52, -58);
    set_x(53, 127);
    set_x(54, -39);
    set_x(55, -74);
    set_x(56, 37);
    set_x(57, -72);
    set_x(58, 60);
    set_x(59, 82);
    set_x(60, -38);
    set_x(61, 51);
    set_x(62, 109);
    set_x(63, 21);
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
