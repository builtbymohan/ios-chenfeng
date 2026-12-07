# kits/

No shared platform kit exists for SM8635 yet.

Peridot's platform operations (ShengPlatformPower, the SM8635 GPU kit)
live in the *device* repository (WaLymT/UniXNU-peridot `package/`),
not in a shared SoC kit — the chenfeng device repository copies
that package the same way. A `Sm8635Platform` kit (GMU, command
database, GPU SMMU, GENI clocks, QUP DMA — cf. Sm8550Platform in
UniXNU-sm8550-common) is TODO once the GPU bring-up is attempted;
do not invent one from the SM8550 kit, whose registers differ.
