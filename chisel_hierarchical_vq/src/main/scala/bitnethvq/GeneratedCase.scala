      package bitnethvq

      object GeneratedCase {
        val artifactId: String = "layer0_q_proj_d8_kg16_kl4_q2_l16_h0p125_lm_loss_gradient_fisher_diag_s20270475"
        val artifactRouteHash: String = "fb0e4989b464a1e6"
        val weightRegionHash: String = "6d549163a7118ac8"
        val rows: Int = 16
        val groups: Int = 8
        val vectorDim: Int = 8
        val xWidth: Int = 8
        val partialWidth: Int = 12
        val accWidth: Int = 15
        val groupWidth: Int = 3
        val directModuleName: String = "ChiselHvqDirect_l0_q_proj_d8_r16_g8_h16_e0_125_mfb0e4989_6d549163"
        val hybridModuleName: String = "ChiselHvqHybrid_l0_q_proj_d8_r16_g8_h16_e0_125_mfb0e4989_6d549163"

        val routeFallback: Int = 0
        val routeGlobal: Int = 1
        val routeLocal: Int = 2

        val originalBlocks: Seq[Seq[Seq[Int]]] = Seq(
  Seq(
    Seq(-1, 0, 1, 1, -1, -1, -1, 0),
    Seq(0, -1, 0, -1, -1, -1, -1, 1),
    Seq(0, -1, 0, 1, 0, 0, 0, 1),
    Seq(0, 0, -1, -1, 0, 0, 0, -1),
    Seq(1, 1, 1, -1, -1, -1, 1, 0),
    Seq(0, 0, -1, 0, 0, 1, 1, 0),
    Seq(0, 1, 1, 1, 0, 0, 0, 0),
    Seq(1, -1, -1, 0, -1, 0, -1, 1)
  ),
  Seq(
    Seq(0, 0, -1, 1, 1, 0, 1, 1),
    Seq(-1, -1, -1, -1, 1, 0, 0, -1),
    Seq(-1, 1, 0, -1, 1, 1, 0, -1),
    Seq(-1, 1, -1, 0, -1, -1, 0, 1),
    Seq(1, -1, 0, 0, 0, 0, 1, 0),
    Seq(0, 0, 0, 1, 1, 1, 1, -1),
    Seq(1, 0, -1, -1, -1, -1, 0, 1),
    Seq(-1, 1, 1, -1, 1, 1, -1, 0)
  ),
  Seq(
    Seq(-1, -1, 1, -1, 1, 1, 0, 1),
    Seq(1, -1, -1, -1, 1, 0, -1, 1),
    Seq(1, 0, -1, 1, 0, -1, 0, -1),
    Seq(-1, -1, 0, -1, 0, 0, 0, 1),
    Seq(1, 1, -1, 1, -1, -1, 0, -1),
    Seq(1, 1, -1, -1, -1, 1, 0, 1),
    Seq(-1, 1, -1, 0, 0, -1, 0, 1),
    Seq(1, -1, 1, 1, 0, 0, -1, 0)
  ),
  Seq(
    Seq(1, -1, 1, 0, 1, 0, 0, -1),
    Seq(0, -1, 0, 0, -1, 1, 0, -1),
    Seq(-1, 0, -1, -1, 1, -1, 0, -1),
    Seq(-1, -1, -1, 1, 0, 0, 1, -1),
    Seq(-1, -1, -1, 0, 1, 1, 1, -1),
    Seq(0, 1, 0, -1, 0, 1, 1, -1),
    Seq(0, 0, 1, 0, -1, -1, 1, 0),
    Seq(1, -1, -1, -1, 1, -1, 1, -1)
  ),
  Seq(
    Seq(-1, -1, -1, 1, -1, 0, -1, 1),
    Seq(1, 1, 0, 0, -1, 0, -1, 1),
    Seq(1, -1, 1, 1, 0, 1, 1, 1),
    Seq(1, -1, 1, 1, -1, -1, 0, -1),
    Seq(1, -1, 1, 1, -1, 1, 0, 1),
    Seq(1, -1, -1, -1, 1, -1, 0, 1),
    Seq(-1, 1, 1, 0, -1, 1, 1, -1),
    Seq(1, -1, 0, 0, -1, 0, -1, 0)
  ),
  Seq(
    Seq(-1, 1, -1, 1, 1, 0, 1, 1),
    Seq(1, -1, 1, 1, -1, 1, 1, -1),
    Seq(1, 1, -1, 0, 0, 1, 1, -1),
    Seq(1, 1, 1, -1, 1, 0, 1, 0),
    Seq(-1, -1, -1, 1, 1, -1, 1, 1),
    Seq(-1, 1, 0, 1, -1, -1, 1, 1),
    Seq(-1, 1, 1, 0, 0, 1, 1, 0),
    Seq(-1, -1, 0, -1, 1, 0, 1, -1)
  ),
  Seq(
    Seq(1, -1, 1, 0, 1, 1, 1, -1),
    Seq(1, 1, -1, -1, 0, -1, 0, 1),
    Seq(-1, 1, -1, 1, 1, -1, -1, 1),
    Seq(1, 0, -1, 1, -1, 1, 0, 1),
    Seq(-1, -1, -1, -1, 1, 0, 1, -1),
    Seq(1, 1, 0, 0, 1, 1, 1, 1),
    Seq(1, 0, -1, -1, -1, -1, -1, 1),
    Seq(0, 1, 0, 0, 0, 1, 0, 1)
  ),
  Seq(
    Seq(-1, 1, 1, 0, -1, -1, -1, 0),
    Seq(-1, 1, 1, 1, 0, -1, 0, 0),
    Seq(1, 0, 1, 0, 1, -1, -1, 1),
    Seq(-1, 0, 0, 1, -1, -1, -1, -1),
    Seq(-1, 0, 1, 1, -1, 0, 1, 1),
    Seq(1, 1, -1, -1, 0, 0, 0, -1),
    Seq(1, 0, 0, 1, 1, 1, -1, 1),
    Seq(0, -1, 1, -1, -1, -1, 1, -1)
  ),
  Seq(
    Seq(0, 1, 1, 0, 0, 0, 0, 0),
    Seq(0, 0, 0, 0, 0, 0, 0, 0),
    Seq(-1, 0, 0, 0, 0, -1, 0, -1),
    Seq(0, 0, 0, -1, 0, 0, 0, 0),
    Seq(0, 0, 0, 0, 0, 0, 0, 0),
    Seq(0, 0, 1, 0, 0, 0, 0, 0),
    Seq(0, 0, 0, 0, -1, 0, 0, 0),
    Seq(0, 0, 0, 0, 0, 0, 0, 0)
  ),
  Seq(
    Seq(1, 1, 1, -1, -1, -1, -1, 1),
    Seq(1, 1, 1, -1, -1, 1, 1, -1),
    Seq(1, 1, -1, -1, 1, -1, 1, 1),
    Seq(-1, 0, 1, -1, 1, -1, -1, -1),
    Seq(-1, -1, 1, -1, -1, -1, 0, 0),
    Seq(-1, 1, 1, 1, 0, -1, 1, -1),
    Seq(1, -1, 0, -1, 1, -1, -1, 0),
    Seq(-1, -1, 1, 0, -1, 1, -1, 1)
  ),
  Seq(
    Seq(0, 0, 0, 0, 0, 0, 0, 0),
    Seq(0, 0, 0, 0, 0, 0, 0, 0),
    Seq(0, 0, 0, 0, 0, 0, 0, 0),
    Seq(0, 0, 0, 0, 0, 0, 0, 0),
    Seq(0, 0, 0, 0, 0, 0, 0, 0),
    Seq(0, 0, 0, 0, 0, 0, 0, 0),
    Seq(0, 0, 0, 0, 0, 0, 0, 0),
    Seq(0, 0, 0, 0, 0, 0, 0, 0)
  ),
  Seq(
    Seq(-1, 0, 1, -1, 0, 1, 1, -1),
    Seq(-1, 1, 0, 1, 1, -1, 0, 0),
    Seq(1, -1, 0, 0, 1, -1, -1, 0),
    Seq(-1, 1, -1, -1, -1, 0, -1, -1),
    Seq(1, -1, 1, 0, 0, -1, -1, 0),
    Seq(1, -1, 0, -1, 1, -1, 1, 1),
    Seq(-1, -1, -1, 1, 1, 0, 1, 1),
    Seq(-1, -1, 1, 1, 1, -1, 1, 0)
  ),
  Seq(
    Seq(1, 1, 1, 1, 0, -1, -1, 1),
    Seq(1, 1, 1, -1, -1, 1, 1, -1),
    Seq(0, 1, -1, -1, 1, -1, 0, -1),
    Seq(-1, 0, -1, -1, 1, 1, -1, -1),
    Seq(-1, -1, 1, -1, -1, 1, 1, -1),
    Seq(-1, -1, -1, 1, -1, -1, 1, -1),
    Seq(1, 0, 0, -1, -1, 0, -1, -1),
    Seq(-1, -1, 1, 1, 1, 0, 0, 1)
  ),
  Seq(
    Seq(0, 0, 0, 0, 0, 0, 0, 0),
    Seq(0, 0, 0, 0, 0, 0, 0, 0),
    Seq(0, 0, 0, 0, 0, 0, 0, 0),
    Seq(0, 0, 0, -1, 0, 0, 0, 0),
    Seq(0, 0, 0, 0, 0, 0, 0, 0),
    Seq(0, 0, 0, 0, 0, 0, 0, 0),
    Seq(0, 0, 0, 0, 0, 0, 0, 0),
    Seq(0, 0, 0, 0, 0, 0, 0, 0)
  ),
  Seq(
    Seq(0, 0, 0, 0, -1, 0, -1, 0),
    Seq(0, 0, 0, 0, 0, 0, 0, 0),
    Seq(0, 0, 1, 0, 0, 0, 1, 0),
    Seq(-1, 0, 0, 0, 0, 0, 0, 0),
    Seq(0, -1, 1, 0, 0, 0, 0, 0),
    Seq(0, -1, 0, 0, 0, 0, 0, 0),
    Seq(-1, 0, 0, 0, 1, 0, 0, 0),
    Seq(-1, 0, -1, 1, 0, 0, 0, -1)
  ),
  Seq(
    Seq(-1, 1, 1, 0, -1, -1, 0, 1),
    Seq(0, 1, 0, -1, 0, 0, 1, -1),
    Seq(0, 0, 1, 0, 0, -1, 0, -1),
    Seq(-1, 0, 0, 1, -1, 1, 0, -1),
    Seq(1, -1, 1, 0, 1, 1, -1, 1),
    Seq(1, 0, 0, -1, 1, 0, 0, 1),
    Seq(-1, -1, 1, 1, 0, -1, 0, 0),
    Seq(-1, 1, -1, 1, 0, 0, 1, -1)
  )
)
        val globalHead: Seq[Seq[Int]] = Seq(
  Seq(-1, 0, 1, 1, -1, 1, 1, 1),
  Seq(1, 1, -1, 1, -1, -1, 0, 0),
  Seq(1, 0, 1, -1, -1, 0, -1, -1),
  Seq(1, -1, 0, 0, 0, 0, 1, 1)
)
        val localHeads: Seq[Seq[Seq[Int]]] = Seq(
  Seq(
    Seq(0, 0, 1, 0, 0, 0, 0, 0),
    Seq(0, -1, 0, 0, 0, 0, 0, 1)
  ),
  Seq(

  )
)
        val groupClusters: Seq[Int] = Seq(0, 0, 0, 1, 0, 0, 1, 0)
        val routeKind: Seq[Seq[Int]] = Seq(
  Seq(0, 0, 2, 0, 0, 0, 0, 0),
  Seq(0, 0, 0, 0, 1, 0, 0, 0),
  Seq(0, 0, 0, 0, 1, 0, 0, 0),
  Seq(0, 0, 0, 0, 0, 0, 0, 0),
  Seq(0, 0, 0, 0, 0, 0, 0, 0),
  Seq(0, 0, 0, 0, 0, 0, 0, 0),
  Seq(0, 0, 0, 0, 0, 0, 0, 0),
  Seq(0, 0, 0, 0, 1, 0, 0, 0),
  Seq(2, 2, 0, 0, 2, 2, 0, 2),
  Seq(0, 0, 0, 0, 0, 0, 0, 0),
  Seq(2, 2, 2, 0, 2, 2, 0, 2),
  Seq(0, 0, 0, 0, 0, 0, 0, 0),
  Seq(0, 0, 0, 0, 0, 0, 1, 0),
  Seq(2, 2, 2, 0, 2, 2, 0, 2),
  Seq(0, 2, 2, 0, 2, 2, 0, 0),
  Seq(0, 0, 0, 0, 0, 0, 0, 0)
)
        val routeIndex: Seq[Seq[Int]] = Seq(
  Seq(0, 0, 1, 0, 0, 0, 0, 0),
  Seq(0, 0, 0, 0, 3, 0, 0, 0),
  Seq(0, 0, 0, 0, 1, 0, 0, 0),
  Seq(0, 0, 0, 0, 0, 0, 0, 0),
  Seq(0, 0, 0, 0, 0, 0, 0, 0),
  Seq(0, 0, 0, 0, 0, 0, 0, 0),
  Seq(0, 0, 0, 0, 0, 0, 0, 0),
  Seq(0, 0, 0, 0, 0, 0, 0, 0),
  Seq(0, 0, 0, 0, 0, 0, 0, 0),
  Seq(0, 0, 0, 0, 0, 0, 0, 0),
  Seq(0, 0, 0, 0, 0, 0, 0, 0),
  Seq(0, 0, 0, 0, 0, 0, 0, 0),
  Seq(0, 0, 0, 0, 0, 0, 2, 0),
  Seq(0, 0, 0, 0, 0, 0, 0, 0),
  Seq(0, 0, 0, 0, 0, 1, 0, 0),
  Seq(0, 0, 0, 0, 0, 0, 0, 0)
)

        val inputs: Seq[Seq[Int]] = Seq(
  Seq(0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
  Seq(127, 127, 127, 127, 127, 127, 127, 127, 127, 127, 127, 127, 127, 127, 127, 127, 127, 127, 127, 127, 127, 127, 127, 127, 127, 127, 127, 127, 127, 127, 127, 127, 127, 127, 127, 127, 127, 127, 127, 127, 127, 127, 127, 127, 127, 127, 127, 127, 127, 127, 127, 127, 127, 127, 127, 127, 127, 127, 127, 127, 127, 127, 127, 127),
  Seq(-128, -128, -128, -128, -128, -128, -128, -128, -128, -128, -128, -128, -128, -128, -128, -128, -128, -128, -128, -128, -128, -128, -128, -128, -128, -128, -128, -128, -128, -128, -128, -128, -128, -128, -128, -128, -128, -128, -128, -128, -128, -128, -128, -128, -128, -128, -128, -128, -128, -128, -128, -128, -128, -128, -128, -128, -128, -128, -128, -128, -128, -128, -128, -128),
  Seq(127, -128, 127, -128, 127, -128, 127, -128, 127, -128, 127, -128, 127, -128, 127, -128, 127, -128, 127, -128, 127, -128, 127, -128, 127, -128, 127, -128, 127, -128, 127, -128, 127, -128, 127, -128, 127, -128, 127, -128, 127, -128, 127, -128, 127, -128, 127, -128, 127, -128, 127, -128, 127, -128, 127, -128, 127, -128, 127, -128, 127, -128, 127, -128),
  Seq(127, 0, 0, 0, 127, 0, 0, 0, 127, 0, 0, 0, 127, 0, 0, 0, 127, 0, 0, 0, 127, 0, 0, 0, 127, 0, 0, 0, 127, 0, 0, 0, 127, 0, 0, 0, 127, 0, 0, 0, 127, 0, 0, 0, 127, 0, 0, 0, 127, 0, 0, 0, 127, 0, 0, 0, 127, 0, 0, 0, 127, 0, 0, 0),
  Seq(-105, -16, -112, -85, -93, -17, 6, -128, 82, -90, 44, 14, -20, -3, 85, -62, -48, 61, 85, -22, 49, -6, 102, 33, 93, 85, -90, -34, 108, -96, -112, 30, -23, -116, 39, 20, -78, -78, -46, -119, -115, 124, 103, 123, 32, -73, 0, -5, 79, -81, 102, 83, 124, 57, -119, -17, 69, 38, -17, 40, -112, 95, -85, -111),
  Seq(-6, -83, 70, -22, -108, -27, 78, -106, 101, 1, -44, 70, -30, -90, -61, 69, -88, 7, -25, 74, 32, 20, 5, 42, -9, 45, -57, -50, 32, -2, 72, 103, -111, -59, -77, -60, 112, -84, -25, 78, -74, -70, 39, 15, 69, 32, 50, 105, -60, 11, -76, -97, -88, -27, -98, 116, 1, 91, -2, -50, 52, -15, -44, 76),
  Seq(-75, 1, 121, -89, 71, 92, -98, 44, 33, 73, -72, 108, -111, -42, 50, -120, -60, -53, -65, -31, -32, -98, 14, 32, -87, 42, 87, -37, -8, -55, 66, -93, -107, -58, 94, 38, 21, 51, -7, 64, 115, -111, 29, -63, 101, -77, 110, -40, -12, -109, -105, -125, 79, 108, -100, 19, -31, -22, 90, 85, 114, -70, -124, 36),
  Seq(74, -44, 86, -118, -97, 17, 63, 122, -127, -59, 58, 4, -24, -25, -113, 49, -19, -9, 18, 123, -29, -128, -10, 81, -90, 124, -24, 77, -93, 124, -26, -24, -76, -121, 41, 49, -31, -97, 12, 31, -108, -95, 58, 72, 39, -32, 47, -46, 21, 118, -30, 97, -115, -111, 59, 114, 70, 30, -105, 112, -128, 69, 105, 105),
  Seq(-72, 33, -40, 36, -6, 104, 61, -92, 65, -117, -37, 39, 53, 59, -24, 86, 98, 3, -123, -126, -126, 24, 48, -67, 30, -36, 75, 43, -75, 23, 92, -77, -85, 99, 97, 94, 54, -55, -14, -127, 40, 68, 40, -49, 122, 117, 109, -122, 40, -8, -43, 123, 93, -12, -26, 87, 49, 65, 63, -81, 53, 53, -35, 0),
  Seq(118, 64, -62, -95, 17, -108, -7, -82, 10, 116, 125, -119, 88, -2, 40, -29, 90, 114, -23, 121, -76, 60, -87, 5, 75, -38, 99, 36, 93, 114, -67, -96, -89, -125, -126, 6, -118, 114, 79, 105, 64, 101, -77, -73, 85, -94, 72, -104, -117, 120, -68, 4, 1, -13, 120, 6, -81, -75, 107, 120, 100, 72, 92, -27),
  Seq(96, 17, -123, 97, 69, 9, 109, -105, -119, -118, 86, -23, -8, 30, -80, -40, 91, -60, 31, -10, -64, 58, 52, 33, 115, -92, -100, -101, -31, 56, -60, 22, -59, 90, -108, -61, -98, -46, -67, 102, 117, -67, 95, 54, -17, -123, -1, -127, 28, -68, 116, 49, -52, -45, -122, 26, -112, 35, -64, -15, -87, 67, -18, 0),
  Seq(-57, -44, 9, 114, 10, -98, -68, 107, 15, -102, -17, -31, 9, 24, 82, 8, -2, 25, -119, -86, -75, -26, -17, -121, -121, -37, -6, -125, -39, -40, 41, -39, -101, 80, 95, 17, -87, -88, -25, -98, 34, -42, 11, -39, -18, -122, 11, 57, -92, -108, 28, -57, 1, 68, 4, -92, -7, -30, -67, 42, -59, -110, -6, 103),
  Seq(14, -97, 102, 28, 95, -37, -56, -92, 87, -75, 103, 43, 80, 27, -122, -113, -86, -52, 17, 6, -62, 112, 83, 33, 83, 64, -34, 29, -46, -33, -13, -127, 61, 82, -61, 95, -89, 57, -64, -103, 10, 24, -12, -3, 10, -19, -36, 95, -90, -126, 9, 94, 31, 19, -114, -25, 108, -94, -85, -16, -10, 87, 58, 108),
  Seq(0, -58, -80, -34, 80, -94, 53, -8, 49, -27, 25, -11, -97, -109, 84, 10, 68, 109, 108, 125, 104, 86, -114, 103, -103, 25, -94, 24, 78, -37, 82, -37, 48, 42, -38, -21, 10, -125, -58, 96, -119, 72, 80, 62, -101, 3, -4, -70, 64, -89, 61, 115, -38, -19, 52, -31, -78, 44, -60, -26, -99, 61, -38, 121),
  Seq(-120, 47, -62, 118, -82, -58, -114, 36, 60, 26, -15, -121, 44, 50, 44, -48, 110, 63, 56, -116, 32, 90, 89, 47, -90, 24, 0, 95, -118, 33, -90, -114, -47, 78, 74, -71, 84, 95, -112, -84, 99, -68, -123, 82, 6, 110, -68, 61, 13, 39, 40, -61, 56, 44, 60, 5, 88, 36, 106, -27, 53, 46, -82, 113),
  Seq(61, 58, -123, 60, -88, 34, 64, 2, -38, 42, -19, 53, -5, 29, 49, -110, -11, 35, -67, 63, -11, 50, 112, 84, 64, 124, 109, 97, 90, -82, 35, -47, 37, 68, -118, 36, 70, -103, -17, -5, -105, -110, 80, 124, 94, -85, 80, 51, -85, 115, 74, -22, 58, 57, 92, 20, 83, -105, -101, 40, 121, -72, 110, -103),
  Seq(-97, 25, -73, -94, -99, 61, 103, -86, -87, -9, 27, 28, -1, -9, -116, -32, 95, 48, 112, 104, -55, -14, -120, 90, 111, -62, 36, -36, -23, -85, -35, 45, -13, 10, 52, -6, -80, 61, -62, 100, -57, 93, 21, 41, -32, 90, -111, -25, -39, -108, 46, -128, -104, -18, -34, -103, -87, 23, -111, 66, 31, 20, 47, 49),
  Seq(96, 90, 1, 111, -125, 61, -48, 55, -46, -93, 72, 122, 5, 13, -128, 30, -58, -102, -67, -88, -67, 105, 8, 55, -126, 24, -112, -17, 82, -92, -93, 117, 53, 105, -84, 17, 77, 75, 40, -41, -103, 50, 64, -77, -49, -111, 109, -15, 62, -80, -82, -117, -105, 34, 111, 98, -49, -57, 9, -60, -10, -52, 2, -18),
  Seq(37, -1, -35, -8, 122, 94, 65, -78, 30, 116, 27, -29, 41, -64, 54, 59, 41, -109, -11, -44, -8, 28, -53, -29, 92, 40, 54, 36, 115, 50, 113, -83, 93, -67, 31, -2, -63, -104, -59, 36, -37, -123, -107, 86, -59, 14, -76, -57, 20, 17, 12, -71, -4, 57, -105, -95, 19, -26, 118, 109, -43, -85, -5, -125),
  Seq(60, -34, -27, -68, -115, -103, 123, 73, 65, -121, 126, -59, -14, 59, 5, 69, 19, 36, -53, -90, 14, -105, 17, 73, -119, 67, 88, 34, -74, 40, 44, -114, 6, 44, 61, -87, -107, 54, -79, 7, 107, 82, 73, -76, 98, -15, 8, 119, 34, -60, 35, -22, 90, 44, 61, 112, 6, 19, 114, 83, 62, 10, -2, 78),
  Seq(69, 102, -82, 127, -105, 71, 121, 76, -88, -51, 39, -79, -89, 90, 60, -123, 14, 84, -4, -74, 24, 60, -76, -116, -57, 73, 111, -61, -68, 89, -110, -54, -46, -32, 115, -96, -117, 41, -103, 97, -16, -125, -77, 15, 104, -119, -68, -28, -26, -113, 118, -126, -73, -39, 2, 68, -75, -58, 31, -103, -4, 106, 50, -7),
  Seq(-50, 51, 74, -56, 54, 11, 81, 61, 103, 112, 34, 80, 0, 71, -26, 109, -10, 37, 39, 61, 19, -125, 103, 56, 33, -33, 56, -121, 31, 111, -19, -95, -76, -15, 102, 122, -98, 28, -26, 117, 116, -35, 76, -27, 12, 122, 118, 62, -13, 112, -92, 63, 106, -124, 28, -57, 100, 39, -103, -114, -54, -61, 109, -96),
  Seq(86, 109, -11, 38, -71, -85, -116, 86, 18, 58, -44, -48, 7, -25, 71, -101, -123, -107, -77, -7, -63, -125, 88, -19, -21, 99, -75, 18, 79, -19, 18, 38, -80, 56, 81, -89, 37, -88, -3, 94, -123, 4, -60, -105, 102, -63, 45, 1, -42, -69, -125, -23, 65, -77, -119, 77, -57, -114, 43, 65, 44, 72, 119, -40),
  Seq(78, 86, 38, 35, 116, 89, -59, 40, -72, 18, -110, 52, -56, -109, -12, -42, 41, -85, -115, 22, -42, -36, 59, -33, 23, -103, 43, -16, -32, -92, 6, -4, -64, -2, -45, -59, 35, -27, 56, 66, 18, 118, 10, 85, -30, -28, 19, 17, -108, 51, -97, 127, 1, -58, -82, 87, -48, 51, 81, 1, -15, -128, -68, 104)
)
        val expectedDirect: Seq[Seq[BigInt]] = Seq(
  Seq(BigInt("0"), BigInt("0"), BigInt("0"), BigInt("0"), BigInt("0"), BigInt("0"), BigInt("0"), BigInt("0"), BigInt("0"), BigInt("0"), BigInt("0"), BigInt("0"), BigInt("0"), BigInt("0"), BigInt("0"), BigInt("0")),
  Seq(BigInt("-635"), BigInt("0"), BigInt("-381"), BigInt("-1143"), BigInt("381"), BigInt("1651"), BigInt("1016"), BigInt("-127"), BigInt("-254"), BigInt("-635"), BigInt("0"), BigInt("-381"), BigInt("-889"), BigInt("-127"), BigInt("-508"), BigInt("254")),
  Seq(BigInt("640"), BigInt("0"), BigInt("384"), BigInt("1152"), BigInt("-384"), BigInt("-1664"), BigInt("-1024"), BigInt("128"), BigInt("256"), BigInt("640"), BigInt("0"), BigInt("384"), BigInt("896"), BigInt("128"), BigInt("512"), BigInt("-256")),
  Seq(BigInt("-380"), BigInt("0"), BigInt("-381"), BigInt("2172"), BigInt("-384"), BigInt("376"), BigInt("-514"), BigInt("-127"), BigInt("256"), BigInt("1405"), BigInt("0"), BigInt("1404"), BigInt("641"), BigInt("128"), BigInt("2"), BigInt("254")),
  Seq(BigInt("-381"), BigInt("127"), BigInt("254"), BigInt("127"), BigInt("-127"), BigInt("0"), BigInt("635"), BigInt("-381"), BigInt("-254"), BigInt("-127"), BigInt("0"), BigInt("254"), BigInt("-254"), BigInt("0"), BigInt("-381"), BigInt("-254")),
  Seq(BigInt("60"), BigInt("-145"), BigInt("-900"), BigInt("-675"), BigInt("-434"), BigInt("404"), BigInt("-464"), BigInt("112"), BigInt("-94"), BigInt("1468"), BigInt("0"), BigInt("-457"), BigInt("-115"), BigInt("34"), BigInt("356"), BigInt("-427")),
  Seq(BigInt("24"), BigInt("307"), BigInt("-17"), BigInt("-122"), BigInt("-569"), BigInt("-40"), BigInt("1763"), BigInt("-890"), BigInt("190"), BigInt("-340"), BigInt("0"), BigInt("141"), BigInt("-592"), BigInt("50"), BigInt("-82"), BigInt("-530")),
  Seq(BigInt("-635"), BigInt("-151"), BigInt("-165"), BigInt("3"), BigInt("188"), BigInt("-288"), BigInt("7"), BigInt("694"), BigInt("235"), BigInt("1188"), BigInt("0"), BigInt("1398"), BigInt("954"), BigInt("37"), BigInt("407"), BigInt("364")),
  Seq(BigInt("711"), BigInt("-131"), BigInt("-26"), BigInt("-51"), BigInt("-111"), BigInt("-786"), BigInt("701"), BigInt("227"), BigInt("204"), BigInt("221"), BigInt("0"), BigInt("583"), BigInt("-112"), BigInt("-77"), BigInt("295"), BigInt("424")),
  Seq(BigInt("-87"), BigInt("376"), BigInt("560"), BigInt("472"), BigInt("-571"), BigInt("164"), BigInt("141"), BigInt("42"), BigInt("-158"), BigInt("-365"), BigInt("0"), BigInt("-7"), BigInt("-1106"), BigInt("-43"), BigInt("-370"), BigInt("-498")),
  Seq(BigInt("-840"), BigInt("-506"), BigInt("-113"), BigInt("58"), BigInt("363"), BigInt("811"), BigInt("259"), BigInt("496"), BigInt("-267"), BigInt("610"), BigInt("0"), BigInt("307"), BigInt("962"), BigInt("-36"), BigInt("-58"), BigInt("321")),
  Seq(BigInt("73"), BigInt("115"), BigInt("-894"), BigInt("-550"), BigInt("-404"), BigInt("5"), BigInt("-369"), BigInt("-480"), BigInt("-40"), BigInt("-92"), BigInt("0"), BigInt("-498"), BigInt("-335"), BigInt("101"), BigInt("-260"), BigInt("-616")),
  Seq(BigInt("506"), BigInt("-397"), BigInt("484"), BigInt("12"), BigInt("68"), BigInt("333"), BigInt("-1145"), BigInt("-267"), BigInt("249"), BigInt("629"), BigInt("0"), BigInt("108"), BigInt("1115"), BigInt("125"), BigInt("206"), BigInt("140")),
  Seq(BigInt("507"), BigInt("-828"), BigInt("186"), BigInt("224"), BigInt("463"), BigInt("-361"), BigInt("-332"), BigInt("-292"), BigInt("-126"), BigInt("-595"), BigInt("0"), BigInt("-85"), BigInt("-595"), BigInt("-29"), BigInt("-215"), BigInt("-246")),
  Seq(BigInt("575"), BigInt("155"), BigInt("-631"), BigInt("-427"), BigInt("-501"), BigInt("287"), BigInt("2"), BigInt("-36"), BigInt("-301"), BigInt("639"), BigInt("0"), BigInt("-456"), BigInt("-326"), BigInt("-24"), BigInt("-299"), BigInt("-234")),
  Seq(BigInt("382"), BigInt("424"), BigInt("-243"), BigInt("-627"), BigInt("988"), BigInt("-597"), BigInt("-436"), BigInt("260"), BigInt("-536"), BigInt("331"), BigInt("0"), BigInt("-400"), BigInt("713"), BigInt("-95"), BigInt("204"), BigInt("632")),
  Seq(BigInt("-455"), BigInt("-446"), BigInt("-1123"), BigInt("28"), BigInt("363"), BigInt("1979"), BigInt("-1005"), BigInt("-798"), BigInt("-263"), BigInt("-319"), BigInt("0"), BigInt("-22"), BigInt("-690"), BigInt("-97"), BigInt("233"), BigInt("-338")),
  Seq(BigInt("-207"), BigInt("-470"), BigInt("-511"), BigInt("-914"), BigInt("254"), BigInt("-435"), BigInt("-221"), BigInt("18"), BigInt("-58"), BigInt("-317"), BigInt("0"), BigInt("-162"), BigInt("-897"), BigInt("36"), BigInt("-24"), BigInt("47")),
  Seq(BigInt("-91"), BigInt("630"), BigInt("-302"), BigInt("391"), BigInt("-474"), BigInt("205"), BigInt("-614"), BigInt("-68"), BigInt("175"), BigInt("-3"), BigInt("0"), BigInt("-129"), BigInt("166"), BigInt("17"), BigInt("-168"), BigInt("-1095")),
  Seq(BigInt("-371"), BigInt("-542"), BigInt("-94"), BigInt("-723"), BigInt("251"), BigInt("32"), BigInt("-387"), BigInt("-250"), BigInt("-215"), BigInt("-313"), BigInt("0"), BigInt("310"), BigInt("351"), BigInt("-36"), BigInt("-49"), BigInt("-482")),
  Seq(BigInt("14"), BigInt("-197"), BigInt("228"), BigInt("-164"), BigInt("64"), BigInt("-441"), BigInt("-5"), BigInt("327"), BigInt("-99"), BigInt("1154"), BigInt("0"), BigInt("746"), BigInt("126"), BigInt("-34"), BigInt("-49"), BigInt("757")),
  Seq(BigInt("-661"), BigInt("1010"), BigInt("-1493"), BigInt("-421"), BigInt("100"), BigInt("642"), BigInt("-927"), BigInt("-82"), BigInt("119"), BigInt("1143"), BigInt("0"), BigInt("176"), BigInt("1483"), BigInt("61"), BigInt("134"), BigInt("911")),
  Seq(BigInt("227"), BigInt("-1128"), BigInt("479"), BigInt("103"), BigInt("540"), BigInt("314"), BigInt("56"), BigInt("723"), BigInt("295"), BigInt("92"), BigInt("0"), BigInt("485"), BigInt("-461"), BigInt("121"), BigInt("230"), BigInt("657")),
  Seq(BigInt("-21"), BigInt("51"), BigInt("-451"), BigInt("-164"), BigInt("-974"), BigInt("-50"), BigInt("-77"), BigInt("360"), BigInt("222"), BigInt("1387"), BigInt("0"), BigInt("433"), BigInt("1161"), BigInt("-18"), BigInt("466"), BigInt("742")),
  Seq(BigInt("30"), BigInt("83"), BigInt("663"), BigInt("-59"), BigInt("-432"), BigInt("257"), BigInt("444"), BigInt("154"), BigInt("177"), BigInt("274"), BigInt("0"), BigInt("172"), BigInt("-199"), BigInt("16"), BigInt("-324"), BigInt("-441"))
)
        val expectedHybrid: Seq[Seq[BigInt]] = Seq(
  Seq(BigInt("0"), BigInt("0"), BigInt("0"), BigInt("0"), BigInt("0"), BigInt("0"), BigInt("0"), BigInt("0"), BigInt("0"), BigInt("0"), BigInt("0"), BigInt("0"), BigInt("0"), BigInt("0"), BigInt("0"), BigInt("0")),
  Seq(BigInt("-762"), BigInt("127"), BigInt("-254"), BigInt("-1143"), BigInt("381"), BigInt("1651"), BigInt("1016"), BigInt("0"), BigInt("0"), BigInt("-635"), BigInt("762"), BigInt("-381"), BigInt("-762"), BigInt("635"), BigInt("-254"), BigInt("254")),
  Seq(BigInt("768"), BigInt("-128"), BigInt("256"), BigInt("1152"), BigInt("-384"), BigInt("-1664"), BigInt("-1024"), BigInt("0"), BigInt("0"), BigInt("640"), BigInt("-768"), BigInt("384"), BigInt("768"), BigInt("-640"), BigInt("256"), BigInt("-256")),
  Seq(BigInt("-252"), BigInt("-128"), BigInt("-509"), BigInt("2172"), BigInt("-384"), BigInt("376"), BigInt("-514"), BigInt("-255"), BigInt("765"), BigInt("1405"), BigInt("762"), BigInt("1404"), BigInt("768"), BigInt("890"), BigInt("-254"), BigInt("254")),
  Seq(BigInt("-381"), BigInt("127"), BigInt("254"), BigInt("127"), BigInt("-127"), BigInt("0"), BigInt("635"), BigInt("-381"), BigInt("-254"), BigInt("-127"), BigInt("0"), BigInt("254"), BigInt("-254"), BigInt("0"), BigInt("-381"), BigInt("-254")),
  Seq(BigInt("82"), BigInt("-264"), BigInt("-1019"), BigInt("-675"), BigInt("-434"), BigInt("404"), BigInt("-464"), BigInt("34"), BigInt("-12"), BigInt("1468"), BigInt("142"), BigInt("-457"), BigInt("-13"), BigInt("176"), BigInt("177"), BigInt("-427")),
  Seq(BigInt("-50"), BigInt("385"), BigInt("61"), BigInt("-122"), BigInt("-569"), BigInt("-40"), BigInt("1763"), BigInt("-974"), BigInt("150"), BigInt("-340"), BigInt("-39"), BigInt("141"), BigInt("-668"), BigInt("11"), BigInt("-85"), BigInt("-530")),
  Seq(BigInt("-604"), BigInt("-87"), BigInt("-101"), BigInt("3"), BigInt("188"), BigInt("-288"), BigInt("7"), BigInt("745"), BigInt("346"), BigInt("1188"), BigInt("197"), BigInt("1398"), BigInt("849"), BigInt("234"), BigInt("223"), BigInt("364")),
  Seq(BigInt("588"), BigInt("-100"), BigInt("5"), BigInt("-51"), BigInt("-111"), BigInt("-786"), BigInt("701"), BigInt("130"), BigInt("242"), BigInt("221"), BigInt("156"), BigInt("583"), BigInt("-142"), BigInt("79"), BigInt("196"), BigInt("424")),
  Seq(BigInt("39"), BigInt("249"), BigInt("433"), BigInt("472"), BigInt("-571"), BigInt("164"), BigInt("141"), BigInt("-13"), BigInt("-68"), BigInt("-365"), BigInt("0"), BigInt("-7"), BigInt("-1149"), BigInt("-43"), BigInt("-478"), BigInt("-498")),
  Seq(BigInt("-961"), BigInt("-401"), BigInt("-8"), BigInt("58"), BigInt("363"), BigInt("811"), BigInt("259"), BigInt("610"), BigInt("-225"), BigInt("610"), BigInt("-56"), BigInt("307"), BigInt("894"), BigInt("-92"), BigInt("-75"), BigInt("321")),
  Seq(BigInt("83"), BigInt("217"), BigInt("-792"), BigInt("-550"), BigInt("-404"), BigInt("5"), BigInt("-369"), BigInt("-526"), BigInt("-143"), BigInt("-92"), BigInt("-83"), BigInt("-498"), BigInt("-219"), BigInt("18"), BigInt("-263"), BigInt("-616")),
  Seq(BigInt("592"), BigInt("-495"), BigInt("386"), BigInt("12"), BigInt("68"), BigInt("333"), BigInt("-1145"), BigInt("-355"), BigInt("304"), BigInt("629"), BigInt("-88"), BigInt("108"), BigInt("1143"), BigInt("37"), BigInt("343"), BigInt("140")),
  Seq(BigInt("501"), BigInt("-931"), BigInt("83"), BigInt("224"), BigInt("463"), BigInt("-361"), BigInt("-332"), BigInt("-235"), BigInt("-72"), BigInt("-595"), BigInt("64"), BigInt("-85"), BigInt("-586"), BigInt("35"), BigInt("-18"), BigInt("-246")),
  Seq(BigInt("450"), BigInt("251"), BigInt("-535"), BigInt("-427"), BigInt("-501"), BigInt("287"), BigInt("2"), BigInt("-161"), BigInt("-316"), BigInt("639"), BigInt("35"), BigInt("-456"), BigInt("-265"), BigInt("11"), BigInt("-188"), BigInt("-234")),
  Seq(BigInt("498"), BigInt("340"), BigInt("-327"), BigInt("-627"), BigInt("988"), BigInt("-597"), BigInt("-436"), BigInt("355"), BigInt("-418"), BigInt("331"), BigInt("36"), BigInt("-400"), BigInt("753"), BigInt("-59"), BigInt("239"), BigInt("632")),
  Seq(BigInt("-518"), BigInt("-451"), BigInt("-1128"), BigInt("28"), BigInt("363"), BigInt("1979"), BigInt("-1005"), BigInt("-901"), BigInt("-559"), BigInt("-319"), BigInt("-348"), BigInt("-22"), BigInt("-616"), BigInt("-445"), BigInt("221"), BigInt("-338")),
  Seq(BigInt("-311"), BigInt("-370"), BigInt("-411"), BigInt("-914"), BigInt("254"), BigInt("-435"), BigInt("-221"), BigInt("79"), BigInt("-115"), BigInt("-317"), BigInt("28"), BigInt("-162"), BigInt("-851"), BigInt("64"), BigInt("108"), BigInt("47")),
  Seq(BigInt("-3"), BigInt("589"), BigInt("-343"), BigInt("391"), BigInt("-474"), BigInt("205"), BigInt("-614"), BigInt("7"), BigInt("82"), BigInt("-3"), BigInt("-5"), BigInt("-129"), BigInt("84"), BigInt("12"), BigInt("-14"), BigInt("-1095")),
  Seq(BigInt("-327"), BigInt("-506"), BigInt("-58"), BigInt("-723"), BigInt("251"), BigInt("32"), BigInt("-387"), BigInt("-354"), BigInt("-38"), BigInt("-313"), BigInt("23"), BigInt("310"), BigInt("363"), BigInt("-13"), BigInt("-93"), BigInt("-482")),
  Seq(BigInt("104"), BigInt("-190"), BigInt("235"), BigInt("-164"), BigInt("64"), BigInt("-441"), BigInt("-5"), BigInt("381"), BigInt("236"), BigInt("1154"), BigInt("294"), BigInt("746"), BigInt("161"), BigInt("260"), BigInt("223"), BigInt("757")),
  Seq(BigInt("-587"), BigInt("1107"), BigInt("-1396"), BigInt("-421"), BigInt("100"), BigInt("642"), BigInt("-927"), BigInt("-41"), BigInt("202"), BigInt("1143"), BigInt("22"), BigInt("176"), BigInt("1601"), BigInt("83"), BigInt("189"), BigInt("911")),
  Seq(BigInt("166"), BigInt("-1011"), BigInt("596"), BigInt("103"), BigInt("540"), BigInt("314"), BigInt("56"), BigInt("751"), BigInt("277"), BigInt("92"), BigInt("222"), BigInt("485"), BigInt("-553"), BigInt("343"), BigInt("208"), BigInt("657")),
  Seq(BigInt("-14"), BigInt("145"), BigInt("-357"), BigInt("-164"), BigInt("-974"), BigInt("-50"), BigInt("-77"), BigInt("272"), BigInt("193"), BigInt("1387"), BigInt("-68"), BigInt("433"), BigInt("1036"), BigInt("-86"), BigInt("391"), BigInt("742")),
  Seq(BigInt("8"), BigInt("149"), BigInt("729"), BigInt("-59"), BigInt("-432"), BigInt("257"), BigInt("444"), BigInt("127"), BigInt("17"), BigInt("274"), BigInt("-141"), BigInt("172"), BigInt("-296"), BigInt("-125"), BigInt("-478"), BigInt("-441"))
)

        require(originalBlocks.length == rows)
        require(originalBlocks.forall(_.length == groups))
        require(originalBlocks.flatten.forall(_.length == vectorDim))
        require(originalBlocks.flatten.flatten.forall(v => v >= -1 && v <= 1))
        require(routeKind.length == rows && routeKind.forall(_.length == groups))
        require(routeIndex.length == rows && routeIndex.forall(_.length == groups))
        require(groupClusters.length == groups)

        def hybridCodeword(row: Int, group: Int): Seq[Int] =
          routeKind(row)(group) match {
            case value if value == routeFallback => originalBlocks(row)(group)
            case value if value == routeGlobal =>
              globalHead(routeIndex(row)(group))
            case value if value == routeLocal =>
              localHeads(groupClusters(group))(routeIndex(row)(group))
            case other =>
              throw new IllegalArgumentException(s"invalid route kind $other")
          }

        def twos(value: BigInt, width: Int): BigInt = {
          val modulus = BigInt(1) << width
          value.mod(modulus)
        }

        def pack(values: Seq[BigInt], width: Int): BigInt =
          values.zipWithIndex.foldLeft(BigInt(0)) {
            case (acc, (value, index)) =>
              acc | (twos(value, width) << (index * width))
          }

        def inputGroupBits(input: Seq[Int], group: Int): BigInt = {
          val start = group * vectorDim
          pack(input.slice(start, start + vectorDim).map(BigInt(_)), xWidth)
        }

        def outputBits(values: Seq[BigInt]): BigInt =
          pack(values, accWidth)
      }
