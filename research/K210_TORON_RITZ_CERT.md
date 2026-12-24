# earlier report - Exact rational K=210 toron Ritz certificate, all-β obstruction, and added-potential allowance

**Role:** earlier report (Exploitation Reserve, Toron/fixed-box/CTL; campaign C01 follow-up).
**Labels:** `PROVED` (certified computation), `PROVED-CONDITIONAL`, `NUMERICAL`, `OPEN`. Every theorem and computation below concerns the reduced local-chart constant-mode toron Hamiltonian `\widehat H_cl = -1/(4β) Δ_V + β W(V)`, `W(V)=Σ_{i<j}|v_i×v_j|^2`, `G=VV^T`, in the same normalization as earlier report (which follows earlier report/earlier report/earlier report). **Actual 4D SU(2) Wilson / Clay remains `OPEN`; no top-tier/a candidate result actual-Wilson claim is made.**

---

## 0. Verdict card

1. **`PROVED` (certified computation) - exact rational K=210 Ritz spectrum at β=1, a=1.** Extend the earlier report basis from all monomials of degree ≤3 to all monomials in the six entries of `G` of total degree ≤4 (`C(6+4,4)=210`). Using exact integer Wishart moments, the exact S3 permutation decomposition
   \[
   210 = 51_{\rm triv}\oplus 21_{\rm sign}\oplus 2\cdot 69_{\rm std},
   \]
   and fraction-free exact integer Sylvester inertia on the three blocks (36 inertia calls, 215.7 s pure Python 3 stdlib), every excited eigenvalue upper bound `λ_j < μ_j` (`j=1,\dots,209`, exact rationals `μ_j` with denominator `10^7`) is certified. Key certified entries:
   \[
   \lambda_0<3.2686687,\quad \lambda_1<4.8049669\ (5\text{-fold}),\quad \lambda_6<5.1169620,\quad \lambda_{209}<22.5118209.
   \]
   The block-reconstructed full spectrum matches the independent full 210×210 floating generalized diagonalization to max difference `3.64×10^{-12}`.
2. **`PROVED` (exact rational lower bound) - β=1 trace and allowance.**
   \[
   B_{210}(1)=\sum_{j=1}^{209}e^{-\lambda_j(1)}>8.3099737512\times10^{-2},
   \qquad \frac{B_{210}(1)}{\delta_{\rm ub}}>680.7115006784,
   \]
   where `δ_ub<122078/10^9` is the rational upper bound on `δ=e^{1/8192}-1`. Hence the added-potential oscillation allowance is
   \[
   \Omega_{\rm allow}^{(210)}(1)=\log\frac{B_{210}(1)}{\delta}>6.523139>6.523.
   \]
   This improves earlier report K=84 (`574.883`, `6.354167`) by `+105.83` in `B/δ` and `+0.169` in `Ω_allow`; the first-gap Ritz bound improves from `4.833764` to `4.804967`. Both remain below `log(1/δ)=9.010852…`.
3. **`PROVED` (exact scaling + exact rational all-β check) - (B°) fails for all β≥0.0883 in the local-chart constant-mode model.** Since `\widehat H_cl(β)=β^{-1/3}\widehat H_cl(1)` with `a(β)=β^{2/3}a_0`, at `β_0=883/10000=0.0883` the exact rational lower bound with `X=22457/10000≥β_0^{-1/3}` gives `B_lb(β_0)/δ_ub=1.002394136>1`; monotonicity in `β` gives failure of `(B°)` for every `β≥0.0883`. At `β=882/10000=0.0882` the same lower bound is `0.997935142<1`; the float K=210 certificate crosses `δ` at
   \[
   \beta_c^{(210)}=0.08823984\ldots,
   \]
   with exact-certificate bracket `[0.0882,0.0883]` (improving earlier report's `[0.0911,0.092]`, `β_c^{(84)}≈0.091128` and earlier report's `β≥0.102`).
4. **`PROVED` (min-max corollary) - added-potential budget at β=1.** Any bounded SO(3)-invariant added potential `U` with dimensionless oscillation `Ω=sup U−inf U<log(B_{210}(1)/δ)` (certainly any `Ω≤6.523`) cannot restore `(B°)` at `β=1` in the local-chart model, because `θ(\widehat H_cl+U)≥e^{-Ω}B_{210}(1)`. In particular the one-loop potential oscillation `Ω_{1ℓ}=2.066494`, the minimal commuting-torus `V_nz` oscillation `Ω_nz=3.374904`, and the harmonic benchmark `√3π=5.441398` are all strictly below `6.523`; lifting now requires a genuinely nonperturbative SO(3)-invariant potential of oscillation `>6.523` at `β=1`.
5. **`OPEN`.** Actual 4D SU(2) Wilson `V_eff`, `(B°)/(B_tun)`, Smith `E`, principal-box `(CTL)_s/(P)`, compact-quotient transfer below `β=0.21`, and the exact nonperturbative toron effective potential remain `OPEN`. No counterexample to actual Wilson is claimed.

---

## 1. Exact setup and certificate protocol

The constant-mode local-chart Hamiltonian and exact moment recursion are those of earlier report §1 (Wishart/Stein recursion for `G=VV^T`, `V` nine i.i.d. Gaussians, and `S_{PQ}=E[PQ]`, `H_{PQ}=E[PQ\,\beta W]+` kinetic term; at `a=1, β=1` the integers are `p=q=2`, `DS=8^8`, `DH=4·8^8`). The K=210 basis consists of `{G^m : |m|≤4}` in the six independent entries of `G`.

**S3 symmetry block reduction (`PROVED`, exact).** All matrices commute with simultaneous permutation of the three spatial rows of `V` (equivalently of the six `G` entries). The 210-dimensional monomial space decomposes under `S3` as `51` trivial, `21` sign, and `69` copies of the 2-dimensional standard representation; the standard isotypic operator is `I_2⊗B_{69}` by Schur's lemma. We construct exact integer basis vectors by orbit sums (trivial), signed orbit sums then exact echelon selection (sign), and the image of `(I+ρ(τ))(2I−ρ(c)−ρ(c²))` then exact echelon selection (standard `+` line, `c=(123)`, `τ=(12)`); ranks are asserted `51,21,69` and `S_b=T S T^T`, `H_b=T H T^T` are computed in exact integer arithmetic. Blockwise floating eigenproblem reproduces the full 210×210 eigenproblem to `3.6×10^{-12}`.

**Exact inertia.** For each of the 36 distinct floating eigenlevels, choose rational `μ=floor(λ_j·10^7)+2` (increase by `10/10^7` if needed) and compute the inertia of the symmetric integer matrix
\[
A(\mu)=10^7 D_S H-\mu D_H S
\]
on each of the three blocks by fraction-free Bareiss symmetric elimination (exact integer divisions). Total negative index is `n_-(A)=n_-^{triv}+n_-^{sign}+2n_-^{std}`; certification requires `n_-(A)≥j+1` for the top index `j` of each multiplicity cluster. All 36 calls succeeded in integer arithmetic (no Fraction fallback); total 215.7 s. The exact upper bounds `μ_j` are listed in `checks.py`/`k210_cert.json` and replayed by `checks.py`.

**Exact rational exponential bounds.** `checks.py` replaces every floating exponent by an exact rational lower bound using range reduction `e^{-y}=(e^{-1})^k e^{-r}` (`k=⌊y⌋`, `r∈[0,1)`) and the alternating Taylor partial sum ending at odd order 35 (`eL < e^{-1} < eL+1/36!`, verified with exact rationals). Thus `B_{210}(1)/δ_{\rm ub}>680.7115006784` and the β checks are exact rational inequalities, with `δ_ub` from the exact degree-6 Taylor upper bound on `e^{1/8192}-1`.

---

## 2. Certified comparison table (reduced local-chart constant-mode model, a=1)

| quantity | earlier report K=28 | earlier report K=84 | **earlier report K=210** |
|---|---:|---:|---:|
| basis degree in G | ≤2 | ≤3 | **≤4** |
| certified `λ_0<` | - | 3.274349 | **3.2686687** |
| certified `λ_1<` (5-fold) | 5.010046 | 4.833764 | **4.8049669** |
| certified top `λ_{K-1}<` | - | 15.160004 | **22.5118209** |
| exact `B_K(1)/δ_ub >` | 434.90 (a=11/10) | 574.883 | **680.7115** |
| `Ω_allow(1)=log(B_K/δ) >` | 6.0751 | 6.354167 | **6.523139** |
| certified failure `β≥` | 0.102 | 0.092 | **0.0883** |
| float certificate root `β_c` | ≈0.1013 | ≈0.091128 | **≈0.08823984** |

No conflict with earlier report or earlier report; the K=210 values are strictly stronger in this basis family. The exact γ=1, a=1 scaling and all hypotheses/limitations (`local-chart`, finite β≥0.0883; compact-quotient operator transfer below 0.21 still `PROOF SKETCH WITH GAPS`; principal Wilson reduction conditional) are inherited unchanged from earlier report.

---

## 3. Consumer bridge and red-team audit

- **To C01 `(B°)`/`(B_tun)`:** in the local-chart constant-mode model, `(B°)` fails for all `β≥0.0883`; added SO(3)-invariant potentials must have oscillation `>6.523` at `β=1` to overturn the K=210 bound; this covers one-loop and both canonical `V_nz` extensions (`2.0665`, `3.3749`, `5.4414 < 6.523`). It does not rule out nonzero-mode potentials above that size or failure of the principal holonomy reduction.
- **Red-team checks:** (i) block decomposition rank and dimension checked (`51+21+2·69=210`); (ii) block float spectra match full 210 diagonalization (`3.6e-12`); (iii) exact inertia total at each `μ` matches the predicted cumulative index (nneg sequence 1,6,7,16,21,22,27,28,41,50,55,56,61,68,77,94,107,108,113,122,127,128,129,140,149,154,155,164,177,184,189,194,203,204,209,210); (iv) exact rational bounds use only decreasing alternating terms after range reduction; (v) `B_lb(β)` is monotone in β via the exact scaling law; (vi) no floating value is used as a proof of sign (`μ` proposals are only followed by exact integer inertia).
- **Limitations:** this is a finite-dimensional certified Ritz certificate, not an actual-Wilson theorem; `B_K` lower bounds approach the exact spectral sum from below, and the certified β threshold is a certificate threshold, not the exact `(B°)` root.

---

## 4. Reproducibility

```
python3 cert210_blocks.py    # build exact S3 blocks + floats (~10 s)
python3 cert210_final.py     # exact integer inertia certification (~216 s)
python3 checks.py            # exact rational replay: 13 PASS / 0 FAIL (<1 s)
```
All pure Python 3 stdlib, deterministic. `checks.log` records the 13 PASS / 0 FAIL replay. External credit context is unchanged from earlier report/earlier report: Clay CMI status (unsolved); KITP statements 3-4; Shoal issues #8/#11; `yang-mills-group/YM` pin `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0, existence only); Alpöge-Sussman (cite only, no licence); Goldstein-Guevara (Apache-2.0) and `balaban-lean`; Francescato (CC-BY-4.0); Piazza-Shen, Shen, Nissim, Misumi arXiv credits; rStation/arhancanli/Yi Yu cite-only. No unlicensed material copied. Internal inputs: earlier report `TORON_QUANTUM`, earlier report, earlier report, earlier report (K=84 engine and normalization), earlier report/017 (one-loop formulas).

**Label summary.** `PROVED` (certified computation): exact K=210 Wishart pencil, S3 block decomposition, all 209 exact rational inertia bounds, exact rational `B_210(1)`, `β_0=883/10000` all-β obstruction, added-potential corollary. `NUMERICAL`: float eigen cross-check, `β_c≈0.08823984`. `PROVED-CONDITIONAL`/`PROOF SKETCH WITH GAPS`: compact-quotient/principal Wilson transfer (inherited). `OPEN`: actual 4D SU(2) Wilson `V_eff`, `(B°)`/`(B_tun)`/`E`, nonperturbative toron dynamics.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
