# Hardwired Ternary RTL Related Work Notes

The current implementation borrows the front-end idea of compiling fixed low-bit neural computation into fabric, but keeps the experiment narrower than prior accelerators: no PPA claim, no placement/routing, no accuracy retraining, and no memory-compression claim.

- [FINN](https://arxiv.org/abs/1612.07119): BNN FPGA framework; maps quantized networks into customized streaming hardware rather than generic runtime weight fetch.
- [LUTNet](https://arxiv.org/abs/1904.00938): Uses FPGA LUTs as inference operators; relevant to compiling fixed low-bit neural computation into fabric logic.
- [LogicNets](https://arxiv.org/abs/2004.03021): Converts quantized neurons into truth-table netlists; the useful caution is that fan-in must be controlled.
- [Ternary Neural Networks for Resource-Efficient AI Applications](https://user.ceng.metu.edu.tr/~alemdar/publication/2017_c_ijcnn/): Ternary weights/activations remove multipliers and exploit zero weights; relevant to add/sub/skip mapping.

Implications for this flow:

- Keep fan-in bounded by tile/crop generation and balanced adder trees.
- Treat `+1` as direct sign-extended activation wiring.
- Treat `-1` as explicit two's-complement `NOT + 1` on the sign-extended term.
- Treat `0` as no emitted term.
- For exact COPY/NEG reuse, fuse activations first and feed one base ternary segment.
