`timescale 1ns/1ps
module tb_ft_c07_l20_k_t16_hab47a540;
  localparam int XW = 8;
  localparam int ACCW = 32;
  localparam int N = 64;
  localparam int M = 16;
  logic signed [N*XW-1:0] i_x_flat;
  logic signed [M*ACCW-1:0] y_direct;
  logic signed [M*ACCW-1:0] y_pair;
  logic signed [M*ACCW-1:0] y_cse;

  ft_c07_l20_k_t16_hab47a540_direct u_direct (
      .i_x_flat(i_x_flat),
      .o_y_flat(y_direct)
  );
  ft_c07_l20_k_t16_hab47a540_copyneg u_pair (
      .i_x_flat(i_x_flat),
      .o_y_flat(y_pair)
  );
  ft_c07_l20_k_t16_hab47a540_signed_cse u_cse (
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
            1: expected_y = 32'sd30;
            2: expected_y = 32'sd0;
            3: expected_y = -32'sd124;
            4: expected_y = 32'sd0;
            5: expected_y = -32'sd14;
            6: expected_y = 32'sd87;
            7: expected_y = 32'sd124;
            8: expected_y = 32'sd87;
            9: expected_y = 32'sd87;
            10: expected_y = 32'sd87;
            11: expected_y = 32'sd0;
            12: expected_y = -32'sd211;
            13: expected_y = -32'sd204;
            14: expected_y = 32'sd87;
            15: expected_y = 32'sd73;
            default: expected_y = '0;
          endcase
        end
        5: begin
          case (row)
            0: expected_y = -32'sd154;
            1: expected_y = 32'sd260;
            2: expected_y = -32'sd48;
            3: expected_y = -32'sd208;
            4: expected_y = -32'sd305;
            5: expected_y = 32'sd49;
            6: expected_y = -32'sd88;
            7: expected_y = -32'sd78;
            8: expected_y = 32'sd39;
            9: expected_y = 32'sd72;
            10: expected_y = -32'sd117;
            11: expected_y = -32'sd178;
            12: expected_y = 32'sd1;
            13: expected_y = -32'sd58;
            14: expected_y = -32'sd47;
            15: expected_y = -32'sd364;
            default: expected_y = '0;
          endcase
        end
        6: begin
          case (row)
            0: expected_y = 32'sd390;
            1: expected_y = 32'sd286;
            2: expected_y = -32'sd68;
            3: expected_y = 32'sd281;
            4: expected_y = -32'sd103;
            5: expected_y = 32'sd419;
            6: expected_y = -32'sd44;
            7: expected_y = 32'sd125;
            8: expected_y = 32'sd554;
            9: expected_y = 32'sd28;
            10: expected_y = -32'sd163;
            11: expected_y = 32'sd259;
            12: expected_y = 32'sd118;
            13: expected_y = -32'sd29;
            14: expected_y = -32'sd469;
            15: expected_y = 32'sd666;
            default: expected_y = '0;
          endcase
        end
        7: begin
          case (row)
            0: expected_y = -32'sd683;
            1: expected_y = -32'sd125;
            2: expected_y = -32'sd450;
            3: expected_y = -32'sd305;
            4: expected_y = 32'sd115;
            5: expected_y = 32'sd55;
            6: expected_y = 32'sd157;
            7: expected_y = 32'sd107;
            8: expected_y = 32'sd22;
            9: expected_y = -32'sd79;
            10: expected_y = -32'sd2;
            11: expected_y = 32'sd308;
            12: expected_y = -32'sd558;
            13: expected_y = 32'sd49;
            14: expected_y = 32'sd473;
            15: expected_y = -32'sd205;
            default: expected_y = '0;
          endcase
        end
        8: begin
          case (row)
            0: expected_y = -32'sd162;
            1: expected_y = 32'sd589;
            2: expected_y = -32'sd6;
            3: expected_y = 32'sd45;
            4: expected_y = 32'sd7;
            5: expected_y = -32'sd82;
            6: expected_y = -32'sd217;
            7: expected_y = -32'sd39;
            8: expected_y = 32'sd455;
            9: expected_y = -32'sd37;
            10: expected_y = 32'sd224;
            11: expected_y = -32'sd229;
            12: expected_y = 32'sd343;
            13: expected_y = 32'sd194;
            14: expected_y = -32'sd691;
            15: expected_y = -32'sd376;
            default: expected_y = '0;
          endcase
        end
        9: begin
          case (row)
            0: expected_y = 32'sd172;
            1: expected_y = -32'sd53;
            2: expected_y = -32'sd33;
            3: expected_y = -32'sd90;
            4: expected_y = -32'sd213;
            5: expected_y = 32'sd314;
            6: expected_y = 32'sd192;
            7: expected_y = 32'sd106;
            8: expected_y = 32'sd45;
            9: expected_y = -32'sd152;
            10: expected_y = 32'sd178;
            11: expected_y = -32'sd153;
            12: expected_y = 32'sd260;
            13: expected_y = 32'sd281;
            14: expected_y = -32'sd340;
            15: expected_y = 32'sd110;
            default: expected_y = '0;
          endcase
        end
        10: begin
          case (row)
            0: expected_y = -32'sd88;
            1: expected_y = -32'sd106;
            2: expected_y = -32'sd123;
            3: expected_y = -32'sd486;
            4: expected_y = 32'sd58;
            5: expected_y = 32'sd418;
            6: expected_y = -32'sd132;
            7: expected_y = 32'sd184;
            8: expected_y = 32'sd226;
            9: expected_y = 32'sd40;
            10: expected_y = 32'sd191;
            11: expected_y = -32'sd142;
            12: expected_y = 32'sd57;
            13: expected_y = 32'sd53;
            14: expected_y = 32'sd280;
            15: expected_y = -32'sd186;
            default: expected_y = '0;
          endcase
        end
        11: begin
          case (row)
            0: expected_y = 32'sd12;
            1: expected_y = -32'sd369;
            2: expected_y = -32'sd72;
            3: expected_y = 32'sd41;
            4: expected_y = -32'sd390;
            5: expected_y = 32'sd491;
            6: expected_y = -32'sd356;
            7: expected_y = -32'sd42;
            8: expected_y = -32'sd125;
            9: expected_y = 32'sd382;
            10: expected_y = 32'sd411;
            11: expected_y = 32'sd31;
            12: expected_y = 32'sd211;
            13: expected_y = 32'sd136;
            14: expected_y = 32'sd305;
            15: expected_y = 32'sd107;
            default: expected_y = '0;
          endcase
        end
        12: begin
          case (row)
            0: expected_y = 32'sd36;
            1: expected_y = -32'sd213;
            2: expected_y = 32'sd203;
            3: expected_y = 32'sd194;
            4: expected_y = -32'sd456;
            5: expected_y = -32'sd134;
            6: expected_y = 32'sd154;
            7: expected_y = -32'sd280;
            8: expected_y = 32'sd261;
            9: expected_y = 32'sd239;
            10: expected_y = -32'sd177;
            11: expected_y = 32'sd72;
            12: expected_y = -32'sd68;
            13: expected_y = 32'sd156;
            14: expected_y = 32'sd99;
            15: expected_y = 32'sd138;
            default: expected_y = '0;
          endcase
        end
        13: begin
          case (row)
            0: expected_y = 32'sd181;
            1: expected_y = -32'sd46;
            2: expected_y = 32'sd15;
            3: expected_y = -32'sd12;
            4: expected_y = -32'sd43;
            5: expected_y = -32'sd71;
            6: expected_y = 32'sd300;
            7: expected_y = -32'sd388;
            8: expected_y = 32'sd13;
            9: expected_y = -32'sd59;
            10: expected_y = 32'sd421;
            11: expected_y = -32'sd181;
            12: expected_y = -32'sd42;
            13: expected_y = -32'sd100;
            14: expected_y = -32'sd364;
            15: expected_y = 32'sd449;
            default: expected_y = '0;
          endcase
        end
        14: begin
          case (row)
            0: expected_y = 32'sd27;
            1: expected_y = -32'sd233;
            2: expected_y = -32'sd106;
            3: expected_y = 32'sd194;
            4: expected_y = 32'sd218;
            5: expected_y = 32'sd257;
            6: expected_y = -32'sd75;
            7: expected_y = -32'sd236;
            8: expected_y = 32'sd350;
            9: expected_y = 32'sd557;
            10: expected_y = 32'sd34;
            11: expected_y = 32'sd311;
            12: expected_y = -32'sd52;
            13: expected_y = 32'sd187;
            14: expected_y = 32'sd795;
            15: expected_y = 32'sd428;
            default: expected_y = '0;
          endcase
        end
        15: begin
          case (row)
            0: expected_y = -32'sd13;
            1: expected_y = -32'sd75;
            2: expected_y = 32'sd143;
            3: expected_y = 32'sd138;
            4: expected_y = -32'sd220;
            5: expected_y = 32'sd60;
            6: expected_y = 32'sd316;
            7: expected_y = -32'sd519;
            8: expected_y = -32'sd68;
            9: expected_y = 32'sd240;
            10: expected_y = 32'sd78;
            11: expected_y = 32'sd423;
            12: expected_y = -32'sd118;
            13: expected_y = 32'sd37;
            14: expected_y = 32'sd71;
            15: expected_y = 32'sd889;
            default: expected_y = '0;
          endcase
        end
        16: begin
          case (row)
            0: expected_y = -32'sd95;
            1: expected_y = -32'sd89;
            2: expected_y = 32'sd30;
            3: expected_y = -32'sd380;
            4: expected_y = 32'sd435;
            5: expected_y = -32'sd232;
            6: expected_y = -32'sd51;
            7: expected_y = -32'sd37;
            8: expected_y = -32'sd209;
            9: expected_y = 32'sd138;
            10: expected_y = 32'sd303;
            11: expected_y = -32'sd138;
            12: expected_y = -32'sd267;
            13: expected_y = -32'sd92;
            14: expected_y = 32'sd344;
            15: expected_y = 32'sd506;
            default: expected_y = '0;
          endcase
        end
        17: begin
          case (row)
            0: expected_y = 32'sd263;
            1: expected_y = 32'sd110;
            2: expected_y = 32'sd58;
            3: expected_y = 32'sd177;
            4: expected_y = 32'sd221;
            5: expected_y = -32'sd377;
            6: expected_y = 32'sd366;
            7: expected_y = -32'sd371;
            8: expected_y = -32'sd568;
            9: expected_y = -32'sd131;
            10: expected_y = 32'sd20;
            11: expected_y = 32'sd231;
            12: expected_y = 32'sd12;
            13: expected_y = 32'sd287;
            14: expected_y = 32'sd786;
            15: expected_y = -32'sd185;
            default: expected_y = '0;
          endcase
        end
        18: begin
          case (row)
            0: expected_y = 32'sd98;
            1: expected_y = 32'sd64;
            2: expected_y = -32'sd48;
            3: expected_y = 32'sd38;
            4: expected_y = 32'sd365;
            5: expected_y = -32'sd59;
            6: expected_y = -32'sd87;
            7: expected_y = 32'sd508;
            8: expected_y = -32'sd575;
            9: expected_y = -32'sd316;
            10: expected_y = -32'sd332;
            11: expected_y = -32'sd218;
            12: expected_y = 32'sd146;
            13: expected_y = 32'sd287;
            14: expected_y = 32'sd363;
            15: expected_y = -32'sd417;
            default: expected_y = '0;
          endcase
        end
        19: begin
          case (row)
            0: expected_y = 32'sd175;
            1: expected_y = -32'sd96;
            2: expected_y = 32'sd298;
            3: expected_y = -32'sd343;
            4: expected_y = -32'sd207;
            5: expected_y = -32'sd182;
            6: expected_y = -32'sd287;
            7: expected_y = 32'sd101;
            8: expected_y = -32'sd180;
            9: expected_y = -32'sd357;
            10: expected_y = 32'sd419;
            11: expected_y = -32'sd519;
            12: expected_y = -32'sd149;
            13: expected_y = -32'sd43;
            14: expected_y = -32'sd176;
            15: expected_y = -32'sd311;
            default: expected_y = '0;
          endcase
        end
        20: begin
          case (row)
            0: expected_y = 32'sd23;
            1: expected_y = 32'sd174;
            2: expected_y = -32'sd81;
            3: expected_y = -32'sd395;
            4: expected_y = -32'sd372;
            5: expected_y = 32'sd149;
            6: expected_y = -32'sd281;
            7: expected_y = -32'sd80;
            8: expected_y = 32'sd47;
            9: expected_y = 32'sd326;
            10: expected_y = 32'sd345;
            11: expected_y = -32'sd89;
            12: expected_y = 32'sd149;
            13: expected_y = -32'sd498;
            14: expected_y = 32'sd549;
            15: expected_y = 32'sd235;
            default: expected_y = '0;
          endcase
        end
        21: begin
          case (row)
            0: expected_y = -32'sd170;
            1: expected_y = 32'sd363;
            2: expected_y = 32'sd43;
            3: expected_y = 32'sd206;
            4: expected_y = -32'sd451;
            5: expected_y = -32'sd218;
            6: expected_y = -32'sd113;
            7: expected_y = -32'sd306;
            8: expected_y = -32'sd234;
            9: expected_y = 32'sd116;
            10: expected_y = 32'sd362;
            11: expected_y = -32'sd139;
            12: expected_y = 32'sd671;
            13: expected_y = 32'sd11;
            14: expected_y = -32'sd82;
            15: expected_y = -32'sd158;
            default: expected_y = '0;
          endcase
        end
        22: begin
          case (row)
            0: expected_y = 32'sd304;
            1: expected_y = 32'sd99;
            2: expected_y = -32'sd105;
            3: expected_y = 32'sd13;
            4: expected_y = 32'sd353;
            5: expected_y = 32'sd89;
            6: expected_y = -32'sd315;
            7: expected_y = -32'sd229;
            8: expected_y = -32'sd11;
            9: expected_y = -32'sd433;
            10: expected_y = -32'sd127;
            11: expected_y = 32'sd53;
            12: expected_y = 32'sd373;
            13: expected_y = -32'sd582;
            14: expected_y = 32'sd446;
            15: expected_y = -32'sd194;
            default: expected_y = '0;
          endcase
        end
        23: begin
          case (row)
            0: expected_y = 32'sd482;
            1: expected_y = 32'sd299;
            2: expected_y = 32'sd229;
            3: expected_y = 32'sd74;
            4: expected_y = -32'sd309;
            5: expected_y = 32'sd112;
            6: expected_y = -32'sd15;
            7: expected_y = 32'sd53;
            8: expected_y = -32'sd77;
            9: expected_y = 32'sd136;
            10: expected_y = 32'sd7;
            11: expected_y = -32'sd523;
            12: expected_y = -32'sd249;
            13: expected_y = 32'sd100;
            14: expected_y = -32'sd390;
            15: expected_y = 32'sd251;
            default: expected_y = '0;
          endcase
        end
        24: begin
          case (row)
            0: expected_y = -32'sd27;
            1: expected_y = -32'sd190;
            2: expected_y = 32'sd74;
            3: expected_y = -32'sd89;
            4: expected_y = 32'sd84;
            5: expected_y = 32'sd25;
            6: expected_y = -32'sd395;
            7: expected_y = 32'sd158;
            8: expected_y = 32'sd177;
            9: expected_y = -32'sd6;
            10: expected_y = -32'sd81;
            11: expected_y = 32'sd231;
            12: expected_y = -32'sd83;
            13: expected_y = -32'sd765;
            14: expected_y = 32'sd637;
            15: expected_y = -32'sd140;
            default: expected_y = '0;
          endcase
        end
        25: begin
          case (row)
            0: expected_y = -32'sd321;
            1: expected_y = 32'sd257;
            2: expected_y = 32'sd22;
            3: expected_y = 32'sd86;
            4: expected_y = 32'sd221;
            5: expected_y = -32'sd369;
            6: expected_y = -32'sd110;
            7: expected_y = 32'sd322;
            8: expected_y = -32'sd237;
            9: expected_y = 32'sd162;
            10: expected_y = 32'sd114;
            11: expected_y = 32'sd29;
            12: expected_y = -32'sd60;
            13: expected_y = 32'sd31;
            14: expected_y = 32'sd575;
            15: expected_y = -32'sd40;
            default: expected_y = '0;
          endcase
        end
        26: begin
          case (row)
            0: expected_y = -32'sd368;
            1: expected_y = 32'sd138;
            2: expected_y = 32'sd216;
            3: expected_y = 32'sd267;
            4: expected_y = 32'sd54;
            5: expected_y = 32'sd151;
            6: expected_y = -32'sd87;
            7: expected_y = -32'sd94;
            8: expected_y = 32'sd446;
            9: expected_y = 32'sd369;
            10: expected_y = 32'sd212;
            11: expected_y = 32'sd293;
            12: expected_y = -32'sd514;
            13: expected_y = 32'sd726;
            14: expected_y = -32'sd236;
            15: expected_y = -32'sd623;
            default: expected_y = '0;
          endcase
        end
        27: begin
          case (row)
            0: expected_y = 32'sd0;
            1: expected_y = 32'sd24;
            2: expected_y = -32'sd80;
            3: expected_y = 32'sd280;
            4: expected_y = 32'sd94;
            5: expected_y = -32'sd452;
            6: expected_y = -32'sd120;
            7: expected_y = 32'sd5;
            8: expected_y = -32'sd88;
            9: expected_y = -32'sd65;
            10: expected_y = -32'sd549;
            11: expected_y = 32'sd263;
            12: expected_y = 32'sd327;
            13: expected_y = 32'sd825;
            14: expected_y = 32'sd169;
            15: expected_y = -32'sd69;
            default: expected_y = '0;
          endcase
        end
        28: begin
          case (row)
            0: expected_y = 32'sd46;
            1: expected_y = -32'sd79;
            2: expected_y = 32'sd532;
            3: expected_y = -32'sd65;
            4: expected_y = -32'sd139;
            5: expected_y = -32'sd211;
            6: expected_y = -32'sd177;
            7: expected_y = 32'sd344;
            8: expected_y = 32'sd11;
            9: expected_y = -32'sd486;
            10: expected_y = 32'sd74;
            11: expected_y = -32'sd405;
            12: expected_y = -32'sd574;
            13: expected_y = -32'sd39;
            14: expected_y = -32'sd98;
            15: expected_y = -32'sd143;
            default: expected_y = '0;
          endcase
        end
        29: begin
          case (row)
            0: expected_y = -32'sd154;
            1: expected_y = 32'sd297;
            2: expected_y = -32'sd547;
            3: expected_y = 32'sd6;
            4: expected_y = -32'sd352;
            5: expected_y = -32'sd2;
            6: expected_y = -32'sd198;
            7: expected_y = 32'sd398;
            8: expected_y = 32'sd96;
            9: expected_y = -32'sd327;
            10: expected_y = 32'sd116;
            11: expected_y = -32'sd354;
            12: expected_y = -32'sd238;
            13: expected_y = -32'sd159;
            14: expected_y = 32'sd353;
            15: expected_y = 32'sd277;
            default: expected_y = '0;
          endcase
        end
        30: begin
          case (row)
            0: expected_y = 32'sd282;
            1: expected_y = -32'sd112;
            2: expected_y = 32'sd401;
            3: expected_y = 32'sd51;
            4: expected_y = 32'sd10;
            5: expected_y = -32'sd258;
            6: expected_y = -32'sd216;
            7: expected_y = 32'sd47;
            8: expected_y = -32'sd97;
            9: expected_y = 32'sd555;
            10: expected_y = 32'sd83;
            11: expected_y = -32'sd139;
            12: expected_y = -32'sd174;
            13: expected_y = 32'sd235;
            14: expected_y = 32'sd197;
            15: expected_y = 32'sd121;
            default: expected_y = '0;
          endcase
        end
        31: begin
          case (row)
            0: expected_y = -32'sd102;
            1: expected_y = 32'sd42;
            2: expected_y = -32'sd195;
            3: expected_y = -32'sd295;
            4: expected_y = 32'sd181;
            5: expected_y = -32'sd77;
            6: expected_y = 32'sd28;
            7: expected_y = -32'sd157;
            8: expected_y = -32'sd262;
            9: expected_y = -32'sd152;
            10: expected_y = -32'sd282;
            11: expected_y = 32'sd351;
            12: expected_y = -32'sd85;
            13: expected_y = 32'sd638;
            14: expected_y = 32'sd269;
            15: expected_y = -32'sd522;
            default: expected_y = '0;
          endcase
        end
        32: begin
          case (row)
            0: expected_y = -32'sd399;
            1: expected_y = 32'sd742;
            2: expected_y = 32'sd224;
            3: expected_y = 32'sd156;
            4: expected_y = 32'sd167;
            5: expected_y = 32'sd76;
            6: expected_y = -32'sd154;
            7: expected_y = -32'sd316;
            8: expected_y = 32'sd24;
            9: expected_y = -32'sd226;
            10: expected_y = -32'sd221;
            11: expected_y = 32'sd428;
            12: expected_y = -32'sd23;
            13: expected_y = -32'sd147;
            14: expected_y = -32'sd251;
            15: expected_y = -32'sd64;
            default: expected_y = '0;
          endcase
        end
        33: begin
          case (row)
            0: expected_y = 32'sd118;
            1: expected_y = 32'sd70;
            2: expected_y = 32'sd325;
            3: expected_y = 32'sd7;
            4: expected_y = 32'sd167;
            5: expected_y = -32'sd7;
            6: expected_y = 32'sd322;
            7: expected_y = 32'sd325;
            8: expected_y = -32'sd55;
            9: expected_y = -32'sd165;
            10: expected_y = -32'sd492;
            11: expected_y = -32'sd313;
            12: expected_y = -32'sd178;
            13: expected_y = -32'sd4;
            14: expected_y = -32'sd238;
            15: expected_y = 32'sd96;
            default: expected_y = '0;
          endcase
        end
        34: begin
          case (row)
            0: expected_y = -32'sd190;
            1: expected_y = 32'sd219;
            2: expected_y = -32'sd280;
            3: expected_y = 32'sd206;
            4: expected_y = 32'sd38;
            5: expected_y = -32'sd121;
            6: expected_y = -32'sd185;
            7: expected_y = 32'sd207;
            8: expected_y = -32'sd50;
            9: expected_y = 32'sd616;
            10: expected_y = -32'sd183;
            11: expected_y = 32'sd67;
            12: expected_y = -32'sd507;
            13: expected_y = -32'sd111;
            14: expected_y = 32'sd191;
            15: expected_y = 32'sd66;
            default: expected_y = '0;
          endcase
        end
        35: begin
          case (row)
            0: expected_y = 32'sd132;
            1: expected_y = 32'sd119;
            2: expected_y = 32'sd49;
            3: expected_y = -32'sd77;
            4: expected_y = -32'sd49;
            5: expected_y = 32'sd124;
            6: expected_y = 32'sd224;
            7: expected_y = -32'sd401;
            8: expected_y = -32'sd187;
            9: expected_y = 32'sd228;
            10: expected_y = -32'sd181;
            11: expected_y = -32'sd208;
            12: expected_y = 32'sd211;
            13: expected_y = -32'sd7;
            14: expected_y = -32'sd98;
            15: expected_y = -32'sd647;
            default: expected_y = '0;
          endcase
        end
        36: begin
          case (row)
            0: expected_y = -32'sd282;
            1: expected_y = -32'sd275;
            2: expected_y = -32'sd54;
            3: expected_y = 32'sd47;
            4: expected_y = 32'sd376;
            5: expected_y = -32'sd257;
            6: expected_y = -32'sd77;
            7: expected_y = -32'sd18;
            8: expected_y = -32'sd413;
            9: expected_y = -32'sd161;
            10: expected_y = 32'sd99;
            11: expected_y = -32'sd110;
            12: expected_y = -32'sd7;
            13: expected_y = -32'sd379;
            14: expected_y = -32'sd22;
            15: expected_y = -32'sd311;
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
    set_x(2, 117);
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
    set_x(24, 124);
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
    set_x(44, 87);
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
    set_x(58, -14);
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
    set_x(0, -39);
    set_x(1, -22);
    set_x(2, 108);
    set_x(3, -25);
    set_x(4, 43);
    set_x(5, -15);
    set_x(6, -36);
    set_x(7, -114);
    set_x(8, 27);
    set_x(9, 19);
    set_x(10, -98);
    set_x(11, 37);
    set_x(12, 103);
    set_x(13, 7);
    set_x(14, -64);
    set_x(15, 32);
    set_x(16, 82);
    set_x(17, 43);
    set_x(18, 100);
    set_x(19, -26);
    set_x(20, 97);
    set_x(21, -35);
    set_x(22, 97);
    set_x(23, -41);
    set_x(24, 123);
    set_x(25, 61);
    set_x(26, 58);
    set_x(27, 91);
    set_x(28, 12);
    set_x(29, 49);
    set_x(30, -95);
    set_x(31, 47);
    set_x(32, 98);
    set_x(33, 68);
    set_x(34, 9);
    set_x(35, -90);
    set_x(36, -59);
    set_x(37, 43);
    set_x(38, 59);
    set_x(39, 19);
    set_x(40, -123);
    set_x(41, -65);
    set_x(42, -89);
    set_x(43, 3);
    set_x(44, 25);
    set_x(45, 60);
    set_x(46, -26);
    set_x(47, -26);
    set_x(48, 89);
    set_x(49, -102);
    set_x(50, 56);
    set_x(51, 87);
    set_x(52, 89);
    set_x(53, 126);
    set_x(54, 99);
    set_x(55, 38);
    set_x(56, 7);
    set_x(57, -18);
    set_x(58, -40);
    set_x(59, -26);
    set_x(60, 30);
    set_x(61, -15);
    set_x(62, 40);
    set_x(63, 123);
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
    set_x(0, 47);
    set_x(1, 101);
    set_x(2, 57);
    set_x(3, 103);
    set_x(4, -95);
    set_x(5, 42);
    set_x(6, 69);
    set_x(7, -51);
    set_x(8, -38);
    set_x(9, -60);
    set_x(10, -7);
    set_x(11, -110);
    set_x(12, -99);
    set_x(13, -56);
    set_x(14, -15);
    set_x(15, -65);
    set_x(16, 115);
    set_x(17, 79);
    set_x(18, 23);
    set_x(19, -27);
    set_x(20, -88);
    set_x(21, -99);
    set_x(22, -104);
    set_x(23, 82);
    set_x(24, -35);
    set_x(25, -94);
    set_x(26, 26);
    set_x(27, 71);
    set_x(28, 42);
    set_x(29, 89);
    set_x(30, 119);
    set_x(31, -109);
    set_x(32, -5);
    set_x(33, -39);
    set_x(34, -2);
    set_x(35, 34);
    set_x(36, 57);
    set_x(37, -82);
    set_x(38, -106);
    set_x(39, -60);
    set_x(40, 77);
    set_x(41, 119);
    set_x(42, 28);
    set_x(43, 50);
    set_x(44, -84);
    set_x(45, -104);
    set_x(46, 57);
    set_x(47, -81);
    set_x(48, 80);
    set_x(49, -2);
    set_x(50, -74);
    set_x(51, 96);
    set_x(52, 7);
    set_x(53, -71);
    set_x(54, 85);
    set_x(55, -21);
    set_x(56, -84);
    set_x(57, -98);
    set_x(58, 119);
    set_x(59, -31);
    set_x(60, 25);
    set_x(61, 8);
    set_x(62, 66);
    set_x(63, 7);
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
    set_x(0, -100);
    set_x(1, -75);
    set_x(2, -110);
    set_x(3, -69);
    set_x(4, -22);
    set_x(5, -127);
    set_x(6, 63);
    set_x(7, 70);
    set_x(8, 25);
    set_x(9, 11);
    set_x(10, 21);
    set_x(11, 108);
    set_x(12, -4);
    set_x(13, 26);
    set_x(14, 9);
    set_x(15, -42);
    set_x(16, -52);
    set_x(17, 64);
    set_x(18, -119);
    set_x(19, -40);
    set_x(20, 65);
    set_x(21, -109);
    set_x(22, 78);
    set_x(23, -13);
    set_x(24, 104);
    set_x(25, -52);
    set_x(26, 21);
    set_x(27, -108);
    set_x(28, 42);
    set_x(29, 42);
    set_x(30, 117);
    set_x(31, -97);
    set_x(32, -117);
    set_x(33, -56);
    set_x(34, -76);
    set_x(35, 35);
    set_x(36, 52);
    set_x(37, 21);
    set_x(38, 49);
    set_x(39, 74);
    set_x(40, 78);
    set_x(41, -25);
    set_x(42, 30);
    set_x(43, 1);
    set_x(44, 77);
    set_x(45, 108);
    set_x(46, -76);
    set_x(47, 0);
    set_x(48, 117);
    set_x(49, 36);
    set_x(50, 81);
    set_x(51, 16);
    set_x(52, -6);
    set_x(53, 50);
    set_x(54, -25);
    set_x(55, 16);
    set_x(56, 100);
    set_x(57, -49);
    set_x(58, 59);
    set_x(59, 22);
    set_x(60, 23);
    set_x(61, 120);
    set_x(62, -70);
    set_x(63, 105);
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
    set_x(0, -60);
    set_x(1, 34);
    set_x(2, 30);
    set_x(3, 105);
    set_x(4, 108);
    set_x(5, -32);
    set_x(6, -95);
    set_x(7, -74);
    set_x(8, 98);
    set_x(9, -32);
    set_x(10, 55);
    set_x(11, 99);
    set_x(12, -119);
    set_x(13, -59);
    set_x(14, -115);
    set_x(15, 89);
    set_x(16, 87);
    set_x(17, -19);
    set_x(18, 22);
    set_x(19, 16);
    set_x(20, -51);
    set_x(21, -123);
    set_x(22, 126);
    set_x(23, 44);
    set_x(24, -83);
    set_x(25, 113);
    set_x(26, 68);
    set_x(27, 68);
    set_x(28, -15);
    set_x(29, -113);
    set_x(30, 3);
    set_x(31, -87);
    set_x(32, -35);
    set_x(33, 76);
    set_x(34, 55);
    set_x(35, -28);
    set_x(36, -47);
    set_x(37, -108);
    set_x(38, -12);
    set_x(39, -40);
    set_x(40, -91);
    set_x(41, -85);
    set_x(42, -28);
    set_x(43, 10);
    set_x(44, -60);
    set_x(45, -63);
    set_x(46, 37);
    set_x(47, 7);
    set_x(48, -56);
    set_x(49, 32);
    set_x(50, -102);
    set_x(51, -22);
    set_x(52, 122);
    set_x(53, 65);
    set_x(54, 115);
    set_x(55, 68);
    set_x(56, 56);
    set_x(57, -15);
    set_x(58, -82);
    set_x(59, 112);
    set_x(60, 33);
    set_x(61, -20);
    set_x(62, -37);
    set_x(63, -98);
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
    set_x(0, 62);
    set_x(1, 123);
    set_x(2, 110);
    set_x(3, -8);
    set_x(4, -39);
    set_x(5, -39);
    set_x(6, -125);
    set_x(7, -43);
    set_x(8, -22);
    set_x(9, 29);
    set_x(10, 7);
    set_x(11, 60);
    set_x(12, -6);
    set_x(13, 117);
    set_x(14, -32);
    set_x(15, 25);
    set_x(16, 7);
    set_x(17, -35);
    set_x(18, 61);
    set_x(19, 98);
    set_x(20, -96);
    set_x(21, 86);
    set_x(22, 87);
    set_x(23, 81);
    set_x(24, -105);
    set_x(25, 35);
    set_x(26, -127);
    set_x(27, -122);
    set_x(28, 80);
    set_x(29, 46);
    set_x(30, 63);
    set_x(31, 102);
    set_x(32, 33);
    set_x(33, 47);
    set_x(34, 66);
    set_x(35, 22);
    set_x(36, 91);
    set_x(37, -21);
    set_x(38, -52);
    set_x(39, 84);
    set_x(40, 54);
    set_x(41, 83);
    set_x(42, 55);
    set_x(43, 36);
    set_x(44, -114);
    set_x(45, 46);
    set_x(46, 98);
    set_x(47, -105);
    set_x(48, 41);
    set_x(49, 96);
    set_x(50, 98);
    set_x(51, 35);
    set_x(52, -33);
    set_x(53, -80);
    set_x(54, -43);
    set_x(55, 63);
    set_x(56, 62);
    set_x(57, 113);
    set_x(58, 81);
    set_x(59, -92);
    set_x(60, 23);
    set_x(61, 92);
    set_x(62, -128);
    set_x(63, 59);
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
    set_x(0, -57);
    set_x(1, -67);
    set_x(2, 19);
    set_x(3, -87);
    set_x(4, -63);
    set_x(5, 2);
    set_x(6, -65);
    set_x(7, -82);
    set_x(8, 23);
    set_x(9, -69);
    set_x(10, -124);
    set_x(11, 34);
    set_x(12, 1);
    set_x(13, -21);
    set_x(14, 30);
    set_x(15, -103);
    set_x(16, -89);
    set_x(17, 87);
    set_x(18, -90);
    set_x(19, -76);
    set_x(20, -20);
    set_x(21, -41);
    set_x(22, 47);
    set_x(23, -57);
    set_x(24, 75);
    set_x(25, -99);
    set_x(26, 115);
    set_x(27, -63);
    set_x(28, 126);
    set_x(29, 80);
    set_x(30, 17);
    set_x(31, -4);
    set_x(32, 91);
    set_x(33, 113);
    set_x(34, 5);
    set_x(35, -86);
    set_x(36, 127);
    set_x(37, -125);
    set_x(38, 110);
    set_x(39, -18);
    set_x(40, 69);
    set_x(41, 47);
    set_x(42, 36);
    set_x(43, 60);
    set_x(44, -7);
    set_x(45, 107);
    set_x(46, -31);
    set_x(47, -24);
    set_x(48, -116);
    set_x(49, 101);
    set_x(50, -46);
    set_x(51, -4);
    set_x(52, 74);
    set_x(53, -23);
    set_x(54, 127);
    set_x(55, 82);
    set_x(56, -21);
    set_x(57, -124);
    set_x(58, 113);
    set_x(59, 26);
    set_x(60, -8);
    set_x(61, 7);
    set_x(62, -91);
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
    set_x(0, -59);
    set_x(1, 62);
    set_x(2, -93);
    set_x(3, -44);
    set_x(4, 101);
    set_x(5, 91);
    set_x(6, -105);
    set_x(7, -29);
    set_x(8, 99);
    set_x(9, -66);
    set_x(10, -114);
    set_x(11, -100);
    set_x(12, 48);
    set_x(13, -20);
    set_x(14, -122);
    set_x(15, -91);
    set_x(16, 121);
    set_x(17, 63);
    set_x(18, -81);
    set_x(19, -117);
    set_x(20, 39);
    set_x(21, -60);
    set_x(22, -46);
    set_x(23, -108);
    set_x(24, -123);
    set_x(25, 34);
    set_x(26, -111);
    set_x(27, -109);
    set_x(28, 122);
    set_x(29, 121);
    set_x(30, 50);
    set_x(31, 43);
    set_x(32, 45);
    set_x(33, 52);
    set_x(34, -105);
    set_x(35, -126);
    set_x(36, 73);
    set_x(37, 42);
    set_x(38, 53);
    set_x(39, -37);
    set_x(40, 15);
    set_x(41, 51);
    set_x(42, 50);
    set_x(43, -41);
    set_x(44, -1);
    set_x(45, 125);
    set_x(46, -113);
    set_x(47, -21);
    set_x(48, 80);
    set_x(49, 121);
    set_x(50, -74);
    set_x(51, 108);
    set_x(52, -103);
    set_x(53, -22);
    set_x(54, 105);
    set_x(55, 112);
    set_x(56, 10);
    set_x(57, -111);
    set_x(58, 106);
    set_x(59, -53);
    set_x(60, 63);
    set_x(61, 88);
    set_x(62, 116);
    set_x(63, -128);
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
    set_x(0, 80);
    set_x(1, 68);
    set_x(2, 79);
    set_x(3, 121);
    set_x(4, -52);
    set_x(5, -20);
    set_x(6, 33);
    set_x(7, 127);
    set_x(8, -52);
    set_x(9, -46);
    set_x(10, 62);
    set_x(11, 87);
    set_x(12, 85);
    set_x(13, -91);
    set_x(14, 63);
    set_x(15, -38);
    set_x(16, 27);
    set_x(17, -119);
    set_x(18, -110);
    set_x(19, -47);
    set_x(20, -45);
    set_x(21, -94);
    set_x(22, -18);
    set_x(23, -3);
    set_x(24, -52);
    set_x(25, -25);
    set_x(26, -20);
    set_x(27, -46);
    set_x(28, -111);
    set_x(29, -61);
    set_x(30, 39);
    set_x(31, 89);
    set_x(32, -11);
    set_x(33, -74);
    set_x(34, 75);
    set_x(35, 68);
    set_x(36, -61);
    set_x(37, -86);
    set_x(38, 124);
    set_x(39, 22);
    set_x(40, 107);
    set_x(41, 114);
    set_x(42, -91);
    set_x(43, 42);
    set_x(44, 4);
    set_x(45, 84);
    set_x(46, -101);
    set_x(47, -81);
    set_x(48, -39);
    set_x(49, -25);
    set_x(50, -65);
    set_x(51, 55);
    set_x(52, 69);
    set_x(53, 115);
    set_x(54, 83);
    set_x(55, 110);
    set_x(56, 68);
    set_x(57, 38);
    set_x(58, -28);
    set_x(59, 105);
    set_x(60, 63);
    set_x(61, -43);
    set_x(62, -8);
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
    set_x(0, -38);
    set_x(1, 51);
    set_x(2, 1);
    set_x(3, 67);
    set_x(4, -22);
    set_x(5, 70);
    set_x(6, -123);
    set_x(7, -120);
    set_x(8, -61);
    set_x(9, -7);
    set_x(10, 61);
    set_x(11, 86);
    set_x(12, -44);
    set_x(13, 89);
    set_x(14, 19);
    set_x(15, -30);
    set_x(16, 39);
    set_x(17, -19);
    set_x(18, 34);
    set_x(19, -82);
    set_x(20, 81);
    set_x(21, -32);
    set_x(22, -52);
    set_x(23, 0);
    set_x(24, 40);
    set_x(25, 57);
    set_x(26, -106);
    set_x(27, -13);
    set_x(28, -29);
    set_x(29, -66);
    set_x(30, 54);
    set_x(31, 0);
    set_x(32, -117);
    set_x(33, -104);
    set_x(34, 127);
    set_x(35, -71);
    set_x(36, 121);
    set_x(37, 117);
    set_x(38, 100);
    set_x(39, -43);
    set_x(40, 0);
    set_x(41, -7);
    set_x(42, -58);
    set_x(43, 106);
    set_x(44, 80);
    set_x(45, -85);
    set_x(46, 50);
    set_x(47, 22);
    set_x(48, 44);
    set_x(49, -43);
    set_x(50, 44);
    set_x(51, -49);
    set_x(52, 118);
    set_x(53, 67);
    set_x(54, -108);
    set_x(55, 47);
    set_x(56, 122);
    set_x(57, -31);
    set_x(58, 42);
    set_x(59, -6);
    set_x(60, 13);
    set_x(61, 88);
    set_x(62, 29);
    set_x(63, 121);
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
    set_x(0, 26);
    set_x(1, 118);
    set_x(2, 50);
    set_x(3, 32);
    set_x(4, -56);
    set_x(5, -89);
    set_x(6, -42);
    set_x(7, -125);
    set_x(8, 45);
    set_x(9, 11);
    set_x(10, -36);
    set_x(11, -13);
    set_x(12, 89);
    set_x(13, -54);
    set_x(14, -55);
    set_x(15, -51);
    set_x(16, -69);
    set_x(17, 105);
    set_x(18, -41);
    set_x(19, 106);
    set_x(20, 107);
    set_x(21, -88);
    set_x(22, -14);
    set_x(23, -88);
    set_x(24, 4);
    set_x(25, -53);
    set_x(26, -20);
    set_x(27, 23);
    set_x(28, 67);
    set_x(29, -32);
    set_x(30, -120);
    set_x(31, 67);
    set_x(32, 91);
    set_x(33, -57);
    set_x(34, -123);
    set_x(35, -97);
    set_x(36, -16);
    set_x(37, -121);
    set_x(38, -70);
    set_x(39, 7);
    set_x(40, -36);
    set_x(41, 17);
    set_x(42, 95);
    set_x(43, -68);
    set_x(44, 86);
    set_x(45, 76);
    set_x(46, 53);
    set_x(47, -29);
    set_x(48, -87);
    set_x(49, -33);
    set_x(50, 27);
    set_x(51, 89);
    set_x(52, -125);
    set_x(53, -94);
    set_x(54, 114);
    set_x(55, -125);
    set_x(56, -104);
    set_x(57, 103);
    set_x(58, -21);
    set_x(59, -40);
    set_x(60, -51);
    set_x(61, -89);
    set_x(62, -23);
    set_x(63, -67);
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
    set_x(0, 113);
    set_x(1, 65);
    set_x(2, 8);
    set_x(3, 65);
    set_x(4, -116);
    set_x(5, 87);
    set_x(6, -66);
    set_x(7, 103);
    set_x(8, 36);
    set_x(9, -38);
    set_x(10, -54);
    set_x(11, -79);
    set_x(12, 42);
    set_x(13, -102);
    set_x(14, 76);
    set_x(15, -42);
    set_x(16, 100);
    set_x(17, -46);
    set_x(18, -14);
    set_x(19, -55);
    set_x(20, 52);
    set_x(21, -113);
    set_x(22, 34);
    set_x(23, 123);
    set_x(24, 101);
    set_x(25, 65);
    set_x(26, 82);
    set_x(27, -120);
    set_x(28, -124);
    set_x(29, 103);
    set_x(30, -116);
    set_x(31, -17);
    set_x(32, -22);
    set_x(33, 28);
    set_x(34, -55);
    set_x(35, 23);
    set_x(36, -74);
    set_x(37, 67);
    set_x(38, -19);
    set_x(39, -59);
    set_x(40, 87);
    set_x(41, 90);
    set_x(42, -24);
    set_x(43, -37);
    set_x(44, 43);
    set_x(45, -23);
    set_x(46, -125);
    set_x(47, -5);
    set_x(48, 6);
    set_x(49, -82);
    set_x(50, -16);
    set_x(51, -25);
    set_x(52, 11);
    set_x(53, 91);
    set_x(54, 117);
    set_x(55, 59);
    set_x(56, 87);
    set_x(57, 124);
    set_x(58, -54);
    set_x(59, -41);
    set_x(60, 49);
    set_x(61, 60);
    set_x(62, 38);
    set_x(63, 77);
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
    set_x(0, -74);
    set_x(1, -121);
    set_x(2, 104);
    set_x(3, -25);
    set_x(4, -84);
    set_x(5, 25);
    set_x(6, -81);
    set_x(7, 92);
    set_x(8, 39);
    set_x(9, 38);
    set_x(10, -15);
    set_x(11, -16);
    set_x(12, -20);
    set_x(13, 119);
    set_x(14, -71);
    set_x(15, 69);
    set_x(16, -125);
    set_x(17, -128);
    set_x(18, -108);
    set_x(19, -4);
    set_x(20, -37);
    set_x(21, 126);
    set_x(22, -42);
    set_x(23, 95);
    set_x(24, -60);
    set_x(25, 35);
    set_x(26, -1);
    set_x(27, -46);
    set_x(28, 68);
    set_x(29, -30);
    set_x(30, -102);
    set_x(31, 51);
    set_x(32, -45);
    set_x(33, 40);
    set_x(34, -17);
    set_x(35, 6);
    set_x(36, -50);
    set_x(37, 116);
    set_x(38, -18);
    set_x(39, 62);
    set_x(40, 18);
    set_x(41, -40);
    set_x(42, -93);
    set_x(43, 60);
    set_x(44, 54);
    set_x(45, 77);
    set_x(46, 53);
    set_x(47, 65);
    set_x(48, -36);
    set_x(49, -95);
    set_x(50, 31);
    set_x(51, 10);
    set_x(52, 81);
    set_x(53, -25);
    set_x(54, 111);
    set_x(55, 57);
    set_x(56, 124);
    set_x(57, -32);
    set_x(58, 61);
    set_x(59, 55);
    set_x(60, 98);
    set_x(61, -85);
    set_x(62, -50);
    set_x(63, 36);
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
    set_x(0, 83);
    set_x(1, 61);
    set_x(2, 90);
    set_x(3, 38);
    set_x(4, -95);
    set_x(5, 119);
    set_x(6, -127);
    set_x(7, 79);
    set_x(8, 106);
    set_x(9, 59);
    set_x(10, -24);
    set_x(11, -11);
    set_x(12, 87);
    set_x(13, 101);
    set_x(14, 121);
    set_x(15, -91);
    set_x(16, 116);
    set_x(17, -124);
    set_x(18, 74);
    set_x(19, -117);
    set_x(20, 97);
    set_x(21, -33);
    set_x(22, 14);
    set_x(23, -83);
    set_x(24, -101);
    set_x(25, -94);
    set_x(26, -29);
    set_x(27, -14);
    set_x(28, 114);
    set_x(29, -38);
    set_x(30, -9);
    set_x(31, -55);
    set_x(32, -122);
    set_x(33, 61);
    set_x(34, 41);
    set_x(35, 52);
    set_x(36, -47);
    set_x(37, 51);
    set_x(38, -2);
    set_x(39, -65);
    set_x(40, 73);
    set_x(41, -26);
    set_x(42, -122);
    set_x(43, -123);
    set_x(44, -66);
    set_x(45, 48);
    set_x(46, -4);
    set_x(47, 51);
    set_x(48, -73);
    set_x(49, 114);
    set_x(50, -93);
    set_x(51, -5);
    set_x(52, -56);
    set_x(53, -87);
    set_x(54, 93);
    set_x(55, 62);
    set_x(56, 41);
    set_x(57, 110);
    set_x(58, -101);
    set_x(59, 11);
    set_x(60, 38);
    set_x(61, -91);
    set_x(62, -22);
    set_x(63, 102);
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
    set_x(0, -38);
    set_x(1, 87);
    set_x(2, 10);
    set_x(3, -55);
    set_x(4, -9);
    set_x(5, 90);
    set_x(6, 74);
    set_x(7, -14);
    set_x(8, 93);
    set_x(9, 12);
    set_x(10, -119);
    set_x(11, 117);
    set_x(12, 95);
    set_x(13, 37);
    set_x(14, 105);
    set_x(15, 90);
    set_x(16, 108);
    set_x(17, 53);
    set_x(18, -121);
    set_x(19, -72);
    set_x(20, 25);
    set_x(21, 89);
    set_x(22, -16);
    set_x(23, 79);
    set_x(24, -79);
    set_x(25, -28);
    set_x(26, -103);
    set_x(27, -6);
    set_x(28, 90);
    set_x(29, -98);
    set_x(30, 6);
    set_x(31, -21);
    set_x(32, -113);
    set_x(33, 67);
    set_x(34, 121);
    set_x(35, -3);
    set_x(36, 64);
    set_x(37, -88);
    set_x(38, 23);
    set_x(39, 2);
    set_x(40, 105);
    set_x(41, -125);
    set_x(42, 94);
    set_x(43, -44);
    set_x(44, -5);
    set_x(45, 71);
    set_x(46, -76);
    set_x(47, 44);
    set_x(48, -115);
    set_x(49, 24);
    set_x(50, -6);
    set_x(51, -53);
    set_x(52, -127);
    set_x(53, -60);
    set_x(54, -89);
    set_x(55, -62);
    set_x(56, -14);
    set_x(57, -67);
    set_x(58, -128);
    set_x(59, -11);
    set_x(60, 73);
    set_x(61, -118);
    set_x(62, 75);
    set_x(63, 17);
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
    set_x(0, -72);
    set_x(1, -123);
    set_x(2, 65);
    set_x(3, 100);
    set_x(4, -85);
    set_x(5, -28);
    set_x(6, 1);
    set_x(7, -16);
    set_x(8, -113);
    set_x(9, -52);
    set_x(10, 62);
    set_x(11, -66);
    set_x(12, -51);
    set_x(13, 20);
    set_x(14, -58);
    set_x(15, 69);
    set_x(16, -62);
    set_x(17, 63);
    set_x(18, -121);
    set_x(19, 89);
    set_x(20, -41);
    set_x(21, 82);
    set_x(22, 79);
    set_x(23, 56);
    set_x(24, 61);
    set_x(25, -66);
    set_x(26, 62);
    set_x(27, 8);
    set_x(28, -83);
    set_x(29, 10);
    set_x(30, -128);
    set_x(31, 127);
    set_x(32, -26);
    set_x(33, 59);
    set_x(34, -40);
    set_x(35, -56);
    set_x(36, 78);
    set_x(37, 66);
    set_x(38, 7);
    set_x(39, 0);
    set_x(40, -50);
    set_x(41, 44);
    set_x(42, -76);
    set_x(43, 60);
    set_x(44, -30);
    set_x(45, -100);
    set_x(46, 77);
    set_x(47, 67);
    set_x(48, 66);
    set_x(49, -54);
    set_x(50, 19);
    set_x(51, 57);
    set_x(52, -78);
    set_x(53, 64);
    set_x(54, -47);
    set_x(55, -11);
    set_x(56, 9);
    set_x(57, -44);
    set_x(58, -1);
    set_x(59, -9);
    set_x(60, 13);
    set_x(61, 97);
    set_x(62, -66);
    set_x(63, 45);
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
    set_x(0, 60);
    set_x(1, -115);
    set_x(2, 20);
    set_x(3, -50);
    set_x(4, 6);
    set_x(5, 114);
    set_x(6, -51);
    set_x(7, -121);
    set_x(8, 73);
    set_x(9, 22);
    set_x(10, 116);
    set_x(11, -79);
    set_x(12, -63);
    set_x(13, -105);
    set_x(14, -45);
    set_x(15, -65);
    set_x(16, -66);
    set_x(17, 84);
    set_x(18, 34);
    set_x(19, -110);
    set_x(20, -49);
    set_x(21, -4);
    set_x(22, -91);
    set_x(23, -32);
    set_x(24, 28);
    set_x(25, 103);
    set_x(26, -7);
    set_x(27, -88);
    set_x(28, -19);
    set_x(29, -109);
    set_x(30, -21);
    set_x(31, -27);
    set_x(32, 56);
    set_x(33, -14);
    set_x(34, -39);
    set_x(35, -77);
    set_x(36, -102);
    set_x(37, -98);
    set_x(38, 101);
    set_x(39, 72);
    set_x(40, 11);
    set_x(41, 70);
    set_x(42, 22);
    set_x(43, 36);
    set_x(44, -87);
    set_x(45, 53);
    set_x(46, -33);
    set_x(47, -77);
    set_x(48, 100);
    set_x(49, -48);
    set_x(50, -10);
    set_x(51, 103);
    set_x(52, 81);
    set_x(53, -76);
    set_x(54, -5);
    set_x(55, 98);
    set_x(56, -73);
    set_x(57, -83);
    set_x(58, 26);
    set_x(59, -10);
    set_x(60, -104);
    set_x(61, 104);
    set_x(62, 13);
    set_x(63, 8);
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
    set_x(0, -70);
    set_x(1, -24);
    set_x(2, 64);
    set_x(3, 75);
    set_x(4, 125);
    set_x(5, 37);
    set_x(6, -64);
    set_x(7, 26);
    set_x(8, 107);
    set_x(9, 50);
    set_x(10, 117);
    set_x(11, 14);
    set_x(12, -64);
    set_x(13, -27);
    set_x(14, -66);
    set_x(15, 6);
    set_x(16, -42);
    set_x(17, -8);
    set_x(18, 84);
    set_x(19, 24);
    set_x(20, 94);
    set_x(21, 26);
    set_x(22, 27);
    set_x(23, 121);
    set_x(24, -67);
    set_x(25, -57);
    set_x(26, 104);
    set_x(27, -117);
    set_x(28, -52);
    set_x(29, -2);
    set_x(30, -36);
    set_x(31, 40);
    set_x(32, -5);
    set_x(33, 80);
    set_x(34, -89);
    set_x(35, -85);
    set_x(36, -49);
    set_x(37, -118);
    set_x(38, -21);
    set_x(39, -52);
    set_x(40, 113);
    set_x(41, -19);
    set_x(42, -37);
    set_x(43, -17);
    set_x(44, -92);
    set_x(45, -10);
    set_x(46, -122);
    set_x(47, -105);
    set_x(48, 55);
    set_x(49, 77);
    set_x(50, 60);
    set_x(51, 37);
    set_x(52, 45);
    set_x(53, -17);
    set_x(54, 114);
    set_x(55, -10);
    set_x(56, 95);
    set_x(57, 27);
    set_x(58, -69);
    set_x(59, 65);
    set_x(60, 66);
    set_x(61, 76);
    set_x(62, -23);
    set_x(63, -118);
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
    set_x(0, 108);
    set_x(1, 10);
    set_x(2, 25);
    set_x(3, -1);
    set_x(4, 38);
    set_x(5, 107);
    set_x(6, 46);
    set_x(7, 11);
    set_x(8, 10);
    set_x(9, -43);
    set_x(10, -83);
    set_x(11, -120);
    set_x(12, -38);
    set_x(13, 70);
    set_x(14, -127);
    set_x(15, -50);
    set_x(16, 40);
    set_x(17, -2);
    set_x(18, 39);
    set_x(19, -73);
    set_x(20, -44);
    set_x(21, -66);
    set_x(22, -8);
    set_x(23, -14);
    set_x(24, -65);
    set_x(25, -114);
    set_x(26, 111);
    set_x(27, -104);
    set_x(28, -105);
    set_x(29, -15);
    set_x(30, 16);
    set_x(31, 15);
    set_x(32, -79);
    set_x(33, 67);
    set_x(34, 90);
    set_x(35, 67);
    set_x(36, -101);
    set_x(37, 116);
    set_x(38, -18);
    set_x(39, -56);
    set_x(40, 125);
    set_x(41, -102);
    set_x(42, 20);
    set_x(43, 61);
    set_x(44, -64);
    set_x(45, -43);
    set_x(46, 97);
    set_x(47, 49);
    set_x(48, -127);
    set_x(49, 17);
    set_x(50, -56);
    set_x(51, 6);
    set_x(52, -110);
    set_x(53, -70);
    set_x(54, 48);
    set_x(55, 47);
    set_x(56, -98);
    set_x(57, -43);
    set_x(58, 5);
    set_x(59, 13);
    set_x(60, -94);
    set_x(61, -83);
    set_x(62, -72);
    set_x(63, 111);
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
    set_x(1, -97);
    set_x(2, -6);
    set_x(3, 95);
    set_x(4, -4);
    set_x(5, 124);
    set_x(6, -117);
    set_x(7, 22);
    set_x(8, 68);
    set_x(9, -96);
    set_x(10, -80);
    set_x(11, -4);
    set_x(12, 112);
    set_x(13, -21);
    set_x(14, -4);
    set_x(15, -26);
    set_x(16, -104);
    set_x(17, -124);
    set_x(18, 45);
    set_x(19, -122);
    set_x(20, -57);
    set_x(21, 75);
    set_x(22, 124);
    set_x(23, 110);
    set_x(24, 74);
    set_x(25, -58);
    set_x(26, 21);
    set_x(27, 45);
    set_x(28, -56);
    set_x(29, 113);
    set_x(30, 8);
    set_x(31, 121);
    set_x(32, -119);
    set_x(33, -24);
    set_x(34, -54);
    set_x(35, 48);
    set_x(36, 68);
    set_x(37, 119);
    set_x(38, 125);
    set_x(39, -108);
    set_x(40, -95);
    set_x(41, -24);
    set_x(42, 124);
    set_x(43, 67);
    set_x(44, -12);
    set_x(45, 95);
    set_x(46, 27);
    set_x(47, 20);
    set_x(48, -41);
    set_x(49, 85);
    set_x(50, -82);
    set_x(51, -40);
    set_x(52, 68);
    set_x(53, -14);
    set_x(54, -77);
    set_x(55, 19);
    set_x(56, -18);
    set_x(57, -38);
    set_x(58, 75);
    set_x(59, 81);
    set_x(60, 95);
    set_x(61, -2);
    set_x(62, -65);
    set_x(63, 109);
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
    set_x(0, -35);
    set_x(1, 60);
    set_x(2, 48);
    set_x(3, -120);
    set_x(4, 95);
    set_x(5, 16);
    set_x(6, 75);
    set_x(7, 67);
    set_x(8, 85);
    set_x(9, 80);
    set_x(10, -47);
    set_x(11, -94);
    set_x(12, 78);
    set_x(13, -79);
    set_x(14, -41);
    set_x(15, 89);
    set_x(16, 5);
    set_x(17, 103);
    set_x(18, -79);
    set_x(19, 75);
    set_x(20, 30);
    set_x(21, 79);
    set_x(22, -80);
    set_x(23, -92);
    set_x(24, -6);
    set_x(25, 97);
    set_x(26, -56);
    set_x(27, -88);
    set_x(28, 4);
    set_x(29, 104);
    set_x(30, 98);
    set_x(31, -17);
    set_x(32, 47);
    set_x(33, 115);
    set_x(34, 33);
    set_x(35, 95);
    set_x(36, -5);
    set_x(37, -115);
    set_x(38, -65);
    set_x(39, 85);
    set_x(40, -35);
    set_x(41, 90);
    set_x(42, 104);
    set_x(43, -71);
    set_x(44, -79);
    set_x(45, -69);
    set_x(46, 47);
    set_x(47, 1);
    set_x(48, -32);
    set_x(49, -115);
    set_x(50, -76);
    set_x(51, -30);
    set_x(52, -62);
    set_x(53, -95);
    set_x(54, 91);
    set_x(55, -2);
    set_x(56, -79);
    set_x(57, -120);
    set_x(58, 28);
    set_x(59, -51);
    set_x(60, -97);
    set_x(61, 21);
    set_x(62, 21);
    set_x(63, -73);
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
    set_x(0, 49);
    set_x(1, 34);
    set_x(2, 45);
    set_x(3, 18);
    set_x(4, 75);
    set_x(5, 23);
    set_x(6, 21);
    set_x(7, -3);
    set_x(8, 127);
    set_x(9, -84);
    set_x(10, 16);
    set_x(11, 80);
    set_x(12, -102);
    set_x(13, -120);
    set_x(14, 53);
    set_x(15, 124);
    set_x(16, 69);
    set_x(17, 33);
    set_x(18, -84);
    set_x(19, 69);
    set_x(20, -76);
    set_x(21, 88);
    set_x(22, 72);
    set_x(23, -38);
    set_x(24, 77);
    set_x(25, 116);
    set_x(26, -6);
    set_x(27, -109);
    set_x(28, 16);
    set_x(29, -111);
    set_x(30, -19);
    set_x(31, -92);
    set_x(32, -109);
    set_x(33, -40);
    set_x(34, -111);
    set_x(35, 96);
    set_x(36, 48);
    set_x(37, -83);
    set_x(38, -59);
    set_x(39, -66);
    set_x(40, 4);
    set_x(41, 2);
    set_x(42, -122);
    set_x(43, -92);
    set_x(44, 18);
    set_x(45, 43);
    set_x(46, -34);
    set_x(47, 58);
    set_x(48, -52);
    set_x(49, -24);
    set_x(50, 51);
    set_x(51, 82);
    set_x(52, -29);
    set_x(53, 67);
    set_x(54, -51);
    set_x(55, -36);
    set_x(56, -30);
    set_x(57, 27);
    set_x(58, 36);
    set_x(59, 101);
    set_x(60, -96);
    set_x(61, 11);
    set_x(62, 6);
    set_x(63, -47);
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
    set_x(0, 55);
    set_x(1, 29);
    set_x(2, -86);
    set_x(3, -38);
    set_x(4, 37);
    set_x(5, -121);
    set_x(6, 8);
    set_x(7, 8);
    set_x(8, 57);
    set_x(9, 96);
    set_x(10, -98);
    set_x(11, -94);
    set_x(12, 76);
    set_x(13, -91);
    set_x(14, 69);
    set_x(15, 13);
    set_x(16, 116);
    set_x(17, -75);
    set_x(18, 102);
    set_x(19, 93);
    set_x(20, -128);
    set_x(21, 98);
    set_x(22, -47);
    set_x(23, -46);
    set_x(24, 86);
    set_x(25, 22);
    set_x(26, -49);
    set_x(27, -97);
    set_x(28, 76);
    set_x(29, -102);
    set_x(30, 81);
    set_x(31, 75);
    set_x(32, 14);
    set_x(33, -81);
    set_x(34, -128);
    set_x(35, -120);
    set_x(36, -107);
    set_x(37, 73);
    set_x(38, -44);
    set_x(39, -115);
    set_x(40, -95);
    set_x(41, 39);
    set_x(42, -49);
    set_x(43, 89);
    set_x(44, -112);
    set_x(45, -34);
    set_x(46, 73);
    set_x(47, -35);
    set_x(48, 87);
    set_x(49, 116);
    set_x(50, 14);
    set_x(51, -76);
    set_x(52, -9);
    set_x(53, 101);
    set_x(54, 69);
    set_x(55, -55);
    set_x(56, -91);
    set_x(57, -99);
    set_x(58, 38);
    set_x(59, 121);
    set_x(60, 51);
    set_x(61, -49);
    set_x(62, 18);
    set_x(63, -53);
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
    set_x(0, 50);
    set_x(1, 19);
    set_x(2, -7);
    set_x(3, 8);
    set_x(4, 26);
    set_x(5, -105);
    set_x(6, -78);
    set_x(7, -35);
    set_x(8, -114);
    set_x(9, 12);
    set_x(10, 67);
    set_x(11, 103);
    set_x(12, 53);
    set_x(13, -87);
    set_x(14, -77);
    set_x(15, 32);
    set_x(16, 8);
    set_x(17, -110);
    set_x(18, 60);
    set_x(19, -126);
    set_x(20, -53);
    set_x(21, 113);
    set_x(22, -122);
    set_x(23, -73);
    set_x(24, -71);
    set_x(25, -102);
    set_x(26, -99);
    set_x(27, 122);
    set_x(28, 88);
    set_x(29, -66);
    set_x(30, 21);
    set_x(31, 101);
    set_x(32, 71);
    set_x(33, -104);
    set_x(34, 13);
    set_x(35, 105);
    set_x(36, -16);
    set_x(37, -111);
    set_x(38, -35);
    set_x(39, -71);
    set_x(40, 18);
    set_x(41, -111);
    set_x(42, 26);
    set_x(43, -88);
    set_x(44, -77);
    set_x(45, -14);
    set_x(46, 36);
    set_x(47, 83);
    set_x(48, -123);
    set_x(49, -3);
    set_x(50, 113);
    set_x(51, 124);
    set_x(52, 107);
    set_x(53, 70);
    set_x(54, 111);
    set_x(55, -108);
    set_x(56, -69);
    set_x(57, 48);
    set_x(58, -37);
    set_x(59, 126);
    set_x(60, -56);
    set_x(61, 91);
    set_x(62, -81);
    set_x(63, 68);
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
    set_x(0, 103);
    set_x(1, 85);
    set_x(2, 21);
    set_x(3, 63);
    set_x(4, 113);
    set_x(5, -50);
    set_x(6, 123);
    set_x(7, 72);
    set_x(8, -57);
    set_x(9, 71);
    set_x(10, -96);
    set_x(11, 87);
    set_x(12, 63);
    set_x(13, -90);
    set_x(14, -87);
    set_x(15, -68);
    set_x(16, 21);
    set_x(17, 108);
    set_x(18, 32);
    set_x(19, 112);
    set_x(20, -18);
    set_x(21, 72);
    set_x(22, -52);
    set_x(23, -73);
    set_x(24, 23);
    set_x(25, -62);
    set_x(26, -7);
    set_x(27, 100);
    set_x(28, 17);
    set_x(29, -92);
    set_x(30, 71);
    set_x(31, -15);
    set_x(32, -119);
    set_x(33, 22);
    set_x(34, -97);
    set_x(35, 53);
    set_x(36, 73);
    set_x(37, -79);
    set_x(38, -126);
    set_x(39, -10);
    set_x(40, 75);
    set_x(41, 21);
    set_x(42, -106);
    set_x(43, 65);
    set_x(44, 119);
    set_x(45, -109);
    set_x(46, 80);
    set_x(47, 80);
    set_x(48, 29);
    set_x(49, 70);
    set_x(50, -40);
    set_x(51, -88);
    set_x(52, -82);
    set_x(53, 44);
    set_x(54, -109);
    set_x(55, 39);
    set_x(56, -83);
    set_x(57, -116);
    set_x(58, -102);
    set_x(59, -88);
    set_x(60, 93);
    set_x(61, -11);
    set_x(62, 35);
    set_x(63, 59);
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
    set_x(0, -21);
    set_x(1, -30);
    set_x(2, 46);
    set_x(3, -29);
    set_x(4, 76);
    set_x(5, -19);
    set_x(6, -36);
    set_x(7, 47);
    set_x(8, -8);
    set_x(9, 47);
    set_x(10, -122);
    set_x(11, -81);
    set_x(12, -16);
    set_x(13, -5);
    set_x(14, -57);
    set_x(15, 57);
    set_x(16, -25);
    set_x(17, 126);
    set_x(18, 65);
    set_x(19, -50);
    set_x(20, 45);
    set_x(21, -67);
    set_x(22, -93);
    set_x(23, 7);
    set_x(24, -77);
    set_x(25, -40);
    set_x(26, 51);
    set_x(27, 35);
    set_x(28, 76);
    set_x(29, 111);
    set_x(30, -91);
    set_x(31, -128);
    set_x(32, -71);
    set_x(33, 110);
    set_x(34, 18);
    set_x(35, 68);
    set_x(36, -55);
    set_x(37, 4);
    set_x(38, 75);
    set_x(39, 87);
    set_x(40, -38);
    set_x(41, 39);
    set_x(42, 29);
    set_x(43, 43);
    set_x(44, -40);
    set_x(45, -40);
    set_x(46, 101);
    set_x(47, -65);
    set_x(48, 112);
    set_x(49, -83);
    set_x(50, 100);
    set_x(51, 87);
    set_x(52, -26);
    set_x(53, 36);
    set_x(54, 12);
    set_x(55, 0);
    set_x(56, 110);
    set_x(57, -109);
    set_x(58, -60);
    set_x(59, 112);
    set_x(60, 69);
    set_x(61, 119);
    set_x(62, 93);
    set_x(63, -66);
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
    set_x(0, -104);
    set_x(1, 102);
    set_x(2, -123);
    set_x(3, 21);
    set_x(4, 77);
    set_x(5, -62);
    set_x(6, -79);
    set_x(7, -63);
    set_x(8, -121);
    set_x(9, -41);
    set_x(10, -69);
    set_x(11, -111);
    set_x(12, -99);
    set_x(13, -87);
    set_x(14, -90);
    set_x(15, 123);
    set_x(16, -126);
    set_x(17, -51);
    set_x(18, 12);
    set_x(19, -69);
    set_x(20, 34);
    set_x(21, 39);
    set_x(22, -22);
    set_x(23, -38);
    set_x(24, 38);
    set_x(25, -94);
    set_x(26, 0);
    set_x(27, 80);
    set_x(28, -66);
    set_x(29, -119);
    set_x(30, -2);
    set_x(31, 121);
    set_x(32, 37);
    set_x(33, -78);
    set_x(34, 55);
    set_x(35, 111);
    set_x(36, 83);
    set_x(37, 68);
    set_x(38, 26);
    set_x(39, -116);
    set_x(40, 55);
    set_x(41, 98);
    set_x(42, -109);
    set_x(43, -81);
    set_x(44, -71);
    set_x(45, -40);
    set_x(46, 83);
    set_x(47, 49);
    set_x(48, -74);
    set_x(49, 121);
    set_x(50, -125);
    set_x(51, 123);
    set_x(52, -101);
    set_x(53, 23);
    set_x(54, 91);
    set_x(55, 13);
    set_x(56, 35);
    set_x(57, -23);
    set_x(58, -7);
    set_x(59, -22);
    set_x(60, -55);
    set_x(61, -45);
    set_x(62, 95);
    set_x(63, -10);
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
    set_x(0, -36);
    set_x(1, -9);
    set_x(2, 64);
    set_x(3, -25);
    set_x(4, -114);
    set_x(5, 62);
    set_x(6, 75);
    set_x(7, -40);
    set_x(8, 97);
    set_x(9, -40);
    set_x(10, -78);
    set_x(11, -78);
    set_x(12, 113);
    set_x(13, 71);
    set_x(14, 8);
    set_x(15, 92);
    set_x(16, 74);
    set_x(17, -81);
    set_x(18, 64);
    set_x(19, -32);
    set_x(20, 73);
    set_x(21, -54);
    set_x(22, 80);
    set_x(23, 39);
    set_x(24, -19);
    set_x(25, 63);
    set_x(26, -115);
    set_x(27, 39);
    set_x(28, -98);
    set_x(29, -92);
    set_x(30, -24);
    set_x(31, 30);
    set_x(32, -95);
    set_x(33, 108);
    set_x(34, -69);
    set_x(35, -42);
    set_x(36, -111);
    set_x(37, -97);
    set_x(38, -53);
    set_x(39, 82);
    set_x(40, 6);
    set_x(41, -127);
    set_x(42, -35);
    set_x(43, 26);
    set_x(44, -93);
    set_x(45, 77);
    set_x(46, 89);
    set_x(47, -11);
    set_x(48, -39);
    set_x(49, -92);
    set_x(50, 125);
    set_x(51, -101);
    set_x(52, -16);
    set_x(53, 70);
    set_x(54, -53);
    set_x(55, 3);
    set_x(56, -54);
    set_x(57, 13);
    set_x(58, -68);
    set_x(59, 86);
    set_x(60, -46);
    set_x(61, 114);
    set_x(62, -122);
    set_x(63, 13);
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
    set_x(0, -105);
    set_x(1, -17);
    set_x(2, 38);
    set_x(3, -26);
    set_x(4, 6);
    set_x(5, -106);
    set_x(6, -75);
    set_x(7, -19);
    set_x(8, 63);
    set_x(9, -98);
    set_x(10, 8);
    set_x(11, -31);
    set_x(12, -89);
    set_x(13, -1);
    set_x(14, -81);
    set_x(15, -45);
    set_x(16, -42);
    set_x(17, 104);
    set_x(18, 104);
    set_x(19, -90);
    set_x(20, 56);
    set_x(21, -26);
    set_x(22, 124);
    set_x(23, -5);
    set_x(24, 53);
    set_x(25, 40);
    set_x(26, 119);
    set_x(27, -118);
    set_x(28, -2);
    set_x(29, 53);
    set_x(30, 59);
    set_x(31, 19);
    set_x(32, -122);
    set_x(33, -124);
    set_x(34, -1);
    set_x(35, 72);
    set_x(36, -83);
    set_x(37, -16);
    set_x(38, 101);
    set_x(39, -49);
    set_x(40, 67);
    set_x(41, -62);
    set_x(42, 18);
    set_x(43, -11);
    set_x(44, -118);
    set_x(45, -90);
    set_x(46, 22);
    set_x(47, -96);
    set_x(48, -10);
    set_x(49, -26);
    set_x(50, -65);
    set_x(51, -105);
    set_x(52, 121);
    set_x(53, 10);
    set_x(54, 42);
    set_x(55, -18);
    set_x(56, -103);
    set_x(57, -9);
    set_x(58, -32);
    set_x(59, -104);
    set_x(60, 35);
    set_x(61, 78);
    set_x(62, -107);
    set_x(63, -128);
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
    set_x(0, 6);
    set_x(1, 24);
    set_x(2, 112);
    set_x(3, 29);
    set_x(4, -81);
    set_x(5, 74);
    set_x(6, 75);
    set_x(7, 19);
    set_x(8, -125);
    set_x(9, 91);
    set_x(10, -9);
    set_x(11, 104);
    set_x(12, 26);
    set_x(13, -52);
    set_x(14, 74);
    set_x(15, -84);
    set_x(16, 114);
    set_x(17, -31);
    set_x(18, 90);
    set_x(19, 98);
    set_x(20, -5);
    set_x(21, 87);
    set_x(22, 81);
    set_x(23, -73);
    set_x(24, -90);
    set_x(25, 112);
    set_x(26, 10);
    set_x(27, 94);
    set_x(28, 99);
    set_x(29, -7);
    set_x(30, -6);
    set_x(31, -14);
    set_x(32, -33);
    set_x(33, -75);
    set_x(34, 39);
    set_x(35, 102);
    set_x(36, 113);
    set_x(37, -73);
    set_x(38, 17);
    set_x(39, 97);
    set_x(40, -18);
    set_x(41, 49);
    set_x(42, -90);
    set_x(43, 25);
    set_x(44, 112);
    set_x(45, -20);
    set_x(46, 24);
    set_x(47, -34);
    set_x(48, -77);
    set_x(49, 1);
    set_x(50, -52);
    set_x(51, 88);
    set_x(52, -97);
    set_x(53, 119);
    set_x(54, -92);
    set_x(55, -13);
    set_x(56, -85);
    set_x(57, 56);
    set_x(58, 107);
    set_x(59, -117);
    set_x(60, -91);
    set_x(61, -125);
    set_x(62, 126);
    set_x(63, 33);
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
    set_x(0, -88);
    set_x(1, 77);
    set_x(2, -1);
    set_x(3, -97);
    set_x(4, 103);
    set_x(5, 103);
    set_x(6, 28);
    set_x(7, -51);
    set_x(8, 115);
    set_x(9, 47);
    set_x(10, -84);
    set_x(11, -109);
    set_x(12, 10);
    set_x(13, -46);
    set_x(14, 57);
    set_x(15, 61);
    set_x(16, -113);
    set_x(17, -104);
    set_x(18, 13);
    set_x(19, 114);
    set_x(20, 115);
    set_x(21, -66);
    set_x(22, -70);
    set_x(23, 121);
    set_x(24, 67);
    set_x(25, -69);
    set_x(26, 2);
    set_x(27, -16);
    set_x(28, 36);
    set_x(29, 107);
    set_x(30, 108);
    set_x(31, -128);
    set_x(32, -82);
    set_x(33, -3);
    set_x(34, 3);
    set_x(35, 51);
    set_x(36, 26);
    set_x(37, 66);
    set_x(38, 98);
    set_x(39, 19);
    set_x(40, -26);
    set_x(41, 83);
    set_x(42, -57);
    set_x(43, -105);
    set_x(44, -89);
    set_x(45, 14);
    set_x(46, 39);
    set_x(47, 77);
    set_x(48, 110);
    set_x(49, 12);
    set_x(50, 47);
    set_x(51, 14);
    set_x(52, 40);
    set_x(53, 102);
    set_x(54, 12);
    set_x(55, -68);
    set_x(56, -47);
    set_x(57, -124);
    set_x(58, 60);
    set_x(59, 31);
    set_x(60, 61);
    set_x(61, 16);
    set_x(62, 61);
    set_x(63, 8);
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
    set_x(0, 79);
    set_x(1, 3);
    set_x(2, 110);
    set_x(3, 37);
    set_x(4, 28);
    set_x(5, -7);
    set_x(6, 109);
    set_x(7, -24);
    set_x(8, 1);
    set_x(9, -36);
    set_x(10, 19);
    set_x(11, 21);
    set_x(12, 125);
    set_x(13, -19);
    set_x(14, 75);
    set_x(15, -47);
    set_x(16, -100);
    set_x(17, 43);
    set_x(18, 104);
    set_x(19, 81);
    set_x(20, 93);
    set_x(21, 90);
    set_x(22, 59);
    set_x(23, 2);
    set_x(24, 8);
    set_x(25, -113);
    set_x(26, 73);
    set_x(27, -23);
    set_x(28, -106);
    set_x(29, -61);
    set_x(30, 86);
    set_x(31, 52);
    set_x(32, -30);
    set_x(33, -70);
    set_x(34, -21);
    set_x(35, -85);
    set_x(36, 120);
    set_x(37, 97);
    set_x(38, -2);
    set_x(39, 99);
    set_x(40, 50);
    set_x(41, -84);
    set_x(42, 93);
    set_x(43, 8);
    set_x(44, 9);
    set_x(45, 125);
    set_x(46, 9);
    set_x(47, -90);
    set_x(48, -91);
    set_x(49, 92);
    set_x(50, 101);
    set_x(51, -16);
    set_x(52, -79);
    set_x(53, 84);
    set_x(54, -110);
    set_x(55, 2);
    set_x(56, -106);
    set_x(57, 84);
    set_x(58, 29);
    set_x(59, -29);
    set_x(60, -117);
    set_x(61, 42);
    set_x(62, -70);
    set_x(63, 107);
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
    set_x(0, -74);
    set_x(1, -120);
    set_x(2, 70);
    set_x(3, 54);
    set_x(4, -64);
    set_x(5, -32);
    set_x(6, -49);
    set_x(7, -1);
    set_x(8, -65);
    set_x(9, -33);
    set_x(10, 14);
    set_x(11, -16);
    set_x(12, -10);
    set_x(13, 8);
    set_x(14, -28);
    set_x(15, -39);
    set_x(16, -101);
    set_x(17, 107);
    set_x(18, -119);
    set_x(19, -50);
    set_x(20, 44);
    set_x(21, 103);
    set_x(22, 127);
    set_x(23, -63);
    set_x(24, 127);
    set_x(25, 88);
    set_x(26, -84);
    set_x(27, -34);
    set_x(28, -109);
    set_x(29, 107);
    set_x(30, -48);
    set_x(31, -126);
    set_x(32, 43);
    set_x(33, -39);
    set_x(34, 50);
    set_x(35, -106);
    set_x(36, -79);
    set_x(37, -57);
    set_x(38, 10);
    set_x(39, -25);
    set_x(40, -86);
    set_x(41, 22);
    set_x(42, -58);
    set_x(43, 81);
    set_x(44, 13);
    set_x(45, -2);
    set_x(46, -73);
    set_x(47, 69);
    set_x(48, -66);
    set_x(49, 2);
    set_x(50, 73);
    set_x(51, 16);
    set_x(52, -74);
    set_x(53, 57);
    set_x(54, -111);
    set_x(55, -82);
    set_x(56, 61);
    set_x(57, -20);
    set_x(58, -29);
    set_x(59, 46);
    set_x(60, -6);
    set_x(61, -63);
    set_x(62, -59);
    set_x(63, -99);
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
