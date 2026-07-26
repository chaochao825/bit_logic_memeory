# Verified Results Interface

The manuscript uses repository-level outputs under
`results/synthesis_calibrated_vq_v4/` rather than duplicating large result
trees here. `verified_results_manifest.csv` maps every empirical claim family
to its authoritative artifact and records whether a quantity is measured,
analytical, or a structural proxy.

The evidence hierarchy is:

1. Complete serialized byte counts for codec rates.
2. Disjoint 4/2/2 sequence groups for calibration, selection, and final-test
   layer-output NMSE. The six fixed, predeclared bases are reported once on final
   test; candidate curves use selection and only the chosen K correction is
   evaluated on final test.
3. Independent Python, Icarus, Verilator, and Yosys checks for generated RTL.
4. Pre-layout Design Compiler reports for selected, source-matched crops.
5. Analytical factor rates and source-level term counts only when explicitly
   labeled as estimates or proxies.

The final figures are regenerated from these files with:

```powershell
python paper/figures/plot_verified_results.py
```

The paper is compiled from `paper/paper/` with:

```powershell
tectonic main.tex --outdir build --keep-logs --keep-intermediates
```

No placeholder result is promoted to a factual claim.
