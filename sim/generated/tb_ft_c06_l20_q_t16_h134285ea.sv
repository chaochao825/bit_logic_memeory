`timescale 1ns/1ps
module tb_ft_c06_l20_q_t16_h134285ea;
  localparam int XW = 8;
  localparam int ACCW = 32;
  localparam int N = 64;
  localparam int M = 16;
  logic signed [N*XW-1:0] i_x_flat;
  logic signed [M*ACCW-1:0] y_direct;
  logic signed [M*ACCW-1:0] y_pair;
  logic signed [M*ACCW-1:0] y_cse;

  ft_c06_l20_q_t16_h134285ea_direct u_direct (
      .i_x_flat(i_x_flat),
      .o_y_flat(y_direct)
  );
  ft_c06_l20_q_t16_h134285ea_copyneg u_pair (
      .i_x_flat(i_x_flat),
      .o_y_flat(y_pair)
  );
  ft_c06_l20_q_t16_h134285ea_signed_cse u_cse (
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
            0: expected_y = -32'sd61;
            1: expected_y = 32'sd56;
            2: expected_y = -32'sd89;
            3: expected_y = -32'sd108;
            4: expected_y = 32'sd33;
            5: expected_y = -32'sd38;
            6: expected_y = -32'sd51;
            7: expected_y = -32'sd141;
            8: expected_y = 32'sd0;
            9: expected_y = -32'sd84;
            10: expected_y = -32'sd103;
            11: expected_y = 32'sd113;
            12: expected_y = -32'sd103;
            13: expected_y = 32'sd108;
            14: expected_y = -32'sd179;
            15: expected_y = -32'sd33;
            default: expected_y = '0;
          endcase
        end
        5: begin
          case (row)
            0: expected_y = -32'sd615;
            1: expected_y = -32'sd79;
            2: expected_y = -32'sd938;
            3: expected_y = 32'sd519;
            4: expected_y = -32'sd121;
            5: expected_y = 32'sd59;
            6: expected_y = -32'sd620;
            7: expected_y = 32'sd253;
            8: expected_y = 32'sd39;
            9: expected_y = -32'sd133;
            10: expected_y = -32'sd141;
            11: expected_y = 32'sd264;
            12: expected_y = 32'sd179;
            13: expected_y = 32'sd289;
            14: expected_y = 32'sd164;
            15: expected_y = 32'sd544;
            default: expected_y = '0;
          endcase
        end
        6: begin
          case (row)
            0: expected_y = 32'sd707;
            1: expected_y = 32'sd396;
            2: expected_y = -32'sd672;
            3: expected_y = -32'sd620;
            4: expected_y = -32'sd813;
            5: expected_y = 32'sd413;
            6: expected_y = 32'sd252;
            7: expected_y = -32'sd386;
            8: expected_y = 32'sd150;
            9: expected_y = 32'sd362;
            10: expected_y = -32'sd61;
            11: expected_y = -32'sd513;
            12: expected_y = 32'sd246;
            13: expected_y = 32'sd643;
            14: expected_y = -32'sd375;
            15: expected_y = 32'sd296;
            default: expected_y = '0;
          endcase
        end
        7: begin
          case (row)
            0: expected_y = 32'sd272;
            1: expected_y = -32'sd133;
            2: expected_y = -32'sd399;
            3: expected_y = -32'sd156;
            4: expected_y = 32'sd182;
            5: expected_y = -32'sd76;
            6: expected_y = 32'sd135;
            7: expected_y = -32'sd210;
            8: expected_y = 32'sd546;
            9: expected_y = -32'sd227;
            10: expected_y = 32'sd190;
            11: expected_y = -32'sd225;
            12: expected_y = 32'sd327;
            13: expected_y = -32'sd212;
            14: expected_y = -32'sd311;
            15: expected_y = -32'sd544;
            default: expected_y = '0;
          endcase
        end
        8: begin
          case (row)
            0: expected_y = -32'sd598;
            1: expected_y = 32'sd184;
            2: expected_y = -32'sd362;
            3: expected_y = -32'sd269;
            4: expected_y = -32'sd53;
            5: expected_y = 32'sd179;
            6: expected_y = -32'sd268;
            7: expected_y = 32'sd610;
            8: expected_y = 32'sd1131;
            9: expected_y = 32'sd882;
            10: expected_y = 32'sd6;
            11: expected_y = -32'sd1037;
            12: expected_y = -32'sd560;
            13: expected_y = -32'sd112;
            14: expected_y = -32'sd540;
            15: expected_y = 32'sd145;
            default: expected_y = '0;
          endcase
        end
        9: begin
          case (row)
            0: expected_y = -32'sd482;
            1: expected_y = -32'sd495;
            2: expected_y = -32'sd25;
            3: expected_y = 32'sd596;
            4: expected_y = 32'sd143;
            5: expected_y = -32'sd321;
            6: expected_y = -32'sd458;
            7: expected_y = 32'sd23;
            8: expected_y = 32'sd52;
            9: expected_y = 32'sd469;
            10: expected_y = -32'sd188;
            11: expected_y = 32'sd921;
            12: expected_y = 32'sd36;
            13: expected_y = -32'sd897;
            14: expected_y = 32'sd628;
            15: expected_y = 32'sd284;
            default: expected_y = '0;
          endcase
        end
        10: begin
          case (row)
            0: expected_y = 32'sd688;
            1: expected_y = -32'sd85;
            2: expected_y = -32'sd93;
            3: expected_y = -32'sd756;
            4: expected_y = -32'sd49;
            5: expected_y = -32'sd285;
            6: expected_y = -32'sd66;
            7: expected_y = 32'sd119;
            8: expected_y = -32'sd555;
            9: expected_y = 32'sd661;
            10: expected_y = 32'sd437;
            11: expected_y = -32'sd30;
            12: expected_y = 32'sd530;
            13: expected_y = -32'sd107;
            14: expected_y = -32'sd848;
            15: expected_y = -32'sd212;
            default: expected_y = '0;
          endcase
        end
        11: begin
          case (row)
            0: expected_y = 32'sd138;
            1: expected_y = -32'sd55;
            2: expected_y = 32'sd157;
            3: expected_y = -32'sd568;
            4: expected_y = -32'sd535;
            5: expected_y = 32'sd132;
            6: expected_y = -32'sd498;
            7: expected_y = -32'sd394;
            8: expected_y = -32'sd163;
            9: expected_y = 32'sd1028;
            10: expected_y = -32'sd45;
            11: expected_y = -32'sd258;
            12: expected_y = -32'sd525;
            13: expected_y = -32'sd221;
            14: expected_y = 32'sd541;
            15: expected_y = -32'sd250;
            default: expected_y = '0;
          endcase
        end
        12: begin
          case (row)
            0: expected_y = 32'sd360;
            1: expected_y = 32'sd180;
            2: expected_y = -32'sd424;
            3: expected_y = -32'sd1;
            4: expected_y = -32'sd439;
            5: expected_y = 32'sd993;
            6: expected_y = 32'sd548;
            7: expected_y = -32'sd151;
            8: expected_y = 32'sd320;
            9: expected_y = -32'sd355;
            10: expected_y = 32'sd57;
            11: expected_y = 32'sd58;
            12: expected_y = 32'sd3;
            13: expected_y = -32'sd724;
            14: expected_y = 32'sd549;
            15: expected_y = -32'sd149;
            default: expected_y = '0;
          endcase
        end
        13: begin
          case (row)
            0: expected_y = -32'sd98;
            1: expected_y = 32'sd375;
            2: expected_y = 32'sd270;
            3: expected_y = -32'sd79;
            4: expected_y = -32'sd581;
            5: expected_y = -32'sd872;
            6: expected_y = 32'sd263;
            7: expected_y = 32'sd264;
            8: expected_y = 32'sd298;
            9: expected_y = -32'sd543;
            10: expected_y = -32'sd786;
            11: expected_y = 32'sd501;
            12: expected_y = 32'sd2;
            13: expected_y = -32'sd248;
            14: expected_y = 32'sd217;
            15: expected_y = 32'sd326;
            default: expected_y = '0;
          endcase
        end
        14: begin
          case (row)
            0: expected_y = -32'sd131;
            1: expected_y = 32'sd392;
            2: expected_y = 32'sd193;
            3: expected_y = 32'sd229;
            4: expected_y = 32'sd317;
            5: expected_y = 32'sd310;
            6: expected_y = 32'sd60;
            7: expected_y = 32'sd608;
            8: expected_y = -32'sd354;
            9: expected_y = 32'sd732;
            10: expected_y = 32'sd392;
            11: expected_y = 32'sd90;
            12: expected_y = 32'sd255;
            13: expected_y = -32'sd433;
            14: expected_y = -32'sd225;
            15: expected_y = 32'sd330;
            default: expected_y = '0;
          endcase
        end
        15: begin
          case (row)
            0: expected_y = -32'sd351;
            1: expected_y = 32'sd393;
            2: expected_y = -32'sd4;
            3: expected_y = -32'sd1063;
            4: expected_y = 32'sd280;
            5: expected_y = 32'sd696;
            6: expected_y = 32'sd503;
            7: expected_y = -32'sd758;
            8: expected_y = -32'sd564;
            9: expected_y = 32'sd146;
            10: expected_y = 32'sd125;
            11: expected_y = -32'sd249;
            12: expected_y = -32'sd613;
            13: expected_y = 32'sd678;
            14: expected_y = -32'sd426;
            15: expected_y = -32'sd293;
            default: expected_y = '0;
          endcase
        end
        16: begin
          case (row)
            0: expected_y = 32'sd105;
            1: expected_y = 32'sd93;
            2: expected_y = -32'sd30;
            3: expected_y = -32'sd316;
            4: expected_y = 32'sd38;
            5: expected_y = -32'sd85;
            6: expected_y = 32'sd492;
            7: expected_y = -32'sd216;
            8: expected_y = 32'sd459;
            9: expected_y = -32'sd66;
            10: expected_y = -32'sd77;
            11: expected_y = 32'sd166;
            12: expected_y = 32'sd42;
            13: expected_y = -32'sd797;
            14: expected_y = 32'sd96;
            15: expected_y = -32'sd180;
            default: expected_y = '0;
          endcase
        end
        17: begin
          case (row)
            0: expected_y = 32'sd436;
            1: expected_y = -32'sd1;
            2: expected_y = 32'sd232;
            3: expected_y = 32'sd733;
            4: expected_y = 32'sd255;
            5: expected_y = 32'sd412;
            6: expected_y = 32'sd663;
            7: expected_y = -32'sd147;
            8: expected_y = -32'sd459;
            9: expected_y = -32'sd398;
            10: expected_y = -32'sd43;
            11: expected_y = 32'sd19;
            12: expected_y = 32'sd353;
            13: expected_y = -32'sd168;
            14: expected_y = -32'sd23;
            15: expected_y = 32'sd931;
            default: expected_y = '0;
          endcase
        end
        18: begin
          case (row)
            0: expected_y = -32'sd475;
            1: expected_y = -32'sd315;
            2: expected_y = 32'sd155;
            3: expected_y = -32'sd827;
            4: expected_y = 32'sd53;
            5: expected_y = -32'sd239;
            6: expected_y = -32'sd283;
            7: expected_y = -32'sd500;
            8: expected_y = 32'sd203;
            9: expected_y = -32'sd377;
            10: expected_y = 32'sd232;
            11: expected_y = 32'sd398;
            12: expected_y = -32'sd1153;
            13: expected_y = 32'sd337;
            14: expected_y = 32'sd905;
            15: expected_y = 32'sd150;
            default: expected_y = '0;
          endcase
        end
        19: begin
          case (row)
            0: expected_y = 32'sd493;
            1: expected_y = 32'sd101;
            2: expected_y = 32'sd688;
            3: expected_y = 32'sd167;
            4: expected_y = 32'sd215;
            5: expected_y = -32'sd221;
            6: expected_y = -32'sd485;
            7: expected_y = 32'sd429;
            8: expected_y = -32'sd13;
            9: expected_y = -32'sd482;
            10: expected_y = -32'sd555;
            11: expected_y = 32'sd377;
            12: expected_y = 32'sd29;
            13: expected_y = 32'sd27;
            14: expected_y = 32'sd1058;
            15: expected_y = 32'sd544;
            default: expected_y = '0;
          endcase
        end
        20: begin
          case (row)
            0: expected_y = -32'sd157;
            1: expected_y = -32'sd414;
            2: expected_y = -32'sd177;
            3: expected_y = -32'sd332;
            4: expected_y = -32'sd309;
            5: expected_y = -32'sd550;
            6: expected_y = 32'sd233;
            7: expected_y = -32'sd455;
            8: expected_y = 32'sd435;
            9: expected_y = 32'sd180;
            10: expected_y = -32'sd49;
            11: expected_y = -32'sd121;
            12: expected_y = 32'sd161;
            13: expected_y = 32'sd92;
            14: expected_y = 32'sd217;
            15: expected_y = -32'sd316;
            default: expected_y = '0;
          endcase
        end
        21: begin
          case (row)
            0: expected_y = -32'sd222;
            1: expected_y = 32'sd122;
            2: expected_y = -32'sd867;
            3: expected_y = -32'sd960;
            4: expected_y = -32'sd306;
            5: expected_y = 32'sd169;
            6: expected_y = 32'sd103;
            7: expected_y = 32'sd483;
            8: expected_y = 32'sd22;
            9: expected_y = -32'sd28;
            10: expected_y = 32'sd886;
            11: expected_y = -32'sd211;
            12: expected_y = -32'sd553;
            13: expected_y = -32'sd221;
            14: expected_y = -32'sd185;
            15: expected_y = -32'sd431;
            default: expected_y = '0;
          endcase
        end
        22: begin
          case (row)
            0: expected_y = 32'sd21;
            1: expected_y = -32'sd29;
            2: expected_y = 32'sd327;
            3: expected_y = -32'sd157;
            4: expected_y = -32'sd475;
            5: expected_y = 32'sd414;
            6: expected_y = -32'sd148;
            7: expected_y = -32'sd79;
            8: expected_y = -32'sd176;
            9: expected_y = -32'sd333;
            10: expected_y = -32'sd121;
            11: expected_y = -32'sd789;
            12: expected_y = -32'sd301;
            13: expected_y = 32'sd448;
            14: expected_y = -32'sd368;
            15: expected_y = 32'sd296;
            default: expected_y = '0;
          endcase
        end
        23: begin
          case (row)
            0: expected_y = -32'sd394;
            1: expected_y = -32'sd165;
            2: expected_y = 32'sd559;
            3: expected_y = 32'sd415;
            4: expected_y = 32'sd108;
            5: expected_y = 32'sd190;
            6: expected_y = -32'sd329;
            7: expected_y = 32'sd50;
            8: expected_y = -32'sd62;
            9: expected_y = -32'sd32;
            10: expected_y = -32'sd222;
            11: expected_y = 32'sd148;
            12: expected_y = 32'sd329;
            13: expected_y = -32'sd1270;
            14: expected_y = 32'sd717;
            15: expected_y = 32'sd735;
            default: expected_y = '0;
          endcase
        end
        24: begin
          case (row)
            0: expected_y = 32'sd179;
            1: expected_y = 32'sd18;
            2: expected_y = -32'sd150;
            3: expected_y = -32'sd259;
            4: expected_y = 32'sd211;
            5: expected_y = 32'sd879;
            6: expected_y = -32'sd513;
            7: expected_y = -32'sd352;
            8: expected_y = -32'sd421;
            9: expected_y = 32'sd57;
            10: expected_y = -32'sd718;
            11: expected_y = 32'sd101;
            12: expected_y = -32'sd609;
            13: expected_y = 32'sd1077;
            14: expected_y = -32'sd647;
            15: expected_y = 32'sd711;
            default: expected_y = '0;
          endcase
        end
        25: begin
          case (row)
            0: expected_y = -32'sd121;
            1: expected_y = -32'sd224;
            2: expected_y = -32'sd414;
            3: expected_y = -32'sd848;
            4: expected_y = 32'sd39;
            5: expected_y = 32'sd566;
            6: expected_y = -32'sd121;
            7: expected_y = 32'sd262;
            8: expected_y = -32'sd33;
            9: expected_y = -32'sd245;
            10: expected_y = -32'sd147;
            11: expected_y = -32'sd311;
            12: expected_y = 32'sd537;
            13: expected_y = 32'sd282;
            14: expected_y = 32'sd27;
            15: expected_y = 32'sd23;
            default: expected_y = '0;
          endcase
        end
        26: begin
          case (row)
            0: expected_y = 32'sd465;
            1: expected_y = -32'sd345;
            2: expected_y = -32'sd436;
            3: expected_y = -32'sd127;
            4: expected_y = -32'sd55;
            5: expected_y = -32'sd215;
            6: expected_y = 32'sd192;
            7: expected_y = -32'sd936;
            8: expected_y = -32'sd174;
            9: expected_y = -32'sd20;
            10: expected_y = 32'sd186;
            11: expected_y = 32'sd415;
            12: expected_y = 32'sd327;
            13: expected_y = 32'sd656;
            14: expected_y = -32'sd520;
            15: expected_y = 32'sd281;
            default: expected_y = '0;
          endcase
        end
        27: begin
          case (row)
            0: expected_y = 32'sd11;
            1: expected_y = 32'sd562;
            2: expected_y = -32'sd565;
            3: expected_y = 32'sd648;
            4: expected_y = -32'sd317;
            5: expected_y = -32'sd350;
            6: expected_y = -32'sd374;
            7: expected_y = -32'sd29;
            8: expected_y = 32'sd333;
            9: expected_y = 32'sd686;
            10: expected_y = 32'sd160;
            11: expected_y = -32'sd232;
            12: expected_y = 32'sd1366;
            13: expected_y = -32'sd78;
            14: expected_y = -32'sd1411;
            15: expected_y = -32'sd103;
            default: expected_y = '0;
          endcase
        end
        28: begin
          case (row)
            0: expected_y = -32'sd174;
            1: expected_y = -32'sd864;
            2: expected_y = -32'sd237;
            3: expected_y = -32'sd866;
            4: expected_y = -32'sd129;
            5: expected_y = 32'sd680;
            6: expected_y = 32'sd694;
            7: expected_y = 32'sd150;
            8: expected_y = -32'sd168;
            9: expected_y = 32'sd518;
            10: expected_y = -32'sd966;
            11: expected_y = 32'sd34;
            12: expected_y = -32'sd626;
            13: expected_y = 32'sd477;
            14: expected_y = 32'sd398;
            15: expected_y = 32'sd237;
            default: expected_y = '0;
          endcase
        end
        29: begin
          case (row)
            0: expected_y = 32'sd220;
            1: expected_y = -32'sd317;
            2: expected_y = 32'sd119;
            3: expected_y = -32'sd529;
            4: expected_y = -32'sd394;
            5: expected_y = -32'sd132;
            6: expected_y = -32'sd67;
            7: expected_y = -32'sd608;
            8: expected_y = -32'sd737;
            9: expected_y = 32'sd9;
            10: expected_y = -32'sd258;
            11: expected_y = -32'sd185;
            12: expected_y = 32'sd553;
            13: expected_y = 32'sd220;
            14: expected_y = 32'sd600;
            15: expected_y = -32'sd98;
            default: expected_y = '0;
          endcase
        end
        30: begin
          case (row)
            0: expected_y = -32'sd313;
            1: expected_y = 32'sd130;
            2: expected_y = -32'sd129;
            3: expected_y = 32'sd286;
            4: expected_y = 32'sd147;
            5: expected_y = 32'sd227;
            6: expected_y = 32'sd42;
            7: expected_y = -32'sd381;
            8: expected_y = -32'sd293;
            9: expected_y = -32'sd71;
            10: expected_y = 32'sd339;
            11: expected_y = -32'sd225;
            12: expected_y = 32'sd314;
            13: expected_y = -32'sd512;
            14: expected_y = 32'sd541;
            15: expected_y = -32'sd911;
            default: expected_y = '0;
          endcase
        end
        31: begin
          case (row)
            0: expected_y = -32'sd366;
            1: expected_y = 32'sd129;
            2: expected_y = -32'sd78;
            3: expected_y = 32'sd261;
            4: expected_y = 32'sd58;
            5: expected_y = -32'sd89;
            6: expected_y = -32'sd94;
            7: expected_y = -32'sd840;
            8: expected_y = 32'sd8;
            9: expected_y = 32'sd540;
            10: expected_y = 32'sd502;
            11: expected_y = 32'sd345;
            12: expected_y = 32'sd266;
            13: expected_y = -32'sd239;
            14: expected_y = 32'sd649;
            15: expected_y = 32'sd772;
            default: expected_y = '0;
          endcase
        end
        32: begin
          case (row)
            0: expected_y = 32'sd75;
            1: expected_y = -32'sd359;
            2: expected_y = -32'sd350;
            3: expected_y = 32'sd129;
            4: expected_y = 32'sd162;
            5: expected_y = 32'sd371;
            6: expected_y = -32'sd985;
            7: expected_y = 32'sd135;
            8: expected_y = -32'sd665;
            9: expected_y = 32'sd249;
            10: expected_y = -32'sd34;
            11: expected_y = 32'sd736;
            12: expected_y = 32'sd11;
            13: expected_y = -32'sd263;
            14: expected_y = 32'sd252;
            15: expected_y = 32'sd632;
            default: expected_y = '0;
          endcase
        end
        33: begin
          case (row)
            0: expected_y = -32'sd710;
            1: expected_y = 32'sd341;
            2: expected_y = -32'sd943;
            3: expected_y = 32'sd109;
            4: expected_y = -32'sd297;
            5: expected_y = 32'sd133;
            6: expected_y = 32'sd534;
            7: expected_y = 32'sd222;
            8: expected_y = 32'sd609;
            9: expected_y = 32'sd711;
            10: expected_y = 32'sd821;
            11: expected_y = -32'sd126;
            12: expected_y = 32'sd288;
            13: expected_y = -32'sd521;
            14: expected_y = -32'sd501;
            15: expected_y = -32'sd614;
            default: expected_y = '0;
          endcase
        end
        34: begin
          case (row)
            0: expected_y = -32'sd248;
            1: expected_y = 32'sd326;
            2: expected_y = -32'sd742;
            3: expected_y = -32'sd95;
            4: expected_y = -32'sd367;
            5: expected_y = 32'sd433;
            6: expected_y = -32'sd836;
            7: expected_y = -32'sd319;
            8: expected_y = 32'sd495;
            9: expected_y = 32'sd18;
            10: expected_y = -32'sd366;
            11: expected_y = -32'sd632;
            12: expected_y = 32'sd202;
            13: expected_y = -32'sd556;
            14: expected_y = 32'sd327;
            15: expected_y = -32'sd142;
            default: expected_y = '0;
          endcase
        end
        35: begin
          case (row)
            0: expected_y = 32'sd6;
            1: expected_y = -32'sd817;
            2: expected_y = -32'sd180;
            3: expected_y = -32'sd288;
            4: expected_y = -32'sd702;
            5: expected_y = 32'sd277;
            6: expected_y = 32'sd1272;
            7: expected_y = 32'sd463;
            8: expected_y = -32'sd279;
            9: expected_y = -32'sd420;
            10: expected_y = 32'sd196;
            11: expected_y = -32'sd148;
            12: expected_y = -32'sd1097;
            13: expected_y = -32'sd63;
            14: expected_y = 32'sd638;
            15: expected_y = -32'sd247;
            default: expected_y = '0;
          endcase
        end
        36: begin
          case (row)
            0: expected_y = 32'sd684;
            1: expected_y = -32'sd194;
            2: expected_y = -32'sd140;
            3: expected_y = 32'sd613;
            4: expected_y = 32'sd80;
            5: expected_y = -32'sd14;
            6: expected_y = -32'sd226;
            7: expected_y = 32'sd297;
            8: expected_y = 32'sd82;
            9: expected_y = -32'sd948;
            10: expected_y = -32'sd1094;
            11: expected_y = -32'sd3;
            12: expected_y = 32'sd189;
            13: expected_y = -32'sd722;
            14: expected_y = 32'sd790;
            15: expected_y = 32'sd71;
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
    set_x(1, 33);
    set_x(2, 0);
    set_x(3, 0);
    set_x(4, 0);
    set_x(5, 0);
    set_x(6, 0);
    set_x(7, 0);
    set_x(8, 0);
    set_x(9, -56);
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
    set_x(22, -5);
    set_x(23, 0);
    set_x(24, 0);
    set_x(25, 0);
    set_x(26, 0);
    set_x(27, 0);
    set_x(28, -85);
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
    set_x(0, 13);
    set_x(1, 98);
    set_x(2, -44);
    set_x(3, -52);
    set_x(4, -65);
    set_x(5, -113);
    set_x(6, -125);
    set_x(7, -25);
    set_x(8, 30);
    set_x(9, -123);
    set_x(10, -108);
    set_x(11, -98);
    set_x(12, 19);
    set_x(13, 112);
    set_x(14, 22);
    set_x(15, 64);
    set_x(16, -71);
    set_x(17, 90);
    set_x(18, -38);
    set_x(19, 24);
    set_x(20, 41);
    set_x(21, 45);
    set_x(22, -16);
    set_x(23, -119);
    set_x(24, -12);
    set_x(25, 99);
    set_x(26, -39);
    set_x(27, 58);
    set_x(28, 79);
    set_x(29, -31);
    set_x(30, -90);
    set_x(31, -58);
    set_x(32, -123);
    set_x(33, 111);
    set_x(34, -26);
    set_x(35, -106);
    set_x(36, -41);
    set_x(37, 83);
    set_x(38, 10);
    set_x(39, -120);
    set_x(40, -17);
    set_x(41, -83);
    set_x(42, 60);
    set_x(43, 92);
    set_x(44, 92);
    set_x(45, -74);
    set_x(46, -118);
    set_x(47, -106);
    set_x(48, -8);
    set_x(49, 11);
    set_x(50, 96);
    set_x(51, -11);
    set_x(52, 121);
    set_x(53, -15);
    set_x(54, -13);
    set_x(55, 74);
    set_x(56, 4);
    set_x(57, 71);
    set_x(58, 13);
    set_x(59, 61);
    set_x(60, -33);
    set_x(61, 99);
    set_x(62, -38);
    set_x(63, -28);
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
    set_x(0, -2);
    set_x(1, -75);
    set_x(2, 20);
    set_x(3, 100);
    set_x(4, 54);
    set_x(5, -114);
    set_x(6, 55);
    set_x(7, 45);
    set_x(8, 106);
    set_x(9, -83);
    set_x(10, 108);
    set_x(11, 117);
    set_x(12, 118);
    set_x(13, -125);
    set_x(14, -113);
    set_x(15, 68);
    set_x(16, -27);
    set_x(17, -104);
    set_x(18, 57);
    set_x(19, -121);
    set_x(20, -73);
    set_x(21, 42);
    set_x(22, 49);
    set_x(23, -73);
    set_x(24, -51);
    set_x(25, -46);
    set_x(26, 5);
    set_x(27, -119);
    set_x(28, 110);
    set_x(29, 106);
    set_x(30, -18);
    set_x(31, 116);
    set_x(32, 66);
    set_x(33, 24);
    set_x(34, 108);
    set_x(35, -94);
    set_x(36, -80);
    set_x(37, 8);
    set_x(38, -87);
    set_x(39, -44);
    set_x(40, -77);
    set_x(41, 85);
    set_x(42, -10);
    set_x(43, -17);
    set_x(44, 19);
    set_x(45, -67);
    set_x(46, 74);
    set_x(47, 81);
    set_x(48, 16);
    set_x(49, 79);
    set_x(50, -73);
    set_x(51, 12);
    set_x(52, 101);
    set_x(53, 34);
    set_x(54, 73);
    set_x(55, 10);
    set_x(56, -69);
    set_x(57, -98);
    set_x(58, 26);
    set_x(59, -107);
    set_x(60, 8);
    set_x(61, -120);
    set_x(62, -73);
    set_x(63, -31);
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
    set_x(0, -80);
    set_x(1, 109);
    set_x(2, -57);
    set_x(3, -90);
    set_x(4, 66);
    set_x(5, 8);
    set_x(6, -92);
    set_x(7, -121);
    set_x(8, 118);
    set_x(9, 5);
    set_x(10, 46);
    set_x(11, -11);
    set_x(12, 42);
    set_x(13, 12);
    set_x(14, -18);
    set_x(15, -47);
    set_x(16, -95);
    set_x(17, -39);
    set_x(18, -75);
    set_x(19, -33);
    set_x(20, -107);
    set_x(21, 6);
    set_x(22, 23);
    set_x(23, 127);
    set_x(24, -59);
    set_x(25, -45);
    set_x(26, -68);
    set_x(27, -64);
    set_x(28, 64);
    set_x(29, 47);
    set_x(30, 84);
    set_x(31, -121);
    set_x(32, -68);
    set_x(33, 73);
    set_x(34, -123);
    set_x(35, 19);
    set_x(36, -33);
    set_x(37, -90);
    set_x(38, 21);
    set_x(39, 10);
    set_x(40, 42);
    set_x(41, 34);
    set_x(42, 68);
    set_x(43, -48);
    set_x(44, 80);
    set_x(45, 26);
    set_x(46, -50);
    set_x(47, -13);
    set_x(48, -94);
    set_x(49, -81);
    set_x(50, 91);
    set_x(51, 39);
    set_x(52, -28);
    set_x(53, 85);
    set_x(54, -20);
    set_x(55, -49);
    set_x(56, 58);
    set_x(57, -122);
    set_x(58, 4);
    set_x(59, -45);
    set_x(60, -36);
    set_x(61, -26);
    set_x(62, -32);
    set_x(63, -10);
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
    set_x(0, 120);
    set_x(1, 4);
    set_x(2, 68);
    set_x(3, -122);
    set_x(4, 66);
    set_x(5, -7);
    set_x(6, 40);
    set_x(7, 22);
    set_x(8, -89);
    set_x(9, -110);
    set_x(10, -19);
    set_x(11, 13);
    set_x(12, 119);
    set_x(13, -29);
    set_x(14, 24);
    set_x(15, -66);
    set_x(16, 123);
    set_x(17, -11);
    set_x(18, 105);
    set_x(19, 104);
    set_x(20, -84);
    set_x(21, -44);
    set_x(22, -60);
    set_x(23, -58);
    set_x(24, 110);
    set_x(25, 112);
    set_x(26, 13);
    set_x(27, -93);
    set_x(28, 90);
    set_x(29, -79);
    set_x(30, 84);
    set_x(31, 68);
    set_x(32, -76);
    set_x(33, -103);
    set_x(34, -115);
    set_x(35, 12);
    set_x(36, 95);
    set_x(37, -90);
    set_x(38, -86);
    set_x(39, 49);
    set_x(40, -13);
    set_x(41, -70);
    set_x(42, -6);
    set_x(43, 7);
    set_x(44, 20);
    set_x(45, -37);
    set_x(46, -29);
    set_x(47, 81);
    set_x(48, -122);
    set_x(49, -62);
    set_x(50, 62);
    set_x(51, 105);
    set_x(52, 108);
    set_x(53, 107);
    set_x(54, -40);
    set_x(55, 98);
    set_x(56, 121);
    set_x(57, -50);
    set_x(58, 48);
    set_x(59, -3);
    set_x(60, -124);
    set_x(61, 0);
    set_x(62, 31);
    set_x(63, 0);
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
    set_x(0, -63);
    set_x(1, 67);
    set_x(2, 53);
    set_x(3, -54);
    set_x(4, 99);
    set_x(5, 10);
    set_x(6, 9);
    set_x(7, -115);
    set_x(8, -42);
    set_x(9, 16);
    set_x(10, -83);
    set_x(11, -125);
    set_x(12, -69);
    set_x(13, -103);
    set_x(14, 66);
    set_x(15, -12);
    set_x(16, 19);
    set_x(17, 2);
    set_x(18, -79);
    set_x(19, 59);
    set_x(20, 5);
    set_x(21, 1);
    set_x(22, 61);
    set_x(23, 93);
    set_x(24, -62);
    set_x(25, 4);
    set_x(26, 85);
    set_x(27, -52);
    set_x(28, 66);
    set_x(29, 4);
    set_x(30, -92);
    set_x(31, -116);
    set_x(32, -45);
    set_x(33, 91);
    set_x(34, 43);
    set_x(35, -76);
    set_x(36, 101);
    set_x(37, 125);
    set_x(38, -127);
    set_x(39, -107);
    set_x(40, 43);
    set_x(41, -66);
    set_x(42, -117);
    set_x(43, -79);
    set_x(44, -118);
    set_x(45, -19);
    set_x(46, -71);
    set_x(47, -16);
    set_x(48, -48);
    set_x(49, -112);
    set_x(50, -28);
    set_x(51, 0);
    set_x(52, 23);
    set_x(53, -106);
    set_x(54, 77);
    set_x(55, -124);
    set_x(56, 106);
    set_x(57, -41);
    set_x(58, 24);
    set_x(59, -15);
    set_x(60, 21);
    set_x(61, 118);
    set_x(62, -22);
    set_x(63, 0);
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
    set_x(0, -29);
    set_x(1, 82);
    set_x(2, -67);
    set_x(3, -52);
    set_x(4, -88);
    set_x(5, 105);
    set_x(6, 65);
    set_x(7, -73);
    set_x(8, 44);
    set_x(9, -8);
    set_x(10, 81);
    set_x(11, 118);
    set_x(12, 114);
    set_x(13, 36);
    set_x(14, -94);
    set_x(15, 2);
    set_x(16, -109);
    set_x(17, 76);
    set_x(18, -36);
    set_x(19, 29);
    set_x(20, -69);
    set_x(21, -59);
    set_x(22, 114);
    set_x(23, 80);
    set_x(24, -123);
    set_x(25, 35);
    set_x(26, -30);
    set_x(27, 102);
    set_x(28, 55);
    set_x(29, 122);
    set_x(30, -100);
    set_x(31, -75);
    set_x(32, 60);
    set_x(33, -100);
    set_x(34, 68);
    set_x(35, 15);
    set_x(36, -13);
    set_x(37, -60);
    set_x(38, 28);
    set_x(39, 106);
    set_x(40, -36);
    set_x(41, 36);
    set_x(42, -36);
    set_x(43, -36);
    set_x(44, -28);
    set_x(45, -75);
    set_x(46, 67);
    set_x(47, 69);
    set_x(48, -100);
    set_x(49, -51);
    set_x(50, -92);
    set_x(51, 85);
    set_x(52, -42);
    set_x(53, 35);
    set_x(54, -2);
    set_x(55, -108);
    set_x(56, 67);
    set_x(57, -67);
    set_x(58, 110);
    set_x(59, 20);
    set_x(60, -26);
    set_x(61, 4);
    set_x(62, -109);
    set_x(63, -100);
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
    set_x(0, 106);
    set_x(1, -88);
    set_x(2, 13);
    set_x(3, 28);
    set_x(4, -55);
    set_x(5, 47);
    set_x(6, -2);
    set_x(7, -75);
    set_x(8, 91);
    set_x(9, -106);
    set_x(10, 96);
    set_x(11, 68);
    set_x(12, 35);
    set_x(13, 65);
    set_x(14, -46);
    set_x(15, -5);
    set_x(16, 90);
    set_x(17, -16);
    set_x(18, 68);
    set_x(19, 107);
    set_x(20, 94);
    set_x(21, -38);
    set_x(22, -107);
    set_x(23, 83);
    set_x(24, -111);
    set_x(25, -85);
    set_x(26, 78);
    set_x(27, -123);
    set_x(28, -67);
    set_x(29, 45);
    set_x(30, -35);
    set_x(31, 27);
    set_x(32, 37);
    set_x(33, -17);
    set_x(34, 117);
    set_x(35, -105);
    set_x(36, -85);
    set_x(37, 17);
    set_x(38, -19);
    set_x(39, -72);
    set_x(40, 53);
    set_x(41, -93);
    set_x(42, -4);
    set_x(43, 14);
    set_x(44, -38);
    set_x(45, 111);
    set_x(46, 39);
    set_x(47, -82);
    set_x(48, 106);
    set_x(49, 3);
    set_x(50, -77);
    set_x(51, 89);
    set_x(52, 104);
    set_x(53, 10);
    set_x(54, 29);
    set_x(55, -114);
    set_x(56, 116);
    set_x(57, 15);
    set_x(58, -127);
    set_x(59, 3);
    set_x(60, 120);
    set_x(61, -72);
    set_x(62, -93);
    set_x(63, 95);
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
    set_x(0, 98);
    set_x(1, -73);
    set_x(2, -94);
    set_x(3, -56);
    set_x(4, -41);
    set_x(5, 6);
    set_x(6, 91);
    set_x(7, -15);
    set_x(8, 85);
    set_x(9, 13);
    set_x(10, 44);
    set_x(11, -87);
    set_x(12, -52);
    set_x(13, -114);
    set_x(14, -42);
    set_x(15, 34);
    set_x(16, -14);
    set_x(17, 45);
    set_x(18, -52);
    set_x(19, 100);
    set_x(20, 23);
    set_x(21, 25);
    set_x(22, 78);
    set_x(23, 33);
    set_x(24, 49);
    set_x(25, -116);
    set_x(26, -101);
    set_x(27, -66);
    set_x(28, 119);
    set_x(29, -49);
    set_x(30, -13);
    set_x(31, 109);
    set_x(32, 124);
    set_x(33, 51);
    set_x(34, -115);
    set_x(35, -31);
    set_x(36, 12);
    set_x(37, -7);
    set_x(38, -5);
    set_x(39, 64);
    set_x(40, -10);
    set_x(41, 83);
    set_x(42, -83);
    set_x(43, 62);
    set_x(44, -78);
    set_x(45, 20);
    set_x(46, 21);
    set_x(47, 29);
    set_x(48, -111);
    set_x(49, -14);
    set_x(50, -69);
    set_x(51, -69);
    set_x(52, 48);
    set_x(53, 34);
    set_x(54, 113);
    set_x(55, 40);
    set_x(56, 49);
    set_x(57, -71);
    set_x(58, 33);
    set_x(59, 23);
    set_x(60, -30);
    set_x(61, -42);
    set_x(62, -101);
    set_x(63, -18);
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
    set_x(0, 44);
    set_x(1, -6);
    set_x(2, -1);
    set_x(3, -34);
    set_x(4, -27);
    set_x(5, 54);
    set_x(6, -39);
    set_x(7, 76);
    set_x(8, 113);
    set_x(9, 73);
    set_x(10, -98);
    set_x(11, -73);
    set_x(12, -14);
    set_x(13, 122);
    set_x(14, -101);
    set_x(15, -3);
    set_x(16, -61);
    set_x(17, -123);
    set_x(18, -42);
    set_x(19, -100);
    set_x(20, 80);
    set_x(21, -74);
    set_x(22, 96);
    set_x(23, 65);
    set_x(24, 21);
    set_x(25, -27);
    set_x(26, 28);
    set_x(27, -94);
    set_x(28, -102);
    set_x(29, -96);
    set_x(30, -27);
    set_x(31, -71);
    set_x(32, -69);
    set_x(33, -21);
    set_x(34, 119);
    set_x(35, -39);
    set_x(36, 44);
    set_x(37, 4);
    set_x(38, 68);
    set_x(39, 90);
    set_x(40, 96);
    set_x(41, -116);
    set_x(42, 96);
    set_x(43, 5);
    set_x(44, -27);
    set_x(45, -123);
    set_x(46, 114);
    set_x(47, 61);
    set_x(48, -114);
    set_x(49, 52);
    set_x(50, 56);
    set_x(51, -93);
    set_x(52, -115);
    set_x(53, -68);
    set_x(54, -79);
    set_x(55, -37);
    set_x(56, -20);
    set_x(57, -72);
    set_x(58, -83);
    set_x(59, -71);
    set_x(60, -9);
    set_x(61, 72);
    set_x(62, -65);
    set_x(63, -94);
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
    set_x(1, 101);
    set_x(2, -123);
    set_x(3, -15);
    set_x(4, -87);
    set_x(5, 20);
    set_x(6, 119);
    set_x(7, -86);
    set_x(8, -100);
    set_x(9, -8);
    set_x(10, 40);
    set_x(11, -13);
    set_x(12, -63);
    set_x(13, -60);
    set_x(14, 14);
    set_x(15, 88);
    set_x(16, 66);
    set_x(17, 34);
    set_x(18, -125);
    set_x(19, -95);
    set_x(20, 42);
    set_x(21, 7);
    set_x(22, 27);
    set_x(23, -13);
    set_x(24, 19);
    set_x(25, 108);
    set_x(26, 93);
    set_x(27, -68);
    set_x(28, 85);
    set_x(29, 0);
    set_x(30, -34);
    set_x(31, 53);
    set_x(32, 70);
    set_x(33, 46);
    set_x(34, 126);
    set_x(35, -64);
    set_x(36, 86);
    set_x(37, 76);
    set_x(38, -22);
    set_x(39, -121);
    set_x(40, -98);
    set_x(41, 6);
    set_x(42, 124);
    set_x(43, 72);
    set_x(44, 125);
    set_x(45, -59);
    set_x(46, -7);
    set_x(47, -17);
    set_x(48, 79);
    set_x(49, -112);
    set_x(50, -128);
    set_x(51, 58);
    set_x(52, 54);
    set_x(53, 34);
    set_x(54, 23);
    set_x(55, -102);
    set_x(56, 51);
    set_x(57, 39);
    set_x(58, 33);
    set_x(59, -93);
    set_x(60, -1);
    set_x(61, 7);
    set_x(62, -56);
    set_x(63, 114);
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
    set_x(0, 33);
    set_x(1, -108);
    set_x(2, -127);
    set_x(3, -18);
    set_x(4, 9);
    set_x(5, 67);
    set_x(6, -50);
    set_x(7, -34);
    set_x(8, -54);
    set_x(9, -107);
    set_x(10, 39);
    set_x(11, 8);
    set_x(12, -44);
    set_x(13, 37);
    set_x(14, 3);
    set_x(15, -75);
    set_x(16, -104);
    set_x(17, 117);
    set_x(18, 62);
    set_x(19, -91);
    set_x(20, 71);
    set_x(21, -61);
    set_x(22, -59);
    set_x(23, -5);
    set_x(24, -54);
    set_x(25, -95);
    set_x(26, 118);
    set_x(27, 36);
    set_x(28, -105);
    set_x(29, -94);
    set_x(30, -120);
    set_x(31, -54);
    set_x(32, -69);
    set_x(33, -69);
    set_x(34, -71);
    set_x(35, 57);
    set_x(36, 11);
    set_x(37, -105);
    set_x(38, -42);
    set_x(39, 36);
    set_x(40, -48);
    set_x(41, 113);
    set_x(42, -23);
    set_x(43, -55);
    set_x(44, 40);
    set_x(45, 81);
    set_x(46, 4);
    set_x(47, -51);
    set_x(48, 69);
    set_x(49, 8);
    set_x(50, 47);
    set_x(51, 50);
    set_x(52, -33);
    set_x(53, 81);
    set_x(54, -60);
    set_x(55, 125);
    set_x(56, -111);
    set_x(57, 29);
    set_x(58, 81);
    set_x(59, -42);
    set_x(60, -49);
    set_x(61, -56);
    set_x(62, -11);
    set_x(63, 67);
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
    set_x(0, 77);
    set_x(1, -66);
    set_x(2, -70);
    set_x(3, 13);
    set_x(4, -43);
    set_x(5, -33);
    set_x(6, 87);
    set_x(7, 32);
    set_x(8, 29);
    set_x(9, -71);
    set_x(10, 126);
    set_x(11, 71);
    set_x(12, 91);
    set_x(13, 111);
    set_x(14, 97);
    set_x(15, 118);
    set_x(16, 69);
    set_x(17, 26);
    set_x(18, -121);
    set_x(19, 63);
    set_x(20, -103);
    set_x(21, -52);
    set_x(22, -91);
    set_x(23, 57);
    set_x(24, 57);
    set_x(25, -25);
    set_x(26, -85);
    set_x(27, -47);
    set_x(28, -21);
    set_x(29, -76);
    set_x(30, 56);
    set_x(31, -14);
    set_x(32, 94);
    set_x(33, -12);
    set_x(34, -26);
    set_x(35, 14);
    set_x(36, 39);
    set_x(37, -57);
    set_x(38, -13);
    set_x(39, 42);
    set_x(40, -117);
    set_x(41, -115);
    set_x(42, 113);
    set_x(43, 120);
    set_x(44, 75);
    set_x(45, -67);
    set_x(46, 35);
    set_x(47, -86);
    set_x(48, -82);
    set_x(49, -29);
    set_x(50, -7);
    set_x(51, -81);
    set_x(52, -10);
    set_x(53, -48);
    set_x(54, 22);
    set_x(55, -15);
    set_x(56, 39);
    set_x(57, 14);
    set_x(58, -59);
    set_x(59, -69);
    set_x(60, 75);
    set_x(61, -49);
    set_x(62, -119);
    set_x(63, 65);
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
    set_x(0, 16);
    set_x(1, 126);
    set_x(2, 36);
    set_x(3, 29);
    set_x(4, -47);
    set_x(5, -125);
    set_x(6, 46);
    set_x(7, -110);
    set_x(8, 102);
    set_x(9, 114);
    set_x(10, 39);
    set_x(11, -43);
    set_x(12, -84);
    set_x(13, -106);
    set_x(14, -103);
    set_x(15, 117);
    set_x(16, -71);
    set_x(17, 64);
    set_x(18, -38);
    set_x(19, 58);
    set_x(20, -36);
    set_x(21, 56);
    set_x(22, -84);
    set_x(23, -74);
    set_x(24, 53);
    set_x(25, -12);
    set_x(26, 27);
    set_x(27, -121);
    set_x(28, -68);
    set_x(29, -128);
    set_x(30, 33);
    set_x(31, -106);
    set_x(32, -98);
    set_x(33, -27);
    set_x(34, -70);
    set_x(35, -27);
    set_x(36, 26);
    set_x(37, -103);
    set_x(38, 69);
    set_x(39, -27);
    set_x(40, 92);
    set_x(41, -91);
    set_x(42, -37);
    set_x(43, 125);
    set_x(44, 2);
    set_x(45, 31);
    set_x(46, -5);
    set_x(47, -13);
    set_x(48, -69);
    set_x(49, 73);
    set_x(50, 42);
    set_x(51, 75);
    set_x(52, -3);
    set_x(53, -120);
    set_x(54, -63);
    set_x(55, 13);
    set_x(56, 2);
    set_x(57, 51);
    set_x(58, 13);
    set_x(59, -28);
    set_x(60, -101);
    set_x(61, -9);
    set_x(62, -118);
    set_x(63, 76);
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
    set_x(0, 52);
    set_x(1, -86);
    set_x(2, 98);
    set_x(3, -81);
    set_x(4, 64);
    set_x(5, -47);
    set_x(6, -66);
    set_x(7, -39);
    set_x(8, 53);
    set_x(9, 4);
    set_x(10, 21);
    set_x(11, 105);
    set_x(12, -3);
    set_x(13, 77);
    set_x(14, 4);
    set_x(15, -104);
    set_x(16, -50);
    set_x(17, -8);
    set_x(18, -30);
    set_x(19, 26);
    set_x(20, 52);
    set_x(21, 25);
    set_x(22, -8);
    set_x(23, -22);
    set_x(24, 44);
    set_x(25, -99);
    set_x(26, -23);
    set_x(27, 83);
    set_x(28, -127);
    set_x(29, -45);
    set_x(30, -15);
    set_x(31, -104);
    set_x(32, -104);
    set_x(33, -88);
    set_x(34, -14);
    set_x(35, 124);
    set_x(36, -22);
    set_x(37, 13);
    set_x(38, -86);
    set_x(39, -116);
    set_x(40, -15);
    set_x(41, -75);
    set_x(42, -71);
    set_x(43, -88);
    set_x(44, -128);
    set_x(45, 22);
    set_x(46, 79);
    set_x(47, -68);
    set_x(48, -7);
    set_x(49, 17);
    set_x(50, 66);
    set_x(51, -88);
    set_x(52, 49);
    set_x(53, -15);
    set_x(54, -70);
    set_x(55, 51);
    set_x(56, -89);
    set_x(57, 121);
    set_x(58, -112);
    set_x(59, -31);
    set_x(60, 21);
    set_x(61, -45);
    set_x(62, 110);
    set_x(63, 39);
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
    set_x(0, -21);
    set_x(1, -110);
    set_x(2, 16);
    set_x(3, 9);
    set_x(4, -55);
    set_x(5, 39);
    set_x(6, 0);
    set_x(7, 83);
    set_x(8, 81);
    set_x(9, -18);
    set_x(10, 3);
    set_x(11, -121);
    set_x(12, -102);
    set_x(13, 13);
    set_x(14, -19);
    set_x(15, -68);
    set_x(16, -66);
    set_x(17, 90);
    set_x(18, 126);
    set_x(19, 88);
    set_x(20, 95);
    set_x(21, 44);
    set_x(22, 123);
    set_x(23, -93);
    set_x(24, 49);
    set_x(25, -1);
    set_x(26, -105);
    set_x(27, -42);
    set_x(28, -109);
    set_x(29, 75);
    set_x(30, 38);
    set_x(31, -48);
    set_x(32, -42);
    set_x(33, 81);
    set_x(34, 79);
    set_x(35, 123);
    set_x(36, 14);
    set_x(37, 82);
    set_x(38, -54);
    set_x(39, -99);
    set_x(40, 39);
    set_x(41, 5);
    set_x(42, 108);
    set_x(43, -68);
    set_x(44, -94);
    set_x(45, -36);
    set_x(46, -85);
    set_x(47, -115);
    set_x(48, -93);
    set_x(49, -30);
    set_x(50, 92);
    set_x(51, -76);
    set_x(52, -62);
    set_x(53, -107);
    set_x(54, -34);
    set_x(55, -95);
    set_x(56, 58);
    set_x(57, 18);
    set_x(58, 83);
    set_x(59, -45);
    set_x(60, -114);
    set_x(61, -56);
    set_x(62, 5);
    set_x(63, 77);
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
    set_x(0, -5);
    set_x(1, -78);
    set_x(2, -114);
    set_x(3, -54);
    set_x(4, 85);
    set_x(5, -45);
    set_x(6, 3);
    set_x(7, 75);
    set_x(8, 5);
    set_x(9, -1);
    set_x(10, -44);
    set_x(11, -127);
    set_x(12, 29);
    set_x(13, 40);
    set_x(14, 90);
    set_x(15, 98);
    set_x(16, 47);
    set_x(17, -88);
    set_x(18, -17);
    set_x(19, -126);
    set_x(20, -53);
    set_x(21, -76);
    set_x(22, 96);
    set_x(23, 76);
    set_x(24, -65);
    set_x(25, 35);
    set_x(26, -67);
    set_x(27, 82);
    set_x(28, 56);
    set_x(29, 55);
    set_x(30, -72);
    set_x(31, -19);
    set_x(32, 41);
    set_x(33, 95);
    set_x(34, 96);
    set_x(35, -51);
    set_x(36, -67);
    set_x(37, -77);
    set_x(38, -44);
    set_x(39, 54);
    set_x(40, -25);
    set_x(41, -30);
    set_x(42, 3);
    set_x(43, -4);
    set_x(44, -115);
    set_x(45, -115);
    set_x(46, 69);
    set_x(47, -90);
    set_x(48, -104);
    set_x(49, -6);
    set_x(50, -59);
    set_x(51, 40);
    set_x(52, 45);
    set_x(53, -122);
    set_x(54, 25);
    set_x(55, 118);
    set_x(56, 18);
    set_x(57, -41);
    set_x(58, 80);
    set_x(59, 42);
    set_x(60, -60);
    set_x(61, -102);
    set_x(62, 10);
    set_x(63, -92);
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
    set_x(0, -124);
    set_x(1, -46);
    set_x(2, -93);
    set_x(3, -21);
    set_x(4, -37);
    set_x(5, -2);
    set_x(6, 35);
    set_x(7, 50);
    set_x(8, 127);
    set_x(9, 11);
    set_x(10, 118);
    set_x(11, 97);
    set_x(12, -66);
    set_x(13, 72);
    set_x(14, 105);
    set_x(15, 76);
    set_x(16, 108);
    set_x(17, -109);
    set_x(18, -96);
    set_x(19, -59);
    set_x(20, 107);
    set_x(21, 53);
    set_x(22, -40);
    set_x(23, -103);
    set_x(24, -46);
    set_x(25, 71);
    set_x(26, -2);
    set_x(27, -77);
    set_x(28, 70);
    set_x(29, 73);
    set_x(30, 24);
    set_x(31, -73);
    set_x(32, 101);
    set_x(33, 108);
    set_x(34, -44);
    set_x(35, 21);
    set_x(36, -75);
    set_x(37, -38);
    set_x(38, -55);
    set_x(39, -74);
    set_x(40, 24);
    set_x(41, -38);
    set_x(42, 20);
    set_x(43, 38);
    set_x(44, -40);
    set_x(45, 10);
    set_x(46, 60);
    set_x(47, 19);
    set_x(48, -114);
    set_x(49, -19);
    set_x(50, -35);
    set_x(51, -98);
    set_x(52, 108);
    set_x(53, 114);
    set_x(54, -83);
    set_x(55, 63);
    set_x(56, 17);
    set_x(57, -35);
    set_x(58, 111);
    set_x(59, -114);
    set_x(60, 86);
    set_x(61, -76);
    set_x(62, -2);
    set_x(63, -50);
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
    set_x(1, -81);
    set_x(2, -84);
    set_x(3, 99);
    set_x(4, -19);
    set_x(5, 100);
    set_x(6, -42);
    set_x(7, 81);
    set_x(8, 14);
    set_x(9, -51);
    set_x(10, -25);
    set_x(11, 120);
    set_x(12, 108);
    set_x(13, -37);
    set_x(14, -51);
    set_x(15, -120);
    set_x(16, 5);
    set_x(17, 3);
    set_x(18, 49);
    set_x(19, 31);
    set_x(20, 76);
    set_x(21, -63);
    set_x(22, -67);
    set_x(23, -88);
    set_x(24, -18);
    set_x(25, -14);
    set_x(26, 17);
    set_x(27, 4);
    set_x(28, 47);
    set_x(29, -111);
    set_x(30, -46);
    set_x(31, -52);
    set_x(32, -109);
    set_x(33, 19);
    set_x(34, 88);
    set_x(35, 17);
    set_x(36, -20);
    set_x(37, 51);
    set_x(38, 31);
    set_x(39, 46);
    set_x(40, -80);
    set_x(41, 73);
    set_x(42, -12);
    set_x(43, 12);
    set_x(44, 111);
    set_x(45, 38);
    set_x(46, 87);
    set_x(47, 95);
    set_x(48, 18);
    set_x(49, -43);
    set_x(50, 76);
    set_x(51, 90);
    set_x(52, -89);
    set_x(53, 37);
    set_x(54, 18);
    set_x(55, 47);
    set_x(56, -5);
    set_x(57, -118);
    set_x(58, -68);
    set_x(59, 88);
    set_x(60, -74);
    set_x(61, -22);
    set_x(62, 31);
    set_x(63, 81);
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
    set_x(0, 44);
    set_x(1, -14);
    set_x(2, -13);
    set_x(3, 52);
    set_x(4, -8);
    set_x(5, 82);
    set_x(6, 3);
    set_x(7, 32);
    set_x(8, -44);
    set_x(9, -18);
    set_x(10, -48);
    set_x(11, -22);
    set_x(12, -68);
    set_x(13, -8);
    set_x(14, -85);
    set_x(15, 112);
    set_x(16, -114);
    set_x(17, -32);
    set_x(18, 31);
    set_x(19, 115);
    set_x(20, 113);
    set_x(21, 82);
    set_x(22, 56);
    set_x(23, 11);
    set_x(24, 44);
    set_x(25, -114);
    set_x(26, 42);
    set_x(27, 85);
    set_x(28, -28);
    set_x(29, -60);
    set_x(30, 35);
    set_x(31, -16);
    set_x(32, -80);
    set_x(33, 5);
    set_x(34, 119);
    set_x(35, -115);
    set_x(36, 93);
    set_x(37, 119);
    set_x(38, -21);
    set_x(39, 77);
    set_x(40, 34);
    set_x(41, 29);
    set_x(42, 45);
    set_x(43, -61);
    set_x(44, 58);
    set_x(45, 6);
    set_x(46, -42);
    set_x(47, 61);
    set_x(48, -11);
    set_x(49, -93);
    set_x(50, 87);
    set_x(51, -83);
    set_x(52, 56);
    set_x(53, -81);
    set_x(54, -76);
    set_x(55, -45);
    set_x(56, 9);
    set_x(57, -52);
    set_x(58, -84);
    set_x(59, 65);
    set_x(60, -120);
    set_x(61, -63);
    set_x(62, -27);
    set_x(63, 17);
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
    set_x(0, 20);
    set_x(1, -19);
    set_x(2, 13);
    set_x(3, 62);
    set_x(4, -116);
    set_x(5, -108);
    set_x(6, -35);
    set_x(7, -104);
    set_x(8, -66);
    set_x(9, -114);
    set_x(10, 31);
    set_x(11, -73);
    set_x(12, -58);
    set_x(13, -28);
    set_x(14, 10);
    set_x(15, 14);
    set_x(16, 4);
    set_x(17, 11);
    set_x(18, -119);
    set_x(19, 65);
    set_x(20, -19);
    set_x(21, -31);
    set_x(22, 46);
    set_x(23, -42);
    set_x(24, -99);
    set_x(25, 78);
    set_x(26, 25);
    set_x(27, -79);
    set_x(28, -117);
    set_x(29, 68);
    set_x(30, 34);
    set_x(31, 5);
    set_x(32, -85);
    set_x(33, 66);
    set_x(34, 30);
    set_x(35, -36);
    set_x(36, 84);
    set_x(37, -58);
    set_x(38, 13);
    set_x(39, -95);
    set_x(40, -87);
    set_x(41, 78);
    set_x(42, 38);
    set_x(43, 102);
    set_x(44, -8);
    set_x(45, 105);
    set_x(46, -34);
    set_x(47, -46);
    set_x(48, -70);
    set_x(49, 91);
    set_x(50, -35);
    set_x(51, 119);
    set_x(52, -97);
    set_x(53, 91);
    set_x(54, 9);
    set_x(55, -52);
    set_x(56, 1);
    set_x(57, -9);
    set_x(58, 122);
    set_x(59, 110);
    set_x(60, -29);
    set_x(61, -46);
    set_x(62, 92);
    set_x(63, 50);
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
    set_x(0, -80);
    set_x(1, -20);
    set_x(2, -115);
    set_x(3, -1);
    set_x(4, -96);
    set_x(5, 24);
    set_x(6, -40);
    set_x(7, -77);
    set_x(8, 69);
    set_x(9, 44);
    set_x(10, -29);
    set_x(11, -40);
    set_x(12, 116);
    set_x(13, 27);
    set_x(14, 73);
    set_x(15, -44);
    set_x(16, 114);
    set_x(17, 103);
    set_x(18, -81);
    set_x(19, -56);
    set_x(20, -69);
    set_x(21, 70);
    set_x(22, -14);
    set_x(23, -109);
    set_x(24, -80);
    set_x(25, -20);
    set_x(26, -66);
    set_x(27, 15);
    set_x(28, 23);
    set_x(29, -6);
    set_x(30, 79);
    set_x(31, -119);
    set_x(32, 14);
    set_x(33, 125);
    set_x(34, 102);
    set_x(35, 28);
    set_x(36, 62);
    set_x(37, 22);
    set_x(38, 21);
    set_x(39, -118);
    set_x(40, -61);
    set_x(41, 89);
    set_x(42, 18);
    set_x(43, 39);
    set_x(44, 117);
    set_x(45, 13);
    set_x(46, 38);
    set_x(47, 96);
    set_x(48, 72);
    set_x(49, 82);
    set_x(50, 3);
    set_x(51, -64);
    set_x(52, 41);
    set_x(53, 126);
    set_x(54, 64);
    set_x(55, 6);
    set_x(56, -81);
    set_x(57, 75);
    set_x(58, 13);
    set_x(59, 75);
    set_x(60, 9);
    set_x(61, -90);
    set_x(62, -8);
    set_x(63, -79);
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
    set_x(0, 31);
    set_x(1, -126);
    set_x(2, 16);
    set_x(3, 127);
    set_x(4, -39);
    set_x(5, 81);
    set_x(6, 17);
    set_x(7, -126);
    set_x(8, 28);
    set_x(9, -126);
    set_x(10, -62);
    set_x(11, 63);
    set_x(12, -60);
    set_x(13, -51);
    set_x(14, 94);
    set_x(15, -45);
    set_x(16, -33);
    set_x(17, 58);
    set_x(18, -17);
    set_x(19, 6);
    set_x(20, -105);
    set_x(21, 62);
    set_x(22, -18);
    set_x(23, -73);
    set_x(24, -94);
    set_x(25, 12);
    set_x(26, -16);
    set_x(27, -68);
    set_x(28, 40);
    set_x(29, 90);
    set_x(30, -58);
    set_x(31, 108);
    set_x(32, 116);
    set_x(33, 34);
    set_x(34, 39);
    set_x(35, 42);
    set_x(36, 24);
    set_x(37, -121);
    set_x(38, 0);
    set_x(39, 37);
    set_x(40, 105);
    set_x(41, -22);
    set_x(42, -127);
    set_x(43, 9);
    set_x(44, -88);
    set_x(45, 79);
    set_x(46, -124);
    set_x(47, -4);
    set_x(48, 94);
    set_x(49, 58);
    set_x(50, -26);
    set_x(51, -8);
    set_x(52, -66);
    set_x(53, -126);
    set_x(54, -95);
    set_x(55, 5);
    set_x(56, -17);
    set_x(57, -39);
    set_x(58, -48);
    set_x(59, 83);
    set_x(60, -46);
    set_x(61, -8);
    set_x(62, -92);
    set_x(63, -5);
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
    set_x(0, -52);
    set_x(1, -106);
    set_x(2, 49);
    set_x(3, 36);
    set_x(4, 97);
    set_x(5, 86);
    set_x(6, 104);
    set_x(7, -64);
    set_x(8, 108);
    set_x(9, 25);
    set_x(10, -34);
    set_x(11, -12);
    set_x(12, 112);
    set_x(13, 35);
    set_x(14, 50);
    set_x(15, 101);
    set_x(16, 30);
    set_x(17, -127);
    set_x(18, -85);
    set_x(19, -29);
    set_x(20, -36);
    set_x(21, 55);
    set_x(22, -67);
    set_x(23, -89);
    set_x(24, -105);
    set_x(25, 106);
    set_x(26, 29);
    set_x(27, -63);
    set_x(28, 62);
    set_x(29, 110);
    set_x(30, 12);
    set_x(31, -64);
    set_x(32, 100);
    set_x(33, -106);
    set_x(34, -92);
    set_x(35, 62);
    set_x(36, 44);
    set_x(37, -52);
    set_x(38, 105);
    set_x(39, 123);
    set_x(40, 63);
    set_x(41, -81);
    set_x(42, -96);
    set_x(43, -26);
    set_x(44, 21);
    set_x(45, -108);
    set_x(46, -113);
    set_x(47, -9);
    set_x(48, 21);
    set_x(49, 63);
    set_x(50, -40);
    set_x(51, -69);
    set_x(52, -124);
    set_x(53, -15);
    set_x(54, -66);
    set_x(55, -66);
    set_x(56, 85);
    set_x(57, -99);
    set_x(58, 41);
    set_x(59, 90);
    set_x(60, -26);
    set_x(61, 43);
    set_x(62, -106);
    set_x(63, 16);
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
    set_x(0, -71);
    set_x(1, -37);
    set_x(2, 35);
    set_x(3, 1);
    set_x(4, -51);
    set_x(5, -99);
    set_x(6, -111);
    set_x(7, -112);
    set_x(8, 83);
    set_x(9, 109);
    set_x(10, -15);
    set_x(11, 17);
    set_x(12, -75);
    set_x(13, -31);
    set_x(14, -56);
    set_x(15, -93);
    set_x(16, 120);
    set_x(17, -16);
    set_x(18, -61);
    set_x(19, -79);
    set_x(20, -111);
    set_x(21, 108);
    set_x(22, 70);
    set_x(23, 120);
    set_x(24, 45);
    set_x(25, 24);
    set_x(26, -85);
    set_x(27, -8);
    set_x(28, -58);
    set_x(29, -7);
    set_x(30, -113);
    set_x(31, -64);
    set_x(32, -8);
    set_x(33, -90);
    set_x(34, 118);
    set_x(35, -111);
    set_x(36, -56);
    set_x(37, -35);
    set_x(38, -47);
    set_x(39, -85);
    set_x(40, 93);
    set_x(41, -24);
    set_x(42, -91);
    set_x(43, -104);
    set_x(44, 90);
    set_x(45, -66);
    set_x(46, -97);
    set_x(47, 124);
    set_x(48, -9);
    set_x(49, -10);
    set_x(50, -121);
    set_x(51, -34);
    set_x(52, -23);
    set_x(53, 66);
    set_x(54, 106);
    set_x(55, 39);
    set_x(56, 27);
    set_x(57, 18);
    set_x(58, 19);
    set_x(59, -10);
    set_x(60, 95);
    set_x(61, -25);
    set_x(62, 89);
    set_x(63, 101);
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
    set_x(0, 62);
    set_x(1, -92);
    set_x(2, -10);
    set_x(3, -28);
    set_x(4, 21);
    set_x(5, -51);
    set_x(6, 113);
    set_x(7, -91);
    set_x(8, -23);
    set_x(9, 116);
    set_x(10, 5);
    set_x(11, -43);
    set_x(12, 73);
    set_x(13, -101);
    set_x(14, -36);
    set_x(15, 9);
    set_x(16, -128);
    set_x(17, -16);
    set_x(18, -54);
    set_x(19, -89);
    set_x(20, 6);
    set_x(21, -128);
    set_x(22, -14);
    set_x(23, -67);
    set_x(24, -118);
    set_x(25, -116);
    set_x(26, -26);
    set_x(27, -40);
    set_x(28, -77);
    set_x(29, 22);
    set_x(30, -40);
    set_x(31, -127);
    set_x(32, 22);
    set_x(33, 109);
    set_x(34, 23);
    set_x(35, 116);
    set_x(36, -122);
    set_x(37, -26);
    set_x(38, -16);
    set_x(39, -79);
    set_x(40, -116);
    set_x(41, -40);
    set_x(42, -8);
    set_x(43, -83);
    set_x(44, 69);
    set_x(45, -21);
    set_x(46, 66);
    set_x(47, 47);
    set_x(48, -32);
    set_x(49, 92);
    set_x(50, 75);
    set_x(51, 2);
    set_x(52, 85);
    set_x(53, -77);
    set_x(54, 32);
    set_x(55, -41);
    set_x(56, -47);
    set_x(57, 31);
    set_x(58, 79);
    set_x(59, 57);
    set_x(60, -60);
    set_x(61, -85);
    set_x(62, 101);
    set_x(63, -59);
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
    set_x(0, -39);
    set_x(1, 0);
    set_x(2, -127);
    set_x(3, 66);
    set_x(4, 102);
    set_x(5, 2);
    set_x(6, 125);
    set_x(7, 64);
    set_x(8, 73);
    set_x(9, -40);
    set_x(10, 21);
    set_x(11, -84);
    set_x(12, -25);
    set_x(13, -38);
    set_x(14, -23);
    set_x(15, 41);
    set_x(16, 19);
    set_x(17, 63);
    set_x(18, 23);
    set_x(19, -26);
    set_x(20, -23);
    set_x(21, 88);
    set_x(22, 93);
    set_x(23, -58);
    set_x(24, 46);
    set_x(25, -29);
    set_x(26, 126);
    set_x(27, 120);
    set_x(28, 37);
    set_x(29, -123);
    set_x(30, -75);
    set_x(31, -64);
    set_x(32, 74);
    set_x(33, 12);
    set_x(34, -74);
    set_x(35, -111);
    set_x(36, -30);
    set_x(37, 92);
    set_x(38, 5);
    set_x(39, -93);
    set_x(40, 53);
    set_x(41, 57);
    set_x(42, -128);
    set_x(43, -1);
    set_x(44, 5);
    set_x(45, -45);
    set_x(46, -51);
    set_x(47, -102);
    set_x(48, 29);
    set_x(49, -104);
    set_x(50, 19);
    set_x(51, -103);
    set_x(52, 26);
    set_x(53, 90);
    set_x(54, -105);
    set_x(55, -55);
    set_x(56, 34);
    set_x(57, 66);
    set_x(58, 78);
    set_x(59, 68);
    set_x(60, 106);
    set_x(61, 23);
    set_x(62, -126);
    set_x(63, 53);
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
    set_x(0, -85);
    set_x(1, -38);
    set_x(2, -57);
    set_x(3, 100);
    set_x(4, -59);
    set_x(5, -11);
    set_x(6, -110);
    set_x(7, 32);
    set_x(8, -101);
    set_x(9, -119);
    set_x(10, -31);
    set_x(11, 9);
    set_x(12, 124);
    set_x(13, 20);
    set_x(14, -48);
    set_x(15, 69);
    set_x(16, -55);
    set_x(17, 89);
    set_x(18, -116);
    set_x(19, -20);
    set_x(20, 123);
    set_x(21, -12);
    set_x(22, -120);
    set_x(23, 14);
    set_x(24, -73);
    set_x(25, -113);
    set_x(26, 71);
    set_x(27, 10);
    set_x(28, 70);
    set_x(29, -100);
    set_x(30, -81);
    set_x(31, 8);
    set_x(32, -116);
    set_x(33, 7);
    set_x(34, 121);
    set_x(35, 44);
    set_x(36, -29);
    set_x(37, 35);
    set_x(38, -110);
    set_x(39, 121);
    set_x(40, -17);
    set_x(41, -83);
    set_x(42, -2);
    set_x(43, -95);
    set_x(44, -80);
    set_x(45, 40);
    set_x(46, -106);
    set_x(47, -79);
    set_x(48, 75);
    set_x(49, -110);
    set_x(50, 26);
    set_x(51, 72);
    set_x(52, 100);
    set_x(53, -29);
    set_x(54, -125);
    set_x(55, -71);
    set_x(56, -28);
    set_x(57, 110);
    set_x(58, -52);
    set_x(59, 20);
    set_x(60, 20);
    set_x(61, 19);
    set_x(62, -115);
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
    set_x(0, 21);
    set_x(1, 53);
    set_x(2, -72);
    set_x(3, 97);
    set_x(4, -79);
    set_x(5, 108);
    set_x(6, -99);
    set_x(7, -45);
    set_x(8, -108);
    set_x(9, -126);
    set_x(10, -106);
    set_x(11, 19);
    set_x(12, 59);
    set_x(13, -78);
    set_x(14, 97);
    set_x(15, 33);
    set_x(16, 46);
    set_x(17, 110);
    set_x(18, 97);
    set_x(19, 53);
    set_x(20, 106);
    set_x(21, 106);
    set_x(22, 118);
    set_x(23, -28);
    set_x(24, -31);
    set_x(25, 79);
    set_x(26, 3);
    set_x(27, 85);
    set_x(28, -12);
    set_x(29, 87);
    set_x(30, 15);
    set_x(31, 73);
    set_x(32, 24);
    set_x(33, -32);
    set_x(34, 107);
    set_x(35, 66);
    set_x(36, 78);
    set_x(37, 104);
    set_x(38, -100);
    set_x(39, -71);
    set_x(40, -92);
    set_x(41, -115);
    set_x(42, 43);
    set_x(43, 8);
    set_x(44, 40);
    set_x(45, 88);
    set_x(46, -36);
    set_x(47, 104);
    set_x(48, -15);
    set_x(49, 0);
    set_x(50, 24);
    set_x(51, -1);
    set_x(52, 101);
    set_x(53, -126);
    set_x(54, 110);
    set_x(55, -26);
    set_x(56, -36);
    set_x(57, 66);
    set_x(58, -118);
    set_x(59, 26);
    set_x(60, -8);
    set_x(61, -57);
    set_x(62, -21);
    set_x(63, -14);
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
    set_x(0, -94);
    set_x(1, 64);
    set_x(2, -31);
    set_x(3, 115);
    set_x(4, 68);
    set_x(5, 73);
    set_x(6, -59);
    set_x(7, 4);
    set_x(8, 89);
    set_x(9, 5);
    set_x(10, -90);
    set_x(11, -78);
    set_x(12, 77);
    set_x(13, 92);
    set_x(14, 6);
    set_x(15, 54);
    set_x(16, 100);
    set_x(17, -71);
    set_x(18, -126);
    set_x(19, -105);
    set_x(20, 41);
    set_x(21, 120);
    set_x(22, 65);
    set_x(23, 48);
    set_x(24, -2);
    set_x(25, 16);
    set_x(26, 93);
    set_x(27, 24);
    set_x(28, -28);
    set_x(29, -8);
    set_x(30, -72);
    set_x(31, 98);
    set_x(32, 113);
    set_x(33, -15);
    set_x(34, 63);
    set_x(35, -125);
    set_x(36, 120);
    set_x(37, -84);
    set_x(38, 17);
    set_x(39, -24);
    set_x(40, -106);
    set_x(41, -33);
    set_x(42, -5);
    set_x(43, -110);
    set_x(44, 27);
    set_x(45, 109);
    set_x(46, 10);
    set_x(47, 57);
    set_x(48, 57);
    set_x(49, -115);
    set_x(50, -85);
    set_x(51, 43);
    set_x(52, 115);
    set_x(53, 26);
    set_x(54, -8);
    set_x(55, -26);
    set_x(56, 78);
    set_x(57, 46);
    set_x(58, 35);
    set_x(59, -124);
    set_x(60, 55);
    set_x(61, -71);
    set_x(62, 9);
    set_x(63, -10);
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
    set_x(0, 126);
    set_x(1, -75);
    set_x(2, -74);
    set_x(3, 59);
    set_x(4, -68);
    set_x(5, 127);
    set_x(6, 96);
    set_x(7, 41);
    set_x(8, 32);
    set_x(9, -103);
    set_x(10, -96);
    set_x(11, -4);
    set_x(12, 89);
    set_x(13, 27);
    set_x(14, -26);
    set_x(15, 63);
    set_x(16, -24);
    set_x(17, -60);
    set_x(18, -94);
    set_x(19, 108);
    set_x(20, 22);
    set_x(21, 40);
    set_x(22, -16);
    set_x(23, -68);
    set_x(24, -23);
    set_x(25, 85);
    set_x(26, 50);
    set_x(27, -53);
    set_x(28, 52);
    set_x(29, -1);
    set_x(30, -35);
    set_x(31, 107);
    set_x(32, 9);
    set_x(33, -96);
    set_x(34, -48);
    set_x(35, -16);
    set_x(36, -82);
    set_x(37, 18);
    set_x(38, 55);
    set_x(39, -75);
    set_x(40, -32);
    set_x(41, -24);
    set_x(42, 18);
    set_x(43, -8);
    set_x(44, -113);
    set_x(45, 33);
    set_x(46, -49);
    set_x(47, -100);
    set_x(48, 25);
    set_x(49, -60);
    set_x(50, 104);
    set_x(51, -81);
    set_x(52, -88);
    set_x(53, 26);
    set_x(54, 81);
    set_x(55, 33);
    set_x(56, 35);
    set_x(57, -42);
    set_x(58, -64);
    set_x(59, -43);
    set_x(60, -128);
    set_x(61, -127);
    set_x(62, 56);
    set_x(63, 68);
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
    set_x(0, -67);
    set_x(1, -124);
    set_x(2, 32);
    set_x(3, 76);
    set_x(4, 10);
    set_x(5, -55);
    set_x(6, 62);
    set_x(7, 85);
    set_x(8, 78);
    set_x(9, 99);
    set_x(10, 48);
    set_x(11, -92);
    set_x(12, -115);
    set_x(13, -14);
    set_x(14, 42);
    set_x(15, -120);
    set_x(16, -1);
    set_x(17, 10);
    set_x(18, -46);
    set_x(19, -101);
    set_x(20, -36);
    set_x(21, -124);
    set_x(22, 65);
    set_x(23, 9);
    set_x(24, 87);
    set_x(25, 95);
    set_x(26, 124);
    set_x(27, -123);
    set_x(28, 32);
    set_x(29, 0);
    set_x(30, -60);
    set_x(31, -73);
    set_x(32, 28);
    set_x(33, 102);
    set_x(34, 0);
    set_x(35, 0);
    set_x(36, 33);
    set_x(37, -122);
    set_x(38, 28);
    set_x(39, -103);
    set_x(40, 19);
    set_x(41, -77);
    set_x(42, -93);
    set_x(43, -71);
    set_x(44, -61);
    set_x(45, 64);
    set_x(46, 5);
    set_x(47, 103);
    set_x(48, 19);
    set_x(49, 122);
    set_x(50, -15);
    set_x(51, -27);
    set_x(52, 26);
    set_x(53, -83);
    set_x(54, 21);
    set_x(55, 15);
    set_x(56, -80);
    set_x(57, -68);
    set_x(58, -93);
    set_x(59, -114);
    set_x(60, -37);
    set_x(61, -122);
    set_x(62, -66);
    set_x(63, 27);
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
    set_x(0, -79);
    set_x(1, 10);
    set_x(2, -64);
    set_x(3, 120);
    set_x(4, 1);
    set_x(5, -7);
    set_x(6, 100);
    set_x(7, -21);
    set_x(8, 125);
    set_x(9, -104);
    set_x(10, 67);
    set_x(11, -126);
    set_x(12, 62);
    set_x(13, -10);
    set_x(14, -50);
    set_x(15, 125);
    set_x(16, 42);
    set_x(17, 104);
    set_x(18, 66);
    set_x(19, 76);
    set_x(20, -42);
    set_x(21, -124);
    set_x(22, 95);
    set_x(23, 37);
    set_x(24, -94);
    set_x(25, -104);
    set_x(26, -88);
    set_x(27, 118);
    set_x(28, 65);
    set_x(29, 45);
    set_x(30, 71);
    set_x(31, 26);
    set_x(32, 4);
    set_x(33, 83);
    set_x(34, -40);
    set_x(35, -44);
    set_x(36, 20);
    set_x(37, -32);
    set_x(38, 86);
    set_x(39, -53);
    set_x(40, -17);
    set_x(41, 63);
    set_x(42, 9);
    set_x(43, 121);
    set_x(44, -116);
    set_x(45, -69);
    set_x(46, -128);
    set_x(47, 116);
    set_x(48, -95);
    set_x(49, 87);
    set_x(50, -18);
    set_x(51, 67);
    set_x(52, 79);
    set_x(53, -100);
    set_x(54, 111);
    set_x(55, 89);
    set_x(56, 11);
    set_x(57, 47);
    set_x(58, -98);
    set_x(59, -74);
    set_x(60, 71);
    set_x(61, -52);
    set_x(62, 6);
    set_x(63, -7);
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
