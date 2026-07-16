# Hardwire Weight Equivalence Review

Status: PASS

## Remaining Findings

No findings.

## Confirmed

- Summary, report, metadata, and mapping consistently point to the generated experiment workspace.
- Mapping includes `weight_sha256` and `source_cols_sha256`; the source-column hash matches the full `source_cols` list.
- Report lists the full `source_cols` and links the mapping and metadata JSON artifacts.
- `hardwire_equivalence.csv`: 110/110 `pass=True`, 110/110 `w_recon_pass=True`.
- Direct RTL reconstructed weight SHA256 matches metadata, mapping, and report.
- Pair-fused RTL semantic reconstruction matches direct RTL with 0 diffs; COPY/NEG pairs remain exact.
