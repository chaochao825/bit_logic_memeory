`timescale 1ns/1ps
module tb_ft_c08_l20_v_t16_h45701075;
  localparam int XW = 8;
  localparam int ACCW = 32;
  localparam int N = 64;
  localparam int M = 16;
  logic signed [N*XW-1:0] i_x_flat;
  logic signed [M*ACCW-1:0] y_direct;
  logic signed [M*ACCW-1:0] y_pair;
  logic signed [M*ACCW-1:0] y_cse;

  ft_c08_l20_v_t16_h45701075_direct u_direct (
      .i_x_flat(i_x_flat),
      .o_y_flat(y_direct)
  );
  ft_c08_l20_v_t16_h45701075_copyneg u_pair (
      .i_x_flat(i_x_flat),
      .o_y_flat(y_pair)
  );
  ft_c08_l20_v_t16_h45701075_signed_cse u_cse (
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
            0: expected_y = 32'sd68;
            1: expected_y = -32'sd11;
            2: expected_y = -32'sd22;
            3: expected_y = 32'sd77;
            4: expected_y = -32'sd1;
            5: expected_y = 32'sd35;
            6: expected_y = -32'sd9;
            7: expected_y = 32'sd98;
            8: expected_y = 32'sd122;
            9: expected_y = -32'sd144;
            10: expected_y = 32'sd32;
            11: expected_y = 32'sd76;
            12: expected_y = 32'sd44;
            13: expected_y = -32'sd56;
            14: expected_y = -32'sd122;
            15: expected_y = 32'sd54;
            default: expected_y = '0;
          endcase
        end
        5: begin
          case (row)
            0: expected_y = 32'sd556;
            1: expected_y = -32'sd74;
            2: expected_y = -32'sd232;
            3: expected_y = -32'sd314;
            4: expected_y = -32'sd447;
            5: expected_y = 32'sd78;
            6: expected_y = 32'sd860;
            7: expected_y = -32'sd144;
            8: expected_y = 32'sd159;
            9: expected_y = -32'sd1046;
            10: expected_y = -32'sd1306;
            11: expected_y = 32'sd54;
            12: expected_y = 32'sd428;
            13: expected_y = 32'sd544;
            14: expected_y = -32'sd600;
            15: expected_y = -32'sd398;
            default: expected_y = '0;
          endcase
        end
        6: begin
          case (row)
            0: expected_y = -32'sd892;
            1: expected_y = 32'sd689;
            2: expected_y = -32'sd685;
            3: expected_y = 32'sd455;
            4: expected_y = -32'sd372;
            5: expected_y = 32'sd796;
            6: expected_y = -32'sd212;
            7: expected_y = 32'sd489;
            8: expected_y = 32'sd307;
            9: expected_y = -32'sd164;
            10: expected_y = 32'sd388;
            11: expected_y = -32'sd413;
            12: expected_y = -32'sd120;
            13: expected_y = 32'sd94;
            14: expected_y = 32'sd643;
            15: expected_y = 32'sd70;
            default: expected_y = '0;
          endcase
        end
        7: begin
          case (row)
            0: expected_y = 32'sd311;
            1: expected_y = -32'sd284;
            2: expected_y = -32'sd273;
            3: expected_y = 32'sd693;
            4: expected_y = -32'sd23;
            5: expected_y = -32'sd349;
            6: expected_y = 32'sd257;
            7: expected_y = 32'sd589;
            8: expected_y = 32'sd69;
            9: expected_y = 32'sd464;
            10: expected_y = 32'sd149;
            11: expected_y = -32'sd280;
            12: expected_y = 32'sd230;
            13: expected_y = 32'sd65;
            14: expected_y = -32'sd144;
            15: expected_y = -32'sd179;
            default: expected_y = '0;
          endcase
        end
        8: begin
          case (row)
            0: expected_y = -32'sd289;
            1: expected_y = 32'sd692;
            2: expected_y = -32'sd144;
            3: expected_y = -32'sd252;
            4: expected_y = 32'sd87;
            5: expected_y = -32'sd408;
            6: expected_y = -32'sd803;
            7: expected_y = -32'sd608;
            8: expected_y = -32'sd221;
            9: expected_y = 32'sd384;
            10: expected_y = -32'sd137;
            11: expected_y = 32'sd171;
            12: expected_y = -32'sd362;
            13: expected_y = 32'sd470;
            14: expected_y = 32'sd560;
            15: expected_y = 32'sd650;
            default: expected_y = '0;
          endcase
        end
        9: begin
          case (row)
            0: expected_y = 32'sd303;
            1: expected_y = -32'sd236;
            2: expected_y = 32'sd161;
            3: expected_y = 32'sd498;
            4: expected_y = -32'sd178;
            5: expected_y = -32'sd60;
            6: expected_y = -32'sd868;
            7: expected_y = -32'sd767;
            8: expected_y = 32'sd220;
            9: expected_y = -32'sd480;
            10: expected_y = -32'sd489;
            11: expected_y = -32'sd524;
            12: expected_y = -32'sd1619;
            13: expected_y = 32'sd186;
            14: expected_y = -32'sd240;
            15: expected_y = 32'sd28;
            default: expected_y = '0;
          endcase
        end
        10: begin
          case (row)
            0: expected_y = -32'sd20;
            1: expected_y = 32'sd118;
            2: expected_y = 32'sd486;
            3: expected_y = -32'sd774;
            4: expected_y = 32'sd237;
            5: expected_y = 32'sd698;
            6: expected_y = -32'sd82;
            7: expected_y = 32'sd462;
            8: expected_y = 32'sd572;
            9: expected_y = 32'sd173;
            10: expected_y = 32'sd41;
            11: expected_y = 32'sd133;
            12: expected_y = 32'sd476;
            13: expected_y = -32'sd182;
            14: expected_y = -32'sd79;
            15: expected_y = 32'sd39;
            default: expected_y = '0;
          endcase
        end
        11: begin
          case (row)
            0: expected_y = 32'sd73;
            1: expected_y = 32'sd26;
            2: expected_y = 32'sd480;
            3: expected_y = 32'sd850;
            4: expected_y = 32'sd123;
            5: expected_y = 32'sd401;
            6: expected_y = 32'sd311;
            7: expected_y = 32'sd320;
            8: expected_y = 32'sd70;
            9: expected_y = 32'sd350;
            10: expected_y = -32'sd257;
            11: expected_y = 32'sd139;
            12: expected_y = 32'sd182;
            13: expected_y = 32'sd49;
            14: expected_y = 32'sd146;
            15: expected_y = -32'sd297;
            default: expected_y = '0;
          endcase
        end
        12: begin
          case (row)
            0: expected_y = 32'sd119;
            1: expected_y = 32'sd788;
            2: expected_y = 32'sd199;
            3: expected_y = -32'sd234;
            4: expected_y = 32'sd195;
            5: expected_y = -32'sd60;
            6: expected_y = -32'sd227;
            7: expected_y = 32'sd80;
            8: expected_y = -32'sd672;
            9: expected_y = -32'sd890;
            10: expected_y = 32'sd20;
            11: expected_y = 32'sd1130;
            12: expected_y = 32'sd663;
            13: expected_y = -32'sd583;
            14: expected_y = -32'sd827;
            15: expected_y = -32'sd195;
            default: expected_y = '0;
          endcase
        end
        13: begin
          case (row)
            0: expected_y = -32'sd127;
            1: expected_y = -32'sd186;
            2: expected_y = 32'sd116;
            3: expected_y = -32'sd841;
            4: expected_y = -32'sd334;
            5: expected_y = 32'sd92;
            6: expected_y = 32'sd50;
            7: expected_y = 32'sd141;
            8: expected_y = -32'sd374;
            9: expected_y = -32'sd46;
            10: expected_y = -32'sd83;
            11: expected_y = 32'sd380;
            12: expected_y = 32'sd263;
            13: expected_y = 32'sd263;
            14: expected_y = -32'sd411;
            15: expected_y = -32'sd475;
            default: expected_y = '0;
          endcase
        end
        14: begin
          case (row)
            0: expected_y = 32'sd693;
            1: expected_y = -32'sd664;
            2: expected_y = 32'sd230;
            3: expected_y = -32'sd101;
            4: expected_y = -32'sd855;
            5: expected_y = -32'sd60;
            6: expected_y = -32'sd367;
            7: expected_y = -32'sd999;
            8: expected_y = -32'sd55;
            9: expected_y = 32'sd125;
            10: expected_y = 32'sd524;
            11: expected_y = -32'sd213;
            12: expected_y = 32'sd180;
            13: expected_y = -32'sd644;
            14: expected_y = -32'sd22;
            15: expected_y = 32'sd230;
            default: expected_y = '0;
          endcase
        end
        15: begin
          case (row)
            0: expected_y = -32'sd8;
            1: expected_y = -32'sd305;
            2: expected_y = -32'sd168;
            3: expected_y = -32'sd520;
            4: expected_y = -32'sd18;
            5: expected_y = 32'sd204;
            6: expected_y = 32'sd255;
            7: expected_y = 32'sd86;
            8: expected_y = 32'sd265;
            9: expected_y = -32'sd42;
            10: expected_y = 32'sd210;
            11: expected_y = 32'sd856;
            12: expected_y = 32'sd191;
            13: expected_y = -32'sd30;
            14: expected_y = -32'sd555;
            15: expected_y = -32'sd384;
            default: expected_y = '0;
          endcase
        end
        16: begin
          case (row)
            0: expected_y = 32'sd502;
            1: expected_y = 32'sd104;
            2: expected_y = 32'sd140;
            3: expected_y = -32'sd51;
            4: expected_y = -32'sd604;
            5: expected_y = -32'sd138;
            6: expected_y = 32'sd883;
            7: expected_y = 32'sd594;
            8: expected_y = 32'sd126;
            9: expected_y = -32'sd256;
            10: expected_y = -32'sd968;
            11: expected_y = -32'sd312;
            12: expected_y = 32'sd205;
            13: expected_y = -32'sd381;
            14: expected_y = 32'sd711;
            15: expected_y = -32'sd963;
            default: expected_y = '0;
          endcase
        end
        17: begin
          case (row)
            0: expected_y = -32'sd447;
            1: expected_y = -32'sd323;
            2: expected_y = 32'sd15;
            3: expected_y = -32'sd808;
            4: expected_y = 32'sd77;
            5: expected_y = 32'sd232;
            6: expected_y = 32'sd621;
            7: expected_y = 32'sd142;
            8: expected_y = 32'sd79;
            9: expected_y = -32'sd365;
            10: expected_y = 32'sd292;
            11: expected_y = -32'sd91;
            12: expected_y = 32'sd370;
            13: expected_y = 32'sd258;
            14: expected_y = -32'sd10;
            15: expected_y = -32'sd475;
            default: expected_y = '0;
          endcase
        end
        18: begin
          case (row)
            0: expected_y = -32'sd417;
            1: expected_y = -32'sd321;
            2: expected_y = 32'sd229;
            3: expected_y = 32'sd658;
            4: expected_y = 32'sd552;
            5: expected_y = 32'sd107;
            6: expected_y = 32'sd844;
            7: expected_y = 32'sd441;
            8: expected_y = 32'sd781;
            9: expected_y = 32'sd149;
            10: expected_y = 32'sd358;
            11: expected_y = 32'sd13;
            12: expected_y = -32'sd35;
            13: expected_y = 32'sd80;
            14: expected_y = 32'sd892;
            15: expected_y = 32'sd663;
            default: expected_y = '0;
          endcase
        end
        19: begin
          case (row)
            0: expected_y = -32'sd233;
            1: expected_y = 32'sd1152;
            2: expected_y = -32'sd73;
            3: expected_y = 32'sd912;
            4: expected_y = 32'sd656;
            5: expected_y = -32'sd463;
            6: expected_y = -32'sd791;
            7: expected_y = -32'sd639;
            8: expected_y = 32'sd404;
            9: expected_y = -32'sd89;
            10: expected_y = -32'sd283;
            11: expected_y = -32'sd29;
            12: expected_y = -32'sd338;
            13: expected_y = 32'sd153;
            14: expected_y = -32'sd203;
            15: expected_y = 32'sd84;
            default: expected_y = '0;
          endcase
        end
        20: begin
          case (row)
            0: expected_y = -32'sd469;
            1: expected_y = -32'sd8;
            2: expected_y = -32'sd406;
            3: expected_y = -32'sd683;
            4: expected_y = -32'sd42;
            5: expected_y = -32'sd476;
            6: expected_y = 32'sd439;
            7: expected_y = -32'sd40;
            8: expected_y = -32'sd480;
            9: expected_y = -32'sd617;
            10: expected_y = -32'sd313;
            11: expected_y = -32'sd189;
            12: expected_y = -32'sd381;
            13: expected_y = 32'sd655;
            14: expected_y = -32'sd631;
            15: expected_y = -32'sd628;
            default: expected_y = '0;
          endcase
        end
        21: begin
          case (row)
            0: expected_y = 32'sd41;
            1: expected_y = 32'sd424;
            2: expected_y = 32'sd154;
            3: expected_y = 32'sd191;
            4: expected_y = 32'sd157;
            5: expected_y = -32'sd330;
            6: expected_y = -32'sd172;
            7: expected_y = -32'sd353;
            8: expected_y = 32'sd474;
            9: expected_y = -32'sd326;
            10: expected_y = -32'sd109;
            11: expected_y = 32'sd636;
            12: expected_y = -32'sd571;
            13: expected_y = -32'sd297;
            14: expected_y = 32'sd321;
            15: expected_y = 32'sd683;
            default: expected_y = '0;
          endcase
        end
        22: begin
          case (row)
            0: expected_y = -32'sd467;
            1: expected_y = 32'sd72;
            2: expected_y = 32'sd319;
            3: expected_y = -32'sd403;
            4: expected_y = 32'sd150;
            5: expected_y = -32'sd107;
            6: expected_y = 32'sd171;
            7: expected_y = 32'sd70;
            8: expected_y = 32'sd264;
            9: expected_y = -32'sd290;
            10: expected_y = 32'sd370;
            11: expected_y = 32'sd947;
            12: expected_y = -32'sd29;
            13: expected_y = -32'sd46;
            14: expected_y = -32'sd674;
            15: expected_y = 32'sd110;
            default: expected_y = '0;
          endcase
        end
        23: begin
          case (row)
            0: expected_y = -32'sd118;
            1: expected_y = 32'sd499;
            2: expected_y = -32'sd128;
            3: expected_y = 32'sd539;
            4: expected_y = 32'sd181;
            5: expected_y = -32'sd281;
            6: expected_y = 32'sd335;
            7: expected_y = -32'sd446;
            8: expected_y = 32'sd489;
            9: expected_y = 32'sd33;
            10: expected_y = -32'sd562;
            11: expected_y = -32'sd883;
            12: expected_y = 32'sd325;
            13: expected_y = -32'sd281;
            14: expected_y = 32'sd144;
            15: expected_y = -32'sd94;
            default: expected_y = '0;
          endcase
        end
        24: begin
          case (row)
            0: expected_y = -32'sd144;
            1: expected_y = 32'sd392;
            2: expected_y = 32'sd199;
            3: expected_y = -32'sd677;
            4: expected_y = -32'sd662;
            5: expected_y = -32'sd48;
            6: expected_y = -32'sd700;
            7: expected_y = -32'sd21;
            8: expected_y = -32'sd642;
            9: expected_y = -32'sd773;
            10: expected_y = -32'sd650;
            11: expected_y = -32'sd281;
            12: expected_y = -32'sd503;
            13: expected_y = 32'sd643;
            14: expected_y = -32'sd335;
            15: expected_y = -32'sd198;
            default: expected_y = '0;
          endcase
        end
        25: begin
          case (row)
            0: expected_y = 32'sd374;
            1: expected_y = -32'sd1621;
            2: expected_y = -32'sd224;
            3: expected_y = 32'sd777;
            4: expected_y = -32'sd656;
            5: expected_y = -32'sd1065;
            6: expected_y = 32'sd113;
            7: expected_y = -32'sd656;
            8: expected_y = 32'sd310;
            9: expected_y = -32'sd97;
            10: expected_y = -32'sd220;
            11: expected_y = 32'sd418;
            12: expected_y = -32'sd757;
            13: expected_y = -32'sd1112;
            14: expected_y = -32'sd306;
            15: expected_y = 32'sd164;
            default: expected_y = '0;
          endcase
        end
        26: begin
          case (row)
            0: expected_y = 32'sd416;
            1: expected_y = 32'sd253;
            2: expected_y = 32'sd69;
            3: expected_y = -32'sd248;
            4: expected_y = -32'sd173;
            5: expected_y = -32'sd404;
            6: expected_y = 32'sd216;
            7: expected_y = 32'sd787;
            8: expected_y = -32'sd711;
            9: expected_y = -32'sd899;
            10: expected_y = 32'sd134;
            11: expected_y = -32'sd337;
            12: expected_y = 32'sd159;
            13: expected_y = -32'sd64;
            14: expected_y = -32'sd101;
            15: expected_y = 32'sd552;
            default: expected_y = '0;
          endcase
        end
        27: begin
          case (row)
            0: expected_y = 32'sd248;
            1: expected_y = 32'sd360;
            2: expected_y = 32'sd568;
            3: expected_y = 32'sd218;
            4: expected_y = -32'sd160;
            5: expected_y = -32'sd520;
            6: expected_y = 32'sd817;
            7: expected_y = 32'sd687;
            8: expected_y = -32'sd254;
            9: expected_y = 32'sd41;
            10: expected_y = -32'sd184;
            11: expected_y = -32'sd605;
            12: expected_y = 32'sd307;
            13: expected_y = 32'sd320;
            14: expected_y = 32'sd6;
            15: expected_y = 32'sd666;
            default: expected_y = '0;
          endcase
        end
        28: begin
          case (row)
            0: expected_y = -32'sd138;
            1: expected_y = 32'sd427;
            2: expected_y = -32'sd810;
            3: expected_y = 32'sd56;
            4: expected_y = 32'sd407;
            5: expected_y = 32'sd152;
            6: expected_y = 32'sd626;
            7: expected_y = -32'sd166;
            8: expected_y = 32'sd234;
            9: expected_y = -32'sd116;
            10: expected_y = 32'sd718;
            11: expected_y = -32'sd274;
            12: expected_y = 32'sd600;
            13: expected_y = -32'sd791;
            14: expected_y = 32'sd603;
            15: expected_y = 32'sd65;
            default: expected_y = '0;
          endcase
        end
        29: begin
          case (row)
            0: expected_y = 32'sd30;
            1: expected_y = 32'sd185;
            2: expected_y = -32'sd45;
            3: expected_y = -32'sd135;
            4: expected_y = 32'sd555;
            5: expected_y = -32'sd221;
            6: expected_y = 32'sd723;
            7: expected_y = 32'sd1186;
            8: expected_y = 32'sd429;
            9: expected_y = 32'sd266;
            10: expected_y = 32'sd746;
            11: expected_y = 32'sd95;
            12: expected_y = 32'sd613;
            13: expected_y = -32'sd73;
            14: expected_y = -32'sd178;
            15: expected_y = 32'sd484;
            default: expected_y = '0;
          endcase
        end
        30: begin
          case (row)
            0: expected_y = -32'sd205;
            1: expected_y = 32'sd660;
            2: expected_y = -32'sd56;
            3: expected_y = -32'sd130;
            4: expected_y = -32'sd309;
            5: expected_y = -32'sd553;
            6: expected_y = -32'sd113;
            7: expected_y = -32'sd366;
            8: expected_y = -32'sd190;
            9: expected_y = -32'sd441;
            10: expected_y = 32'sd672;
            11: expected_y = -32'sd123;
            12: expected_y = 32'sd762;
            13: expected_y = 32'sd138;
            14: expected_y = 32'sd79;
            15: expected_y = -32'sd454;
            default: expected_y = '0;
          endcase
        end
        31: begin
          case (row)
            0: expected_y = -32'sd441;
            1: expected_y = 32'sd123;
            2: expected_y = -32'sd1102;
            3: expected_y = 32'sd75;
            4: expected_y = -32'sd103;
            5: expected_y = -32'sd182;
            6: expected_y = -32'sd187;
            7: expected_y = 32'sd197;
            8: expected_y = 32'sd60;
            9: expected_y = 32'sd63;
            10: expected_y = 32'sd331;
            11: expected_y = -32'sd78;
            12: expected_y = -32'sd148;
            13: expected_y = -32'sd85;
            14: expected_y = -32'sd150;
            15: expected_y = -32'sd14;
            default: expected_y = '0;
          endcase
        end
        32: begin
          case (row)
            0: expected_y = 32'sd1093;
            1: expected_y = -32'sd346;
            2: expected_y = 32'sd20;
            3: expected_y = -32'sd2;
            4: expected_y = -32'sd457;
            5: expected_y = -32'sd431;
            6: expected_y = -32'sd347;
            7: expected_y = -32'sd1106;
            8: expected_y = 32'sd141;
            9: expected_y = 32'sd698;
            10: expected_y = 32'sd32;
            11: expected_y = 32'sd1090;
            12: expected_y = -32'sd782;
            13: expected_y = -32'sd668;
            14: expected_y = -32'sd168;
            15: expected_y = 32'sd287;
            default: expected_y = '0;
          endcase
        end
        33: begin
          case (row)
            0: expected_y = -32'sd544;
            1: expected_y = -32'sd302;
            2: expected_y = 32'sd147;
            3: expected_y = 32'sd297;
            4: expected_y = -32'sd65;
            5: expected_y = -32'sd405;
            6: expected_y = -32'sd610;
            7: expected_y = -32'sd690;
            8: expected_y = 32'sd2;
            9: expected_y = -32'sd867;
            10: expected_y = 32'sd51;
            11: expected_y = 32'sd662;
            12: expected_y = -32'sd417;
            13: expected_y = 32'sd133;
            14: expected_y = 32'sd441;
            15: expected_y = 32'sd258;
            default: expected_y = '0;
          endcase
        end
        34: begin
          case (row)
            0: expected_y = -32'sd472;
            1: expected_y = 32'sd1132;
            2: expected_y = -32'sd300;
            3: expected_y = 32'sd464;
            4: expected_y = 32'sd370;
            5: expected_y = -32'sd985;
            6: expected_y = -32'sd406;
            7: expected_y = -32'sd148;
            8: expected_y = -32'sd711;
            9: expected_y = -32'sd434;
            10: expected_y = 32'sd114;
            11: expected_y = -32'sd475;
            12: expected_y = -32'sd131;
            13: expected_y = 32'sd604;
            14: expected_y = 32'sd6;
            15: expected_y = 32'sd257;
            default: expected_y = '0;
          endcase
        end
        35: begin
          case (row)
            0: expected_y = 32'sd1060;
            1: expected_y = 32'sd158;
            2: expected_y = 32'sd862;
            3: expected_y = -32'sd179;
            4: expected_y = -32'sd185;
            5: expected_y = -32'sd176;
            6: expected_y = -32'sd85;
            7: expected_y = 32'sd389;
            8: expected_y = -32'sd580;
            9: expected_y = 32'sd651;
            10: expected_y = 32'sd1130;
            11: expected_y = 32'sd309;
            12: expected_y = -32'sd271;
            13: expected_y = 32'sd123;
            14: expected_y = -32'sd204;
            15: expected_y = 32'sd289;
            default: expected_y = '0;
          endcase
        end
        36: begin
          case (row)
            0: expected_y = 32'sd7;
            1: expected_y = 32'sd901;
            2: expected_y = -32'sd476;
            3: expected_y = 32'sd406;
            4: expected_y = 32'sd324;
            5: expected_y = 32'sd174;
            6: expected_y = 32'sd162;
            7: expected_y = -32'sd663;
            8: expected_y = -32'sd124;
            9: expected_y = -32'sd775;
            10: expected_y = -32'sd107;
            11: expected_y = -32'sd447;
            12: expected_y = -32'sd1201;
            13: expected_y = 32'sd165;
            14: expected_y = 32'sd413;
            15: expected_y = 32'sd1097;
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
    set_x(5, -44);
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
    set_x(38, -23);
    set_x(39, 0);
    set_x(40, 0);
    set_x(41, 0);
    set_x(42, 0);
    set_x(43, 0);
    set_x(44, 0);
    set_x(45, 0);
    set_x(46, 0);
    set_x(47, -45);
    set_x(48, 0);
    set_x(49, 0);
    set_x(50, 0);
    set_x(51, 0);
    set_x(52, 77);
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
    set_x(0, -52);
    set_x(1, -109);
    set_x(2, 84);
    set_x(3, -31);
    set_x(4, -16);
    set_x(5, 114);
    set_x(6, -57);
    set_x(7, 108);
    set_x(8, -121);
    set_x(9, -98);
    set_x(10, 72);
    set_x(11, 3);
    set_x(12, -74);
    set_x(13, -15);
    set_x(14, -37);
    set_x(15, 62);
    set_x(16, -44);
    set_x(17, 69);
    set_x(18, 14);
    set_x(19, 8);
    set_x(20, 5);
    set_x(21, -127);
    set_x(22, 35);
    set_x(23, -76);
    set_x(24, 84);
    set_x(25, -94);
    set_x(26, 126);
    set_x(27, -103);
    set_x(28, 42);
    set_x(29, 126);
    set_x(30, 52);
    set_x(31, 40);
    set_x(32, 20);
    set_x(33, 74);
    set_x(34, -8);
    set_x(35, -120);
    set_x(36, 38);
    set_x(37, 10);
    set_x(38, -123);
    set_x(39, 66);
    set_x(40, 49);
    set_x(41, -126);
    set_x(42, 88);
    set_x(43, 51);
    set_x(44, 54);
    set_x(45, -108);
    set_x(46, -98);
    set_x(47, -110);
    set_x(48, -6);
    set_x(49, 15);
    set_x(50, 113);
    set_x(51, 12);
    set_x(52, -63);
    set_x(53, 26);
    set_x(54, 117);
    set_x(55, 60);
    set_x(56, 89);
    set_x(57, -121);
    set_x(58, -81);
    set_x(59, -105);
    set_x(60, 102);
    set_x(61, 70);
    set_x(62, 15);
    set_x(63, -8);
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
    set_x(0, 115);
    set_x(1, 11);
    set_x(2, -39);
    set_x(3, -123);
    set_x(4, -86);
    set_x(5, 123);
    set_x(6, -41);
    set_x(7, -96);
    set_x(8, 59);
    set_x(9, 99);
    set_x(10, 123);
    set_x(11, 101);
    set_x(12, -124);
    set_x(13, 80);
    set_x(14, -53);
    set_x(15, 7);
    set_x(16, -98);
    set_x(17, 38);
    set_x(18, 7);
    set_x(19, -28);
    set_x(20, -108);
    set_x(21, 74);
    set_x(22, 24);
    set_x(23, 51);
    set_x(24, -16);
    set_x(25, 10);
    set_x(26, 107);
    set_x(27, -46);
    set_x(28, -69);
    set_x(29, 125);
    set_x(30, 21);
    set_x(31, 100);
    set_x(32, 19);
    set_x(33, -121);
    set_x(34, -64);
    set_x(35, 48);
    set_x(36, 24);
    set_x(37, 50);
    set_x(38, 72);
    set_x(39, -110);
    set_x(40, 120);
    set_x(41, -39);
    set_x(42, 106);
    set_x(43, -107);
    set_x(44, 43);
    set_x(45, -121);
    set_x(46, 78);
    set_x(47, -37);
    set_x(48, 57);
    set_x(49, 113);
    set_x(50, -67);
    set_x(51, -70);
    set_x(52, -15);
    set_x(53, -97);
    set_x(54, -95);
    set_x(55, -48);
    set_x(56, -11);
    set_x(57, -25);
    set_x(58, -100);
    set_x(59, 63);
    set_x(60, 46);
    set_x(61, -61);
    set_x(62, -14);
    set_x(63, 21);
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
    set_x(0, -29);
    set_x(1, 54);
    set_x(2, -128);
    set_x(3, -41);
    set_x(4, -24);
    set_x(5, 106);
    set_x(6, -38);
    set_x(7, -29);
    set_x(8, 123);
    set_x(9, -55);
    set_x(10, 43);
    set_x(11, -2);
    set_x(12, 82);
    set_x(13, -74);
    set_x(14, -89);
    set_x(15, 88);
    set_x(16, -115);
    set_x(17, -81);
    set_x(18, -8);
    set_x(19, -86);
    set_x(20, 115);
    set_x(21, 91);
    set_x(22, -51);
    set_x(23, -1);
    set_x(24, 89);
    set_x(25, -72);
    set_x(26, 53);
    set_x(27, 120);
    set_x(28, -55);
    set_x(29, -80);
    set_x(30, -58);
    set_x(31, -41);
    set_x(32, 65);
    set_x(33, 49);
    set_x(34, -78);
    set_x(35, -2);
    set_x(36, -87);
    set_x(37, -10);
    set_x(38, 38);
    set_x(39, -33);
    set_x(40, 24);
    set_x(41, 119);
    set_x(42, -20);
    set_x(43, 79);
    set_x(44, -76);
    set_x(45, -79);
    set_x(46, -39);
    set_x(47, -46);
    set_x(48, 82);
    set_x(49, -51);
    set_x(50, 98);
    set_x(51, -23);
    set_x(52, 34);
    set_x(53, -26);
    set_x(54, 86);
    set_x(55, -41);
    set_x(56, -34);
    set_x(57, -29);
    set_x(58, 6);
    set_x(59, -78);
    set_x(60, 35);
    set_x(61, 68);
    set_x(62, -58);
    set_x(63, -75);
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
    set_x(0, -52);
    set_x(1, 55);
    set_x(2, 36);
    set_x(3, -99);
    set_x(4, -57);
    set_x(5, 5);
    set_x(6, 53);
    set_x(7, -128);
    set_x(8, -35);
    set_x(9, -2);
    set_x(10, 107);
    set_x(11, -16);
    set_x(12, 16);
    set_x(13, 30);
    set_x(14, 19);
    set_x(15, -28);
    set_x(16, 110);
    set_x(17, 120);
    set_x(18, 40);
    set_x(19, -100);
    set_x(20, 83);
    set_x(21, -63);
    set_x(22, -107);
    set_x(23, -98);
    set_x(24, 83);
    set_x(25, -82);
    set_x(26, 107);
    set_x(27, -55);
    set_x(28, -120);
    set_x(29, 68);
    set_x(30, 120);
    set_x(31, -63);
    set_x(32, -108);
    set_x(33, 11);
    set_x(34, -64);
    set_x(35, 122);
    set_x(36, 86);
    set_x(37, -47);
    set_x(38, -5);
    set_x(39, -11);
    set_x(40, 10);
    set_x(41, 54);
    set_x(42, 99);
    set_x(43, 102);
    set_x(44, 22);
    set_x(45, 93);
    set_x(46, 19);
    set_x(47, -121);
    set_x(48, -57);
    set_x(49, 116);
    set_x(50, -115);
    set_x(51, -74);
    set_x(52, 19);
    set_x(53, -23);
    set_x(54, -77);
    set_x(55, 58);
    set_x(56, 24);
    set_x(57, -10);
    set_x(58, 104);
    set_x(59, -4);
    set_x(60, -99);
    set_x(61, -15);
    set_x(62, 98);
    set_x(63, 7);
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
    set_x(0, -17);
    set_x(1, -86);
    set_x(2, -73);
    set_x(3, 0);
    set_x(4, -101);
    set_x(5, 58);
    set_x(6, -101);
    set_x(7, -52);
    set_x(8, 20);
    set_x(9, -85);
    set_x(10, 88);
    set_x(11, 85);
    set_x(12, 110);
    set_x(13, -3);
    set_x(14, 121);
    set_x(15, -113);
    set_x(16, 123);
    set_x(17, -51);
    set_x(18, -128);
    set_x(19, -57);
    set_x(20, 62);
    set_x(21, 38);
    set_x(22, -48);
    set_x(23, -91);
    set_x(24, 11);
    set_x(25, 97);
    set_x(26, 70);
    set_x(27, 122);
    set_x(28, -31);
    set_x(29, -1);
    set_x(30, -22);
    set_x(31, 114);
    set_x(32, -45);
    set_x(33, -57);
    set_x(34, 114);
    set_x(35, 53);
    set_x(36, -66);
    set_x(37, 68);
    set_x(38, -17);
    set_x(39, 61);
    set_x(40, 56);
    set_x(41, -52);
    set_x(42, 19);
    set_x(43, -12);
    set_x(44, 112);
    set_x(45, -77);
    set_x(46, -95);
    set_x(47, -57);
    set_x(48, 42);
    set_x(49, -83);
    set_x(50, -121);
    set_x(51, 114);
    set_x(52, 35);
    set_x(53, -108);
    set_x(54, 15);
    set_x(55, -112);
    set_x(56, -70);
    set_x(57, -118);
    set_x(58, 61);
    set_x(59, 103);
    set_x(60, -121);
    set_x(61, 37);
    set_x(62, 84);
    set_x(63, 112);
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
    set_x(0, -20);
    set_x(1, 72);
    set_x(2, 87);
    set_x(3, -94);
    set_x(4, 109);
    set_x(5, 48);
    set_x(6, -64);
    set_x(7, 9);
    set_x(8, 50);
    set_x(9, -45);
    set_x(10, -110);
    set_x(11, -87);
    set_x(12, -32);
    set_x(13, 67);
    set_x(14, -112);
    set_x(15, 31);
    set_x(16, 115);
    set_x(17, -76);
    set_x(18, 122);
    set_x(19, -3);
    set_x(20, -54);
    set_x(21, -84);
    set_x(22, 14);
    set_x(23, 67);
    set_x(24, -74);
    set_x(25, 53);
    set_x(26, 74);
    set_x(27, 34);
    set_x(28, 22);
    set_x(29, 73);
    set_x(30, -24);
    set_x(31, 82);
    set_x(32, 19);
    set_x(33, 114);
    set_x(34, -67);
    set_x(35, -58);
    set_x(36, -18);
    set_x(37, 54);
    set_x(38, 1);
    set_x(39, 69);
    set_x(40, -121);
    set_x(41, 30);
    set_x(42, -27);
    set_x(43, 12);
    set_x(44, -83);
    set_x(45, -9);
    set_x(46, -29);
    set_x(47, 113);
    set_x(48, 32);
    set_x(49, 121);
    set_x(50, -23);
    set_x(51, 0);
    set_x(52, -64);
    set_x(53, -54);
    set_x(54, 103);
    set_x(55, 66);
    set_x(56, 18);
    set_x(57, 44);
    set_x(58, -24);
    set_x(59, -70);
    set_x(60, -77);
    set_x(61, -51);
    set_x(62, -121);
    set_x(63, -105);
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
    set_x(0, -23);
    set_x(1, 102);
    set_x(2, -1);
    set_x(3, 126);
    set_x(4, 0);
    set_x(5, -123);
    set_x(6, 58);
    set_x(7, -40);
    set_x(8, -76);
    set_x(9, -83);
    set_x(10, 27);
    set_x(11, -91);
    set_x(12, 105);
    set_x(13, -107);
    set_x(14, 8);
    set_x(15, -84);
    set_x(16, 49);
    set_x(17, -19);
    set_x(18, -35);
    set_x(19, -45);
    set_x(20, 14);
    set_x(21, -102);
    set_x(22, 41);
    set_x(23, -20);
    set_x(24, -14);
    set_x(25, 69);
    set_x(26, -95);
    set_x(27, 24);
    set_x(28, 95);
    set_x(29, -15);
    set_x(30, 8);
    set_x(31, -19);
    set_x(32, -19);
    set_x(33, -75);
    set_x(34, 10);
    set_x(35, -79);
    set_x(36, 64);
    set_x(37, 16);
    set_x(38, 51);
    set_x(39, -126);
    set_x(40, -44);
    set_x(41, 65);
    set_x(42, 125);
    set_x(43, -76);
    set_x(44, -19);
    set_x(45, -127);
    set_x(46, 14);
    set_x(47, -63);
    set_x(48, 78);
    set_x(49, 76);
    set_x(50, 80);
    set_x(51, -82);
    set_x(52, -114);
    set_x(53, -63);
    set_x(54, 101);
    set_x(55, 44);
    set_x(56, -128);
    set_x(57, 63);
    set_x(58, 21);
    set_x(59, 72);
    set_x(60, -105);
    set_x(61, -23);
    set_x(62, -39);
    set_x(63, -19);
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
    set_x(0, 9);
    set_x(1, 93);
    set_x(2, 60);
    set_x(3, -90);
    set_x(4, 45);
    set_x(5, -57);
    set_x(6, -4);
    set_x(7, -71);
    set_x(8, -80);
    set_x(9, 105);
    set_x(10, -41);
    set_x(11, -11);
    set_x(12, 10);
    set_x(13, -32);
    set_x(14, 14);
    set_x(15, 81);
    set_x(16, 96);
    set_x(17, -37);
    set_x(18, -84);
    set_x(19, -97);
    set_x(20, 113);
    set_x(21, -116);
    set_x(22, -83);
    set_x(23, -62);
    set_x(24, 106);
    set_x(25, -99);
    set_x(26, 104);
    set_x(27, -38);
    set_x(28, 67);
    set_x(29, -13);
    set_x(30, -13);
    set_x(31, 48);
    set_x(32, -93);
    set_x(33, -67);
    set_x(34, 47);
    set_x(35, 35);
    set_x(36, 124);
    set_x(37, 53);
    set_x(38, -17);
    set_x(39, 24);
    set_x(40, 21);
    set_x(41, 49);
    set_x(42, -27);
    set_x(43, 59);
    set_x(44, -125);
    set_x(45, -98);
    set_x(46, -46);
    set_x(47, 37);
    set_x(48, 2);
    set_x(49, -108);
    set_x(50, 91);
    set_x(51, 118);
    set_x(52, 122);
    set_x(53, 126);
    set_x(54, -53);
    set_x(55, -13);
    set_x(56, 82);
    set_x(57, -68);
    set_x(58, -84);
    set_x(59, 48);
    set_x(60, -108);
    set_x(61, 42);
    set_x(62, 99);
    set_x(63, -91);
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
    set_x(0, -46);
    set_x(1, 115);
    set_x(2, -9);
    set_x(3, -119);
    set_x(4, -18);
    set_x(5, 107);
    set_x(6, 65);
    set_x(7, -82);
    set_x(8, -126);
    set_x(9, 5);
    set_x(10, 30);
    set_x(11, -18);
    set_x(12, 45);
    set_x(13, -33);
    set_x(14, 114);
    set_x(15, -110);
    set_x(16, -70);
    set_x(17, 6);
    set_x(18, 26);
    set_x(19, 106);
    set_x(20, -89);
    set_x(21, -116);
    set_x(22, 88);
    set_x(23, -50);
    set_x(24, 22);
    set_x(25, -42);
    set_x(26, -71);
    set_x(27, -94);
    set_x(28, 58);
    set_x(29, -122);
    set_x(30, 58);
    set_x(31, -71);
    set_x(32, -52);
    set_x(33, -40);
    set_x(34, 63);
    set_x(35, 93);
    set_x(36, 112);
    set_x(37, 4);
    set_x(38, -106);
    set_x(39, 55);
    set_x(40, 3);
    set_x(41, -128);
    set_x(42, -17);
    set_x(43, -13);
    set_x(44, 2);
    set_x(45, -98);
    set_x(46, 56);
    set_x(47, -52);
    set_x(48, 66);
    set_x(49, -69);
    set_x(50, 57);
    set_x(51, -110);
    set_x(52, -51);
    set_x(53, -54);
    set_x(54, 112);
    set_x(55, -73);
    set_x(56, 57);
    set_x(57, 115);
    set_x(58, 109);
    set_x(59, -90);
    set_x(60, -42);
    set_x(61, -104);
    set_x(62, 31);
    set_x(63, 114);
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
    set_x(0, 76);
    set_x(1, -106);
    set_x(2, 46);
    set_x(3, -43);
    set_x(4, -43);
    set_x(5, 5);
    set_x(6, -102);
    set_x(7, 74);
    set_x(8, 56);
    set_x(9, 0);
    set_x(10, 97);
    set_x(11, -117);
    set_x(12, -20);
    set_x(13, 66);
    set_x(14, 16);
    set_x(15, -47);
    set_x(16, 70);
    set_x(17, -3);
    set_x(18, -24);
    set_x(19, -90);
    set_x(20, 37);
    set_x(21, 96);
    set_x(22, 108);
    set_x(23, 39);
    set_x(24, -87);
    set_x(25, -50);
    set_x(26, -4);
    set_x(27, -116);
    set_x(28, 109);
    set_x(29, 20);
    set_x(30, -84);
    set_x(31, -123);
    set_x(32, -38);
    set_x(33, 51);
    set_x(34, -62);
    set_x(35, 110);
    set_x(36, -83);
    set_x(37, -82);
    set_x(38, -94);
    set_x(39, -105);
    set_x(40, -99);
    set_x(41, 26);
    set_x(42, 39);
    set_x(43, 19);
    set_x(44, 62);
    set_x(45, -4);
    set_x(46, -74);
    set_x(47, 8);
    set_x(48, -34);
    set_x(49, -92);
    set_x(50, -40);
    set_x(51, 122);
    set_x(52, 82);
    set_x(53, 38);
    set_x(54, 105);
    set_x(55, 46);
    set_x(56, -126);
    set_x(57, 48);
    set_x(58, 21);
    set_x(59, 27);
    set_x(60, 84);
    set_x(61, -3);
    set_x(62, -20);
    set_x(63, 85);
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
    set_x(0, 121);
    set_x(1, -101);
    set_x(2, 37);
    set_x(3, 33);
    set_x(4, 38);
    set_x(5, 28);
    set_x(6, 110);
    set_x(7, -90);
    set_x(8, 12);
    set_x(9, -102);
    set_x(10, -110);
    set_x(11, 106);
    set_x(12, -8);
    set_x(13, -32);
    set_x(14, -55);
    set_x(15, 38);
    set_x(16, -109);
    set_x(17, -93);
    set_x(18, 62);
    set_x(19, 2);
    set_x(20, 91);
    set_x(21, 76);
    set_x(22, 35);
    set_x(23, 108);
    set_x(24, -33);
    set_x(25, 8);
    set_x(26, 50);
    set_x(27, 38);
    set_x(28, -35);
    set_x(29, 101);
    set_x(30, 42);
    set_x(31, 8);
    set_x(32, 124);
    set_x(33, 112);
    set_x(34, -62);
    set_x(35, -13);
    set_x(36, 97);
    set_x(37, -76);
    set_x(38, 45);
    set_x(39, -108);
    set_x(40, -66);
    set_x(41, -40);
    set_x(42, -35);
    set_x(43, 102);
    set_x(44, -47);
    set_x(45, 22);
    set_x(46, 109);
    set_x(47, -86);
    set_x(48, -92);
    set_x(49, -10);
    set_x(50, 54);
    set_x(51, 18);
    set_x(52, 82);
    set_x(53, 52);
    set_x(54, 82);
    set_x(55, -112);
    set_x(56, 63);
    set_x(57, 108);
    set_x(58, -22);
    set_x(59, 87);
    set_x(60, -100);
    set_x(61, 114);
    set_x(62, -50);
    set_x(63, 51);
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
    set_x(0, 42);
    set_x(1, -65);
    set_x(2, -4);
    set_x(3, -112);
    set_x(4, -2);
    set_x(5, 19);
    set_x(6, 92);
    set_x(7, 108);
    set_x(8, -36);
    set_x(9, 76);
    set_x(10, 107);
    set_x(11, 88);
    set_x(12, -51);
    set_x(13, -115);
    set_x(14, 54);
    set_x(15, 81);
    set_x(16, 41);
    set_x(17, 38);
    set_x(18, -32);
    set_x(19, 56);
    set_x(20, 103);
    set_x(21, 39);
    set_x(22, -120);
    set_x(23, -63);
    set_x(24, -105);
    set_x(25, -35);
    set_x(26, -4);
    set_x(27, 118);
    set_x(28, -19);
    set_x(29, 101);
    set_x(30, 12);
    set_x(31, 21);
    set_x(32, 64);
    set_x(33, -108);
    set_x(34, 18);
    set_x(35, 41);
    set_x(36, -56);
    set_x(37, -125);
    set_x(38, -60);
    set_x(39, -95);
    set_x(40, 62);
    set_x(41, 33);
    set_x(42, 86);
    set_x(43, 31);
    set_x(44, -119);
    set_x(45, -120);
    set_x(46, 4);
    set_x(47, -128);
    set_x(48, 45);
    set_x(49, 26);
    set_x(50, 61);
    set_x(51, 48);
    set_x(52, -127);
    set_x(53, -96);
    set_x(54, -112);
    set_x(55, -9);
    set_x(56, -117);
    set_x(57, 61);
    set_x(58, -64);
    set_x(59, 127);
    set_x(60, -114);
    set_x(61, 100);
    set_x(62, 121);
    set_x(63, 68);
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
    set_x(0, -63);
    set_x(1, -42);
    set_x(2, 57);
    set_x(3, -120);
    set_x(4, 91);
    set_x(5, -38);
    set_x(6, 35);
    set_x(7, 28);
    set_x(8, 33);
    set_x(9, 102);
    set_x(10, 102);
    set_x(11, 16);
    set_x(12, -101);
    set_x(13, -38);
    set_x(14, -8);
    set_x(15, 98);
    set_x(16, -37);
    set_x(17, -16);
    set_x(18, -42);
    set_x(19, 99);
    set_x(20, -118);
    set_x(21, -11);
    set_x(22, -13);
    set_x(23, 59);
    set_x(24, 62);
    set_x(25, -81);
    set_x(26, 126);
    set_x(27, 29);
    set_x(28, -2);
    set_x(29, -110);
    set_x(30, -11);
    set_x(31, -9);
    set_x(32, 17);
    set_x(33, -97);
    set_x(34, -47);
    set_x(35, 51);
    set_x(36, 109);
    set_x(37, -31);
    set_x(38, 2);
    set_x(39, -21);
    set_x(40, 32);
    set_x(41, -10);
    set_x(42, -27);
    set_x(43, 121);
    set_x(44, -15);
    set_x(45, 8);
    set_x(46, -52);
    set_x(47, 96);
    set_x(48, -19);
    set_x(49, -105);
    set_x(50, -20);
    set_x(51, 34);
    set_x(52, -7);
    set_x(53, -49);
    set_x(54, -6);
    set_x(55, 25);
    set_x(56, 70);
    set_x(57, -81);
    set_x(58, 53);
    set_x(59, -33);
    set_x(60, 15);
    set_x(61, 109);
    set_x(62, -36);
    set_x(63, -53);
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
    set_x(0, 15);
    set_x(1, 106);
    set_x(2, -100);
    set_x(3, 8);
    set_x(4, 11);
    set_x(5, -104);
    set_x(6, 38);
    set_x(7, 2);
    set_x(8, -120);
    set_x(9, -80);
    set_x(10, 91);
    set_x(11, -120);
    set_x(12, 5);
    set_x(13, 71);
    set_x(14, -108);
    set_x(15, -115);
    set_x(16, 111);
    set_x(17, 68);
    set_x(18, -119);
    set_x(19, 10);
    set_x(20, 17);
    set_x(21, 21);
    set_x(22, -111);
    set_x(23, 29);
    set_x(24, -60);
    set_x(25, -31);
    set_x(26, 61);
    set_x(27, -4);
    set_x(28, 120);
    set_x(29, -46);
    set_x(30, -1);
    set_x(31, -26);
    set_x(32, 16);
    set_x(33, -101);
    set_x(34, -109);
    set_x(35, 68);
    set_x(36, -111);
    set_x(37, -42);
    set_x(38, -73);
    set_x(39, 106);
    set_x(40, 51);
    set_x(41, 60);
    set_x(42, 11);
    set_x(43, 39);
    set_x(44, -11);
    set_x(45, -37);
    set_x(46, 124);
    set_x(47, 45);
    set_x(48, -88);
    set_x(49, -89);
    set_x(50, 49);
    set_x(51, -100);
    set_x(52, 16);
    set_x(53, -101);
    set_x(54, -44);
    set_x(55, 122);
    set_x(56, -18);
    set_x(57, -103);
    set_x(58, 25);
    set_x(59, -35);
    set_x(60, 34);
    set_x(61, -45);
    set_x(62, -59);
    set_x(63, 30);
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
    set_x(0, -123);
    set_x(1, 95);
    set_x(2, -121);
    set_x(3, 78);
    set_x(4, 121);
    set_x(5, -57);
    set_x(6, -94);
    set_x(7, 12);
    set_x(8, 47);
    set_x(9, -49);
    set_x(10, -100);
    set_x(11, -15);
    set_x(12, 24);
    set_x(13, -91);
    set_x(14, -65);
    set_x(15, -50);
    set_x(16, 65);
    set_x(17, -85);
    set_x(18, -71);
    set_x(19, -54);
    set_x(20, 76);
    set_x(21, 97);
    set_x(22, -110);
    set_x(23, -111);
    set_x(24, -19);
    set_x(25, -16);
    set_x(26, -25);
    set_x(27, 52);
    set_x(28, 113);
    set_x(29, 63);
    set_x(30, 14);
    set_x(31, 107);
    set_x(32, -11);
    set_x(33, 120);
    set_x(34, -126);
    set_x(35, 87);
    set_x(36, 13);
    set_x(37, -57);
    set_x(38, -28);
    set_x(39, 126);
    set_x(40, -108);
    set_x(41, 119);
    set_x(42, 43);
    set_x(43, -34);
    set_x(44, 91);
    set_x(45, -44);
    set_x(46, -106);
    set_x(47, 54);
    set_x(48, 72);
    set_x(49, -83);
    set_x(50, 9);
    set_x(51, 82);
    set_x(52, 29);
    set_x(53, 33);
    set_x(54, -89);
    set_x(55, -13);
    set_x(56, 57);
    set_x(57, 14);
    set_x(58, 53);
    set_x(59, 68);
    set_x(60, 6);
    set_x(61, -51);
    set_x(62, 43);
    set_x(63, 110);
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
    set_x(0, -56);
    set_x(1, -41);
    set_x(2, 96);
    set_x(3, 32);
    set_x(4, 91);
    set_x(5, -123);
    set_x(6, 62);
    set_x(7, -102);
    set_x(8, 41);
    set_x(9, -108);
    set_x(10, -90);
    set_x(11, 66);
    set_x(12, -86);
    set_x(13, 125);
    set_x(14, -3);
    set_x(15, 88);
    set_x(16, -12);
    set_x(17, 36);
    set_x(18, 62);
    set_x(19, 9);
    set_x(20, 85);
    set_x(21, -93);
    set_x(22, 45);
    set_x(23, -85);
    set_x(24, 72);
    set_x(25, -95);
    set_x(26, -3);
    set_x(27, -64);
    set_x(28, -43);
    set_x(29, 82);
    set_x(30, 74);
    set_x(31, 111);
    set_x(32, 126);
    set_x(33, 63);
    set_x(34, 52);
    set_x(35, -20);
    set_x(36, 31);
    set_x(37, -41);
    set_x(38, 62);
    set_x(39, -49);
    set_x(40, 2);
    set_x(41, -33);
    set_x(42, -61);
    set_x(43, -17);
    set_x(44, -122);
    set_x(45, -78);
    set_x(46, -29);
    set_x(47, 47);
    set_x(48, 3);
    set_x(49, 124);
    set_x(50, -37);
    set_x(51, 71);
    set_x(52, -41);
    set_x(53, -118);
    set_x(54, 41);
    set_x(55, -40);
    set_x(56, -65);
    set_x(57, 6);
    set_x(58, 82);
    set_x(59, 107);
    set_x(60, 43);
    set_x(61, -10);
    set_x(62, -104);
    set_x(63, 19);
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
    set_x(0, 88);
    set_x(1, -4);
    set_x(2, 46);
    set_x(3, 39);
    set_x(4, -93);
    set_x(5, -46);
    set_x(6, -33);
    set_x(7, 98);
    set_x(8, 28);
    set_x(9, 117);
    set_x(10, 54);
    set_x(11, -126);
    set_x(12, -5);
    set_x(13, 61);
    set_x(14, -54);
    set_x(15, 114);
    set_x(16, 50);
    set_x(17, -7);
    set_x(18, -79);
    set_x(19, -59);
    set_x(20, 35);
    set_x(21, 90);
    set_x(22, 122);
    set_x(23, -1);
    set_x(24, -67);
    set_x(25, -29);
    set_x(26, 104);
    set_x(27, 35);
    set_x(28, 47);
    set_x(29, 29);
    set_x(30, 124);
    set_x(31, -63);
    set_x(32, 81);
    set_x(33, 20);
    set_x(34, -67);
    set_x(35, -59);
    set_x(36, 7);
    set_x(37, -83);
    set_x(38, -54);
    set_x(39, 87);
    set_x(40, 112);
    set_x(41, -83);
    set_x(42, -60);
    set_x(43, -23);
    set_x(44, 105);
    set_x(45, 91);
    set_x(46, -2);
    set_x(47, -63);
    set_x(48, -95);
    set_x(49, 10);
    set_x(50, 27);
    set_x(51, 6);
    set_x(52, 28);
    set_x(53, -72);
    set_x(54, -97);
    set_x(55, -25);
    set_x(56, -128);
    set_x(57, 7);
    set_x(58, -46);
    set_x(59, -61);
    set_x(60, -85);
    set_x(61, -55);
    set_x(62, 114);
    set_x(63, -71);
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
    set_x(0, 48);
    set_x(1, 2);
    set_x(2, -4);
    set_x(3, 44);
    set_x(4, 72);
    set_x(5, -86);
    set_x(6, 99);
    set_x(7, -19);
    set_x(8, -21);
    set_x(9, 56);
    set_x(10, 26);
    set_x(11, -51);
    set_x(12, 98);
    set_x(13, -57);
    set_x(14, 98);
    set_x(15, -20);
    set_x(16, 91);
    set_x(17, -30);
    set_x(18, 84);
    set_x(19, 103);
    set_x(20, 53);
    set_x(21, -27);
    set_x(22, -110);
    set_x(23, 119);
    set_x(24, -100);
    set_x(25, -65);
    set_x(26, 73);
    set_x(27, 32);
    set_x(28, 80);
    set_x(29, 75);
    set_x(30, 116);
    set_x(31, -24);
    set_x(32, 113);
    set_x(33, 55);
    set_x(34, 70);
    set_x(35, -18);
    set_x(36, -8);
    set_x(37, -4);
    set_x(38, -32);
    set_x(39, 127);
    set_x(40, 63);
    set_x(41, -46);
    set_x(42, -107);
    set_x(43, 99);
    set_x(44, 15);
    set_x(45, -92);
    set_x(46, 73);
    set_x(47, 52);
    set_x(48, -121);
    set_x(49, -108);
    set_x(50, -7);
    set_x(51, -24);
    set_x(52, 103);
    set_x(53, 39);
    set_x(54, -48);
    set_x(55, -89);
    set_x(56, 98);
    set_x(57, -110);
    set_x(58, 29);
    set_x(59, 80);
    set_x(60, -68);
    set_x(61, -77);
    set_x(62, 55);
    set_x(63, 63);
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
    set_x(0, -82);
    set_x(1, -118);
    set_x(2, 119);
    set_x(3, -2);
    set_x(4, -61);
    set_x(5, -24);
    set_x(6, -6);
    set_x(7, 66);
    set_x(8, 68);
    set_x(9, 62);
    set_x(10, 105);
    set_x(11, -34);
    set_x(12, -118);
    set_x(13, -78);
    set_x(14, 12);
    set_x(15, -51);
    set_x(16, -60);
    set_x(17, 71);
    set_x(18, 63);
    set_x(19, -113);
    set_x(20, 14);
    set_x(21, 73);
    set_x(22, -108);
    set_x(23, -54);
    set_x(24, 62);
    set_x(25, 0);
    set_x(26, -3);
    set_x(27, -59);
    set_x(28, -102);
    set_x(29, 28);
    set_x(30, 26);
    set_x(31, -30);
    set_x(32, -3);
    set_x(33, 126);
    set_x(34, 89);
    set_x(35, 76);
    set_x(36, 16);
    set_x(37, 122);
    set_x(38, 72);
    set_x(39, 81);
    set_x(40, 59);
    set_x(41, 64);
    set_x(42, 62);
    set_x(43, -106);
    set_x(44, -93);
    set_x(45, 79);
    set_x(46, -83);
    set_x(47, -58);
    set_x(48, 5);
    set_x(49, 102);
    set_x(50, 8);
    set_x(51, 40);
    set_x(52, -96);
    set_x(53, -9);
    set_x(54, -69);
    set_x(55, 25);
    set_x(56, -122);
    set_x(57, -105);
    set_x(58, 58);
    set_x(59, 87);
    set_x(60, -68);
    set_x(61, -26);
    set_x(62, -73);
    set_x(63, -87);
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
    set_x(0, -107);
    set_x(1, 25);
    set_x(2, -59);
    set_x(3, -17);
    set_x(4, 33);
    set_x(5, -12);
    set_x(6, 62);
    set_x(7, -60);
    set_x(8, 124);
    set_x(9, -92);
    set_x(10, -8);
    set_x(11, 92);
    set_x(12, 65);
    set_x(13, 60);
    set_x(14, 80);
    set_x(15, 84);
    set_x(16, -17);
    set_x(17, 37);
    set_x(18, -34);
    set_x(19, 16);
    set_x(20, -16);
    set_x(21, -52);
    set_x(22, -29);
    set_x(23, -14);
    set_x(24, -4);
    set_x(25, -126);
    set_x(26, 12);
    set_x(27, 89);
    set_x(28, -47);
    set_x(29, 123);
    set_x(30, 102);
    set_x(31, 73);
    set_x(32, -33);
    set_x(33, 77);
    set_x(34, 105);
    set_x(35, 88);
    set_x(36, 124);
    set_x(37, -11);
    set_x(38, 13);
    set_x(39, 55);
    set_x(40, 12);
    set_x(41, -115);
    set_x(42, -119);
    set_x(43, 23);
    set_x(44, -47);
    set_x(45, 63);
    set_x(46, 122);
    set_x(47, 3);
    set_x(48, 42);
    set_x(49, 63);
    set_x(50, 1);
    set_x(51, 75);
    set_x(52, -99);
    set_x(53, 71);
    set_x(54, 123);
    set_x(55, 37);
    set_x(56, -104);
    set_x(57, -113);
    set_x(58, -9);
    set_x(59, 11);
    set_x(60, 89);
    set_x(61, -93);
    set_x(62, -66);
    set_x(63, -7);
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
    set_x(0, 5);
    set_x(1, 97);
    set_x(2, 41);
    set_x(3, 86);
    set_x(4, -61);
    set_x(5, 119);
    set_x(6, 84);
    set_x(7, 104);
    set_x(8, -30);
    set_x(9, 52);
    set_x(10, 13);
    set_x(11, 0);
    set_x(12, -52);
    set_x(13, 15);
    set_x(14, 115);
    set_x(15, -13);
    set_x(16, -93);
    set_x(17, 107);
    set_x(18, -107);
    set_x(19, -68);
    set_x(20, 14);
    set_x(21, 11);
    set_x(22, 125);
    set_x(23, -10);
    set_x(24, -46);
    set_x(25, 103);
    set_x(26, 33);
    set_x(27, 46);
    set_x(28, 6);
    set_x(29, -69);
    set_x(30, -118);
    set_x(31, 61);
    set_x(32, 122);
    set_x(33, -61);
    set_x(34, -61);
    set_x(35, -75);
    set_x(36, -88);
    set_x(37, -63);
    set_x(38, -18);
    set_x(39, -121);
    set_x(40, -53);
    set_x(41, -32);
    set_x(42, 8);
    set_x(43, 87);
    set_x(44, -117);
    set_x(45, 96);
    set_x(46, -128);
    set_x(47, 81);
    set_x(48, -124);
    set_x(49, 71);
    set_x(50, -128);
    set_x(51, 14);
    set_x(52, 85);
    set_x(53, 72);
    set_x(54, -74);
    set_x(55, -128);
    set_x(56, -90);
    set_x(57, -82);
    set_x(58, -63);
    set_x(59, 18);
    set_x(60, -58);
    set_x(61, 31);
    set_x(62, 23);
    set_x(63, 115);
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
    set_x(0, -126);
    set_x(1, 127);
    set_x(2, 114);
    set_x(3, 39);
    set_x(4, 53);
    set_x(5, 113);
    set_x(6, -12);
    set_x(7, 91);
    set_x(8, 52);
    set_x(9, -62);
    set_x(10, -73);
    set_x(11, 103);
    set_x(12, 126);
    set_x(13, -36);
    set_x(14, -30);
    set_x(15, 37);
    set_x(16, 78);
    set_x(17, -29);
    set_x(18, 71);
    set_x(19, 63);
    set_x(20, -53);
    set_x(21, -99);
    set_x(22, 26);
    set_x(23, -105);
    set_x(24, -76);
    set_x(25, -56);
    set_x(26, -125);
    set_x(27, -124);
    set_x(28, -91);
    set_x(29, -128);
    set_x(30, -32);
    set_x(31, 65);
    set_x(32, -56);
    set_x(33, -20);
    set_x(34, -76);
    set_x(35, -67);
    set_x(36, 13);
    set_x(37, 112);
    set_x(38, -84);
    set_x(39, -61);
    set_x(40, 54);
    set_x(41, -5);
    set_x(42, -82);
    set_x(43, 115);
    set_x(44, 120);
    set_x(45, -10);
    set_x(46, 109);
    set_x(47, 43);
    set_x(48, 123);
    set_x(49, 79);
    set_x(50, 79);
    set_x(51, 102);
    set_x(52, 107);
    set_x(53, -17);
    set_x(54, -115);
    set_x(55, 62);
    set_x(56, -68);
    set_x(57, 7);
    set_x(58, -48);
    set_x(59, -119);
    set_x(60, 26);
    set_x(61, 86);
    set_x(62, 55);
    set_x(63, 58);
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
    set_x(0, 59);
    set_x(1, 30);
    set_x(2, -105);
    set_x(3, 115);
    set_x(4, 82);
    set_x(5, 114);
    set_x(6, 127);
    set_x(7, 108);
    set_x(8, 71);
    set_x(9, -29);
    set_x(10, 114);
    set_x(11, 37);
    set_x(12, 16);
    set_x(13, -119);
    set_x(14, -15);
    set_x(15, 12);
    set_x(16, -68);
    set_x(17, 83);
    set_x(18, 56);
    set_x(19, 47);
    set_x(20, -98);
    set_x(21, 104);
    set_x(22, 96);
    set_x(23, -97);
    set_x(24, -103);
    set_x(25, -126);
    set_x(26, -76);
    set_x(27, -118);
    set_x(28, -55);
    set_x(29, -7);
    set_x(30, 51);
    set_x(31, 75);
    set_x(32, -87);
    set_x(33, 31);
    set_x(34, -14);
    set_x(35, -114);
    set_x(36, 94);
    set_x(37, 71);
    set_x(38, 28);
    set_x(39, 44);
    set_x(40, -59);
    set_x(41, 123);
    set_x(42, -10);
    set_x(43, 106);
    set_x(44, -99);
    set_x(45, 64);
    set_x(46, -33);
    set_x(47, 104);
    set_x(48, 24);
    set_x(49, 119);
    set_x(50, 78);
    set_x(51, -40);
    set_x(52, -26);
    set_x(53, -128);
    set_x(54, 40);
    set_x(55, 92);
    set_x(56, -41);
    set_x(57, -113);
    set_x(58, 72);
    set_x(59, 105);
    set_x(60, 44);
    set_x(61, 24);
    set_x(62, 91);
    set_x(63, 37);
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
    set_x(0, 98);
    set_x(1, 40);
    set_x(2, 112);
    set_x(3, 64);
    set_x(4, -97);
    set_x(5, -21);
    set_x(6, 99);
    set_x(7, -116);
    set_x(8, 9);
    set_x(9, 3);
    set_x(10, 75);
    set_x(11, -93);
    set_x(12, -88);
    set_x(13, 82);
    set_x(14, -62);
    set_x(15, -7);
    set_x(16, 34);
    set_x(17, -95);
    set_x(18, -45);
    set_x(19, -62);
    set_x(20, 20);
    set_x(21, 45);
    set_x(22, -14);
    set_x(23, -60);
    set_x(24, -45);
    set_x(25, 15);
    set_x(26, 57);
    set_x(27, -91);
    set_x(28, 84);
    set_x(29, -17);
    set_x(30, -11);
    set_x(31, -61);
    set_x(32, -83);
    set_x(33, -78);
    set_x(34, -117);
    set_x(35, 32);
    set_x(36, -7);
    set_x(37, -44);
    set_x(38, -124);
    set_x(39, -116);
    set_x(40, 90);
    set_x(41, 64);
    set_x(42, -124);
    set_x(43, -76);
    set_x(44, -18);
    set_x(45, 7);
    set_x(46, 120);
    set_x(47, -34);
    set_x(48, 15);
    set_x(49, 16);
    set_x(50, 53);
    set_x(51, 95);
    set_x(52, -17);
    set_x(53, -112);
    set_x(54, -30);
    set_x(55, -67);
    set_x(56, 82);
    set_x(57, 118);
    set_x(58, -102);
    set_x(59, 82);
    set_x(60, 52);
    set_x(61, 26);
    set_x(62, -67);
    set_x(63, 3);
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
    set_x(0, -17);
    set_x(1, 109);
    set_x(2, 105);
    set_x(3, 115);
    set_x(4, -62);
    set_x(5, 52);
    set_x(6, 76);
    set_x(7, 50);
    set_x(8, 85);
    set_x(9, 60);
    set_x(10, -60);
    set_x(11, -1);
    set_x(12, 66);
    set_x(13, 45);
    set_x(14, -44);
    set_x(15, -125);
    set_x(16, 100);
    set_x(17, -25);
    set_x(18, 109);
    set_x(19, 42);
    set_x(20, -46);
    set_x(21, 25);
    set_x(22, -79);
    set_x(23, -47);
    set_x(24, -16);
    set_x(25, -83);
    set_x(26, -126);
    set_x(27, 6);
    set_x(28, -34);
    set_x(29, 23);
    set_x(30, -68);
    set_x(31, 90);
    set_x(32, 12);
    set_x(33, 73);
    set_x(34, -12);
    set_x(35, -78);
    set_x(36, -6);
    set_x(37, -87);
    set_x(38, 20);
    set_x(39, 83);
    set_x(40, 116);
    set_x(41, 108);
    set_x(42, -107);
    set_x(43, 86);
    set_x(44, -87);
    set_x(45, -89);
    set_x(46, 117);
    set_x(47, -91);
    set_x(48, -63);
    set_x(49, -15);
    set_x(50, 30);
    set_x(51, -66);
    set_x(52, 91);
    set_x(53, -78);
    set_x(54, 18);
    set_x(55, 101);
    set_x(56, -26);
    set_x(57, -13);
    set_x(58, -73);
    set_x(59, 59);
    set_x(60, 30);
    set_x(61, 58);
    set_x(62, -45);
    set_x(63, -75);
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
    set_x(0, 19);
    set_x(1, -90);
    set_x(2, 49);
    set_x(3, 8);
    set_x(4, -120);
    set_x(5, -71);
    set_x(6, 44);
    set_x(7, -12);
    set_x(8, 66);
    set_x(9, 38);
    set_x(10, 1);
    set_x(11, -98);
    set_x(12, -40);
    set_x(13, 3);
    set_x(14, 19);
    set_x(15, 17);
    set_x(16, -90);
    set_x(17, 44);
    set_x(18, 76);
    set_x(19, -112);
    set_x(20, -42);
    set_x(21, -2);
    set_x(22, 39);
    set_x(23, 100);
    set_x(24, -92);
    set_x(25, -126);
    set_x(26, -80);
    set_x(27, -88);
    set_x(28, -24);
    set_x(29, 60);
    set_x(30, 53);
    set_x(31, -33);
    set_x(32, -87);
    set_x(33, 34);
    set_x(34, 45);
    set_x(35, -38);
    set_x(36, 109);
    set_x(37, 81);
    set_x(38, -65);
    set_x(39, -114);
    set_x(40, 104);
    set_x(41, -80);
    set_x(42, -3);
    set_x(43, -19);
    set_x(44, -63);
    set_x(45, 92);
    set_x(46, -40);
    set_x(47, 23);
    set_x(48, 58);
    set_x(49, 124);
    set_x(50, -81);
    set_x(51, -29);
    set_x(52, 34);
    set_x(53, -94);
    set_x(54, -106);
    set_x(55, 20);
    set_x(56, 35);
    set_x(57, 103);
    set_x(58, 49);
    set_x(59, 20);
    set_x(60, 24);
    set_x(61, -119);
    set_x(62, 75);
    set_x(63, 70);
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
    set_x(0, 31);
    set_x(1, 58);
    set_x(2, 18);
    set_x(3, -28);
    set_x(4, -56);
    set_x(5, 22);
    set_x(6, -122);
    set_x(7, -110);
    set_x(8, 113);
    set_x(9, -99);
    set_x(10, 77);
    set_x(11, 10);
    set_x(12, -56);
    set_x(13, 97);
    set_x(14, -16);
    set_x(15, -82);
    set_x(16, 43);
    set_x(17, 36);
    set_x(18, 65);
    set_x(19, 25);
    set_x(20, 6);
    set_x(21, -59);
    set_x(22, 10);
    set_x(23, -37);
    set_x(24, 92);
    set_x(25, 24);
    set_x(26, -108);
    set_x(27, -65);
    set_x(28, -72);
    set_x(29, -70);
    set_x(30, -27);
    set_x(31, 43);
    set_x(32, 51);
    set_x(33, -95);
    set_x(34, -10);
    set_x(35, -109);
    set_x(36, 25);
    set_x(37, 69);
    set_x(38, -16);
    set_x(39, 57);
    set_x(40, 120);
    set_x(41, -44);
    set_x(42, -84);
    set_x(43, -102);
    set_x(44, -7);
    set_x(45, -18);
    set_x(46, 76);
    set_x(47, -29);
    set_x(48, -33);
    set_x(49, -50);
    set_x(50, -55);
    set_x(51, 7);
    set_x(52, 77);
    set_x(53, 20);
    set_x(54, -90);
    set_x(55, 62);
    set_x(56, 97);
    set_x(57, 120);
    set_x(58, -111);
    set_x(59, -78);
    set_x(60, 125);
    set_x(61, 29);
    set_x(62, -89);
    set_x(63, -10);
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
    set_x(0, 82);
    set_x(1, -30);
    set_x(2, -67);
    set_x(3, -107);
    set_x(4, -116);
    set_x(5, -28);
    set_x(6, -42);
    set_x(7, 112);
    set_x(8, -46);
    set_x(9, -72);
    set_x(10, -62);
    set_x(11, -62);
    set_x(12, 21);
    set_x(13, -46);
    set_x(14, 59);
    set_x(15, -22);
    set_x(16, 78);
    set_x(17, 115);
    set_x(18, 40);
    set_x(19, 6);
    set_x(20, 112);
    set_x(21, 3);
    set_x(22, -16);
    set_x(23, 3);
    set_x(24, 17);
    set_x(25, -22);
    set_x(26, 46);
    set_x(27, 121);
    set_x(28, -56);
    set_x(29, 88);
    set_x(30, 121);
    set_x(31, -51);
    set_x(32, -21);
    set_x(33, 47);
    set_x(34, -63);
    set_x(35, -102);
    set_x(36, -113);
    set_x(37, -93);
    set_x(38, -41);
    set_x(39, -42);
    set_x(40, -113);
    set_x(41, 115);
    set_x(42, -11);
    set_x(43, 77);
    set_x(44, 96);
    set_x(45, -62);
    set_x(46, -91);
    set_x(47, -65);
    set_x(48, -79);
    set_x(49, -102);
    set_x(50, -43);
    set_x(51, 24);
    set_x(52, -51);
    set_x(53, 109);
    set_x(54, -111);
    set_x(55, -31);
    set_x(56, -99);
    set_x(57, 5);
    set_x(58, 47);
    set_x(59, 70);
    set_x(60, -34);
    set_x(61, -90);
    set_x(62, 113);
    set_x(63, 113);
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
    set_x(0, -120);
    set_x(1, 47);
    set_x(2, 4);
    set_x(3, -72);
    set_x(4, -102);
    set_x(5, -38);
    set_x(6, -8);
    set_x(7, -67);
    set_x(8, -12);
    set_x(9, 46);
    set_x(10, 46);
    set_x(11, 69);
    set_x(12, 110);
    set_x(13, -51);
    set_x(14, -80);
    set_x(15, 68);
    set_x(16, -110);
    set_x(17, 101);
    set_x(18, -53);
    set_x(19, -97);
    set_x(20, -108);
    set_x(21, -45);
    set_x(22, 115);
    set_x(23, 83);
    set_x(24, -7);
    set_x(25, 14);
    set_x(26, 89);
    set_x(27, -91);
    set_x(28, -87);
    set_x(29, 40);
    set_x(30, 92);
    set_x(31, -123);
    set_x(32, -74);
    set_x(33, -32);
    set_x(34, -42);
    set_x(35, -110);
    set_x(36, 43);
    set_x(37, -117);
    set_x(38, -116);
    set_x(39, 55);
    set_x(40, 22);
    set_x(41, -83);
    set_x(42, -94);
    set_x(43, 116);
    set_x(44, -72);
    set_x(45, 124);
    set_x(46, 65);
    set_x(47, 115);
    set_x(48, -82);
    set_x(49, 104);
    set_x(50, -32);
    set_x(51, 20);
    set_x(52, -120);
    set_x(53, 23);
    set_x(54, -97);
    set_x(55, 22);
    set_x(56, -90);
    set_x(57, -97);
    set_x(58, -15);
    set_x(59, 55);
    set_x(60, 77);
    set_x(61, 34);
    set_x(62, 92);
    set_x(63, -58);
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
    set_x(0, -20);
    set_x(1, 12);
    set_x(2, 0);
    set_x(3, 52);
    set_x(4, 75);
    set_x(5, -108);
    set_x(6, -20);
    set_x(7, 98);
    set_x(8, 84);
    set_x(9, 55);
    set_x(10, -84);
    set_x(11, -94);
    set_x(12, 68);
    set_x(13, -51);
    set_x(14, 16);
    set_x(15, 67);
    set_x(16, -68);
    set_x(17, -78);
    set_x(18, -38);
    set_x(19, -99);
    set_x(20, -115);
    set_x(21, -50);
    set_x(22, -44);
    set_x(23, -95);
    set_x(24, -74);
    set_x(25, -17);
    set_x(26, -74);
    set_x(27, -102);
    set_x(28, -84);
    set_x(29, -68);
    set_x(30, 121);
    set_x(31, -52);
    set_x(32, 75);
    set_x(33, -28);
    set_x(34, -45);
    set_x(35, 33);
    set_x(36, 62);
    set_x(37, 120);
    set_x(38, -22);
    set_x(39, 117);
    set_x(40, 122);
    set_x(41, -10);
    set_x(42, 45);
    set_x(43, 13);
    set_x(44, 29);
    set_x(45, 116);
    set_x(46, -18);
    set_x(47, 17);
    set_x(48, 58);
    set_x(49, -3);
    set_x(50, -114);
    set_x(51, -35);
    set_x(52, 25);
    set_x(53, -21);
    set_x(54, -74);
    set_x(55, -126);
    set_x(56, 8);
    set_x(57, 0);
    set_x(58, -48);
    set_x(59, -23);
    set_x(60, 53);
    set_x(61, 9);
    set_x(62, 110);
    set_x(63, 124);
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
    set_x(0, 52);
    set_x(1, 57);
    set_x(2, -60);
    set_x(3, 67);
    set_x(4, -18);
    set_x(5, -127);
    set_x(6, 77);
    set_x(7, -76);
    set_x(8, 18);
    set_x(9, -56);
    set_x(10, -34);
    set_x(11, -85);
    set_x(12, 80);
    set_x(13, 93);
    set_x(14, 53);
    set_x(15, -105);
    set_x(16, 47);
    set_x(17, 15);
    set_x(18, 108);
    set_x(19, 81);
    set_x(20, 33);
    set_x(21, 65);
    set_x(22, 125);
    set_x(23, 38);
    set_x(24, 75);
    set_x(25, -65);
    set_x(26, 43);
    set_x(27, 117);
    set_x(28, -83);
    set_x(29, -120);
    set_x(30, -25);
    set_x(31, -114);
    set_x(32, -90);
    set_x(33, -55);
    set_x(34, -51);
    set_x(35, -29);
    set_x(36, 23);
    set_x(37, 40);
    set_x(38, -106);
    set_x(39, -127);
    set_x(40, 9);
    set_x(41, -112);
    set_x(42, -39);
    set_x(43, 61);
    set_x(44, -82);
    set_x(45, 105);
    set_x(46, 125);
    set_x(47, -5);
    set_x(48, 16);
    set_x(49, -67);
    set_x(50, 96);
    set_x(51, 81);
    set_x(52, 54);
    set_x(53, 63);
    set_x(54, 52);
    set_x(55, 90);
    set_x(56, -1);
    set_x(57, 74);
    set_x(58, -9);
    set_x(59, 124);
    set_x(60, -56);
    set_x(61, 123);
    set_x(62, 23);
    set_x(63, 0);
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
    set_x(0, -12);
    set_x(1, -98);
    set_x(2, -122);
    set_x(3, 25);
    set_x(4, 125);
    set_x(5, -50);
    set_x(6, -121);
    set_x(7, 5);
    set_x(8, 30);
    set_x(9, 45);
    set_x(10, 88);
    set_x(11, -6);
    set_x(12, 1);
    set_x(13, -29);
    set_x(14, -114);
    set_x(15, -123);
    set_x(16, 49);
    set_x(17, 78);
    set_x(18, -55);
    set_x(19, 3);
    set_x(20, -115);
    set_x(21, -123);
    set_x(22, 81);
    set_x(23, -99);
    set_x(24, -43);
    set_x(25, 32);
    set_x(26, -37);
    set_x(27, 112);
    set_x(28, -22);
    set_x(29, -107);
    set_x(30, 4);
    set_x(31, 18);
    set_x(32, -39);
    set_x(33, -127);
    set_x(34, -104);
    set_x(35, 109);
    set_x(36, 22);
    set_x(37, 102);
    set_x(38, 9);
    set_x(39, 94);
    set_x(40, 109);
    set_x(41, -29);
    set_x(42, -52);
    set_x(43, -8);
    set_x(44, 122);
    set_x(45, 69);
    set_x(46, 115);
    set_x(47, -68);
    set_x(48, -22);
    set_x(49, -66);
    set_x(50, 90);
    set_x(51, 24);
    set_x(52, -104);
    set_x(53, 105);
    set_x(54, -85);
    set_x(55, -23);
    set_x(56, 51);
    set_x(57, -95);
    set_x(58, -99);
    set_x(59, 37);
    set_x(60, -74);
    set_x(61, -116);
    set_x(62, 67);
    set_x(63, 122);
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
