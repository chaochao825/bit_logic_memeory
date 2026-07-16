`timescale 1ns/1ps
module tb_ft_c08_l20_v_t8_h45701075;
  localparam int XW = 8;
  localparam int ACCW = 32;
  localparam int N = 64;
  localparam int M = 16;
  logic signed [N*XW-1:0] i_x_flat;
  logic signed [M*ACCW-1:0] y_direct;
  logic signed [M*ACCW-1:0] y_pair;
  logic signed [M*ACCW-1:0] y_cse;

  ft_c08_l20_v_t8_h45701075_direct u_direct (
      .i_x_flat(i_x_flat),
      .o_y_flat(y_direct)
  );
  ft_c08_l20_v_t8_h45701075_copyneg u_pair (
      .i_x_flat(i_x_flat),
      .o_y_flat(y_pair)
  );
  ft_c08_l20_v_t8_h45701075_signed_cse u_cse (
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
            0: expected_y = -32'sd508;
            1: expected_y = 32'sd2032;
            2: expected_y = 32'sd1397;
            3: expected_y = 32'sd762;
            4: expected_y = -32'sd635;
            5: expected_y = -32'sd889;
            6: expected_y = -32'sd1016;
            7: expected_y = -32'sd254;
            8: expected_y = -32'sd1016;
            9: expected_y = 32'sd1270;
            10: expected_y = 32'sd254;
            11: expected_y = 32'sd254;
            12: expected_y = 32'sd381;
            13: expected_y = 32'sd381;
            14: expected_y = 32'sd381;
            15: expected_y = 32'sd508;
            default: expected_y = '0;
          endcase
        end
        2: begin
          case (row)
            0: expected_y = 32'sd512;
            1: expected_y = -32'sd2048;
            2: expected_y = -32'sd1408;
            3: expected_y = -32'sd768;
            4: expected_y = 32'sd640;
            5: expected_y = 32'sd896;
            6: expected_y = 32'sd1024;
            7: expected_y = 32'sd256;
            8: expected_y = 32'sd1024;
            9: expected_y = -32'sd1280;
            10: expected_y = -32'sd256;
            11: expected_y = -32'sd256;
            12: expected_y = -32'sd384;
            13: expected_y = -32'sd384;
            14: expected_y = -32'sd384;
            15: expected_y = -32'sd512;
            default: expected_y = '0;
          endcase
        end
        3: begin
          case (row)
            0: expected_y = 32'sd257;
            1: expected_y = -32'sd8;
            2: expected_y = -32'sd1408;
            3: expected_y = -32'sd258;
            4: expected_y = -32'sd125;
            5: expected_y = -32'sd124;
            6: expected_y = 32'sd4;
            7: expected_y = 32'sd256;
            8: expected_y = -32'sd1016;
            9: expected_y = 32'sd250;
            10: expected_y = 32'sd254;
            11: expected_y = 32'sd254;
            12: expected_y = 32'sd126;
            13: expected_y = 32'sd1911;
            14: expected_y = -32'sd894;
            15: expected_y = -32'sd257;
            default: expected_y = '0;
          endcase
        end
        4: begin
          case (row)
            0: expected_y = -32'sd59;
            1: expected_y = 32'sd57;
            2: expected_y = -32'sd65;
            3: expected_y = 32'sd2;
            4: expected_y = 32'sd93;
            5: expected_y = -32'sd259;
            6: expected_y = 32'sd0;
            7: expected_y = -32'sd6;
            8: expected_y = -32'sd6;
            9: expected_y = -32'sd133;
            10: expected_y = -32'sd156;
            11: expected_y = -32'sd57;
            12: expected_y = 32'sd120;
            13: expected_y = 32'sd61;
            14: expected_y = -32'sd6;
            15: expected_y = 32'sd137;
            default: expected_y = '0;
          endcase
        end
        5: begin
          case (row)
            0: expected_y = 32'sd191;
            1: expected_y = -32'sd495;
            2: expected_y = 32'sd824;
            3: expected_y = -32'sd285;
            4: expected_y = -32'sd231;
            5: expected_y = -32'sd422;
            6: expected_y = 32'sd34;
            7: expected_y = -32'sd290;
            8: expected_y = 32'sd392;
            9: expected_y = -32'sd204;
            10: expected_y = -32'sd646;
            11: expected_y = -32'sd95;
            12: expected_y = 32'sd629;
            13: expected_y = -32'sd202;
            14: expected_y = 32'sd329;
            15: expected_y = 32'sd131;
            default: expected_y = '0;
          endcase
        end
        6: begin
          case (row)
            0: expected_y = -32'sd147;
            1: expected_y = 32'sd561;
            2: expected_y = -32'sd246;
            3: expected_y = -32'sd534;
            4: expected_y = 32'sd128;
            5: expected_y = -32'sd759;
            6: expected_y = -32'sd633;
            7: expected_y = -32'sd720;
            8: expected_y = -32'sd571;
            9: expected_y = 32'sd773;
            10: expected_y = -32'sd228;
            11: expected_y = -32'sd362;
            12: expected_y = -32'sd514;
            13: expected_y = -32'sd211;
            14: expected_y = -32'sd412;
            15: expected_y = 32'sd510;
            default: expected_y = '0;
          endcase
        end
        7: begin
          case (row)
            0: expected_y = -32'sd245;
            1: expected_y = -32'sd261;
            2: expected_y = 32'sd77;
            3: expected_y = 32'sd87;
            4: expected_y = 32'sd600;
            5: expected_y = -32'sd826;
            6: expected_y = -32'sd564;
            7: expected_y = -32'sd667;
            8: expected_y = -32'sd176;
            9: expected_y = -32'sd7;
            10: expected_y = 32'sd312;
            11: expected_y = -32'sd659;
            12: expected_y = -32'sd1059;
            13: expected_y = 32'sd249;
            14: expected_y = 32'sd166;
            15: expected_y = -32'sd610;
            default: expected_y = '0;
          endcase
        end
        8: begin
          case (row)
            0: expected_y = 32'sd153;
            1: expected_y = -32'sd651;
            2: expected_y = -32'sd795;
            3: expected_y = 32'sd351;
            4: expected_y = 32'sd281;
            5: expected_y = -32'sd11;
            6: expected_y = 32'sd197;
            7: expected_y = 32'sd535;
            8: expected_y = 32'sd374;
            9: expected_y = -32'sd278;
            10: expected_y = -32'sd169;
            11: expected_y = 32'sd327;
            12: expected_y = 32'sd235;
            13: expected_y = -32'sd627;
            14: expected_y = 32'sd457;
            15: expected_y = -32'sd16;
            default: expected_y = '0;
          endcase
        end
        9: begin
          case (row)
            0: expected_y = 32'sd539;
            1: expected_y = 32'sd285;
            2: expected_y = 32'sd1148;
            3: expected_y = -32'sd425;
            4: expected_y = 32'sd403;
            5: expected_y = 32'sd819;
            6: expected_y = -32'sd152;
            7: expected_y = 32'sd293;
            8: expected_y = 32'sd482;
            9: expected_y = -32'sd213;
            10: expected_y = -32'sd178;
            11: expected_y = -32'sd456;
            12: expected_y = -32'sd296;
            13: expected_y = 32'sd664;
            14: expected_y = -32'sd568;
            15: expected_y = 32'sd403;
            default: expected_y = '0;
          endcase
        end
        10: begin
          case (row)
            0: expected_y = 32'sd459;
            1: expected_y = -32'sd694;
            2: expected_y = -32'sd112;
            3: expected_y = -32'sd141;
            4: expected_y = 32'sd146;
            5: expected_y = -32'sd532;
            6: expected_y = -32'sd68;
            7: expected_y = -32'sd271;
            8: expected_y = -32'sd420;
            9: expected_y = 32'sd114;
            10: expected_y = 32'sd815;
            11: expected_y = 32'sd819;
            12: expected_y = -32'sd36;
            13: expected_y = 32'sd132;
            14: expected_y = -32'sd715;
            15: expected_y = -32'sd233;
            default: expected_y = '0;
          endcase
        end
        11: begin
          case (row)
            0: expected_y = -32'sd219;
            1: expected_y = 32'sd381;
            2: expected_y = -32'sd330;
            3: expected_y = 32'sd223;
            4: expected_y = 32'sd294;
            5: expected_y = -32'sd192;
            6: expected_y = -32'sd535;
            7: expected_y = 32'sd45;
            8: expected_y = 32'sd499;
            9: expected_y = 32'sd1142;
            10: expected_y = -32'sd805;
            11: expected_y = 32'sd606;
            12: expected_y = 32'sd904;
            13: expected_y = 32'sd731;
            14: expected_y = -32'sd416;
            15: expected_y = 32'sd385;
            default: expected_y = '0;
          endcase
        end
        12: begin
          case (row)
            0: expected_y = 32'sd207;
            1: expected_y = 32'sd625;
            2: expected_y = 32'sd551;
            3: expected_y = -32'sd305;
            4: expected_y = -32'sd35;
            5: expected_y = 32'sd814;
            6: expected_y = 32'sd417;
            7: expected_y = 32'sd494;
            8: expected_y = -32'sd200;
            9: expected_y = -32'sd54;
            10: expected_y = 32'sd683;
            11: expected_y = 32'sd138;
            12: expected_y = 32'sd1088;
            13: expected_y = 32'sd207;
            14: expected_y = -32'sd616;
            15: expected_y = 32'sd201;
            default: expected_y = '0;
          endcase
        end
        13: begin
          case (row)
            0: expected_y = -32'sd611;
            1: expected_y = 32'sd1220;
            2: expected_y = 32'sd217;
            3: expected_y = 32'sd520;
            4: expected_y = -32'sd117;
            5: expected_y = 32'sd126;
            6: expected_y = -32'sd125;
            7: expected_y = 32'sd381;
            8: expected_y = 32'sd684;
            9: expected_y = -32'sd636;
            10: expected_y = 32'sd206;
            11: expected_y = -32'sd338;
            12: expected_y = 32'sd151;
            13: expected_y = 32'sd294;
            14: expected_y = -32'sd159;
            15: expected_y = 32'sd137;
            default: expected_y = '0;
          endcase
        end
        14: begin
          case (row)
            0: expected_y = 32'sd434;
            1: expected_y = -32'sd637;
            2: expected_y = -32'sd627;
            3: expected_y = 32'sd93;
            4: expected_y = 32'sd227;
            5: expected_y = -32'sd596;
            6: expected_y = 32'sd122;
            7: expected_y = 32'sd406;
            8: expected_y = -32'sd246;
            9: expected_y = -32'sd46;
            10: expected_y = -32'sd362;
            11: expected_y = -32'sd432;
            12: expected_y = -32'sd187;
            13: expected_y = 32'sd907;
            14: expected_y = -32'sd557;
            15: expected_y = 32'sd194;
            default: expected_y = '0;
          endcase
        end
        15: begin
          case (row)
            0: expected_y = 32'sd231;
            1: expected_y = 32'sd704;
            2: expected_y = 32'sd645;
            3: expected_y = -32'sd72;
            4: expected_y = -32'sd177;
            5: expected_y = -32'sd442;
            6: expected_y = -32'sd664;
            7: expected_y = 32'sd212;
            8: expected_y = -32'sd661;
            9: expected_y = 32'sd92;
            10: expected_y = -32'sd4;
            11: expected_y = 32'sd215;
            12: expected_y = 32'sd153;
            13: expected_y = 32'sd719;
            14: expected_y = 32'sd102;
            15: expected_y = 32'sd147;
            default: expected_y = '0;
          endcase
        end
        16: begin
          case (row)
            0: expected_y = 32'sd703;
            1: expected_y = 32'sd730;
            2: expected_y = -32'sd54;
            3: expected_y = -32'sd190;
            4: expected_y = 32'sd32;
            5: expected_y = 32'sd69;
            6: expected_y = 32'sd482;
            7: expected_y = 32'sd799;
            8: expected_y = -32'sd117;
            9: expected_y = -32'sd172;
            10: expected_y = 32'sd257;
            11: expected_y = -32'sd623;
            12: expected_y = 32'sd1550;
            13: expected_y = 32'sd50;
            14: expected_y = 32'sd105;
            15: expected_y = -32'sd540;
            default: expected_y = '0;
          endcase
        end
        17: begin
          case (row)
            0: expected_y = -32'sd462;
            1: expected_y = -32'sd730;
            2: expected_y = 32'sd593;
            3: expected_y = 32'sd799;
            4: expected_y = -32'sd162;
            5: expected_y = -32'sd237;
            6: expected_y = -32'sd212;
            7: expected_y = -32'sd619;
            8: expected_y = 32'sd725;
            9: expected_y = -32'sd128;
            10: expected_y = 32'sd454;
            11: expected_y = 32'sd116;
            12: expected_y = -32'sd9;
            13: expected_y = -32'sd1490;
            14: expected_y = -32'sd241;
            15: expected_y = -32'sd1083;
            default: expected_y = '0;
          endcase
        end
        18: begin
          case (row)
            0: expected_y = -32'sd257;
            1: expected_y = 32'sd47;
            2: expected_y = -32'sd410;
            3: expected_y = 32'sd912;
            4: expected_y = -32'sd212;
            5: expected_y = -32'sd525;
            6: expected_y = 32'sd844;
            7: expected_y = -32'sd305;
            8: expected_y = -32'sd550;
            9: expected_y = 32'sd88;
            10: expected_y = 32'sd961;
            11: expected_y = -32'sd92;
            12: expected_y = 32'sd653;
            13: expected_y = -32'sd556;
            14: expected_y = 32'sd391;
            15: expected_y = -32'sd599;
            default: expected_y = '0;
          endcase
        end
        19: begin
          case (row)
            0: expected_y = -32'sd90;
            1: expected_y = -32'sd698;
            2: expected_y = 32'sd543;
            3: expected_y = -32'sd534;
            4: expected_y = -32'sd971;
            5: expected_y = 32'sd58;
            6: expected_y = 32'sd214;
            7: expected_y = -32'sd206;
            8: expected_y = 32'sd360;
            9: expected_y = 32'sd111;
            10: expected_y = -32'sd64;
            11: expected_y = 32'sd787;
            12: expected_y = 32'sd739;
            13: expected_y = -32'sd972;
            14: expected_y = 32'sd596;
            15: expected_y = -32'sd53;
            default: expected_y = '0;
          endcase
        end
        20: begin
          case (row)
            0: expected_y = -32'sd374;
            1: expected_y = -32'sd658;
            2: expected_y = 32'sd164;
            3: expected_y = -32'sd285;
            4: expected_y = 32'sd27;
            5: expected_y = -32'sd128;
            6: expected_y = 32'sd273;
            7: expected_y = -32'sd290;
            8: expected_y = -32'sd671;
            9: expected_y = 32'sd434;
            10: expected_y = -32'sd55;
            11: expected_y = 32'sd113;
            12: expected_y = -32'sd329;
            13: expected_y = -32'sd331;
            14: expected_y = -32'sd632;
            15: expected_y = -32'sd771;
            default: expected_y = '0;
          endcase
        end
        21: begin
          case (row)
            0: expected_y = -32'sd1144;
            1: expected_y = -32'sd179;
            2: expected_y = 32'sd156;
            3: expected_y = 32'sd416;
            4: expected_y = -32'sd43;
            5: expected_y = -32'sd392;
            6: expected_y = -32'sd698;
            7: expected_y = 32'sd13;
            8: expected_y = 32'sd110;
            9: expected_y = -32'sd357;
            10: expected_y = -32'sd286;
            11: expected_y = 32'sd141;
            12: expected_y = 32'sd104;
            13: expected_y = -32'sd364;
            14: expected_y = -32'sd98;
            15: expected_y = -32'sd21;
            default: expected_y = '0;
          endcase
        end
        22: begin
          case (row)
            0: expected_y = -32'sd62;
            1: expected_y = 32'sd1074;
            2: expected_y = 32'sd451;
            3: expected_y = -32'sd367;
            4: expected_y = 32'sd166;
            5: expected_y = 32'sd182;
            6: expected_y = -32'sd1104;
            7: expected_y = 32'sd63;
            8: expected_y = -32'sd155;
            9: expected_y = -32'sd89;
            10: expected_y = 32'sd78;
            11: expected_y = 32'sd482;
            12: expected_y = -32'sd5;
            13: expected_y = 32'sd33;
            14: expected_y = 32'sd652;
            15: expected_y = -32'sd376;
            default: expected_y = '0;
          endcase
        end
        23: begin
          case (row)
            0: expected_y = -32'sd524;
            1: expected_y = -32'sd245;
            2: expected_y = 32'sd87;
            3: expected_y = 32'sd293;
            4: expected_y = -32'sd29;
            5: expected_y = 32'sd409;
            6: expected_y = -32'sd388;
            7: expected_y = 32'sd77;
            8: expected_y = 32'sd978;
            9: expected_y = -32'sd264;
            10: expected_y = -32'sd108;
            11: expected_y = -32'sd47;
            12: expected_y = 32'sd222;
            13: expected_y = 32'sd898;
            14: expected_y = 32'sd315;
            15: expected_y = -32'sd1007;
            default: expected_y = '0;
          endcase
        end
        24: begin
          case (row)
            0: expected_y = -32'sd150;
            1: expected_y = 32'sd316;
            2: expected_y = -32'sd395;
            3: expected_y = -32'sd645;
            4: expected_y = 32'sd33;
            5: expected_y = 32'sd114;
            6: expected_y = 32'sd724;
            7: expected_y = 32'sd542;
            8: expected_y = 32'sd416;
            9: expected_y = 32'sd361;
            10: expected_y = -32'sd6;
            11: expected_y = -32'sd33;
            12: expected_y = -32'sd4;
            13: expected_y = -32'sd490;
            14: expected_y = 32'sd188;
            15: expected_y = -32'sd590;
            default: expected_y = '0;
          endcase
        end
        25: begin
          case (row)
            0: expected_y = 32'sd21;
            1: expected_y = -32'sd69;
            2: expected_y = 32'sd805;
            3: expected_y = -32'sd392;
            4: expected_y = -32'sd7;
            5: expected_y = -32'sd89;
            6: expected_y = 32'sd757;
            7: expected_y = 32'sd1084;
            8: expected_y = 32'sd39;
            9: expected_y = 32'sd1058;
            10: expected_y = 32'sd356;
            11: expected_y = 32'sd504;
            12: expected_y = 32'sd1202;
            13: expected_y = -32'sd215;
            14: expected_y = -32'sd394;
            15: expected_y = -32'sd273;
            default: expected_y = '0;
          endcase
        end
        26: begin
          case (row)
            0: expected_y = -32'sd760;
            1: expected_y = -32'sd36;
            2: expected_y = -32'sd793;
            3: expected_y = 32'sd210;
            4: expected_y = 32'sd530;
            5: expected_y = 32'sd352;
            6: expected_y = -32'sd443;
            7: expected_y = 32'sd584;
            8: expected_y = -32'sd95;
            9: expected_y = 32'sd40;
            10: expected_y = -32'sd651;
            11: expected_y = -32'sd422;
            12: expected_y = -32'sd365;
            13: expected_y = 32'sd787;
            14: expected_y = -32'sd148;
            15: expected_y = 32'sd749;
            default: expected_y = '0;
          endcase
        end
        27: begin
          case (row)
            0: expected_y = -32'sd415;
            1: expected_y = -32'sd75;
            2: expected_y = 32'sd90;
            3: expected_y = -32'sd510;
            4: expected_y = -32'sd144;
            5: expected_y = 32'sd11;
            6: expected_y = 32'sd171;
            7: expected_y = -32'sd274;
            8: expected_y = -32'sd212;
            9: expected_y = 32'sd693;
            10: expected_y = -32'sd360;
            11: expected_y = -32'sd435;
            12: expected_y = -32'sd33;
            13: expected_y = 32'sd810;
            14: expected_y = -32'sd208;
            15: expected_y = -32'sd570;
            default: expected_y = '0;
          endcase
        end
        28: begin
          case (row)
            0: expected_y = 32'sd138;
            1: expected_y = 32'sd226;
            2: expected_y = 32'sd173;
            3: expected_y = -32'sd1;
            4: expected_y = -32'sd220;
            5: expected_y = 32'sd652;
            6: expected_y = 32'sd326;
            7: expected_y = -32'sd88;
            8: expected_y = 32'sd677;
            9: expected_y = 32'sd46;
            10: expected_y = -32'sd871;
            11: expected_y = -32'sd40;
            12: expected_y = -32'sd44;
            13: expected_y = 32'sd532;
            14: expected_y = -32'sd791;
            15: expected_y = 32'sd33;
            default: expected_y = '0;
          endcase
        end
        29: begin
          case (row)
            0: expected_y = 32'sd205;
            1: expected_y = 32'sd192;
            2: expected_y = -32'sd108;
            3: expected_y = 32'sd55;
            4: expected_y = -32'sd795;
            5: expected_y = -32'sd682;
            6: expected_y = 32'sd490;
            7: expected_y = -32'sd614;
            8: expected_y = -32'sd556;
            9: expected_y = 32'sd263;
            10: expected_y = 32'sd92;
            11: expected_y = -32'sd515;
            12: expected_y = -32'sd219;
            13: expected_y = -32'sd440;
            14: expected_y = 32'sd213;
            15: expected_y = -32'sd618;
            default: expected_y = '0;
          endcase
        end
        30: begin
          case (row)
            0: expected_y = -32'sd465;
            1: expected_y = 32'sd114;
            2: expected_y = -32'sd89;
            3: expected_y = 32'sd683;
            4: expected_y = 32'sd48;
            5: expected_y = -32'sd802;
            6: expected_y = -32'sd80;
            7: expected_y = -32'sd50;
            8: expected_y = -32'sd317;
            9: expected_y = -32'sd424;
            10: expected_y = -32'sd2;
            11: expected_y = 32'sd110;
            12: expected_y = -32'sd264;
            13: expected_y = -32'sd222;
            14: expected_y = -32'sd15;
            15: expected_y = 32'sd597;
            default: expected_y = '0;
          endcase
        end
        31: begin
          case (row)
            0: expected_y = -32'sd531;
            1: expected_y = -32'sd424;
            2: expected_y = -32'sd199;
            3: expected_y = 32'sd240;
            4: expected_y = 32'sd198;
            5: expected_y = -32'sd123;
            6: expected_y = -32'sd223;
            7: expected_y = -32'sd411;
            8: expected_y = 32'sd450;
            9: expected_y = 32'sd296;
            10: expected_y = -32'sd325;
            11: expected_y = 32'sd679;
            12: expected_y = -32'sd467;
            13: expected_y = 32'sd213;
            14: expected_y = -32'sd97;
            15: expected_y = 32'sd361;
            default: expected_y = '0;
          endcase
        end
        32: begin
          case (row)
            0: expected_y = -32'sd107;
            1: expected_y = -32'sd32;
            2: expected_y = -32'sd310;
            3: expected_y = -32'sd885;
            4: expected_y = -32'sd299;
            5: expected_y = 32'sd497;
            6: expected_y = 32'sd44;
            7: expected_y = -32'sd280;
            8: expected_y = -32'sd348;
            9: expected_y = 32'sd3;
            10: expected_y = 32'sd115;
            11: expected_y = 32'sd197;
            12: expected_y = -32'sd654;
            13: expected_y = -32'sd703;
            14: expected_y = -32'sd512;
            15: expected_y = 32'sd973;
            default: expected_y = '0;
          endcase
        end
        33: begin
          case (row)
            0: expected_y = 32'sd48;
            1: expected_y = 32'sd583;
            2: expected_y = -32'sd108;
            3: expected_y = -32'sd364;
            4: expected_y = -32'sd170;
            5: expected_y = 32'sd933;
            6: expected_y = 32'sd1213;
            7: expected_y = 32'sd1168;
            8: expected_y = 32'sd219;
            9: expected_y = 32'sd223;
            10: expected_y = 32'sd97;
            11: expected_y = -32'sd49;
            12: expected_y = 32'sd529;
            13: expected_y = 32'sd502;
            14: expected_y = 32'sd412;
            15: expected_y = 32'sd508;
            default: expected_y = '0;
          endcase
        end
        34: begin
          case (row)
            0: expected_y = -32'sd250;
            1: expected_y = 32'sd603;
            2: expected_y = 32'sd392;
            3: expected_y = -32'sd382;
            4: expected_y = -32'sd551;
            5: expected_y = -32'sd279;
            6: expected_y = -32'sd460;
            7: expected_y = -32'sd1189;
            8: expected_y = 32'sd86;
            9: expected_y = -32'sd375;
            10: expected_y = -32'sd181;
            11: expected_y = 32'sd425;
            12: expected_y = -32'sd165;
            13: expected_y = -32'sd322;
            14: expected_y = -32'sd1565;
            15: expected_y = 32'sd196;
            default: expected_y = '0;
          endcase
        end
        35: begin
          case (row)
            0: expected_y = 32'sd617;
            1: expected_y = 32'sd167;
            2: expected_y = -32'sd301;
            3: expected_y = -32'sd765;
            4: expected_y = -32'sd248;
            5: expected_y = -32'sd747;
            6: expected_y = -32'sd974;
            7: expected_y = -32'sd791;
            8: expected_y = -32'sd870;
            9: expected_y = 32'sd688;
            10: expected_y = -32'sd138;
            11: expected_y = 32'sd586;
            12: expected_y = 32'sd110;
            13: expected_y = 32'sd295;
            14: expected_y = -32'sd883;
            15: expected_y = 32'sd631;
            default: expected_y = '0;
          endcase
        end
        36: begin
          case (row)
            0: expected_y = -32'sd129;
            1: expected_y = 32'sd502;
            2: expected_y = -32'sd149;
            3: expected_y = 32'sd54;
            4: expected_y = -32'sd43;
            5: expected_y = 32'sd289;
            6: expected_y = -32'sd92;
            7: expected_y = -32'sd332;
            8: expected_y = -32'sd923;
            9: expected_y = -32'sd996;
            10: expected_y = 32'sd513;
            11: expected_y = -32'sd276;
            12: expected_y = -32'sd1066;
            13: expected_y = 32'sd111;
            14: expected_y = 32'sd591;
            15: expected_y = 32'sd1159;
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
    set_x(21, -99);
    set_x(22, -59);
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
    set_x(49, 97);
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
    set_x(60, 63);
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
    set_x(0, -102);
    set_x(1, -119);
    set_x(2, 57);
    set_x(3, -45);
    set_x(4, -100);
    set_x(5, -89);
    set_x(6, 46);
    set_x(7, 105);
    set_x(8, -122);
    set_x(9, 95);
    set_x(10, 17);
    set_x(11, -103);
    set_x(12, 95);
    set_x(13, 109);
    set_x(14, -14);
    set_x(15, -73);
    set_x(16, 35);
    set_x(17, -8);
    set_x(18, -91);
    set_x(19, 56);
    set_x(20, 45);
    set_x(21, -79);
    set_x(22, -47);
    set_x(23, 13);
    set_x(24, -72);
    set_x(25, -29);
    set_x(26, -52);
    set_x(27, 104);
    set_x(28, 94);
    set_x(29, 54);
    set_x(30, -128);
    set_x(31, 50);
    set_x(32, 49);
    set_x(33, -81);
    set_x(34, 20);
    set_x(35, 118);
    set_x(36, 32);
    set_x(37, -10);
    set_x(38, 54);
    set_x(39, -40);
    set_x(40, -10);
    set_x(41, 112);
    set_x(42, -86);
    set_x(43, -116);
    set_x(44, 56);
    set_x(45, 68);
    set_x(46, -101);
    set_x(47, 103);
    set_x(48, -92);
    set_x(49, 39);
    set_x(50, 116);
    set_x(51, 97);
    set_x(52, -45);
    set_x(53, -18);
    set_x(54, 113);
    set_x(55, 50);
    set_x(56, -101);
    set_x(57, 98);
    set_x(58, 20);
    set_x(59, 16);
    set_x(60, 1);
    set_x(61, -76);
    set_x(62, -40);
    set_x(63, 54);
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
    set_x(0, 102);
    set_x(1, 90);
    set_x(2, 34);
    set_x(3, 116);
    set_x(4, 23);
    set_x(5, 6);
    set_x(6, 0);
    set_x(7, 57);
    set_x(8, 76);
    set_x(9, -76);
    set_x(10, -29);
    set_x(11, -68);
    set_x(12, 10);
    set_x(13, 4);
    set_x(14, -1);
    set_x(15, -41);
    set_x(16, 41);
    set_x(17, 12);
    set_x(18, 84);
    set_x(19, -19);
    set_x(20, -41);
    set_x(21, -73);
    set_x(22, -50);
    set_x(23, -78);
    set_x(24, 94);
    set_x(25, 101);
    set_x(26, -25);
    set_x(27, -119);
    set_x(28, -63);
    set_x(29, 23);
    set_x(30, 52);
    set_x(31, 77);
    set_x(32, -111);
    set_x(33, -42);
    set_x(34, 122);
    set_x(35, 113);
    set_x(36, 111);
    set_x(37, -66);
    set_x(38, 93);
    set_x(39, 63);
    set_x(40, -121);
    set_x(41, -56);
    set_x(42, 24);
    set_x(43, 43);
    set_x(44, 8);
    set_x(45, 74);
    set_x(46, -97);
    set_x(47, -26);
    set_x(48, 25);
    set_x(49, -52);
    set_x(50, -61);
    set_x(51, 77);
    set_x(52, -50);
    set_x(53, -72);
    set_x(54, 29);
    set_x(55, -70);
    set_x(56, 12);
    set_x(57, 72);
    set_x(58, 71);
    set_x(59, -22);
    set_x(60, 97);
    set_x(61, 99);
    set_x(62, -19);
    set_x(63, 5);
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
    set_x(0, -81);
    set_x(1, -69);
    set_x(2, -118);
    set_x(3, -20);
    set_x(4, 27);
    set_x(5, -62);
    set_x(6, -4);
    set_x(7, -126);
    set_x(8, -87);
    set_x(9, -6);
    set_x(10, -127);
    set_x(11, -66);
    set_x(12, -44);
    set_x(13, 118);
    set_x(14, -77);
    set_x(15, 114);
    set_x(16, -92);
    set_x(17, 35);
    set_x(18, 33);
    set_x(19, -5);
    set_x(20, -35);
    set_x(21, -96);
    set_x(22, -109);
    set_x(23, 109);
    set_x(24, -4);
    set_x(25, 110);
    set_x(26, -80);
    set_x(27, 105);
    set_x(28, -12);
    set_x(29, -104);
    set_x(30, 108);
    set_x(31, -45);
    set_x(32, 60);
    set_x(33, -62);
    set_x(34, 74);
    set_x(35, 94);
    set_x(36, -93);
    set_x(37, -99);
    set_x(38, -2);
    set_x(39, -15);
    set_x(40, 73);
    set_x(41, 18);
    set_x(42, 74);
    set_x(43, -31);
    set_x(44, -2);
    set_x(45, 105);
    set_x(46, -93);
    set_x(47, 74);
    set_x(48, -79);
    set_x(49, -71);
    set_x(50, 2);
    set_x(51, 122);
    set_x(52, 120);
    set_x(53, -62);
    set_x(54, -65);
    set_x(55, -122);
    set_x(56, 108);
    set_x(57, -67);
    set_x(58, -71);
    set_x(59, -36);
    set_x(60, 97);
    set_x(61, 29);
    set_x(62, 12);
    set_x(63, 44);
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
    set_x(0, -90);
    set_x(1, 127);
    set_x(2, -56);
    set_x(3, 77);
    set_x(4, 96);
    set_x(5, -91);
    set_x(6, 19);
    set_x(7, 31);
    set_x(8, -87);
    set_x(9, 76);
    set_x(10, -9);
    set_x(11, -1);
    set_x(12, -113);
    set_x(13, 6);
    set_x(14, -15);
    set_x(15, 23);
    set_x(16, 49);
    set_x(17, -78);
    set_x(18, -36);
    set_x(19, -37);
    set_x(20, 75);
    set_x(21, -51);
    set_x(22, -1);
    set_x(23, -72);
    set_x(24, -119);
    set_x(25, 65);
    set_x(26, 95);
    set_x(27, 9);
    set_x(28, 108);
    set_x(29, 22);
    set_x(30, -107);
    set_x(31, -18);
    set_x(32, -82);
    set_x(33, -65);
    set_x(34, -119);
    set_x(35, -92);
    set_x(36, -99);
    set_x(37, -93);
    set_x(38, -92);
    set_x(39, -88);
    set_x(40, 8);
    set_x(41, 34);
    set_x(42, 43);
    set_x(43, -101);
    set_x(44, -92);
    set_x(45, 57);
    set_x(46, -44);
    set_x(47, 81);
    set_x(48, -23);
    set_x(49, 16);
    set_x(50, 30);
    set_x(51, -99);
    set_x(52, 79);
    set_x(53, -2);
    set_x(54, -61);
    set_x(55, -54);
    set_x(56, 87);
    set_x(57, -26);
    set_x(58, -50);
    set_x(59, -98);
    set_x(60, -77);
    set_x(61, -85);
    set_x(62, -61);
    set_x(63, 76);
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
    set_x(0, -8);
    set_x(1, 76);
    set_x(2, -45);
    set_x(3, -108);
    set_x(4, -57);
    set_x(5, 72);
    set_x(6, -99);
    set_x(7, -70);
    set_x(8, 19);
    set_x(9, -36);
    set_x(10, 27);
    set_x(11, -115);
    set_x(12, -68);
    set_x(13, -4);
    set_x(14, -109);
    set_x(15, 46);
    set_x(16, -72);
    set_x(17, -106);
    set_x(18, 76);
    set_x(19, 34);
    set_x(20, -121);
    set_x(21, 73);
    set_x(22, -36);
    set_x(23, -127);
    set_x(24, -2);
    set_x(25, 15);
    set_x(26, -123);
    set_x(27, 61);
    set_x(28, -63);
    set_x(29, -42);
    set_x(30, -42);
    set_x(31, -65);
    set_x(32, -74);
    set_x(33, 54);
    set_x(34, 47);
    set_x(35, 27);
    set_x(36, 123);
    set_x(37, 96);
    set_x(38, 33);
    set_x(39, 119);
    set_x(40, -84);
    set_x(41, -105);
    set_x(42, -88);
    set_x(43, 85);
    set_x(44, 124);
    set_x(45, 120);
    set_x(46, 127);
    set_x(47, -112);
    set_x(48, -92);
    set_x(49, -54);
    set_x(50, 112);
    set_x(51, -22);
    set_x(52, -2);
    set_x(53, -101);
    set_x(54, 120);
    set_x(55, 26);
    set_x(56, -71);
    set_x(57, -117);
    set_x(58, 72);
    set_x(59, 46);
    set_x(60, 10);
    set_x(61, 6);
    set_x(62, 5);
    set_x(63, -121);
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
    set_x(0, 0);
    set_x(1, 4);
    set_x(2, 10);
    set_x(3, 0);
    set_x(4, -22);
    set_x(5, 4);
    set_x(6, 1);
    set_x(7, -100);
    set_x(8, -118);
    set_x(9, -41);
    set_x(10, -107);
    set_x(11, -91);
    set_x(12, -39);
    set_x(13, -26);
    set_x(14, 121);
    set_x(15, -32);
    set_x(16, 30);
    set_x(17, -108);
    set_x(18, -103);
    set_x(19, 111);
    set_x(20, 108);
    set_x(21, -79);
    set_x(22, 94);
    set_x(23, 98);
    set_x(24, -11);
    set_x(25, -16);
    set_x(26, 11);
    set_x(27, -45);
    set_x(28, -4);
    set_x(29, 32);
    set_x(30, 63);
    set_x(31, -106);
    set_x(32, -67);
    set_x(33, 115);
    set_x(34, 58);
    set_x(35, -60);
    set_x(36, -60);
    set_x(37, -8);
    set_x(38, -29);
    set_x(39, 87);
    set_x(40, 95);
    set_x(41, -52);
    set_x(42, 12);
    set_x(43, 88);
    set_x(44, -19);
    set_x(45, 123);
    set_x(46, 23);
    set_x(47, -12);
    set_x(48, -17);
    set_x(49, -106);
    set_x(50, 18);
    set_x(51, -53);
    set_x(52, 91);
    set_x(53, 33);
    set_x(54, -11);
    set_x(55, 46);
    set_x(56, 111);
    set_x(57, 55);
    set_x(58, 72);
    set_x(59, -18);
    set_x(60, 71);
    set_x(61, 34);
    set_x(62, -108);
    set_x(63, 7);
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
    set_x(0, -82);
    set_x(1, 109);
    set_x(2, -68);
    set_x(3, 16);
    set_x(4, 9);
    set_x(5, -59);
    set_x(6, -58);
    set_x(7, 44);
    set_x(8, -28);
    set_x(9, -33);
    set_x(10, -9);
    set_x(11, -53);
    set_x(12, -10);
    set_x(13, -81);
    set_x(14, -63);
    set_x(15, -117);
    set_x(16, 28);
    set_x(17, -15);
    set_x(18, 102);
    set_x(19, -81);
    set_x(20, 57);
    set_x(21, 94);
    set_x(22, 36);
    set_x(23, -29);
    set_x(24, -22);
    set_x(25, 86);
    set_x(26, 105);
    set_x(27, -32);
    set_x(28, -86);
    set_x(29, 22);
    set_x(30, 40);
    set_x(31, -73);
    set_x(32, 84);
    set_x(33, 62);
    set_x(34, 106);
    set_x(35, -2);
    set_x(36, 23);
    set_x(37, -54);
    set_x(38, 127);
    set_x(39, 119);
    set_x(40, -128);
    set_x(41, 38);
    set_x(42, -31);
    set_x(43, -25);
    set_x(44, 42);
    set_x(45, 3);
    set_x(46, -66);
    set_x(47, -35);
    set_x(48, 77);
    set_x(49, 74);
    set_x(50, 8);
    set_x(51, -109);
    set_x(52, -104);
    set_x(53, 94);
    set_x(54, 87);
    set_x(55, 72);
    set_x(56, 10);
    set_x(57, 113);
    set_x(58, -23);
    set_x(59, -122);
    set_x(60, 97);
    set_x(61, -59);
    set_x(62, 44);
    set_x(63, -122);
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
    set_x(0, 114);
    set_x(1, 34);
    set_x(2, 101);
    set_x(3, 32);
    set_x(4, 12);
    set_x(5, -125);
    set_x(6, 90);
    set_x(7, -61);
    set_x(8, 14);
    set_x(9, -31);
    set_x(10, -60);
    set_x(11, -117);
    set_x(12, 7);
    set_x(13, 9);
    set_x(14, 48);
    set_x(15, 1);
    set_x(16, 110);
    set_x(17, -124);
    set_x(18, 107);
    set_x(19, -121);
    set_x(20, -122);
    set_x(21, 36);
    set_x(22, 34);
    set_x(23, 29);
    set_x(24, -92);
    set_x(25, -122);
    set_x(26, 31);
    set_x(27, 67);
    set_x(28, -65);
    set_x(29, -16);
    set_x(30, -115);
    set_x(31, 105);
    set_x(32, -50);
    set_x(33, -70);
    set_x(34, 11);
    set_x(35, 117);
    set_x(36, -17);
    set_x(37, 79);
    set_x(38, 82);
    set_x(39, -72);
    set_x(40, -18);
    set_x(41, 53);
    set_x(42, -92);
    set_x(43, 8);
    set_x(44, 48);
    set_x(45, -116);
    set_x(46, 3);
    set_x(47, 32);
    set_x(48, 30);
    set_x(49, 74);
    set_x(50, -28);
    set_x(51, 69);
    set_x(52, -91);
    set_x(53, 46);
    set_x(54, 79);
    set_x(55, 15);
    set_x(56, -98);
    set_x(57, -79);
    set_x(58, -20);
    set_x(59, -28);
    set_x(60, 76);
    set_x(61, 9);
    set_x(62, -57);
    set_x(63, -105);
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
    set_x(0, -54);
    set_x(1, 114);
    set_x(2, 2);
    set_x(3, 124);
    set_x(4, 107);
    set_x(5, -103);
    set_x(6, -76);
    set_x(7, -64);
    set_x(8, -37);
    set_x(9, 93);
    set_x(10, 48);
    set_x(11, -114);
    set_x(12, -60);
    set_x(13, 65);
    set_x(14, 6);
    set_x(15, 122);
    set_x(16, -26);
    set_x(17, 37);
    set_x(18, -28);
    set_x(19, 53);
    set_x(20, 107);
    set_x(21, 107);
    set_x(22, -55);
    set_x(23, 33);
    set_x(24, -126);
    set_x(25, -23);
    set_x(26, 22);
    set_x(27, -31);
    set_x(28, 110);
    set_x(29, 76);
    set_x(30, -11);
    set_x(31, 80);
    set_x(32, -78);
    set_x(33, 67);
    set_x(34, -78);
    set_x(35, 81);
    set_x(36, -128);
    set_x(37, -19);
    set_x(38, 31);
    set_x(39, 113);
    set_x(40, 95);
    set_x(41, -126);
    set_x(42, -118);
    set_x(43, 16);
    set_x(44, 21);
    set_x(45, 105);
    set_x(46, -113);
    set_x(47, -126);
    set_x(48, 19);
    set_x(49, 73);
    set_x(50, -88);
    set_x(51, -92);
    set_x(52, 116);
    set_x(53, 80);
    set_x(54, -46);
    set_x(55, 127);
    set_x(56, 40);
    set_x(57, -64);
    set_x(58, 67);
    set_x(59, -32);
    set_x(60, -106);
    set_x(61, 36);
    set_x(62, -114);
    set_x(63, 115);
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
    set_x(0, -103);
    set_x(1, 62);
    set_x(2, -76);
    set_x(3, 92);
    set_x(4, 77);
    set_x(5, -70);
    set_x(6, -51);
    set_x(7, 28);
    set_x(8, 23);
    set_x(9, -109);
    set_x(10, 125);
    set_x(11, -63);
    set_x(12, 37);
    set_x(13, -55);
    set_x(14, 52);
    set_x(15, -27);
    set_x(16, -127);
    set_x(17, -121);
    set_x(18, -103);
    set_x(19, -18);
    set_x(20, 99);
    set_x(21, -95);
    set_x(22, 106);
    set_x(23, -68);
    set_x(24, -87);
    set_x(25, -71);
    set_x(26, 114);
    set_x(27, 1);
    set_x(28, -113);
    set_x(29, -128);
    set_x(30, -55);
    set_x(31, -33);
    set_x(32, 62);
    set_x(33, 104);
    set_x(34, 42);
    set_x(35, 68);
    set_x(36, -6);
    set_x(37, 28);
    set_x(38, 58);
    set_x(39, -88);
    set_x(40, -20);
    set_x(41, -23);
    set_x(42, 125);
    set_x(43, 94);
    set_x(44, -115);
    set_x(45, -10);
    set_x(46, -105);
    set_x(47, 92);
    set_x(48, 66);
    set_x(49, 21);
    set_x(50, -117);
    set_x(51, -22);
    set_x(52, 125);
    set_x(53, -63);
    set_x(54, 96);
    set_x(55, 41);
    set_x(56, 87);
    set_x(57, 22);
    set_x(58, -87);
    set_x(59, -42);
    set_x(60, 31);
    set_x(61, 12);
    set_x(62, 17);
    set_x(63, 72);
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
    set_x(0, -29);
    set_x(1, -118);
    set_x(2, -30);
    set_x(3, 75);
    set_x(4, -122);
    set_x(5, 41);
    set_x(6, 19);
    set_x(7, 16);
    set_x(8, 69);
    set_x(9, 63);
    set_x(10, -86);
    set_x(11, 71);
    set_x(12, 82);
    set_x(13, 69);
    set_x(14, 42);
    set_x(15, 69);
    set_x(16, 39);
    set_x(17, 59);
    set_x(18, -48);
    set_x(19, 16);
    set_x(20, 98);
    set_x(21, 45);
    set_x(22, -49);
    set_x(23, 104);
    set_x(24, 30);
    set_x(25, -119);
    set_x(26, -18);
    set_x(27, 2);
    set_x(28, -107);
    set_x(29, 36);
    set_x(30, 103);
    set_x(31, 34);
    set_x(32, -45);
    set_x(33, 15);
    set_x(34, 88);
    set_x(35, -125);
    set_x(36, 119);
    set_x(37, 39);
    set_x(38, 79);
    set_x(39, 125);
    set_x(40, 63);
    set_x(41, -37);
    set_x(42, 121);
    set_x(43, 112);
    set_x(44, 52);
    set_x(45, 40);
    set_x(46, 80);
    set_x(47, -106);
    set_x(48, 11);
    set_x(49, 89);
    set_x(50, 68);
    set_x(51, -68);
    set_x(52, -9);
    set_x(53, 106);
    set_x(54, -24);
    set_x(55, 124);
    set_x(56, -23);
    set_x(57, -14);
    set_x(58, -128);
    set_x(59, 48);
    set_x(60, 91);
    set_x(61, -9);
    set_x(62, -18);
    set_x(63, -110);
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
    set_x(0, -13);
    set_x(1, 84);
    set_x(2, -95);
    set_x(3, -114);
    set_x(4, -60);
    set_x(5, -94);
    set_x(6, 75);
    set_x(7, 65);
    set_x(8, 82);
    set_x(9, -41);
    set_x(10, -113);
    set_x(11, -85);
    set_x(12, -21);
    set_x(13, 23);
    set_x(14, -126);
    set_x(15, -3);
    set_x(16, 26);
    set_x(17, -101);
    set_x(18, 114);
    set_x(19, -120);
    set_x(20, 91);
    set_x(21, 75);
    set_x(22, -92);
    set_x(23, -31);
    set_x(24, -88);
    set_x(25, 20);
    set_x(26, -30);
    set_x(27, -104);
    set_x(28, 125);
    set_x(29, -71);
    set_x(30, -116);
    set_x(31, 85);
    set_x(32, -119);
    set_x(33, 70);
    set_x(34, 3);
    set_x(35, -31);
    set_x(36, 16);
    set_x(37, 42);
    set_x(38, -100);
    set_x(39, -100);
    set_x(40, 7);
    set_x(41, -4);
    set_x(42, 3);
    set_x(43, 5);
    set_x(44, -117);
    set_x(45, -121);
    set_x(46, -117);
    set_x(47, 81);
    set_x(48, 108);
    set_x(49, 95);
    set_x(50, 98);
    set_x(51, 83);
    set_x(52, -39);
    set_x(53, -49);
    set_x(54, -112);
    set_x(55, 127);
    set_x(56, -9);
    set_x(57, -22);
    set_x(58, -96);
    set_x(59, -51);
    set_x(60, 109);
    set_x(61, -124);
    set_x(62, -63);
    set_x(63, 40);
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
    set_x(0, -69);
    set_x(1, 87);
    set_x(2, 121);
    set_x(3, -128);
    set_x(4, -55);
    set_x(5, 97);
    set_x(6, -20);
    set_x(7, 10);
    set_x(8, 23);
    set_x(9, -100);
    set_x(10, -6);
    set_x(11, -71);
    set_x(12, -33);
    set_x(13, 3);
    set_x(14, 64);
    set_x(15, 37);
    set_x(16, -92);
    set_x(17, -103);
    set_x(18, 94);
    set_x(19, -118);
    set_x(20, 63);
    set_x(21, -91);
    set_x(22, 2);
    set_x(23, 116);
    set_x(24, -74);
    set_x(25, 124);
    set_x(26, -117);
    set_x(27, 119);
    set_x(28, 125);
    set_x(29, -33);
    set_x(30, -102);
    set_x(31, 2);
    set_x(32, -75);
    set_x(33, -121);
    set_x(34, 108);
    set_x(35, -67);
    set_x(36, 119);
    set_x(37, 62);
    set_x(38, -123);
    set_x(39, 60);
    set_x(40, 75);
    set_x(41, 111);
    set_x(42, -90);
    set_x(43, -108);
    set_x(44, 20);
    set_x(45, 56);
    set_x(46, -92);
    set_x(47, 23);
    set_x(48, -108);
    set_x(49, -96);
    set_x(50, -128);
    set_x(51, 78);
    set_x(52, 76);
    set_x(53, -104);
    set_x(54, -106);
    set_x(55, -100);
    set_x(56, -73);
    set_x(57, 86);
    set_x(58, 65);
    set_x(59, 123);
    set_x(60, -53);
    set_x(61, 68);
    set_x(62, -115);
    set_x(63, -38);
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
    set_x(0, -99);
    set_x(1, 1);
    set_x(2, 29);
    set_x(3, -37);
    set_x(4, -128);
    set_x(5, -109);
    set_x(6, 11);
    set_x(7, -24);
    set_x(8, 85);
    set_x(9, 16);
    set_x(10, 92);
    set_x(11, 15);
    set_x(12, 29);
    set_x(13, -106);
    set_x(14, -108);
    set_x(15, -64);
    set_x(16, -125);
    set_x(17, 115);
    set_x(18, -32);
    set_x(19, -38);
    set_x(20, 92);
    set_x(21, -11);
    set_x(22, -99);
    set_x(23, 84);
    set_x(24, 120);
    set_x(25, -103);
    set_x(26, -31);
    set_x(27, 68);
    set_x(28, 121);
    set_x(29, -93);
    set_x(30, -3);
    set_x(31, -84);
    set_x(32, 27);
    set_x(33, 63);
    set_x(34, 110);
    set_x(35, 59);
    set_x(36, -72);
    set_x(37, -58);
    set_x(38, -19);
    set_x(39, -80);
    set_x(40, 118);
    set_x(41, 78);
    set_x(42, -89);
    set_x(43, 49);
    set_x(44, -69);
    set_x(45, 27);
    set_x(46, -96);
    set_x(47, 21);
    set_x(48, 126);
    set_x(49, -31);
    set_x(50, 78);
    set_x(51, -115);
    set_x(52, -102);
    set_x(53, 94);
    set_x(54, -41);
    set_x(55, -36);
    set_x(56, -117);
    set_x(57, 93);
    set_x(58, -10);
    set_x(59, 107);
    set_x(60, -45);
    set_x(61, 45);
    set_x(62, -124);
    set_x(63, -86);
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
    set_x(0, 43);
    set_x(1, -60);
    set_x(2, -33);
    set_x(3, -108);
    set_x(4, -118);
    set_x(5, -33);
    set_x(6, -88);
    set_x(7, 80);
    set_x(8, -16);
    set_x(9, -83);
    set_x(10, 99);
    set_x(11, -63);
    set_x(12, -71);
    set_x(13, 31);
    set_x(14, 17);
    set_x(15, 36);
    set_x(16, 89);
    set_x(17, 10);
    set_x(18, 123);
    set_x(19, -106);
    set_x(20, -57);
    set_x(21, 6);
    set_x(22, 113);
    set_x(23, 28);
    set_x(24, -104);
    set_x(25, 114);
    set_x(26, 12);
    set_x(27, -41);
    set_x(28, 109);
    set_x(29, 23);
    set_x(30, -28);
    set_x(31, -82);
    set_x(32, 41);
    set_x(33, -34);
    set_x(34, -40);
    set_x(35, 52);
    set_x(36, -77);
    set_x(37, -23);
    set_x(38, 59);
    set_x(39, -14);
    set_x(40, -101);
    set_x(41, 75);
    set_x(42, -77);
    set_x(43, 56);
    set_x(44, -77);
    set_x(45, -26);
    set_x(46, -116);
    set_x(47, 57);
    set_x(48, -91);
    set_x(49, -116);
    set_x(50, 57);
    set_x(51, -84);
    set_x(52, -87);
    set_x(53, 7);
    set_x(54, 99);
    set_x(55, 67);
    set_x(56, -116);
    set_x(57, 83);
    set_x(58, 5);
    set_x(59, -110);
    set_x(60, -100);
    set_x(61, 1);
    set_x(62, 33);
    set_x(63, 86);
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
    set_x(0, -83);
    set_x(1, 108);
    set_x(2, 74);
    set_x(3, 80);
    set_x(4, 74);
    set_x(5, 88);
    set_x(6, 89);
    set_x(7, -116);
    set_x(8, 87);
    set_x(9, -61);
    set_x(10, -67);
    set_x(11, -9);
    set_x(12, -84);
    set_x(13, 124);
    set_x(14, 37);
    set_x(15, -67);
    set_x(16, 98);
    set_x(17, 108);
    set_x(18, -82);
    set_x(19, 23);
    set_x(20, -67);
    set_x(21, -128);
    set_x(22, 27);
    set_x(23, -76);
    set_x(24, -69);
    set_x(25, 98);
    set_x(26, -122);
    set_x(27, 44);
    set_x(28, 89);
    set_x(29, -104);
    set_x(30, -112);
    set_x(31, -1);
    set_x(32, -4);
    set_x(33, -90);
    set_x(34, 112);
    set_x(35, -103);
    set_x(36, -93);
    set_x(37, 51);
    set_x(38, 44);
    set_x(39, -9);
    set_x(40, -89);
    set_x(41, -61);
    set_x(42, -29);
    set_x(43, 61);
    set_x(44, 117);
    set_x(45, -122);
    set_x(46, -121);
    set_x(47, 21);
    set_x(48, 55);
    set_x(49, 16);
    set_x(50, 39);
    set_x(51, -91);
    set_x(52, -122);
    set_x(53, 19);
    set_x(54, 99);
    set_x(55, -44);
    set_x(56, -39);
    set_x(57, 124);
    set_x(58, 127);
    set_x(59, -98);
    set_x(60, -66);
    set_x(61, 47);
    set_x(62, -37);
    set_x(63, -103);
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
    set_x(0, 54);
    set_x(1, 10);
    set_x(2, -32);
    set_x(3, -59);
    set_x(4, 89);
    set_x(5, -67);
    set_x(6, 75);
    set_x(7, -7);
    set_x(8, -50);
    set_x(9, -107);
    set_x(10, -41);
    set_x(11, 96);
    set_x(12, -67);
    set_x(13, -11);
    set_x(14, 57);
    set_x(15, -90);
    set_x(16, -79);
    set_x(17, 122);
    set_x(18, 20);
    set_x(19, -117);
    set_x(20, -22);
    set_x(21, -70);
    set_x(22, -51);
    set_x(23, 5);
    set_x(24, 12);
    set_x(25, -11);
    set_x(26, -124);
    set_x(27, -113);
    set_x(28, 120);
    set_x(29, 29);
    set_x(30, -21);
    set_x(31, 2);
    set_x(32, 93);
    set_x(33, -108);
    set_x(34, -96);
    set_x(35, 91);
    set_x(36, 105);
    set_x(37, -73);
    set_x(38, 105);
    set_x(39, 111);
    set_x(40, -86);
    set_x(41, 73);
    set_x(42, -17);
    set_x(43, 13);
    set_x(44, -41);
    set_x(45, 51);
    set_x(46, 29);
    set_x(47, -16);
    set_x(48, 102);
    set_x(49, -55);
    set_x(50, -128);
    set_x(51, 88);
    set_x(52, 60);
    set_x(53, -14);
    set_x(54, 68);
    set_x(55, -90);
    set_x(56, 29);
    set_x(57, -46);
    set_x(58, 25);
    set_x(59, 117);
    set_x(60, -41);
    set_x(61, 24);
    set_x(62, 68);
    set_x(63, -89);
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
    set_x(0, 18);
    set_x(1, -87);
    set_x(2, 34);
    set_x(3, -77);
    set_x(4, -122);
    set_x(5, -31);
    set_x(6, -119);
    set_x(7, -113);
    set_x(8, 52);
    set_x(9, 113);
    set_x(10, -58);
    set_x(11, 58);
    set_x(12, 66);
    set_x(13, -98);
    set_x(14, 90);
    set_x(15, -27);
    set_x(16, 125);
    set_x(17, 29);
    set_x(18, -58);
    set_x(19, -62);
    set_x(20, -67);
    set_x(21, 112);
    set_x(22, -104);
    set_x(23, 20);
    set_x(24, -43);
    set_x(25, 70);
    set_x(26, 21);
    set_x(27, 80);
    set_x(28, -87);
    set_x(29, -55);
    set_x(30, 89);
    set_x(31, 89);
    set_x(32, -70);
    set_x(33, 41);
    set_x(34, -70);
    set_x(35, 54);
    set_x(36, 27);
    set_x(37, 25);
    set_x(38, -9);
    set_x(39, -55);
    set_x(40, 113);
    set_x(41, -65);
    set_x(42, 40);
    set_x(43, 31);
    set_x(44, 77);
    set_x(45, 60);
    set_x(46, -30);
    set_x(47, 75);
    set_x(48, 78);
    set_x(49, 80);
    set_x(50, -6);
    set_x(51, 0);
    set_x(52, -28);
    set_x(53, -68);
    set_x(54, -13);
    set_x(55, 13);
    set_x(56, -128);
    set_x(57, 114);
    set_x(58, -106);
    set_x(59, -62);
    set_x(60, -29);
    set_x(61, 29);
    set_x(62, 66);
    set_x(63, -108);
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
    set_x(0, -68);
    set_x(1, -122);
    set_x(2, 11);
    set_x(3, -114);
    set_x(4, -42);
    set_x(5, -120);
    set_x(6, -99);
    set_x(7, -119);
    set_x(8, -124);
    set_x(9, 20);
    set_x(10, 33);
    set_x(11, 111);
    set_x(12, 67);
    set_x(13, 76);
    set_x(14, -35);
    set_x(15, 34);
    set_x(16, -78);
    set_x(17, 10);
    set_x(18, -121);
    set_x(19, -128);
    set_x(20, 127);
    set_x(21, 86);
    set_x(22, -52);
    set_x(23, 114);
    set_x(24, -11);
    set_x(25, -57);
    set_x(26, 7);
    set_x(27, 37);
    set_x(28, -34);
    set_x(29, 83);
    set_x(30, -32);
    set_x(31, 32);
    set_x(32, 56);
    set_x(33, -108);
    set_x(34, 72);
    set_x(35, -12);
    set_x(36, -110);
    set_x(37, -111);
    set_x(38, 52);
    set_x(39, 77);
    set_x(40, -66);
    set_x(41, 93);
    set_x(42, 57);
    set_x(43, 12);
    set_x(44, -9);
    set_x(45, -103);
    set_x(46, -33);
    set_x(47, -53);
    set_x(48, -2);
    set_x(49, -5);
    set_x(50, -108);
    set_x(51, 12);
    set_x(52, 11);
    set_x(53, -29);
    set_x(54, -17);
    set_x(55, 90);
    set_x(56, 123);
    set_x(57, -17);
    set_x(58, 10);
    set_x(59, 107);
    set_x(60, 3);
    set_x(61, 28);
    set_x(62, -85);
    set_x(63, 27);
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
    set_x(0, 59);
    set_x(1, 36);
    set_x(2, -67);
    set_x(3, -93);
    set_x(4, -28);
    set_x(5, -91);
    set_x(6, 81);
    set_x(7, 125);
    set_x(8, 54);
    set_x(9, 1);
    set_x(10, -10);
    set_x(11, 0);
    set_x(12, 101);
    set_x(13, -93);
    set_x(14, 117);
    set_x(15, -28);
    set_x(16, -43);
    set_x(17, 79);
    set_x(18, -91);
    set_x(19, -22);
    set_x(20, -109);
    set_x(21, 40);
    set_x(22, 58);
    set_x(23, -87);
    set_x(24, -68);
    set_x(25, -22);
    set_x(26, 92);
    set_x(27, -28);
    set_x(28, 106);
    set_x(29, -31);
    set_x(30, -20);
    set_x(31, -31);
    set_x(32, -7);
    set_x(33, -3);
    set_x(34, 65);
    set_x(35, -40);
    set_x(36, -8);
    set_x(37, -69);
    set_x(38, -112);
    set_x(39, 92);
    set_x(40, 50);
    set_x(41, -23);
    set_x(42, -87);
    set_x(43, -68);
    set_x(44, 47);
    set_x(45, -112);
    set_x(46, -90);
    set_x(47, 55);
    set_x(48, -103);
    set_x(49, -87);
    set_x(50, -126);
    set_x(51, -5);
    set_x(52, -116);
    set_x(53, -1);
    set_x(54, -64);
    set_x(55, 16);
    set_x(56, 32);
    set_x(57, 50);
    set_x(58, -41);
    set_x(59, 48);
    set_x(60, -72);
    set_x(61, 61);
    set_x(62, -123);
    set_x(63, -97);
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
    set_x(0, 4);
    set_x(1, 100);
    set_x(2, -19);
    set_x(3, 70);
    set_x(4, 79);
    set_x(5, -116);
    set_x(6, 28);
    set_x(7, 124);
    set_x(8, -31);
    set_x(9, -3);
    set_x(10, -46);
    set_x(11, 39);
    set_x(12, 57);
    set_x(13, 84);
    set_x(14, 55);
    set_x(15, -59);
    set_x(16, 38);
    set_x(17, 106);
    set_x(18, -26);
    set_x(19, -24);
    set_x(20, -21);
    set_x(21, 80);
    set_x(22, -5);
    set_x(23, 17);
    set_x(24, -117);
    set_x(25, -109);
    set_x(26, -62);
    set_x(27, 115);
    set_x(28, 43);
    set_x(29, -24);
    set_x(30, -63);
    set_x(31, -49);
    set_x(32, -36);
    set_x(33, 73);
    set_x(34, 67);
    set_x(35, 104);
    set_x(36, 64);
    set_x(37, 28);
    set_x(38, -68);
    set_x(39, -92);
    set_x(40, -35);
    set_x(41, 91);
    set_x(42, -88);
    set_x(43, 15);
    set_x(44, -126);
    set_x(45, -19);
    set_x(46, 33);
    set_x(47, 72);
    set_x(48, -104);
    set_x(49, -89);
    set_x(50, 111);
    set_x(51, -69);
    set_x(52, 94);
    set_x(53, 87);
    set_x(54, 16);
    set_x(55, 121);
    set_x(56, 126);
    set_x(57, -39);
    set_x(58, 124);
    set_x(59, -119);
    set_x(60, 63);
    set_x(61, 108);
    set_x(62, -19);
    set_x(63, -117);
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
    set_x(0, 47);
    set_x(1, 98);
    set_x(2, -38);
    set_x(3, 106);
    set_x(4, 106);
    set_x(5, 31);
    set_x(6, 101);
    set_x(7, -20);
    set_x(8, -95);
    set_x(9, -126);
    set_x(10, 84);
    set_x(11, -40);
    set_x(12, 73);
    set_x(13, 47);
    set_x(14, -91);
    set_x(15, 125);
    set_x(16, 50);
    set_x(17, -96);
    set_x(18, -5);
    set_x(19, -6);
    set_x(20, 47);
    set_x(21, -99);
    set_x(22, -78);
    set_x(23, -86);
    set_x(24, -117);
    set_x(25, 109);
    set_x(26, -111);
    set_x(27, -111);
    set_x(28, -109);
    set_x(29, 88);
    set_x(30, 100);
    set_x(31, 16);
    set_x(32, -43);
    set_x(33, -38);
    set_x(34, -68);
    set_x(35, -23);
    set_x(36, -54);
    set_x(37, -5);
    set_x(38, 126);
    set_x(39, 41);
    set_x(40, 108);
    set_x(41, -127);
    set_x(42, -111);
    set_x(43, -17);
    set_x(44, 31);
    set_x(45, -38);
    set_x(46, 126);
    set_x(47, -127);
    set_x(48, -82);
    set_x(49, 13);
    set_x(50, -109);
    set_x(51, -53);
    set_x(52, 54);
    set_x(53, 19);
    set_x(54, 72);
    set_x(55, -82);
    set_x(56, 94);
    set_x(57, -38);
    set_x(58, -41);
    set_x(59, -112);
    set_x(60, -14);
    set_x(61, 116);
    set_x(62, 84);
    set_x(63, 10);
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
    set_x(0, -55);
    set_x(1, -114);
    set_x(2, -58);
    set_x(3, -25);
    set_x(4, 71);
    set_x(5, 34);
    set_x(6, 89);
    set_x(7, -125);
    set_x(8, 34);
    set_x(9, -4);
    set_x(10, 17);
    set_x(11, 37);
    set_x(12, 113);
    set_x(13, 77);
    set_x(14, 55);
    set_x(15, -5);
    set_x(16, -114);
    set_x(17, 26);
    set_x(18, -12);
    set_x(19, 41);
    set_x(20, 109);
    set_x(21, 76);
    set_x(22, 65);
    set_x(23, 30);
    set_x(24, 63);
    set_x(25, 123);
    set_x(26, 18);
    set_x(27, -56);
    set_x(28, 11);
    set_x(29, -91);
    set_x(30, -96);
    set_x(31, 121);
    set_x(32, 114);
    set_x(33, 88);
    set_x(34, 106);
    set_x(35, 17);
    set_x(36, 92);
    set_x(37, -45);
    set_x(38, -82);
    set_x(39, -65);
    set_x(40, -109);
    set_x(41, -31);
    set_x(42, -41);
    set_x(43, -42);
    set_x(44, -116);
    set_x(45, 46);
    set_x(46, -51);
    set_x(47, 58);
    set_x(48, 40);
    set_x(49, -72);
    set_x(50, 66);
    set_x(51, 50);
    set_x(52, -46);
    set_x(53, -54);
    set_x(54, -118);
    set_x(55, 113);
    set_x(56, 105);
    set_x(57, 117);
    set_x(58, 114);
    set_x(59, 8);
    set_x(60, 95);
    set_x(61, 69);
    set_x(62, 82);
    set_x(63, -67);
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
    set_x(0, -5);
    set_x(1, -97);
    set_x(2, -27);
    set_x(3, 8);
    set_x(4, 75);
    set_x(5, 3);
    set_x(6, -50);
    set_x(7, -101);
    set_x(8, -86);
    set_x(9, 12);
    set_x(10, 86);
    set_x(11, -127);
    set_x(12, 48);
    set_x(13, -23);
    set_x(14, 34);
    set_x(15, -104);
    set_x(16, -105);
    set_x(17, -24);
    set_x(18, 40);
    set_x(19, -27);
    set_x(20, 86);
    set_x(21, 89);
    set_x(22, -25);
    set_x(23, -127);
    set_x(24, -50);
    set_x(25, -63);
    set_x(26, -120);
    set_x(27, 64);
    set_x(28, -94);
    set_x(29, 9);
    set_x(30, -50);
    set_x(31, 112);
    set_x(32, 97);
    set_x(33, 25);
    set_x(34, -100);
    set_x(35, 94);
    set_x(36, 117);
    set_x(37, 39);
    set_x(38, -111);
    set_x(39, -64);
    set_x(40, -122);
    set_x(41, -41);
    set_x(42, -83);
    set_x(43, -81);
    set_x(44, -17);
    set_x(45, -26);
    set_x(46, 43);
    set_x(47, -109);
    set_x(48, -95);
    set_x(49, -76);
    set_x(50, 12);
    set_x(51, 70);
    set_x(52, -29);
    set_x(53, 30);
    set_x(54, -113);
    set_x(55, 123);
    set_x(56, -40);
    set_x(57, -40);
    set_x(58, -74);
    set_x(59, -27);
    set_x(60, 107);
    set_x(61, -42);
    set_x(62, 52);
    set_x(63, -52);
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
    set_x(0, 71);
    set_x(1, -1);
    set_x(2, 65);
    set_x(3, -96);
    set_x(4, -102);
    set_x(5, 51);
    set_x(6, 12);
    set_x(7, 79);
    set_x(8, 120);
    set_x(9, 32);
    set_x(10, -29);
    set_x(11, -70);
    set_x(12, -61);
    set_x(13, -80);
    set_x(14, -54);
    set_x(15, 125);
    set_x(16, -18);
    set_x(17, 33);
    set_x(18, 61);
    set_x(19, 37);
    set_x(20, 59);
    set_x(21, 26);
    set_x(22, 26);
    set_x(23, -59);
    set_x(24, 112);
    set_x(25, 55);
    set_x(26, 31);
    set_x(27, -52);
    set_x(28, -28);
    set_x(29, 58);
    set_x(30, 65);
    set_x(31, 55);
    set_x(32, 88);
    set_x(33, -107);
    set_x(34, 37);
    set_x(35, 111);
    set_x(36, -37);
    set_x(37, 24);
    set_x(38, 67);
    set_x(39, -70);
    set_x(40, 123);
    set_x(41, -88);
    set_x(42, 51);
    set_x(43, -77);
    set_x(44, -105);
    set_x(45, 120);
    set_x(46, -108);
    set_x(47, 26);
    set_x(48, -84);
    set_x(49, -52);
    set_x(50, 59);
    set_x(51, -28);
    set_x(52, -106);
    set_x(53, 16);
    set_x(54, -102);
    set_x(55, 47);
    set_x(56, -48);
    set_x(57, -61);
    set_x(58, 96);
    set_x(59, -32);
    set_x(60, -25);
    set_x(61, 58);
    set_x(62, -72);
    set_x(63, 30);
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
    set_x(0, -74);
    set_x(1, -8);
    set_x(2, -94);
    set_x(3, 73);
    set_x(4, 94);
    set_x(5, -98);
    set_x(6, -51);
    set_x(7, 78);
    set_x(8, -89);
    set_x(9, -92);
    set_x(10, -11);
    set_x(11, 3);
    set_x(12, 18);
    set_x(13, -11);
    set_x(14, -39);
    set_x(15, -99);
    set_x(16, 102);
    set_x(17, -78);
    set_x(18, 41);
    set_x(19, -3);
    set_x(20, -53);
    set_x(21, -116);
    set_x(22, 55);
    set_x(23, -35);
    set_x(24, 72);
    set_x(25, 95);
    set_x(26, 58);
    set_x(27, -104);
    set_x(28, 107);
    set_x(29, 31);
    set_x(30, 79);
    set_x(31, -122);
    set_x(32, -45);
    set_x(33, -89);
    set_x(34, -34);
    set_x(35, -47);
    set_x(36, 64);
    set_x(37, 86);
    set_x(38, 48);
    set_x(39, 105);
    set_x(40, 85);
    set_x(41, 51);
    set_x(42, -14);
    set_x(43, 28);
    set_x(44, 37);
    set_x(45, 20);
    set_x(46, -98);
    set_x(47, -4);
    set_x(48, 32);
    set_x(49, -99);
    set_x(50, -6);
    set_x(51, 118);
    set_x(52, 103);
    set_x(53, -108);
    set_x(54, 60);
    set_x(55, 31);
    set_x(56, -96);
    set_x(57, 18);
    set_x(58, -64);
    set_x(59, 94);
    set_x(60, 102);
    set_x(61, 121);
    set_x(62, 5);
    set_x(63, 64);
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
    set_x(0, -40);
    set_x(1, -27);
    set_x(2, 15);
    set_x(3, 123);
    set_x(4, 27);
    set_x(5, -39);
    set_x(6, 45);
    set_x(7, 60);
    set_x(8, -24);
    set_x(9, -99);
    set_x(10, 77);
    set_x(11, -36);
    set_x(12, 24);
    set_x(13, 15);
    set_x(14, -87);
    set_x(15, 57);
    set_x(16, 60);
    set_x(17, 122);
    set_x(18, -41);
    set_x(19, -9);
    set_x(20, 107);
    set_x(21, -20);
    set_x(22, -59);
    set_x(23, 71);
    set_x(24, 74);
    set_x(25, -83);
    set_x(26, 58);
    set_x(27, 116);
    set_x(28, -63);
    set_x(29, 27);
    set_x(30, 76);
    set_x(31, 83);
    set_x(32, -49);
    set_x(33, -89);
    set_x(34, -66);
    set_x(35, -95);
    set_x(36, 123);
    set_x(37, -92);
    set_x(38, 68);
    set_x(39, 83);
    set_x(40, -33);
    set_x(41, 36);
    set_x(42, -8);
    set_x(43, 81);
    set_x(44, 114);
    set_x(45, -106);
    set_x(46, -22);
    set_x(47, -27);
    set_x(48, 28);
    set_x(49, -115);
    set_x(50, -86);
    set_x(51, -16);
    set_x(52, 47);
    set_x(53, -49);
    set_x(54, -1);
    set_x(55, 44);
    set_x(56, -85);
    set_x(57, 2);
    set_x(58, 55);
    set_x(59, -97);
    set_x(60, 22);
    set_x(61, -12);
    set_x(62, -42);
    set_x(63, -33);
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
    set_x(0, 117);
    set_x(1, 62);
    set_x(2, -43);
    set_x(3, 48);
    set_x(4, -92);
    set_x(5, -4);
    set_x(6, -66);
    set_x(7, -60);
    set_x(8, -32);
    set_x(9, 16);
    set_x(10, 102);
    set_x(11, 63);
    set_x(12, -65);
    set_x(13, 99);
    set_x(14, 27);
    set_x(15, 91);
    set_x(16, 115);
    set_x(17, 71);
    set_x(18, 2);
    set_x(19, 110);
    set_x(20, -96);
    set_x(21, -121);
    set_x(22, 121);
    set_x(23, -10);
    set_x(24, 20);
    set_x(25, 14);
    set_x(26, -17);
    set_x(27, -67);
    set_x(28, -58);
    set_x(29, 70);
    set_x(30, -39);
    set_x(31, 74);
    set_x(32, -91);
    set_x(33, 68);
    set_x(34, 65);
    set_x(35, 67);
    set_x(36, -1);
    set_x(37, 83);
    set_x(38, 87);
    set_x(39, 21);
    set_x(40, 0);
    set_x(41, 8);
    set_x(42, -128);
    set_x(43, -49);
    set_x(44, 89);
    set_x(45, -46);
    set_x(46, -69);
    set_x(47, 35);
    set_x(48, -88);
    set_x(49, -92);
    set_x(50, 83);
    set_x(51, -54);
    set_x(52, 40);
    set_x(53, -102);
    set_x(54, -10);
    set_x(55, -86);
    set_x(56, 92);
    set_x(57, -60);
    set_x(58, 113);
    set_x(59, 34);
    set_x(60, 11);
    set_x(61, -73);
    set_x(62, -96);
    set_x(63, 43);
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
    set_x(0, 26);
    set_x(1, -61);
    set_x(2, -64);
    set_x(3, -58);
    set_x(4, 22);
    set_x(5, -40);
    set_x(6, -48);
    set_x(7, -25);
    set_x(8, -49);
    set_x(9, -97);
    set_x(10, 101);
    set_x(11, 57);
    set_x(12, 123);
    set_x(13, 98);
    set_x(14, -11);
    set_x(15, -80);
    set_x(16, -116);
    set_x(17, 11);
    set_x(18, 82);
    set_x(19, -19);
    set_x(20, 27);
    set_x(21, -27);
    set_x(22, -8);
    set_x(23, -60);
    set_x(24, 19);
    set_x(25, -112);
    set_x(26, 87);
    set_x(27, -5);
    set_x(28, 102);
    set_x(29, -102);
    set_x(30, -63);
    set_x(31, -51);
    set_x(32, -109);
    set_x(33, -52);
    set_x(34, -53);
    set_x(35, -100);
    set_x(36, 108);
    set_x(37, 125);
    set_x(38, -19);
    set_x(39, -110);
    set_x(40, -67);
    set_x(41, 75);
    set_x(42, -87);
    set_x(43, -61);
    set_x(44, -2);
    set_x(45, -56);
    set_x(46, 107);
    set_x(47, -125);
    set_x(48, -92);
    set_x(49, -63);
    set_x(50, 81);
    set_x(51, -109);
    set_x(52, -66);
    set_x(53, -42);
    set_x(54, -111);
    set_x(55, 107);
    set_x(56, 108);
    set_x(57, -97);
    set_x(58, -15);
    set_x(59, -80);
    set_x(60, 3);
    set_x(61, 49);
    set_x(62, 42);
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
    set_x(0, -34);
    set_x(1, 27);
    set_x(2, -121);
    set_x(3, -47);
    set_x(4, 65);
    set_x(5, 12);
    set_x(6, -62);
    set_x(7, -113);
    set_x(8, 84);
    set_x(9, 27);
    set_x(10, 37);
    set_x(11, -94);
    set_x(12, -111);
    set_x(13, -18);
    set_x(14, 6);
    set_x(15, 24);
    set_x(16, -40);
    set_x(17, 98);
    set_x(18, 122);
    set_x(19, 101);
    set_x(20, 87);
    set_x(21, -100);
    set_x(22, 102);
    set_x(23, 126);
    set_x(24, 25);
    set_x(25, 22);
    set_x(26, 53);
    set_x(27, -128);
    set_x(28, 94);
    set_x(29, 83);
    set_x(30, 5);
    set_x(31, 10);
    set_x(32, 72);
    set_x(33, 122);
    set_x(34, 66);
    set_x(35, 123);
    set_x(36, 93);
    set_x(37, 73);
    set_x(38, 97);
    set_x(39, 120);
    set_x(40, -118);
    set_x(41, -39);
    set_x(42, -23);
    set_x(43, 97);
    set_x(44, 16);
    set_x(45, -54);
    set_x(46, -113);
    set_x(47, -87);
    set_x(48, -36);
    set_x(49, -85);
    set_x(50, 98);
    set_x(51, 114);
    set_x(52, 67);
    set_x(53, 86);
    set_x(54, 7);
    set_x(55, 70);
    set_x(56, 97);
    set_x(57, -46);
    set_x(58, 105);
    set_x(59, 94);
    set_x(60, -5);
    set_x(61, -94);
    set_x(62, 17);
    set_x(63, 77);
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
    set_x(0, 30);
    set_x(1, 47);
    set_x(2, -47);
    set_x(3, -104);
    set_x(4, 122);
    set_x(5, 111);
    set_x(6, 35);
    set_x(7, 126);
    set_x(8, 3);
    set_x(9, 61);
    set_x(10, -39);
    set_x(11, -101);
    set_x(12, -88);
    set_x(13, 30);
    set_x(14, -13);
    set_x(15, 28);
    set_x(16, 92);
    set_x(17, 46);
    set_x(18, 37);
    set_x(19, -14);
    set_x(20, 75);
    set_x(21, -101);
    set_x(22, 79);
    set_x(23, 69);
    set_x(24, -51);
    set_x(25, -123);
    set_x(26, 123);
    set_x(27, -30);
    set_x(28, -126);
    set_x(29, 24);
    set_x(30, 58);
    set_x(31, -94);
    set_x(32, 13);
    set_x(33, 99);
    set_x(34, -63);
    set_x(35, -32);
    set_x(36, 122);
    set_x(37, -90);
    set_x(38, -13);
    set_x(39, -31);
    set_x(40, -74);
    set_x(41, -23);
    set_x(42, 11);
    set_x(43, 115);
    set_x(44, 42);
    set_x(45, -12);
    set_x(46, -103);
    set_x(47, 71);
    set_x(48, 74);
    set_x(49, 48);
    set_x(50, -100);
    set_x(51, 58);
    set_x(52, -58);
    set_x(53, 106);
    set_x(54, 80);
    set_x(55, -85);
    set_x(56, -14);
    set_x(57, 121);
    set_x(58, -118);
    set_x(59, 88);
    set_x(60, 38);
    set_x(61, 5);
    set_x(62, 127);
    set_x(63, 55);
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
    set_x(0, -77);
    set_x(1, -103);
    set_x(2, 76);
    set_x(3, 29);
    set_x(4, 43);
    set_x(5, 98);
    set_x(6, -105);
    set_x(7, -107);
    set_x(8, 98);
    set_x(9, 19);
    set_x(10, 5);
    set_x(11, 80);
    set_x(12, 42);
    set_x(13, 37);
    set_x(14, -82);
    set_x(15, -14);
    set_x(16, 105);
    set_x(17, -110);
    set_x(18, -66);
    set_x(19, 99);
    set_x(20, -19);
    set_x(21, -87);
    set_x(22, 111);
    set_x(23, -70);
    set_x(24, 70);
    set_x(25, -56);
    set_x(26, 127);
    set_x(27, 41);
    set_x(28, 32);
    set_x(29, 118);
    set_x(30, 2);
    set_x(31, 79);
    set_x(32, -2);
    set_x(33, 80);
    set_x(34, -119);
    set_x(35, 112);
    set_x(36, 92);
    set_x(37, 112);
    set_x(38, 92);
    set_x(39, -63);
    set_x(40, 92);
    set_x(41, 112);
    set_x(42, 69);
    set_x(43, 85);
    set_x(44, 35);
    set_x(45, 86);
    set_x(46, 109);
    set_x(47, 34);
    set_x(48, 27);
    set_x(49, 46);
    set_x(50, -65);
    set_x(51, 100);
    set_x(52, -23);
    set_x(53, -9);
    set_x(54, -75);
    set_x(55, 29);
    set_x(56, -109);
    set_x(57, -60);
    set_x(58, -108);
    set_x(59, -31);
    set_x(60, -122);
    set_x(61, 27);
    set_x(62, -3);
    set_x(63, 51);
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
