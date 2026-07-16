`timescale 1ns/1ps
module tb_ft_c09_l20_o_t8_h96cb0ab5;
  localparam int XW = 8;
  localparam int ACCW = 32;
  localparam int N = 64;
  localparam int M = 16;
  logic signed [N*XW-1:0] i_x_flat;
  logic signed [M*ACCW-1:0] y_direct;
  logic signed [M*ACCW-1:0] y_pair;
  logic signed [M*ACCW-1:0] y_cse;

  ft_c09_l20_o_t8_h96cb0ab5_direct u_direct (
      .i_x_flat(i_x_flat),
      .o_y_flat(y_direct)
  );
  ft_c09_l20_o_t8_h96cb0ab5_copyneg u_pair (
      .i_x_flat(i_x_flat),
      .o_y_flat(y_pair)
  );
  ft_c09_l20_o_t8_h96cb0ab5_signed_cse u_cse (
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
            0: expected_y = 32'sd7;
            1: expected_y = -32'sd113;
            2: expected_y = 32'sd37;
            3: expected_y = 32'sd44;
            4: expected_y = -32'sd25;
            5: expected_y = 32'sd45;
            6: expected_y = -32'sd19;
            7: expected_y = -32'sd158;
            8: expected_y = -32'sd69;
            9: expected_y = -32'sd120;
            10: expected_y = -32'sd207;
            11: expected_y = -32'sd76;
            12: expected_y = -32'sd45;
            13: expected_y = 32'sd0;
            14: expected_y = -32'sd25;
            15: expected_y = 32'sd113;
            default: expected_y = '0;
          endcase
        end
        5: begin
          case (row)
            0: expected_y = 32'sd365;
            1: expected_y = -32'sd382;
            2: expected_y = 32'sd675;
            3: expected_y = -32'sd528;
            4: expected_y = 32'sd515;
            5: expected_y = 32'sd186;
            6: expected_y = -32'sd473;
            7: expected_y = 32'sd747;
            8: expected_y = 32'sd339;
            9: expected_y = -32'sd539;
            10: expected_y = 32'sd331;
            11: expected_y = -32'sd613;
            12: expected_y = 32'sd112;
            13: expected_y = 32'sd529;
            14: expected_y = -32'sd555;
            15: expected_y = 32'sd196;
            default: expected_y = '0;
          endcase
        end
        6: begin
          case (row)
            0: expected_y = 32'sd1;
            1: expected_y = 32'sd431;
            2: expected_y = -32'sd190;
            3: expected_y = -32'sd215;
            4: expected_y = -32'sd77;
            5: expected_y = 32'sd140;
            6: expected_y = 32'sd182;
            7: expected_y = 32'sd50;
            8: expected_y = 32'sd92;
            9: expected_y = 32'sd163;
            10: expected_y = 32'sd132;
            11: expected_y = 32'sd1012;
            12: expected_y = -32'sd310;
            13: expected_y = -32'sd393;
            14: expected_y = -32'sd50;
            15: expected_y = -32'sd110;
            default: expected_y = '0;
          endcase
        end
        7: begin
          case (row)
            0: expected_y = 32'sd276;
            1: expected_y = -32'sd104;
            2: expected_y = 32'sd217;
            3: expected_y = 32'sd89;
            4: expected_y = 32'sd174;
            5: expected_y = -32'sd625;
            6: expected_y = 32'sd110;
            7: expected_y = 32'sd589;
            8: expected_y = 32'sd787;
            9: expected_y = 32'sd499;
            10: expected_y = -32'sd129;
            11: expected_y = -32'sd459;
            12: expected_y = 32'sd740;
            13: expected_y = 32'sd23;
            14: expected_y = 32'sd838;
            15: expected_y = -32'sd365;
            default: expected_y = '0;
          endcase
        end
        8: begin
          case (row)
            0: expected_y = 32'sd225;
            1: expected_y = -32'sd243;
            2: expected_y = 32'sd49;
            3: expected_y = -32'sd163;
            4: expected_y = -32'sd60;
            5: expected_y = -32'sd236;
            6: expected_y = -32'sd78;
            7: expected_y = 32'sd323;
            8: expected_y = 32'sd283;
            9: expected_y = 32'sd64;
            10: expected_y = 32'sd847;
            11: expected_y = -32'sd478;
            12: expected_y = -32'sd39;
            13: expected_y = -32'sd324;
            14: expected_y = -32'sd208;
            15: expected_y = -32'sd515;
            default: expected_y = '0;
          endcase
        end
        9: begin
          case (row)
            0: expected_y = 32'sd381;
            1: expected_y = 32'sd118;
            2: expected_y = -32'sd72;
            3: expected_y = 32'sd151;
            4: expected_y = 32'sd592;
            5: expected_y = -32'sd539;
            6: expected_y = 32'sd524;
            7: expected_y = -32'sd666;
            8: expected_y = -32'sd1032;
            9: expected_y = -32'sd441;
            10: expected_y = -32'sd300;
            11: expected_y = -32'sd218;
            12: expected_y = 32'sd591;
            13: expected_y = -32'sd32;
            14: expected_y = 32'sd743;
            15: expected_y = -32'sd624;
            default: expected_y = '0;
          endcase
        end
        10: begin
          case (row)
            0: expected_y = -32'sd458;
            1: expected_y = 32'sd274;
            2: expected_y = -32'sd113;
            3: expected_y = 32'sd45;
            4: expected_y = -32'sd441;
            5: expected_y = 32'sd54;
            6: expected_y = -32'sd18;
            7: expected_y = 32'sd123;
            8: expected_y = -32'sd458;
            9: expected_y = 32'sd130;
            10: expected_y = -32'sd328;
            11: expected_y = 32'sd391;
            12: expected_y = -32'sd284;
            13: expected_y = -32'sd508;
            14: expected_y = -32'sd16;
            15: expected_y = -32'sd207;
            default: expected_y = '0;
          endcase
        end
        11: begin
          case (row)
            0: expected_y = 32'sd520;
            1: expected_y = -32'sd283;
            2: expected_y = -32'sd464;
            3: expected_y = 32'sd7;
            4: expected_y = -32'sd77;
            5: expected_y = 32'sd620;
            6: expected_y = 32'sd705;
            7: expected_y = -32'sd969;
            8: expected_y = -32'sd1267;
            9: expected_y = -32'sd504;
            10: expected_y = -32'sd645;
            11: expected_y = 32'sd189;
            12: expected_y = 32'sd168;
            13: expected_y = -32'sd398;
            14: expected_y = 32'sd265;
            15: expected_y = -32'sd152;
            default: expected_y = '0;
          endcase
        end
        12: begin
          case (row)
            0: expected_y = 32'sd70;
            1: expected_y = 32'sd174;
            2: expected_y = -32'sd459;
            3: expected_y = 32'sd68;
            4: expected_y = -32'sd385;
            5: expected_y = 32'sd296;
            6: expected_y = -32'sd282;
            7: expected_y = 32'sd88;
            8: expected_y = -32'sd128;
            9: expected_y = 32'sd491;
            10: expected_y = 32'sd170;
            11: expected_y = 32'sd181;
            12: expected_y = -32'sd375;
            13: expected_y = 32'sd11;
            14: expected_y = -32'sd32;
            15: expected_y = 32'sd213;
            default: expected_y = '0;
          endcase
        end
        13: begin
          case (row)
            0: expected_y = 32'sd33;
            1: expected_y = -32'sd503;
            2: expected_y = 32'sd88;
            3: expected_y = 32'sd252;
            4: expected_y = 32'sd427;
            5: expected_y = -32'sd110;
            6: expected_y = -32'sd390;
            7: expected_y = 32'sd174;
            8: expected_y = -32'sd507;
            9: expected_y = -32'sd230;
            10: expected_y = 32'sd485;
            11: expected_y = -32'sd348;
            12: expected_y = -32'sd498;
            13: expected_y = -32'sd410;
            14: expected_y = 32'sd895;
            15: expected_y = -32'sd265;
            default: expected_y = '0;
          endcase
        end
        14: begin
          case (row)
            0: expected_y = 32'sd151;
            1: expected_y = 32'sd564;
            2: expected_y = 32'sd115;
            3: expected_y = -32'sd215;
            4: expected_y = -32'sd206;
            5: expected_y = 32'sd242;
            6: expected_y = -32'sd99;
            7: expected_y = 32'sd24;
            8: expected_y = 32'sd117;
            9: expected_y = 32'sd510;
            10: expected_y = -32'sd490;
            11: expected_y = -32'sd629;
            12: expected_y = 32'sd16;
            13: expected_y = 32'sd311;
            14: expected_y = 32'sd45;
            15: expected_y = 32'sd31;
            default: expected_y = '0;
          endcase
        end
        15: begin
          case (row)
            0: expected_y = 32'sd204;
            1: expected_y = 32'sd95;
            2: expected_y = -32'sd355;
            3: expected_y = -32'sd393;
            4: expected_y = 32'sd94;
            5: expected_y = 32'sd512;
            6: expected_y = -32'sd702;
            7: expected_y = -32'sd126;
            8: expected_y = 32'sd82;
            9: expected_y = -32'sd45;
            10: expected_y = 32'sd475;
            11: expected_y = -32'sd377;
            12: expected_y = -32'sd267;
            13: expected_y = 32'sd478;
            14: expected_y = -32'sd239;
            15: expected_y = -32'sd247;
            default: expected_y = '0;
          endcase
        end
        16: begin
          case (row)
            0: expected_y = 32'sd336;
            1: expected_y = -32'sd421;
            2: expected_y = -32'sd127;
            3: expected_y = -32'sd53;
            4: expected_y = 32'sd380;
            5: expected_y = 32'sd625;
            6: expected_y = -32'sd431;
            7: expected_y = -32'sd148;
            8: expected_y = -32'sd660;
            9: expected_y = -32'sd995;
            10: expected_y = 32'sd253;
            11: expected_y = 32'sd263;
            12: expected_y = -32'sd565;
            13: expected_y = 32'sd431;
            14: expected_y = -32'sd57;
            15: expected_y = -32'sd295;
            default: expected_y = '0;
          endcase
        end
        17: begin
          case (row)
            0: expected_y = -32'sd338;
            1: expected_y = 32'sd745;
            2: expected_y = 32'sd279;
            3: expected_y = -32'sd304;
            4: expected_y = 32'sd369;
            5: expected_y = -32'sd597;
            6: expected_y = -32'sd299;
            7: expected_y = 32'sd11;
            8: expected_y = 32'sd709;
            9: expected_y = 32'sd232;
            10: expected_y = 32'sd286;
            11: expected_y = 32'sd432;
            12: expected_y = -32'sd304;
            13: expected_y = -32'sd32;
            14: expected_y = -32'sd164;
            15: expected_y = -32'sd472;
            default: expected_y = '0;
          endcase
        end
        18: begin
          case (row)
            0: expected_y = 32'sd231;
            1: expected_y = 32'sd7;
            2: expected_y = -32'sd1186;
            3: expected_y = -32'sd316;
            4: expected_y = 32'sd375;
            5: expected_y = -32'sd21;
            6: expected_y = -32'sd43;
            7: expected_y = 32'sd95;
            8: expected_y = -32'sd256;
            9: expected_y = -32'sd163;
            10: expected_y = -32'sd532;
            11: expected_y = 32'sd454;
            12: expected_y = -32'sd164;
            13: expected_y = -32'sd237;
            14: expected_y = -32'sd430;
            15: expected_y = 32'sd13;
            default: expected_y = '0;
          endcase
        end
        19: begin
          case (row)
            0: expected_y = 32'sd60;
            1: expected_y = -32'sd507;
            2: expected_y = -32'sd312;
            3: expected_y = 32'sd9;
            4: expected_y = 32'sd979;
            5: expected_y = -32'sd181;
            6: expected_y = -32'sd563;
            7: expected_y = 32'sd86;
            8: expected_y = 32'sd83;
            9: expected_y = 32'sd314;
            10: expected_y = 32'sd595;
            11: expected_y = -32'sd104;
            12: expected_y = 32'sd496;
            13: expected_y = -32'sd298;
            14: expected_y = -32'sd40;
            15: expected_y = 32'sd360;
            default: expected_y = '0;
          endcase
        end
        20: begin
          case (row)
            0: expected_y = -32'sd375;
            1: expected_y = 32'sd583;
            2: expected_y = -32'sd237;
            3: expected_y = -32'sd321;
            4: expected_y = -32'sd49;
            5: expected_y = -32'sd77;
            6: expected_y = -32'sd123;
            7: expected_y = 32'sd39;
            8: expected_y = 32'sd515;
            9: expected_y = 32'sd406;
            10: expected_y = -32'sd360;
            11: expected_y = 32'sd171;
            12: expected_y = -32'sd143;
            13: expected_y = -32'sd170;
            14: expected_y = -32'sd176;
            15: expected_y = -32'sd4;
            default: expected_y = '0;
          endcase
        end
        21: begin
          case (row)
            0: expected_y = 32'sd5;
            1: expected_y = 32'sd65;
            2: expected_y = 32'sd488;
            3: expected_y = 32'sd478;
            4: expected_y = 32'sd209;
            5: expected_y = 32'sd645;
            6: expected_y = -32'sd722;
            7: expected_y = -32'sd265;
            8: expected_y = -32'sd97;
            9: expected_y = 32'sd154;
            10: expected_y = -32'sd274;
            11: expected_y = -32'sd47;
            12: expected_y = -32'sd547;
            13: expected_y = 32'sd1299;
            14: expected_y = 32'sd107;
            15: expected_y = 32'sd344;
            default: expected_y = '0;
          endcase
        end
        22: begin
          case (row)
            0: expected_y = -32'sd439;
            1: expected_y = 32'sd274;
            2: expected_y = -32'sd326;
            3: expected_y = 32'sd45;
            4: expected_y = -32'sd937;
            5: expected_y = 32'sd444;
            6: expected_y = 32'sd1064;
            7: expected_y = -32'sd512;
            8: expected_y = 32'sd210;
            9: expected_y = -32'sd286;
            10: expected_y = -32'sd151;
            11: expected_y = 32'sd18;
            12: expected_y = 32'sd2;
            13: expected_y = 32'sd370;
            14: expected_y = 32'sd238;
            15: expected_y = 32'sd381;
            default: expected_y = '0;
          endcase
        end
        23: begin
          case (row)
            0: expected_y = 32'sd441;
            1: expected_y = -32'sd643;
            2: expected_y = 32'sd182;
            3: expected_y = -32'sd1058;
            4: expected_y = -32'sd651;
            5: expected_y = 32'sd293;
            6: expected_y = -32'sd34;
            7: expected_y = -32'sd163;
            8: expected_y = 32'sd411;
            9: expected_y = -32'sd204;
            10: expected_y = 32'sd1169;
            11: expected_y = 32'sd513;
            12: expected_y = 32'sd576;
            13: expected_y = 32'sd910;
            14: expected_y = -32'sd4;
            15: expected_y = 32'sd228;
            default: expected_y = '0;
          endcase
        end
        24: begin
          case (row)
            0: expected_y = 32'sd282;
            1: expected_y = 32'sd119;
            2: expected_y = -32'sd790;
            3: expected_y = -32'sd668;
            4: expected_y = -32'sd285;
            5: expected_y = 32'sd502;
            6: expected_y = -32'sd46;
            7: expected_y = -32'sd228;
            8: expected_y = -32'sd403;
            9: expected_y = 32'sd345;
            10: expected_y = 32'sd736;
            11: expected_y = 32'sd589;
            12: expected_y = 32'sd116;
            13: expected_y = 32'sd316;
            14: expected_y = 32'sd62;
            15: expected_y = 32'sd3;
            default: expected_y = '0;
          endcase
        end
        25: begin
          case (row)
            0: expected_y = 32'sd341;
            1: expected_y = 32'sd509;
            2: expected_y = -32'sd371;
            3: expected_y = -32'sd622;
            4: expected_y = 32'sd240;
            5: expected_y = -32'sd729;
            6: expected_y = 32'sd312;
            7: expected_y = 32'sd121;
            8: expected_y = -32'sd324;
            9: expected_y = -32'sd449;
            10: expected_y = -32'sd525;
            11: expected_y = -32'sd654;
            12: expected_y = -32'sd302;
            13: expected_y = 32'sd296;
            14: expected_y = -32'sd297;
            15: expected_y = -32'sd946;
            default: expected_y = '0;
          endcase
        end
        26: begin
          case (row)
            0: expected_y = -32'sd200;
            1: expected_y = 32'sd683;
            2: expected_y = 32'sd614;
            3: expected_y = -32'sd496;
            4: expected_y = 32'sd409;
            5: expected_y = -32'sd407;
            6: expected_y = -32'sd830;
            7: expected_y = -32'sd733;
            8: expected_y = 32'sd373;
            9: expected_y = 32'sd392;
            10: expected_y = -32'sd646;
            11: expected_y = 32'sd471;
            12: expected_y = 32'sd76;
            13: expected_y = 32'sd43;
            14: expected_y = -32'sd297;
            15: expected_y = 32'sd233;
            default: expected_y = '0;
          endcase
        end
        27: begin
          case (row)
            0: expected_y = -32'sd276;
            1: expected_y = 32'sd313;
            2: expected_y = 32'sd391;
            3: expected_y = -32'sd203;
            4: expected_y = -32'sd193;
            5: expected_y = -32'sd454;
            6: expected_y = 32'sd389;
            7: expected_y = -32'sd842;
            8: expected_y = 32'sd777;
            9: expected_y = 32'sd428;
            10: expected_y = -32'sd838;
            11: expected_y = 32'sd806;
            12: expected_y = -32'sd12;
            13: expected_y = -32'sd4;
            14: expected_y = -32'sd464;
            15: expected_y = -32'sd215;
            default: expected_y = '0;
          endcase
        end
        28: begin
          case (row)
            0: expected_y = 32'sd707;
            1: expected_y = 32'sd598;
            2: expected_y = -32'sd140;
            3: expected_y = 32'sd379;
            4: expected_y = 32'sd295;
            5: expected_y = 32'sd283;
            6: expected_y = -32'sd32;
            7: expected_y = -32'sd715;
            8: expected_y = -32'sd334;
            9: expected_y = 32'sd156;
            10: expected_y = 32'sd201;
            11: expected_y = -32'sd837;
            12: expected_y = -32'sd124;
            13: expected_y = 32'sd350;
            14: expected_y = 32'sd518;
            15: expected_y = 32'sd44;
            default: expected_y = '0;
          endcase
        end
        29: begin
          case (row)
            0: expected_y = -32'sd414;
            1: expected_y = -32'sd531;
            2: expected_y = -32'sd517;
            3: expected_y = 32'sd34;
            4: expected_y = 32'sd417;
            5: expected_y = 32'sd429;
            6: expected_y = 32'sd229;
            7: expected_y = 32'sd94;
            8: expected_y = 32'sd602;
            9: expected_y = 32'sd42;
            10: expected_y = -32'sd759;
            11: expected_y = -32'sd214;
            12: expected_y = 32'sd670;
            13: expected_y = -32'sd87;
            14: expected_y = 32'sd341;
            15: expected_y = 32'sd157;
            default: expected_y = '0;
          endcase
        end
        30: begin
          case (row)
            0: expected_y = -32'sd54;
            1: expected_y = -32'sd17;
            2: expected_y = 32'sd448;
            3: expected_y = -32'sd668;
            4: expected_y = 32'sd167;
            5: expected_y = 32'sd90;
            6: expected_y = -32'sd182;
            7: expected_y = 32'sd92;
            8: expected_y = -32'sd544;
            9: expected_y = -32'sd265;
            10: expected_y = -32'sd306;
            11: expected_y = -32'sd385;
            12: expected_y = 32'sd348;
            13: expected_y = 32'sd422;
            14: expected_y = -32'sd76;
            15: expected_y = -32'sd535;
            default: expected_y = '0;
          endcase
        end
        31: begin
          case (row)
            0: expected_y = -32'sd388;
            1: expected_y = 32'sd3;
            2: expected_y = -32'sd25;
            3: expected_y = 32'sd844;
            4: expected_y = -32'sd95;
            5: expected_y = 32'sd11;
            6: expected_y = 32'sd690;
            7: expected_y = 32'sd414;
            8: expected_y = -32'sd120;
            9: expected_y = 32'sd267;
            10: expected_y = -32'sd473;
            11: expected_y = 32'sd905;
            12: expected_y = -32'sd207;
            13: expected_y = 32'sd311;
            14: expected_y = 32'sd183;
            15: expected_y = -32'sd785;
            default: expected_y = '0;
          endcase
        end
        32: begin
          case (row)
            0: expected_y = -32'sd148;
            1: expected_y = -32'sd675;
            2: expected_y = 32'sd399;
            3: expected_y = -32'sd528;
            4: expected_y = 32'sd108;
            5: expected_y = 32'sd9;
            6: expected_y = -32'sd841;
            7: expected_y = 32'sd82;
            8: expected_y = 32'sd118;
            9: expected_y = -32'sd127;
            10: expected_y = -32'sd333;
            11: expected_y = -32'sd77;
            12: expected_y = 32'sd634;
            13: expected_y = 32'sd187;
            14: expected_y = -32'sd198;
            15: expected_y = -32'sd91;
            default: expected_y = '0;
          endcase
        end
        33: begin
          case (row)
            0: expected_y = 32'sd421;
            1: expected_y = 32'sd215;
            2: expected_y = -32'sd321;
            3: expected_y = -32'sd88;
            4: expected_y = -32'sd542;
            5: expected_y = 32'sd307;
            6: expected_y = -32'sd365;
            7: expected_y = -32'sd95;
            8: expected_y = 32'sd970;
            9: expected_y = 32'sd265;
            10: expected_y = -32'sd377;
            11: expected_y = -32'sd212;
            12: expected_y = -32'sd62;
            13: expected_y = -32'sd457;
            14: expected_y = 32'sd208;
            15: expected_y = -32'sd305;
            default: expected_y = '0;
          endcase
        end
        34: begin
          case (row)
            0: expected_y = -32'sd503;
            1: expected_y = 32'sd231;
            2: expected_y = -32'sd812;
            3: expected_y = -32'sd314;
            4: expected_y = -32'sd201;
            5: expected_y = 32'sd280;
            6: expected_y = 32'sd810;
            7: expected_y = -32'sd37;
            8: expected_y = -32'sd974;
            9: expected_y = 32'sd777;
            10: expected_y = 32'sd634;
            11: expected_y = -32'sd375;
            12: expected_y = 32'sd47;
            13: expected_y = -32'sd516;
            14: expected_y = -32'sd278;
            15: expected_y = -32'sd96;
            default: expected_y = '0;
          endcase
        end
        35: begin
          case (row)
            0: expected_y = -32'sd238;
            1: expected_y = 32'sd352;
            2: expected_y = 32'sd464;
            3: expected_y = 32'sd189;
            4: expected_y = 32'sd167;
            5: expected_y = -32'sd276;
            6: expected_y = 32'sd193;
            7: expected_y = 32'sd1;
            8: expected_y = -32'sd562;
            9: expected_y = -32'sd247;
            10: expected_y = -32'sd991;
            11: expected_y = -32'sd461;
            12: expected_y = -32'sd273;
            13: expected_y = -32'sd395;
            14: expected_y = 32'sd216;
            15: expected_y = -32'sd425;
            default: expected_y = '0;
          endcase
        end
        36: begin
          case (row)
            0: expected_y = 32'sd183;
            1: expected_y = -32'sd10;
            2: expected_y = 32'sd23;
            3: expected_y = 32'sd800;
            4: expected_y = 32'sd540;
            5: expected_y = -32'sd469;
            6: expected_y = -32'sd780;
            7: expected_y = 32'sd213;
            8: expected_y = -32'sd110;
            9: expected_y = -32'sd492;
            10: expected_y = -32'sd663;
            11: expected_y = -32'sd375;
            12: expected_y = -32'sd583;
            13: expected_y = 32'sd286;
            14: expected_y = -32'sd319;
            15: expected_y = 32'sd141;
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
    set_x(1, -32);
    set_x(2, 0);
    set_x(3, 0);
    set_x(4, 0);
    set_x(5, 0);
    set_x(6, 0);
    set_x(7, 113);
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
    set_x(19, 25);
    set_x(20, -101);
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
    set_x(1, -40);
    set_x(2, 0);
    set_x(3, 53);
    set_x(4, 51);
    set_x(5, -11);
    set_x(6, 74);
    set_x(7, 68);
    set_x(8, 57);
    set_x(9, 64);
    set_x(10, 101);
    set_x(11, 3);
    set_x(12, -112);
    set_x(13, -100);
    set_x(14, 42);
    set_x(15, 9);
    set_x(16, 112);
    set_x(17, 105);
    set_x(18, -68);
    set_x(19, -42);
    set_x(20, 58);
    set_x(21, -67);
    set_x(22, 125);
    set_x(23, -21);
    set_x(24, 20);
    set_x(25, -53);
    set_x(26, -22);
    set_x(27, -110);
    set_x(28, -107);
    set_x(29, 42);
    set_x(30, -81);
    set_x(31, -55);
    set_x(32, 120);
    set_x(33, 76);
    set_x(34, 111);
    set_x(35, 94);
    set_x(36, -113);
    set_x(37, -55);
    set_x(38, -93);
    set_x(39, -74);
    set_x(40, 44);
    set_x(41, -90);
    set_x(42, 120);
    set_x(43, 54);
    set_x(44, 96);
    set_x(45, 46);
    set_x(46, -110);
    set_x(47, 88);
    set_x(48, 100);
    set_x(49, -79);
    set_x(50, -98);
    set_x(51, 103);
    set_x(52, 65);
    set_x(53, -33);
    set_x(54, -56);
    set_x(55, -112);
    set_x(56, 16);
    set_x(57, 21);
    set_x(58, 43);
    set_x(59, 62);
    set_x(60, -67);
    set_x(61, 111);
    set_x(62, -100);
    set_x(63, -122);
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
    set_x(1, -27);
    set_x(2, 22);
    set_x(3, -94);
    set_x(4, -10);
    set_x(5, -105);
    set_x(6, -52);
    set_x(7, -60);
    set_x(8, -43);
    set_x(9, 25);
    set_x(10, -79);
    set_x(11, -60);
    set_x(12, -106);
    set_x(13, -2);
    set_x(14, 17);
    set_x(15, -70);
    set_x(16, 30);
    set_x(17, -81);
    set_x(18, -40);
    set_x(19, 21);
    set_x(20, 117);
    set_x(21, 14);
    set_x(22, 115);
    set_x(23, -89);
    set_x(24, -105);
    set_x(25, -85);
    set_x(26, 89);
    set_x(27, 60);
    set_x(28, -43);
    set_x(29, 46);
    set_x(30, 29);
    set_x(31, -25);
    set_x(32, 72);
    set_x(33, 50);
    set_x(34, 12);
    set_x(35, 62);
    set_x(36, 102);
    set_x(37, 79);
    set_x(38, -56);
    set_x(39, 119);
    set_x(40, 73);
    set_x(41, -127);
    set_x(42, 49);
    set_x(43, -100);
    set_x(44, 37);
    set_x(45, -74);
    set_x(46, 46);
    set_x(47, -32);
    set_x(48, -31);
    set_x(49, -4);
    set_x(50, -107);
    set_x(51, 9);
    set_x(52, -115);
    set_x(53, -113);
    set_x(54, -74);
    set_x(55, -21);
    set_x(56, -80);
    set_x(57, 5);
    set_x(58, 58);
    set_x(59, 86);
    set_x(60, -107);
    set_x(61, 115);
    set_x(62, -18);
    set_x(63, -109);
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
    set_x(0, -115);
    set_x(1, 72);
    set_x(2, -83);
    set_x(3, 18);
    set_x(4, 6);
    set_x(5, 94);
    set_x(6, -81);
    set_x(7, 55);
    set_x(8, -113);
    set_x(9, -116);
    set_x(10, -53);
    set_x(11, -80);
    set_x(12, 72);
    set_x(13, -126);
    set_x(14, -103);
    set_x(15, -57);
    set_x(16, 71);
    set_x(17, 107);
    set_x(18, 51);
    set_x(19, -84);
    set_x(20, 4);
    set_x(21, 6);
    set_x(22, -114);
    set_x(23, -121);
    set_x(24, 87);
    set_x(25, -118);
    set_x(26, 42);
    set_x(27, -128);
    set_x(28, -45);
    set_x(29, -5);
    set_x(30, 126);
    set_x(31, 87);
    set_x(32, -24);
    set_x(33, -103);
    set_x(34, -72);
    set_x(35, 10);
    set_x(36, -98);
    set_x(37, -87);
    set_x(38, 95);
    set_x(39, -88);
    set_x(40, 30);
    set_x(41, 126);
    set_x(42, -80);
    set_x(43, -11);
    set_x(44, 12);
    set_x(45, 56);
    set_x(46, 117);
    set_x(47, 125);
    set_x(48, -39);
    set_x(49, -39);
    set_x(50, -106);
    set_x(51, -7);
    set_x(52, 20);
    set_x(53, 1);
    set_x(54, 56);
    set_x(55, 62);
    set_x(56, 86);
    set_x(57, 37);
    set_x(58, -93);
    set_x(59, -96);
    set_x(60, 52);
    set_x(61, -46);
    set_x(62, 77);
    set_x(63, -80);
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
    set_x(0, -121);
    set_x(1, 2);
    set_x(2, -67);
    set_x(3, -72);
    set_x(4, 99);
    set_x(5, 69);
    set_x(6, -25);
    set_x(7, -34);
    set_x(8, 69);
    set_x(9, 44);
    set_x(10, -84);
    set_x(11, 84);
    set_x(12, 38);
    set_x(13, -97);
    set_x(14, -36);
    set_x(15, -5);
    set_x(16, 87);
    set_x(17, 44);
    set_x(18, -35);
    set_x(19, -94);
    set_x(20, 110);
    set_x(21, 108);
    set_x(22, 36);
    set_x(23, 98);
    set_x(24, 56);
    set_x(25, -116);
    set_x(26, -76);
    set_x(27, -50);
    set_x(28, -2);
    set_x(29, -85);
    set_x(30, -53);
    set_x(31, -77);
    set_x(32, 26);
    set_x(33, -55);
    set_x(34, 50);
    set_x(35, 79);
    set_x(36, -13);
    set_x(37, -102);
    set_x(38, -110);
    set_x(39, 100);
    set_x(40, 61);
    set_x(41, -83);
    set_x(42, -119);
    set_x(43, 0);
    set_x(44, -94);
    set_x(45, 96);
    set_x(46, -17);
    set_x(47, -100);
    set_x(48, 54);
    set_x(49, 90);
    set_x(50, 28);
    set_x(51, 80);
    set_x(52, -38);
    set_x(53, 98);
    set_x(54, 76);
    set_x(55, 31);
    set_x(56, 66);
    set_x(57, 124);
    set_x(58, 66);
    set_x(59, 42);
    set_x(60, 1);
    set_x(61, 3);
    set_x(62, 87);
    set_x(63, 5);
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
    set_x(0, -76);
    set_x(1, -40);
    set_x(2, -110);
    set_x(3, 101);
    set_x(4, 110);
    set_x(5, -77);
    set_x(6, -59);
    set_x(7, -36);
    set_x(8, 79);
    set_x(9, -94);
    set_x(10, -16);
    set_x(11, 115);
    set_x(12, -119);
    set_x(13, -59);
    set_x(14, -4);
    set_x(15, 15);
    set_x(16, 51);
    set_x(17, 33);
    set_x(18, -109);
    set_x(19, -78);
    set_x(20, -27);
    set_x(21, -44);
    set_x(22, 110);
    set_x(23, 79);
    set_x(24, 15);
    set_x(25, 18);
    set_x(26, 40);
    set_x(27, -104);
    set_x(28, 42);
    set_x(29, -74);
    set_x(30, 66);
    set_x(31, 62);
    set_x(32, -21);
    set_x(33, -54);
    set_x(34, -46);
    set_x(35, 94);
    set_x(36, 54);
    set_x(37, 12);
    set_x(38, -122);
    set_x(39, 114);
    set_x(40, -75);
    set_x(41, 110);
    set_x(42, 96);
    set_x(43, 90);
    set_x(44, -24);
    set_x(45, 10);
    set_x(46, -114);
    set_x(47, -100);
    set_x(48, -102);
    set_x(49, 40);
    set_x(50, -55);
    set_x(51, 45);
    set_x(52, 78);
    set_x(53, -30);
    set_x(54, 70);
    set_x(55, -48);
    set_x(56, 46);
    set_x(57, -94);
    set_x(58, 88);
    set_x(59, 76);
    set_x(60, -55);
    set_x(61, -117);
    set_x(62, 56);
    set_x(63, -116);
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
    set_x(0, 29);
    set_x(1, 89);
    set_x(2, -48);
    set_x(3, -90);
    set_x(4, 6);
    set_x(5, 90);
    set_x(6, 102);
    set_x(7, 42);
    set_x(8, -84);
    set_x(9, 90);
    set_x(10, 91);
    set_x(11, 97);
    set_x(12, -28);
    set_x(13, 107);
    set_x(14, 62);
    set_x(15, 66);
    set_x(16, -91);
    set_x(17, -119);
    set_x(18, 10);
    set_x(19, 100);
    set_x(20, 30);
    set_x(21, 111);
    set_x(22, -62);
    set_x(23, -56);
    set_x(24, -20);
    set_x(25, 46);
    set_x(26, 34);
    set_x(27, -39);
    set_x(28, 14);
    set_x(29, 28);
    set_x(30, -51);
    set_x(31, 12);
    set_x(32, 87);
    set_x(33, -33);
    set_x(34, 106);
    set_x(35, 48);
    set_x(36, 110);
    set_x(37, -31);
    set_x(38, 74);
    set_x(39, 63);
    set_x(40, -98);
    set_x(41, -26);
    set_x(42, -51);
    set_x(43, -26);
    set_x(44, -4);
    set_x(45, 102);
    set_x(46, 70);
    set_x(47, 19);
    set_x(48, -36);
    set_x(49, 67);
    set_x(50, 26);
    set_x(51, -23);
    set_x(52, -126);
    set_x(53, 14);
    set_x(54, -82);
    set_x(55, 13);
    set_x(56, 85);
    set_x(57, -51);
    set_x(58, -55);
    set_x(59, 65);
    set_x(60, -18);
    set_x(61, -4);
    set_x(62, 93);
    set_x(63, 34);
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
    set_x(0, 11);
    set_x(1, -82);
    set_x(2, 68);
    set_x(3, 77);
    set_x(4, 48);
    set_x(5, -52);
    set_x(6, -73);
    set_x(7, -102);
    set_x(8, 53);
    set_x(9, 106);
    set_x(10, 40);
    set_x(11, 121);
    set_x(12, -9);
    set_x(13, 105);
    set_x(14, 31);
    set_x(15, 10);
    set_x(16, -67);
    set_x(17, -87);
    set_x(18, 10);
    set_x(19, 123);
    set_x(20, -21);
    set_x(21, 104);
    set_x(22, 103);
    set_x(23, -16);
    set_x(24, -15);
    set_x(25, -14);
    set_x(26, 77);
    set_x(27, -116);
    set_x(28, 91);
    set_x(29, -101);
    set_x(30, 114);
    set_x(31, 10);
    set_x(32, 93);
    set_x(33, -100);
    set_x(34, 41);
    set_x(35, 118);
    set_x(36, 120);
    set_x(37, 75);
    set_x(38, 86);
    set_x(39, 84);
    set_x(40, 1);
    set_x(41, 64);
    set_x(42, 79);
    set_x(43, -68);
    set_x(44, -15);
    set_x(45, -103);
    set_x(46, 78);
    set_x(47, -42);
    set_x(48, 106);
    set_x(49, -51);
    set_x(50, 22);
    set_x(51, 110);
    set_x(52, 7);
    set_x(53, 36);
    set_x(54, 103);
    set_x(55, -113);
    set_x(56, -109);
    set_x(57, 51);
    set_x(58, 1);
    set_x(59, 31);
    set_x(60, -101);
    set_x(61, -70);
    set_x(62, 49);
    set_x(63, 47);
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
    set_x(0, 35);
    set_x(1, -23);
    set_x(2, -114);
    set_x(3, -4);
    set_x(4, -16);
    set_x(5, 103);
    set_x(6, 22);
    set_x(7, 18);
    set_x(8, -122);
    set_x(9, 17);
    set_x(10, 23);
    set_x(11, -95);
    set_x(12, -35);
    set_x(13, 30);
    set_x(14, -114);
    set_x(15, 104);
    set_x(16, -114);
    set_x(17, -83);
    set_x(18, -115);
    set_x(19, -20);
    set_x(20, -122);
    set_x(21, 6);
    set_x(22, 97);
    set_x(23, 39);
    set_x(24, 43);
    set_x(25, -8);
    set_x(26, 26);
    set_x(27, 92);
    set_x(28, -78);
    set_x(29, -69);
    set_x(30, -84);
    set_x(31, -126);
    set_x(32, -30);
    set_x(33, -58);
    set_x(34, 43);
    set_x(35, -54);
    set_x(36, -90);
    set_x(37, 111);
    set_x(38, 121);
    set_x(39, -70);
    set_x(40, -109);
    set_x(41, 80);
    set_x(42, -78);
    set_x(43, -77);
    set_x(44, -11);
    set_x(45, -126);
    set_x(46, 8);
    set_x(47, -119);
    set_x(48, -116);
    set_x(49, -65);
    set_x(50, -3);
    set_x(51, -75);
    set_x(52, -48);
    set_x(53, -23);
    set_x(54, 16);
    set_x(55, 32);
    set_x(56, 103);
    set_x(57, 0);
    set_x(58, -119);
    set_x(59, -60);
    set_x(60, -118);
    set_x(61, -27);
    set_x(62, -93);
    set_x(63, 4);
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
    set_x(0, -34);
    set_x(1, 68);
    set_x(2, -34);
    set_x(3, -88);
    set_x(4, 68);
    set_x(5, 85);
    set_x(6, -93);
    set_x(7, 108);
    set_x(8, -93);
    set_x(9, -119);
    set_x(10, 72);
    set_x(11, 72);
    set_x(12, -31);
    set_x(13, 115);
    set_x(14, -35);
    set_x(15, 17);
    set_x(16, 83);
    set_x(17, 112);
    set_x(18, -74);
    set_x(19, 2);
    set_x(20, -128);
    set_x(21, 54);
    set_x(22, 17);
    set_x(23, 14);
    set_x(24, 112);
    set_x(25, 67);
    set_x(26, 35);
    set_x(27, 2);
    set_x(28, -60);
    set_x(29, 21);
    set_x(30, -23);
    set_x(31, 39);
    set_x(32, -111);
    set_x(33, 23);
    set_x(34, 19);
    set_x(35, 21);
    set_x(36, 19);
    set_x(37, 5);
    set_x(38, -12);
    set_x(39, 89);
    set_x(40, 16);
    set_x(41, 53);
    set_x(42, -12);
    set_x(43, 14);
    set_x(44, -20);
    set_x(45, 64);
    set_x(46, -74);
    set_x(47, -76);
    set_x(48, 48);
    set_x(49, -4);
    set_x(50, 44);
    set_x(51, -101);
    set_x(52, 63);
    set_x(53, 74);
    set_x(54, -119);
    set_x(55, -4);
    set_x(56, 47);
    set_x(57, -118);
    set_x(58, 27);
    set_x(59, -48);
    set_x(60, 52);
    set_x(61, 26);
    set_x(62, -45);
    set_x(63, -52);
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
    set_x(0, 65);
    set_x(1, 16);
    set_x(2, 80);
    set_x(3, 114);
    set_x(4, -103);
    set_x(5, 77);
    set_x(6, 17);
    set_x(7, 14);
    set_x(8, -98);
    set_x(9, -72);
    set_x(10, -109);
    set_x(11, 34);
    set_x(12, 106);
    set_x(13, 18);
    set_x(14, 50);
    set_x(15, 42);
    set_x(16, -5);
    set_x(17, -39);
    set_x(18, -61);
    set_x(19, -86);
    set_x(20, -127);
    set_x(21, 29);
    set_x(22, 71);
    set_x(23, 37);
    set_x(24, -99);
    set_x(25, -114);
    set_x(26, -40);
    set_x(27, 5);
    set_x(28, -95);
    set_x(29, 111);
    set_x(30, -51);
    set_x(31, 61);
    set_x(32, -88);
    set_x(33, 63);
    set_x(34, 39);
    set_x(35, 101);
    set_x(36, -110);
    set_x(37, -13);
    set_x(38, 79);
    set_x(39, 45);
    set_x(40, -121);
    set_x(41, 72);
    set_x(42, -85);
    set_x(43, 80);
    set_x(44, -6);
    set_x(45, 55);
    set_x(46, -108);
    set_x(47, 70);
    set_x(48, -88);
    set_x(49, 65);
    set_x(50, 11);
    set_x(51, 69);
    set_x(52, 20);
    set_x(53, -6);
    set_x(54, 37);
    set_x(55, 30);
    set_x(56, 72);
    set_x(57, 13);
    set_x(58, -75);
    set_x(59, -47);
    set_x(60, -88);
    set_x(61, 16);
    set_x(62, -96);
    set_x(63, 104);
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
    set_x(0, 65);
    set_x(1, 36);
    set_x(2, 19);
    set_x(3, 24);
    set_x(4, -106);
    set_x(5, 45);
    set_x(6, 94);
    set_x(7, -6);
    set_x(8, 116);
    set_x(9, -9);
    set_x(10, 93);
    set_x(11, -22);
    set_x(12, -56);
    set_x(13, 124);
    set_x(14, 54);
    set_x(15, 30);
    set_x(16, -104);
    set_x(17, -26);
    set_x(18, -13);
    set_x(19, 69);
    set_x(20, -20);
    set_x(21, 40);
    set_x(22, 126);
    set_x(23, 76);
    set_x(24, 101);
    set_x(25, -18);
    set_x(26, -108);
    set_x(27, 85);
    set_x(28, -59);
    set_x(29, 118);
    set_x(30, -77);
    set_x(31, -106);
    set_x(32, 10);
    set_x(33, 41);
    set_x(34, 26);
    set_x(35, 42);
    set_x(36, 100);
    set_x(37, -15);
    set_x(38, 64);
    set_x(39, 99);
    set_x(40, 125);
    set_x(41, -103);
    set_x(42, -92);
    set_x(43, 43);
    set_x(44, -69);
    set_x(45, 32);
    set_x(46, -69);
    set_x(47, 100);
    set_x(48, -109);
    set_x(49, -11);
    set_x(50, 53);
    set_x(51, -87);
    set_x(52, 67);
    set_x(53, -113);
    set_x(54, 46);
    set_x(55, 49);
    set_x(56, 34);
    set_x(57, 79);
    set_x(58, -78);
    set_x(59, -82);
    set_x(60, 69);
    set_x(61, -57);
    set_x(62, 23);
    set_x(63, 65);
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
    set_x(0, 44);
    set_x(1, 85);
    set_x(2, 17);
    set_x(3, -25);
    set_x(4, 7);
    set_x(5, -68);
    set_x(6, 36);
    set_x(7, -107);
    set_x(8, 93);
    set_x(9, 93);
    set_x(10, 90);
    set_x(11, -105);
    set_x(12, 94);
    set_x(13, 28);
    set_x(14, 0);
    set_x(15, -115);
    set_x(16, -17);
    set_x(17, 40);
    set_x(18, 52);
    set_x(19, 71);
    set_x(20, 42);
    set_x(21, 109);
    set_x(22, 57);
    set_x(23, -2);
    set_x(24, -14);
    set_x(25, 50);
    set_x(26, 118);
    set_x(27, -28);
    set_x(28, 35);
    set_x(29, -30);
    set_x(30, 6);
    set_x(31, -91);
    set_x(32, -7);
    set_x(33, -15);
    set_x(34, 95);
    set_x(35, 123);
    set_x(36, 110);
    set_x(37, 31);
    set_x(38, 42);
    set_x(39, 30);
    set_x(40, -48);
    set_x(41, 116);
    set_x(42, -113);
    set_x(43, -77);
    set_x(44, -105);
    set_x(45, -128);
    set_x(46, -42);
    set_x(47, 56);
    set_x(48, 103);
    set_x(49, -127);
    set_x(50, 11);
    set_x(51, 19);
    set_x(52, -35);
    set_x(53, 108);
    set_x(54, -97);
    set_x(55, 81);
    set_x(56, -49);
    set_x(57, -47);
    set_x(58, 61);
    set_x(59, 0);
    set_x(60, 93);
    set_x(61, 63);
    set_x(62, 20);
    set_x(63, 126);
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
    set_x(0, -47);
    set_x(1, -35);
    set_x(2, -2);
    set_x(3, -124);
    set_x(4, 6);
    set_x(5, -127);
    set_x(6, 28);
    set_x(7, 4);
    set_x(8, 77);
    set_x(9, -76);
    set_x(10, -8);
    set_x(11, 40);
    set_x(12, -4);
    set_x(13, -76);
    set_x(14, 93);
    set_x(15, -98);
    set_x(16, -45);
    set_x(17, 110);
    set_x(18, 45);
    set_x(19, 49);
    set_x(20, 114);
    set_x(21, 1);
    set_x(22, -113);
    set_x(23, -32);
    set_x(24, 42);
    set_x(25, -28);
    set_x(26, -29);
    set_x(27, -50);
    set_x(28, -4);
    set_x(29, 123);
    set_x(30, -29);
    set_x(31, -63);
    set_x(32, 126);
    set_x(33, 81);
    set_x(34, 125);
    set_x(35, 33);
    set_x(36, -17);
    set_x(37, -56);
    set_x(38, 91);
    set_x(39, -53);
    set_x(40, 10);
    set_x(41, 4);
    set_x(42, 52);
    set_x(43, 0);
    set_x(44, 29);
    set_x(45, -9);
    set_x(46, -58);
    set_x(47, -41);
    set_x(48, -78);
    set_x(49, 91);
    set_x(50, -98);
    set_x(51, -128);
    set_x(52, -102);
    set_x(53, 93);
    set_x(54, 64);
    set_x(55, 93);
    set_x(56, -99);
    set_x(57, 99);
    set_x(58, 98);
    set_x(59, 66);
    set_x(60, 6);
    set_x(61, -94);
    set_x(62, 107);
    set_x(63, -61);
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
    set_x(0, 117);
    set_x(1, -57);
    set_x(2, 71);
    set_x(3, -13);
    set_x(4, 116);
    set_x(5, 62);
    set_x(6, -63);
    set_x(7, -67);
    set_x(8, 107);
    set_x(9, 7);
    set_x(10, 127);
    set_x(11, -27);
    set_x(12, 106);
    set_x(13, 81);
    set_x(14, -101);
    set_x(15, -1);
    set_x(16, 98);
    set_x(17, 94);
    set_x(18, 22);
    set_x(19, 66);
    set_x(20, -21);
    set_x(21, 100);
    set_x(22, 17);
    set_x(23, 32);
    set_x(24, -55);
    set_x(25, -23);
    set_x(26, 58);
    set_x(27, -68);
    set_x(28, 120);
    set_x(29, 38);
    set_x(30, -33);
    set_x(31, -93);
    set_x(32, 11);
    set_x(33, -44);
    set_x(34, 84);
    set_x(35, 48);
    set_x(36, 86);
    set_x(37, -29);
    set_x(38, 75);
    set_x(39, 91);
    set_x(40, -104);
    set_x(41, 25);
    set_x(42, 93);
    set_x(43, -36);
    set_x(44, 35);
    set_x(45, -102);
    set_x(46, -69);
    set_x(47, -71);
    set_x(48, -69);
    set_x(49, -96);
    set_x(50, -114);
    set_x(51, -72);
    set_x(52, -12);
    set_x(53, 49);
    set_x(54, 19);
    set_x(55, -128);
    set_x(56, -34);
    set_x(57, 125);
    set_x(58, 101);
    set_x(59, 34);
    set_x(60, -40);
    set_x(61, 124);
    set_x(62, -31);
    set_x(63, 92);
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
    set_x(0, 18);
    set_x(1, -3);
    set_x(2, -37);
    set_x(3, 115);
    set_x(4, 95);
    set_x(5, 0);
    set_x(6, 24);
    set_x(7, 104);
    set_x(8, -1);
    set_x(9, -53);
    set_x(10, 112);
    set_x(11, 20);
    set_x(12, 61);
    set_x(13, -69);
    set_x(14, -106);
    set_x(15, 76);
    set_x(16, 16);
    set_x(17, 68);
    set_x(18, 24);
    set_x(19, -69);
    set_x(20, 15);
    set_x(21, -29);
    set_x(22, -35);
    set_x(23, 70);
    set_x(24, 4);
    set_x(25, -17);
    set_x(26, 13);
    set_x(27, -50);
    set_x(28, -2);
    set_x(29, 36);
    set_x(30, -86);
    set_x(31, 62);
    set_x(32, 43);
    set_x(33, -28);
    set_x(34, 78);
    set_x(35, -53);
    set_x(36, -95);
    set_x(37, 49);
    set_x(38, -23);
    set_x(39, 55);
    set_x(40, 114);
    set_x(41, 117);
    set_x(42, -112);
    set_x(43, -21);
    set_x(44, 76);
    set_x(45, -61);
    set_x(46, 51);
    set_x(47, -98);
    set_x(48, 16);
    set_x(49, 52);
    set_x(50, -117);
    set_x(51, 3);
    set_x(52, -10);
    set_x(53, -82);
    set_x(54, -110);
    set_x(55, -66);
    set_x(56, 18);
    set_x(57, 83);
    set_x(58, -75);
    set_x(59, 31);
    set_x(60, 4);
    set_x(61, 53);
    set_x(62, -79);
    set_x(63, -46);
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
    set_x(0, -119);
    set_x(1, -51);
    set_x(2, -57);
    set_x(3, 13);
    set_x(4, -68);
    set_x(5, 36);
    set_x(6, 3);
    set_x(7, -119);
    set_x(8, -6);
    set_x(9, -76);
    set_x(10, 93);
    set_x(11, -37);
    set_x(12, -64);
    set_x(13, 11);
    set_x(14, 59);
    set_x(15, 104);
    set_x(16, -88);
    set_x(17, 30);
    set_x(18, -73);
    set_x(19, -43);
    set_x(20, -17);
    set_x(21, 35);
    set_x(22, -26);
    set_x(23, -34);
    set_x(24, -26);
    set_x(25, -5);
    set_x(26, 55);
    set_x(27, 87);
    set_x(28, -45);
    set_x(29, 19);
    set_x(30, -7);
    set_x(31, -90);
    set_x(32, 82);
    set_x(33, 84);
    set_x(34, -115);
    set_x(35, -77);
    set_x(36, -36);
    set_x(37, -11);
    set_x(38, 20);
    set_x(39, -103);
    set_x(40, -74);
    set_x(41, 33);
    set_x(42, -15);
    set_x(43, -92);
    set_x(44, 19);
    set_x(45, -100);
    set_x(46, 78);
    set_x(47, 18);
    set_x(48, -87);
    set_x(49, -18);
    set_x(50, -23);
    set_x(51, -55);
    set_x(52, -42);
    set_x(53, -55);
    set_x(54, 98);
    set_x(55, 71);
    set_x(56, -10);
    set_x(57, 27);
    set_x(58, -67);
    set_x(59, -80);
    set_x(60, -30);
    set_x(61, -94);
    set_x(62, -41);
    set_x(63, 27);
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
    set_x(0, 21);
    set_x(1, 6);
    set_x(2, -69);
    set_x(3, 109);
    set_x(4, -45);
    set_x(5, -127);
    set_x(6, 85);
    set_x(7, 34);
    set_x(8, -107);
    set_x(9, 102);
    set_x(10, -119);
    set_x(11, -109);
    set_x(12, -73);
    set_x(13, -94);
    set_x(14, 6);
    set_x(15, -93);
    set_x(16, -46);
    set_x(17, 92);
    set_x(18, 34);
    set_x(19, 17);
    set_x(20, -83);
    set_x(21, -102);
    set_x(22, -110);
    set_x(23, -55);
    set_x(24, 43);
    set_x(25, 110);
    set_x(26, 127);
    set_x(27, 31);
    set_x(28, -100);
    set_x(29, 98);
    set_x(30, -114);
    set_x(31, -84);
    set_x(32, -106);
    set_x(33, -108);
    set_x(34, 121);
    set_x(35, -17);
    set_x(36, 122);
    set_x(37, -104);
    set_x(38, 0);
    set_x(39, 30);
    set_x(40, 44);
    set_x(41, 35);
    set_x(42, 102);
    set_x(43, 91);
    set_x(44, -44);
    set_x(45, 93);
    set_x(46, 42);
    set_x(47, -61);
    set_x(48, 79);
    set_x(49, -80);
    set_x(50, 93);
    set_x(51, 74);
    set_x(52, -12);
    set_x(53, -72);
    set_x(54, -113);
    set_x(55, -107);
    set_x(56, -70);
    set_x(57, 83);
    set_x(58, -117);
    set_x(59, -85);
    set_x(60, 98);
    set_x(61, 59);
    set_x(62, -11);
    set_x(63, -110);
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
    set_x(0, -103);
    set_x(1, 109);
    set_x(2, 5);
    set_x(3, 15);
    set_x(4, 22);
    set_x(5, -56);
    set_x(6, -96);
    set_x(7, -90);
    set_x(8, 114);
    set_x(9, -94);
    set_x(10, -71);
    set_x(11, -74);
    set_x(12, 30);
    set_x(13, 85);
    set_x(14, 17);
    set_x(15, -25);
    set_x(16, 35);
    set_x(17, 21);
    set_x(18, 36);
    set_x(19, 14);
    set_x(20, -69);
    set_x(21, -78);
    set_x(22, -40);
    set_x(23, -12);
    set_x(24, 44);
    set_x(25, 82);
    set_x(26, 108);
    set_x(27, 32);
    set_x(28, -16);
    set_x(29, -103);
    set_x(30, 111);
    set_x(31, -108);
    set_x(32, 100);
    set_x(33, -1);
    set_x(34, -107);
    set_x(35, 16);
    set_x(36, -2);
    set_x(37, -71);
    set_x(38, -42);
    set_x(39, -44);
    set_x(40, -101);
    set_x(41, -118);
    set_x(42, 63);
    set_x(43, -114);
    set_x(44, -115);
    set_x(45, -76);
    set_x(46, -23);
    set_x(47, 28);
    set_x(48, 69);
    set_x(49, 96);
    set_x(50, -38);
    set_x(51, -2);
    set_x(52, 66);
    set_x(53, -54);
    set_x(54, -15);
    set_x(55, -51);
    set_x(56, -108);
    set_x(57, -79);
    set_x(58, -127);
    set_x(59, -95);
    set_x(60, -105);
    set_x(61, 34);
    set_x(62, -97);
    set_x(63, 91);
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
    set_x(0, -26);
    set_x(1, 87);
    set_x(2, 19);
    set_x(3, -42);
    set_x(4, 34);
    set_x(5, -46);
    set_x(6, -122);
    set_x(7, -80);
    set_x(8, 94);
    set_x(9, 20);
    set_x(10, 5);
    set_x(11, -21);
    set_x(12, -123);
    set_x(13, 56);
    set_x(14, -43);
    set_x(15, -41);
    set_x(16, -14);
    set_x(17, -107);
    set_x(18, 93);
    set_x(19, 35);
    set_x(20, -26);
    set_x(21, -105);
    set_x(22, -98);
    set_x(23, -75);
    set_x(24, 2);
    set_x(25, -90);
    set_x(26, 11);
    set_x(27, -125);
    set_x(28, -96);
    set_x(29, -16);
    set_x(30, 34);
    set_x(31, -14);
    set_x(32, -117);
    set_x(33, -44);
    set_x(34, 107);
    set_x(35, -111);
    set_x(36, -78);
    set_x(37, 61);
    set_x(38, 30);
    set_x(39, 68);
    set_x(40, -41);
    set_x(41, 74);
    set_x(42, -107);
    set_x(43, -10);
    set_x(44, -36);
    set_x(45, 59);
    set_x(46, -46);
    set_x(47, 119);
    set_x(48, 58);
    set_x(49, 7);
    set_x(50, 17);
    set_x(51, 123);
    set_x(52, 114);
    set_x(53, 105);
    set_x(54, 19);
    set_x(55, 111);
    set_x(56, -77);
    set_x(57, -25);
    set_x(58, -77);
    set_x(59, 35);
    set_x(60, -18);
    set_x(61, -112);
    set_x(62, -91);
    set_x(63, 104);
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
    set_x(0, 19);
    set_x(1, -22);
    set_x(2, -89);
    set_x(3, -37);
    set_x(4, 44);
    set_x(5, -70);
    set_x(6, -61);
    set_x(7, -65);
    set_x(8, 63);
    set_x(9, 48);
    set_x(10, 8);
    set_x(11, -26);
    set_x(12, -69);
    set_x(13, 4);
    set_x(14, -96);
    set_x(15, -52);
    set_x(16, -64);
    set_x(17, -81);
    set_x(18, -7);
    set_x(19, 61);
    set_x(20, 67);
    set_x(21, 86);
    set_x(22, -64);
    set_x(23, 127);
    set_x(24, -103);
    set_x(25, -103);
    set_x(26, 13);
    set_x(27, 80);
    set_x(28, 74);
    set_x(29, 113);
    set_x(30, -128);
    set_x(31, 66);
    set_x(32, -2);
    set_x(33, -13);
    set_x(34, -49);
    set_x(35, 43);
    set_x(36, 22);
    set_x(37, 80);
    set_x(38, 29);
    set_x(39, 17);
    set_x(40, 19);
    set_x(41, -12);
    set_x(42, -33);
    set_x(43, -63);
    set_x(44, -19);
    set_x(45, 118);
    set_x(46, 41);
    set_x(47, 68);
    set_x(48, -83);
    set_x(49, -65);
    set_x(50, 51);
    set_x(51, -78);
    set_x(52, -14);
    set_x(53, 46);
    set_x(54, -57);
    set_x(55, -84);
    set_x(56, -21);
    set_x(57, -86);
    set_x(58, 59);
    set_x(59, -125);
    set_x(60, 95);
    set_x(61, -15);
    set_x(62, -73);
    set_x(63, -26);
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
    set_x(0, 63);
    set_x(1, -35);
    set_x(2, -104);
    set_x(3, 114);
    set_x(4, 68);
    set_x(5, -70);
    set_x(6, -114);
    set_x(7, -81);
    set_x(8, -39);
    set_x(9, -123);
    set_x(10, -119);
    set_x(11, -110);
    set_x(12, 92);
    set_x(13, 109);
    set_x(14, 99);
    set_x(15, 41);
    set_x(16, 50);
    set_x(17, -83);
    set_x(18, 88);
    set_x(19, 79);
    set_x(20, 108);
    set_x(21, 62);
    set_x(22, -3);
    set_x(23, -124);
    set_x(24, 59);
    set_x(25, -100);
    set_x(26, 86);
    set_x(27, -53);
    set_x(28, -87);
    set_x(29, 79);
    set_x(30, -65);
    set_x(31, -115);
    set_x(32, 79);
    set_x(33, 14);
    set_x(34, -39);
    set_x(35, 80);
    set_x(36, 121);
    set_x(37, -98);
    set_x(38, -65);
    set_x(39, -21);
    set_x(40, -115);
    set_x(41, 117);
    set_x(42, 59);
    set_x(43, 60);
    set_x(44, -119);
    set_x(45, 39);
    set_x(46, 32);
    set_x(47, -51);
    set_x(48, -36);
    set_x(49, -92);
    set_x(50, 62);
    set_x(51, 49);
    set_x(52, -73);
    set_x(53, 127);
    set_x(54, 73);
    set_x(55, 23);
    set_x(56, 83);
    set_x(57, 117);
    set_x(58, 71);
    set_x(59, -10);
    set_x(60, 19);
    set_x(61, -60);
    set_x(62, 59);
    set_x(63, -64);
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
    set_x(0, -73);
    set_x(1, -106);
    set_x(2, 36);
    set_x(3, 123);
    set_x(4, -68);
    set_x(5, -13);
    set_x(6, 98);
    set_x(7, -3);
    set_x(8, -87);
    set_x(9, -112);
    set_x(10, -106);
    set_x(11, -79);
    set_x(12, 36);
    set_x(13, -116);
    set_x(14, -105);
    set_x(15, -22);
    set_x(16, 35);
    set_x(17, 57);
    set_x(18, 51);
    set_x(19, 87);
    set_x(20, 98);
    set_x(21, -85);
    set_x(22, -91);
    set_x(23, -106);
    set_x(24, -62);
    set_x(25, 79);
    set_x(26, 110);
    set_x(27, 84);
    set_x(28, -55);
    set_x(29, 118);
    set_x(30, -54);
    set_x(31, 62);
    set_x(32, -32);
    set_x(33, -56);
    set_x(34, 11);
    set_x(35, -4);
    set_x(36, 123);
    set_x(37, -120);
    set_x(38, 64);
    set_x(39, 19);
    set_x(40, -63);
    set_x(41, 112);
    set_x(42, -31);
    set_x(43, -114);
    set_x(44, -31);
    set_x(45, 17);
    set_x(46, 91);
    set_x(47, -33);
    set_x(48, -38);
    set_x(49, -125);
    set_x(50, 16);
    set_x(51, 84);
    set_x(52, 66);
    set_x(53, 28);
    set_x(54, 103);
    set_x(55, 100);
    set_x(56, -77);
    set_x(57, 121);
    set_x(58, 95);
    set_x(59, 14);
    set_x(60, 98);
    set_x(61, -57);
    set_x(62, 5);
    set_x(63, 69);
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
    set_x(0, -103);
    set_x(1, -77);
    set_x(2, 105);
    set_x(3, 79);
    set_x(4, -120);
    set_x(5, -107);
    set_x(6, -44);
    set_x(7, -70);
    set_x(8, -50);
    set_x(9, -45);
    set_x(10, -122);
    set_x(11, -121);
    set_x(12, 15);
    set_x(13, -65);
    set_x(14, -78);
    set_x(15, 35);
    set_x(16, 58);
    set_x(17, -80);
    set_x(18, -14);
    set_x(19, 24);
    set_x(20, -53);
    set_x(21, 31);
    set_x(22, -96);
    set_x(23, -44);
    set_x(24, -93);
    set_x(25, 86);
    set_x(26, -46);
    set_x(27, 97);
    set_x(28, -62);
    set_x(29, 51);
    set_x(30, 92);
    set_x(31, 87);
    set_x(32, -100);
    set_x(33, 98);
    set_x(34, -127);
    set_x(35, -87);
    set_x(36, 17);
    set_x(37, 3);
    set_x(38, 33);
    set_x(39, -126);
    set_x(40, -119);
    set_x(41, 64);
    set_x(42, -75);
    set_x(43, -65);
    set_x(44, -28);
    set_x(45, -126);
    set_x(46, -48);
    set_x(47, 45);
    set_x(48, -109);
    set_x(49, 29);
    set_x(50, -27);
    set_x(51, 17);
    set_x(52, -99);
    set_x(53, 70);
    set_x(54, 34);
    set_x(55, 100);
    set_x(56, -26);
    set_x(57, 37);
    set_x(58, 118);
    set_x(59, 110);
    set_x(60, 55);
    set_x(61, -70);
    set_x(62, -36);
    set_x(63, 116);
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
    set_x(0, 25);
    set_x(1, -46);
    set_x(2, -108);
    set_x(3, 43);
    set_x(4, -81);
    set_x(5, -106);
    set_x(6, -121);
    set_x(7, -48);
    set_x(8, -63);
    set_x(9, -23);
    set_x(10, 63);
    set_x(11, 3);
    set_x(12, 88);
    set_x(13, -93);
    set_x(14, -96);
    set_x(15, -32);
    set_x(16, -62);
    set_x(17, -100);
    set_x(18, -109);
    set_x(19, -115);
    set_x(20, -119);
    set_x(21, 24);
    set_x(22, -16);
    set_x(23, 109);
    set_x(24, 32);
    set_x(25, -48);
    set_x(26, -99);
    set_x(27, 121);
    set_x(28, 80);
    set_x(29, 124);
    set_x(30, -34);
    set_x(31, 126);
    set_x(32, 26);
    set_x(33, -110);
    set_x(34, -82);
    set_x(35, 84);
    set_x(36, -55);
    set_x(37, -86);
    set_x(38, 57);
    set_x(39, -58);
    set_x(40, -23);
    set_x(41, 49);
    set_x(42, 41);
    set_x(43, 94);
    set_x(44, -57);
    set_x(45, -33);
    set_x(46, 102);
    set_x(47, -97);
    set_x(48, 122);
    set_x(49, -107);
    set_x(50, -113);
    set_x(51, 20);
    set_x(52, 119);
    set_x(53, 5);
    set_x(54, 68);
    set_x(55, -33);
    set_x(56, -18);
    set_x(57, 14);
    set_x(58, -56);
    set_x(59, -114);
    set_x(60, 38);
    set_x(61, 28);
    set_x(62, -121);
    set_x(63, 118);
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
    set_x(0, -90);
    set_x(1, -115);
    set_x(2, 64);
    set_x(3, 35);
    set_x(4, -82);
    set_x(5, -9);
    set_x(6, 22);
    set_x(7, 16);
    set_x(8, -48);
    set_x(9, 107);
    set_x(10, -28);
    set_x(11, 126);
    set_x(12, -124);
    set_x(13, 80);
    set_x(14, 51);
    set_x(15, -60);
    set_x(16, -59);
    set_x(17, 7);
    set_x(18, 3);
    set_x(19, -29);
    set_x(20, -112);
    set_x(21, 87);
    set_x(22, -110);
    set_x(23, 92);
    set_x(24, 97);
    set_x(25, -107);
    set_x(26, 94);
    set_x(27, -84);
    set_x(28, 11);
    set_x(29, -91);
    set_x(30, -84);
    set_x(31, 100);
    set_x(32, 8);
    set_x(33, -33);
    set_x(34, -68);
    set_x(35, -63);
    set_x(36, 16);
    set_x(37, 45);
    set_x(38, -46);
    set_x(39, -94);
    set_x(40, -114);
    set_x(41, -15);
    set_x(42, 116);
    set_x(43, 20);
    set_x(44, 101);
    set_x(45, -16);
    set_x(46, 107);
    set_x(47, 127);
    set_x(48, 29);
    set_x(49, 62);
    set_x(50, -49);
    set_x(51, -72);
    set_x(52, -1);
    set_x(53, 126);
    set_x(54, -111);
    set_x(55, 1);
    set_x(56, 10);
    set_x(57, -26);
    set_x(58, 36);
    set_x(59, -26);
    set_x(60, -42);
    set_x(61, 105);
    set_x(62, 55);
    set_x(63, -77);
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
    set_x(0, 16);
    set_x(1, -19);
    set_x(2, -35);
    set_x(3, 29);
    set_x(4, -3);
    set_x(5, 1);
    set_x(6, 70);
    set_x(7, 85);
    set_x(8, 99);
    set_x(9, -118);
    set_x(10, -53);
    set_x(11, 26);
    set_x(12, -37);
    set_x(13, 21);
    set_x(14, 75);
    set_x(15, 32);
    set_x(16, 98);
    set_x(17, 117);
    set_x(18, 118);
    set_x(19, 97);
    set_x(20, 47);
    set_x(21, -14);
    set_x(22, 51);
    set_x(23, 76);
    set_x(24, -23);
    set_x(25, -21);
    set_x(26, 76);
    set_x(27, -70);
    set_x(28, -71);
    set_x(29, 34);
    set_x(30, -12);
    set_x(31, 42);
    set_x(32, 85);
    set_x(33, -104);
    set_x(34, -11);
    set_x(35, 72);
    set_x(36, -18);
    set_x(37, 64);
    set_x(38, 25);
    set_x(39, -124);
    set_x(40, -81);
    set_x(41, 37);
    set_x(42, 16);
    set_x(43, 126);
    set_x(44, -99);
    set_x(45, -67);
    set_x(46, -71);
    set_x(47, 114);
    set_x(48, -67);
    set_x(49, -115);
    set_x(50, 25);
    set_x(51, -117);
    set_x(52, 78);
    set_x(53, 83);
    set_x(54, 48);
    set_x(55, 30);
    set_x(56, -19);
    set_x(57, 63);
    set_x(58, 45);
    set_x(59, 4);
    set_x(60, 83);
    set_x(61, -113);
    set_x(62, 101);
    set_x(63, -57);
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
    set_x(0, 59);
    set_x(1, -12);
    set_x(2, 32);
    set_x(3, -50);
    set_x(4, 120);
    set_x(5, -33);
    set_x(6, -9);
    set_x(7, -49);
    set_x(8, -69);
    set_x(9, -66);
    set_x(10, -18);
    set_x(11, -93);
    set_x(12, -74);
    set_x(13, -113);
    set_x(14, 106);
    set_x(15, -84);
    set_x(16, -39);
    set_x(17, 90);
    set_x(18, 121);
    set_x(19, 91);
    set_x(20, -43);
    set_x(21, -125);
    set_x(22, 37);
    set_x(23, -67);
    set_x(24, -128);
    set_x(25, -6);
    set_x(26, 122);
    set_x(27, -128);
    set_x(28, 112);
    set_x(29, -85);
    set_x(30, -30);
    set_x(31, 106);
    set_x(32, -73);
    set_x(33, 16);
    set_x(34, -125);
    set_x(35, -122);
    set_x(36, -66);
    set_x(37, -110);
    set_x(38, -8);
    set_x(39, -84);
    set_x(40, -70);
    set_x(41, 7);
    set_x(42, -59);
    set_x(43, -45);
    set_x(44, 9);
    set_x(45, -101);
    set_x(46, -55);
    set_x(47, 29);
    set_x(48, 42);
    set_x(49, 71);
    set_x(50, 20);
    set_x(51, -57);
    set_x(52, 107);
    set_x(53, -122);
    set_x(54, -43);
    set_x(55, -72);
    set_x(56, 40);
    set_x(57, 5);
    set_x(58, 26);
    set_x(59, 46);
    set_x(60, 24);
    set_x(61, 31);
    set_x(62, 77);
    set_x(63, -78);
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
    set_x(0, 11);
    set_x(1, -41);
    set_x(2, 101);
    set_x(3, 95);
    set_x(4, -24);
    set_x(5, 58);
    set_x(6, -45);
    set_x(7, -8);
    set_x(8, 84);
    set_x(9, 46);
    set_x(10, -14);
    set_x(11, 78);
    set_x(12, -81);
    set_x(13, -8);
    set_x(14, -95);
    set_x(15, -32);
    set_x(16, 116);
    set_x(17, 88);
    set_x(18, -123);
    set_x(19, -11);
    set_x(20, 82);
    set_x(21, -52);
    set_x(22, -126);
    set_x(23, 72);
    set_x(24, 87);
    set_x(25, 105);
    set_x(26, -58);
    set_x(27, 34);
    set_x(28, -45);
    set_x(29, 1);
    set_x(30, -61);
    set_x(31, 2);
    set_x(32, -19);
    set_x(33, -76);
    set_x(34, -59);
    set_x(35, 61);
    set_x(36, -75);
    set_x(37, -112);
    set_x(38, 47);
    set_x(39, 17);
    set_x(40, 6);
    set_x(41, -114);
    set_x(42, -55);
    set_x(43, -21);
    set_x(44, 56);
    set_x(45, -56);
    set_x(46, 5);
    set_x(47, -84);
    set_x(48, -33);
    set_x(49, -102);
    set_x(50, 6);
    set_x(51, -7);
    set_x(52, 58);
    set_x(53, -71);
    set_x(54, -11);
    set_x(55, -36);
    set_x(56, 94);
    set_x(57, -45);
    set_x(58, -123);
    set_x(59, 93);
    set_x(60, 28);
    set_x(61, -117);
    set_x(62, -58);
    set_x(63, -114);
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
    set_x(0, 127);
    set_x(1, 39);
    set_x(2, 117);
    set_x(3, -3);
    set_x(4, 68);
    set_x(5, 65);
    set_x(6, -33);
    set_x(7, 1);
    set_x(8, -59);
    set_x(9, -67);
    set_x(10, -26);
    set_x(11, -49);
    set_x(12, -121);
    set_x(13, -30);
    set_x(14, -80);
    set_x(15, 79);
    set_x(16, -12);
    set_x(17, -116);
    set_x(18, 44);
    set_x(19, -6);
    set_x(20, 1);
    set_x(21, -45);
    set_x(22, 7);
    set_x(23, -78);
    set_x(24, 99);
    set_x(25, -58);
    set_x(26, 121);
    set_x(27, 97);
    set_x(28, -70);
    set_x(29, -74);
    set_x(30, -114);
    set_x(31, 91);
    set_x(32, -121);
    set_x(33, 79);
    set_x(34, 56);
    set_x(35, 126);
    set_x(36, -96);
    set_x(37, 32);
    set_x(38, 108);
    set_x(39, 86);
    set_x(40, 108);
    set_x(41, -111);
    set_x(42, -66);
    set_x(43, 15);
    set_x(44, -91);
    set_x(45, 123);
    set_x(46, 68);
    set_x(47, -16);
    set_x(48, -9);
    set_x(49, 123);
    set_x(50, -64);
    set_x(51, 85);
    set_x(52, -91);
    set_x(53, -21);
    set_x(54, 107);
    set_x(55, 27);
    set_x(56, 24);
    set_x(57, 72);
    set_x(58, -115);
    set_x(59, 57);
    set_x(60, -114);
    set_x(61, -7);
    set_x(62, 111);
    set_x(63, 7);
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
    set_x(1, 83);
    set_x(2, 75);
    set_x(3, -63);
    set_x(4, -9);
    set_x(5, -100);
    set_x(6, 33);
    set_x(7, -104);
    set_x(8, 82);
    set_x(9, 33);
    set_x(10, -112);
    set_x(11, 12);
    set_x(12, 101);
    set_x(13, 22);
    set_x(14, 80);
    set_x(15, 126);
    set_x(16, 87);
    set_x(17, -94);
    set_x(18, 52);
    set_x(19, 62);
    set_x(20, -114);
    set_x(21, 107);
    set_x(22, 121);
    set_x(23, 109);
    set_x(24, -13);
    set_x(25, -127);
    set_x(26, -80);
    set_x(27, -68);
    set_x(28, 4);
    set_x(29, 39);
    set_x(30, 83);
    set_x(31, 53);
    set_x(32, 105);
    set_x(33, 60);
    set_x(34, 92);
    set_x(35, 80);
    set_x(36, -70);
    set_x(37, 107);
    set_x(38, -108);
    set_x(39, -86);
    set_x(40, 6);
    set_x(41, -78);
    set_x(42, 23);
    set_x(43, -80);
    set_x(44, 18);
    set_x(45, 52);
    set_x(46, 10);
    set_x(47, -78);
    set_x(48, -87);
    set_x(49, -89);
    set_x(50, 121);
    set_x(51, -3);
    set_x(52, -13);
    set_x(53, 125);
    set_x(54, 31);
    set_x(55, -24);
    set_x(56, 37);
    set_x(57, -82);
    set_x(58, -6);
    set_x(59, 122);
    set_x(60, -20);
    set_x(61, 104);
    set_x(62, -128);
    set_x(63, -60);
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
    set_x(0, 118);
    set_x(1, 39);
    set_x(2, 41);
    set_x(3, 88);
    set_x(4, -81);
    set_x(5, 33);
    set_x(6, -4);
    set_x(7, 64);
    set_x(8, -117);
    set_x(9, 99);
    set_x(10, 29);
    set_x(11, 38);
    set_x(12, -20);
    set_x(13, 117);
    set_x(14, 65);
    set_x(15, 47);
    set_x(16, -111);
    set_x(17, -45);
    set_x(18, -123);
    set_x(19, -109);
    set_x(20, -33);
    set_x(21, 1);
    set_x(22, 64);
    set_x(23, -110);
    set_x(24, -84);
    set_x(25, 119);
    set_x(26, 36);
    set_x(27, 121);
    set_x(28, -88);
    set_x(29, 83);
    set_x(30, -9);
    set_x(31, 119);
    set_x(32, 50);
    set_x(33, -42);
    set_x(34, -97);
    set_x(35, 119);
    set_x(36, -50);
    set_x(37, -90);
    set_x(38, 25);
    set_x(39, 74);
    set_x(40, -93);
    set_x(41, 108);
    set_x(42, 33);
    set_x(43, -47);
    set_x(44, -91);
    set_x(45, 81);
    set_x(46, -10);
    set_x(47, -51);
    set_x(48, -51);
    set_x(49, 62);
    set_x(50, -17);
    set_x(51, -116);
    set_x(52, -66);
    set_x(53, -67);
    set_x(54, -62);
    set_x(55, 110);
    set_x(56, 105);
    set_x(57, -88);
    set_x(58, 49);
    set_x(59, 13);
    set_x(60, 30);
    set_x(61, -87);
    set_x(62, -23);
    set_x(63, -43);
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
    set_x(0, 115);
    set_x(1, 33);
    set_x(2, 125);
    set_x(3, 122);
    set_x(4, -81);
    set_x(5, -75);
    set_x(6, 49);
    set_x(7, 74);
    set_x(8, 29);
    set_x(9, -43);
    set_x(10, 62);
    set_x(11, -116);
    set_x(12, 109);
    set_x(13, -125);
    set_x(14, -72);
    set_x(15, -33);
    set_x(16, 29);
    set_x(17, 107);
    set_x(18, 87);
    set_x(19, -124);
    set_x(20, -50);
    set_x(21, 43);
    set_x(22, 103);
    set_x(23, -21);
    set_x(24, -61);
    set_x(25, 92);
    set_x(26, 34);
    set_x(27, -11);
    set_x(28, 35);
    set_x(29, 117);
    set_x(30, -83);
    set_x(31, -111);
    set_x(32, -99);
    set_x(33, 85);
    set_x(34, 11);
    set_x(35, -72);
    set_x(36, 2);
    set_x(37, -109);
    set_x(38, 88);
    set_x(39, -82);
    set_x(40, 22);
    set_x(41, 42);
    set_x(42, 50);
    set_x(43, -39);
    set_x(44, -87);
    set_x(45, 7);
    set_x(46, 42);
    set_x(47, -98);
    set_x(48, 50);
    set_x(49, -93);
    set_x(50, -92);
    set_x(51, 17);
    set_x(52, -90);
    set_x(53, 41);
    set_x(54, 105);
    set_x(55, -60);
    set_x(56, 69);
    set_x(57, -100);
    set_x(58, 28);
    set_x(59, 96);
    set_x(60, -40);
    set_x(61, 48);
    set_x(62, 56);
    set_x(63, 118);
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
