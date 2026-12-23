# All-chaos product-Gaussian SDPI constants and the exact κ supremum on the standard torus (with C14 red-team verdict)

**Labels:** `PROVED`, `COUNTEREXAMPLE`, `OPEN`. All statements are exact finite-dimensional product-Gaussian or single-plaquette SU(2) model-class results; **actual 4D SU(2) Wilson/Clay targets remain `OPEN`.**

## 0. Summary

1. **`PROVED` (all chaos degrees).** On the standard product-Gaussian testbed `M=8, L=4` blocks, fine cube `n'=4`, coarse cube `n=2`, `a=2`, every SDPI/BL constant has an exact all-`m` closed form:
   - `α_m = 1`;
   - `‖S‖_m = 1` at `m=1`, `1/2 + 2^{-(m-1)}` for `m≥2`;
   - `ε_{X,m} = 1/5` at `m=1`, `(1/2 + 2^{-(m-1)})/7` for `m≥2`;
   - `β_m = 1, 15/14, 29/28` at `m=1,2,≥3`;
   - `ε_{D,m} = 0, 1/16, 1/32` at `m=1,2,≥3`;
   - `ℓ_m = 0, 1/48, 7/384, 1/64` at `m=1,2,3,4`, and `1/96 + 2^{-m}/12 − 2^{-2m}/6` for `m≥5`;
   - `δ²_m = 0, 1/100, 29/3675, 1/160` at `m=1,2,3,4`, and `1/294 + (56/1225)2^{-m} − (96/1225)2^{-2m}` for `m≥5`.
   The cumulative all-chaos vector is exactly `(α,‖S‖,ε_X,β,δ²,ε_D,ℓ)=(1,1,1/5,15/14,1/100,1/16,1/48)` for every truncation depth `m≥2`. First-chaos truncation is not an upper bound for `β,δ²,ε_D,ℓ`; it is exact/upper only for `α,‖S‖,ε_X`.
2. **`PROVED` (κ supremum on `L=4,n=2`).** With the exact fiber identity `κ_β = 1 − 1/[E(t_0)E(1/t_0)] = 1 − 1/[β_{sdpi,β}(1−ε_{D,β})]`, one has `E(t_0)E(1/t_0) ≤ 71/70` for every fiber and every chaos degree, with equality iff `m=2` and `β=(0,0,1,1)` up to symmetry. Hence the global testbed supremum is exactly `κ_max = 1/71`.
3. **Red-team verdict.** The the current campaign C14 repair of product-Gaussian coherence `R_coh≤n'^3` (`C=1` sharp) is verified (`PROVED`, pair-certificate algebra and cross-`A` Gram entry `1/8`), the `W_n=0` positive non-Wilson probability-measure counterexample `(1/50)(δ_I+δ_{−I})+(24/25)(1+\cosθ)dU` is verified (`COUNTEREXAMPLE`, `PROVED`), and the exact fiber κ identity is verified (`PROVED`). The internal a prior report `W_1=-3a(1-a)` claim is an erratum (`W_1≡0` on the centre-tail branch `r_{2k}=1,r_{2k+1}=a`, so all `a∈[−1,1]` occur). Scope: `L=4,n=2` is outside the SDPI legal-window `L≥2n+4=8`; the general-`L` κ supremum and all actual 4D Wilson estimates remain `OPEN`.

## 1. Exact reduction and proof

For a coarse occupation `β=(β_0,…,β_3)`, `|β|=m`, each block `y` independently splits `β_y` particles between sites `2y,2y+1` by `Bin(β_y,1/2)`. If `S` is the fine support and `h(S)=#{x: V'_x∩S≠∅}` with `V'_x={x,…,x+3}` on `Z_8`, then `t_0=h/8`. Exact linear algebra gives
`β_m=max_β B E[1/t_0]`, `ε_{D,m}=1−min_β E[t_0]/B`, `δ²_m=(1/2)max_β B Var(1/t_0)`, `ℓ_m=2 max_β Var(t_0)/B`, `‖S‖_m=max_β S(β)`, `ε_{X,m}=max_β S(β)/A(β)`, with
`S(β)=Σ_{k∈Z_4: β_{k+1}=0}[β_k+β_{k+2}≥1]2^{−(β_k+β_{k+2})}` and `A(β)=5,7,8` for support sizes `1`, adjacent pair, and opposite pair/`≥3` respectively.

Writing `u_y=2^{−β_y}∈(0,1/2]`, the independent block support types (even-only `u_y`, odd-only `u_y`, both `1−2u_y`) give complete pattern formulas:

| occupied blocks | `B` | `E[t_0]` | `E[1/t_0]` | `Var(t_0)` | `Var(1/t_0)` |
|---|---:|---|---|---|---|
| single | `1/2` | `5/8−u/4` | `8/5+4u/5` | `u/32−u²/16` | `8u/25−16u²/25` |
| adjacent pair | `3/4` | `7/8−(u+v)/8` | `8/7+4(u+v)/21+8uv/105` | `[u(1−u)+v(1−v)]/64` | `[400s+1504p−400s²−320sp−64p²]/11025` |
| opposite pair | `1` | `1−w/4` | `1+2w/7` | `w/32−w²/16` | `2w/49−4w²/49` |
| three blocks | `1` | `1−w/8` | `1+w/7` | `w(1−w)/64` | `w(1−w)/49` |
| four blocks | `1` | `1` | `1` | `0` | `0` |

Here `s=u+v`, `p=uv`; for opposite pair `w=uv`; for three blocks `w` is the product of the two `u`'s on blocks adjacent to the missing block.

Proof of the maxima: `S(β)` and `A(β)` give the `‖S‖,ε_X` formulas by a direct support-size split (maximum at adjacent split `(1,m−1)`). For `β,ε_D`, the three-block pattern with the two blocks adjacent to the missing block occupied by one particle each has `w=1/4` independent of the middle population `m−2≥1`, giving `E[1/t_0]=29/28`, `E[t_0]=31/32`; all other patterns are bounded by the table (single `≤1`, opposite `≤29/28` for `m≥3`, adjacent `<29/28`, four `=1`). For `ℓ`, the pattern formulas above are monotone on the allowed ranges; adjacent `(1,1),(1,2),(2,2),(1,m−1)` attain `1/48,7/384,1/64,1/96+2^{-m}/12−2^{-2m}/6` at `m=2,3,4,≥5`, and all other patterns are smaller. For `δ²`, direct checks give `m=1..4`; for `m≥5` the adjacent `(1,m−1)` value `1/294+(56/1225)2^{-m}−(96/1225)2^{-2m}` dominates single/opposite/three patterns (`≤7/1600` at `u≤1/32` beyond finite checks) and non-extreme adjacent splits (`a,b≥2`, bounded by the `v=1/32` value `<1/294`). `α_m=1` is structural: `t_0≥1/2` gives `α_m≤1`, and the block difference `H_m(φ_0)−H_m(φ_1)` lies in `ran(T_A)` with `T_0`-eigenvalue `1/2`.

## 2. κ supremum

From the table, `K_β=E[t_0]E[1/t_0]` equals:
`1+u/10−u²/5` (single, `≤1+1/80`); `1+w/28−w²/14` (opposite, `≤1+1/224`); `1+w(1−w)/56≤1+3/896` (three); `1` (four); and `1+s(1−s)/42+p/15−sp/105` (adjacent). Since `s≤1`, `p≤s²/4`, `210(K_adj−1)≤5s(1−s)+(14−2s)s²/4=5s−(3/2)s²−(1/2)s³≤3`, with equality exactly at `s=1,p=1/4` (`u=v=1/2`, `m=2`). Thus `K_β≤71/70`, and `κ=1−1/K` is maximized at `K=71/70`, giving `κ_max=1/71`.

## 3. Certified checks (pure stdlib)

- Exact enumeration of all coarse compositions for `m=1..13` matches every closed form and maximizing witness.
- Symbolic pattern formulas checked against brute-force split distributions; pair-certificate identity `c(c−1)(x+y)+c(x²+y²)−2xy=(x−y)²+(c−1)[c(x+y)+x²+y²]≥0` and cross-Gram entry `1/8` verified exactly.
- The positive non-Wilson counterexample `r=(1,6/25,1/25,0,1/25,0,…)` verified: `W_n=0` for `n≤39`, `|r_n|≤1`, normalization `1/50+1/50+24/25=1`, measure positivity.
- No external inputs were used; no licence/credit is required for this self-contained finite algebra report.

**OPEN.** Actual 4D SU(2) Wilson all-chaos coherence, uniform fibre margin, compressed `(M2)/κ`, SDPI M1/M2, mass gap and Clay remain `OPEN`; general-`L` and legal-window all-`m` product-Gaussian extensions remain `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
