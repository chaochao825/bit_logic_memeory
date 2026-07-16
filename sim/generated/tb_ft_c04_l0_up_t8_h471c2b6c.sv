`timescale 1ns/1ps
module tb_ft_c04_l0_up_t8_h471c2b6c;
  localparam int XW = 8;
  localparam int ACCW = 32;
  localparam int N = 64;
  localparam int M = 16;
  logic signed [N*XW-1:0] i_x_flat;
  logic signed [M*ACCW-1:0] y_direct;
  logic signed [M*ACCW-1:0] y_pair;
  logic signed [M*ACCW-1:0] y_cse;

  ft_c04_l0_up_t8_h471c2b6c_direct u_direct (
      .i_x_flat(i_x_flat),
      .o_y_flat(y_direct)
  );
  ft_c04_l0_up_t8_h471c2b6c_copyneg u_pair (
      .i_x_flat(i_x_flat),
      .o_y_flat(y_pair)
  );
  ft_c04_l0_up_t8_h471c2b6c_signed_cse u_cse (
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
            0: expected_y = 32'sd254;
            1: expected_y = 32'sd0;
            2: expected_y = 32'sd508;
            3: expected_y = 32'sd254;
            4: expected_y = 32'sd762;
            5: expected_y = -32'sd254;
            6: expected_y = 32'sd0;
            7: expected_y = 32'sd1524;
            8: expected_y = 32'sd0;
            9: expected_y = -32'sd635;
            10: expected_y = 32'sd762;
            11: expected_y = -32'sd1143;
            12: expected_y = 32'sd1143;
            13: expected_y = 32'sd127;
            14: expected_y = 32'sd381;
            15: expected_y = -32'sd254;
            default: expected_y = '0;
          endcase
        end
        2: begin
          case (row)
            0: expected_y = -32'sd256;
            1: expected_y = 32'sd0;
            2: expected_y = -32'sd512;
            3: expected_y = -32'sd256;
            4: expected_y = -32'sd768;
            5: expected_y = 32'sd256;
            6: expected_y = 32'sd0;
            7: expected_y = -32'sd1536;
            8: expected_y = 32'sd0;
            9: expected_y = 32'sd640;
            10: expected_y = -32'sd768;
            11: expected_y = 32'sd1152;
            12: expected_y = -32'sd1152;
            13: expected_y = -32'sd128;
            14: expected_y = -32'sd384;
            15: expected_y = 32'sd256;
            default: expected_y = '0;
          endcase
        end
        3: begin
          case (row)
            0: expected_y = -32'sd1021;
            1: expected_y = 32'sd510;
            2: expected_y = -32'sd1532;
            3: expected_y = -32'sd511;
            4: expected_y = 32'sd252;
            5: expected_y = -32'sd254;
            6: expected_y = 32'sd1020;
            7: expected_y = 32'sd1014;
            8: expected_y = 32'sd1020;
            9: expected_y = -32'sd125;
            10: expected_y = 32'sd1017;
            11: expected_y = 32'sd387;
            12: expected_y = 32'sd378;
            13: expected_y = -32'sd128;
            14: expected_y = 32'sd636;
            15: expected_y = -32'sd509;
            default: expected_y = '0;
          endcase
        end
        4: begin
          case (row)
            0: expected_y = -32'sd119;
            1: expected_y = -32'sd155;
            2: expected_y = 32'sd11;
            3: expected_y = -32'sd32;
            4: expected_y = 32'sd134;
            5: expected_y = 32'sd14;
            6: expected_y = 32'sd26;
            7: expected_y = 32'sd101;
            8: expected_y = -32'sd39;
            9: expected_y = 32'sd87;
            10: expected_y = 32'sd87;
            11: expected_y = -32'sd105;
            12: expected_y = -32'sd39;
            13: expected_y = 32'sd40;
            14: expected_y = 32'sd15;
            15: expected_y = 32'sd50;
            default: expected_y = '0;
          endcase
        end
        5: begin
          case (row)
            0: expected_y = 32'sd394;
            1: expected_y = 32'sd504;
            2: expected_y = 32'sd514;
            3: expected_y = 32'sd466;
            4: expected_y = -32'sd722;
            5: expected_y = -32'sd880;
            6: expected_y = 32'sd318;
            7: expected_y = -32'sd276;
            8: expected_y = 32'sd64;
            9: expected_y = -32'sd981;
            10: expected_y = 32'sd83;
            11: expected_y = 32'sd35;
            12: expected_y = -32'sd81;
            13: expected_y = 32'sd717;
            14: expected_y = 32'sd210;
            15: expected_y = 32'sd371;
            default: expected_y = '0;
          endcase
        end
        6: begin
          case (row)
            0: expected_y = 32'sd586;
            1: expected_y = 32'sd494;
            2: expected_y = -32'sd140;
            3: expected_y = -32'sd263;
            4: expected_y = -32'sd531;
            5: expected_y = -32'sd455;
            6: expected_y = -32'sd888;
            7: expected_y = 32'sd591;
            8: expected_y = -32'sd36;
            9: expected_y = -32'sd240;
            10: expected_y = -32'sd119;
            11: expected_y = 32'sd264;
            12: expected_y = -32'sd403;
            13: expected_y = 32'sd90;
            14: expected_y = 32'sd279;
            15: expected_y = 32'sd91;
            default: expected_y = '0;
          endcase
        end
        7: begin
          case (row)
            0: expected_y = -32'sd300;
            1: expected_y = -32'sd262;
            2: expected_y = -32'sd368;
            3: expected_y = -32'sd28;
            4: expected_y = -32'sd128;
            5: expected_y = -32'sd735;
            6: expected_y = -32'sd287;
            7: expected_y = 32'sd1018;
            8: expected_y = -32'sd425;
            9: expected_y = 32'sd854;
            10: expected_y = 32'sd283;
            11: expected_y = -32'sd226;
            12: expected_y = -32'sd162;
            13: expected_y = -32'sd97;
            14: expected_y = 32'sd579;
            15: expected_y = 32'sd195;
            default: expected_y = '0;
          endcase
        end
        8: begin
          case (row)
            0: expected_y = 32'sd125;
            1: expected_y = 32'sd231;
            2: expected_y = -32'sd84;
            3: expected_y = -32'sd146;
            4: expected_y = -32'sd599;
            5: expected_y = -32'sd329;
            6: expected_y = -32'sd496;
            7: expected_y = 32'sd307;
            8: expected_y = 32'sd57;
            9: expected_y = 32'sd288;
            10: expected_y = 32'sd190;
            11: expected_y = 32'sd32;
            12: expected_y = -32'sd262;
            13: expected_y = -32'sd230;
            14: expected_y = -32'sd305;
            15: expected_y = 32'sd483;
            default: expected_y = '0;
          endcase
        end
        9: begin
          case (row)
            0: expected_y = 32'sd15;
            1: expected_y = -32'sd415;
            2: expected_y = 32'sd867;
            3: expected_y = -32'sd137;
            4: expected_y = 32'sd212;
            5: expected_y = 32'sd470;
            6: expected_y = 32'sd221;
            7: expected_y = 32'sd52;
            8: expected_y = -32'sd1221;
            9: expected_y = -32'sd510;
            10: expected_y = 32'sd37;
            11: expected_y = -32'sd89;
            12: expected_y = -32'sd244;
            13: expected_y = -32'sd195;
            14: expected_y = -32'sd684;
            15: expected_y = 32'sd1071;
            default: expected_y = '0;
          endcase
        end
        10: begin
          case (row)
            0: expected_y = -32'sd292;
            1: expected_y = -32'sd1042;
            2: expected_y = -32'sd141;
            3: expected_y = 32'sd330;
            4: expected_y = -32'sd297;
            5: expected_y = 32'sd379;
            6: expected_y = 32'sd158;
            7: expected_y = -32'sd666;
            8: expected_y = -32'sd321;
            9: expected_y = 32'sd625;
            10: expected_y = -32'sd795;
            11: expected_y = 32'sd943;
            12: expected_y = -32'sd623;
            13: expected_y = -32'sd83;
            14: expected_y = 32'sd245;
            15: expected_y = 32'sd116;
            default: expected_y = '0;
          endcase
        end
        11: begin
          case (row)
            0: expected_y = -32'sd284;
            1: expected_y = 32'sd80;
            2: expected_y = 32'sd180;
            3: expected_y = 32'sd576;
            4: expected_y = -32'sd80;
            5: expected_y = 32'sd534;
            6: expected_y = 32'sd825;
            7: expected_y = -32'sd532;
            8: expected_y = -32'sd500;
            9: expected_y = -32'sd56;
            10: expected_y = 32'sd39;
            11: expected_y = 32'sd429;
            12: expected_y = -32'sd486;
            13: expected_y = 32'sd84;
            14: expected_y = 32'sd345;
            15: expected_y = -32'sd333;
            default: expected_y = '0;
          endcase
        end
        12: begin
          case (row)
            0: expected_y = 32'sd1126;
            1: expected_y = 32'sd16;
            2: expected_y = -32'sd554;
            3: expected_y = -32'sd269;
            4: expected_y = -32'sd514;
            5: expected_y = 32'sd479;
            6: expected_y = -32'sd1025;
            7: expected_y = -32'sd74;
            8: expected_y = 32'sd301;
            9: expected_y = 32'sd1294;
            10: expected_y = -32'sd1308;
            11: expected_y = 32'sd927;
            12: expected_y = 32'sd1222;
            13: expected_y = -32'sd1278;
            14: expected_y = -32'sd174;
            15: expected_y = -32'sd232;
            default: expected_y = '0;
          endcase
        end
        13: begin
          case (row)
            0: expected_y = -32'sd350;
            1: expected_y = -32'sd425;
            2: expected_y = 32'sd293;
            3: expected_y = -32'sd128;
            4: expected_y = 32'sd436;
            5: expected_y = 32'sd632;
            6: expected_y = 32'sd268;
            7: expected_y = 32'sd215;
            8: expected_y = 32'sd246;
            9: expected_y = 32'sd16;
            10: expected_y = 32'sd186;
            11: expected_y = 32'sd388;
            12: expected_y = -32'sd2;
            13: expected_y = 32'sd473;
            14: expected_y = 32'sd235;
            15: expected_y = 32'sd455;
            default: expected_y = '0;
          endcase
        end
        14: begin
          case (row)
            0: expected_y = -32'sd95;
            1: expected_y = -32'sd153;
            2: expected_y = -32'sd52;
            3: expected_y = 32'sd195;
            4: expected_y = -32'sd30;
            5: expected_y = 32'sd42;
            6: expected_y = 32'sd837;
            7: expected_y = 32'sd296;
            8: expected_y = 32'sd647;
            9: expected_y = 32'sd292;
            10: expected_y = -32'sd744;
            11: expected_y = -32'sd381;
            12: expected_y = 32'sd90;
            13: expected_y = -32'sd189;
            14: expected_y = -32'sd1306;
            15: expected_y = 32'sd720;
            default: expected_y = '0;
          endcase
        end
        15: begin
          case (row)
            0: expected_y = -32'sd152;
            1: expected_y = 32'sd213;
            2: expected_y = -32'sd92;
            3: expected_y = -32'sd1201;
            4: expected_y = -32'sd809;
            5: expected_y = 32'sd355;
            6: expected_y = -32'sd589;
            7: expected_y = 32'sd726;
            8: expected_y = -32'sd339;
            9: expected_y = -32'sd459;
            10: expected_y = 32'sd22;
            11: expected_y = 32'sd119;
            12: expected_y = -32'sd248;
            13: expected_y = -32'sd527;
            14: expected_y = -32'sd544;
            15: expected_y = -32'sd592;
            default: expected_y = '0;
          endcase
        end
        16: begin
          case (row)
            0: expected_y = 32'sd581;
            1: expected_y = 32'sd488;
            2: expected_y = 32'sd424;
            3: expected_y = 32'sd955;
            4: expected_y = 32'sd67;
            5: expected_y = 32'sd57;
            6: expected_y = -32'sd104;
            7: expected_y = 32'sd640;
            8: expected_y = 32'sd322;
            9: expected_y = 32'sd140;
            10: expected_y = -32'sd48;
            11: expected_y = -32'sd730;
            12: expected_y = -32'sd719;
            13: expected_y = 32'sd346;
            14: expected_y = -32'sd88;
            15: expected_y = 32'sd51;
            default: expected_y = '0;
          endcase
        end
        17: begin
          case (row)
            0: expected_y = -32'sd14;
            1: expected_y = -32'sd48;
            2: expected_y = 32'sd190;
            3: expected_y = 32'sd711;
            4: expected_y = 32'sd137;
            5: expected_y = 32'sd592;
            6: expected_y = 32'sd238;
            7: expected_y = -32'sd438;
            8: expected_y = 32'sd863;
            9: expected_y = 32'sd608;
            10: expected_y = 32'sd200;
            11: expected_y = -32'sd133;
            12: expected_y = -32'sd243;
            13: expected_y = -32'sd319;
            14: expected_y = -32'sd171;
            15: expected_y = -32'sd816;
            default: expected_y = '0;
          endcase
        end
        18: begin
          case (row)
            0: expected_y = 32'sd59;
            1: expected_y = -32'sd408;
            2: expected_y = 32'sd237;
            3: expected_y = -32'sd65;
            4: expected_y = 32'sd259;
            5: expected_y = -32'sd970;
            6: expected_y = -32'sd850;
            7: expected_y = 32'sd634;
            8: expected_y = 32'sd707;
            9: expected_y = 32'sd421;
            10: expected_y = -32'sd170;
            11: expected_y = -32'sd350;
            12: expected_y = 32'sd352;
            13: expected_y = 32'sd65;
            14: expected_y = -32'sd8;
            15: expected_y = -32'sd376;
            default: expected_y = '0;
          endcase
        end
        19: begin
          case (row)
            0: expected_y = 32'sd277;
            1: expected_y = 32'sd737;
            2: expected_y = -32'sd436;
            3: expected_y = -32'sd1154;
            4: expected_y = -32'sd161;
            5: expected_y = -32'sd176;
            6: expected_y = 32'sd332;
            7: expected_y = -32'sd35;
            8: expected_y = 32'sd373;
            9: expected_y = -32'sd704;
            10: expected_y = -32'sd188;
            11: expected_y = 32'sd676;
            12: expected_y = 32'sd479;
            13: expected_y = 32'sd44;
            14: expected_y = -32'sd297;
            15: expected_y = -32'sd339;
            default: expected_y = '0;
          endcase
        end
        20: begin
          case (row)
            0: expected_y = -32'sd607;
            1: expected_y = 32'sd267;
            2: expected_y = 32'sd324;
            3: expected_y = -32'sd325;
            4: expected_y = -32'sd205;
            5: expected_y = -32'sd116;
            6: expected_y = 32'sd900;
            7: expected_y = 32'sd459;
            8: expected_y = -32'sd671;
            9: expected_y = -32'sd885;
            10: expected_y = -32'sd80;
            11: expected_y = 32'sd248;
            12: expected_y = -32'sd4;
            13: expected_y = -32'sd523;
            14: expected_y = 32'sd638;
            15: expected_y = 32'sd712;
            default: expected_y = '0;
          endcase
        end
        21: begin
          case (row)
            0: expected_y = 32'sd565;
            1: expected_y = 32'sd246;
            2: expected_y = 32'sd562;
            3: expected_y = -32'sd998;
            4: expected_y = 32'sd156;
            5: expected_y = 32'sd12;
            6: expected_y = -32'sd121;
            7: expected_y = -32'sd300;
            8: expected_y = 32'sd398;
            9: expected_y = 32'sd464;
            10: expected_y = -32'sd63;
            11: expected_y = 32'sd765;
            12: expected_y = 32'sd165;
            13: expected_y = -32'sd567;
            14: expected_y = -32'sd571;
            15: expected_y = -32'sd979;
            default: expected_y = '0;
          endcase
        end
        22: begin
          case (row)
            0: expected_y = 32'sd1137;
            1: expected_y = 32'sd903;
            2: expected_y = -32'sd351;
            3: expected_y = 32'sd141;
            4: expected_y = -32'sd617;
            5: expected_y = -32'sd816;
            6: expected_y = -32'sd237;
            7: expected_y = 32'sd121;
            8: expected_y = 32'sd631;
            9: expected_y = 32'sd249;
            10: expected_y = 32'sd239;
            11: expected_y = -32'sd88;
            12: expected_y = 32'sd359;
            13: expected_y = -32'sd52;
            14: expected_y = 32'sd160;
            15: expected_y = -32'sd507;
            default: expected_y = '0;
          endcase
        end
        23: begin
          case (row)
            0: expected_y = 32'sd419;
            1: expected_y = -32'sd939;
            2: expected_y = 32'sd143;
            3: expected_y = 32'sd380;
            4: expected_y = -32'sd287;
            5: expected_y = -32'sd27;
            6: expected_y = -32'sd718;
            7: expected_y = 32'sd474;
            8: expected_y = -32'sd387;
            9: expected_y = 32'sd439;
            10: expected_y = 32'sd392;
            11: expected_y = -32'sd199;
            12: expected_y = -32'sd495;
            13: expected_y = -32'sd430;
            14: expected_y = 32'sd296;
            15: expected_y = -32'sd35;
            default: expected_y = '0;
          endcase
        end
        24: begin
          case (row)
            0: expected_y = 32'sd703;
            1: expected_y = 32'sd623;
            2: expected_y = -32'sd1042;
            3: expected_y = 32'sd33;
            4: expected_y = -32'sd545;
            5: expected_y = 32'sd212;
            6: expected_y = 32'sd152;
            7: expected_y = -32'sd523;
            8: expected_y = 32'sd80;
            9: expected_y = -32'sd491;
            10: expected_y = 32'sd37;
            11: expected_y = 32'sd562;
            12: expected_y = -32'sd600;
            13: expected_y = 32'sd59;
            14: expected_y = 32'sd158;
            15: expected_y = 32'sd142;
            default: expected_y = '0;
          endcase
        end
        25: begin
          case (row)
            0: expected_y = -32'sd202;
            1: expected_y = -32'sd163;
            2: expected_y = -32'sd897;
            3: expected_y = 32'sd142;
            4: expected_y = 32'sd461;
            5: expected_y = -32'sd75;
            6: expected_y = -32'sd40;
            7: expected_y = -32'sd301;
            8: expected_y = -32'sd107;
            9: expected_y = -32'sd326;
            10: expected_y = 32'sd688;
            11: expected_y = -32'sd386;
            12: expected_y = -32'sd514;
            13: expected_y = 32'sd560;
            14: expected_y = -32'sd152;
            15: expected_y = 32'sd3;
            default: expected_y = '0;
          endcase
        end
        26: begin
          case (row)
            0: expected_y = -32'sd907;
            1: expected_y = -32'sd471;
            2: expected_y = -32'sd232;
            3: expected_y = 32'sd293;
            4: expected_y = 32'sd51;
            5: expected_y = 32'sd440;
            6: expected_y = 32'sd396;
            7: expected_y = 32'sd190;
            8: expected_y = -32'sd43;
            9: expected_y = 32'sd879;
            10: expected_y = 32'sd359;
            11: expected_y = -32'sd207;
            12: expected_y = -32'sd767;
            13: expected_y = -32'sd66;
            14: expected_y = 32'sd130;
            15: expected_y = -32'sd1010;
            default: expected_y = '0;
          endcase
        end
        27: begin
          case (row)
            0: expected_y = 32'sd292;
            1: expected_y = -32'sd159;
            2: expected_y = 32'sd890;
            3: expected_y = 32'sd149;
            4: expected_y = 32'sd707;
            5: expected_y = -32'sd205;
            6: expected_y = -32'sd157;
            7: expected_y = 32'sd658;
            8: expected_y = -32'sd225;
            9: expected_y = 32'sd171;
            10: expected_y = 32'sd284;
            11: expected_y = -32'sd778;
            12: expected_y = 32'sd125;
            13: expected_y = 32'sd799;
            14: expected_y = -32'sd256;
            15: expected_y = 32'sd279;
            default: expected_y = '0;
          endcase
        end
        28: begin
          case (row)
            0: expected_y = 32'sd583;
            1: expected_y = 32'sd231;
            2: expected_y = 32'sd383;
            3: expected_y = 32'sd299;
            4: expected_y = 32'sd105;
            5: expected_y = -32'sd250;
            6: expected_y = -32'sd318;
            7: expected_y = 32'sd634;
            8: expected_y = -32'sd693;
            9: expected_y = -32'sd32;
            10: expected_y = 32'sd208;
            11: expected_y = 32'sd87;
            12: expected_y = -32'sd178;
            13: expected_y = -32'sd166;
            14: expected_y = 32'sd30;
            15: expected_y = 32'sd1106;
            default: expected_y = '0;
          endcase
        end
        29: begin
          case (row)
            0: expected_y = 32'sd1277;
            1: expected_y = 32'sd667;
            2: expected_y = 32'sd286;
            3: expected_y = 32'sd215;
            4: expected_y = 32'sd44;
            5: expected_y = -32'sd177;
            6: expected_y = -32'sd795;
            7: expected_y = 32'sd563;
            8: expected_y = 32'sd659;
            9: expected_y = -32'sd135;
            10: expected_y = 32'sd29;
            11: expected_y = 32'sd256;
            12: expected_y = -32'sd578;
            13: expected_y = 32'sd228;
            14: expected_y = 32'sd591;
            15: expected_y = -32'sd287;
            default: expected_y = '0;
          endcase
        end
        30: begin
          case (row)
            0: expected_y = 32'sd392;
            1: expected_y = 32'sd335;
            2: expected_y = -32'sd172;
            3: expected_y = -32'sd734;
            4: expected_y = -32'sd701;
            5: expected_y = -32'sd769;
            6: expected_y = -32'sd201;
            7: expected_y = -32'sd273;
            8: expected_y = -32'sd426;
            9: expected_y = -32'sd709;
            10: expected_y = -32'sd481;
            11: expected_y = 32'sd310;
            12: expected_y = -32'sd476;
            13: expected_y = -32'sd324;
            14: expected_y = 32'sd378;
            15: expected_y = 32'sd12;
            default: expected_y = '0;
          endcase
        end
        31: begin
          case (row)
            0: expected_y = 32'sd607;
            1: expected_y = 32'sd835;
            2: expected_y = 32'sd430;
            3: expected_y = 32'sd419;
            4: expected_y = 32'sd122;
            5: expected_y = -32'sd474;
            6: expected_y = 32'sd360;
            7: expected_y = -32'sd326;
            8: expected_y = -32'sd349;
            9: expected_y = 32'sd144;
            10: expected_y = -32'sd848;
            11: expected_y = -32'sd28;
            12: expected_y = 32'sd2;
            13: expected_y = 32'sd8;
            14: expected_y = -32'sd396;
            15: expected_y = 32'sd265;
            default: expected_y = '0;
          endcase
        end
        32: begin
          case (row)
            0: expected_y = -32'sd111;
            1: expected_y = -32'sd64;
            2: expected_y = -32'sd466;
            3: expected_y = -32'sd672;
            4: expected_y = -32'sd1879;
            5: expected_y = 32'sd6;
            6: expected_y = -32'sd443;
            7: expected_y = 32'sd545;
            8: expected_y = 32'sd130;
            9: expected_y = -32'sd507;
            10: expected_y = 32'sd196;
            11: expected_y = -32'sd139;
            12: expected_y = -32'sd539;
            13: expected_y = -32'sd816;
            14: expected_y = -32'sd122;
            15: expected_y = 32'sd132;
            default: expected_y = '0;
          endcase
        end
        33: begin
          case (row)
            0: expected_y = -32'sd653;
            1: expected_y = -32'sd58;
            2: expected_y = 32'sd405;
            3: expected_y = 32'sd92;
            4: expected_y = 32'sd371;
            5: expected_y = 32'sd695;
            6: expected_y = 32'sd225;
            7: expected_y = -32'sd234;
            8: expected_y = -32'sd304;
            9: expected_y = 32'sd702;
            10: expected_y = 32'sd596;
            11: expected_y = -32'sd232;
            12: expected_y = 32'sd189;
            13: expected_y = 32'sd35;
            14: expected_y = -32'sd46;
            15: expected_y = 32'sd226;
            default: expected_y = '0;
          endcase
        end
        34: begin
          case (row)
            0: expected_y = 32'sd349;
            1: expected_y = 32'sd263;
            2: expected_y = -32'sd1004;
            3: expected_y = 32'sd800;
            4: expected_y = 32'sd112;
            5: expected_y = -32'sd174;
            6: expected_y = -32'sd1033;
            7: expected_y = 32'sd49;
            8: expected_y = 32'sd469;
            9: expected_y = 32'sd405;
            10: expected_y = 32'sd159;
            11: expected_y = 32'sd399;
            12: expected_y = -32'sd1057;
            13: expected_y = -32'sd364;
            14: expected_y = 32'sd39;
            15: expected_y = -32'sd186;
            default: expected_y = '0;
          endcase
        end
        35: begin
          case (row)
            0: expected_y = 32'sd144;
            1: expected_y = -32'sd109;
            2: expected_y = 32'sd19;
            3: expected_y = -32'sd630;
            4: expected_y = 32'sd310;
            5: expected_y = -32'sd292;
            6: expected_y = 32'sd349;
            7: expected_y = 32'sd468;
            8: expected_y = -32'sd699;
            9: expected_y = -32'sd102;
            10: expected_y = 32'sd880;
            11: expected_y = -32'sd216;
            12: expected_y = 32'sd181;
            13: expected_y = -32'sd81;
            14: expected_y = -32'sd130;
            15: expected_y = -32'sd423;
            default: expected_y = '0;
          endcase
        end
        36: begin
          case (row)
            0: expected_y = -32'sd51;
            1: expected_y = 32'sd142;
            2: expected_y = -32'sd362;
            3: expected_y = 32'sd419;
            4: expected_y = 32'sd248;
            5: expected_y = 32'sd163;
            6: expected_y = 32'sd266;
            7: expected_y = -32'sd530;
            8: expected_y = -32'sd502;
            9: expected_y = 32'sd315;
            10: expected_y = -32'sd418;
            11: expected_y = 32'sd1038;
            12: expected_y = -32'sd467;
            13: expected_y = 32'sd262;
            14: expected_y = -32'sd91;
            15: expected_y = 32'sd437;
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
    set_x(1, -65);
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
    set_x(21, -54);
    set_x(22, 0);
    set_x(23, 0);
    set_x(24, 0);
    set_x(25, 36);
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
    set_x(0, 71);
    set_x(1, 120);
    set_x(2, -104);
    set_x(3, 66);
    set_x(4, -126);
    set_x(5, 21);
    set_x(6, -94);
    set_x(7, 60);
    set_x(8, -27);
    set_x(9, -58);
    set_x(10, 116);
    set_x(11, -50);
    set_x(12, -113);
    set_x(13, -77);
    set_x(14, 23);
    set_x(15, -106);
    set_x(16, 46);
    set_x(17, 59);
    set_x(18, 59);
    set_x(19, 65);
    set_x(20, -12);
    set_x(21, 70);
    set_x(22, 32);
    set_x(23, 124);
    set_x(24, 101);
    set_x(25, -107);
    set_x(26, 51);
    set_x(27, 83);
    set_x(28, 120);
    set_x(29, 37);
    set_x(30, 80);
    set_x(31, -87);
    set_x(32, 43);
    set_x(33, -100);
    set_x(34, -81);
    set_x(35, -52);
    set_x(36, 42);
    set_x(37, -26);
    set_x(38, -98);
    set_x(39, -44);
    set_x(40, -59);
    set_x(41, 18);
    set_x(42, 64);
    set_x(43, -105);
    set_x(44, 40);
    set_x(45, -6);
    set_x(46, 77);
    set_x(47, -38);
    set_x(48, -1);
    set_x(49, -5);
    set_x(50, 63);
    set_x(51, -82);
    set_x(52, -78);
    set_x(53, 59);
    set_x(54, 21);
    set_x(55, 109);
    set_x(56, -31);
    set_x(57, -84);
    set_x(58, -67);
    set_x(59, -27);
    set_x(60, 106);
    set_x(61, 10);
    set_x(62, -82);
    set_x(63, 61);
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
    set_x(0, 22);
    set_x(1, 51);
    set_x(2, 28);
    set_x(3, 1);
    set_x(4, -37);
    set_x(5, 5);
    set_x(6, -104);
    set_x(7, -127);
    set_x(8, 12);
    set_x(9, -73);
    set_x(10, 11);
    set_x(11, -31);
    set_x(12, -30);
    set_x(13, 30);
    set_x(14, -7);
    set_x(15, 29);
    set_x(16, 29);
    set_x(17, 88);
    set_x(18, 78);
    set_x(19, 88);
    set_x(20, 73);
    set_x(21, -84);
    set_x(22, -20);
    set_x(23, -100);
    set_x(24, -67);
    set_x(25, -60);
    set_x(26, 118);
    set_x(27, -88);
    set_x(28, 87);
    set_x(29, 84);
    set_x(30, 8);
    set_x(31, -128);
    set_x(32, 69);
    set_x(33, 85);
    set_x(34, -42);
    set_x(35, -3);
    set_x(36, 93);
    set_x(37, -40);
    set_x(38, 84);
    set_x(39, 12);
    set_x(40, 72);
    set_x(41, 82);
    set_x(42, 15);
    set_x(43, -73);
    set_x(44, -17);
    set_x(45, 98);
    set_x(46, -12);
    set_x(47, -23);
    set_x(48, 51);
    set_x(49, -67);
    set_x(50, 3);
    set_x(51, -63);
    set_x(52, -54);
    set_x(53, -53);
    set_x(54, -60);
    set_x(55, 34);
    set_x(56, 8);
    set_x(57, 101);
    set_x(58, -117);
    set_x(59, -58);
    set_x(60, 66);
    set_x(61, 84);
    set_x(62, -122);
    set_x(63, -7);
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
    set_x(0, -78);
    set_x(1, 61);
    set_x(2, 8);
    set_x(3, 57);
    set_x(4, -101);
    set_x(5, -79);
    set_x(6, -82);
    set_x(7, -87);
    set_x(8, -50);
    set_x(9, -104);
    set_x(10, 36);
    set_x(11, -73);
    set_x(12, 72);
    set_x(13, 54);
    set_x(14, 20);
    set_x(15, 3);
    set_x(16, -30);
    set_x(17, -67);
    set_x(18, 21);
    set_x(19, 30);
    set_x(20, 113);
    set_x(21, -105);
    set_x(22, -121);
    set_x(23, -69);
    set_x(24, -46);
    set_x(25, 87);
    set_x(26, -30);
    set_x(27, 73);
    set_x(28, 76);
    set_x(29, 72);
    set_x(30, 21);
    set_x(31, -33);
    set_x(32, 47);
    set_x(33, -75);
    set_x(34, 84);
    set_x(35, 63);
    set_x(36, 124);
    set_x(37, 115);
    set_x(38, -22);
    set_x(39, -88);
    set_x(40, -4);
    set_x(41, -76);
    set_x(42, -87);
    set_x(43, -39);
    set_x(44, 70);
    set_x(45, -59);
    set_x(46, -118);
    set_x(47, -76);
    set_x(48, -56);
    set_x(49, 126);
    set_x(50, 92);
    set_x(51, -118);
    set_x(52, 63);
    set_x(53, -18);
    set_x(54, -70);
    set_x(55, 113);
    set_x(56, -19);
    set_x(57, 15);
    set_x(58, 38);
    set_x(59, 15);
    set_x(60, -67);
    set_x(61, 107);
    set_x(62, -25);
    set_x(63, 59);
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
    set_x(0, -9);
    set_x(1, 22);
    set_x(2, -24);
    set_x(3, -2);
    set_x(4, 71);
    set_x(5, -39);
    set_x(6, -123);
    set_x(7, -21);
    set_x(8, 66);
    set_x(9, -38);
    set_x(10, -53);
    set_x(11, 110);
    set_x(12, 79);
    set_x(13, -40);
    set_x(14, -9);
    set_x(15, -89);
    set_x(16, 15);
    set_x(17, -45);
    set_x(18, -107);
    set_x(19, -99);
    set_x(20, -34);
    set_x(21, 81);
    set_x(22, 38);
    set_x(23, -60);
    set_x(24, 12);
    set_x(25, 90);
    set_x(26, -41);
    set_x(27, 20);
    set_x(28, 29);
    set_x(29, -22);
    set_x(30, -43);
    set_x(31, -39);
    set_x(32, 17);
    set_x(33, -34);
    set_x(34, -16);
    set_x(35, -62);
    set_x(36, -64);
    set_x(37, 93);
    set_x(38, -114);
    set_x(39, -81);
    set_x(40, -14);
    set_x(41, -90);
    set_x(42, -105);
    set_x(43, -9);
    set_x(44, 74);
    set_x(45, 68);
    set_x(46, -57);
    set_x(47, -88);
    set_x(48, -99);
    set_x(49, -97);
    set_x(50, -43);
    set_x(51, 36);
    set_x(52, -13);
    set_x(53, -29);
    set_x(54, 49);
    set_x(55, 28);
    set_x(56, -91);
    set_x(57, 36);
    set_x(58, 93);
    set_x(59, -32);
    set_x(60, 51);
    set_x(61, -58);
    set_x(62, -38);
    set_x(63, -61);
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
    set_x(0, -47);
    set_x(1, -96);
    set_x(2, 90);
    set_x(3, -9);
    set_x(4, -110);
    set_x(5, 72);
    set_x(6, 46);
    set_x(7, -38);
    set_x(8, -107);
    set_x(9, 41);
    set_x(10, 15);
    set_x(11, -78);
    set_x(12, -84);
    set_x(13, 25);
    set_x(14, -97);
    set_x(15, 93);
    set_x(16, 15);
    set_x(17, 14);
    set_x(18, -103);
    set_x(19, 95);
    set_x(20, -49);
    set_x(21, -105);
    set_x(22, -41);
    set_x(23, 83);
    set_x(24, 49);
    set_x(25, 121);
    set_x(26, 25);
    set_x(27, 115);
    set_x(28, -33);
    set_x(29, -19);
    set_x(30, -10);
    set_x(31, -4);
    set_x(32, 37);
    set_x(33, 105);
    set_x(34, -55);
    set_x(35, -97);
    set_x(36, -73);
    set_x(37, -85);
    set_x(38, 13);
    set_x(39, -42);
    set_x(40, -90);
    set_x(41, 113);
    set_x(42, 112);
    set_x(43, 59);
    set_x(44, -66);
    set_x(45, 42);
    set_x(46, 121);
    set_x(47, 104);
    set_x(48, -97);
    set_x(49, -103);
    set_x(50, -48);
    set_x(51, 84);
    set_x(52, 42);
    set_x(53, 2);
    set_x(54, 14);
    set_x(55, 41);
    set_x(56, -95);
    set_x(57, 65);
    set_x(58, -55);
    set_x(59, 105);
    set_x(60, -4);
    set_x(61, -53);
    set_x(62, -110);
    set_x(63, 57);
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
    set_x(0, 84);
    set_x(1, -63);
    set_x(2, -71);
    set_x(3, -60);
    set_x(4, 60);
    set_x(5, 101);
    set_x(6, -99);
    set_x(7, 125);
    set_x(8, 89);
    set_x(9, -124);
    set_x(10, 70);
    set_x(11, 87);
    set_x(12, -38);
    set_x(13, 72);
    set_x(14, -120);
    set_x(15, 65);
    set_x(16, -105);
    set_x(17, 89);
    set_x(18, 9);
    set_x(19, -105);
    set_x(20, -34);
    set_x(21, 58);
    set_x(22, -45);
    set_x(23, 34);
    set_x(24, -75);
    set_x(25, 109);
    set_x(26, -68);
    set_x(27, 4);
    set_x(28, -27);
    set_x(29, -26);
    set_x(30, -70);
    set_x(31, -68);
    set_x(32, -19);
    set_x(33, -80);
    set_x(34, -8);
    set_x(35, -40);
    set_x(36, -64);
    set_x(37, 9);
    set_x(38, 78);
    set_x(39, 54);
    set_x(40, 44);
    set_x(41, 86);
    set_x(42, 79);
    set_x(43, -115);
    set_x(44, -40);
    set_x(45, 127);
    set_x(46, -15);
    set_x(47, -125);
    set_x(48, -67);
    set_x(49, 126);
    set_x(50, -51);
    set_x(51, -8);
    set_x(52, 90);
    set_x(53, -71);
    set_x(54, -97);
    set_x(55, -34);
    set_x(56, -108);
    set_x(57, -109);
    set_x(58, 38);
    set_x(59, -26);
    set_x(60, -22);
    set_x(61, -59);
    set_x(62, -13);
    set_x(63, 23);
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
    set_x(0, 87);
    set_x(1, 53);
    set_x(2, 81);
    set_x(3, 70);
    set_x(4, -57);
    set_x(5, -40);
    set_x(6, -30);
    set_x(7, -15);
    set_x(8, -105);
    set_x(9, 6);
    set_x(10, -119);
    set_x(11, 37);
    set_x(12, 103);
    set_x(13, -18);
    set_x(14, 38);
    set_x(15, -38);
    set_x(16, -90);
    set_x(17, 47);
    set_x(18, -19);
    set_x(19, -48);
    set_x(20, -3);
    set_x(21, 67);
    set_x(22, -24);
    set_x(23, 123);
    set_x(24, 68);
    set_x(25, 93);
    set_x(26, -54);
    set_x(27, -22);
    set_x(28, 71);
    set_x(29, -33);
    set_x(30, 7);
    set_x(31, -39);
    set_x(32, -100);
    set_x(33, -63);
    set_x(34, -63);
    set_x(35, 54);
    set_x(36, -116);
    set_x(37, 25);
    set_x(38, -7);
    set_x(39, -73);
    set_x(40, -53);
    set_x(41, 46);
    set_x(42, -116);
    set_x(43, -101);
    set_x(44, -95);
    set_x(45, -126);
    set_x(46, -72);
    set_x(47, 84);
    set_x(48, 42);
    set_x(49, -41);
    set_x(50, -75);
    set_x(51, -54);
    set_x(52, 5);
    set_x(53, -88);
    set_x(54, -62);
    set_x(55, -127);
    set_x(56, -90);
    set_x(57, -107);
    set_x(58, -57);
    set_x(59, -57);
    set_x(60, -55);
    set_x(61, -98);
    set_x(62, -99);
    set_x(63, -48);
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
    set_x(0, -128);
    set_x(1, 18);
    set_x(2, 93);
    set_x(3, 59);
    set_x(4, 44);
    set_x(5, 1);
    set_x(6, 30);
    set_x(7, 13);
    set_x(8, 126);
    set_x(9, -126);
    set_x(10, 52);
    set_x(11, -79);
    set_x(12, 38);
    set_x(13, -103);
    set_x(14, -51);
    set_x(15, -47);
    set_x(16, -41);
    set_x(17, -88);
    set_x(18, 23);
    set_x(19, 15);
    set_x(20, 86);
    set_x(21, 113);
    set_x(22, -86);
    set_x(23, 15);
    set_x(24, -8);
    set_x(25, -13);
    set_x(26, -109);
    set_x(27, -108);
    set_x(28, -63);
    set_x(29, -37);
    set_x(30, 21);
    set_x(31, 26);
    set_x(32, 52);
    set_x(33, -111);
    set_x(34, 45);
    set_x(35, 61);
    set_x(36, -6);
    set_x(37, 69);
    set_x(38, 28);
    set_x(39, 115);
    set_x(40, 56);
    set_x(41, 67);
    set_x(42, -38);
    set_x(43, 2);
    set_x(44, -79);
    set_x(45, 120);
    set_x(46, -1);
    set_x(47, 103);
    set_x(48, -54);
    set_x(49, 107);
    set_x(50, 107);
    set_x(51, -93);
    set_x(52, -86);
    set_x(53, -79);
    set_x(54, 82);
    set_x(55, 73);
    set_x(56, -37);
    set_x(57, 107);
    set_x(58, 71);
    set_x(59, 36);
    set_x(60, -17);
    set_x(61, 112);
    set_x(62, -126);
    set_x(63, -80);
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
    set_x(0, -103);
    set_x(1, -81);
    set_x(2, -66);
    set_x(3, -35);
    set_x(4, 92);
    set_x(5, -97);
    set_x(6, 0);
    set_x(7, -42);
    set_x(8, -75);
    set_x(9, 89);
    set_x(10, 96);
    set_x(11, 17);
    set_x(12, 95);
    set_x(13, 74);
    set_x(14, 25);
    set_x(15, 95);
    set_x(16, -23);
    set_x(17, -60);
    set_x(18, -99);
    set_x(19, -53);
    set_x(20, 69);
    set_x(21, 83);
    set_x(22, 44);
    set_x(23, 56);
    set_x(24, 53);
    set_x(25, -94);
    set_x(26, 91);
    set_x(27, -98);
    set_x(28, -10);
    set_x(29, 6);
    set_x(30, 125);
    set_x(31, 3);
    set_x(32, 70);
    set_x(33, -117);
    set_x(34, -90);
    set_x(35, -105);
    set_x(36, -101);
    set_x(37, 116);
    set_x(38, -85);
    set_x(39, -8);
    set_x(40, -101);
    set_x(41, 21);
    set_x(42, -38);
    set_x(43, -31);
    set_x(44, 57);
    set_x(45, 96);
    set_x(46, 31);
    set_x(47, 107);
    set_x(48, 79);
    set_x(49, -123);
    set_x(50, 93);
    set_x(51, 100);
    set_x(52, 22);
    set_x(53, 25);
    set_x(54, 19);
    set_x(55, 15);
    set_x(56, 1);
    set_x(57, 49);
    set_x(58, 36);
    set_x(59, 99);
    set_x(60, 83);
    set_x(61, -19);
    set_x(62, 68);
    set_x(63, 57);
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
    set_x(0, -5);
    set_x(1, -46);
    set_x(2, -13);
    set_x(3, -12);
    set_x(4, -88);
    set_x(5, 72);
    set_x(6, 121);
    set_x(7, -17);
    set_x(8, 57);
    set_x(9, -42);
    set_x(10, -58);
    set_x(11, -128);
    set_x(12, -67);
    set_x(13, -31);
    set_x(14, 80);
    set_x(15, 79);
    set_x(16, 58);
    set_x(17, 113);
    set_x(18, -26);
    set_x(19, -21);
    set_x(20, 25);
    set_x(21, -20);
    set_x(22, 91);
    set_x(23, -9);
    set_x(24, -119);
    set_x(25, 74);
    set_x(26, -30);
    set_x(27, 83);
    set_x(28, 20);
    set_x(29, -115);
    set_x(30, -118);
    set_x(31, -118);
    set_x(32, -59);
    set_x(33, -31);
    set_x(34, 76);
    set_x(35, -96);
    set_x(36, -98);
    set_x(37, -10);
    set_x(38, -32);
    set_x(39, 104);
    set_x(40, -118);
    set_x(41, 91);
    set_x(42, -116);
    set_x(43, 125);
    set_x(44, 74);
    set_x(45, 8);
    set_x(46, -17);
    set_x(47, 19);
    set_x(48, -80);
    set_x(49, -91);
    set_x(50, -49);
    set_x(51, -115);
    set_x(52, 38);
    set_x(53, 74);
    set_x(54, -52);
    set_x(55, -38);
    set_x(56, 70);
    set_x(57, -27);
    set_x(58, -39);
    set_x(59, 23);
    set_x(60, 32);
    set_x(61, -102);
    set_x(62, 123);
    set_x(63, -119);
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
    set_x(0, -103);
    set_x(1, 50);
    set_x(2, 33);
    set_x(3, 62);
    set_x(4, 64);
    set_x(5, -3);
    set_x(6, 122);
    set_x(7, -91);
    set_x(8, 67);
    set_x(9, 92);
    set_x(10, 43);
    set_x(11, 29);
    set_x(12, 33);
    set_x(13, -7);
    set_x(14, -12);
    set_x(15, -4);
    set_x(16, 36);
    set_x(17, -93);
    set_x(18, -117);
    set_x(19, 29);
    set_x(20, 63);
    set_x(21, 54);
    set_x(22, 60);
    set_x(23, -113);
    set_x(24, 104);
    set_x(25, 118);
    set_x(26, -106);
    set_x(27, 29);
    set_x(28, -15);
    set_x(29, 12);
    set_x(30, -34);
    set_x(31, -23);
    set_x(32, -70);
    set_x(33, -68);
    set_x(34, -55);
    set_x(35, 72);
    set_x(36, -71);
    set_x(37, -47);
    set_x(38, -3);
    set_x(39, 16);
    set_x(40, -41);
    set_x(41, -111);
    set_x(42, -52);
    set_x(43, -38);
    set_x(44, 82);
    set_x(45, -24);
    set_x(46, -52);
    set_x(47, -112);
    set_x(48, -113);
    set_x(49, -79);
    set_x(50, -4);
    set_x(51, 6);
    set_x(52, -88);
    set_x(53, -112);
    set_x(54, -8);
    set_x(55, -86);
    set_x(56, 79);
    set_x(57, 0);
    set_x(58, 5);
    set_x(59, 85);
    set_x(60, 90);
    set_x(61, -77);
    set_x(62, -63);
    set_x(63, 5);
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
    set_x(0, 103);
    set_x(1, -20);
    set_x(2, 54);
    set_x(3, -112);
    set_x(4, 117);
    set_x(5, 116);
    set_x(6, -67);
    set_x(7, 36);
    set_x(8, -69);
    set_x(9, 117);
    set_x(10, 11);
    set_x(11, -12);
    set_x(12, -64);
    set_x(13, -60);
    set_x(14, 37);
    set_x(15, -73);
    set_x(16, 114);
    set_x(17, 42);
    set_x(18, 96);
    set_x(19, -118);
    set_x(20, 113);
    set_x(21, -66);
    set_x(22, -82);
    set_x(23, -112);
    set_x(24, 46);
    set_x(25, 61);
    set_x(26, 5);
    set_x(27, 10);
    set_x(28, 69);
    set_x(29, 72);
    set_x(30, -54);
    set_x(31, 28);
    set_x(32, -28);
    set_x(33, 17);
    set_x(34, 83);
    set_x(35, 36);
    set_x(36, -104);
    set_x(37, -105);
    set_x(38, 39);
    set_x(39, 125);
    set_x(40, 19);
    set_x(41, 75);
    set_x(42, -2);
    set_x(43, 49);
    set_x(44, 119);
    set_x(45, 124);
    set_x(46, -24);
    set_x(47, 124);
    set_x(48, -103);
    set_x(49, -121);
    set_x(50, 34);
    set_x(51, 16);
    set_x(52, 70);
    set_x(53, -125);
    set_x(54, 84);
    set_x(55, -127);
    set_x(56, -128);
    set_x(57, -31);
    set_x(58, 4);
    set_x(59, 44);
    set_x(60, 50);
    set_x(61, -87);
    set_x(62, 106);
    set_x(63, -87);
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
    set_x(1, -63);
    set_x(2, 81);
    set_x(3, -79);
    set_x(4, 110);
    set_x(5, -91);
    set_x(6, -93);
    set_x(7, 2);
    set_x(8, -6);
    set_x(9, 80);
    set_x(10, -98);
    set_x(11, 127);
    set_x(12, -107);
    set_x(13, -25);
    set_x(14, 15);
    set_x(15, -117);
    set_x(16, 72);
    set_x(17, 99);
    set_x(18, 82);
    set_x(19, 11);
    set_x(20, -99);
    set_x(21, 96);
    set_x(22, -1);
    set_x(23, 51);
    set_x(24, 22);
    set_x(25, 26);
    set_x(26, -39);
    set_x(27, -88);
    set_x(28, -39);
    set_x(29, -44);
    set_x(30, 36);
    set_x(31, 56);
    set_x(32, -24);
    set_x(33, 24);
    set_x(34, -59);
    set_x(35, 43);
    set_x(36, -84);
    set_x(37, 12);
    set_x(38, -28);
    set_x(39, 124);
    set_x(40, 54);
    set_x(41, -4);
    set_x(42, -73);
    set_x(43, -60);
    set_x(44, -15);
    set_x(45, -89);
    set_x(46, 15);
    set_x(47, 80);
    set_x(48, 126);
    set_x(49, -82);
    set_x(50, -31);
    set_x(51, 78);
    set_x(52, -90);
    set_x(53, -44);
    set_x(54, -107);
    set_x(55, -24);
    set_x(56, -27);
    set_x(57, -72);
    set_x(58, 119);
    set_x(59, 47);
    set_x(60, -70);
    set_x(61, -90);
    set_x(62, 104);
    set_x(63, -110);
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
    set_x(0, -47);
    set_x(1, -90);
    set_x(2, -64);
    set_x(3, -42);
    set_x(4, 121);
    set_x(5, -4);
    set_x(6, 36);
    set_x(7, 95);
    set_x(8, 123);
    set_x(9, -104);
    set_x(10, -62);
    set_x(11, 23);
    set_x(12, -7);
    set_x(13, -17);
    set_x(14, -15);
    set_x(15, 67);
    set_x(16, 108);
    set_x(17, 18);
    set_x(18, -55);
    set_x(19, -30);
    set_x(20, -51);
    set_x(21, -29);
    set_x(22, 126);
    set_x(23, -95);
    set_x(24, 42);
    set_x(25, 35);
    set_x(26, -30);
    set_x(27, -81);
    set_x(28, 98);
    set_x(29, 61);
    set_x(30, 49);
    set_x(31, 73);
    set_x(32, 80);
    set_x(33, -12);
    set_x(34, 84);
    set_x(35, 114);
    set_x(36, -38);
    set_x(37, 110);
    set_x(38, 105);
    set_x(39, 81);
    set_x(40, 47);
    set_x(41, -61);
    set_x(42, -36);
    set_x(43, -12);
    set_x(44, 24);
    set_x(45, -107);
    set_x(46, -108);
    set_x(47, -61);
    set_x(48, 47);
    set_x(49, 33);
    set_x(50, -95);
    set_x(51, -82);
    set_x(52, -70);
    set_x(53, 4);
    set_x(54, 64);
    set_x(55, 71);
    set_x(56, -8);
    set_x(57, -32);
    set_x(58, -33);
    set_x(59, -124);
    set_x(60, 33);
    set_x(61, 90);
    set_x(62, 102);
    set_x(63, 10);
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
    set_x(0, 28);
    set_x(1, 79);
    set_x(2, 68);
    set_x(3, 37);
    set_x(4, 106);
    set_x(5, -30);
    set_x(6, 115);
    set_x(7, 106);
    set_x(8, -104);
    set_x(9, -14);
    set_x(10, 97);
    set_x(11, -111);
    set_x(12, 108);
    set_x(13, 25);
    set_x(14, 93);
    set_x(15, -6);
    set_x(16, -63);
    set_x(17, -109);
    set_x(18, -123);
    set_x(19, 39);
    set_x(20, 123);
    set_x(21, -106);
    set_x(22, 114);
    set_x(23, -95);
    set_x(24, -83);
    set_x(25, 2);
    set_x(26, -41);
    set_x(27, 114);
    set_x(28, 119);
    set_x(29, -32);
    set_x(30, -43);
    set_x(31, -116);
    set_x(32, -34);
    set_x(33, 48);
    set_x(34, -57);
    set_x(35, 6);
    set_x(36, 90);
    set_x(37, -78);
    set_x(38, 68);
    set_x(39, -43);
    set_x(40, -11);
    set_x(41, 9);
    set_x(42, -100);
    set_x(43, 105);
    set_x(44, -98);
    set_x(45, -35);
    set_x(46, 19);
    set_x(47, 50);
    set_x(48, -115);
    set_x(49, -14);
    set_x(50, -8);
    set_x(51, 61);
    set_x(52, -28);
    set_x(53, -71);
    set_x(54, 30);
    set_x(55, 14);
    set_x(56, 18);
    set_x(57, -57);
    set_x(58, 66);
    set_x(59, 17);
    set_x(60, 58);
    set_x(61, -33);
    set_x(62, 82);
    set_x(63, 124);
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
    set_x(0, 37);
    set_x(1, -127);
    set_x(2, -127);
    set_x(3, 76);
    set_x(4, -40);
    set_x(5, 116);
    set_x(6, 78);
    set_x(7, 68);
    set_x(8, -128);
    set_x(9, 29);
    set_x(10, 109);
    set_x(11, -46);
    set_x(12, 90);
    set_x(13, 65);
    set_x(14, -61);
    set_x(15, -102);
    set_x(16, -20);
    set_x(17, -44);
    set_x(18, -78);
    set_x(19, 126);
    set_x(20, -35);
    set_x(21, 107);
    set_x(22, 54);
    set_x(23, -3);
    set_x(24, -70);
    set_x(25, 68);
    set_x(26, 103);
    set_x(27, 61);
    set_x(28, 39);
    set_x(29, -109);
    set_x(30, 34);
    set_x(31, -40);
    set_x(32, 41);
    set_x(33, 27);
    set_x(34, -96);
    set_x(35, -76);
    set_x(36, -51);
    set_x(37, -122);
    set_x(38, 38);
    set_x(39, -100);
    set_x(40, -47);
    set_x(41, 44);
    set_x(42, 111);
    set_x(43, -75);
    set_x(44, 29);
    set_x(45, 0);
    set_x(46, 38);
    set_x(47, -94);
    set_x(48, 106);
    set_x(49, 116);
    set_x(50, -46);
    set_x(51, 4);
    set_x(52, -125);
    set_x(53, -89);
    set_x(54, 101);
    set_x(55, -122);
    set_x(56, 11);
    set_x(57, 89);
    set_x(58, 9);
    set_x(59, 82);
    set_x(60, -128);
    set_x(61, 84);
    set_x(62, 73);
    set_x(63, -48);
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
    set_x(0, -128);
    set_x(1, -38);
    set_x(2, 91);
    set_x(3, -99);
    set_x(4, -46);
    set_x(5, 9);
    set_x(6, 79);
    set_x(7, 11);
    set_x(8, 118);
    set_x(9, -12);
    set_x(10, -69);
    set_x(11, -25);
    set_x(12, 68);
    set_x(13, 103);
    set_x(14, 40);
    set_x(15, -67);
    set_x(16, 5);
    set_x(17, -17);
    set_x(18, -24);
    set_x(19, 38);
    set_x(20, -102);
    set_x(21, 119);
    set_x(22, 79);
    set_x(23, -117);
    set_x(24, 124);
    set_x(25, 4);
    set_x(26, 28);
    set_x(27, -43);
    set_x(28, -28);
    set_x(29, 72);
    set_x(30, -33);
    set_x(31, -83);
    set_x(32, -116);
    set_x(33, -73);
    set_x(34, 8);
    set_x(35, 20);
    set_x(36, 121);
    set_x(37, 40);
    set_x(38, 50);
    set_x(39, 88);
    set_x(40, 77);
    set_x(41, 24);
    set_x(42, -88);
    set_x(43, 89);
    set_x(44, -120);
    set_x(45, -77);
    set_x(46, -103);
    set_x(47, 66);
    set_x(48, -110);
    set_x(49, -13);
    set_x(50, -51);
    set_x(51, 6);
    set_x(52, -127);
    set_x(53, -104);
    set_x(54, -107);
    set_x(55, 82);
    set_x(56, 61);
    set_x(57, -91);
    set_x(58, -28);
    set_x(59, 21);
    set_x(60, -126);
    set_x(61, 67);
    set_x(62, -73);
    set_x(63, -37);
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
    set_x(0, 35);
    set_x(1, -118);
    set_x(2, 80);
    set_x(3, 95);
    set_x(4, 63);
    set_x(5, 9);
    set_x(6, 8);
    set_x(7, 112);
    set_x(8, 67);
    set_x(9, 51);
    set_x(10, -71);
    set_x(11, 38);
    set_x(12, 92);
    set_x(13, 86);
    set_x(14, 28);
    set_x(15, -114);
    set_x(16, -34);
    set_x(17, -50);
    set_x(18, -15);
    set_x(19, -25);
    set_x(20, 100);
    set_x(21, 107);
    set_x(22, -102);
    set_x(23, -64);
    set_x(24, -104);
    set_x(25, -50);
    set_x(26, -73);
    set_x(27, -75);
    set_x(28, -127);
    set_x(29, 104);
    set_x(30, 62);
    set_x(31, -107);
    set_x(32, -81);
    set_x(33, 71);
    set_x(34, -65);
    set_x(35, -107);
    set_x(36, -91);
    set_x(37, 15);
    set_x(38, 120);
    set_x(39, -102);
    set_x(40, -48);
    set_x(41, 80);
    set_x(42, 53);
    set_x(43, 2);
    set_x(44, 94);
    set_x(45, -33);
    set_x(46, -41);
    set_x(47, 51);
    set_x(48, -45);
    set_x(49, -42);
    set_x(50, -56);
    set_x(51, -52);
    set_x(52, -39);
    set_x(53, 47);
    set_x(54, 38);
    set_x(55, 118);
    set_x(56, -114);
    set_x(57, 3);
    set_x(58, 112);
    set_x(59, -111);
    set_x(60, 107);
    set_x(61, -49);
    set_x(62, 124);
    set_x(63, -77);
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
    set_x(0, -112);
    set_x(1, 103);
    set_x(2, -59);
    set_x(3, 103);
    set_x(4, -6);
    set_x(5, 31);
    set_x(6, 71);
    set_x(7, -127);
    set_x(8, -115);
    set_x(9, 56);
    set_x(10, 48);
    set_x(11, 70);
    set_x(12, 58);
    set_x(13, 57);
    set_x(14, 29);
    set_x(15, 21);
    set_x(16, 89);
    set_x(17, 77);
    set_x(18, 127);
    set_x(19, -51);
    set_x(20, -55);
    set_x(21, -82);
    set_x(22, -16);
    set_x(23, 127);
    set_x(24, 88);
    set_x(25, -125);
    set_x(26, -51);
    set_x(27, 1);
    set_x(28, -43);
    set_x(29, -19);
    set_x(30, -112);
    set_x(31, 6);
    set_x(32, 30);
    set_x(33, 13);
    set_x(34, 66);
    set_x(35, -78);
    set_x(36, -72);
    set_x(37, 46);
    set_x(38, 63);
    set_x(39, 76);
    set_x(40, 116);
    set_x(41, 82);
    set_x(42, 82);
    set_x(43, -103);
    set_x(44, -63);
    set_x(45, 9);
    set_x(46, -11);
    set_x(47, 42);
    set_x(48, -114);
    set_x(49, -33);
    set_x(50, -47);
    set_x(51, -35);
    set_x(52, -88);
    set_x(53, -116);
    set_x(54, -34);
    set_x(55, 71);
    set_x(56, -128);
    set_x(57, -29);
    set_x(58, -53);
    set_x(59, -40);
    set_x(60, 100);
    set_x(61, 34);
    set_x(62, 2);
    set_x(63, -97);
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
    set_x(0, 0);
    set_x(1, 9);
    set_x(2, 70);
    set_x(3, 43);
    set_x(4, 63);
    set_x(5, 89);
    set_x(6, 77);
    set_x(7, 126);
    set_x(8, -26);
    set_x(9, 93);
    set_x(10, -91);
    set_x(11, -111);
    set_x(12, 70);
    set_x(13, -73);
    set_x(14, 81);
    set_x(15, -91);
    set_x(16, -51);
    set_x(17, 72);
    set_x(18, 39);
    set_x(19, -14);
    set_x(20, -107);
    set_x(21, 83);
    set_x(22, -53);
    set_x(23, 60);
    set_x(24, -52);
    set_x(25, -26);
    set_x(26, -42);
    set_x(27, -1);
    set_x(28, 11);
    set_x(29, 50);
    set_x(30, -18);
    set_x(31, -77);
    set_x(32, 48);
    set_x(33, 74);
    set_x(34, -89);
    set_x(35, -41);
    set_x(36, 38);
    set_x(37, -99);
    set_x(38, -116);
    set_x(39, -125);
    set_x(40, -76);
    set_x(41, 32);
    set_x(42, 29);
    set_x(43, 82);
    set_x(44, -115);
    set_x(45, 125);
    set_x(46, 46);
    set_x(47, -54);
    set_x(48, 78);
    set_x(49, 41);
    set_x(50, 34);
    set_x(51, -87);
    set_x(52, 21);
    set_x(53, 70);
    set_x(54, -89);
    set_x(55, -123);
    set_x(56, 19);
    set_x(57, 94);
    set_x(58, -49);
    set_x(59, 127);
    set_x(60, 6);
    set_x(61, 10);
    set_x(62, -127);
    set_x(63, 77);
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
    set_x(0, 116);
    set_x(1, 54);
    set_x(2, -14);
    set_x(3, -1);
    set_x(4, 84);
    set_x(5, -16);
    set_x(6, -35);
    set_x(7, -106);
    set_x(8, 23);
    set_x(9, -126);
    set_x(10, -91);
    set_x(11, 22);
    set_x(12, -61);
    set_x(13, -63);
    set_x(14, 41);
    set_x(15, -57);
    set_x(16, -119);
    set_x(17, -12);
    set_x(18, 97);
    set_x(19, -85);
    set_x(20, -50);
    set_x(21, -62);
    set_x(22, -127);
    set_x(23, 37);
    set_x(24, 94);
    set_x(25, 30);
    set_x(26, 112);
    set_x(27, -18);
    set_x(28, 54);
    set_x(29, -5);
    set_x(30, 115);
    set_x(31, -54);
    set_x(32, -21);
    set_x(33, 54);
    set_x(34, -24);
    set_x(35, 107);
    set_x(36, 61);
    set_x(37, 78);
    set_x(38, 105);
    set_x(39, -126);
    set_x(40, -93);
    set_x(41, -38);
    set_x(42, 63);
    set_x(43, -36);
    set_x(44, 53);
    set_x(45, 81);
    set_x(46, 57);
    set_x(47, -20);
    set_x(48, -82);
    set_x(49, 8);
    set_x(50, -104);
    set_x(51, -56);
    set_x(52, 111);
    set_x(53, -122);
    set_x(54, -52);
    set_x(55, 54);
    set_x(56, 51);
    set_x(57, -112);
    set_x(58, 99);
    set_x(59, 81);
    set_x(60, 57);
    set_x(61, 14);
    set_x(62, -15);
    set_x(63, 60);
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
    set_x(0, -80);
    set_x(1, 90);
    set_x(2, 50);
    set_x(3, -124);
    set_x(4, -82);
    set_x(5, 2);
    set_x(6, 123);
    set_x(7, -85);
    set_x(8, -13);
    set_x(9, 51);
    set_x(10, -112);
    set_x(11, -69);
    set_x(12, 38);
    set_x(13, 117);
    set_x(14, 127);
    set_x(15, 13);
    set_x(16, 71);
    set_x(17, 64);
    set_x(18, 22);
    set_x(19, 1);
    set_x(20, -15);
    set_x(21, -95);
    set_x(22, -121);
    set_x(23, 2);
    set_x(24, 30);
    set_x(25, 19);
    set_x(26, -88);
    set_x(27, -114);
    set_x(28, -37);
    set_x(29, 77);
    set_x(30, -6);
    set_x(31, -62);
    set_x(32, 98);
    set_x(33, -51);
    set_x(34, -24);
    set_x(35, 71);
    set_x(36, -42);
    set_x(37, 95);
    set_x(38, -117);
    set_x(39, -118);
    set_x(40, 121);
    set_x(41, 119);
    set_x(42, -24);
    set_x(43, 42);
    set_x(44, -11);
    set_x(45, -105);
    set_x(46, -73);
    set_x(47, 31);
    set_x(48, 32);
    set_x(49, 94);
    set_x(50, -43);
    set_x(51, 26);
    set_x(52, 27);
    set_x(53, -82);
    set_x(54, -106);
    set_x(55, -107);
    set_x(56, 67);
    set_x(57, 77);
    set_x(58, 25);
    set_x(59, 46);
    set_x(60, 24);
    set_x(61, -96);
    set_x(62, 91);
    set_x(63, 95);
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
    set_x(0, -82);
    set_x(1, 3);
    set_x(2, 109);
    set_x(3, -47);
    set_x(4, 9);
    set_x(5, -110);
    set_x(6, -101);
    set_x(7, -66);
    set_x(8, 51);
    set_x(9, 103);
    set_x(10, -22);
    set_x(11, 70);
    set_x(12, 84);
    set_x(13, -74);
    set_x(14, 68);
    set_x(15, 0);
    set_x(16, -32);
    set_x(17, 92);
    set_x(18, 30);
    set_x(19, -46);
    set_x(20, 22);
    set_x(21, -125);
    set_x(22, 115);
    set_x(23, 34);
    set_x(24, 45);
    set_x(25, 102);
    set_x(26, 111);
    set_x(27, -27);
    set_x(28, 68);
    set_x(29, 64);
    set_x(30, -18);
    set_x(31, 63);
    set_x(32, -62);
    set_x(33, -82);
    set_x(34, 11);
    set_x(35, 111);
    set_x(36, -58);
    set_x(37, 90);
    set_x(38, -33);
    set_x(39, 126);
    set_x(40, -119);
    set_x(41, -81);
    set_x(42, -20);
    set_x(43, 94);
    set_x(44, -8);
    set_x(45, 24);
    set_x(46, 68);
    set_x(47, 49);
    set_x(48, 103);
    set_x(49, -17);
    set_x(50, 89);
    set_x(51, -38);
    set_x(52, 37);
    set_x(53, 85);
    set_x(54, 53);
    set_x(55, 92);
    set_x(56, -48);
    set_x(57, 123);
    set_x(58, -70);
    set_x(59, -11);
    set_x(60, 71);
    set_x(61, 34);
    set_x(62, -17);
    set_x(63, -50);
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
    set_x(0, -111);
    set_x(1, -72);
    set_x(2, 15);
    set_x(3, 48);
    set_x(4, -49);
    set_x(5, 88);
    set_x(6, -115);
    set_x(7, -96);
    set_x(8, -66);
    set_x(9, -48);
    set_x(10, -50);
    set_x(11, 29);
    set_x(12, 40);
    set_x(13, -23);
    set_x(14, 69);
    set_x(15, -28);
    set_x(16, 28);
    set_x(17, -45);
    set_x(18, -111);
    set_x(19, 121);
    set_x(20, 13);
    set_x(21, 55);
    set_x(22, -22);
    set_x(23, 7);
    set_x(24, 98);
    set_x(25, 126);
    set_x(26, 66);
    set_x(27, 100);
    set_x(28, -37);
    set_x(29, -86);
    set_x(30, -121);
    set_x(31, 34);
    set_x(32, -75);
    set_x(33, 89);
    set_x(34, -84);
    set_x(35, -23);
    set_x(36, -18);
    set_x(37, 23);
    set_x(38, -101);
    set_x(39, 13);
    set_x(40, -99);
    set_x(41, 57);
    set_x(42, 77);
    set_x(43, 3);
    set_x(44, 118);
    set_x(45, 34);
    set_x(46, 24);
    set_x(47, 27);
    set_x(48, 117);
    set_x(49, -67);
    set_x(50, 122);
    set_x(51, -77);
    set_x(52, 35);
    set_x(53, 15);
    set_x(54, -11);
    set_x(55, 97);
    set_x(56, 46);
    set_x(57, 28);
    set_x(58, -110);
    set_x(59, 55);
    set_x(60, 86);
    set_x(61, 112);
    set_x(62, -89);
    set_x(63, -12);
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
    set_x(0, -76);
    set_x(1, 80);
    set_x(2, 49);
    set_x(3, -128);
    set_x(4, -52);
    set_x(5, 116);
    set_x(6, -120);
    set_x(7, 7);
    set_x(8, 19);
    set_x(9, 7);
    set_x(10, 24);
    set_x(11, 93);
    set_x(12, -40);
    set_x(13, -107);
    set_x(14, -5);
    set_x(15, 51);
    set_x(16, -23);
    set_x(17, -14);
    set_x(18, 76);
    set_x(19, 117);
    set_x(20, 116);
    set_x(21, 42);
    set_x(22, 59);
    set_x(23, -63);
    set_x(24, 1);
    set_x(25, -73);
    set_x(26, -78);
    set_x(27, 3);
    set_x(28, 112);
    set_x(29, 80);
    set_x(30, -44);
    set_x(31, -50);
    set_x(32, 63);
    set_x(33, -38);
    set_x(34, -110);
    set_x(35, 41);
    set_x(36, -25);
    set_x(37, 40);
    set_x(38, -79);
    set_x(39, 81);
    set_x(40, 2);
    set_x(41, -94);
    set_x(42, 121);
    set_x(43, 16);
    set_x(44, 76);
    set_x(45, 75);
    set_x(46, -103);
    set_x(47, 2);
    set_x(48, -52);
    set_x(49, -96);
    set_x(50, 84);
    set_x(51, -25);
    set_x(52, -70);
    set_x(53, -39);
    set_x(54, -71);
    set_x(55, -17);
    set_x(56, 6);
    set_x(57, -128);
    set_x(58, -98);
    set_x(59, -34);
    set_x(60, 67);
    set_x(61, 54);
    set_x(62, 104);
    set_x(63, -72);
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
    set_x(0, -101);
    set_x(1, 75);
    set_x(2, -46);
    set_x(3, 102);
    set_x(4, -13);
    set_x(5, -123);
    set_x(6, -86);
    set_x(7, -39);
    set_x(8, -34);
    set_x(9, -62);
    set_x(10, -31);
    set_x(11, 33);
    set_x(12, 40);
    set_x(13, 115);
    set_x(14, -26);
    set_x(15, -29);
    set_x(16, -127);
    set_x(17, 47);
    set_x(18, -2);
    set_x(19, 127);
    set_x(20, -50);
    set_x(21, -61);
    set_x(22, -47);
    set_x(23, -125);
    set_x(24, -93);
    set_x(25, 13);
    set_x(26, -81);
    set_x(27, 52);
    set_x(28, 24);
    set_x(29, 29);
    set_x(30, -70);
    set_x(31, -50);
    set_x(32, 0);
    set_x(33, 109);
    set_x(34, -82);
    set_x(35, -28);
    set_x(36, 69);
    set_x(37, -100);
    set_x(38, 107);
    set_x(39, -93);
    set_x(40, -114);
    set_x(41, -114);
    set_x(42, -22);
    set_x(43, -93);
    set_x(44, 12);
    set_x(45, 106);
    set_x(46, 101);
    set_x(47, -50);
    set_x(48, 28);
    set_x(49, 58);
    set_x(50, 56);
    set_x(51, 54);
    set_x(52, 4);
    set_x(53, 54);
    set_x(54, -71);
    set_x(55, 44);
    set_x(56, -69);
    set_x(57, 113);
    set_x(58, 36);
    set_x(59, -120);
    set_x(60, -77);
    set_x(61, -41);
    set_x(62, -79);
    set_x(63, 20);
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
    set_x(0, 36);
    set_x(1, 20);
    set_x(2, -71);
    set_x(3, -51);
    set_x(4, 115);
    set_x(5, 89);
    set_x(6, -128);
    set_x(7, 109);
    set_x(8, -63);
    set_x(9, -67);
    set_x(10, -46);
    set_x(11, 40);
    set_x(12, 1);
    set_x(13, -7);
    set_x(14, -96);
    set_x(15, -30);
    set_x(16, 80);
    set_x(17, -80);
    set_x(18, 28);
    set_x(19, 84);
    set_x(20, 21);
    set_x(21, 46);
    set_x(22, -84);
    set_x(23, -117);
    set_x(24, 64);
    set_x(25, 19);
    set_x(26, -30);
    set_x(27, -31);
    set_x(28, 42);
    set_x(29, 121);
    set_x(30, -113);
    set_x(31, -115);
    set_x(32, -18);
    set_x(33, -101);
    set_x(34, 96);
    set_x(35, 23);
    set_x(36, -89);
    set_x(37, -30);
    set_x(38, -55);
    set_x(39, 115);
    set_x(40, -55);
    set_x(41, -94);
    set_x(42, 11);
    set_x(43, -91);
    set_x(44, 101);
    set_x(45, 49);
    set_x(46, 123);
    set_x(47, 45);
    set_x(48, 89);
    set_x(49, -4);
    set_x(50, -125);
    set_x(51, 85);
    set_x(52, 125);
    set_x(53, 104);
    set_x(54, 120);
    set_x(55, 46);
    set_x(56, 121);
    set_x(57, -1);
    set_x(58, 59);
    set_x(59, -38);
    set_x(60, 65);
    set_x(61, 4);
    set_x(62, -15);
    set_x(63, 66);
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
    set_x(0, -73);
    set_x(1, -111);
    set_x(2, -31);
    set_x(3, -5);
    set_x(4, -23);
    set_x(5, 65);
    set_x(6, -5);
    set_x(7, 123);
    set_x(8, 111);
    set_x(9, 26);
    set_x(10, -88);
    set_x(11, -72);
    set_x(12, -113);
    set_x(13, 7);
    set_x(14, 78);
    set_x(15, -115);
    set_x(16, 79);
    set_x(17, -98);
    set_x(18, 27);
    set_x(19, 38);
    set_x(20, 120);
    set_x(21, 117);
    set_x(22, 101);
    set_x(23, 55);
    set_x(24, 41);
    set_x(25, 126);
    set_x(26, 108);
    set_x(27, 14);
    set_x(28, -36);
    set_x(29, -47);
    set_x(30, -36);
    set_x(31, -49);
    set_x(32, 80);
    set_x(33, 71);
    set_x(34, -17);
    set_x(35, -112);
    set_x(36, -119);
    set_x(37, 111);
    set_x(38, 1);
    set_x(39, -116);
    set_x(40, 20);
    set_x(41, 71);
    set_x(42, -43);
    set_x(43, 52);
    set_x(44, 32);
    set_x(45, 67);
    set_x(46, -105);
    set_x(47, -118);
    set_x(48, -97);
    set_x(49, -75);
    set_x(50, -33);
    set_x(51, 44);
    set_x(52, -59);
    set_x(53, -125);
    set_x(54, -26);
    set_x(55, -5);
    set_x(56, 91);
    set_x(57, 79);
    set_x(58, 119);
    set_x(59, 55);
    set_x(60, 14);
    set_x(61, -26);
    set_x(62, -108);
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
    set_x(0, 68);
    set_x(1, -93);
    set_x(2, 16);
    set_x(3, -40);
    set_x(4, -1);
    set_x(5, 41);
    set_x(6, -58);
    set_x(7, -89);
    set_x(8, 105);
    set_x(9, 65);
    set_x(10, -13);
    set_x(11, -15);
    set_x(12, 14);
    set_x(13, 14);
    set_x(14, -57);
    set_x(15, 7);
    set_x(16, 46);
    set_x(17, 65);
    set_x(18, 120);
    set_x(19, -49);
    set_x(20, 63);
    set_x(21, 20);
    set_x(22, -92);
    set_x(23, 54);
    set_x(24, -85);
    set_x(25, -8);
    set_x(26, 23);
    set_x(27, 28);
    set_x(28, -47);
    set_x(29, -61);
    set_x(30, 21);
    set_x(31, 110);
    set_x(32, 109);
    set_x(33, -80);
    set_x(34, -102);
    set_x(35, 39);
    set_x(36, -107);
    set_x(37, -116);
    set_x(38, -127);
    set_x(39, 102);
    set_x(40, 123);
    set_x(41, 93);
    set_x(42, 116);
    set_x(43, -119);
    set_x(44, 110);
    set_x(45, -99);
    set_x(46, -92);
    set_x(47, 53);
    set_x(48, -66);
    set_x(49, -45);
    set_x(50, -72);
    set_x(51, 114);
    set_x(52, 19);
    set_x(53, -38);
    set_x(54, -62);
    set_x(55, 45);
    set_x(56, 96);
    set_x(57, 15);
    set_x(58, -24);
    set_x(59, 113);
    set_x(60, -73);
    set_x(61, -76);
    set_x(62, 55);
    set_x(63, 22);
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
    set_x(0, -97);
    set_x(1, -18);
    set_x(2, -98);
    set_x(3, 117);
    set_x(4, 73);
    set_x(5, 20);
    set_x(6, -27);
    set_x(7, 80);
    set_x(8, -50);
    set_x(9, 31);
    set_x(10, -86);
    set_x(11, 9);
    set_x(12, -51);
    set_x(13, -65);
    set_x(14, 91);
    set_x(15, 5);
    set_x(16, 123);
    set_x(17, -94);
    set_x(18, 116);
    set_x(19, -99);
    set_x(20, -88);
    set_x(21, -111);
    set_x(22, -128);
    set_x(23, 26);
    set_x(24, -120);
    set_x(25, 52);
    set_x(26, 87);
    set_x(27, -96);
    set_x(28, 37);
    set_x(29, 116);
    set_x(30, 80);
    set_x(31, 94);
    set_x(32, 58);
    set_x(33, 35);
    set_x(34, -109);
    set_x(35, -39);
    set_x(36, 88);
    set_x(37, -101);
    set_x(38, 24);
    set_x(39, -57);
    set_x(40, 37);
    set_x(41, -10);
    set_x(42, 4);
    set_x(43, -82);
    set_x(44, 97);
    set_x(45, -79);
    set_x(46, 60);
    set_x(47, 108);
    set_x(48, -69);
    set_x(49, 110);
    set_x(50, -23);
    set_x(51, -39);
    set_x(52, -62);
    set_x(53, -41);
    set_x(54, -52);
    set_x(55, -111);
    set_x(56, -85);
    set_x(57, -71);
    set_x(58, -3);
    set_x(59, -68);
    set_x(60, -48);
    set_x(61, -86);
    set_x(62, -126);
    set_x(63, -102);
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
    set_x(0, 44);
    set_x(1, 32);
    set_x(2, 101);
    set_x(3, 90);
    set_x(4, 63);
    set_x(5, 43);
    set_x(6, 120);
    set_x(7, -51);
    set_x(8, -4);
    set_x(9, -70);
    set_x(10, -107);
    set_x(11, 46);
    set_x(12, -10);
    set_x(13, 65);
    set_x(14, -57);
    set_x(15, -27);
    set_x(16, -68);
    set_x(17, -45);
    set_x(18, -102);
    set_x(19, -8);
    set_x(20, 93);
    set_x(21, 38);
    set_x(22, 116);
    set_x(23, -95);
    set_x(24, 115);
    set_x(25, 65);
    set_x(26, 25);
    set_x(27, -33);
    set_x(28, -19);
    set_x(29, 59);
    set_x(30, -44);
    set_x(31, -14);
    set_x(32, 48);
    set_x(33, 2);
    set_x(34, 22);
    set_x(35, 26);
    set_x(36, 124);
    set_x(37, 80);
    set_x(38, -55);
    set_x(39, -75);
    set_x(40, 81);
    set_x(41, -47);
    set_x(42, 44);
    set_x(43, 107);
    set_x(44, 16);
    set_x(45, -84);
    set_x(46, -100);
    set_x(47, 4);
    set_x(48, 3);
    set_x(49, -67);
    set_x(50, -11);
    set_x(51, 103);
    set_x(52, 73);
    set_x(53, 17);
    set_x(54, 104);
    set_x(55, -32);
    set_x(56, -34);
    set_x(57, -86);
    set_x(58, -37);
    set_x(59, -38);
    set_x(60, 3);
    set_x(61, -119);
    set_x(62, 7);
    set_x(63, -2);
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
    set_x(0, 27);
    set_x(1, 21);
    set_x(2, 3);
    set_x(3, -59);
    set_x(4, 2);
    set_x(5, 108);
    set_x(6, -8);
    set_x(7, -84);
    set_x(8, -82);
    set_x(9, -125);
    set_x(10, 98);
    set_x(11, -105);
    set_x(12, 44);
    set_x(13, 28);
    set_x(14, -8);
    set_x(15, -50);
    set_x(16, -69);
    set_x(17, -25);
    set_x(18, -115);
    set_x(19, -7);
    set_x(20, 28);
    set_x(21, 49);
    set_x(22, -50);
    set_x(23, 117);
    set_x(24, -93);
    set_x(25, 49);
    set_x(26, -30);
    set_x(27, -40);
    set_x(28, -91);
    set_x(29, -102);
    set_x(30, -64);
    set_x(31, -105);
    set_x(32, -29);
    set_x(33, -70);
    set_x(34, 90);
    set_x(35, 79);
    set_x(36, 64);
    set_x(37, -54);
    set_x(38, -35);
    set_x(39, -112);
    set_x(40, -5);
    set_x(41, 5);
    set_x(42, 28);
    set_x(43, -100);
    set_x(44, -15);
    set_x(45, -51);
    set_x(46, 33);
    set_x(47, 65);
    set_x(48, 29);
    set_x(49, 55);
    set_x(50, -12);
    set_x(51, -128);
    set_x(52, 106);
    set_x(53, -87);
    set_x(54, -120);
    set_x(55, -42);
    set_x(56, -31);
    set_x(57, 25);
    set_x(58, -107);
    set_x(59, -92);
    set_x(60, 66);
    set_x(61, 123);
    set_x(62, -90);
    set_x(63, 59);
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
