ThisBuild / scalaVersion := "2.13.18"

val chiselVersion = "7.11.0"

lazy val root = (project in file("."))
  .settings(
    name := "bitnet-fixed-ternary-signed-cse",
    libraryDependencies ++= Seq(
      "org.chipsalliance" %% "chisel" % chiselVersion,
      "org.scalatest" %% "scalatest" % "3.2.19" % Test
    ),
    addCompilerPlugin(
      "org.chipsalliance" % "chisel-plugin" % chiselVersion cross CrossVersion.full
    ),
    scalacOptions ++= Seq("-deprecation", "-feature", "-unchecked"),
    Test / parallelExecution := false
  )
