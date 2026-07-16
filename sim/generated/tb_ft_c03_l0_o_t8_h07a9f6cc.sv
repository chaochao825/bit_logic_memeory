`timescale 1ns/1ps
module tb_ft_c03_l0_o_t8_h07a9f6cc;
  localparam int XW = 8;
  localparam int ACCW = 32;
  localparam int N = 64;
  localparam int M = 16;
  logic signed [N*XW-1:0] i_x_flat;
  logic signed [M*ACCW-1:0] y_direct;
  logic signed [M*ACCW-1:0] y_pair;
  logic signed [M*ACCW-1:0] y_cse;

  ft_c03_l0_o_t8_h07a9f6cc_direct u_direct (
      .i_x_flat(i_x_flat),
      .o_y_flat(y_direct)
  );
  ft_c03_l0_o_t8_h07a9f6cc_copyneg u_pair (
      .i_x_flat(i_x_flat),
      .o_y_flat(y_pair)
  );
  ft_c03_l0_o_t8_h07a9f6cc_signed_cse u_cse (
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
            0: expected_y = -32'sd127;
            1: expected_y = -32'sd127;
            2: expected_y = 32'sd127;
            3: expected_y = -32'sd1016;
            4: expected_y = 32'sd1524;
            5: expected_y = 32'sd635;
            6: expected_y = -32'sd1143;
            7: expected_y = -32'sd1143;
            8: expected_y = 32'sd1143;
            9: expected_y = 32'sd1016;
            10: expected_y = -32'sd635;
            11: expected_y = 32'sd381;
            12: expected_y = -32'sd381;
            13: expected_y = -32'sd508;
            14: expected_y = -32'sd381;
            15: expected_y = -32'sd254;
            default: expected_y = '0;
          endcase
        end
        2: begin
          case (row)
            0: expected_y = 32'sd128;
            1: expected_y = 32'sd128;
            2: expected_y = -32'sd128;
            3: expected_y = 32'sd1024;
            4: expected_y = -32'sd1536;
            5: expected_y = -32'sd640;
            6: expected_y = 32'sd1152;
            7: expected_y = 32'sd1152;
            8: expected_y = -32'sd1152;
            9: expected_y = -32'sd1024;
            10: expected_y = 32'sd640;
            11: expected_y = -32'sd384;
            12: expected_y = 32'sd384;
            13: expected_y = 32'sd512;
            14: expected_y = 32'sd384;
            15: expected_y = 32'sd256;
            default: expected_y = '0;
          endcase
        end
        3: begin
          case (row)
            0: expected_y = 32'sd128;
            1: expected_y = 32'sd893;
            2: expected_y = 32'sd127;
            3: expected_y = -32'sd251;
            4: expected_y = -32'sd1026;
            5: expected_y = -32'sd385;
            6: expected_y = 32'sd387;
            7: expected_y = 32'sd387;
            8: expected_y = 32'sd633;
            9: expected_y = -32'sd769;
            10: expected_y = -32'sd125;
            11: expected_y = 32'sd126;
            12: expected_y = -32'sd636;
            13: expected_y = 32'sd512;
            14: expected_y = -32'sd1146;
            15: expected_y = 32'sd511;
            default: expected_y = '0;
          endcase
        end
        4: begin
          case (row)
            0: expected_y = 32'sd7;
            1: expected_y = 32'sd173;
            2: expected_y = 32'sd67;
            3: expected_y = 32'sd240;
            4: expected_y = 32'sd113;
            5: expected_y = -32'sd37;
            6: expected_y = 32'sd120;
            7: expected_y = -32'sd53;
            8: expected_y = -32'sd23;
            9: expected_y = -32'sd90;
            10: expected_y = 32'sd37;
            11: expected_y = 32'sd113;
            12: expected_y = 32'sd0;
            13: expected_y = -32'sd30;
            14: expected_y = 32'sd83;
            15: expected_y = -32'sd53;
            default: expected_y = '0;
          endcase
        end
        5: begin
          case (row)
            0: expected_y = 32'sd64;
            1: expected_y = 32'sd351;
            2: expected_y = 32'sd335;
            3: expected_y = 32'sd461;
            4: expected_y = -32'sd438;
            5: expected_y = -32'sd284;
            6: expected_y = 32'sd184;
            7: expected_y = -32'sd326;
            8: expected_y = -32'sd198;
            9: expected_y = 32'sd327;
            10: expected_y = -32'sd124;
            11: expected_y = -32'sd278;
            12: expected_y = 32'sd72;
            13: expected_y = 32'sd7;
            14: expected_y = -32'sd687;
            15: expected_y = -32'sd414;
            default: expected_y = '0;
          endcase
        end
        6: begin
          case (row)
            0: expected_y = -32'sd241;
            1: expected_y = 32'sd46;
            2: expected_y = -32'sd177;
            3: expected_y = -32'sd247;
            4: expected_y = 32'sd597;
            5: expected_y = 32'sd34;
            6: expected_y = -32'sd289;
            7: expected_y = -32'sd435;
            8: expected_y = -32'sd331;
            9: expected_y = -32'sd618;
            10: expected_y = 32'sd427;
            11: expected_y = -32'sd539;
            12: expected_y = 32'sd651;
            13: expected_y = -32'sd676;
            14: expected_y = 32'sd732;
            15: expected_y = -32'sd355;
            default: expected_y = '0;
          endcase
        end
        7: begin
          case (row)
            0: expected_y = 32'sd296;
            1: expected_y = 32'sd81;
            2: expected_y = -32'sd668;
            3: expected_y = -32'sd418;
            4: expected_y = -32'sd426;
            5: expected_y = 32'sd478;
            6: expected_y = -32'sd758;
            7: expected_y = -32'sd205;
            8: expected_y = 32'sd56;
            9: expected_y = 32'sd505;
            10: expected_y = -32'sd93;
            11: expected_y = -32'sd827;
            12: expected_y = -32'sd563;
            13: expected_y = -32'sd194;
            14: expected_y = -32'sd456;
            15: expected_y = -32'sd202;
            default: expected_y = '0;
          endcase
        end
        8: begin
          case (row)
            0: expected_y = 32'sd911;
            1: expected_y = -32'sd705;
            2: expected_y = -32'sd32;
            3: expected_y = -32'sd398;
            4: expected_y = 32'sd750;
            5: expected_y = 32'sd550;
            6: expected_y = 32'sd229;
            7: expected_y = -32'sd44;
            8: expected_y = 32'sd1446;
            9: expected_y = 32'sd291;
            10: expected_y = 32'sd167;
            11: expected_y = -32'sd96;
            12: expected_y = 32'sd359;
            13: expected_y = 32'sd894;
            14: expected_y = 32'sd716;
            15: expected_y = 32'sd1066;
            default: expected_y = '0;
          endcase
        end
        9: begin
          case (row)
            0: expected_y = 32'sd88;
            1: expected_y = -32'sd1040;
            2: expected_y = 32'sd396;
            3: expected_y = -32'sd433;
            4: expected_y = -32'sd372;
            5: expected_y = 32'sd471;
            6: expected_y = -32'sd99;
            7: expected_y = 32'sd554;
            8: expected_y = 32'sd478;
            9: expected_y = 32'sd65;
            10: expected_y = -32'sd101;
            11: expected_y = -32'sd720;
            12: expected_y = -32'sd153;
            13: expected_y = 32'sd670;
            14: expected_y = -32'sd233;
            15: expected_y = -32'sd410;
            default: expected_y = '0;
          endcase
        end
        10: begin
          case (row)
            0: expected_y = -32'sd506;
            1: expected_y = -32'sd589;
            2: expected_y = -32'sd530;
            3: expected_y = 32'sd1180;
            4: expected_y = 32'sd476;
            5: expected_y = 32'sd391;
            6: expected_y = 32'sd124;
            7: expected_y = -32'sd115;
            8: expected_y = 32'sd702;
            9: expected_y = 32'sd494;
            10: expected_y = 32'sd591;
            11: expected_y = -32'sd151;
            12: expected_y = -32'sd291;
            13: expected_y = -32'sd526;
            14: expected_y = 32'sd1050;
            15: expected_y = 32'sd337;
            default: expected_y = '0;
          endcase
        end
        11: begin
          case (row)
            0: expected_y = -32'sd415;
            1: expected_y = 32'sd59;
            2: expected_y = -32'sd846;
            3: expected_y = -32'sd474;
            4: expected_y = -32'sd444;
            5: expected_y = 32'sd94;
            6: expected_y = 32'sd423;
            7: expected_y = -32'sd92;
            8: expected_y = 32'sd305;
            9: expected_y = 32'sd657;
            10: expected_y = -32'sd435;
            11: expected_y = 32'sd140;
            12: expected_y = -32'sd235;
            13: expected_y = -32'sd73;
            14: expected_y = -32'sd613;
            15: expected_y = -32'sd104;
            default: expected_y = '0;
          endcase
        end
        12: begin
          case (row)
            0: expected_y = -32'sd636;
            1: expected_y = 32'sd807;
            2: expected_y = -32'sd478;
            3: expected_y = -32'sd94;
            4: expected_y = -32'sd84;
            5: expected_y = -32'sd506;
            6: expected_y = 32'sd505;
            7: expected_y = 32'sd235;
            8: expected_y = -32'sd743;
            9: expected_y = -32'sd170;
            10: expected_y = -32'sd453;
            11: expected_y = -32'sd120;
            12: expected_y = -32'sd151;
            13: expected_y = 32'sd694;
            14: expected_y = 32'sd805;
            15: expected_y = 32'sd198;
            default: expected_y = '0;
          endcase
        end
        13: begin
          case (row)
            0: expected_y = 32'sd611;
            1: expected_y = -32'sd607;
            2: expected_y = 32'sd480;
            3: expected_y = -32'sd381;
            4: expected_y = -32'sd546;
            5: expected_y = 32'sd122;
            6: expected_y = -32'sd213;
            7: expected_y = -32'sd101;
            8: expected_y = -32'sd382;
            9: expected_y = -32'sd5;
            10: expected_y = 32'sd963;
            11: expected_y = -32'sd250;
            12: expected_y = -32'sd135;
            13: expected_y = -32'sd207;
            14: expected_y = 32'sd979;
            15: expected_y = 32'sd667;
            default: expected_y = '0;
          endcase
        end
        14: begin
          case (row)
            0: expected_y = 32'sd137;
            1: expected_y = 32'sd678;
            2: expected_y = 32'sd31;
            3: expected_y = -32'sd196;
            4: expected_y = -32'sd830;
            5: expected_y = 32'sd344;
            6: expected_y = -32'sd158;
            7: expected_y = -32'sd19;
            8: expected_y = -32'sd387;
            9: expected_y = -32'sd1009;
            10: expected_y = 32'sd394;
            11: expected_y = 32'sd460;
            12: expected_y = 32'sd470;
            13: expected_y = 32'sd91;
            14: expected_y = -32'sd594;
            15: expected_y = 32'sd391;
            default: expected_y = '0;
          endcase
        end
        15: begin
          case (row)
            0: expected_y = 32'sd633;
            1: expected_y = -32'sd460;
            2: expected_y = -32'sd550;
            3: expected_y = -32'sd164;
            4: expected_y = 32'sd180;
            5: expected_y = 32'sd659;
            6: expected_y = 32'sd611;
            7: expected_y = 32'sd158;
            8: expected_y = -32'sd189;
            9: expected_y = 32'sd103;
            10: expected_y = -32'sd1;
            11: expected_y = -32'sd447;
            12: expected_y = -32'sd499;
            13: expected_y = 32'sd37;
            14: expected_y = -32'sd252;
            15: expected_y = -32'sd515;
            default: expected_y = '0;
          endcase
        end
        16: begin
          case (row)
            0: expected_y = -32'sd167;
            1: expected_y = 32'sd307;
            2: expected_y = -32'sd497;
            3: expected_y = -32'sd907;
            4: expected_y = 32'sd159;
            5: expected_y = 32'sd14;
            6: expected_y = 32'sd509;
            7: expected_y = -32'sd234;
            8: expected_y = -32'sd179;
            9: expected_y = -32'sd69;
            10: expected_y = -32'sd256;
            11: expected_y = 32'sd654;
            12: expected_y = -32'sd264;
            13: expected_y = -32'sd428;
            14: expected_y = 32'sd43;
            15: expected_y = -32'sd299;
            default: expected_y = '0;
          endcase
        end
        17: begin
          case (row)
            0: expected_y = 32'sd1044;
            1: expected_y = 32'sd129;
            2: expected_y = -32'sd182;
            3: expected_y = 32'sd155;
            4: expected_y = -32'sd886;
            5: expected_y = 32'sd693;
            6: expected_y = -32'sd439;
            7: expected_y = 32'sd786;
            8: expected_y = -32'sd707;
            9: expected_y = 32'sd61;
            10: expected_y = -32'sd70;
            11: expected_y = -32'sd865;
            12: expected_y = -32'sd430;
            13: expected_y = 32'sd525;
            14: expected_y = 32'sd154;
            15: expected_y = 32'sd408;
            default: expected_y = '0;
          endcase
        end
        18: begin
          case (row)
            0: expected_y = -32'sd119;
            1: expected_y = 32'sd731;
            2: expected_y = -32'sd243;
            3: expected_y = 32'sd149;
            4: expected_y = -32'sd1443;
            5: expected_y = 32'sd351;
            6: expected_y = -32'sd572;
            7: expected_y = -32'sd478;
            8: expected_y = -32'sd675;
            9: expected_y = 32'sd556;
            10: expected_y = 32'sd579;
            11: expected_y = 32'sd117;
            12: expected_y = -32'sd512;
            13: expected_y = -32'sd812;
            14: expected_y = -32'sd676;
            15: expected_y = 32'sd444;
            default: expected_y = '0;
          endcase
        end
        19: begin
          case (row)
            0: expected_y = 32'sd714;
            1: expected_y = -32'sd22;
            2: expected_y = 32'sd387;
            3: expected_y = -32'sd279;
            4: expected_y = 32'sd58;
            5: expected_y = 32'sd650;
            6: expected_y = -32'sd255;
            7: expected_y = 32'sd837;
            8: expected_y = 32'sd19;
            9: expected_y = -32'sd174;
            10: expected_y = -32'sd820;
            11: expected_y = -32'sd382;
            12: expected_y = -32'sd118;
            13: expected_y = 32'sd551;
            14: expected_y = 32'sd94;
            15: expected_y = 32'sd326;
            default: expected_y = '0;
          endcase
        end
        20: begin
          case (row)
            0: expected_y = 32'sd95;
            1: expected_y = -32'sd142;
            2: expected_y = -32'sd125;
            3: expected_y = 32'sd385;
            4: expected_y = -32'sd253;
            5: expected_y = -32'sd236;
            6: expected_y = 32'sd30;
            7: expected_y = -32'sd455;
            8: expected_y = 32'sd1064;
            9: expected_y = -32'sd238;
            10: expected_y = 32'sd187;
            11: expected_y = -32'sd353;
            12: expected_y = -32'sd48;
            13: expected_y = 32'sd441;
            14: expected_y = -32'sd46;
            15: expected_y = 32'sd2;
            default: expected_y = '0;
          endcase
        end
        21: begin
          case (row)
            0: expected_y = 32'sd532;
            1: expected_y = 32'sd121;
            2: expected_y = -32'sd296;
            3: expected_y = -32'sd1064;
            4: expected_y = 32'sd650;
            5: expected_y = 32'sd595;
            6: expected_y = 32'sd851;
            7: expected_y = 32'sd190;
            8: expected_y = -32'sd879;
            9: expected_y = -32'sd914;
            10: expected_y = -32'sd188;
            11: expected_y = 32'sd223;
            12: expected_y = 32'sd255;
            13: expected_y = 32'sd269;
            14: expected_y = -32'sd527;
            15: expected_y = -32'sd66;
            default: expected_y = '0;
          endcase
        end
        22: begin
          case (row)
            0: expected_y = -32'sd329;
            1: expected_y = -32'sd444;
            2: expected_y = 32'sd334;
            3: expected_y = -32'sd249;
            4: expected_y = -32'sd355;
            5: expected_y = -32'sd62;
            6: expected_y = 32'sd732;
            7: expected_y = 32'sd208;
            8: expected_y = -32'sd242;
            9: expected_y = 32'sd181;
            10: expected_y = 32'sd138;
            11: expected_y = 32'sd955;
            12: expected_y = 32'sd38;
            13: expected_y = 32'sd382;
            14: expected_y = 32'sd599;
            15: expected_y = 32'sd578;
            default: expected_y = '0;
          endcase
        end
        23: begin
          case (row)
            0: expected_y = 32'sd27;
            1: expected_y = 32'sd735;
            2: expected_y = -32'sd294;
            3: expected_y = -32'sd761;
            4: expected_y = 32'sd584;
            5: expected_y = -32'sd35;
            6: expected_y = 32'sd20;
            7: expected_y = 32'sd1008;
            8: expected_y = -32'sd374;
            9: expected_y = -32'sd492;
            10: expected_y = 32'sd387;
            11: expected_y = 32'sd294;
            12: expected_y = -32'sd590;
            13: expected_y = 32'sd564;
            14: expected_y = -32'sd760;
            15: expected_y = 32'sd321;
            default: expected_y = '0;
          endcase
        end
        24: begin
          case (row)
            0: expected_y = -32'sd265;
            1: expected_y = 32'sd169;
            2: expected_y = -32'sd458;
            3: expected_y = -32'sd428;
            4: expected_y = -32'sd678;
            5: expected_y = -32'sd162;
            6: expected_y = 32'sd80;
            7: expected_y = 32'sd162;
            8: expected_y = -32'sd785;
            9: expected_y = 32'sd83;
            10: expected_y = -32'sd8;
            11: expected_y = 32'sd134;
            12: expected_y = 32'sd1;
            13: expected_y = 32'sd351;
            14: expected_y = 32'sd374;
            15: expected_y = 32'sd540;
            default: expected_y = '0;
          endcase
        end
        25: begin
          case (row)
            0: expected_y = 32'sd85;
            1: expected_y = 32'sd503;
            2: expected_y = -32'sd496;
            3: expected_y = 32'sd444;
            4: expected_y = 32'sd215;
            5: expected_y = -32'sd610;
            6: expected_y = -32'sd201;
            7: expected_y = 32'sd412;
            8: expected_y = 32'sd753;
            9: expected_y = 32'sd266;
            10: expected_y = -32'sd582;
            11: expected_y = -32'sd33;
            12: expected_y = 32'sd434;
            13: expected_y = -32'sd925;
            14: expected_y = -32'sd323;
            15: expected_y = 32'sd353;
            default: expected_y = '0;
          endcase
        end
        26: begin
          case (row)
            0: expected_y = 32'sd490;
            1: expected_y = -32'sd170;
            2: expected_y = -32'sd73;
            3: expected_y = 32'sd465;
            4: expected_y = -32'sd395;
            5: expected_y = -32'sd194;
            6: expected_y = -32'sd495;
            7: expected_y = -32'sd353;
            8: expected_y = -32'sd320;
            9: expected_y = 32'sd792;
            10: expected_y = 32'sd502;
            11: expected_y = -32'sd259;
            12: expected_y = -32'sd71;
            13: expected_y = 32'sd586;
            14: expected_y = -32'sd673;
            15: expected_y = -32'sd278;
            default: expected_y = '0;
          endcase
        end
        27: begin
          case (row)
            0: expected_y = 32'sd1213;
            1: expected_y = -32'sd606;
            2: expected_y = -32'sd28;
            3: expected_y = 32'sd338;
            4: expected_y = -32'sd412;
            5: expected_y = 32'sd140;
            6: expected_y = 32'sd299;
            7: expected_y = -32'sd757;
            8: expected_y = -32'sd313;
            9: expected_y = 32'sd84;
            10: expected_y = 32'sd309;
            11: expected_y = -32'sd372;
            12: expected_y = 32'sd384;
            13: expected_y = 32'sd750;
            14: expected_y = -32'sd402;
            15: expected_y = -32'sd816;
            default: expected_y = '0;
          endcase
        end
        28: begin
          case (row)
            0: expected_y = -32'sd47;
            1: expected_y = -32'sd546;
            2: expected_y = 32'sd213;
            3: expected_y = -32'sd59;
            4: expected_y = 32'sd618;
            5: expected_y = 32'sd461;
            6: expected_y = 32'sd693;
            7: expected_y = -32'sd74;
            8: expected_y = -32'sd12;
            9: expected_y = -32'sd296;
            10: expected_y = -32'sd154;
            11: expected_y = 32'sd300;
            12: expected_y = -32'sd109;
            13: expected_y = -32'sd660;
            14: expected_y = -32'sd568;
            15: expected_y = -32'sd579;
            default: expected_y = '0;
          endcase
        end
        29: begin
          case (row)
            0: expected_y = 32'sd1155;
            1: expected_y = -32'sd736;
            2: expected_y = -32'sd66;
            3: expected_y = -32'sd313;
            4: expected_y = -32'sd879;
            5: expected_y = 32'sd742;
            6: expected_y = -32'sd258;
            7: expected_y = -32'sd107;
            8: expected_y = 32'sd367;
            9: expected_y = 32'sd252;
            10: expected_y = 32'sd517;
            11: expected_y = -32'sd423;
            12: expected_y = 32'sd494;
            13: expected_y = 32'sd463;
            14: expected_y = -32'sd115;
            15: expected_y = 32'sd274;
            default: expected_y = '0;
          endcase
        end
        30: begin
          case (row)
            0: expected_y = 32'sd21;
            1: expected_y = 32'sd693;
            2: expected_y = 32'sd938;
            3: expected_y = -32'sd443;
            4: expected_y = 32'sd950;
            5: expected_y = 32'sd474;
            6: expected_y = 32'sd562;
            7: expected_y = 32'sd455;
            8: expected_y = -32'sd1118;
            9: expected_y = -32'sd562;
            10: expected_y = 32'sd80;
            11: expected_y = 32'sd139;
            12: expected_y = 32'sd82;
            13: expected_y = 32'sd258;
            14: expected_y = 32'sd105;
            15: expected_y = -32'sd133;
            default: expected_y = '0;
          endcase
        end
        31: begin
          case (row)
            0: expected_y = 32'sd3;
            1: expected_y = -32'sd300;
            2: expected_y = -32'sd475;
            3: expected_y = -32'sd163;
            4: expected_y = 32'sd327;
            5: expected_y = 32'sd138;
            6: expected_y = 32'sd542;
            7: expected_y = 32'sd605;
            8: expected_y = -32'sd144;
            9: expected_y = 32'sd671;
            10: expected_y = 32'sd304;
            11: expected_y = 32'sd318;
            12: expected_y = -32'sd489;
            13: expected_y = -32'sd56;
            14: expected_y = -32'sd414;
            15: expected_y = 32'sd687;
            default: expected_y = '0;
          endcase
        end
        32: begin
          case (row)
            0: expected_y = -32'sd263;
            1: expected_y = 32'sd882;
            2: expected_y = -32'sd514;
            3: expected_y = 32'sd901;
            4: expected_y = -32'sd300;
            5: expected_y = 32'sd140;
            6: expected_y = -32'sd809;
            7: expected_y = -32'sd686;
            8: expected_y = 32'sd46;
            9: expected_y = -32'sd265;
            10: expected_y = 32'sd248;
            11: expected_y = -32'sd399;
            12: expected_y = 32'sd748;
            13: expected_y = 32'sd39;
            14: expected_y = 32'sd758;
            15: expected_y = -32'sd785;
            default: expected_y = '0;
          endcase
        end
        33: begin
          case (row)
            0: expected_y = -32'sd112;
            1: expected_y = 32'sd835;
            2: expected_y = 32'sd574;
            3: expected_y = -32'sd110;
            4: expected_y = -32'sd610;
            5: expected_y = -32'sd433;
            6: expected_y = -32'sd286;
            7: expected_y = 32'sd310;
            8: expected_y = 32'sd470;
            9: expected_y = -32'sd764;
            10: expected_y = -32'sd864;
            11: expected_y = -32'sd429;
            12: expected_y = -32'sd1291;
            13: expected_y = -32'sd548;
            14: expected_y = 32'sd190;
            15: expected_y = 32'sd449;
            default: expected_y = '0;
          endcase
        end
        34: begin
          case (row)
            0: expected_y = -32'sd652;
            1: expected_y = -32'sd4;
            2: expected_y = -32'sd200;
            3: expected_y = -32'sd124;
            4: expected_y = 32'sd290;
            5: expected_y = 32'sd222;
            6: expected_y = 32'sd551;
            7: expected_y = 32'sd61;
            8: expected_y = 32'sd816;
            9: expected_y = -32'sd197;
            10: expected_y = -32'sd49;
            11: expected_y = 32'sd419;
            12: expected_y = -32'sd598;
            13: expected_y = 32'sd408;
            14: expected_y = -32'sd172;
            15: expected_y = 32'sd1090;
            default: expected_y = '0;
          endcase
        end
        35: begin
          case (row)
            0: expected_y = -32'sd449;
            1: expected_y = 32'sd349;
            2: expected_y = 32'sd180;
            3: expected_y = 32'sd639;
            4: expected_y = 32'sd175;
            5: expected_y = -32'sd165;
            6: expected_y = -32'sd354;
            7: expected_y = 32'sd571;
            8: expected_y = 32'sd33;
            9: expected_y = 32'sd101;
            10: expected_y = -32'sd166;
            11: expected_y = 32'sd856;
            12: expected_y = -32'sd91;
            13: expected_y = 32'sd22;
            14: expected_y = -32'sd101;
            15: expected_y = 32'sd5;
            default: expected_y = '0;
          endcase
        end
        36: begin
          case (row)
            0: expected_y = -32'sd28;
            1: expected_y = 32'sd128;
            2: expected_y = -32'sd346;
            3: expected_y = -32'sd773;
            4: expected_y = -32'sd89;
            5: expected_y = 32'sd300;
            6: expected_y = -32'sd126;
            7: expected_y = -32'sd120;
            8: expected_y = -32'sd1108;
            9: expected_y = 32'sd230;
            10: expected_y = -32'sd16;
            11: expected_y = -32'sd473;
            12: expected_y = -32'sd42;
            13: expected_y = -32'sd105;
            14: expected_y = 32'sd308;
            15: expected_y = -32'sd286;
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
    set_x(6, -53);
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
    set_x(20, -30);
    set_x(21, 0);
    set_x(22, 0);
    set_x(23, 0);
    set_x(24, 0);
    set_x(25, 0);
    set_x(26, 0);
    set_x(27, 0);
    set_x(28, 0);
    set_x(29, -90);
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
    set_x(59, -120);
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
    set_x(0, 18);
    set_x(1, -105);
    set_x(2, 35);
    set_x(3, 1);
    set_x(4, 106);
    set_x(5, 75);
    set_x(6, -19);
    set_x(7, 12);
    set_x(8, 118);
    set_x(9, 32);
    set_x(10, 61);
    set_x(11, -98);
    set_x(12, 79);
    set_x(13, 29);
    set_x(14, 12);
    set_x(15, -10);
    set_x(16, 66);
    set_x(17, -13);
    set_x(18, -60);
    set_x(19, -63);
    set_x(20, -91);
    set_x(21, -26);
    set_x(22, -79);
    set_x(23, -7);
    set_x(24, 26);
    set_x(25, -58);
    set_x(26, -94);
    set_x(27, -61);
    set_x(28, -49);
    set_x(29, -86);
    set_x(30, 120);
    set_x(31, 126);
    set_x(32, 81);
    set_x(33, -35);
    set_x(34, 20);
    set_x(35, -44);
    set_x(36, 12);
    set_x(37, 15);
    set_x(38, -19);
    set_x(39, -84);
    set_x(40, 57);
    set_x(41, -21);
    set_x(42, 98);
    set_x(43, 113);
    set_x(44, -58);
    set_x(45, 54);
    set_x(46, -82);
    set_x(47, -31);
    set_x(48, 100);
    set_x(49, 61);
    set_x(50, -90);
    set_x(51, 54);
    set_x(52, 87);
    set_x(53, -126);
    set_x(54, -85);
    set_x(55, 23);
    set_x(56, -28);
    set_x(57, -99);
    set_x(58, -30);
    set_x(59, 101);
    set_x(60, 68);
    set_x(61, -4);
    set_x(62, 78);
    set_x(63, 21);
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
    set_x(0, -116);
    set_x(1, 31);
    set_x(2, -33);
    set_x(3, -53);
    set_x(4, -62);
    set_x(5, -84);
    set_x(6, -95);
    set_x(7, 104);
    set_x(8, 28);
    set_x(9, 96);
    set_x(10, -114);
    set_x(11, -64);
    set_x(12, -79);
    set_x(13, 108);
    set_x(14, -75);
    set_x(15, -103);
    set_x(16, 95);
    set_x(17, 32);
    set_x(18, 70);
    set_x(19, -61);
    set_x(20, 112);
    set_x(21, 49);
    set_x(22, 48);
    set_x(23, -65);
    set_x(24, 15);
    set_x(25, -53);
    set_x(26, -88);
    set_x(27, 53);
    set_x(28, -17);
    set_x(29, 70);
    set_x(30, -31);
    set_x(31, 120);
    set_x(32, 18);
    set_x(33, -22);
    set_x(34, 4);
    set_x(35, 94);
    set_x(36, -33);
    set_x(37, 120);
    set_x(38, -29);
    set_x(39, -63);
    set_x(40, 47);
    set_x(41, 76);
    set_x(42, 29);
    set_x(43, -122);
    set_x(44, 45);
    set_x(45, -59);
    set_x(46, -55);
    set_x(47, -72);
    set_x(48, 5);
    set_x(49, -40);
    set_x(50, -115);
    set_x(51, -63);
    set_x(52, 14);
    set_x(53, 63);
    set_x(54, -26);
    set_x(55, 33);
    set_x(56, -38);
    set_x(57, -31);
    set_x(58, -47);
    set_x(59, -81);
    set_x(60, -19);
    set_x(61, -20);
    set_x(62, 88);
    set_x(63, -106);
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
    set_x(0, -42);
    set_x(1, 68);
    set_x(2, 73);
    set_x(3, -91);
    set_x(4, 105);
    set_x(5, -50);
    set_x(6, 41);
    set_x(7, -7);
    set_x(8, 58);
    set_x(9, -13);
    set_x(10, 59);
    set_x(11, -4);
    set_x(12, 73);
    set_x(13, 83);
    set_x(14, 113);
    set_x(15, 23);
    set_x(16, 12);
    set_x(17, -95);
    set_x(18, -26);
    set_x(19, 6);
    set_x(20, 61);
    set_x(21, -109);
    set_x(22, -30);
    set_x(23, 110);
    set_x(24, 66);
    set_x(25, -59);
    set_x(26, 93);
    set_x(27, 83);
    set_x(28, -93);
    set_x(29, 101);
    set_x(30, 100);
    set_x(31, 106);
    set_x(32, 16);
    set_x(33, 55);
    set_x(34, 54);
    set_x(35, -81);
    set_x(36, -94);
    set_x(37, 65);
    set_x(38, -8);
    set_x(39, 37);
    set_x(40, -8);
    set_x(41, 25);
    set_x(42, 48);
    set_x(43, 26);
    set_x(44, 68);
    set_x(45, 30);
    set_x(46, 75);
    set_x(47, 35);
    set_x(48, 63);
    set_x(49, 118);
    set_x(50, -74);
    set_x(51, -99);
    set_x(52, 3);
    set_x(53, 119);
    set_x(54, 57);
    set_x(55, -107);
    set_x(56, 80);
    set_x(57, 73);
    set_x(58, -86);
    set_x(59, 105);
    set_x(60, -18);
    set_x(61, 15);
    set_x(62, 25);
    set_x(63, 9);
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
    set_x(0, -38);
    set_x(1, -86);
    set_x(2, 101);
    set_x(3, -86);
    set_x(4, 30);
    set_x(5, -21);
    set_x(6, -56);
    set_x(7, 14);
    set_x(8, 66);
    set_x(9, -27);
    set_x(10, -126);
    set_x(11, 100);
    set_x(12, 20);
    set_x(13, -85);
    set_x(14, 124);
    set_x(15, -107);
    set_x(16, -83);
    set_x(17, -14);
    set_x(18, -89);
    set_x(19, 5);
    set_x(20, -69);
    set_x(21, 104);
    set_x(22, 109);
    set_x(23, 108);
    set_x(24, 108);
    set_x(25, 19);
    set_x(26, 50);
    set_x(27, 61);
    set_x(28, -7);
    set_x(29, 101);
    set_x(30, 92);
    set_x(31, -119);
    set_x(32, 63);
    set_x(33, -78);
    set_x(34, -119);
    set_x(35, -28);
    set_x(36, 68);
    set_x(37, 67);
    set_x(38, 62);
    set_x(39, 124);
    set_x(40, -78);
    set_x(41, 109);
    set_x(42, -4);
    set_x(43, 37);
    set_x(44, 116);
    set_x(45, -76);
    set_x(46, 69);
    set_x(47, 123);
    set_x(48, 3);
    set_x(49, -81);
    set_x(50, 58);
    set_x(51, 86);
    set_x(52, 58);
    set_x(53, 96);
    set_x(54, 91);
    set_x(55, 122);
    set_x(56, 63);
    set_x(57, 25);
    set_x(58, -43);
    set_x(59, -128);
    set_x(60, 111);
    set_x(61, -57);
    set_x(62, 68);
    set_x(63, -103);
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
    set_x(0, -125);
    set_x(1, -85);
    set_x(2, -20);
    set_x(3, -72);
    set_x(4, -40);
    set_x(5, -16);
    set_x(6, 51);
    set_x(7, 2);
    set_x(8, -78);
    set_x(9, 103);
    set_x(10, 73);
    set_x(11, 14);
    set_x(12, -91);
    set_x(13, 18);
    set_x(14, -73);
    set_x(15, 120);
    set_x(16, -74);
    set_x(17, 21);
    set_x(18, 86);
    set_x(19, -122);
    set_x(20, -52);
    set_x(21, -19);
    set_x(22, -101);
    set_x(23, 93);
    set_x(24, 8);
    set_x(25, 70);
    set_x(26, 127);
    set_x(27, -31);
    set_x(28, -77);
    set_x(29, 35);
    set_x(30, 19);
    set_x(31, -43);
    set_x(32, 77);
    set_x(33, -43);
    set_x(34, 88);
    set_x(35, 82);
    set_x(36, -94);
    set_x(37, 95);
    set_x(38, 61);
    set_x(39, 61);
    set_x(40, -53);
    set_x(41, 125);
    set_x(42, -45);
    set_x(43, 81);
    set_x(44, 39);
    set_x(45, 112);
    set_x(46, -68);
    set_x(47, 85);
    set_x(48, -95);
    set_x(49, -124);
    set_x(50, 104);
    set_x(51, 42);
    set_x(52, -50);
    set_x(53, -13);
    set_x(54, 82);
    set_x(55, 98);
    set_x(56, 90);
    set_x(57, -31);
    set_x(58, 46);
    set_x(59, -34);
    set_x(60, 92);
    set_x(61, 107);
    set_x(62, 6);
    set_x(63, 5);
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
    set_x(0, 39);
    set_x(1, 100);
    set_x(2, -88);
    set_x(3, -53);
    set_x(4, -69);
    set_x(5, -60);
    set_x(6, -62);
    set_x(7, 63);
    set_x(8, -54);
    set_x(9, 63);
    set_x(10, -61);
    set_x(11, -35);
    set_x(12, 69);
    set_x(13, 22);
    set_x(14, 59);
    set_x(15, -22);
    set_x(16, 108);
    set_x(17, -80);
    set_x(18, 38);
    set_x(19, -26);
    set_x(20, -47);
    set_x(21, -2);
    set_x(22, -9);
    set_x(23, -78);
    set_x(24, 41);
    set_x(25, 54);
    set_x(26, 1);
    set_x(27, 12);
    set_x(28, 28);
    set_x(29, 84);
    set_x(30, 63);
    set_x(31, 38);
    set_x(32, -22);
    set_x(33, -117);
    set_x(34, 57);
    set_x(35, -122);
    set_x(36, -112);
    set_x(37, -26);
    set_x(38, 127);
    set_x(39, 33);
    set_x(40, -114);
    set_x(41, -107);
    set_x(42, 3);
    set_x(43, 9);
    set_x(44, -51);
    set_x(45, -100);
    set_x(46, -17);
    set_x(47, 111);
    set_x(48, -92);
    set_x(49, -101);
    set_x(50, -53);
    set_x(51, -32);
    set_x(52, -89);
    set_x(53, 107);
    set_x(54, -111);
    set_x(55, -14);
    set_x(56, 108);
    set_x(57, 41);
    set_x(58, -63);
    set_x(59, -102);
    set_x(60, 89);
    set_x(61, -86);
    set_x(62, -122);
    set_x(63, 96);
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
    set_x(0, -102);
    set_x(1, 40);
    set_x(2, 19);
    set_x(3, 70);
    set_x(4, -71);
    set_x(5, -40);
    set_x(6, -70);
    set_x(7, -25);
    set_x(8, -112);
    set_x(9, -42);
    set_x(10, 50);
    set_x(11, 62);
    set_x(12, -51);
    set_x(13, -71);
    set_x(14, 117);
    set_x(15, 123);
    set_x(16, -126);
    set_x(17, -15);
    set_x(18, -105);
    set_x(19, 56);
    set_x(20, 89);
    set_x(21, -111);
    set_x(22, 23);
    set_x(23, 81);
    set_x(24, 2);
    set_x(25, 117);
    set_x(26, 65);
    set_x(27, -69);
    set_x(28, -110);
    set_x(29, 63);
    set_x(30, 3);
    set_x(31, -119);
    set_x(32, 123);
    set_x(33, 58);
    set_x(34, 7);
    set_x(35, 20);
    set_x(36, -30);
    set_x(37, -119);
    set_x(38, -127);
    set_x(39, -91);
    set_x(40, 113);
    set_x(41, 48);
    set_x(42, -20);
    set_x(43, -13);
    set_x(44, -4);
    set_x(45, -70);
    set_x(46, 8);
    set_x(47, -75);
    set_x(48, 85);
    set_x(49, 95);
    set_x(50, -101);
    set_x(51, -52);
    set_x(52, -20);
    set_x(53, 59);
    set_x(54, 89);
    set_x(55, 38);
    set_x(56, 11);
    set_x(57, 8);
    set_x(58, -125);
    set_x(59, -40);
    set_x(60, 114);
    set_x(61, 52);
    set_x(62, -23);
    set_x(63, -34);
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
    set_x(0, -28);
    set_x(1, -42);
    set_x(2, -58);
    set_x(3, -53);
    set_x(4, 59);
    set_x(5, -91);
    set_x(6, 92);
    set_x(7, -36);
    set_x(8, -112);
    set_x(9, -101);
    set_x(10, 3);
    set_x(11, 6);
    set_x(12, 72);
    set_x(13, 50);
    set_x(14, -7);
    set_x(15, 127);
    set_x(16, 76);
    set_x(17, -20);
    set_x(18, 123);
    set_x(19, -59);
    set_x(20, 79);
    set_x(21, 75);
    set_x(22, -57);
    set_x(23, -91);
    set_x(24, -126);
    set_x(25, 104);
    set_x(26, -62);
    set_x(27, 22);
    set_x(28, 80);
    set_x(29, -27);
    set_x(30, 67);
    set_x(31, 27);
    set_x(32, -100);
    set_x(33, 104);
    set_x(34, -115);
    set_x(35, -49);
    set_x(36, 103);
    set_x(37, 84);
    set_x(38, -46);
    set_x(39, -120);
    set_x(40, 68);
    set_x(41, -71);
    set_x(42, -69);
    set_x(43, 31);
    set_x(44, 125);
    set_x(45, 59);
    set_x(46, 54);
    set_x(47, -50);
    set_x(48, 43);
    set_x(49, -9);
    set_x(50, -86);
    set_x(51, -40);
    set_x(52, 38);
    set_x(53, -64);
    set_x(54, 96);
    set_x(55, -52);
    set_x(56, 92);
    set_x(57, 87);
    set_x(58, 84);
    set_x(59, -26);
    set_x(60, 103);
    set_x(61, 22);
    set_x(62, -9);
    set_x(63, 108);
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
    set_x(0, -92);
    set_x(1, -78);
    set_x(2, -46);
    set_x(3, -120);
    set_x(4, -103);
    set_x(5, 39);
    set_x(6, 105);
    set_x(7, -88);
    set_x(8, -31);
    set_x(9, -45);
    set_x(10, -51);
    set_x(11, 7);
    set_x(12, -25);
    set_x(13, 88);
    set_x(14, -56);
    set_x(15, 8);
    set_x(16, 93);
    set_x(17, 126);
    set_x(18, -125);
    set_x(19, 36);
    set_x(20, 40);
    set_x(21, 98);
    set_x(22, -58);
    set_x(23, 88);
    set_x(24, -51);
    set_x(25, -122);
    set_x(26, -114);
    set_x(27, 84);
    set_x(28, -31);
    set_x(29, 124);
    set_x(30, -47);
    set_x(31, 60);
    set_x(32, 108);
    set_x(33, -63);
    set_x(34, -128);
    set_x(35, 89);
    set_x(36, 89);
    set_x(37, 10);
    set_x(38, 93);
    set_x(39, 18);
    set_x(40, -25);
    set_x(41, -11);
    set_x(42, 61);
    set_x(43, -107);
    set_x(44, -112);
    set_x(45, 120);
    set_x(46, 34);
    set_x(47, 66);
    set_x(48, 121);
    set_x(49, 103);
    set_x(50, 76);
    set_x(51, -48);
    set_x(52, -30);
    set_x(53, -74);
    set_x(54, -88);
    set_x(55, 79);
    set_x(56, -30);
    set_x(57, 54);
    set_x(58, -56);
    set_x(59, -29);
    set_x(60, -86);
    set_x(61, 47);
    set_x(62, -52);
    set_x(63, 67);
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
    set_x(0, 6);
    set_x(1, -11);
    set_x(2, -110);
    set_x(3, 108);
    set_x(4, -30);
    set_x(5, -102);
    set_x(6, 13);
    set_x(7, 101);
    set_x(8, -31);
    set_x(9, 22);
    set_x(10, 10);
    set_x(11, -71);
    set_x(12, -31);
    set_x(13, -83);
    set_x(14, -59);
    set_x(15, 15);
    set_x(16, -79);
    set_x(17, -118);
    set_x(18, 97);
    set_x(19, -104);
    set_x(20, 68);
    set_x(21, -117);
    set_x(22, -118);
    set_x(23, -11);
    set_x(24, 86);
    set_x(25, -12);
    set_x(26, -59);
    set_x(27, -11);
    set_x(28, -5);
    set_x(29, -100);
    set_x(30, 30);
    set_x(31, -23);
    set_x(32, -1);
    set_x(33, 15);
    set_x(34, 23);
    set_x(35, -124);
    set_x(36, 70);
    set_x(37, -20);
    set_x(38, -24);
    set_x(39, 72);
    set_x(40, -81);
    set_x(41, -120);
    set_x(42, 53);
    set_x(43, -67);
    set_x(44, 117);
    set_x(45, -29);
    set_x(46, 63);
    set_x(47, 78);
    set_x(48, 41);
    set_x(49, -80);
    set_x(50, 92);
    set_x(51, -26);
    set_x(52, -110);
    set_x(53, -116);
    set_x(54, 59);
    set_x(55, -36);
    set_x(56, -100);
    set_x(57, -106);
    set_x(58, -39);
    set_x(59, -54);
    set_x(60, 120);
    set_x(61, 3);
    set_x(62, 6);
    set_x(63, -95);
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
    set_x(0, 29);
    set_x(1, -80);
    set_x(2, -33);
    set_x(3, -46);
    set_x(4, -104);
    set_x(5, 7);
    set_x(6, 54);
    set_x(7, 34);
    set_x(8, 22);
    set_x(9, 58);
    set_x(10, -41);
    set_x(11, 73);
    set_x(12, -48);
    set_x(13, 103);
    set_x(14, 49);
    set_x(15, -13);
    set_x(16, 118);
    set_x(17, -117);
    set_x(18, -51);
    set_x(19, -18);
    set_x(20, -30);
    set_x(21, -89);
    set_x(22, -120);
    set_x(23, 0);
    set_x(24, -104);
    set_x(25, 95);
    set_x(26, 111);
    set_x(27, 64);
    set_x(28, -35);
    set_x(29, 107);
    set_x(30, 114);
    set_x(31, 117);
    set_x(32, 79);
    set_x(33, -7);
    set_x(34, 11);
    set_x(35, -11);
    set_x(36, 31);
    set_x(37, 14);
    set_x(38, -66);
    set_x(39, -19);
    set_x(40, -113);
    set_x(41, -101);
    set_x(42, -82);
    set_x(43, 103);
    set_x(44, 7);
    set_x(45, 38);
    set_x(46, -8);
    set_x(47, -107);
    set_x(48, -121);
    set_x(49, 92);
    set_x(50, 62);
    set_x(51, -62);
    set_x(52, 34);
    set_x(53, 13);
    set_x(54, 35);
    set_x(55, -91);
    set_x(56, -45);
    set_x(57, 7);
    set_x(58, -20);
    set_x(59, 97);
    set_x(60, 9);
    set_x(61, -106);
    set_x(62, 0);
    set_x(63, -30);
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
    set_x(0, 94);
    set_x(1, 67);
    set_x(2, -76);
    set_x(3, 62);
    set_x(4, 60);
    set_x(5, 65);
    set_x(6, 29);
    set_x(7, -79);
    set_x(8, -113);
    set_x(9, -88);
    set_x(10, 26);
    set_x(11, 41);
    set_x(12, -109);
    set_x(13, 117);
    set_x(14, -47);
    set_x(15, -13);
    set_x(16, 75);
    set_x(17, 90);
    set_x(18, -126);
    set_x(19, 97);
    set_x(20, 101);
    set_x(21, 3);
    set_x(22, -50);
    set_x(23, -10);
    set_x(24, -113);
    set_x(25, -45);
    set_x(26, -1);
    set_x(27, -96);
    set_x(28, 56);
    set_x(29, -30);
    set_x(30, -20);
    set_x(31, -70);
    set_x(32, 120);
    set_x(33, 122);
    set_x(34, -51);
    set_x(35, 25);
    set_x(36, 127);
    set_x(37, -29);
    set_x(38, 123);
    set_x(39, -97);
    set_x(40, 83);
    set_x(41, 41);
    set_x(42, -20);
    set_x(43, 118);
    set_x(44, 48);
    set_x(45, 82);
    set_x(46, 2);
    set_x(47, -40);
    set_x(48, -10);
    set_x(49, -45);
    set_x(50, 26);
    set_x(51, -95);
    set_x(52, -104);
    set_x(53, -12);
    set_x(54, 108);
    set_x(55, 53);
    set_x(56, -38);
    set_x(57, 27);
    set_x(58, 125);
    set_x(59, -70);
    set_x(60, -13);
    set_x(61, 24);
    set_x(62, -95);
    set_x(63, 33);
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
    set_x(0, 97);
    set_x(1, 77);
    set_x(2, 104);
    set_x(3, -108);
    set_x(4, -46);
    set_x(5, -41);
    set_x(6, 124);
    set_x(7, -124);
    set_x(8, -43);
    set_x(9, 85);
    set_x(10, 64);
    set_x(11, -25);
    set_x(12, -9);
    set_x(13, -67);
    set_x(14, 124);
    set_x(15, 0);
    set_x(16, 10);
    set_x(17, 81);
    set_x(18, 86);
    set_x(19, -128);
    set_x(20, 1);
    set_x(21, 92);
    set_x(22, -13);
    set_x(23, -44);
    set_x(24, -1);
    set_x(25, -49);
    set_x(26, -25);
    set_x(27, 16);
    set_x(28, 0);
    set_x(29, 26);
    set_x(30, 74);
    set_x(31, -97);
    set_x(32, -102);
    set_x(33, -69);
    set_x(34, 11);
    set_x(35, -30);
    set_x(36, -39);
    set_x(37, 53);
    set_x(38, -40);
    set_x(39, -88);
    set_x(40, -128);
    set_x(41, -39);
    set_x(42, -113);
    set_x(43, 28);
    set_x(44, 126);
    set_x(45, 118);
    set_x(46, 112);
    set_x(47, -80);
    set_x(48, 7);
    set_x(49, 102);
    set_x(50, -108);
    set_x(51, -122);
    set_x(52, -80);
    set_x(53, 36);
    set_x(54, -66);
    set_x(55, -31);
    set_x(56, -122);
    set_x(57, 105);
    set_x(58, -108);
    set_x(59, 17);
    set_x(60, 63);
    set_x(61, 36);
    set_x(62, 34);
    set_x(63, 114);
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
    set_x(0, 39);
    set_x(1, 13);
    set_x(2, -42);
    set_x(3, 40);
    set_x(4, 111);
    set_x(5, -41);
    set_x(6, -12);
    set_x(7, 63);
    set_x(8, -34);
    set_x(9, -42);
    set_x(10, -8);
    set_x(11, 113);
    set_x(12, -77);
    set_x(13, -105);
    set_x(14, 67);
    set_x(15, -60);
    set_x(16, -4);
    set_x(17, -6);
    set_x(18, -120);
    set_x(19, -102);
    set_x(20, -20);
    set_x(21, 96);
    set_x(22, -83);
    set_x(23, 25);
    set_x(24, 7);
    set_x(25, -81);
    set_x(26, 106);
    set_x(27, -115);
    set_x(28, -5);
    set_x(29, -112);
    set_x(30, 113);
    set_x(31, -97);
    set_x(32, 14);
    set_x(33, 99);
    set_x(34, -99);
    set_x(35, 50);
    set_x(36, 78);
    set_x(37, -26);
    set_x(38, -75);
    set_x(39, 31);
    set_x(40, -89);
    set_x(41, -28);
    set_x(42, 77);
    set_x(43, -72);
    set_x(44, -127);
    set_x(45, 99);
    set_x(46, -124);
    set_x(47, 34);
    set_x(48, 121);
    set_x(49, 86);
    set_x(50, -92);
    set_x(51, 58);
    set_x(52, 25);
    set_x(53, 107);
    set_x(54, 10);
    set_x(55, -128);
    set_x(56, -98);
    set_x(57, -97);
    set_x(58, 19);
    set_x(59, 83);
    set_x(60, -93);
    set_x(61, 60);
    set_x(62, 49);
    set_x(63, 61);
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
    set_x(0, -67);
    set_x(1, 93);
    set_x(2, 0);
    set_x(3, -68);
    set_x(4, -82);
    set_x(5, -12);
    set_x(6, -27);
    set_x(7, -38);
    set_x(8, -87);
    set_x(9, -72);
    set_x(10, 124);
    set_x(11, -61);
    set_x(12, 54);
    set_x(13, -94);
    set_x(14, 9);
    set_x(15, 0);
    set_x(16, -81);
    set_x(17, 78);
    set_x(18, -37);
    set_x(19, -17);
    set_x(20, -23);
    set_x(21, -59);
    set_x(22, 72);
    set_x(23, -20);
    set_x(24, -97);
    set_x(25, 53);
    set_x(26, -54);
    set_x(27, 108);
    set_x(28, 52);
    set_x(29, 112);
    set_x(30, -119);
    set_x(31, 122);
    set_x(32, 77);
    set_x(33, -35);
    set_x(34, 80);
    set_x(35, 15);
    set_x(36, -27);
    set_x(37, 8);
    set_x(38, -8);
    set_x(39, 114);
    set_x(40, -14);
    set_x(41, 118);
    set_x(42, -31);
    set_x(43, -63);
    set_x(44, 63);
    set_x(45, 46);
    set_x(46, 57);
    set_x(47, 27);
    set_x(48, -110);
    set_x(49, 115);
    set_x(50, 126);
    set_x(51, -30);
    set_x(52, -52);
    set_x(53, 15);
    set_x(54, 122);
    set_x(55, -75);
    set_x(56, -87);
    set_x(57, -49);
    set_x(58, -76);
    set_x(59, 4);
    set_x(60, 99);
    set_x(61, -82);
    set_x(62, -76);
    set_x(63, 44);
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
    set_x(0, 9);
    set_x(1, 26);
    set_x(2, 71);
    set_x(3, -98);
    set_x(4, 45);
    set_x(5, 93);
    set_x(6, -116);
    set_x(7, -12);
    set_x(8, -15);
    set_x(9, 118);
    set_x(10, -123);
    set_x(11, -109);
    set_x(12, -82);
    set_x(13, 86);
    set_x(14, 92);
    set_x(15, 53);
    set_x(16, -67);
    set_x(17, 59);
    set_x(18, -18);
    set_x(19, 116);
    set_x(20, 57);
    set_x(21, 127);
    set_x(22, 1);
    set_x(23, -31);
    set_x(24, 40);
    set_x(25, 17);
    set_x(26, -13);
    set_x(27, -21);
    set_x(28, -92);
    set_x(29, -61);
    set_x(30, 45);
    set_x(31, 123);
    set_x(32, -21);
    set_x(33, -84);
    set_x(34, 50);
    set_x(35, 27);
    set_x(36, -92);
    set_x(37, 48);
    set_x(38, -127);
    set_x(39, 7);
    set_x(40, -5);
    set_x(41, -126);
    set_x(42, 101);
    set_x(43, 21);
    set_x(44, -88);
    set_x(45, 45);
    set_x(46, 109);
    set_x(47, -17);
    set_x(48, 11);
    set_x(49, -93);
    set_x(50, -21);
    set_x(51, -44);
    set_x(52, -87);
    set_x(53, 4);
    set_x(54, -24);
    set_x(55, 95);
    set_x(56, 59);
    set_x(57, -41);
    set_x(58, 49);
    set_x(59, 72);
    set_x(60, 7);
    set_x(61, 93);
    set_x(62, -86);
    set_x(63, -95);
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
    set_x(0, -75);
    set_x(1, 76);
    set_x(2, -4);
    set_x(3, 58);
    set_x(4, 93);
    set_x(5, 45);
    set_x(6, -102);
    set_x(7, -5);
    set_x(8, -37);
    set_x(9, 39);
    set_x(10, -83);
    set_x(11, 24);
    set_x(12, -75);
    set_x(13, 115);
    set_x(14, 89);
    set_x(15, -72);
    set_x(16, -25);
    set_x(17, 45);
    set_x(18, 40);
    set_x(19, -23);
    set_x(20, 7);
    set_x(21, -100);
    set_x(22, -56);
    set_x(23, 110);
    set_x(24, 14);
    set_x(25, -57);
    set_x(26, 72);
    set_x(27, -16);
    set_x(28, 72);
    set_x(29, -31);
    set_x(30, -122);
    set_x(31, 62);
    set_x(32, -10);
    set_x(33, 111);
    set_x(34, 73);
    set_x(35, -122);
    set_x(36, 114);
    set_x(37, 97);
    set_x(38, -35);
    set_x(39, 107);
    set_x(40, 11);
    set_x(41, 44);
    set_x(42, -95);
    set_x(43, -47);
    set_x(44, 113);
    set_x(45, 33);
    set_x(46, 73);
    set_x(47, -100);
    set_x(48, -3);
    set_x(49, -37);
    set_x(50, 21);
    set_x(51, 19);
    set_x(52, 83);
    set_x(53, -84);
    set_x(54, 0);
    set_x(55, 21);
    set_x(56, -78);
    set_x(57, 16);
    set_x(58, 106);
    set_x(59, -128);
    set_x(60, -85);
    set_x(61, -81);
    set_x(62, 71);
    set_x(63, 70);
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
    set_x(0, -125);
    set_x(1, -124);
    set_x(2, -84);
    set_x(3, 43);
    set_x(4, 66);
    set_x(5, -5);
    set_x(6, 22);
    set_x(7, 18);
    set_x(8, 7);
    set_x(9, -8);
    set_x(10, -25);
    set_x(11, -71);
    set_x(12, -102);
    set_x(13, 37);
    set_x(14, 7);
    set_x(15, 36);
    set_x(16, 55);
    set_x(17, 26);
    set_x(18, 28);
    set_x(19, 25);
    set_x(20, 103);
    set_x(21, 17);
    set_x(22, 60);
    set_x(23, -69);
    set_x(24, -91);
    set_x(25, -49);
    set_x(26, 62);
    set_x(27, -106);
    set_x(28, 64);
    set_x(29, -98);
    set_x(30, 27);
    set_x(31, 60);
    set_x(32, 28);
    set_x(33, -110);
    set_x(34, -121);
    set_x(35, -97);
    set_x(36, -25);
    set_x(37, 96);
    set_x(38, -7);
    set_x(39, 75);
    set_x(40, 125);
    set_x(41, -111);
    set_x(42, 24);
    set_x(43, 102);
    set_x(44, -125);
    set_x(45, -20);
    set_x(46, -16);
    set_x(47, -118);
    set_x(48, 117);
    set_x(49, 22);
    set_x(50, -32);
    set_x(51, -56);
    set_x(52, 62);
    set_x(53, -69);
    set_x(54, 45);
    set_x(55, 109);
    set_x(56, -54);
    set_x(57, 76);
    set_x(58, -123);
    set_x(59, -76);
    set_x(60, -65);
    set_x(61, 102);
    set_x(62, 85);
    set_x(63, -12);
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
    set_x(0, -7);
    set_x(1, 30);
    set_x(2, 14);
    set_x(3, -72);
    set_x(4, 35);
    set_x(5, 75);
    set_x(6, -28);
    set_x(7, -64);
    set_x(8, -20);
    set_x(9, 37);
    set_x(10, 121);
    set_x(11, 90);
    set_x(12, -121);
    set_x(13, -62);
    set_x(14, 79);
    set_x(15, 58);
    set_x(16, 93);
    set_x(17, -43);
    set_x(18, 16);
    set_x(19, -60);
    set_x(20, -63);
    set_x(21, -101);
    set_x(22, -19);
    set_x(23, -112);
    set_x(24, 79);
    set_x(25, -49);
    set_x(26, 64);
    set_x(27, -50);
    set_x(28, -17);
    set_x(29, -52);
    set_x(30, -19);
    set_x(31, -124);
    set_x(32, 42);
    set_x(33, 59);
    set_x(34, -127);
    set_x(35, -56);
    set_x(36, -14);
    set_x(37, 60);
    set_x(38, 42);
    set_x(39, 46);
    set_x(40, 119);
    set_x(41, 118);
    set_x(42, -114);
    set_x(43, 104);
    set_x(44, 3);
    set_x(45, -9);
    set_x(46, 27);
    set_x(47, 72);
    set_x(48, 28);
    set_x(49, -116);
    set_x(50, 67);
    set_x(51, -115);
    set_x(52, -81);
    set_x(53, -32);
    set_x(54, 23);
    set_x(55, -72);
    set_x(56, -98);
    set_x(57, -37);
    set_x(58, -113);
    set_x(59, 122);
    set_x(60, 5);
    set_x(61, -64);
    set_x(62, 33);
    set_x(63, -14);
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
    set_x(0, -31);
    set_x(1, -84);
    set_x(2, -100);
    set_x(3, -32);
    set_x(4, 78);
    set_x(5, -20);
    set_x(6, 12);
    set_x(7, -77);
    set_x(8, -1);
    set_x(9, 20);
    set_x(10, -51);
    set_x(11, 79);
    set_x(12, 104);
    set_x(13, -35);
    set_x(14, 55);
    set_x(15, -106);
    set_x(16, -20);
    set_x(17, -59);
    set_x(18, -53);
    set_x(19, -26);
    set_x(20, 19);
    set_x(21, -42);
    set_x(22, -117);
    set_x(23, 56);
    set_x(24, -124);
    set_x(25, -53);
    set_x(26, 44);
    set_x(27, -19);
    set_x(28, 77);
    set_x(29, -48);
    set_x(30, -12);
    set_x(31, -62);
    set_x(32, -30);
    set_x(33, 72);
    set_x(34, -44);
    set_x(35, -26);
    set_x(36, 42);
    set_x(37, 120);
    set_x(38, -118);
    set_x(39, 107);
    set_x(40, -2);
    set_x(41, -53);
    set_x(42, -18);
    set_x(43, -37);
    set_x(44, 62);
    set_x(45, -95);
    set_x(46, -44);
    set_x(47, 19);
    set_x(48, 23);
    set_x(49, 9);
    set_x(50, 30);
    set_x(51, -120);
    set_x(52, 57);
    set_x(53, 10);
    set_x(54, 107);
    set_x(55, 47);
    set_x(56, 83);
    set_x(57, -22);
    set_x(58, 57);
    set_x(59, 45);
    set_x(60, -13);
    set_x(61, 8);
    set_x(62, -96);
    set_x(63, 10);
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
    set_x(0, 121);
    set_x(1, -27);
    set_x(2, 14);
    set_x(3, -31);
    set_x(4, 35);
    set_x(5, -119);
    set_x(6, -6);
    set_x(7, 58);
    set_x(8, 8);
    set_x(9, -94);
    set_x(10, -34);
    set_x(11, 111);
    set_x(12, -105);
    set_x(13, 11);
    set_x(14, 122);
    set_x(15, -65);
    set_x(16, -109);
    set_x(17, -105);
    set_x(18, 64);
    set_x(19, -105);
    set_x(20, -92);
    set_x(21, -77);
    set_x(22, 107);
    set_x(23, 24);
    set_x(24, 99);
    set_x(25, 26);
    set_x(26, 53);
    set_x(27, -124);
    set_x(28, 51);
    set_x(29, -25);
    set_x(30, 109);
    set_x(31, 49);
    set_x(32, -15);
    set_x(33, 26);
    set_x(34, -120);
    set_x(35, -38);
    set_x(36, 12);
    set_x(37, 66);
    set_x(38, 105);
    set_x(39, 74);
    set_x(40, 32);
    set_x(41, 2);
    set_x(42, 7);
    set_x(43, 71);
    set_x(44, -12);
    set_x(45, -36);
    set_x(46, -3);
    set_x(47, 55);
    set_x(48, 99);
    set_x(49, 114);
    set_x(50, -6);
    set_x(51, -1);
    set_x(52, -64);
    set_x(53, -35);
    set_x(54, 91);
    set_x(55, -14);
    set_x(56, 75);
    set_x(57, 109);
    set_x(58, 83);
    set_x(59, -65);
    set_x(60, -99);
    set_x(61, 99);
    set_x(62, -57);
    set_x(63, -87);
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
    set_x(0, 90);
    set_x(1, -85);
    set_x(2, 106);
    set_x(3, 60);
    set_x(4, 99);
    set_x(5, -74);
    set_x(6, -26);
    set_x(7, -58);
    set_x(8, 75);
    set_x(9, 35);
    set_x(10, -105);
    set_x(11, 87);
    set_x(12, 94);
    set_x(13, -92);
    set_x(14, 51);
    set_x(15, 85);
    set_x(16, -75);
    set_x(17, 62);
    set_x(18, 24);
    set_x(19, 5);
    set_x(20, -49);
    set_x(21, 117);
    set_x(22, -42);
    set_x(23, 105);
    set_x(24, -40);
    set_x(25, 34);
    set_x(26, 118);
    set_x(27, 93);
    set_x(28, 115);
    set_x(29, 14);
    set_x(30, 44);
    set_x(31, -78);
    set_x(32, -117);
    set_x(33, -68);
    set_x(34, -54);
    set_x(35, -58);
    set_x(36, -125);
    set_x(37, -46);
    set_x(38, 45);
    set_x(39, -33);
    set_x(40, -12);
    set_x(41, -59);
    set_x(42, 63);
    set_x(43, -103);
    set_x(44, -31);
    set_x(45, -9);
    set_x(46, -111);
    set_x(47, 101);
    set_x(48, 25);
    set_x(49, 34);
    set_x(50, -8);
    set_x(51, -93);
    set_x(52, 109);
    set_x(53, 80);
    set_x(54, -78);
    set_x(55, -103);
    set_x(56, -127);
    set_x(57, -75);
    set_x(58, -55);
    set_x(59, 121);
    set_x(60, 69);
    set_x(61, -91);
    set_x(62, 29);
    set_x(63, 71);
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
    set_x(0, 88);
    set_x(1, -58);
    set_x(2, -60);
    set_x(3, 2);
    set_x(4, 16);
    set_x(5, -90);
    set_x(6, 48);
    set_x(7, -85);
    set_x(8, 8);
    set_x(9, -9);
    set_x(10, -28);
    set_x(11, -109);
    set_x(12, -19);
    set_x(13, -54);
    set_x(14, -91);
    set_x(15, -95);
    set_x(16, 80);
    set_x(17, -9);
    set_x(18, 83);
    set_x(19, 14);
    set_x(20, -20);
    set_x(21, -93);
    set_x(22, 18);
    set_x(23, 53);
    set_x(24, -44);
    set_x(25, -126);
    set_x(26, -7);
    set_x(27, 28);
    set_x(28, 57);
    set_x(29, -123);
    set_x(30, 51);
    set_x(31, 107);
    set_x(32, -109);
    set_x(33, -98);
    set_x(34, 87);
    set_x(35, 121);
    set_x(36, 105);
    set_x(37, -110);
    set_x(38, 18);
    set_x(39, 91);
    set_x(40, -38);
    set_x(41, 69);
    set_x(42, 10);
    set_x(43, 42);
    set_x(44, 66);
    set_x(45, -47);
    set_x(46, -49);
    set_x(47, -98);
    set_x(48, 76);
    set_x(49, 22);
    set_x(50, 83);
    set_x(51, -119);
    set_x(52, 88);
    set_x(53, 80);
    set_x(54, -65);
    set_x(55, 125);
    set_x(56, -87);
    set_x(57, -46);
    set_x(58, -103);
    set_x(59, -13);
    set_x(60, 59);
    set_x(61, -82);
    set_x(62, 66);
    set_x(63, -108);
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
    set_x(0, 38);
    set_x(1, 82);
    set_x(2, -8);
    set_x(3, 119);
    set_x(4, 25);
    set_x(5, 96);
    set_x(6, 16);
    set_x(7, 71);
    set_x(8, -50);
    set_x(9, -63);
    set_x(10, 106);
    set_x(11, -25);
    set_x(12, -63);
    set_x(13, 16);
    set_x(14, -53);
    set_x(15, 44);
    set_x(16, -4);
    set_x(17, -58);
    set_x(18, 123);
    set_x(19, 59);
    set_x(20, -56);
    set_x(21, -127);
    set_x(22, -25);
    set_x(23, -123);
    set_x(24, -126);
    set_x(25, -87);
    set_x(26, 37);
    set_x(27, -123);
    set_x(28, 48);
    set_x(29, 106);
    set_x(30, -12);
    set_x(31, 29);
    set_x(32, 21);
    set_x(33, 100);
    set_x(34, 68);
    set_x(35, 78);
    set_x(36, 110);
    set_x(37, -93);
    set_x(38, 88);
    set_x(39, -100);
    set_x(40, -85);
    set_x(41, 46);
    set_x(42, -33);
    set_x(43, -45);
    set_x(44, -44);
    set_x(45, 17);
    set_x(46, -125);
    set_x(47, -99);
    set_x(48, -79);
    set_x(49, -85);
    set_x(50, 66);
    set_x(51, 38);
    set_x(52, 59);
    set_x(53, -32);
    set_x(54, -106);
    set_x(55, 27);
    set_x(56, 55);
    set_x(57, 12);
    set_x(58, -44);
    set_x(59, -73);
    set_x(60, -13);
    set_x(61, -81);
    set_x(62, -18);
    set_x(63, -48);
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
    set_x(0, -18);
    set_x(1, -116);
    set_x(2, -40);
    set_x(3, -77);
    set_x(4, -22);
    set_x(5, 118);
    set_x(6, 115);
    set_x(7, 16);
    set_x(8, -99);
    set_x(9, 94);
    set_x(10, -26);
    set_x(11, 51);
    set_x(12, -74);
    set_x(13, -72);
    set_x(14, -78);
    set_x(15, -114);
    set_x(16, -78);
    set_x(17, -50);
    set_x(18, 87);
    set_x(19, 106);
    set_x(20, -5);
    set_x(21, 105);
    set_x(22, -38);
    set_x(23, 79);
    set_x(24, -95);
    set_x(25, -72);
    set_x(26, -73);
    set_x(27, -101);
    set_x(28, -6);
    set_x(29, 63);
    set_x(30, 23);
    set_x(31, 104);
    set_x(32, -85);
    set_x(33, -81);
    set_x(34, 1);
    set_x(35, -86);
    set_x(36, -15);
    set_x(37, -105);
    set_x(38, 1);
    set_x(39, -88);
    set_x(40, -102);
    set_x(41, -23);
    set_x(42, 126);
    set_x(43, 83);
    set_x(44, 94);
    set_x(45, -1);
    set_x(46, 0);
    set_x(47, -73);
    set_x(48, 103);
    set_x(49, 69);
    set_x(50, 109);
    set_x(51, 6);
    set_x(52, -71);
    set_x(53, 86);
    set_x(54, 100);
    set_x(55, -58);
    set_x(56, -76);
    set_x(57, -16);
    set_x(58, -57);
    set_x(59, 9);
    set_x(60, 46);
    set_x(61, 89);
    set_x(62, -24);
    set_x(63, -125);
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
    set_x(0, -55);
    set_x(1, -72);
    set_x(2, 83);
    set_x(3, 68);
    set_x(4, 104);
    set_x(5, -22);
    set_x(6, -60);
    set_x(7, -82);
    set_x(8, -18);
    set_x(9, 52);
    set_x(10, 104);
    set_x(11, 86);
    set_x(12, -19);
    set_x(13, 125);
    set_x(14, -75);
    set_x(15, -41);
    set_x(16, 24);
    set_x(17, 99);
    set_x(18, -20);
    set_x(19, 119);
    set_x(20, -6);
    set_x(21, -81);
    set_x(22, 26);
    set_x(23, -128);
    set_x(24, 12);
    set_x(25, 102);
    set_x(26, 71);
    set_x(27, 105);
    set_x(28, 50);
    set_x(29, -47);
    set_x(30, -64);
    set_x(31, -34);
    set_x(32, 25);
    set_x(33, 42);
    set_x(34, -122);
    set_x(35, 8);
    set_x(36, -34);
    set_x(37, -37);
    set_x(38, 127);
    set_x(39, -76);
    set_x(40, -116);
    set_x(41, -117);
    set_x(42, -12);
    set_x(43, -118);
    set_x(44, 100);
    set_x(45, 107);
    set_x(46, 35);
    set_x(47, -82);
    set_x(48, -22);
    set_x(49, -120);
    set_x(50, 127);
    set_x(51, 82);
    set_x(52, 109);
    set_x(53, -109);
    set_x(54, 62);
    set_x(55, -87);
    set_x(56, 33);
    set_x(57, -65);
    set_x(58, -46);
    set_x(59, -72);
    set_x(60, 37);
    set_x(61, -73);
    set_x(62, -2);
    set_x(63, -90);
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
    set_x(0, 90);
    set_x(1, 72);
    set_x(2, 42);
    set_x(3, 5);
    set_x(4, 38);
    set_x(5, 65);
    set_x(6, 109);
    set_x(7, -59);
    set_x(8, -51);
    set_x(9, 55);
    set_x(10, 71);
    set_x(11, -42);
    set_x(12, 112);
    set_x(13, 9);
    set_x(14, 86);
    set_x(15, 26);
    set_x(16, 46);
    set_x(17, -87);
    set_x(18, -63);
    set_x(19, 55);
    set_x(20, -42);
    set_x(21, 46);
    set_x(22, 45);
    set_x(23, -115);
    set_x(24, -74);
    set_x(25, -41);
    set_x(26, -19);
    set_x(27, -75);
    set_x(28, -4);
    set_x(29, 2);
    set_x(30, 85);
    set_x(31, -72);
    set_x(32, 125);
    set_x(33, 36);
    set_x(34, 78);
    set_x(35, -87);
    set_x(36, -48);
    set_x(37, -85);
    set_x(38, 121);
    set_x(39, -54);
    set_x(40, 32);
    set_x(41, 12);
    set_x(42, -61);
    set_x(43, 23);
    set_x(44, -125);
    set_x(45, -117);
    set_x(46, 66);
    set_x(47, -37);
    set_x(48, 77);
    set_x(49, 55);
    set_x(50, 119);
    set_x(51, -36);
    set_x(52, 62);
    set_x(53, -46);
    set_x(54, -91);
    set_x(55, 37);
    set_x(56, 125);
    set_x(57, 16);
    set_x(58, -78);
    set_x(59, -24);
    set_x(60, 86);
    set_x(61, -36);
    set_x(62, 112);
    set_x(63, -69);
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
    set_x(0, -108);
    set_x(1, -31);
    set_x(2, 65);
    set_x(3, 84);
    set_x(4, -37);
    set_x(5, -113);
    set_x(6, -128);
    set_x(7, 111);
    set_x(8, -61);
    set_x(9, -56);
    set_x(10, 30);
    set_x(11, -73);
    set_x(12, 23);
    set_x(13, 72);
    set_x(14, -60);
    set_x(15, -20);
    set_x(16, 3);
    set_x(17, -8);
    set_x(18, -10);
    set_x(19, -44);
    set_x(20, -19);
    set_x(21, 60);
    set_x(22, 111);
    set_x(23, -80);
    set_x(24, -82);
    set_x(25, 10);
    set_x(26, -17);
    set_x(27, 92);
    set_x(28, -106);
    set_x(29, -32);
    set_x(30, -58);
    set_x(31, 92);
    set_x(32, -59);
    set_x(33, -61);
    set_x(34, -58);
    set_x(35, -65);
    set_x(36, 115);
    set_x(37, 18);
    set_x(38, 110);
    set_x(39, 34);
    set_x(40, 11);
    set_x(41, -10);
    set_x(42, 35);
    set_x(43, 75);
    set_x(44, -57);
    set_x(45, -15);
    set_x(46, 10);
    set_x(47, 33);
    set_x(48, 21);
    set_x(49, 101);
    set_x(50, -70);
    set_x(51, -101);
    set_x(52, -89);
    set_x(53, 45);
    set_x(54, -76);
    set_x(55, 23);
    set_x(56, -80);
    set_x(57, 11);
    set_x(58, 104);
    set_x(59, -41);
    set_x(60, 0);
    set_x(61, -121);
    set_x(62, 15);
    set_x(63, -106);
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
    set_x(0, 35);
    set_x(1, -16);
    set_x(2, 73);
    set_x(3, -102);
    set_x(4, 17);
    set_x(5, 93);
    set_x(6, 28);
    set_x(7, 25);
    set_x(8, -41);
    set_x(9, -117);
    set_x(10, 34);
    set_x(11, 56);
    set_x(12, -68);
    set_x(13, -57);
    set_x(14, -75);
    set_x(15, 68);
    set_x(16, -107);
    set_x(17, -89);
    set_x(18, -30);
    set_x(19, -51);
    set_x(20, 61);
    set_x(21, -72);
    set_x(22, -127);
    set_x(23, -32);
    set_x(24, 38);
    set_x(25, 23);
    set_x(26, -115);
    set_x(27, 18);
    set_x(28, 42);
    set_x(29, -86);
    set_x(30, 3);
    set_x(31, 12);
    set_x(32, 115);
    set_x(33, -44);
    set_x(34, 51);
    set_x(35, -54);
    set_x(36, 112);
    set_x(37, 50);
    set_x(38, 21);
    set_x(39, 49);
    set_x(40, 51);
    set_x(41, -97);
    set_x(42, -65);
    set_x(43, 22);
    set_x(44, -79);
    set_x(45, 29);
    set_x(46, 28);
    set_x(47, -119);
    set_x(48, -1);
    set_x(49, 14);
    set_x(50, -83);
    set_x(51, 5);
    set_x(52, -39);
    set_x(53, 23);
    set_x(54, 127);
    set_x(55, -128);
    set_x(56, 33);
    set_x(57, -80);
    set_x(58, -3);
    set_x(59, -96);
    set_x(60, 1);
    set_x(61, 94);
    set_x(62, -89);
    set_x(63, 78);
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
    set_x(0, -65);
    set_x(1, 93);
    set_x(2, -91);
    set_x(3, -70);
    set_x(4, 110);
    set_x(5, 39);
    set_x(6, -26);
    set_x(7, -21);
    set_x(8, 119);
    set_x(9, -128);
    set_x(10, -113);
    set_x(11, -117);
    set_x(12, 1);
    set_x(13, 24);
    set_x(14, 75);
    set_x(15, 120);
    set_x(16, 89);
    set_x(17, -113);
    set_x(18, 28);
    set_x(19, 117);
    set_x(20, 11);
    set_x(21, -25);
    set_x(22, 125);
    set_x(23, 57);
    set_x(24, 60);
    set_x(25, -17);
    set_x(26, -21);
    set_x(27, -84);
    set_x(28, -86);
    set_x(29, 126);
    set_x(30, 106);
    set_x(31, -46);
    set_x(32, 47);
    set_x(33, -7);
    set_x(34, -77);
    set_x(35, -104);
    set_x(36, 108);
    set_x(37, -93);
    set_x(38, -38);
    set_x(39, 44);
    set_x(40, 39);
    set_x(41, -12);
    set_x(42, 50);
    set_x(43, 9);
    set_x(44, -105);
    set_x(45, 50);
    set_x(46, -89);
    set_x(47, 39);
    set_x(48, 79);
    set_x(49, 8);
    set_x(50, -39);
    set_x(51, 106);
    set_x(52, -26);
    set_x(53, -89);
    set_x(54, 121);
    set_x(55, -76);
    set_x(56, 88);
    set_x(57, -21);
    set_x(58, 6);
    set_x(59, 117);
    set_x(60, -79);
    set_x(61, 24);
    set_x(62, 54);
    set_x(63, 11);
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
    set_x(0, 91);
    set_x(1, 22);
    set_x(2, -71);
    set_x(3, -105);
    set_x(4, 92);
    set_x(5, 100);
    set_x(6, -20);
    set_x(7, 57);
    set_x(8, 0);
    set_x(9, -84);
    set_x(10, 12);
    set_x(11, 87);
    set_x(12, 55);
    set_x(13, -103);
    set_x(14, -50);
    set_x(15, -89);
    set_x(16, 24);
    set_x(17, 26);
    set_x(18, 85);
    set_x(19, 105);
    set_x(20, -88);
    set_x(21, 88);
    set_x(22, 20);
    set_x(23, -57);
    set_x(24, 25);
    set_x(25, 35);
    set_x(26, -31);
    set_x(27, -55);
    set_x(28, 73);
    set_x(29, -47);
    set_x(30, 36);
    set_x(31, 9);
    set_x(32, 121);
    set_x(33, -20);
    set_x(34, -13);
    set_x(35, 79);
    set_x(36, -117);
    set_x(37, 7);
    set_x(38, -37);
    set_x(39, -92);
    set_x(40, 36);
    set_x(41, -16);
    set_x(42, 12);
    set_x(43, -122);
    set_x(44, 74);
    set_x(45, 116);
    set_x(46, 68);
    set_x(47, 107);
    set_x(48, -64);
    set_x(49, 12);
    set_x(50, 0);
    set_x(51, 8);
    set_x(52, -57);
    set_x(53, -63);
    set_x(54, 11);
    set_x(55, 74);
    set_x(56, -113);
    set_x(57, -48);
    set_x(58, 37);
    set_x(59, 47);
    set_x(60, -63);
    set_x(61, -55);
    set_x(62, -10);
    set_x(63, 110);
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
    set_x(0, 35);
    set_x(1, 99);
    set_x(2, -93);
    set_x(3, -6);
    set_x(4, 75);
    set_x(5, -77);
    set_x(6, -64);
    set_x(7, -46);
    set_x(8, 45);
    set_x(9, -13);
    set_x(10, 20);
    set_x(11, 67);
    set_x(12, -116);
    set_x(13, 19);
    set_x(14, -6);
    set_x(15, 120);
    set_x(16, -1);
    set_x(17, 46);
    set_x(18, -58);
    set_x(19, -1);
    set_x(20, -27);
    set_x(21, 2);
    set_x(22, 11);
    set_x(23, -96);
    set_x(24, -58);
    set_x(25, -87);
    set_x(26, 43);
    set_x(27, 124);
    set_x(28, 121);
    set_x(29, 25);
    set_x(30, 24);
    set_x(31, -39);
    set_x(32, -75);
    set_x(33, -58);
    set_x(34, -79);
    set_x(35, -11);
    set_x(36, -74);
    set_x(37, 72);
    set_x(38, -2);
    set_x(39, -57);
    set_x(40, -109);
    set_x(41, 104);
    set_x(42, -112);
    set_x(43, 0);
    set_x(44, 63);
    set_x(45, 29);
    set_x(46, 49);
    set_x(47, 27);
    set_x(48, 127);
    set_x(49, 65);
    set_x(50, 50);
    set_x(51, -61);
    set_x(52, 114);
    set_x(53, 57);
    set_x(54, 121);
    set_x(55, 115);
    set_x(56, -100);
    set_x(57, -86);
    set_x(58, 55);
    set_x(59, 104);
    set_x(60, 66);
    set_x(61, -12);
    set_x(62, -124);
    set_x(63, -26);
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
