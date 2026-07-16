`timescale 1ns/1ps
module tb_ft_c06_l20_q_t8_h134285ea;
  localparam int XW = 8;
  localparam int ACCW = 32;
  localparam int N = 64;
  localparam int M = 16;
  logic signed [N*XW-1:0] i_x_flat;
  logic signed [M*ACCW-1:0] y_direct;
  logic signed [M*ACCW-1:0] y_pair;
  logic signed [M*ACCW-1:0] y_cse;

  ft_c06_l20_q_t8_h134285ea_direct u_direct (
      .i_x_flat(i_x_flat),
      .o_y_flat(y_direct)
  );
  ft_c06_l20_q_t8_h134285ea_copyneg u_pair (
      .i_x_flat(i_x_flat),
      .o_y_flat(y_pair)
  );
  ft_c06_l20_q_t8_h134285ea_signed_cse u_cse (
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
            0: expected_y = 32'sd0;
            1: expected_y = 32'sd762;
            2: expected_y = 32'sd635;
            3: expected_y = 32'sd1016;
            4: expected_y = 32'sd254;
            5: expected_y = -32'sd381;
            6: expected_y = -32'sd381;
            7: expected_y = 32'sd1397;
            8: expected_y = 32'sd762;
            9: expected_y = -32'sd254;
            10: expected_y = 32'sd381;
            11: expected_y = -32'sd254;
            12: expected_y = 32'sd508;
            13: expected_y = -32'sd889;
            14: expected_y = -32'sd1270;
            15: expected_y = -32'sd508;
            default: expected_y = '0;
          endcase
        end
        2: begin
          case (row)
            0: expected_y = 32'sd0;
            1: expected_y = -32'sd768;
            2: expected_y = -32'sd640;
            3: expected_y = -32'sd1024;
            4: expected_y = -32'sd256;
            5: expected_y = 32'sd384;
            6: expected_y = 32'sd384;
            7: expected_y = -32'sd1408;
            8: expected_y = -32'sd768;
            9: expected_y = 32'sd256;
            10: expected_y = -32'sd384;
            11: expected_y = 32'sd256;
            12: expected_y = -32'sd512;
            13: expected_y = 32'sd896;
            14: expected_y = 32'sd1280;
            15: expected_y = 32'sd512;
            default: expected_y = '0;
          endcase
        end
        3: begin
          case (row)
            0: expected_y = -32'sd255;
            1: expected_y = 32'sd507;
            2: expected_y = 32'sd1145;
            3: expected_y = -32'sd259;
            4: expected_y = -32'sd1;
            5: expected_y = -32'sd636;
            6: expected_y = -32'sd381;
            7: expected_y = 32'sd1142;
            8: expected_y = -32'sd3;
            9: expected_y = -32'sd254;
            10: expected_y = -32'sd639;
            11: expected_y = -32'sd509;
            12: expected_y = 32'sd508;
            13: expected_y = -32'sd634;
            14: expected_y = 32'sd1280;
            15: expected_y = -32'sd763;
            default: expected_y = '0;
          endcase
        end
        4: begin
          case (row)
            0: expected_y = 32'sd12;
            1: expected_y = 32'sd75;
            2: expected_y = -32'sd102;
            3: expected_y = 32'sd12;
            4: expected_y = -32'sd27;
            5: expected_y = -32'sd38;
            6: expected_y = -32'sd15;
            7: expected_y = -32'sd53;
            8: expected_y = 32'sd125;
            9: expected_y = -32'sd26;
            10: expected_y = -32'sd227;
            11: expected_y = 32'sd87;
            12: expected_y = 32'sd1;
            13: expected_y = -32'sd61;
            14: expected_y = 32'sd61;
            15: expected_y = 32'sd0;
            default: expected_y = '0;
          endcase
        end
        5: begin
          case (row)
            0: expected_y = -32'sd418;
            1: expected_y = 32'sd439;
            2: expected_y = 32'sd211;
            3: expected_y = -32'sd614;
            4: expected_y = -32'sd14;
            5: expected_y = 32'sd126;
            6: expected_y = 32'sd67;
            7: expected_y = 32'sd1161;
            8: expected_y = -32'sd543;
            9: expected_y = 32'sd177;
            10: expected_y = -32'sd155;
            11: expected_y = -32'sd158;
            12: expected_y = -32'sd322;
            13: expected_y = -32'sd513;
            14: expected_y = 32'sd133;
            15: expected_y = -32'sd641;
            default: expected_y = '0;
          endcase
        end
        6: begin
          case (row)
            0: expected_y = 32'sd1;
            1: expected_y = -32'sd486;
            2: expected_y = 32'sd78;
            3: expected_y = -32'sd140;
            4: expected_y = 32'sd232;
            5: expected_y = 32'sd9;
            6: expected_y = 32'sd250;
            7: expected_y = -32'sd131;
            8: expected_y = 32'sd316;
            9: expected_y = -32'sd377;
            10: expected_y = 32'sd262;
            11: expected_y = 32'sd313;
            12: expected_y = -32'sd136;
            13: expected_y = -32'sd1206;
            14: expected_y = -32'sd351;
            15: expected_y = 32'sd86;
            default: expected_y = '0;
          endcase
        end
        7: begin
          case (row)
            0: expected_y = -32'sd125;
            1: expected_y = -32'sd125;
            2: expected_y = -32'sd117;
            3: expected_y = 32'sd167;
            4: expected_y = -32'sd294;
            5: expected_y = -32'sd187;
            6: expected_y = 32'sd286;
            7: expected_y = -32'sd141;
            8: expected_y = -32'sd550;
            9: expected_y = -32'sd181;
            10: expected_y = 32'sd973;
            11: expected_y = -32'sd102;
            12: expected_y = -32'sd449;
            13: expected_y = 32'sd390;
            14: expected_y = -32'sd112;
            15: expected_y = -32'sd127;
            default: expected_y = '0;
          endcase
        end
        8: begin
          case (row)
            0: expected_y = 32'sd801;
            1: expected_y = 32'sd396;
            2: expected_y = 32'sd664;
            3: expected_y = 32'sd166;
            4: expected_y = -32'sd191;
            5: expected_y = -32'sd317;
            6: expected_y = 32'sd330;
            7: expected_y = 32'sd228;
            8: expected_y = -32'sd37;
            9: expected_y = -32'sd295;
            10: expected_y = -32'sd304;
            11: expected_y = 32'sd280;
            12: expected_y = -32'sd256;
            13: expected_y = 32'sd57;
            14: expected_y = 32'sd396;
            15: expected_y = 32'sd678;
            default: expected_y = '0;
          endcase
        end
        9: begin
          case (row)
            0: expected_y = -32'sd442;
            1: expected_y = 32'sd400;
            2: expected_y = -32'sd409;
            3: expected_y = -32'sd98;
            4: expected_y = -32'sd303;
            5: expected_y = -32'sd180;
            6: expected_y = -32'sd401;
            7: expected_y = 32'sd428;
            8: expected_y = 32'sd550;
            9: expected_y = -32'sd84;
            10: expected_y = -32'sd9;
            11: expected_y = 32'sd778;
            12: expected_y = 32'sd294;
            13: expected_y = -32'sd539;
            14: expected_y = -32'sd77;
            15: expected_y = -32'sd287;
            default: expected_y = '0;
          endcase
        end
        10: begin
          case (row)
            0: expected_y = 32'sd126;
            1: expected_y = -32'sd136;
            2: expected_y = -32'sd296;
            3: expected_y = -32'sd6;
            4: expected_y = 32'sd377;
            5: expected_y = -32'sd466;
            6: expected_y = -32'sd257;
            7: expected_y = -32'sd36;
            8: expected_y = 32'sd279;
            9: expected_y = -32'sd297;
            10: expected_y = 32'sd238;
            11: expected_y = 32'sd203;
            12: expected_y = 32'sd744;
            13: expected_y = -32'sd229;
            14: expected_y = -32'sd93;
            15: expected_y = -32'sd644;
            default: expected_y = '0;
          endcase
        end
        11: begin
          case (row)
            0: expected_y = -32'sd681;
            1: expected_y = 32'sd175;
            2: expected_y = -32'sd49;
            3: expected_y = -32'sd111;
            4: expected_y = 32'sd60;
            5: expected_y = 32'sd670;
            6: expected_y = 32'sd913;
            7: expected_y = 32'sd492;
            8: expected_y = 32'sd1017;
            9: expected_y = 32'sd38;
            10: expected_y = -32'sd192;
            11: expected_y = -32'sd33;
            12: expected_y = -32'sd685;
            13: expected_y = -32'sd352;
            14: expected_y = 32'sd36;
            15: expected_y = 32'sd395;
            default: expected_y = '0;
          endcase
        end
        12: begin
          case (row)
            0: expected_y = 32'sd462;
            1: expected_y = 32'sd717;
            2: expected_y = 32'sd463;
            3: expected_y = -32'sd344;
            4: expected_y = -32'sd414;
            5: expected_y = 32'sd1225;
            6: expected_y = 32'sd638;
            7: expected_y = 32'sd547;
            8: expected_y = -32'sd156;
            9: expected_y = 32'sd143;
            10: expected_y = -32'sd190;
            11: expected_y = -32'sd338;
            12: expected_y = -32'sd1010;
            13: expected_y = 32'sd1304;
            14: expected_y = -32'sd457;
            15: expected_y = 32'sd638;
            default: expected_y = '0;
          endcase
        end
        13: begin
          case (row)
            0: expected_y = 32'sd224;
            1: expected_y = 32'sd126;
            2: expected_y = 32'sd509;
            3: expected_y = -32'sd318;
            4: expected_y = 32'sd718;
            5: expected_y = -32'sd427;
            6: expected_y = 32'sd335;
            7: expected_y = -32'sd116;
            8: expected_y = -32'sd60;
            9: expected_y = 32'sd10;
            10: expected_y = 32'sd193;
            11: expected_y = -32'sd756;
            12: expected_y = 32'sd900;
            13: expected_y = 32'sd512;
            14: expected_y = -32'sd102;
            15: expected_y = -32'sd690;
            default: expected_y = '0;
          endcase
        end
        14: begin
          case (row)
            0: expected_y = 32'sd435;
            1: expected_y = -32'sd11;
            2: expected_y = 32'sd237;
            3: expected_y = -32'sd243;
            4: expected_y = 32'sd41;
            5: expected_y = 32'sd564;
            6: expected_y = -32'sd49;
            7: expected_y = -32'sd588;
            8: expected_y = -32'sd7;
            9: expected_y = 32'sd408;
            10: expected_y = 32'sd436;
            11: expected_y = -32'sd603;
            12: expected_y = 32'sd496;
            13: expected_y = 32'sd588;
            14: expected_y = -32'sd618;
            15: expected_y = -32'sd81;
            default: expected_y = '0;
          endcase
        end
        15: begin
          case (row)
            0: expected_y = -32'sd77;
            1: expected_y = 32'sd176;
            2: expected_y = -32'sd266;
            3: expected_y = 32'sd155;
            4: expected_y = 32'sd427;
            5: expected_y = 32'sd6;
            6: expected_y = 32'sd598;
            7: expected_y = -32'sd517;
            8: expected_y = 32'sd182;
            9: expected_y = 32'sd44;
            10: expected_y = 32'sd744;
            11: expected_y = 32'sd600;
            12: expected_y = 32'sd386;
            13: expected_y = -32'sd274;
            14: expected_y = -32'sd293;
            15: expected_y = 32'sd150;
            default: expected_y = '0;
          endcase
        end
        16: begin
          case (row)
            0: expected_y = 32'sd326;
            1: expected_y = -32'sd450;
            2: expected_y = 32'sd703;
            3: expected_y = -32'sd313;
            4: expected_y = 32'sd601;
            5: expected_y = -32'sd764;
            6: expected_y = -32'sd27;
            7: expected_y = 32'sd588;
            8: expected_y = -32'sd4;
            9: expected_y = -32'sd454;
            10: expected_y = -32'sd113;
            11: expected_y = 32'sd567;
            12: expected_y = -32'sd148;
            13: expected_y = 32'sd764;
            14: expected_y = -32'sd477;
            15: expected_y = -32'sd20;
            default: expected_y = '0;
          endcase
        end
        17: begin
          case (row)
            0: expected_y = 32'sd235;
            1: expected_y = -32'sd318;
            2: expected_y = -32'sd215;
            3: expected_y = 32'sd679;
            4: expected_y = -32'sd336;
            5: expected_y = -32'sd537;
            6: expected_y = -32'sd717;
            7: expected_y = 32'sd242;
            8: expected_y = 32'sd443;
            9: expected_y = -32'sd231;
            10: expected_y = -32'sd81;
            11: expected_y = 32'sd1270;
            12: expected_y = -32'sd307;
            13: expected_y = -32'sd160;
            14: expected_y = 32'sd536;
            15: expected_y = -32'sd738;
            default: expected_y = '0;
          endcase
        end
        18: begin
          case (row)
            0: expected_y = -32'sd51;
            1: expected_y = -32'sd95;
            2: expected_y = -32'sd295;
            3: expected_y = -32'sd261;
            4: expected_y = -32'sd461;
            5: expected_y = 32'sd141;
            6: expected_y = -32'sd239;
            7: expected_y = 32'sd314;
            8: expected_y = -32'sd180;
            9: expected_y = -32'sd160;
            10: expected_y = 32'sd665;
            11: expected_y = 32'sd260;
            12: expected_y = -32'sd501;
            13: expected_y = 32'sd8;
            14: expected_y = -32'sd549;
            15: expected_y = -32'sd470;
            default: expected_y = '0;
          endcase
        end
        19: begin
          case (row)
            0: expected_y = -32'sd86;
            1: expected_y = 32'sd220;
            2: expected_y = -32'sd456;
            3: expected_y = 32'sd172;
            4: expected_y = -32'sd427;
            5: expected_y = -32'sd82;
            6: expected_y = 32'sd66;
            7: expected_y = -32'sd387;
            8: expected_y = 32'sd562;
            9: expected_y = -32'sd117;
            10: expected_y = -32'sd282;
            11: expected_y = 32'sd209;
            12: expected_y = -32'sd353;
            13: expected_y = 32'sd491;
            14: expected_y = 32'sd129;
            15: expected_y = -32'sd54;
            default: expected_y = '0;
          endcase
        end
        20: begin
          case (row)
            0: expected_y = -32'sd21;
            1: expected_y = -32'sd416;
            2: expected_y = -32'sd121;
            3: expected_y = 32'sd0;
            4: expected_y = 32'sd134;
            5: expected_y = -32'sd173;
            6: expected_y = 32'sd163;
            7: expected_y = -32'sd567;
            8: expected_y = -32'sd59;
            9: expected_y = 32'sd329;
            10: expected_y = -32'sd729;
            11: expected_y = 32'sd568;
            12: expected_y = 32'sd230;
            13: expected_y = -32'sd163;
            14: expected_y = 32'sd282;
            15: expected_y = 32'sd16;
            default: expected_y = '0;
          endcase
        end
        21: begin
          case (row)
            0: expected_y = 32'sd350;
            1: expected_y = 32'sd141;
            2: expected_y = -32'sd302;
            3: expected_y = -32'sd210;
            4: expected_y = -32'sd101;
            5: expected_y = -32'sd59;
            6: expected_y = -32'sd239;
            7: expected_y = -32'sd11;
            8: expected_y = 32'sd88;
            9: expected_y = -32'sd36;
            10: expected_y = 32'sd332;
            11: expected_y = 32'sd42;
            12: expected_y = -32'sd267;
            13: expected_y = 32'sd44;
            14: expected_y = -32'sd78;
            15: expected_y = -32'sd289;
            default: expected_y = '0;
          endcase
        end
        22: begin
          case (row)
            0: expected_y = 32'sd43;
            1: expected_y = 32'sd356;
            2: expected_y = -32'sd136;
            3: expected_y = -32'sd241;
            4: expected_y = -32'sd26;
            5: expected_y = 32'sd690;
            6: expected_y = -32'sd367;
            7: expected_y = -32'sd81;
            8: expected_y = -32'sd444;
            9: expected_y = -32'sd398;
            10: expected_y = 32'sd146;
            11: expected_y = -32'sd446;
            12: expected_y = -32'sd547;
            13: expected_y = 32'sd189;
            14: expected_y = 32'sd630;
            15: expected_y = 32'sd474;
            default: expected_y = '0;
          endcase
        end
        23: begin
          case (row)
            0: expected_y = -32'sd300;
            1: expected_y = 32'sd31;
            2: expected_y = -32'sd132;
            3: expected_y = 32'sd0;
            4: expected_y = -32'sd144;
            5: expected_y = 32'sd14;
            6: expected_y = 32'sd277;
            7: expected_y = -32'sd674;
            8: expected_y = 32'sd649;
            9: expected_y = 32'sd649;
            10: expected_y = 32'sd341;
            11: expected_y = -32'sd443;
            12: expected_y = -32'sd461;
            13: expected_y = 32'sd509;
            14: expected_y = -32'sd55;
            15: expected_y = 32'sd91;
            default: expected_y = '0;
          endcase
        end
        24: begin
          case (row)
            0: expected_y = 32'sd277;
            1: expected_y = -32'sd532;
            2: expected_y = -32'sd418;
            3: expected_y = -32'sd481;
            4: expected_y = 32'sd396;
            5: expected_y = 32'sd205;
            6: expected_y = -32'sd362;
            7: expected_y = -32'sd47;
            8: expected_y = -32'sd178;
            9: expected_y = 32'sd807;
            10: expected_y = -32'sd737;
            11: expected_y = 32'sd713;
            12: expected_y = 32'sd252;
            13: expected_y = -32'sd848;
            14: expected_y = -32'sd20;
            15: expected_y = -32'sd518;
            default: expected_y = '0;
          endcase
        end
        25: begin
          case (row)
            0: expected_y = 32'sd1012;
            1: expected_y = -32'sd326;
            2: expected_y = -32'sd322;
            3: expected_y = 32'sd518;
            4: expected_y = -32'sd94;
            5: expected_y = 32'sd66;
            6: expected_y = -32'sd550;
            7: expected_y = -32'sd142;
            8: expected_y = 32'sd556;
            9: expected_y = -32'sd213;
            10: expected_y = -32'sd7;
            11: expected_y = 32'sd411;
            12: expected_y = 32'sd286;
            13: expected_y = 32'sd474;
            14: expected_y = 32'sd391;
            15: expected_y = 32'sd435;
            default: expected_y = '0;
          endcase
        end
        26: begin
          case (row)
            0: expected_y = -32'sd613;
            1: expected_y = 32'sd341;
            2: expected_y = -32'sd702;
            3: expected_y = 32'sd151;
            4: expected_y = -32'sd138;
            5: expected_y = 32'sd36;
            6: expected_y = -32'sd606;
            7: expected_y = -32'sd94;
            8: expected_y = 32'sd319;
            9: expected_y = 32'sd900;
            10: expected_y = 32'sd887;
            11: expected_y = -32'sd112;
            12: expected_y = 32'sd361;
            13: expected_y = -32'sd238;
            14: expected_y = 32'sd248;
            15: expected_y = -32'sd363;
            default: expected_y = '0;
          endcase
        end
        27: begin
          case (row)
            0: expected_y = -32'sd709;
            1: expected_y = 32'sd171;
            2: expected_y = -32'sd567;
            3: expected_y = 32'sd356;
            4: expected_y = 32'sd335;
            5: expected_y = -32'sd1344;
            6: expected_y = -32'sd576;
            7: expected_y = -32'sd725;
            8: expected_y = 32'sd576;
            9: expected_y = 32'sd54;
            10: expected_y = 32'sd303;
            11: expected_y = 32'sd539;
            12: expected_y = 32'sd73;
            13: expected_y = -32'sd481;
            14: expected_y = -32'sd248;
            15: expected_y = -32'sd930;
            default: expected_y = '0;
          endcase
        end
        28: begin
          case (row)
            0: expected_y = -32'sd557;
            1: expected_y = 32'sd254;
            2: expected_y = 32'sd497;
            3: expected_y = -32'sd418;
            4: expected_y = 32'sd649;
            5: expected_y = 32'sd627;
            6: expected_y = -32'sd39;
            7: expected_y = 32'sd334;
            8: expected_y = -32'sd402;
            9: expected_y = -32'sd169;
            10: expected_y = -32'sd765;
            11: expected_y = 32'sd260;
            12: expected_y = -32'sd772;
            13: expected_y = -32'sd220;
            14: expected_y = 32'sd449;
            15: expected_y = 32'sd446;
            default: expected_y = '0;
          endcase
        end
        29: begin
          case (row)
            0: expected_y = 32'sd92;
            1: expected_y = 32'sd327;
            2: expected_y = 32'sd50;
            3: expected_y = -32'sd201;
            4: expected_y = -32'sd575;
            5: expected_y = 32'sd477;
            6: expected_y = -32'sd288;
            7: expected_y = 32'sd826;
            8: expected_y = -32'sd19;
            9: expected_y = 32'sd382;
            10: expected_y = 32'sd212;
            11: expected_y = 32'sd757;
            12: expected_y = -32'sd344;
            13: expected_y = 32'sd468;
            14: expected_y = -32'sd193;
            15: expected_y = 32'sd146;
            default: expected_y = '0;
          endcase
        end
        30: begin
          case (row)
            0: expected_y = 32'sd807;
            1: expected_y = -32'sd890;
            2: expected_y = -32'sd28;
            3: expected_y = 32'sd32;
            4: expected_y = -32'sd2;
            5: expected_y = -32'sd258;
            6: expected_y = 32'sd40;
            7: expected_y = 32'sd285;
            8: expected_y = 32'sd429;
            9: expected_y = -32'sd328;
            10: expected_y = 32'sd208;
            11: expected_y = 32'sd1304;
            12: expected_y = 32'sd21;
            13: expected_y = -32'sd504;
            14: expected_y = 32'sd1568;
            15: expected_y = 32'sd4;
            default: expected_y = '0;
          endcase
        end
        31: begin
          case (row)
            0: expected_y = 32'sd222;
            1: expected_y = -32'sd265;
            2: expected_y = -32'sd29;
            3: expected_y = -32'sd222;
            4: expected_y = -32'sd425;
            5: expected_y = -32'sd344;
            6: expected_y = -32'sd13;
            7: expected_y = -32'sd999;
            8: expected_y = 32'sd57;
            9: expected_y = -32'sd372;
            10: expected_y = -32'sd874;
            11: expected_y = 32'sd940;
            12: expected_y = 32'sd121;
            13: expected_y = -32'sd207;
            14: expected_y = 32'sd470;
            15: expected_y = 32'sd173;
            default: expected_y = '0;
          endcase
        end
        32: begin
          case (row)
            0: expected_y = 32'sd526;
            1: expected_y = 32'sd367;
            2: expected_y = 32'sd184;
            3: expected_y = 32'sd56;
            4: expected_y = 32'sd647;
            5: expected_y = -32'sd99;
            6: expected_y = -32'sd520;
            7: expected_y = 32'sd298;
            8: expected_y = -32'sd48;
            9: expected_y = -32'sd190;
            10: expected_y = -32'sd393;
            11: expected_y = 32'sd344;
            12: expected_y = 32'sd1129;
            13: expected_y = -32'sd128;
            14: expected_y = 32'sd251;
            15: expected_y = 32'sd239;
            default: expected_y = '0;
          endcase
        end
        33: begin
          case (row)
            0: expected_y = -32'sd439;
            1: expected_y = 32'sd631;
            2: expected_y = 32'sd257;
            3: expected_y = 32'sd590;
            4: expected_y = -32'sd19;
            5: expected_y = -32'sd494;
            6: expected_y = 32'sd418;
            7: expected_y = 32'sd850;
            8: expected_y = 32'sd115;
            9: expected_y = -32'sd256;
            10: expected_y = 32'sd633;
            11: expected_y = -32'sd369;
            12: expected_y = 32'sd104;
            13: expected_y = -32'sd75;
            14: expected_y = -32'sd860;
            15: expected_y = 32'sd259;
            default: expected_y = '0;
          endcase
        end
        34: begin
          case (row)
            0: expected_y = -32'sd311;
            1: expected_y = 32'sd329;
            2: expected_y = -32'sd872;
            3: expected_y = 32'sd182;
            4: expected_y = -32'sd824;
            5: expected_y = -32'sd401;
            6: expected_y = -32'sd5;
            7: expected_y = 32'sd279;
            8: expected_y = -32'sd106;
            9: expected_y = -32'sd308;
            10: expected_y = 32'sd1107;
            11: expected_y = 32'sd35;
            12: expected_y = -32'sd158;
            13: expected_y = 32'sd427;
            14: expected_y = 32'sd128;
            15: expected_y = -32'sd727;
            default: expected_y = '0;
          endcase
        end
        35: begin
          case (row)
            0: expected_y = -32'sd344;
            1: expected_y = 32'sd101;
            2: expected_y = -32'sd82;
            3: expected_y = 32'sd166;
            4: expected_y = 32'sd324;
            5: expected_y = 32'sd272;
            6: expected_y = 32'sd348;
            7: expected_y = -32'sd25;
            8: expected_y = 32'sd476;
            9: expected_y = -32'sd106;
            10: expected_y = -32'sd403;
            11: expected_y = 32'sd319;
            12: expected_y = -32'sd1051;
            13: expected_y = -32'sd590;
            14: expected_y = 32'sd505;
            15: expected_y = -32'sd547;
            default: expected_y = '0;
          endcase
        end
        36: begin
          case (row)
            0: expected_y = 32'sd631;
            1: expected_y = -32'sd286;
            2: expected_y = 32'sd829;
            3: expected_y = 32'sd64;
            4: expected_y = -32'sd786;
            5: expected_y = 32'sd644;
            6: expected_y = -32'sd93;
            7: expected_y = -32'sd120;
            8: expected_y = -32'sd710;
            9: expected_y = 32'sd80;
            10: expected_y = -32'sd143;
            11: expected_y = -32'sd195;
            12: expected_y = -32'sd235;
            13: expected_y = 32'sd683;
            14: expected_y = 32'sd333;
            15: expected_y = 32'sd466;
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
    set_x(3, 38);
    set_x(4, 0);
    set_x(5, 0);
    set_x(6, 0);
    set_x(7, 0);
    set_x(8, 0);
    set_x(9, -26);
    set_x(10, 0);
    set_x(11, 0);
    set_x(12, 76);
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
    set_x(59, -87);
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
    set_x(1, -69);
    set_x(2, -21);
    set_x(3, -97);
    set_x(4, -95);
    set_x(5, 61);
    set_x(6, 122);
    set_x(7, 55);
    set_x(8, -64);
    set_x(9, -3);
    set_x(10, 95);
    set_x(11, -109);
    set_x(12, -52);
    set_x(13, 94);
    set_x(14, 101);
    set_x(15, -70);
    set_x(16, 56);
    set_x(17, -98);
    set_x(18, 97);
    set_x(19, -25);
    set_x(20, 24);
    set_x(21, -109);
    set_x(22, 110);
    set_x(23, -100);
    set_x(24, 98);
    set_x(25, 9);
    set_x(26, 87);
    set_x(27, -18);
    set_x(28, 20);
    set_x(29, 55);
    set_x(30, -24);
    set_x(31, -44);
    set_x(32, 10);
    set_x(33, 43);
    set_x(34, -112);
    set_x(35, 86);
    set_x(36, 27);
    set_x(37, 46);
    set_x(38, 41);
    set_x(39, -33);
    set_x(40, -9);
    set_x(41, 100);
    set_x(42, 83);
    set_x(43, -106);
    set_x(44, 42);
    set_x(45, -30);
    set_x(46, 25);
    set_x(47, 78);
    set_x(48, 54);
    set_x(49, 102);
    set_x(50, -55);
    set_x(51, 25);
    set_x(52, -4);
    set_x(53, -52);
    set_x(54, 64);
    set_x(55, 92);
    set_x(56, -18);
    set_x(57, 118);
    set_x(58, 88);
    set_x(59, -95);
    set_x(60, -108);
    set_x(61, 90);
    set_x(62, -65);
    set_x(63, -45);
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
    set_x(0, -6);
    set_x(1, 10);
    set_x(2, 4);
    set_x(3, -89);
    set_x(4, -10);
    set_x(5, 22);
    set_x(6, -23);
    set_x(7, -22);
    set_x(8, -93);
    set_x(9, 33);
    set_x(10, 38);
    set_x(11, 120);
    set_x(12, -42);
    set_x(13, -47);
    set_x(14, 41);
    set_x(15, 14);
    set_x(16, -87);
    set_x(17, -83);
    set_x(18, -81);
    set_x(19, 33);
    set_x(20, -60);
    set_x(21, 32);
    set_x(22, -23);
    set_x(23, 85);
    set_x(24, -34);
    set_x(25, 91);
    set_x(26, -10);
    set_x(27, -17);
    set_x(28, -39);
    set_x(29, -113);
    set_x(30, 96);
    set_x(31, -48);
    set_x(32, 117);
    set_x(33, 101);
    set_x(34, -99);
    set_x(35, 66);
    set_x(36, -50);
    set_x(37, 114);
    set_x(38, -25);
    set_x(39, 65);
    set_x(40, -78);
    set_x(41, 95);
    set_x(42, 57);
    set_x(43, -54);
    set_x(44, -25);
    set_x(45, -125);
    set_x(46, 103);
    set_x(47, 92);
    set_x(48, -26);
    set_x(49, -51);
    set_x(50, 125);
    set_x(51, -79);
    set_x(52, 103);
    set_x(53, -87);
    set_x(54, 73);
    set_x(55, -75);
    set_x(56, -4);
    set_x(57, -109);
    set_x(58, -114);
    set_x(59, 53);
    set_x(60, -81);
    set_x(61, 7);
    set_x(62, -66);
    set_x(63, -29);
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
    set_x(0, -60);
    set_x(1, -79);
    set_x(2, 52);
    set_x(3, 119);
    set_x(4, 52);
    set_x(5, 0);
    set_x(6, 57);
    set_x(7, 11);
    set_x(8, 122);
    set_x(9, 94);
    set_x(10, 57);
    set_x(11, 81);
    set_x(12, -114);
    set_x(13, -73);
    set_x(14, 47);
    set_x(15, 38);
    set_x(16, -119);
    set_x(17, 46);
    set_x(18, 4);
    set_x(19, -11);
    set_x(20, -15);
    set_x(21, 35);
    set_x(22, -84);
    set_x(23, 78);
    set_x(24, 34);
    set_x(25, 43);
    set_x(26, 59);
    set_x(27, 48);
    set_x(28, -7);
    set_x(29, 99);
    set_x(30, -124);
    set_x(31, 12);
    set_x(32, 75);
    set_x(33, -127);
    set_x(34, 43);
    set_x(35, -12);
    set_x(36, -7);
    set_x(37, 98);
    set_x(38, -102);
    set_x(39, 56);
    set_x(40, -23);
    set_x(41, -123);
    set_x(42, 16);
    set_x(43, 42);
    set_x(44, -103);
    set_x(45, 118);
    set_x(46, 8);
    set_x(47, -51);
    set_x(48, -110);
    set_x(49, 67);
    set_x(50, -6);
    set_x(51, -97);
    set_x(52, 8);
    set_x(53, 114);
    set_x(54, -116);
    set_x(55, 29);
    set_x(56, -20);
    set_x(57, -114);
    set_x(58, -67);
    set_x(59, 76);
    set_x(60, 46);
    set_x(61, -71);
    set_x(62, -29);
    set_x(63, 116);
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
    set_x(1, -44);
    set_x(2, 85);
    set_x(3, 114);
    set_x(4, -58);
    set_x(5, -107);
    set_x(6, -115);
    set_x(7, -100);
    set_x(8, -23);
    set_x(9, 2);
    set_x(10, 38);
    set_x(11, 50);
    set_x(12, 114);
    set_x(13, -49);
    set_x(14, -92);
    set_x(15, -48);
    set_x(16, 19);
    set_x(17, 123);
    set_x(18, 38);
    set_x(19, -43);
    set_x(20, 22);
    set_x(21, -92);
    set_x(22, -124);
    set_x(23, 45);
    set_x(24, 64);
    set_x(25, -40);
    set_x(26, 44);
    set_x(27, -99);
    set_x(28, 75);
    set_x(29, 79);
    set_x(30, 113);
    set_x(31, 91);
    set_x(32, -115);
    set_x(33, 75);
    set_x(34, 107);
    set_x(35, 61);
    set_x(36, 21);
    set_x(37, 84);
    set_x(38, 13);
    set_x(39, 118);
    set_x(40, 116);
    set_x(41, 23);
    set_x(42, 58);
    set_x(43, 6);
    set_x(44, -16);
    set_x(45, 96);
    set_x(46, 20);
    set_x(47, 6);
    set_x(48, -107);
    set_x(49, -120);
    set_x(50, -56);
    set_x(51, -123);
    set_x(52, 21);
    set_x(53, -94);
    set_x(54, -14);
    set_x(55, -82);
    set_x(56, 111);
    set_x(57, -56);
    set_x(58, 35);
    set_x(59, -81);
    set_x(60, 113);
    set_x(61, 47);
    set_x(62, -72);
    set_x(63, 126);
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
    set_x(0, 21);
    set_x(1, -50);
    set_x(2, 89);
    set_x(3, -103);
    set_x(4, -32);
    set_x(5, 111);
    set_x(6, 117);
    set_x(7, 60);
    set_x(8, 81);
    set_x(9, -31);
    set_x(10, 26);
    set_x(11, -45);
    set_x(12, 93);
    set_x(13, 92);
    set_x(14, 59);
    set_x(15, 87);
    set_x(16, 72);
    set_x(17, -90);
    set_x(18, -69);
    set_x(19, -85);
    set_x(20, 99);
    set_x(21, -105);
    set_x(22, -94);
    set_x(23, 16);
    set_x(24, -50);
    set_x(25, -9);
    set_x(26, 6);
    set_x(27, -79);
    set_x(28, 62);
    set_x(29, -18);
    set_x(30, -90);
    set_x(31, 50);
    set_x(32, 124);
    set_x(33, -61);
    set_x(34, 65);
    set_x(35, -56);
    set_x(36, 111);
    set_x(37, 0);
    set_x(38, -88);
    set_x(39, -20);
    set_x(40, -92);
    set_x(41, 88);
    set_x(42, -65);
    set_x(43, -16);
    set_x(44, 9);
    set_x(45, -62);
    set_x(46, -107);
    set_x(47, -39);
    set_x(48, -88);
    set_x(49, 11);
    set_x(50, 35);
    set_x(51, -59);
    set_x(52, -91);
    set_x(53, -117);
    set_x(54, 79);
    set_x(55, -62);
    set_x(56, 2);
    set_x(57, -80);
    set_x(58, -125);
    set_x(59, -49);
    set_x(60, 83);
    set_x(61, -37);
    set_x(62, 61);
    set_x(63, -94);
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
    set_x(0, -12);
    set_x(1, 36);
    set_x(2, -62);
    set_x(3, 114);
    set_x(4, 1);
    set_x(5, 98);
    set_x(6, 30);
    set_x(7, 117);
    set_x(8, -95);
    set_x(9, -38);
    set_x(10, -9);
    set_x(11, 50);
    set_x(12, -63);
    set_x(13, 63);
    set_x(14, 49);
    set_x(15, -16);
    set_x(16, 0);
    set_x(17, 2);
    set_x(18, -95);
    set_x(19, 20);
    set_x(20, -86);
    set_x(21, 92);
    set_x(22, 76);
    set_x(23, -126);
    set_x(24, 11);
    set_x(25, -78);
    set_x(26, -100);
    set_x(27, 65);
    set_x(28, -50);
    set_x(29, 21);
    set_x(30, -79);
    set_x(31, -23);
    set_x(32, 106);
    set_x(33, -102);
    set_x(34, 28);
    set_x(35, 76);
    set_x(36, -21);
    set_x(37, 3);
    set_x(38, 50);
    set_x(39, 30);
    set_x(40, 32);
    set_x(41, 53);
    set_x(42, -94);
    set_x(43, -122);
    set_x(44, -37);
    set_x(45, -18);
    set_x(46, 28);
    set_x(47, 8);
    set_x(48, 113);
    set_x(49, 26);
    set_x(50, 113);
    set_x(51, -9);
    set_x(52, -41);
    set_x(53, 31);
    set_x(54, -53);
    set_x(55, -124);
    set_x(56, 40);
    set_x(57, -6);
    set_x(58, -18);
    set_x(59, -99);
    set_x(60, -42);
    set_x(61, -8);
    set_x(62, 60);
    set_x(63, -26);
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
    set_x(0, 96);
    set_x(1, -119);
    set_x(2, 108);
    set_x(3, -57);
    set_x(4, 27);
    set_x(5, -9);
    set_x(6, 9);
    set_x(7, -18);
    set_x(8, 75);
    set_x(9, 82);
    set_x(10, -20);
    set_x(11, -76);
    set_x(12, 15);
    set_x(13, -20);
    set_x(14, -11);
    set_x(15, -74);
    set_x(16, 100);
    set_x(17, 92);
    set_x(18, 93);
    set_x(19, 86);
    set_x(20, 38);
    set_x(21, 120);
    set_x(22, 120);
    set_x(23, -68);
    set_x(24, 109);
    set_x(25, 74);
    set_x(26, 33);
    set_x(27, 97);
    set_x(28, -118);
    set_x(29, -40);
    set_x(30, 25);
    set_x(31, 84);
    set_x(32, 116);
    set_x(33, -3);
    set_x(34, -106);
    set_x(35, -40);
    set_x(36, 75);
    set_x(37, -124);
    set_x(38, -77);
    set_x(39, 94);
    set_x(40, -96);
    set_x(41, 97);
    set_x(42, -20);
    set_x(43, -64);
    set_x(44, -46);
    set_x(45, -26);
    set_x(46, 43);
    set_x(47, 26);
    set_x(48, 111);
    set_x(49, 66);
    set_x(50, 5);
    set_x(51, -121);
    set_x(52, 99);
    set_x(53, 41);
    set_x(54, -45);
    set_x(55, 18);
    set_x(56, -32);
    set_x(57, -24);
    set_x(58, 113);
    set_x(59, -112);
    set_x(60, -94);
    set_x(61, 112);
    set_x(62, -2);
    set_x(63, 36);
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
    set_x(0, 65);
    set_x(1, -119);
    set_x(2, 88);
    set_x(3, -19);
    set_x(4, -33);
    set_x(5, -26);
    set_x(6, -94);
    set_x(7, -24);
    set_x(8, 127);
    set_x(9, 43);
    set_x(10, 53);
    set_x(11, 116);
    set_x(12, 21);
    set_x(13, -128);
    set_x(14, 98);
    set_x(15, 68);
    set_x(16, 35);
    set_x(17, 112);
    set_x(18, 57);
    set_x(19, -69);
    set_x(20, -55);
    set_x(21, 60);
    set_x(22, -42);
    set_x(23, -33);
    set_x(24, 39);
    set_x(25, 46);
    set_x(26, 52);
    set_x(27, -124);
    set_x(28, 101);
    set_x(29, 45);
    set_x(30, -127);
    set_x(31, 96);
    set_x(32, -126);
    set_x(33, -33);
    set_x(34, -14);
    set_x(35, 33);
    set_x(36, -46);
    set_x(37, 9);
    set_x(38, 113);
    set_x(39, -6);
    set_x(40, -22);
    set_x(41, 48);
    set_x(42, -31);
    set_x(43, 43);
    set_x(44, -67);
    set_x(45, 12);
    set_x(46, 30);
    set_x(47, -76);
    set_x(48, -77);
    set_x(49, 124);
    set_x(50, -109);
    set_x(51, 33);
    set_x(52, -73);
    set_x(53, 31);
    set_x(54, -3);
    set_x(55, 119);
    set_x(56, -72);
    set_x(57, -10);
    set_x(58, -48);
    set_x(59, -128);
    set_x(60, -75);
    set_x(61, 7);
    set_x(62, 95);
    set_x(63, -7);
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
    set_x(0, -19);
    set_x(1, -111);
    set_x(2, -74);
    set_x(3, 101);
    set_x(4, 119);
    set_x(5, 24);
    set_x(6, 82);
    set_x(7, 0);
    set_x(8, 7);
    set_x(9, 16);
    set_x(10, -39);
    set_x(11, -53);
    set_x(12, -114);
    set_x(13, -100);
    set_x(14, -60);
    set_x(15, -84);
    set_x(16, -72);
    set_x(17, 15);
    set_x(18, 70);
    set_x(19, 59);
    set_x(20, -113);
    set_x(21, 37);
    set_x(22, -71);
    set_x(23, 77);
    set_x(24, 73);
    set_x(25, -72);
    set_x(26, 47);
    set_x(27, -88);
    set_x(28, -61);
    set_x(29, 103);
    set_x(30, 71);
    set_x(31, 71);
    set_x(32, 100);
    set_x(33, -76);
    set_x(34, -24);
    set_x(35, -31);
    set_x(36, 127);
    set_x(37, -127);
    set_x(38, -7);
    set_x(39, 88);
    set_x(40, -24);
    set_x(41, 126);
    set_x(42, -15);
    set_x(43, 48);
    set_x(44, -26);
    set_x(45, 97);
    set_x(46, 100);
    set_x(47, -36);
    set_x(48, -44);
    set_x(49, -3);
    set_x(50, 96);
    set_x(51, 40);
    set_x(52, -85);
    set_x(53, -47);
    set_x(54, -112);
    set_x(55, -46);
    set_x(56, -29);
    set_x(57, 102);
    set_x(58, -103);
    set_x(59, -99);
    set_x(60, -37);
    set_x(61, -2);
    set_x(62, 82);
    set_x(63, -126);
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
    set_x(0, 85);
    set_x(1, 2);
    set_x(2, -78);
    set_x(3, -128);
    set_x(4, 100);
    set_x(5, -2);
    set_x(6, -33);
    set_x(7, 111);
    set_x(8, 92);
    set_x(9, -105);
    set_x(10, -92);
    set_x(11, 121);
    set_x(12, 86);
    set_x(13, 11);
    set_x(14, -80);
    set_x(15, -80);
    set_x(16, -122);
    set_x(17, 119);
    set_x(18, -119);
    set_x(19, 94);
    set_x(20, -54);
    set_x(21, 94);
    set_x(22, 10);
    set_x(23, 115);
    set_x(24, -105);
    set_x(25, 87);
    set_x(26, 65);
    set_x(27, 76);
    set_x(28, -65);
    set_x(29, 76);
    set_x(30, -3);
    set_x(31, 6);
    set_x(32, -14);
    set_x(33, -45);
    set_x(34, -114);
    set_x(35, 36);
    set_x(36, -75);
    set_x(37, -3);
    set_x(38, 57);
    set_x(39, 108);
    set_x(40, 31);
    set_x(41, -101);
    set_x(42, -120);
    set_x(43, 55);
    set_x(44, 8);
    set_x(45, -82);
    set_x(46, 119);
    set_x(47, -108);
    set_x(48, 32);
    set_x(49, 32);
    set_x(50, -67);
    set_x(51, 43);
    set_x(52, -64);
    set_x(53, 27);
    set_x(54, 85);
    set_x(55, -98);
    set_x(56, -103);
    set_x(57, 45);
    set_x(58, 125);
    set_x(59, 92);
    set_x(60, -81);
    set_x(61, -126);
    set_x(62, 127);
    set_x(63, -23);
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
    set_x(0, -16);
    set_x(1, 41);
    set_x(2, -89);
    set_x(3, -106);
    set_x(4, 127);
    set_x(5, 80);
    set_x(6, -119);
    set_x(7, -123);
    set_x(8, 113);
    set_x(9, 23);
    set_x(10, -31);
    set_x(11, -25);
    set_x(12, -108);
    set_x(13, 51);
    set_x(14, 63);
    set_x(15, 85);
    set_x(16, -81);
    set_x(17, -67);
    set_x(18, 61);
    set_x(19, -84);
    set_x(20, -30);
    set_x(21, 12);
    set_x(22, 95);
    set_x(23, -41);
    set_x(24, 7);
    set_x(25, -41);
    set_x(26, -11);
    set_x(27, 80);
    set_x(28, -52);
    set_x(29, -122);
    set_x(30, 38);
    set_x(31, 46);
    set_x(32, 100);
    set_x(33, 30);
    set_x(34, 52);
    set_x(35, -118);
    set_x(36, 39);
    set_x(37, -104);
    set_x(38, -124);
    set_x(39, 124);
    set_x(40, -99);
    set_x(41, -107);
    set_x(42, 97);
    set_x(43, 68);
    set_x(44, -46);
    set_x(45, -84);
    set_x(46, -7);
    set_x(47, -66);
    set_x(48, 40);
    set_x(49, 72);
    set_x(50, -66);
    set_x(51, -16);
    set_x(52, 89);
    set_x(53, 30);
    set_x(54, 5);
    set_x(55, 31);
    set_x(56, -122);
    set_x(57, -53);
    set_x(58, 111);
    set_x(59, 91);
    set_x(60, -67);
    set_x(61, -90);
    set_x(62, -44);
    set_x(63, -3);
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
    set_x(0, -56);
    set_x(1, -57);
    set_x(2, 74);
    set_x(3, -121);
    set_x(4, -123);
    set_x(5, -45);
    set_x(6, -84);
    set_x(7, -15);
    set_x(8, 6);
    set_x(9, 26);
    set_x(10, 127);
    set_x(11, -79);
    set_x(12, -3);
    set_x(13, 70);
    set_x(14, -32);
    set_x(15, 23);
    set_x(16, -106);
    set_x(17, 19);
    set_x(18, 12);
    set_x(19, 64);
    set_x(20, -87);
    set_x(21, -65);
    set_x(22, 31);
    set_x(23, 99);
    set_x(24, 26);
    set_x(25, 107);
    set_x(26, -59);
    set_x(27, 36);
    set_x(28, -57);
    set_x(29, -7);
    set_x(30, 23);
    set_x(31, 7);
    set_x(32, 88);
    set_x(33, -45);
    set_x(34, 81);
    set_x(35, 1);
    set_x(36, 39);
    set_x(37, -56);
    set_x(38, -54);
    set_x(39, 9);
    set_x(40, 109);
    set_x(41, -47);
    set_x(42, 122);
    set_x(43, 87);
    set_x(44, 59);
    set_x(45, -59);
    set_x(46, 107);
    set_x(47, -64);
    set_x(48, -94);
    set_x(49, -10);
    set_x(50, 124);
    set_x(51, 63);
    set_x(52, -79);
    set_x(53, 110);
    set_x(54, -66);
    set_x(55, 33);
    set_x(56, -87);
    set_x(57, -83);
    set_x(58, 75);
    set_x(59, 24);
    set_x(60, 118);
    set_x(61, 112);
    set_x(62, 21);
    set_x(63, -15);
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
    set_x(0, -118);
    set_x(1, 42);
    set_x(2, 56);
    set_x(3, -88);
    set_x(4, 101);
    set_x(5, 68);
    set_x(6, -27);
    set_x(7, 77);
    set_x(8, -57);
    set_x(9, 102);
    set_x(10, 2);
    set_x(11, -104);
    set_x(12, 33);
    set_x(13, 21);
    set_x(14, 71);
    set_x(15, -16);
    set_x(16, 60);
    set_x(17, -56);
    set_x(18, -23);
    set_x(19, 17);
    set_x(20, 45);
    set_x(21, -123);
    set_x(22, 89);
    set_x(23, 22);
    set_x(24, -97);
    set_x(25, 83);
    set_x(26, -127);
    set_x(27, 19);
    set_x(28, -24);
    set_x(29, -75);
    set_x(30, -54);
    set_x(31, -13);
    set_x(32, -18);
    set_x(33, 24);
    set_x(34, -79);
    set_x(35, 20);
    set_x(36, -15);
    set_x(37, 76);
    set_x(38, -99);
    set_x(39, -43);
    set_x(40, 59);
    set_x(41, -71);
    set_x(42, 20);
    set_x(43, -54);
    set_x(44, -54);
    set_x(45, 82);
    set_x(46, 56);
    set_x(47, -15);
    set_x(48, -106);
    set_x(49, -17);
    set_x(50, 14);
    set_x(51, 13);
    set_x(52, -20);
    set_x(53, 69);
    set_x(54, 103);
    set_x(55, -106);
    set_x(56, 2);
    set_x(57, -124);
    set_x(58, -74);
    set_x(59, -106);
    set_x(60, 67);
    set_x(61, 120);
    set_x(62, -85);
    set_x(63, -99);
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
    set_x(0, -126);
    set_x(1, -41);
    set_x(2, 5);
    set_x(3, -59);
    set_x(4, -27);
    set_x(5, 50);
    set_x(6, 4);
    set_x(7, 77);
    set_x(8, -2);
    set_x(9, -77);
    set_x(10, 17);
    set_x(11, 111);
    set_x(12, -4);
    set_x(13, 82);
    set_x(14, -35);
    set_x(15, 53);
    set_x(16, 57);
    set_x(17, -51);
    set_x(18, -97);
    set_x(19, -29);
    set_x(20, 90);
    set_x(21, -72);
    set_x(22, 114);
    set_x(23, -7);
    set_x(24, -23);
    set_x(25, 89);
    set_x(26, -72);
    set_x(27, -1);
    set_x(28, -74);
    set_x(29, 70);
    set_x(30, -12);
    set_x(31, 59);
    set_x(32, 93);
    set_x(33, 65);
    set_x(34, -42);
    set_x(35, 34);
    set_x(36, 39);
    set_x(37, -2);
    set_x(38, 69);
    set_x(39, -118);
    set_x(40, -39);
    set_x(41, -2);
    set_x(42, -4);
    set_x(43, -110);
    set_x(44, 34);
    set_x(45, 108);
    set_x(46, 62);
    set_x(47, -25);
    set_x(48, -55);
    set_x(49, -70);
    set_x(50, 110);
    set_x(51, -61);
    set_x(52, 101);
    set_x(53, 27);
    set_x(54, -116);
    set_x(55, -39);
    set_x(56, -62);
    set_x(57, -90);
    set_x(58, 113);
    set_x(59, -20);
    set_x(60, -63);
    set_x(61, 112);
    set_x(62, 16);
    set_x(63, -84);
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
    set_x(0, 96);
    set_x(1, -18);
    set_x(2, -12);
    set_x(3, 60);
    set_x(4, 52);
    set_x(5, 117);
    set_x(6, -28);
    set_x(7, -48);
    set_x(8, -55);
    set_x(9, 39);
    set_x(10, -107);
    set_x(11, -66);
    set_x(12, 102);
    set_x(13, -87);
    set_x(14, -5);
    set_x(15, -83);
    set_x(16, -45);
    set_x(17, -50);
    set_x(18, 23);
    set_x(19, -87);
    set_x(20, -28);
    set_x(21, -80);
    set_x(22, -78);
    set_x(23, -113);
    set_x(24, 37);
    set_x(25, 38);
    set_x(26, 29);
    set_x(27, 38);
    set_x(28, 50);
    set_x(29, -32);
    set_x(30, -95);
    set_x(31, 37);
    set_x(32, -68);
    set_x(33, 43);
    set_x(34, 4);
    set_x(35, 93);
    set_x(36, -29);
    set_x(37, 22);
    set_x(38, 85);
    set_x(39, 84);
    set_x(40, 99);
    set_x(41, 106);
    set_x(42, -125);
    set_x(43, 30);
    set_x(44, -86);
    set_x(45, 41);
    set_x(46, -87);
    set_x(47, 107);
    set_x(48, -77);
    set_x(49, 84);
    set_x(50, 22);
    set_x(51, 102);
    set_x(52, 19);
    set_x(53, 126);
    set_x(54, -94);
    set_x(55, 12);
    set_x(56, -21);
    set_x(57, 46);
    set_x(58, -95);
    set_x(59, 24);
    set_x(60, -18);
    set_x(61, -34);
    set_x(62, 18);
    set_x(63, 120);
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
    set_x(0, -40);
    set_x(1, -55);
    set_x(2, -30);
    set_x(3, 71);
    set_x(4, 49);
    set_x(5, 80);
    set_x(6, 48);
    set_x(7, 18);
    set_x(8, -54);
    set_x(9, -104);
    set_x(10, 67);
    set_x(11, -55);
    set_x(12, 23);
    set_x(13, 6);
    set_x(14, -102);
    set_x(15, -25);
    set_x(16, 47);
    set_x(17, -95);
    set_x(18, -18);
    set_x(19, -60);
    set_x(20, 41);
    set_x(21, 103);
    set_x(22, 121);
    set_x(23, 97);
    set_x(24, 41);
    set_x(25, 33);
    set_x(26, -69);
    set_x(27, 43);
    set_x(28, -28);
    set_x(29, -61);
    set_x(30, -101);
    set_x(31, -106);
    set_x(32, 49);
    set_x(33, -37);
    set_x(34, -40);
    set_x(35, 11);
    set_x(36, -14);
    set_x(37, -93);
    set_x(38, -85);
    set_x(39, -13);
    set_x(40, -51);
    set_x(41, -45);
    set_x(42, 64);
    set_x(43, -108);
    set_x(44, 92);
    set_x(45, -102);
    set_x(46, -98);
    set_x(47, -62);
    set_x(48, -15);
    set_x(49, -47);
    set_x(50, 4);
    set_x(51, 118);
    set_x(52, -107);
    set_x(53, -89);
    set_x(54, 83);
    set_x(55, 43);
    set_x(56, -29);
    set_x(57, -7);
    set_x(58, -6);
    set_x(59, -93);
    set_x(60, 36);
    set_x(61, 80);
    set_x(62, -37);
    set_x(63, 17);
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
    set_x(0, -73);
    set_x(1, -113);
    set_x(2, -23);
    set_x(3, -85);
    set_x(4, 125);
    set_x(5, 67);
    set_x(6, -24);
    set_x(7, 89);
    set_x(8, 38);
    set_x(9, -18);
    set_x(10, 54);
    set_x(11, -64);
    set_x(12, -48);
    set_x(13, 124);
    set_x(14, -33);
    set_x(15, -20);
    set_x(16, -86);
    set_x(17, -34);
    set_x(18, 50);
    set_x(19, -127);
    set_x(20, -1);
    set_x(21, 107);
    set_x(22, 86);
    set_x(23, 43);
    set_x(24, -35);
    set_x(25, -52);
    set_x(26, 97);
    set_x(27, -68);
    set_x(28, -7);
    set_x(29, -44);
    set_x(30, 82);
    set_x(31, 40);
    set_x(32, -33);
    set_x(33, -77);
    set_x(34, 38);
    set_x(35, -67);
    set_x(36, 8);
    set_x(37, 104);
    set_x(38, -94);
    set_x(39, -58);
    set_x(40, 19);
    set_x(41, 89);
    set_x(42, -122);
    set_x(43, 19);
    set_x(44, -119);
    set_x(45, 106);
    set_x(46, 96);
    set_x(47, 91);
    set_x(48, -124);
    set_x(49, 46);
    set_x(50, 46);
    set_x(51, 47);
    set_x(52, 122);
    set_x(53, -67);
    set_x(54, -40);
    set_x(55, -71);
    set_x(56, -26);
    set_x(57, -22);
    set_x(58, 45);
    set_x(59, 3);
    set_x(60, 95);
    set_x(61, -12);
    set_x(62, 102);
    set_x(63, -17);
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
    set_x(0, -90);
    set_x(1, 23);
    set_x(2, -78);
    set_x(3, -37);
    set_x(4, -6);
    set_x(5, -120);
    set_x(6, 52);
    set_x(7, 43);
    set_x(8, -73);
    set_x(9, 84);
    set_x(10, -13);
    set_x(11, 41);
    set_x(12, 93);
    set_x(13, 34);
    set_x(14, 8);
    set_x(15, 115);
    set_x(16, -102);
    set_x(17, 106);
    set_x(18, -90);
    set_x(19, 5);
    set_x(20, 106);
    set_x(21, 27);
    set_x(22, 121);
    set_x(23, -48);
    set_x(24, 54);
    set_x(25, 72);
    set_x(26, 44);
    set_x(27, -43);
    set_x(28, -47);
    set_x(29, -61);
    set_x(30, 89);
    set_x(31, -94);
    set_x(32, -80);
    set_x(33, 89);
    set_x(34, -27);
    set_x(35, -21);
    set_x(36, -109);
    set_x(37, 77);
    set_x(38, -91);
    set_x(39, -71);
    set_x(40, -76);
    set_x(41, 100);
    set_x(42, 113);
    set_x(43, 41);
    set_x(44, -49);
    set_x(45, 119);
    set_x(46, -10);
    set_x(47, -8);
    set_x(48, -38);
    set_x(49, -119);
    set_x(50, -121);
    set_x(51, 3);
    set_x(52, 2);
    set_x(53, 9);
    set_x(54, -73);
    set_x(55, 4);
    set_x(56, 54);
    set_x(57, 50);
    set_x(58, 46);
    set_x(59, -101);
    set_x(60, -15);
    set_x(61, -119);
    set_x(62, 31);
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
    set_x(0, 103);
    set_x(1, -60);
    set_x(2, 51);
    set_x(3, -55);
    set_x(4, 27);
    set_x(5, 55);
    set_x(6, -123);
    set_x(7, 81);
    set_x(8, -70);
    set_x(9, -106);
    set_x(10, -60);
    set_x(11, 113);
    set_x(12, -48);
    set_x(13, 94);
    set_x(14, -18);
    set_x(15, 29);
    set_x(16, -35);
    set_x(17, -89);
    set_x(18, 89);
    set_x(19, 55);
    set_x(20, -50);
    set_x(21, 107);
    set_x(22, -90);
    set_x(23, 26);
    set_x(24, -124);
    set_x(25, -47);
    set_x(26, -98);
    set_x(27, -22);
    set_x(28, 111);
    set_x(29, -108);
    set_x(30, -126);
    set_x(31, 34);
    set_x(32, -106);
    set_x(33, 77);
    set_x(34, -51);
    set_x(35, -116);
    set_x(36, -80);
    set_x(37, -12);
    set_x(38, -97);
    set_x(39, 110);
    set_x(40, -122);
    set_x(41, -93);
    set_x(42, 14);
    set_x(43, 28);
    set_x(44, 76);
    set_x(45, 47);
    set_x(46, 37);
    set_x(47, -68);
    set_x(48, 119);
    set_x(49, -33);
    set_x(50, -119);
    set_x(51, 119);
    set_x(52, -76);
    set_x(53, 15);
    set_x(54, -127);
    set_x(55, 88);
    set_x(56, 18);
    set_x(57, -81);
    set_x(58, -44);
    set_x(59, -89);
    set_x(60, 35);
    set_x(61, -53);
    set_x(62, 53);
    set_x(63, -67);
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
    set_x(0, 106);
    set_x(1, 27);
    set_x(2, -126);
    set_x(3, 47);
    set_x(4, -116);
    set_x(5, 122);
    set_x(6, 77);
    set_x(7, -52);
    set_x(8, -98);
    set_x(9, 86);
    set_x(10, 40);
    set_x(11, 32);
    set_x(12, -19);
    set_x(13, 59);
    set_x(14, 26);
    set_x(15, 21);
    set_x(16, 7);
    set_x(17, -75);
    set_x(18, 63);
    set_x(19, -13);
    set_x(20, -62);
    set_x(21, 3);
    set_x(22, 27);
    set_x(23, 41);
    set_x(24, -118);
    set_x(25, 70);
    set_x(26, -15);
    set_x(27, 41);
    set_x(28, 41);
    set_x(29, -50);
    set_x(30, -24);
    set_x(31, -36);
    set_x(32, 42);
    set_x(33, 98);
    set_x(34, -57);
    set_x(35, 58);
    set_x(36, -45);
    set_x(37, -10);
    set_x(38, 34);
    set_x(39, 36);
    set_x(40, 82);
    set_x(41, 95);
    set_x(42, -36);
    set_x(43, 121);
    set_x(44, 105);
    set_x(45, -75);
    set_x(46, -106);
    set_x(47, 57);
    set_x(48, -78);
    set_x(49, 122);
    set_x(50, -15);
    set_x(51, -20);
    set_x(52, 119);
    set_x(53, 87);
    set_x(54, 85);
    set_x(55, 66);
    set_x(56, 5);
    set_x(57, 103);
    set_x(58, -64);
    set_x(59, -27);
    set_x(60, -103);
    set_x(61, 94);
    set_x(62, -55);
    set_x(63, -127);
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
    set_x(0, -9);
    set_x(1, 66);
    set_x(2, 90);
    set_x(3, 84);
    set_x(4, -21);
    set_x(5, -90);
    set_x(6, -128);
    set_x(7, 90);
    set_x(8, -66);
    set_x(9, 60);
    set_x(10, 38);
    set_x(11, -10);
    set_x(12, 82);
    set_x(13, -23);
    set_x(14, -73);
    set_x(15, -65);
    set_x(16, -68);
    set_x(17, -51);
    set_x(18, 103);
    set_x(19, 66);
    set_x(20, 49);
    set_x(21, 25);
    set_x(22, -33);
    set_x(23, -118);
    set_x(24, -108);
    set_x(25, -18);
    set_x(26, -97);
    set_x(27, -32);
    set_x(28, 125);
    set_x(29, -11);
    set_x(30, -29);
    set_x(31, -65);
    set_x(32, -118);
    set_x(33, 75);
    set_x(34, -62);
    set_x(35, 42);
    set_x(36, 38);
    set_x(37, -74);
    set_x(38, 3);
    set_x(39, 106);
    set_x(40, -12);
    set_x(41, 23);
    set_x(42, 83);
    set_x(43, 21);
    set_x(44, -99);
    set_x(45, 32);
    set_x(46, 61);
    set_x(47, -114);
    set_x(48, -108);
    set_x(49, 77);
    set_x(50, 1);
    set_x(51, 103);
    set_x(52, 93);
    set_x(53, 122);
    set_x(54, 78);
    set_x(55, -51);
    set_x(56, -90);
    set_x(57, -76);
    set_x(58, -125);
    set_x(59, -18);
    set_x(60, 28);
    set_x(61, 3);
    set_x(62, -32);
    set_x(63, -84);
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
    set_x(0, -71);
    set_x(1, -28);
    set_x(2, -95);
    set_x(3, -125);
    set_x(4, 96);
    set_x(5, 38);
    set_x(6, -56);
    set_x(7, 114);
    set_x(8, -98);
    set_x(9, 19);
    set_x(10, -86);
    set_x(11, 57);
    set_x(12, 53);
    set_x(13, -68);
    set_x(14, 58);
    set_x(15, -22);
    set_x(16, 8);
    set_x(17, -80);
    set_x(18, 104);
    set_x(19, -41);
    set_x(20, 115);
    set_x(21, 23);
    set_x(22, 44);
    set_x(23, 17);
    set_x(24, 43);
    set_x(25, 12);
    set_x(26, 87);
    set_x(27, -48);
    set_x(28, 119);
    set_x(29, -69);
    set_x(30, -116);
    set_x(31, 115);
    set_x(32, -20);
    set_x(33, 5);
    set_x(34, 70);
    set_x(35, -99);
    set_x(36, -59);
    set_x(37, 54);
    set_x(38, -78);
    set_x(39, 52);
    set_x(40, -81);
    set_x(41, -44);
    set_x(42, -23);
    set_x(43, 59);
    set_x(44, -106);
    set_x(45, -71);
    set_x(46, -66);
    set_x(47, 26);
    set_x(48, 89);
    set_x(49, -115);
    set_x(50, 121);
    set_x(51, 53);
    set_x(52, 94);
    set_x(53, -63);
    set_x(54, 115);
    set_x(55, -20);
    set_x(56, 66);
    set_x(57, 77);
    set_x(58, -62);
    set_x(59, 123);
    set_x(60, 26);
    set_x(61, -119);
    set_x(62, -93);
    set_x(63, -105);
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
    set_x(0, 95);
    set_x(1, 111);
    set_x(2, 57);
    set_x(3, 6);
    set_x(4, 115);
    set_x(5, -59);
    set_x(6, 39);
    set_x(7, -70);
    set_x(8, -88);
    set_x(9, 59);
    set_x(10, -79);
    set_x(11, 17);
    set_x(12, 9);
    set_x(13, 118);
    set_x(14, 114);
    set_x(15, 5);
    set_x(16, -119);
    set_x(17, -118);
    set_x(18, 79);
    set_x(19, 58);
    set_x(20, -124);
    set_x(21, -86);
    set_x(22, -22);
    set_x(23, 100);
    set_x(24, 96);
    set_x(25, -120);
    set_x(26, 101);
    set_x(27, 60);
    set_x(28, -1);
    set_x(29, 63);
    set_x(30, -96);
    set_x(31, -12);
    set_x(32, 61);
    set_x(33, -74);
    set_x(34, -78);
    set_x(35, 9);
    set_x(36, 8);
    set_x(37, 74);
    set_x(38, -91);
    set_x(39, 117);
    set_x(40, 32);
    set_x(41, -95);
    set_x(42, -72);
    set_x(43, 81);
    set_x(44, -116);
    set_x(45, -51);
    set_x(46, -45);
    set_x(47, -24);
    set_x(48, 52);
    set_x(49, 76);
    set_x(50, 89);
    set_x(51, -70);
    set_x(52, -70);
    set_x(53, 114);
    set_x(54, -119);
    set_x(55, -28);
    set_x(56, 34);
    set_x(57, -92);
    set_x(58, -49);
    set_x(59, 11);
    set_x(60, 126);
    set_x(61, 33);
    set_x(62, -70);
    set_x(63, -3);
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
    set_x(1, 73);
    set_x(2, -2);
    set_x(3, 78);
    set_x(4, -75);
    set_x(5, -119);
    set_x(6, -123);
    set_x(7, 54);
    set_x(8, -117);
    set_x(9, 14);
    set_x(10, -44);
    set_x(11, 95);
    set_x(12, -115);
    set_x(13, -11);
    set_x(14, 13);
    set_x(15, -41);
    set_x(16, 83);
    set_x(17, 115);
    set_x(18, 81);
    set_x(19, 69);
    set_x(20, 103);
    set_x(21, -84);
    set_x(22, -106);
    set_x(23, 67);
    set_x(24, 67);
    set_x(25, -97);
    set_x(26, 25);
    set_x(27, 55);
    set_x(28, 23);
    set_x(29, -91);
    set_x(30, -16);
    set_x(31, 87);
    set_x(32, -63);
    set_x(33, -75);
    set_x(34, 116);
    set_x(35, -7);
    set_x(36, 45);
    set_x(37, 107);
    set_x(38, -64);
    set_x(39, 64);
    set_x(40, 64);
    set_x(41, 115);
    set_x(42, 23);
    set_x(43, 76);
    set_x(44, -9);
    set_x(45, 101);
    set_x(46, -43);
    set_x(47, 63);
    set_x(48, -37);
    set_x(49, 22);
    set_x(50, 86);
    set_x(51, -113);
    set_x(52, 5);
    set_x(53, 125);
    set_x(54, 92);
    set_x(55, 109);
    set_x(56, -67);
    set_x(57, 70);
    set_x(58, 31);
    set_x(59, -51);
    set_x(60, -73);
    set_x(61, 33);
    set_x(62, 114);
    set_x(63, -58);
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
    set_x(0, 97);
    set_x(1, 105);
    set_x(2, 76);
    set_x(3, -121);
    set_x(4, 107);
    set_x(5, 114);
    set_x(6, -76);
    set_x(7, 24);
    set_x(8, -124);
    set_x(9, -32);
    set_x(10, 111);
    set_x(11, 77);
    set_x(12, 85);
    set_x(13, -62);
    set_x(14, -77);
    set_x(15, 78);
    set_x(16, 101);
    set_x(17, -17);
    set_x(18, -121);
    set_x(19, 69);
    set_x(20, 65);
    set_x(21, -50);
    set_x(22, 24);
    set_x(23, -44);
    set_x(24, 46);
    set_x(25, 70);
    set_x(26, 87);
    set_x(27, -47);
    set_x(28, -68);
    set_x(29, 101);
    set_x(30, -122);
    set_x(31, -23);
    set_x(32, -47);
    set_x(33, -67);
    set_x(34, -87);
    set_x(35, 25);
    set_x(36, 11);
    set_x(37, -5);
    set_x(38, 118);
    set_x(39, -29);
    set_x(40, -16);
    set_x(41, -33);
    set_x(42, 125);
    set_x(43, 78);
    set_x(44, 47);
    set_x(45, -61);
    set_x(46, -6);
    set_x(47, -116);
    set_x(48, -105);
    set_x(49, 126);
    set_x(50, -21);
    set_x(51, -26);
    set_x(52, 99);
    set_x(53, 44);
    set_x(54, -61);
    set_x(55, -28);
    set_x(56, -126);
    set_x(57, -98);
    set_x(58, -91);
    set_x(59, -27);
    set_x(60, 33);
    set_x(61, -43);
    set_x(62, -48);
    set_x(63, -83);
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
    set_x(0, 9);
    set_x(1, -37);
    set_x(2, -96);
    set_x(3, -7);
    set_x(4, -71);
    set_x(5, 95);
    set_x(6, -56);
    set_x(7, 127);
    set_x(8, -30);
    set_x(9, 14);
    set_x(10, 110);
    set_x(11, -99);
    set_x(12, 93);
    set_x(13, 81);
    set_x(14, 10);
    set_x(15, -28);
    set_x(16, -26);
    set_x(17, 24);
    set_x(18, -104);
    set_x(19, 14);
    set_x(20, -54);
    set_x(21, -70);
    set_x(22, 122);
    set_x(23, -37);
    set_x(24, 44);
    set_x(25, -65);
    set_x(26, -113);
    set_x(27, 122);
    set_x(28, 101);
    set_x(29, -36);
    set_x(30, 30);
    set_x(31, 127);
    set_x(32, -112);
    set_x(33, 79);
    set_x(34, 69);
    set_x(35, -23);
    set_x(36, 56);
    set_x(37, -44);
    set_x(38, -122);
    set_x(39, 79);
    set_x(40, 117);
    set_x(41, -27);
    set_x(42, -87);
    set_x(43, 114);
    set_x(44, 44);
    set_x(45, 112);
    set_x(46, -103);
    set_x(47, 120);
    set_x(48, -107);
    set_x(49, -70);
    set_x(50, -63);
    set_x(51, 77);
    set_x(52, 5);
    set_x(53, -82);
    set_x(54, 51);
    set_x(55, -93);
    set_x(56, -73);
    set_x(57, 83);
    set_x(58, -7);
    set_x(59, -20);
    set_x(60, 125);
    set_x(61, -82);
    set_x(62, 104);
    set_x(63, -52);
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
    set_x(0, 93);
    set_x(1, -104);
    set_x(2, 70);
    set_x(3, 77);
    set_x(4, 118);
    set_x(5, 61);
    set_x(6, 9);
    set_x(7, 46);
    set_x(8, -32);
    set_x(9, 30);
    set_x(10, 80);
    set_x(11, -46);
    set_x(12, 33);
    set_x(13, -42);
    set_x(14, -34);
    set_x(15, -30);
    set_x(16, -111);
    set_x(17, -92);
    set_x(18, -108);
    set_x(19, 47);
    set_x(20, 55);
    set_x(21, -97);
    set_x(22, 87);
    set_x(23, 45);
    set_x(24, -73);
    set_x(25, -119);
    set_x(26, -104);
    set_x(27, -13);
    set_x(28, -99);
    set_x(29, 85);
    set_x(30, 70);
    set_x(31, -20);
    set_x(32, 56);
    set_x(33, 58);
    set_x(34, 117);
    set_x(35, -17);
    set_x(36, 46);
    set_x(37, -91);
    set_x(38, -16);
    set_x(39, -29);
    set_x(40, 25);
    set_x(41, -44);
    set_x(42, 21);
    set_x(43, 39);
    set_x(44, -74);
    set_x(45, 72);
    set_x(46, -7);
    set_x(47, 105);
    set_x(48, -85);
    set_x(49, -5);
    set_x(50, 51);
    set_x(51, -109);
    set_x(52, -111);
    set_x(53, 69);
    set_x(54, 80);
    set_x(55, -113);
    set_x(56, -106);
    set_x(57, 69);
    set_x(58, 13);
    set_x(59, 99);
    set_x(60, 6);
    set_x(61, -57);
    set_x(62, 12);
    set_x(63, 113);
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
    set_x(0, -17);
    set_x(1, 28);
    set_x(2, 97);
    set_x(3, -25);
    set_x(4, -37);
    set_x(5, 47);
    set_x(6, 50);
    set_x(7, -120);
    set_x(8, 39);
    set_x(9, -110);
    set_x(10, -81);
    set_x(11, -37);
    set_x(12, -41);
    set_x(13, 73);
    set_x(14, -113);
    set_x(15, 72);
    set_x(16, -3);
    set_x(17, 57);
    set_x(18, -72);
    set_x(19, 95);
    set_x(20, -112);
    set_x(21, 53);
    set_x(22, 126);
    set_x(23, 38);
    set_x(24, 1);
    set_x(25, -66);
    set_x(26, 109);
    set_x(27, -24);
    set_x(28, 72);
    set_x(29, 105);
    set_x(30, 87);
    set_x(31, 101);
    set_x(32, 64);
    set_x(33, -10);
    set_x(34, 34);
    set_x(35, -16);
    set_x(36, -14);
    set_x(37, -52);
    set_x(38, 77);
    set_x(39, 46);
    set_x(40, 42);
    set_x(41, 25);
    set_x(42, -1);
    set_x(43, 125);
    set_x(44, -88);
    set_x(45, -125);
    set_x(46, -117);
    set_x(47, -91);
    set_x(48, -48);
    set_x(49, 119);
    set_x(50, 46);
    set_x(51, 0);
    set_x(52, 79);
    set_x(53, -120);
    set_x(54, 8);
    set_x(55, -65);
    set_x(56, -105);
    set_x(57, 109);
    set_x(58, 116);
    set_x(59, 70);
    set_x(60, 88);
    set_x(61, -79);
    set_x(62, 98);
    set_x(63, -72);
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
    set_x(0, 103);
    set_x(1, 44);
    set_x(2, 49);
    set_x(3, 20);
    set_x(4, 47);
    set_x(5, 33);
    set_x(6, -73);
    set_x(7, -21);
    set_x(8, 84);
    set_x(9, 42);
    set_x(10, -106);
    set_x(11, -51);
    set_x(12, -70);
    set_x(13, -10);
    set_x(14, 119);
    set_x(15, 125);
    set_x(16, 17);
    set_x(17, 67);
    set_x(18, 106);
    set_x(19, -112);
    set_x(20, -102);
    set_x(21, -117);
    set_x(22, -85);
    set_x(23, -15);
    set_x(24, 83);
    set_x(25, 117);
    set_x(26, 48);
    set_x(27, 71);
    set_x(28, 125);
    set_x(29, 71);
    set_x(30, 118);
    set_x(31, 63);
    set_x(32, 107);
    set_x(33, -56);
    set_x(34, 19);
    set_x(35, -16);
    set_x(36, 100);
    set_x(37, -21);
    set_x(38, -78);
    set_x(39, -96);
    set_x(40, -99);
    set_x(41, 51);
    set_x(42, 71);
    set_x(43, 90);
    set_x(44, 111);
    set_x(45, -11);
    set_x(46, -20);
    set_x(47, 92);
    set_x(48, -86);
    set_x(49, -29);
    set_x(50, 15);
    set_x(51, 1);
    set_x(52, -84);
    set_x(53, -80);
    set_x(54, -29);
    set_x(55, -49);
    set_x(56, 100);
    set_x(57, 101);
    set_x(58, -94);
    set_x(59, -2);
    set_x(60, -29);
    set_x(61, 20);
    set_x(62, -65);
    set_x(63, 98);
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
    set_x(0, -75);
    set_x(1, 25);
    set_x(2, 114);
    set_x(3, -24);
    set_x(4, -47);
    set_x(5, 27);
    set_x(6, 88);
    set_x(7, 90);
    set_x(8, 50);
    set_x(9, -97);
    set_x(10, 79);
    set_x(11, -10);
    set_x(12, 8);
    set_x(13, 72);
    set_x(14, -33);
    set_x(15, 13);
    set_x(16, -28);
    set_x(17, -49);
    set_x(18, 54);
    set_x(19, -124);
    set_x(20, -4);
    set_x(21, -75);
    set_x(22, 3);
    set_x(23, -123);
    set_x(24, 122);
    set_x(25, -26);
    set_x(26, -127);
    set_x(27, 21);
    set_x(28, 71);
    set_x(29, 78);
    set_x(30, -75);
    set_x(31, 105);
    set_x(32, 29);
    set_x(33, -18);
    set_x(34, 37);
    set_x(35, -122);
    set_x(36, -63);
    set_x(37, 83);
    set_x(38, -72);
    set_x(39, 83);
    set_x(40, -89);
    set_x(41, -125);
    set_x(42, -34);
    set_x(43, -41);
    set_x(44, 34);
    set_x(45, 108);
    set_x(46, 34);
    set_x(47, -74);
    set_x(48, 16);
    set_x(49, 107);
    set_x(50, -36);
    set_x(51, -18);
    set_x(52, 51);
    set_x(53, 87);
    set_x(54, -31);
    set_x(55, 53);
    set_x(56, -9);
    set_x(57, -75);
    set_x(58, -28);
    set_x(59, -35);
    set_x(60, -61);
    set_x(61, -14);
    set_x(62, -93);
    set_x(63, -73);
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
    set_x(0, 97);
    set_x(1, 62);
    set_x(2, 19);
    set_x(3, -72);
    set_x(4, 100);
    set_x(5, -92);
    set_x(6, -83);
    set_x(7, 45);
    set_x(8, -69);
    set_x(9, -52);
    set_x(10, 24);
    set_x(11, -21);
    set_x(12, -92);
    set_x(13, 9);
    set_x(14, -46);
    set_x(15, -31);
    set_x(16, 99);
    set_x(17, -101);
    set_x(18, -57);
    set_x(19, 30);
    set_x(20, 62);
    set_x(21, -77);
    set_x(22, -49);
    set_x(23, 123);
    set_x(24, -39);
    set_x(25, 49);
    set_x(26, -3);
    set_x(27, -8);
    set_x(28, -86);
    set_x(29, -50);
    set_x(30, 67);
    set_x(31, 85);
    set_x(32, -71);
    set_x(33, 70);
    set_x(34, -113);
    set_x(35, -33);
    set_x(36, 44);
    set_x(37, -9);
    set_x(38, 77);
    set_x(39, -50);
    set_x(40, -32);
    set_x(41, 84);
    set_x(42, 56);
    set_x(43, -82);
    set_x(44, -20);
    set_x(45, 114);
    set_x(46, -93);
    set_x(47, 12);
    set_x(48, -85);
    set_x(49, -31);
    set_x(50, 106);
    set_x(51, -94);
    set_x(52, -40);
    set_x(53, -80);
    set_x(54, -59);
    set_x(55, -88);
    set_x(56, 86);
    set_x(57, -44);
    set_x(58, -18);
    set_x(59, -89);
    set_x(60, 87);
    set_x(61, -79);
    set_x(62, 46);
    set_x(63, -19);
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
    set_x(0, 97);
    set_x(1, -75);
    set_x(2, 102);
    set_x(3, 115);
    set_x(4, -120);
    set_x(5, -57);
    set_x(6, 43);
    set_x(7, -105);
    set_x(8, 55);
    set_x(9, 126);
    set_x(10, -66);
    set_x(11, -7);
    set_x(12, 41);
    set_x(13, -88);
    set_x(14, 8);
    set_x(15, -58);
    set_x(16, -40);
    set_x(17, -36);
    set_x(18, 66);
    set_x(19, -94);
    set_x(20, -24);
    set_x(21, -124);
    set_x(22, 107);
    set_x(23, -74);
    set_x(24, 110);
    set_x(25, -128);
    set_x(26, 82);
    set_x(27, -82);
    set_x(28, -25);
    set_x(29, -49);
    set_x(30, -62);
    set_x(31, 22);
    set_x(32, -75);
    set_x(33, -62);
    set_x(34, -61);
    set_x(35, 25);
    set_x(36, 104);
    set_x(37, -106);
    set_x(38, 21);
    set_x(39, -103);
    set_x(40, -55);
    set_x(41, -78);
    set_x(42, -55);
    set_x(43, -63);
    set_x(44, 41);
    set_x(45, -89);
    set_x(46, 50);
    set_x(47, -96);
    set_x(48, -90);
    set_x(49, 98);
    set_x(50, -110);
    set_x(51, 118);
    set_x(52, -28);
    set_x(53, -7);
    set_x(54, 42);
    set_x(55, -29);
    set_x(56, -67);
    set_x(57, -9);
    set_x(58, -42);
    set_x(59, 100);
    set_x(60, -111);
    set_x(61, -64);
    set_x(62, 109);
    set_x(63, -2);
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
