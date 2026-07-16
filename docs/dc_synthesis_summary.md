# EDA169 DC Synthesis Summary: DLG-CIM Hardwired Ternary Crop

## Scope

- Server/profile: private EDA profile `169` (host and workspace path omitted from the public artifact)
- Tool flow: Design Compiler through the EDA wrapper, with `env/source_me.sh` initialized per stage.
- Design crop: `q_proj`, `M=16`, `N=64`, `XW=8`, `ACCW=32`
- RTL source filtering: `-RtlSourceFiles` was used, so `syn/flist/file_list.f` contained exactly one design file per run.
- Constraint note: the hardwired modules are combinational. The wrapper used a virtual clock by passing a nonexistent clock port and guarded the missing reset port in the temporary Tcl.

## Results

| design | DC rc | stage status | cell area | cells | nets | setup WNS | data arrival | data required | hold WNS | constraint violations | check warnings | runtime |
|---|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| direct hardwire | 0 | FAIL, timing constraints | 26772.605706 | 48339 | 69322 | -1.80 ns | 3.45 ns | 1.65 ns | 1.83 ns | 513 | 9447 | 627 s |
| pair fused | 0 | FAIL, timing constraints | 27378.161679 | 50774 | 70472 | -1.77 ns | 3.42 ns | 1.65 ns | 1.83 ns | 513 | 10099 | 672 s |

## Interpretation

- DC successfully elaborated and mapped both fixed-weight RTL variants.
- Pair-fused area is `+605.555973`, about `+2.26%` versus direct on this crop.
- Pair-fused cell count is `+2435`, about `+5.04%`; net count is `+1150`, about `+1.66%`.
- Pair-fused setup WNS is `0.03 ns` better, but both runs fail the current flow constraints.
- The negative WNS is partly a constraint artifact for this combinational top: the flow applies `0.6 * period` input delay and `0.6 * period` output delay with a 3 ns virtual clock. The internal logic portion of the critical path is roughly `data arrival - input external delay = 3.45 - 2.40 = 1.05 ns` for direct and `3.42 - 2.40 = 1.02 ns` for pair-fused.
- The large warning count mainly reflects the very wide combinational datapath and generated arithmetic structure; it should be reviewed before making any tapeout-style claim.

## Automation Changes Exercised

- Added an isolated profile for the second EDA server.
- Added Bash fallback runner because this server exposes Python 2.7 but no Python 3 in the default environment.
- The Bash runner supports `inspect` and `syn`, sources `env/source_me.sh`, writes a narrow synthesis flist, renders temporary Tcl with the selected `TOP_MODULE`, and archives reports/results.
- Post-review runner hardening: profile-169 Bash synthesis now unconditionally stages stale synthesis outputs into remote `trash/` before `dc_shell`, env initialization is sourced once from `env/`, top/port names are validated as Verilog identifiers, numeric report fields are validated before JSON emission, and profile library paths are injected into the temporary DC setup.
- Direct and pair raw archives remain on the private EDA workspace and are intentionally not published.
