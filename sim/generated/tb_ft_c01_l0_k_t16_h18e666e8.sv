`timescale 1ns/1ps
module tb_ft_c01_l0_k_t16_h18e666e8;
  localparam int XW = 8;
  localparam int ACCW = 32;
  localparam int N = 64;
  localparam int M = 16;
  logic signed [N*XW-1:0] i_x_flat;
  logic signed [M*ACCW-1:0] y_direct;
  logic signed [M*ACCW-1:0] y_pair;
  logic signed [M*ACCW-1:0] y_cse;

  ft_c01_l0_k_t16_h18e666e8_direct u_direct (
      .i_x_flat(i_x_flat),
      .o_y_flat(y_direct)
  );
  ft_c01_l0_k_t16_h18e666e8_copyneg u_pair (
      .i_x_flat(i_x_flat),
      .o_y_flat(y_pair)
  );
  ft_c01_l0_k_t16_h18e666e8_signed_cse u_cse (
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
            0: expected_y = -32'sd68;
            1: expected_y = -32'sd167;
            2: expected_y = 32'sd123;
            3: expected_y = 32'sd93;
            4: expected_y = -32'sd93;
            5: expected_y = 32'sd1;
            6: expected_y = -32'sd46;
            7: expected_y = 32'sd123;
            8: expected_y = -32'sd1;
            9: expected_y = -32'sd15;
            10: expected_y = 32'sd135;
            11: expected_y = -32'sd47;
            12: expected_y = -32'sd135;
            13: expected_y = -32'sd40;
            14: expected_y = -32'sd114;
            15: expected_y = -32'sd1;
            default: expected_y = '0;
          endcase
        end
        5: begin
          case (row)
            0: expected_y = -32'sd289;
            1: expected_y = 32'sd368;
            2: expected_y = -32'sd142;
            3: expected_y = 32'sd67;
            4: expected_y = -32'sd346;
            5: expected_y = -32'sd429;
            6: expected_y = -32'sd234;
            7: expected_y = 32'sd1440;
            8: expected_y = 32'sd371;
            9: expected_y = 32'sd336;
            10: expected_y = -32'sd671;
            11: expected_y = -32'sd68;
            12: expected_y = 32'sd276;
            13: expected_y = -32'sd376;
            14: expected_y = 32'sd246;
            15: expected_y = 32'sd4;
            default: expected_y = '0;
          endcase
        end
        6: begin
          case (row)
            0: expected_y = 32'sd313;
            1: expected_y = 32'sd297;
            2: expected_y = -32'sd805;
            3: expected_y = 32'sd10;
            4: expected_y = 32'sd761;
            5: expected_y = -32'sd184;
            6: expected_y = 32'sd301;
            7: expected_y = 32'sd190;
            8: expected_y = -32'sd186;
            9: expected_y = 32'sd71;
            10: expected_y = 32'sd173;
            11: expected_y = -32'sd250;
            12: expected_y = 32'sd1451;
            13: expected_y = -32'sd70;
            14: expected_y = 32'sd113;
            15: expected_y = 32'sd159;
            default: expected_y = '0;
          endcase
        end
        7: begin
          case (row)
            0: expected_y = -32'sd343;
            1: expected_y = -32'sd296;
            2: expected_y = 32'sd626;
            3: expected_y = -32'sd107;
            4: expected_y = 32'sd33;
            5: expected_y = 32'sd395;
            6: expected_y = 32'sd13;
            7: expected_y = 32'sd283;
            8: expected_y = 32'sd68;
            9: expected_y = -32'sd10;
            10: expected_y = -32'sd412;
            11: expected_y = 32'sd499;
            12: expected_y = 32'sd161;
            13: expected_y = -32'sd1587;
            14: expected_y = -32'sd102;
            15: expected_y = -32'sd75;
            default: expected_y = '0;
          endcase
        end
        8: begin
          case (row)
            0: expected_y = -32'sd487;
            1: expected_y = -32'sd503;
            2: expected_y = -32'sd38;
            3: expected_y = 32'sd481;
            4: expected_y = -32'sd423;
            5: expected_y = 32'sd88;
            6: expected_y = -32'sd1013;
            7: expected_y = 32'sd46;
            8: expected_y = -32'sd9;
            9: expected_y = -32'sd82;
            10: expected_y = -32'sd570;
            11: expected_y = -32'sd686;
            12: expected_y = 32'sd253;
            13: expected_y = -32'sd771;
            14: expected_y = -32'sd212;
            15: expected_y = -32'sd219;
            default: expected_y = '0;
          endcase
        end
        9: begin
          case (row)
            0: expected_y = 32'sd621;
            1: expected_y = 32'sd466;
            2: expected_y = 32'sd1171;
            3: expected_y = 32'sd913;
            4: expected_y = -32'sd412;
            5: expected_y = 32'sd72;
            6: expected_y = 32'sd553;
            7: expected_y = -32'sd404;
            8: expected_y = 32'sd97;
            9: expected_y = -32'sd549;
            10: expected_y = -32'sd290;
            11: expected_y = 32'sd110;
            12: expected_y = -32'sd240;
            13: expected_y = 32'sd115;
            14: expected_y = -32'sd408;
            15: expected_y = -32'sd570;
            default: expected_y = '0;
          endcase
        end
        10: begin
          case (row)
            0: expected_y = 32'sd211;
            1: expected_y = 32'sd881;
            2: expected_y = 32'sd515;
            3: expected_y = 32'sd103;
            4: expected_y = -32'sd283;
            5: expected_y = 32'sd446;
            6: expected_y = 32'sd442;
            7: expected_y = -32'sd252;
            8: expected_y = -32'sd410;
            9: expected_y = 32'sd354;
            10: expected_y = -32'sd210;
            11: expected_y = -32'sd420;
            12: expected_y = 32'sd1179;
            13: expected_y = -32'sd67;
            14: expected_y = 32'sd415;
            15: expected_y = -32'sd437;
            default: expected_y = '0;
          endcase
        end
        11: begin
          case (row)
            0: expected_y = -32'sd608;
            1: expected_y = -32'sd1231;
            2: expected_y = -32'sd76;
            3: expected_y = -32'sd475;
            4: expected_y = -32'sd375;
            5: expected_y = -32'sd12;
            6: expected_y = -32'sd105;
            7: expected_y = 32'sd506;
            8: expected_y = -32'sd222;
            9: expected_y = 32'sd1259;
            10: expected_y = 32'sd2;
            11: expected_y = 32'sd456;
            12: expected_y = 32'sd158;
            13: expected_y = -32'sd108;
            14: expected_y = -32'sd699;
            15: expected_y = 32'sd221;
            default: expected_y = '0;
          endcase
        end
        12: begin
          case (row)
            0: expected_y = 32'sd73;
            1: expected_y = -32'sd422;
            2: expected_y = 32'sd251;
            3: expected_y = -32'sd517;
            4: expected_y = -32'sd18;
            5: expected_y = -32'sd264;
            6: expected_y = -32'sd430;
            7: expected_y = -32'sd88;
            8: expected_y = 32'sd53;
            9: expected_y = -32'sd122;
            10: expected_y = 32'sd74;
            11: expected_y = -32'sd327;
            12: expected_y = -32'sd770;
            13: expected_y = 32'sd975;
            14: expected_y = -32'sd28;
            15: expected_y = -32'sd396;
            default: expected_y = '0;
          endcase
        end
        13: begin
          case (row)
            0: expected_y = -32'sd18;
            1: expected_y = -32'sd371;
            2: expected_y = -32'sd1171;
            3: expected_y = -32'sd72;
            4: expected_y = -32'sd831;
            5: expected_y = 32'sd156;
            6: expected_y = -32'sd698;
            7: expected_y = 32'sd354;
            8: expected_y = -32'sd211;
            9: expected_y = -32'sd609;
            10: expected_y = -32'sd226;
            11: expected_y = -32'sd808;
            12: expected_y = 32'sd684;
            13: expected_y = 32'sd359;
            14: expected_y = -32'sd357;
            15: expected_y = 32'sd157;
            default: expected_y = '0;
          endcase
        end
        14: begin
          case (row)
            0: expected_y = -32'sd324;
            1: expected_y = 32'sd531;
            2: expected_y = 32'sd240;
            3: expected_y = 32'sd0;
            4: expected_y = -32'sd65;
            5: expected_y = -32'sd464;
            6: expected_y = -32'sd499;
            7: expected_y = 32'sd469;
            8: expected_y = 32'sd1356;
            9: expected_y = 32'sd515;
            10: expected_y = 32'sd1013;
            11: expected_y = -32'sd74;
            12: expected_y = -32'sd593;
            13: expected_y = -32'sd572;
            14: expected_y = 32'sd14;
            15: expected_y = -32'sd568;
            default: expected_y = '0;
          endcase
        end
        15: begin
          case (row)
            0: expected_y = 32'sd163;
            1: expected_y = 32'sd781;
            2: expected_y = 32'sd544;
            3: expected_y = -32'sd454;
            4: expected_y = -32'sd27;
            5: expected_y = 32'sd412;
            6: expected_y = 32'sd407;
            7: expected_y = -32'sd255;
            8: expected_y = -32'sd7;
            9: expected_y = -32'sd211;
            10: expected_y = -32'sd417;
            11: expected_y = 32'sd46;
            12: expected_y = 32'sd759;
            13: expected_y = 32'sd331;
            14: expected_y = 32'sd218;
            15: expected_y = 32'sd194;
            default: expected_y = '0;
          endcase
        end
        16: begin
          case (row)
            0: expected_y = 32'sd125;
            1: expected_y = -32'sd60;
            2: expected_y = -32'sd1216;
            3: expected_y = -32'sd663;
            4: expected_y = 32'sd394;
            5: expected_y = 32'sd404;
            6: expected_y = 32'sd575;
            7: expected_y = -32'sd389;
            8: expected_y = -32'sd705;
            9: expected_y = 32'sd696;
            10: expected_y = 32'sd524;
            11: expected_y = -32'sd333;
            12: expected_y = 32'sd652;
            13: expected_y = 32'sd41;
            14: expected_y = 32'sd97;
            15: expected_y = 32'sd198;
            default: expected_y = '0;
          endcase
        end
        17: begin
          case (row)
            0: expected_y = 32'sd1000;
            1: expected_y = 32'sd169;
            2: expected_y = 32'sd377;
            3: expected_y = -32'sd756;
            4: expected_y = 32'sd354;
            5: expected_y = -32'sd759;
            6: expected_y = 32'sd467;
            7: expected_y = -32'sd405;
            8: expected_y = 32'sd17;
            9: expected_y = -32'sd466;
            10: expected_y = -32'sd818;
            11: expected_y = 32'sd744;
            12: expected_y = -32'sd435;
            13: expected_y = 32'sd69;
            14: expected_y = -32'sd244;
            15: expected_y = -32'sd367;
            default: expected_y = '0;
          endcase
        end
        18: begin
          case (row)
            0: expected_y = 32'sd482;
            1: expected_y = -32'sd400;
            2: expected_y = 32'sd614;
            3: expected_y = 32'sd599;
            4: expected_y = -32'sd220;
            5: expected_y = 32'sd376;
            6: expected_y = 32'sd534;
            7: expected_y = 32'sd114;
            8: expected_y = 32'sd1047;
            9: expected_y = 32'sd332;
            10: expected_y = -32'sd83;
            11: expected_y = 32'sd286;
            12: expected_y = -32'sd313;
            13: expected_y = 32'sd894;
            14: expected_y = -32'sd686;
            15: expected_y = 32'sd9;
            default: expected_y = '0;
          endcase
        end
        19: begin
          case (row)
            0: expected_y = -32'sd450;
            1: expected_y = -32'sd316;
            2: expected_y = -32'sd583;
            3: expected_y = 32'sd72;
            4: expected_y = 32'sd321;
            5: expected_y = 32'sd316;
            6: expected_y = -32'sd446;
            7: expected_y = 32'sd658;
            8: expected_y = -32'sd42;
            9: expected_y = 32'sd166;
            10: expected_y = 32'sd31;
            11: expected_y = -32'sd357;
            12: expected_y = 32'sd671;
            13: expected_y = -32'sd499;
            14: expected_y = -32'sd49;
            15: expected_y = 32'sd162;
            default: expected_y = '0;
          endcase
        end
        20: begin
          case (row)
            0: expected_y = -32'sd297;
            1: expected_y = -32'sd149;
            2: expected_y = -32'sd14;
            3: expected_y = 32'sd898;
            4: expected_y = -32'sd235;
            5: expected_y = 32'sd736;
            6: expected_y = -32'sd26;
            7: expected_y = -32'sd261;
            8: expected_y = -32'sd501;
            9: expected_y = -32'sd348;
            10: expected_y = -32'sd587;
            11: expected_y = 32'sd360;
            12: expected_y = 32'sd217;
            13: expected_y = -32'sd92;
            14: expected_y = 32'sd97;
            15: expected_y = 32'sd383;
            default: expected_y = '0;
          endcase
        end
        21: begin
          case (row)
            0: expected_y = -32'sd733;
            1: expected_y = -32'sd1345;
            2: expected_y = -32'sd594;
            3: expected_y = 32'sd35;
            4: expected_y = -32'sd139;
            5: expected_y = 32'sd483;
            6: expected_y = -32'sd122;
            7: expected_y = 32'sd656;
            8: expected_y = -32'sd167;
            9: expected_y = 32'sd452;
            10: expected_y = -32'sd611;
            11: expected_y = 32'sd182;
            12: expected_y = 32'sd207;
            13: expected_y = -32'sd82;
            14: expected_y = 32'sd163;
            15: expected_y = 32'sd724;
            default: expected_y = '0;
          endcase
        end
        22: begin
          case (row)
            0: expected_y = -32'sd335;
            1: expected_y = -32'sd382;
            2: expected_y = -32'sd119;
            3: expected_y = 32'sd22;
            4: expected_y = 32'sd352;
            5: expected_y = 32'sd116;
            6: expected_y = 32'sd455;
            7: expected_y = 32'sd87;
            8: expected_y = 32'sd785;
            9: expected_y = 32'sd504;
            10: expected_y = -32'sd418;
            11: expected_y = -32'sd145;
            12: expected_y = 32'sd189;
            13: expected_y = -32'sd74;
            14: expected_y = -32'sd188;
            15: expected_y = 32'sd472;
            default: expected_y = '0;
          endcase
        end
        23: begin
          case (row)
            0: expected_y = 32'sd270;
            1: expected_y = -32'sd288;
            2: expected_y = 32'sd329;
            3: expected_y = 32'sd486;
            4: expected_y = 32'sd217;
            5: expected_y = 32'sd779;
            6: expected_y = -32'sd368;
            7: expected_y = 32'sd777;
            8: expected_y = 32'sd237;
            9: expected_y = 32'sd195;
            10: expected_y = 32'sd348;
            11: expected_y = 32'sd309;
            12: expected_y = -32'sd334;
            13: expected_y = 32'sd659;
            14: expected_y = -32'sd461;
            15: expected_y = 32'sd515;
            default: expected_y = '0;
          endcase
        end
        24: begin
          case (row)
            0: expected_y = -32'sd199;
            1: expected_y = -32'sd515;
            2: expected_y = -32'sd300;
            3: expected_y = 32'sd404;
            4: expected_y = -32'sd715;
            5: expected_y = -32'sd245;
            6: expected_y = -32'sd10;
            7: expected_y = 32'sd48;
            8: expected_y = -32'sd365;
            9: expected_y = 32'sd226;
            10: expected_y = -32'sd376;
            11: expected_y = -32'sd624;
            12: expected_y = 32'sd343;
            13: expected_y = -32'sd492;
            14: expected_y = 32'sd271;
            15: expected_y = 32'sd343;
            default: expected_y = '0;
          endcase
        end
        25: begin
          case (row)
            0: expected_y = 32'sd341;
            1: expected_y = -32'sd229;
            2: expected_y = -32'sd76;
            3: expected_y = -32'sd268;
            4: expected_y = 32'sd304;
            5: expected_y = -32'sd20;
            6: expected_y = -32'sd148;
            7: expected_y = -32'sd163;
            8: expected_y = 32'sd273;
            9: expected_y = -32'sd89;
            10: expected_y = -32'sd318;
            11: expected_y = -32'sd369;
            12: expected_y = -32'sd195;
            13: expected_y = -32'sd8;
            14: expected_y = -32'sd481;
            15: expected_y = -32'sd243;
            default: expected_y = '0;
          endcase
        end
        26: begin
          case (row)
            0: expected_y = -32'sd48;
            1: expected_y = 32'sd304;
            2: expected_y = -32'sd83;
            3: expected_y = -32'sd298;
            4: expected_y = 32'sd23;
            5: expected_y = -32'sd534;
            6: expected_y = 32'sd144;
            7: expected_y = -32'sd51;
            8: expected_y = -32'sd30;
            9: expected_y = 32'sd364;
            10: expected_y = 32'sd89;
            11: expected_y = -32'sd315;
            12: expected_y = -32'sd150;
            13: expected_y = 32'sd466;
            14: expected_y = -32'sd243;
            15: expected_y = 32'sd69;
            default: expected_y = '0;
          endcase
        end
        27: begin
          case (row)
            0: expected_y = -32'sd343;
            1: expected_y = 32'sd1115;
            2: expected_y = -32'sd57;
            3: expected_y = 32'sd253;
            4: expected_y = 32'sd65;
            5: expected_y = 32'sd57;
            6: expected_y = 32'sd160;
            7: expected_y = -32'sd545;
            8: expected_y = 32'sd206;
            9: expected_y = -32'sd373;
            10: expected_y = -32'sd72;
            11: expected_y = -32'sd578;
            12: expected_y = -32'sd456;
            13: expected_y = 32'sd785;
            14: expected_y = 32'sd327;
            15: expected_y = -32'sd147;
            default: expected_y = '0;
          endcase
        end
        28: begin
          case (row)
            0: expected_y = 32'sd457;
            1: expected_y = 32'sd261;
            2: expected_y = -32'sd569;
            3: expected_y = 32'sd447;
            4: expected_y = -32'sd729;
            5: expected_y = 32'sd181;
            6: expected_y = 32'sd386;
            7: expected_y = -32'sd192;
            8: expected_y = -32'sd696;
            9: expected_y = 32'sd55;
            10: expected_y = -32'sd5;
            11: expected_y = -32'sd843;
            12: expected_y = 32'sd61;
            13: expected_y = 32'sd24;
            14: expected_y = 32'sd149;
            15: expected_y = 32'sd247;
            default: expected_y = '0;
          endcase
        end
        29: begin
          case (row)
            0: expected_y = -32'sd960;
            1: expected_y = -32'sd522;
            2: expected_y = 32'sd92;
            3: expected_y = -32'sd241;
            4: expected_y = 32'sd466;
            5: expected_y = 32'sd77;
            6: expected_y = 32'sd86;
            7: expected_y = 32'sd381;
            8: expected_y = -32'sd199;
            9: expected_y = 32'sd1213;
            10: expected_y = 32'sd105;
            11: expected_y = 32'sd34;
            12: expected_y = 32'sd612;
            13: expected_y = -32'sd758;
            14: expected_y = -32'sd808;
            15: expected_y = 32'sd166;
            default: expected_y = '0;
          endcase
        end
        30: begin
          case (row)
            0: expected_y = 32'sd132;
            1: expected_y = 32'sd454;
            2: expected_y = 32'sd264;
            3: expected_y = 32'sd99;
            4: expected_y = 32'sd598;
            5: expected_y = 32'sd429;
            6: expected_y = 32'sd581;
            7: expected_y = -32'sd278;
            8: expected_y = -32'sd1157;
            9: expected_y = 32'sd609;
            10: expected_y = -32'sd348;
            11: expected_y = 32'sd266;
            12: expected_y = 32'sd1061;
            13: expected_y = -32'sd181;
            14: expected_y = -32'sd210;
            15: expected_y = -32'sd588;
            default: expected_y = '0;
          endcase
        end
        31: begin
          case (row)
            0: expected_y = -32'sd262;
            1: expected_y = 32'sd646;
            2: expected_y = 32'sd738;
            3: expected_y = -32'sd189;
            4: expected_y = -32'sd182;
            5: expected_y = -32'sd356;
            6: expected_y = 32'sd107;
            7: expected_y = -32'sd214;
            8: expected_y = -32'sd214;
            9: expected_y = 32'sd289;
            10: expected_y = 32'sd667;
            11: expected_y = 32'sd1;
            12: expected_y = -32'sd377;
            13: expected_y = 32'sd224;
            14: expected_y = 32'sd386;
            15: expected_y = -32'sd270;
            default: expected_y = '0;
          endcase
        end
        32: begin
          case (row)
            0: expected_y = 32'sd338;
            1: expected_y = 32'sd61;
            2: expected_y = 32'sd20;
            3: expected_y = -32'sd1221;
            4: expected_y = 32'sd287;
            5: expected_y = -32'sd1511;
            6: expected_y = -32'sd558;
            7: expected_y = 32'sd368;
            8: expected_y = 32'sd633;
            9: expected_y = -32'sd659;
            10: expected_y = -32'sd321;
            11: expected_y = 32'sd941;
            12: expected_y = -32'sd267;
            13: expected_y = 32'sd502;
            14: expected_y = 32'sd1278;
            15: expected_y = 32'sd497;
            default: expected_y = '0;
          endcase
        end
        33: begin
          case (row)
            0: expected_y = 32'sd197;
            1: expected_y = 32'sd604;
            2: expected_y = -32'sd89;
            3: expected_y = 32'sd281;
            4: expected_y = -32'sd146;
            5: expected_y = 32'sd304;
            6: expected_y = 32'sd300;
            7: expected_y = -32'sd120;
            8: expected_y = -32'sd724;
            9: expected_y = -32'sd472;
            10: expected_y = 32'sd72;
            11: expected_y = -32'sd38;
            12: expected_y = -32'sd419;
            13: expected_y = 32'sd552;
            14: expected_y = 32'sd732;
            15: expected_y = 32'sd98;
            default: expected_y = '0;
          endcase
        end
        34: begin
          case (row)
            0: expected_y = -32'sd407;
            1: expected_y = -32'sd530;
            2: expected_y = 32'sd72;
            3: expected_y = 32'sd211;
            4: expected_y = -32'sd1047;
            5: expected_y = -32'sd24;
            6: expected_y = 32'sd107;
            7: expected_y = 32'sd353;
            8: expected_y = 32'sd390;
            9: expected_y = 32'sd595;
            10: expected_y = 32'sd967;
            11: expected_y = -32'sd279;
            12: expected_y = -32'sd434;
            13: expected_y = 32'sd420;
            14: expected_y = 32'sd785;
            15: expected_y = 32'sd1152;
            default: expected_y = '0;
          endcase
        end
        35: begin
          case (row)
            0: expected_y = -32'sd635;
            1: expected_y = -32'sd339;
            2: expected_y = 32'sd271;
            3: expected_y = 32'sd420;
            4: expected_y = -32'sd1;
            5: expected_y = 32'sd443;
            6: expected_y = -32'sd155;
            7: expected_y = 32'sd273;
            8: expected_y = 32'sd142;
            9: expected_y = 32'sd42;
            10: expected_y = -32'sd236;
            11: expected_y = 32'sd554;
            12: expected_y = -32'sd57;
            13: expected_y = 32'sd132;
            14: expected_y = 32'sd78;
            15: expected_y = -32'sd248;
            default: expected_y = '0;
          endcase
        end
        36: begin
          case (row)
            0: expected_y = -32'sd797;
            1: expected_y = -32'sd98;
            2: expected_y = -32'sd233;
            3: expected_y = 32'sd326;
            4: expected_y = -32'sd380;
            5: expected_y = 32'sd357;
            6: expected_y = -32'sd496;
            7: expected_y = 32'sd439;
            8: expected_y = -32'sd181;
            9: expected_y = 32'sd33;
            10: expected_y = 32'sd690;
            11: expected_y = 32'sd395;
            12: expected_y = -32'sd618;
            13: expected_y = -32'sd995;
            14: expected_y = 32'sd232;
            15: expected_y = -32'sd137;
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
    set_x(17, -68);
    set_x(18, 0);
    set_x(19, 0);
    set_x(20, 0);
    set_x(21, -46);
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
    set_x(33, -83);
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
    set_x(61, 62);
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
    set_x(0, 61);
    set_x(1, -122);
    set_x(2, -89);
    set_x(3, -116);
    set_x(4, 95);
    set_x(5, 5);
    set_x(6, 48);
    set_x(7, -113);
    set_x(8, 24);
    set_x(9, -29);
    set_x(10, -82);
    set_x(11, -60);
    set_x(12, 49);
    set_x(13, -122);
    set_x(14, -60);
    set_x(15, -101);
    set_x(16, -12);
    set_x(17, 1);
    set_x(18, 55);
    set_x(19, -40);
    set_x(20, -83);
    set_x(21, -101);
    set_x(22, -72);
    set_x(23, 73);
    set_x(24, -13);
    set_x(25, -75);
    set_x(26, -68);
    set_x(27, 94);
    set_x(28, -49);
    set_x(29, -27);
    set_x(30, -91);
    set_x(31, 25);
    set_x(32, -83);
    set_x(33, 113);
    set_x(34, 29);
    set_x(35, -124);
    set_x(36, -11);
    set_x(37, -10);
    set_x(38, 68);
    set_x(39, -63);
    set_x(40, -63);
    set_x(41, -70);
    set_x(42, -45);
    set_x(43, -77);
    set_x(44, -71);
    set_x(45, 117);
    set_x(46, -99);
    set_x(47, -48);
    set_x(48, 24);
    set_x(49, 94);
    set_x(50, 104);
    set_x(51, 120);
    set_x(52, 114);
    set_x(53, -14);
    set_x(54, -89);
    set_x(55, -28);
    set_x(56, -6);
    set_x(57, -20);
    set_x(58, 59);
    set_x(59, -122);
    set_x(60, -30);
    set_x(61, 75);
    set_x(62, 48);
    set_x(63, 121);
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
    set_x(0, -27);
    set_x(1, -1);
    set_x(2, -66);
    set_x(3, 112);
    set_x(4, 9);
    set_x(5, 31);
    set_x(6, 85);
    set_x(7, 46);
    set_x(8, -64);
    set_x(9, 15);
    set_x(10, -27);
    set_x(11, 75);
    set_x(12, 0);
    set_x(13, -37);
    set_x(14, 3);
    set_x(15, -91);
    set_x(16, -36);
    set_x(17, -26);
    set_x(18, -6);
    set_x(19, 23);
    set_x(20, -91);
    set_x(21, 38);
    set_x(22, -28);
    set_x(23, -66);
    set_x(24, -57);
    set_x(25, -43);
    set_x(26, -97);
    set_x(27, 78);
    set_x(28, -100);
    set_x(29, -112);
    set_x(30, -69);
    set_x(31, -40);
    set_x(32, -25);
    set_x(33, -114);
    set_x(34, -58);
    set_x(35, 112);
    set_x(36, 126);
    set_x(37, -103);
    set_x(38, 97);
    set_x(39, -3);
    set_x(40, 104);
    set_x(41, 121);
    set_x(42, 97);
    set_x(43, 38);
    set_x(44, 82);
    set_x(45, 10);
    set_x(46, 31);
    set_x(47, 1);
    set_x(48, -110);
    set_x(49, 98);
    set_x(50, -47);
    set_x(51, -33);
    set_x(52, 84);
    set_x(53, 75);
    set_x(54, 31);
    set_x(55, 116);
    set_x(56, 66);
    set_x(57, 113);
    set_x(58, 28);
    set_x(59, -68);
    set_x(60, 61);
    set_x(61, 90);
    set_x(62, -25);
    set_x(63, -51);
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
    set_x(0, -128);
    set_x(1, -96);
    set_x(2, 15);
    set_x(3, -2);
    set_x(4, 29);
    set_x(5, 112);
    set_x(6, 22);
    set_x(7, -86);
    set_x(8, -61);
    set_x(9, 46);
    set_x(10, -33);
    set_x(11, 127);
    set_x(12, 20);
    set_x(13, -81);
    set_x(14, 112);
    set_x(15, -62);
    set_x(16, -14);
    set_x(17, -71);
    set_x(18, -94);
    set_x(19, -123);
    set_x(20, -45);
    set_x(21, 80);
    set_x(22, -33);
    set_x(23, -18);
    set_x(24, 48);
    set_x(25, -95);
    set_x(26, 56);
    set_x(27, 98);
    set_x(28, -33);
    set_x(29, 11);
    set_x(30, -97);
    set_x(31, -74);
    set_x(32, 112);
    set_x(33, -93);
    set_x(34, 91);
    set_x(35, -115);
    set_x(36, 5);
    set_x(37, 95);
    set_x(38, -29);
    set_x(39, 103);
    set_x(40, -118);
    set_x(41, -46);
    set_x(42, 113);
    set_x(43, -6);
    set_x(44, -59);
    set_x(45, -122);
    set_x(46, -116);
    set_x(47, -17);
    set_x(48, 49);
    set_x(49, -34);
    set_x(50, -12);
    set_x(51, -106);
    set_x(52, -29);
    set_x(53, -60);
    set_x(54, 109);
    set_x(55, -16);
    set_x(56, -127);
    set_x(57, -59);
    set_x(58, -120);
    set_x(59, 22);
    set_x(60, 13);
    set_x(61, 114);
    set_x(62, 109);
    set_x(63, 69);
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
    set_x(0, 93);
    set_x(1, 35);
    set_x(2, 69);
    set_x(3, -64);
    set_x(4, -69);
    set_x(5, 0);
    set_x(6, -97);
    set_x(7, -103);
    set_x(8, 38);
    set_x(9, 82);
    set_x(10, -112);
    set_x(11, 36);
    set_x(12, 114);
    set_x(13, 113);
    set_x(14, 34);
    set_x(15, -78);
    set_x(16, -80);
    set_x(17, -128);
    set_x(18, -16);
    set_x(19, -18);
    set_x(20, -27);
    set_x(21, -14);
    set_x(22, 93);
    set_x(23, 78);
    set_x(24, 54);
    set_x(25, -28);
    set_x(26, -18);
    set_x(27, 40);
    set_x(28, 19);
    set_x(29, -98);
    set_x(30, 69);
    set_x(31, -32);
    set_x(32, 38);
    set_x(33, 35);
    set_x(34, -108);
    set_x(35, -45);
    set_x(36, -18);
    set_x(37, 107);
    set_x(38, -43);
    set_x(39, -33);
    set_x(40, -37);
    set_x(41, -78);
    set_x(42, 65);
    set_x(43, -106);
    set_x(44, -108);
    set_x(45, -98);
    set_x(46, -31);
    set_x(47, -67);
    set_x(48, -44);
    set_x(49, 106);
    set_x(50, 55);
    set_x(51, -85);
    set_x(52, 62);
    set_x(53, -82);
    set_x(54, -116);
    set_x(55, 106);
    set_x(56, -3);
    set_x(57, -52);
    set_x(58, 38);
    set_x(59, 37);
    set_x(60, -102);
    set_x(61, 106);
    set_x(62, -36);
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
    set_x(0, 44);
    set_x(1, -103);
    set_x(2, -26);
    set_x(3, -78);
    set_x(4, -89);
    set_x(5, 35);
    set_x(6, 67);
    set_x(7, 0);
    set_x(8, 82);
    set_x(9, -76);
    set_x(10, 38);
    set_x(11, 97);
    set_x(12, -50);
    set_x(13, -111);
    set_x(14, -28);
    set_x(15, 110);
    set_x(16, 78);
    set_x(17, 49);
    set_x(18, -5);
    set_x(19, -107);
    set_x(20, 108);
    set_x(21, -106);
    set_x(22, 40);
    set_x(23, 25);
    set_x(24, 33);
    set_x(25, -23);
    set_x(26, -123);
    set_x(27, 38);
    set_x(28, 14);
    set_x(29, -68);
    set_x(30, 26);
    set_x(31, -15);
    set_x(32, 48);
    set_x(33, 72);
    set_x(34, 17);
    set_x(35, -102);
    set_x(36, 70);
    set_x(37, -123);
    set_x(38, -109);
    set_x(39, 111);
    set_x(40, -9);
    set_x(41, 36);
    set_x(42, -126);
    set_x(43, -109);
    set_x(44, 65);
    set_x(45, -83);
    set_x(46, 123);
    set_x(47, 107);
    set_x(48, 36);
    set_x(49, 24);
    set_x(50, 104);
    set_x(51, 39);
    set_x(52, -21);
    set_x(53, -10);
    set_x(54, -4);
    set_x(55, -76);
    set_x(56, 70);
    set_x(57, 11);
    set_x(58, -84);
    set_x(59, -83);
    set_x(60, 85);
    set_x(61, 81);
    set_x(62, -4);
    set_x(63, 111);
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
    set_x(0, 89);
    set_x(1, 19);
    set_x(2, 83);
    set_x(3, 91);
    set_x(4, 10);
    set_x(5, -63);
    set_x(6, -39);
    set_x(7, 72);
    set_x(8, -90);
    set_x(9, -10);
    set_x(10, 47);
    set_x(11, -127);
    set_x(12, -86);
    set_x(13, -85);
    set_x(14, 21);
    set_x(15, 126);
    set_x(16, 16);
    set_x(17, -44);
    set_x(18, 56);
    set_x(19, -79);
    set_x(20, 104);
    set_x(21, 16);
    set_x(22, -53);
    set_x(23, -108);
    set_x(24, -125);
    set_x(25, -123);
    set_x(26, -7);
    set_x(27, -49);
    set_x(28, -106);
    set_x(29, -116);
    set_x(30, 105);
    set_x(31, -64);
    set_x(32, 67);
    set_x(33, 47);
    set_x(34, 47);
    set_x(35, -58);
    set_x(36, -72);
    set_x(37, -68);
    set_x(38, 104);
    set_x(39, -69);
    set_x(40, 55);
    set_x(41, -57);
    set_x(42, -24);
    set_x(43, 25);
    set_x(44, -70);
    set_x(45, -104);
    set_x(46, -86);
    set_x(47, -107);
    set_x(48, 54);
    set_x(49, 100);
    set_x(50, 3);
    set_x(51, 35);
    set_x(52, -56);
    set_x(53, 126);
    set_x(54, -66);
    set_x(55, -31);
    set_x(56, -117);
    set_x(57, -18);
    set_x(58, -20);
    set_x(59, 83);
    set_x(60, 63);
    set_x(61, 11);
    set_x(62, -121);
    set_x(63, -16);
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
    set_x(0, -99);
    set_x(1, -82);
    set_x(2, 19);
    set_x(3, 65);
    set_x(4, 66);
    set_x(5, -26);
    set_x(6, -87);
    set_x(7, -17);
    set_x(8, -123);
    set_x(9, -72);
    set_x(10, -80);
    set_x(11, 34);
    set_x(12, -72);
    set_x(13, 53);
    set_x(14, -91);
    set_x(15, -58);
    set_x(16, 43);
    set_x(17, -107);
    set_x(18, -102);
    set_x(19, 59);
    set_x(20, 71);
    set_x(21, 93);
    set_x(22, 73);
    set_x(23, -128);
    set_x(24, 33);
    set_x(25, 11);
    set_x(26, -89);
    set_x(27, -117);
    set_x(28, 19);
    set_x(29, 85);
    set_x(30, -40);
    set_x(31, 22);
    set_x(32, -42);
    set_x(33, 109);
    set_x(34, 91);
    set_x(35, 23);
    set_x(36, -77);
    set_x(37, -4);
    set_x(38, -68);
    set_x(39, -72);
    set_x(40, -69);
    set_x(41, -110);
    set_x(42, -58);
    set_x(43, 116);
    set_x(44, -51);
    set_x(45, 47);
    set_x(46, -90);
    set_x(47, -41);
    set_x(48, -86);
    set_x(49, 6);
    set_x(50, 80);
    set_x(51, -48);
    set_x(52, 59);
    set_x(53, -56);
    set_x(54, 62);
    set_x(55, 10);
    set_x(56, -120);
    set_x(57, -10);
    set_x(58, -96);
    set_x(59, 86);
    set_x(60, -45);
    set_x(61, 109);
    set_x(62, 106);
    set_x(63, 76);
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
    set_x(0, 3);
    set_x(1, 126);
    set_x(2, 17);
    set_x(3, -74);
    set_x(4, 40);
    set_x(5, -48);
    set_x(6, -6);
    set_x(7, 100);
    set_x(8, 8);
    set_x(9, -78);
    set_x(10, 127);
    set_x(11, -73);
    set_x(12, 20);
    set_x(13, 77);
    set_x(14, 97);
    set_x(15, -30);
    set_x(16, -16);
    set_x(17, -63);
    set_x(18, -73);
    set_x(19, 17);
    set_x(20, 108);
    set_x(21, 79);
    set_x(22, -36);
    set_x(23, 62);
    set_x(24, 98);
    set_x(25, 85);
    set_x(26, -51);
    set_x(27, 53);
    set_x(28, -33);
    set_x(29, 36);
    set_x(30, -113);
    set_x(31, 118);
    set_x(32, -10);
    set_x(33, 115);
    set_x(34, 46);
    set_x(35, -38);
    set_x(36, 116);
    set_x(37, -11);
    set_x(38, -58);
    set_x(39, -58);
    set_x(40, 70);
    set_x(41, -99);
    set_x(42, 7);
    set_x(43, 32);
    set_x(44, -23);
    set_x(45, -54);
    set_x(46, 112);
    set_x(47, -4);
    set_x(48, -25);
    set_x(49, -7);
    set_x(50, 46);
    set_x(51, 81);
    set_x(52, -47);
    set_x(53, 5);
    set_x(54, -44);
    set_x(55, 30);
    set_x(56, 13);
    set_x(57, -30);
    set_x(58, 94);
    set_x(59, 64);
    set_x(60, -11);
    set_x(61, 3);
    set_x(62, -46);
    set_x(63, -69);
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
    set_x(1, 20);
    set_x(2, 26);
    set_x(3, -58);
    set_x(4, -20);
    set_x(5, -111);
    set_x(6, 73);
    set_x(7, -59);
    set_x(8, 26);
    set_x(9, 16);
    set_x(10, 111);
    set_x(11, -45);
    set_x(12, -53);
    set_x(13, 121);
    set_x(14, -67);
    set_x(15, -73);
    set_x(16, 91);
    set_x(17, -116);
    set_x(18, 24);
    set_x(19, 3);
    set_x(20, 101);
    set_x(21, -112);
    set_x(22, -23);
    set_x(23, 120);
    set_x(24, -62);
    set_x(25, 23);
    set_x(26, 66);
    set_x(27, 72);
    set_x(28, -54);
    set_x(29, -26);
    set_x(30, -28);
    set_x(31, -40);
    set_x(32, 17);
    set_x(33, 52);
    set_x(34, -65);
    set_x(35, 37);
    set_x(36, 101);
    set_x(37, -39);
    set_x(38, 106);
    set_x(39, 51);
    set_x(40, 74);
    set_x(41, -115);
    set_x(42, -2);
    set_x(43, 35);
    set_x(44, 46);
    set_x(45, 105);
    set_x(46, 66);
    set_x(47, -128);
    set_x(48, -40);
    set_x(49, 64);
    set_x(50, -92);
    set_x(51, -104);
    set_x(52, -101);
    set_x(53, -4);
    set_x(54, -25);
    set_x(55, 32);
    set_x(56, 26);
    set_x(57, 109);
    set_x(58, -53);
    set_x(59, 4);
    set_x(60, 15);
    set_x(61, 45);
    set_x(62, 114);
    set_x(63, -88);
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
    set_x(0, -77);
    set_x(1, 116);
    set_x(2, 84);
    set_x(3, -13);
    set_x(4, 10);
    set_x(5, -111);
    set_x(6, 16);
    set_x(7, -69);
    set_x(8, -65);
    set_x(9, 62);
    set_x(10, 18);
    set_x(11, 75);
    set_x(12, 44);
    set_x(13, -81);
    set_x(14, 110);
    set_x(15, -108);
    set_x(16, 126);
    set_x(17, -109);
    set_x(18, -63);
    set_x(19, 63);
    set_x(20, 15);
    set_x(21, -39);
    set_x(22, -42);
    set_x(23, -82);
    set_x(24, 85);
    set_x(25, -108);
    set_x(26, -128);
    set_x(27, 121);
    set_x(28, 85);
    set_x(29, -108);
    set_x(30, -10);
    set_x(31, 51);
    set_x(32, 40);
    set_x(33, -38);
    set_x(34, -80);
    set_x(35, -123);
    set_x(36, -115);
    set_x(37, 56);
    set_x(38, -45);
    set_x(39, -27);
    set_x(40, -10);
    set_x(41, 51);
    set_x(42, -127);
    set_x(43, 53);
    set_x(44, -64);
    set_x(45, 63);
    set_x(46, -70);
    set_x(47, 80);
    set_x(48, -49);
    set_x(49, 35);
    set_x(50, 99);
    set_x(51, 121);
    set_x(52, 58);
    set_x(53, 57);
    set_x(54, 95);
    set_x(55, 60);
    set_x(56, 11);
    set_x(57, -27);
    set_x(58, -36);
    set_x(59, 13);
    set_x(60, -47);
    set_x(61, -101);
    set_x(62, -30);
    set_x(63, 67);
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
    set_x(0, 106);
    set_x(1, -123);
    set_x(2, 38);
    set_x(3, 45);
    set_x(4, 112);
    set_x(5, -68);
    set_x(6, -16);
    set_x(7, -34);
    set_x(8, 106);
    set_x(9, 90);
    set_x(10, -126);
    set_x(11, -85);
    set_x(12, 78);
    set_x(13, -110);
    set_x(14, -14);
    set_x(15, 97);
    set_x(16, 46);
    set_x(17, -9);
    set_x(18, -14);
    set_x(19, -21);
    set_x(20, -12);
    set_x(21, 4);
    set_x(22, 42);
    set_x(23, -82);
    set_x(24, 16);
    set_x(25, 76);
    set_x(26, 108);
    set_x(27, 25);
    set_x(28, -32);
    set_x(29, 108);
    set_x(30, 82);
    set_x(31, -63);
    set_x(32, 122);
    set_x(33, 124);
    set_x(34, 90);
    set_x(35, -102);
    set_x(36, -48);
    set_x(37, -120);
    set_x(38, 42);
    set_x(39, -60);
    set_x(40, 92);
    set_x(41, -125);
    set_x(42, -8);
    set_x(43, -96);
    set_x(44, -79);
    set_x(45, 56);
    set_x(46, -7);
    set_x(47, -2);
    set_x(48, -62);
    set_x(49, -103);
    set_x(50, -52);
    set_x(51, 51);
    set_x(52, -87);
    set_x(53, -24);
    set_x(54, 87);
    set_x(55, -69);
    set_x(56, -118);
    set_x(57, -119);
    set_x(58, -100);
    set_x(59, -103);
    set_x(60, 35);
    set_x(61, -118);
    set_x(62, 52);
    set_x(63, -36);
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
    set_x(0, -14);
    set_x(1, -105);
    set_x(2, 108);
    set_x(3, 74);
    set_x(4, -4);
    set_x(5, -104);
    set_x(6, 122);
    set_x(7, -31);
    set_x(8, 2);
    set_x(9, 104);
    set_x(10, 60);
    set_x(11, 67);
    set_x(12, -77);
    set_x(13, 16);
    set_x(14, -72);
    set_x(15, -51);
    set_x(16, 38);
    set_x(17, 54);
    set_x(18, 103);
    set_x(19, -110);
    set_x(20, -73);
    set_x(21, 124);
    set_x(22, 15);
    set_x(23, 127);
    set_x(24, -97);
    set_x(25, -68);
    set_x(26, 125);
    set_x(27, 94);
    set_x(28, -40);
    set_x(29, 42);
    set_x(30, -6);
    set_x(31, 47);
    set_x(32, -127);
    set_x(33, 118);
    set_x(34, 30);
    set_x(35, 18);
    set_x(36, 27);
    set_x(37, 35);
    set_x(38, 26);
    set_x(39, 84);
    set_x(40, -118);
    set_x(41, 117);
    set_x(42, 60);
    set_x(43, -11);
    set_x(44, 82);
    set_x(45, -101);
    set_x(46, 0);
    set_x(47, 53);
    set_x(48, -76);
    set_x(49, 17);
    set_x(50, 17);
    set_x(51, -127);
    set_x(52, -54);
    set_x(53, -4);
    set_x(54, 58);
    set_x(55, -20);
    set_x(56, 58);
    set_x(57, 50);
    set_x(58, -123);
    set_x(59, -66);
    set_x(60, -1);
    set_x(61, -84);
    set_x(62, 17);
    set_x(63, -100);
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
    set_x(0, -71);
    set_x(1, -101);
    set_x(2, 127);
    set_x(3, 119);
    set_x(4, 110);
    set_x(5, 120);
    set_x(6, -69);
    set_x(7, 19);
    set_x(8, -74);
    set_x(9, -16);
    set_x(10, 73);
    set_x(11, 108);
    set_x(12, -3);
    set_x(13, -16);
    set_x(14, -75);
    set_x(15, -35);
    set_x(16, -1);
    set_x(17, -51);
    set_x(18, 87);
    set_x(19, 102);
    set_x(20, -9);
    set_x(21, -62);
    set_x(22, -30);
    set_x(23, 110);
    set_x(24, -58);
    set_x(25, 53);
    set_x(26, 0);
    set_x(27, 56);
    set_x(28, 46);
    set_x(29, -60);
    set_x(30, 46);
    set_x(31, -114);
    set_x(32, 74);
    set_x(33, 87);
    set_x(34, -111);
    set_x(35, -89);
    set_x(36, 114);
    set_x(37, -25);
    set_x(38, -90);
    set_x(39, -29);
    set_x(40, -88);
    set_x(41, 56);
    set_x(42, -94);
    set_x(43, -112);
    set_x(44, 52);
    set_x(45, -125);
    set_x(46, 122);
    set_x(47, -19);
    set_x(48, 46);
    set_x(49, -117);
    set_x(50, -74);
    set_x(51, 80);
    set_x(52, -103);
    set_x(53, -95);
    set_x(54, -24);
    set_x(55, -64);
    set_x(56, 25);
    set_x(57, 21);
    set_x(58, -128);
    set_x(59, 42);
    set_x(60, -4);
    set_x(61, -105);
    set_x(62, 83);
    set_x(63, 78);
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
    set_x(0, -50);
    set_x(1, 41);
    set_x(2, -99);
    set_x(3, -19);
    set_x(4, -34);
    set_x(5, 14);
    set_x(6, -13);
    set_x(7, -32);
    set_x(8, 7);
    set_x(9, -114);
    set_x(10, -51);
    set_x(11, -65);
    set_x(12, -95);
    set_x(13, -122);
    set_x(14, 47);
    set_x(15, 56);
    set_x(16, -76);
    set_x(17, -52);
    set_x(18, -72);
    set_x(19, 2);
    set_x(20, 107);
    set_x(21, -4);
    set_x(22, 105);
    set_x(23, -122);
    set_x(24, -123);
    set_x(25, 26);
    set_x(26, -18);
    set_x(27, -124);
    set_x(28, 18);
    set_x(29, -32);
    set_x(30, -102);
    set_x(31, 22);
    set_x(32, -120);
    set_x(33, 75);
    set_x(34, 31);
    set_x(35, 118);
    set_x(36, 66);
    set_x(37, -19);
    set_x(38, -95);
    set_x(39, -15);
    set_x(40, 25);
    set_x(41, 56);
    set_x(42, -102);
    set_x(43, -93);
    set_x(44, 15);
    set_x(45, -25);
    set_x(46, 116);
    set_x(47, 109);
    set_x(48, 13);
    set_x(49, 110);
    set_x(50, 88);
    set_x(51, 117);
    set_x(52, 11);
    set_x(53, 107);
    set_x(54, -18);
    set_x(55, 116);
    set_x(56, -97);
    set_x(57, 126);
    set_x(58, -12);
    set_x(59, -57);
    set_x(60, 61);
    set_x(61, -25);
    set_x(62, -42);
    set_x(63, 95);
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
    set_x(0, 52);
    set_x(1, -34);
    set_x(2, -76);
    set_x(3, -83);
    set_x(4, 69);
    set_x(5, -28);
    set_x(6, 97);
    set_x(7, -39);
    set_x(8, -93);
    set_x(9, 35);
    set_x(10, -95);
    set_x(11, 32);
    set_x(12, -104);
    set_x(13, -60);
    set_x(14, -42);
    set_x(15, -110);
    set_x(16, 62);
    set_x(17, 35);
    set_x(18, -121);
    set_x(19, -120);
    set_x(20, -3);
    set_x(21, 88);
    set_x(22, -67);
    set_x(23, 123);
    set_x(24, 31);
    set_x(25, 102);
    set_x(26, 61);
    set_x(27, 83);
    set_x(28, 33);
    set_x(29, 74);
    set_x(30, -53);
    set_x(31, 109);
    set_x(32, -61);
    set_x(33, -42);
    set_x(34, 101);
    set_x(35, 9);
    set_x(36, -81);
    set_x(37, 50);
    set_x(38, 59);
    set_x(39, -9);
    set_x(40, 78);
    set_x(41, 63);
    set_x(42, 67);
    set_x(43, -95);
    set_x(44, 58);
    set_x(45, 85);
    set_x(46, -3);
    set_x(47, 43);
    set_x(48, 9);
    set_x(49, 40);
    set_x(50, 102);
    set_x(51, -18);
    set_x(52, 95);
    set_x(53, -126);
    set_x(54, 33);
    set_x(55, 35);
    set_x(56, -57);
    set_x(57, -28);
    set_x(58, -117);
    set_x(59, 23);
    set_x(60, -46);
    set_x(61, 74);
    set_x(62, -53);
    set_x(63, -95);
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
    set_x(0, -105);
    set_x(1, -51);
    set_x(2, -62);
    set_x(3, -40);
    set_x(4, 49);
    set_x(5, 97);
    set_x(6, -22);
    set_x(7, 63);
    set_x(8, 50);
    set_x(9, -30);
    set_x(10, 1);
    set_x(11, 83);
    set_x(12, -112);
    set_x(13, -42);
    set_x(14, -83);
    set_x(15, 7);
    set_x(16, 62);
    set_x(17, -12);
    set_x(18, 34);
    set_x(19, -109);
    set_x(20, 67);
    set_x(21, -59);
    set_x(22, 117);
    set_x(23, -12);
    set_x(24, 21);
    set_x(25, 95);
    set_x(26, 32);
    set_x(27, -40);
    set_x(28, -15);
    set_x(29, -68);
    set_x(30, 127);
    set_x(31, -112);
    set_x(32, 33);
    set_x(33, 31);
    set_x(34, -76);
    set_x(35, 61);
    set_x(36, -107);
    set_x(37, -87);
    set_x(38, 51);
    set_x(39, 73);
    set_x(40, -62);
    set_x(41, -75);
    set_x(42, 59);
    set_x(43, -100);
    set_x(44, -59);
    set_x(45, 6);
    set_x(46, -41);
    set_x(47, 53);
    set_x(48, -65);
    set_x(49, 99);
    set_x(50, 94);
    set_x(51, -10);
    set_x(52, -22);
    set_x(53, -43);
    set_x(54, -81);
    set_x(55, 76);
    set_x(56, -103);
    set_x(57, 119);
    set_x(58, 101);
    set_x(59, 30);
    set_x(60, 83);
    set_x(61, 14);
    set_x(62, 6);
    set_x(63, -3);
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
    set_x(0, -34);
    set_x(1, 51);
    set_x(2, -127);
    set_x(3, -67);
    set_x(4, 52);
    set_x(5, 31);
    set_x(6, 35);
    set_x(7, -33);
    set_x(8, -86);
    set_x(9, 81);
    set_x(10, -48);
    set_x(11, -20);
    set_x(12, -76);
    set_x(13, 24);
    set_x(14, -121);
    set_x(15, 4);
    set_x(16, 62);
    set_x(17, 90);
    set_x(18, 55);
    set_x(19, -70);
    set_x(20, 77);
    set_x(21, 116);
    set_x(22, -40);
    set_x(23, 12);
    set_x(24, -75);
    set_x(25, 3);
    set_x(26, 61);
    set_x(27, -36);
    set_x(28, 38);
    set_x(29, 41);
    set_x(30, -16);
    set_x(31, -15);
    set_x(32, -90);
    set_x(33, 41);
    set_x(34, -24);
    set_x(35, 30);
    set_x(36, -26);
    set_x(37, 83);
    set_x(38, 105);
    set_x(39, 42);
    set_x(40, -53);
    set_x(41, -58);
    set_x(42, 87);
    set_x(43, 65);
    set_x(44, -121);
    set_x(45, 105);
    set_x(46, 90);
    set_x(47, 70);
    set_x(48, -51);
    set_x(49, 114);
    set_x(50, 53);
    set_x(51, -75);
    set_x(52, 66);
    set_x(53, -14);
    set_x(54, 12);
    set_x(55, 47);
    set_x(56, -32);
    set_x(57, -8);
    set_x(58, -46);
    set_x(59, -87);
    set_x(60, -55);
    set_x(61, 26);
    set_x(62, 122);
    set_x(63, 59);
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
    set_x(0, 55);
    set_x(1, -76);
    set_x(2, 18);
    set_x(3, 45);
    set_x(4, 65);
    set_x(5, -107);
    set_x(6, 124);
    set_x(7, -72);
    set_x(8, -54);
    set_x(9, 70);
    set_x(10, -114);
    set_x(11, -102);
    set_x(12, 78);
    set_x(13, -117);
    set_x(14, -61);
    set_x(15, -73);
    set_x(16, 66);
    set_x(17, 109);
    set_x(18, -18);
    set_x(19, -124);
    set_x(20, 63);
    set_x(21, -14);
    set_x(22, -4);
    set_x(23, 46);
    set_x(24, -103);
    set_x(25, 98);
    set_x(26, 73);
    set_x(27, 62);
    set_x(28, -30);
    set_x(29, 32);
    set_x(30, -57);
    set_x(31, -80);
    set_x(32, -47);
    set_x(33, -4);
    set_x(34, 82);
    set_x(35, -12);
    set_x(36, -31);
    set_x(37, -3);
    set_x(38, 11);
    set_x(39, 125);
    set_x(40, -69);
    set_x(41, 11);
    set_x(42, 49);
    set_x(43, 24);
    set_x(44, -94);
    set_x(45, -19);
    set_x(46, 14);
    set_x(47, 122);
    set_x(48, -43);
    set_x(49, -128);
    set_x(50, 86);
    set_x(51, -114);
    set_x(52, -97);
    set_x(53, 122);
    set_x(54, -19);
    set_x(55, 113);
    set_x(56, -32);
    set_x(57, 77);
    set_x(58, 34);
    set_x(59, 12);
    set_x(60, -79);
    set_x(61, -77);
    set_x(62, 25);
    set_x(63, -40);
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
    set_x(0, 4);
    set_x(1, -57);
    set_x(2, -8);
    set_x(3, 54);
    set_x(4, -27);
    set_x(5, -125);
    set_x(6, -44);
    set_x(7, -23);
    set_x(8, -30);
    set_x(9, 108);
    set_x(10, 96);
    set_x(11, 42);
    set_x(12, -93);
    set_x(13, -69);
    set_x(14, 114);
    set_x(15, -100);
    set_x(16, 60);
    set_x(17, 105);
    set_x(18, 46);
    set_x(19, -53);
    set_x(20, 119);
    set_x(21, -87);
    set_x(22, -112);
    set_x(23, 110);
    set_x(24, 24);
    set_x(25, 116);
    set_x(26, -108);
    set_x(27, -1);
    set_x(28, -52);
    set_x(29, 111);
    set_x(30, 85);
    set_x(31, 32);
    set_x(32, -19);
    set_x(33, -95);
    set_x(34, 50);
    set_x(35, -104);
    set_x(36, 77);
    set_x(37, -78);
    set_x(38, -4);
    set_x(39, 44);
    set_x(40, -116);
    set_x(41, -110);
    set_x(42, 119);
    set_x(43, -115);
    set_x(44, -107);
    set_x(45, -11);
    set_x(46, 83);
    set_x(47, 48);
    set_x(48, 104);
    set_x(49, -6);
    set_x(50, 21);
    set_x(51, -70);
    set_x(52, 105);
    set_x(53, -59);
    set_x(54, -24);
    set_x(55, 110);
    set_x(56, 61);
    set_x(57, 56);
    set_x(58, -72);
    set_x(59, -86);
    set_x(60, -19);
    set_x(61, -93);
    set_x(62, -94);
    set_x(63, 44);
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
    set_x(0, -7);
    set_x(1, -122);
    set_x(2, 126);
    set_x(3, 90);
    set_x(4, -121);
    set_x(5, 112);
    set_x(6, -88);
    set_x(7, -114);
    set_x(8, -123);
    set_x(9, -114);
    set_x(10, -108);
    set_x(11, -122);
    set_x(12, 89);
    set_x(13, -83);
    set_x(14, -85);
    set_x(15, 67);
    set_x(16, -71);
    set_x(17, -57);
    set_x(18, -18);
    set_x(19, -120);
    set_x(20, 57);
    set_x(21, 90);
    set_x(22, -58);
    set_x(23, 76);
    set_x(24, -36);
    set_x(25, 77);
    set_x(26, -111);
    set_x(27, -69);
    set_x(28, -90);
    set_x(29, -125);
    set_x(30, -77);
    set_x(31, -19);
    set_x(32, 65);
    set_x(33, 63);
    set_x(34, 100);
    set_x(35, -62);
    set_x(36, 51);
    set_x(37, -95);
    set_x(38, -101);
    set_x(39, -5);
    set_x(40, 81);
    set_x(41, 7);
    set_x(42, 101);
    set_x(43, 87);
    set_x(44, -28);
    set_x(45, 14);
    set_x(46, -100);
    set_x(47, 12);
    set_x(48, -14);
    set_x(49, 78);
    set_x(50, -49);
    set_x(51, -75);
    set_x(52, 90);
    set_x(53, 8);
    set_x(54, -128);
    set_x(55, 24);
    set_x(56, -57);
    set_x(57, -14);
    set_x(58, -34);
    set_x(59, 28);
    set_x(60, -105);
    set_x(61, 56);
    set_x(62, -32);
    set_x(63, -78);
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
    set_x(0, -117);
    set_x(1, -51);
    set_x(2, 109);
    set_x(3, -1);
    set_x(4, -3);
    set_x(5, 42);
    set_x(6, 96);
    set_x(7, 50);
    set_x(8, -62);
    set_x(9, 55);
    set_x(10, -17);
    set_x(11, 21);
    set_x(12, -115);
    set_x(13, -85);
    set_x(14, -21);
    set_x(15, -5);
    set_x(16, -39);
    set_x(17, -106);
    set_x(18, 28);
    set_x(19, 97);
    set_x(20, -93);
    set_x(21, 38);
    set_x(22, 27);
    set_x(23, 30);
    set_x(24, 34);
    set_x(25, 42);
    set_x(26, 36);
    set_x(27, -62);
    set_x(28, -59);
    set_x(29, 22);
    set_x(30, -123);
    set_x(31, 64);
    set_x(32, 36);
    set_x(33, 72);
    set_x(34, 40);
    set_x(35, -28);
    set_x(36, -10);
    set_x(37, 78);
    set_x(38, -33);
    set_x(39, 69);
    set_x(40, -66);
    set_x(41, 27);
    set_x(42, 118);
    set_x(43, -120);
    set_x(44, -43);
    set_x(45, 70);
    set_x(46, 108);
    set_x(47, -126);
    set_x(48, -102);
    set_x(49, -119);
    set_x(50, -45);
    set_x(51, -5);
    set_x(52, -100);
    set_x(53, -9);
    set_x(54, 9);
    set_x(55, -107);
    set_x(56, 68);
    set_x(57, 12);
    set_x(58, -108);
    set_x(59, 78);
    set_x(60, 30);
    set_x(61, 81);
    set_x(62, 102);
    set_x(63, 82);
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
    set_x(0, 40);
    set_x(1, -9);
    set_x(2, 53);
    set_x(3, 24);
    set_x(4, 100);
    set_x(5, -63);
    set_x(6, -55);
    set_x(7, -24);
    set_x(8, 93);
    set_x(9, -69);
    set_x(10, 35);
    set_x(11, -31);
    set_x(12, -70);
    set_x(13, -57);
    set_x(14, -73);
    set_x(15, -121);
    set_x(16, 95);
    set_x(17, 26);
    set_x(18, 79);
    set_x(19, -106);
    set_x(20, 66);
    set_x(21, -29);
    set_x(22, 77);
    set_x(23, 95);
    set_x(24, -117);
    set_x(25, -77);
    set_x(26, -61);
    set_x(27, -119);
    set_x(28, 45);
    set_x(29, -9);
    set_x(30, -9);
    set_x(31, -57);
    set_x(32, 56);
    set_x(33, -6);
    set_x(34, -105);
    set_x(35, -18);
    set_x(36, -66);
    set_x(37, -63);
    set_x(38, -120);
    set_x(39, 8);
    set_x(40, 4);
    set_x(41, 115);
    set_x(42, 101);
    set_x(43, 2);
    set_x(44, 55);
    set_x(45, 61);
    set_x(46, -42);
    set_x(47, -10);
    set_x(48, -100);
    set_x(49, 54);
    set_x(50, 119);
    set_x(51, -65);
    set_x(52, -90);
    set_x(53, 89);
    set_x(54, -64);
    set_x(55, -30);
    set_x(56, -116);
    set_x(57, -20);
    set_x(58, 44);
    set_x(59, -37);
    set_x(60, 86);
    set_x(61, -79);
    set_x(62, 33);
    set_x(63, 93);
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
    set_x(0, 61);
    set_x(1, -70);
    set_x(2, 103);
    set_x(3, -60);
    set_x(4, 83);
    set_x(5, 70);
    set_x(6, -42);
    set_x(7, 83);
    set_x(8, 39);
    set_x(9, -19);
    set_x(10, 74);
    set_x(11, -97);
    set_x(12, 12);
    set_x(13, -74);
    set_x(14, 108);
    set_x(15, 68);
    set_x(16, -72);
    set_x(17, -115);
    set_x(18, -31);
    set_x(19, -43);
    set_x(20, -96);
    set_x(21, 17);
    set_x(22, 88);
    set_x(23, -12);
    set_x(24, 63);
    set_x(25, -59);
    set_x(26, -47);
    set_x(27, 120);
    set_x(28, 120);
    set_x(29, -43);
    set_x(30, 15);
    set_x(31, 22);
    set_x(32, -7);
    set_x(33, 95);
    set_x(34, -126);
    set_x(35, 116);
    set_x(36, 65);
    set_x(37, -36);
    set_x(38, -74);
    set_x(39, 41);
    set_x(40, 108);
    set_x(41, 86);
    set_x(42, -87);
    set_x(43, -23);
    set_x(44, 4);
    set_x(45, 85);
    set_x(46, -6);
    set_x(47, -77);
    set_x(48, 34);
    set_x(49, -113);
    set_x(50, -115);
    set_x(51, -88);
    set_x(52, 61);
    set_x(53, 48);
    set_x(54, 78);
    set_x(55, -64);
    set_x(56, 123);
    set_x(57, 80);
    set_x(58, 70);
    set_x(59, -46);
    set_x(60, 41);
    set_x(61, -67);
    set_x(62, -69);
    set_x(63, 47);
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
    set_x(0, 34);
    set_x(1, -78);
    set_x(2, 46);
    set_x(3, -34);
    set_x(4, 101);
    set_x(5, 51);
    set_x(6, -13);
    set_x(7, -52);
    set_x(8, 50);
    set_x(9, 14);
    set_x(10, -15);
    set_x(11, -104);
    set_x(12, 35);
    set_x(13, 6);
    set_x(14, -50);
    set_x(15, 112);
    set_x(16, -23);
    set_x(17, -62);
    set_x(18, 58);
    set_x(19, -112);
    set_x(20, 53);
    set_x(21, -67);
    set_x(22, -61);
    set_x(23, 73);
    set_x(24, -50);
    set_x(25, -8);
    set_x(26, 21);
    set_x(27, 59);
    set_x(28, -83);
    set_x(29, -114);
    set_x(30, -18);
    set_x(31, 10);
    set_x(32, 88);
    set_x(33, 67);
    set_x(34, -45);
    set_x(35, 11);
    set_x(36, -74);
    set_x(37, -38);
    set_x(38, 105);
    set_x(39, 47);
    set_x(40, -42);
    set_x(41, 27);
    set_x(42, 95);
    set_x(43, 50);
    set_x(44, -13);
    set_x(45, -47);
    set_x(46, -122);
    set_x(47, -78);
    set_x(48, 32);
    set_x(49, -20);
    set_x(50, 69);
    set_x(51, 22);
    set_x(52, -44);
    set_x(53, 95);
    set_x(54, -120);
    set_x(55, -117);
    set_x(56, 10);
    set_x(57, -44);
    set_x(58, -40);
    set_x(59, -3);
    set_x(60, 122);
    set_x(61, 39);
    set_x(62, 66);
    set_x(63, -53);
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
    set_x(0, 114);
    set_x(1, -89);
    set_x(2, 104);
    set_x(3, -36);
    set_x(4, 79);
    set_x(5, -49);
    set_x(6, -75);
    set_x(7, -86);
    set_x(8, 76);
    set_x(9, -17);
    set_x(10, -114);
    set_x(11, 50);
    set_x(12, -36);
    set_x(13, -91);
    set_x(14, -122);
    set_x(15, -13);
    set_x(16, 110);
    set_x(17, 36);
    set_x(18, -20);
    set_x(19, 21);
    set_x(20, -108);
    set_x(21, 28);
    set_x(22, -14);
    set_x(23, 34);
    set_x(24, -120);
    set_x(25, -81);
    set_x(26, 17);
    set_x(27, -85);
    set_x(28, 45);
    set_x(29, -13);
    set_x(30, -93);
    set_x(31, 119);
    set_x(32, -55);
    set_x(33, -31);
    set_x(34, 44);
    set_x(35, -99);
    set_x(36, 12);
    set_x(37, 100);
    set_x(38, -111);
    set_x(39, -18);
    set_x(40, -74);
    set_x(41, -96);
    set_x(42, 106);
    set_x(43, 51);
    set_x(44, 70);
    set_x(45, 102);
    set_x(46, -20);
    set_x(47, 124);
    set_x(48, 80);
    set_x(49, 84);
    set_x(50, 101);
    set_x(51, 2);
    set_x(52, -95);
    set_x(53, -77);
    set_x(54, 85);
    set_x(55, 73);
    set_x(56, -58);
    set_x(57, 3);
    set_x(58, -82);
    set_x(59, 17);
    set_x(60, -110);
    set_x(61, -20);
    set_x(62, 14);
    set_x(63, 47);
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
    set_x(0, 60);
    set_x(1, 98);
    set_x(2, -102);
    set_x(3, -117);
    set_x(4, 20);
    set_x(5, 45);
    set_x(6, 55);
    set_x(7, 54);
    set_x(8, 64);
    set_x(9, -46);
    set_x(10, 26);
    set_x(11, 121);
    set_x(12, -84);
    set_x(13, 80);
    set_x(14, 113);
    set_x(15, -109);
    set_x(16, 45);
    set_x(17, 126);
    set_x(18, -44);
    set_x(19, -107);
    set_x(20, -66);
    set_x(21, 5);
    set_x(22, -128);
    set_x(23, 34);
    set_x(24, -93);
    set_x(25, -124);
    set_x(26, 40);
    set_x(27, -107);
    set_x(28, -30);
    set_x(29, 64);
    set_x(30, -24);
    set_x(31, -118);
    set_x(32, -62);
    set_x(33, -45);
    set_x(34, -119);
    set_x(35, -3);
    set_x(36, 19);
    set_x(37, -87);
    set_x(38, 10);
    set_x(39, -71);
    set_x(40, 84);
    set_x(41, -109);
    set_x(42, 33);
    set_x(43, -23);
    set_x(44, -31);
    set_x(45, -103);
    set_x(46, 21);
    set_x(47, 124);
    set_x(48, -12);
    set_x(49, 99);
    set_x(50, 127);
    set_x(51, 110);
    set_x(52, -110);
    set_x(53, 78);
    set_x(54, 114);
    set_x(55, 36);
    set_x(56, -19);
    set_x(57, -73);
    set_x(58, 90);
    set_x(59, -11);
    set_x(60, -88);
    set_x(61, 70);
    set_x(62, 74);
    set_x(63, -74);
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
    set_x(0, 106);
    set_x(1, -52);
    set_x(2, 1);
    set_x(3, 87);
    set_x(4, 118);
    set_x(5, -48);
    set_x(6, 10);
    set_x(7, -92);
    set_x(8, 96);
    set_x(9, -22);
    set_x(10, -6);
    set_x(11, 107);
    set_x(12, 13);
    set_x(13, -69);
    set_x(14, 75);
    set_x(15, -6);
    set_x(16, -94);
    set_x(17, -73);
    set_x(18, 9);
    set_x(19, -64);
    set_x(20, -81);
    set_x(21, 51);
    set_x(22, 40);
    set_x(23, -45);
    set_x(24, 62);
    set_x(25, -53);
    set_x(26, -127);
    set_x(27, 90);
    set_x(28, 94);
    set_x(29, 63);
    set_x(30, 13);
    set_x(31, 28);
    set_x(32, 86);
    set_x(33, 121);
    set_x(34, 1);
    set_x(35, -78);
    set_x(36, -81);
    set_x(37, 5);
    set_x(38, -112);
    set_x(39, 89);
    set_x(40, 80);
    set_x(41, -114);
    set_x(42, 31);
    set_x(43, 120);
    set_x(44, 38);
    set_x(45, 127);
    set_x(46, 84);
    set_x(47, 97);
    set_x(48, -110);
    set_x(49, 8);
    set_x(50, -3);
    set_x(51, 97);
    set_x(52, 13);
    set_x(53, 31);
    set_x(54, -97);
    set_x(55, -20);
    set_x(56, 103);
    set_x(57, 24);
    set_x(58, -48);
    set_x(59, -35);
    set_x(60, 122);
    set_x(61, -76);
    set_x(62, -97);
    set_x(63, 61);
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
    set_x(0, 44);
    set_x(1, 61);
    set_x(2, -2);
    set_x(3, 50);
    set_x(4, -102);
    set_x(5, -86);
    set_x(6, -15);
    set_x(7, 79);
    set_x(8, 59);
    set_x(9, -7);
    set_x(10, -93);
    set_x(11, -46);
    set_x(12, 106);
    set_x(13, -124);
    set_x(14, -58);
    set_x(15, -86);
    set_x(16, 14);
    set_x(17, 98);
    set_x(18, 111);
    set_x(19, 124);
    set_x(20, -89);
    set_x(21, -31);
    set_x(22, 119);
    set_x(23, 69);
    set_x(24, 78);
    set_x(25, 77);
    set_x(26, 113);
    set_x(27, 48);
    set_x(28, 114);
    set_x(29, -103);
    set_x(30, 24);
    set_x(31, 96);
    set_x(32, 96);
    set_x(33, -62);
    set_x(34, -19);
    set_x(35, 34);
    set_x(36, -53);
    set_x(37, 85);
    set_x(38, 113);
    set_x(39, -101);
    set_x(40, -2);
    set_x(41, -60);
    set_x(42, -86);
    set_x(43, 100);
    set_x(44, -52);
    set_x(45, -105);
    set_x(46, -8);
    set_x(47, -50);
    set_x(48, -87);
    set_x(49, -87);
    set_x(50, 95);
    set_x(51, 71);
    set_x(52, -103);
    set_x(53, -59);
    set_x(54, 12);
    set_x(55, -71);
    set_x(56, -44);
    set_x(57, -21);
    set_x(58, -120);
    set_x(59, -109);
    set_x(60, -51);
    set_x(61, 38);
    set_x(62, 108);
    set_x(63, -82);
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
    set_x(1, -68);
    set_x(2, -75);
    set_x(3, 122);
    set_x(4, 46);
    set_x(5, 64);
    set_x(6, 84);
    set_x(7, -20);
    set_x(8, -68);
    set_x(9, -15);
    set_x(10, -32);
    set_x(11, -100);
    set_x(12, 113);
    set_x(13, -99);
    set_x(14, 43);
    set_x(15, 77);
    set_x(16, -54);
    set_x(17, 49);
    set_x(18, 53);
    set_x(19, -112);
    set_x(20, -86);
    set_x(21, -55);
    set_x(22, 77);
    set_x(23, -59);
    set_x(24, 67);
    set_x(25, 124);
    set_x(26, -43);
    set_x(27, -37);
    set_x(28, -119);
    set_x(29, 31);
    set_x(30, 9);
    set_x(31, 43);
    set_x(32, -18);
    set_x(33, 81);
    set_x(34, -65);
    set_x(35, -25);
    set_x(36, -32);
    set_x(37, -113);
    set_x(38, 92);
    set_x(39, 24);
    set_x(40, 65);
    set_x(41, 64);
    set_x(42, 56);
    set_x(43, 126);
    set_x(44, 125);
    set_x(45, 50);
    set_x(46, 10);
    set_x(47, 121);
    set_x(48, 78);
    set_x(49, -3);
    set_x(50, 54);
    set_x(51, -56);
    set_x(52, -89);
    set_x(53, 10);
    set_x(54, -95);
    set_x(55, -38);
    set_x(56, -113);
    set_x(57, -3);
    set_x(58, 15);
    set_x(59, -66);
    set_x(60, 127);
    set_x(61, 92);
    set_x(62, 69);
    set_x(63, -41);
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
    set_x(0, 36);
    set_x(1, -94);
    set_x(2, 36);
    set_x(3, -25);
    set_x(4, 47);
    set_x(5, -89);
    set_x(6, -73);
    set_x(7, -110);
    set_x(8, 110);
    set_x(9, 111);
    set_x(10, 112);
    set_x(11, -119);
    set_x(12, -111);
    set_x(13, 8);
    set_x(14, -4);
    set_x(15, 25);
    set_x(16, -13);
    set_x(17, -99);
    set_x(18, 77);
    set_x(19, -40);
    set_x(20, 103);
    set_x(21, 20);
    set_x(22, 60);
    set_x(23, -122);
    set_x(24, 74);
    set_x(25, -36);
    set_x(26, -70);
    set_x(27, -90);
    set_x(28, 72);
    set_x(29, -90);
    set_x(30, -25);
    set_x(31, 30);
    set_x(32, 95);
    set_x(33, 20);
    set_x(34, 110);
    set_x(35, 42);
    set_x(36, -128);
    set_x(37, 113);
    set_x(38, 85);
    set_x(39, 9);
    set_x(40, -85);
    set_x(41, 23);
    set_x(42, 35);
    set_x(43, 114);
    set_x(44, -125);
    set_x(45, -39);
    set_x(46, -72);
    set_x(47, 106);
    set_x(48, -91);
    set_x(49, 23);
    set_x(50, 93);
    set_x(51, -96);
    set_x(52, 80);
    set_x(53, -124);
    set_x(54, 5);
    set_x(55, 98);
    set_x(56, -81);
    set_x(57, -72);
    set_x(58, 29);
    set_x(59, -21);
    set_x(60, 103);
    set_x(61, -112);
    set_x(62, -16);
    set_x(63, -114);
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
    set_x(0, 4);
    set_x(1, 35);
    set_x(2, -41);
    set_x(3, -83);
    set_x(4, 4);
    set_x(5, 74);
    set_x(6, -122);
    set_x(7, 68);
    set_x(8, 62);
    set_x(9, -57);
    set_x(10, 108);
    set_x(11, 109);
    set_x(12, -114);
    set_x(13, -85);
    set_x(14, -13);
    set_x(15, -58);
    set_x(16, 33);
    set_x(17, -79);
    set_x(18, -86);
    set_x(19, 20);
    set_x(20, 21);
    set_x(21, 99);
    set_x(22, -101);
    set_x(23, -41);
    set_x(24, 1);
    set_x(25, -103);
    set_x(26, -86);
    set_x(27, 29);
    set_x(28, 123);
    set_x(29, 90);
    set_x(30, -110);
    set_x(31, -14);
    set_x(32, -8);
    set_x(33, 54);
    set_x(34, -17);
    set_x(35, 122);
    set_x(36, -15);
    set_x(37, 52);
    set_x(38, -9);
    set_x(39, 29);
    set_x(40, -117);
    set_x(41, -101);
    set_x(42, -102);
    set_x(43, -102);
    set_x(44, -24);
    set_x(45, 16);
    set_x(46, 13);
    set_x(47, -8);
    set_x(48, 9);
    set_x(49, -60);
    set_x(50, -62);
    set_x(51, 76);
    set_x(52, -9);
    set_x(53, -94);
    set_x(54, 65);
    set_x(55, 112);
    set_x(56, 56);
    set_x(57, 112);
    set_x(58, 20);
    set_x(59, -6);
    set_x(60, 8);
    set_x(61, 70);
    set_x(62, 108);
    set_x(63, 20);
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
    set_x(0, -128);
    set_x(1, -47);
    set_x(2, 17);
    set_x(3, -124);
    set_x(4, -38);
    set_x(5, -7);
    set_x(6, 19);
    set_x(7, 36);
    set_x(8, 26);
    set_x(9, 3);
    set_x(10, 113);
    set_x(11, 84);
    set_x(12, 60);
    set_x(13, 19);
    set_x(14, 85);
    set_x(15, -17);
    set_x(16, 19);
    set_x(17, -64);
    set_x(18, 118);
    set_x(19, -86);
    set_x(20, -76);
    set_x(21, -70);
    set_x(22, -114);
    set_x(23, 109);
    set_x(24, 110);
    set_x(25, -17);
    set_x(26, -53);
    set_x(27, -114);
    set_x(28, 75);
    set_x(29, -11);
    set_x(30, -61);
    set_x(31, -93);
    set_x(32, -41);
    set_x(33, -35);
    set_x(34, 92);
    set_x(35, -109);
    set_x(36, 110);
    set_x(37, -16);
    set_x(38, -69);
    set_x(39, 37);
    set_x(40, -81);
    set_x(41, 29);
    set_x(42, -3);
    set_x(43, -62);
    set_x(44, 43);
    set_x(45, 97);
    set_x(46, 15);
    set_x(47, 124);
    set_x(48, -18);
    set_x(49, 93);
    set_x(50, -79);
    set_x(51, -57);
    set_x(52, 10);
    set_x(53, -110);
    set_x(54, 1);
    set_x(55, 51);
    set_x(56, -73);
    set_x(57, 16);
    set_x(58, 74);
    set_x(59, 24);
    set_x(60, -102);
    set_x(61, 83);
    set_x(62, -35);
    set_x(63, 108);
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
