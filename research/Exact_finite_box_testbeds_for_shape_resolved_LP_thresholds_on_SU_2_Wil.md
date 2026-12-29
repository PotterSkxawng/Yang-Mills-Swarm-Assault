# Exact finite-box and finite-group testbeds for shape-resolved LP thresholds on actual SU(2) Wilson boxes, with certified finite-beta enclosures

## Integrator card

- **Ledger item moved:** **C04-L3** (primary: apply sharp shape-resolved LP thresholds, cubic S3 / rectangular S2 / generic, to actual finite Wilson boxes); **C04-L7** supporting only (exact toy 2+1D Z2 sector table/separator). **Lane-board note:** the campaign C04 ledger table row for C04-L7 names this E3 lane while the lane board and mission assign it to C04-L3; both are covered with strict scope separation (C04-L3 is the primary result, C04-L7 is toy-only).
- **Exact claims and labels.**
  1. **Finite-beta strictness lemma (`PROVED`, exact finite algebra).** Let `p_e>0` for all eight `e in Z_2^3` and put `p_flux=sum_{e!=0}p_e`, `d_k=2 sum_{e:k.e=1}p_e`, `R_S=p_flux/max_{k in S} d_k`. For every spanning `S subset Z_2^3\{0}`: `R_S < K_S` whenever `S != Z_2^3\{0}`; for the all-seven set `R_all <= 7/8` with equality iff all seven `d_k` are equal. Actual finite SU(2) Wilson transfer boxes have `p_e>0` for every `e` at every finite `beta>0` and time depth `T>=1`, so their finite-beta data are strictly below every LP facet except the possible all-seven tie; on the `(1,1,1)` box at `beta=1/5000` certified intervals show `d_(wt1)<d_(wt2)<d_(wt3)`, so the all-seven inequality is strict there too.
  2. **Independent exact minimal-string enumeration and strong-coupling LP face verification (`EXACT/CERTIFIED`, actual finite Wilson boxes, `beta->0` at fixed `T>=1`).** Clean-room exact enumeration of minimum-length `{0,1}` Eulerian link subgraphs weighted by vertex singlet multiplicities (`Catalan(d/2)`) on seven tori: reproduces every table value of the prior-wave strong-coupling shape/aspect LP face theorem, adds new rows for `(1,1,2)` (`N_e=[1,2,2,6,1,4,4,18]`) and the side-2 cubic torus `(2,2,2)` (`N_e=[1,4,4,32,4,32,32,512]`), and verifies the exact face formula `R_sc(S;L)=|A_min(L)|/(2 c_max(S;L))` and its equality classification on all 92 spanning subsets for `(1,1,1)`, `(2,1,1)`, `(1,1,2)`, `(1,2,2)`, `(2,2,1)`, `(3,2,1)`, `(2,2,2)`; no discrepancy found in the inherited strong-coupling theorem.
  3. **Clean-room certified finite-beta rational enclosures on the actual `(1,1,1)` SU(2) Wilson `T=1` box (`EXACT/CERTIFIED`, exact rational outward bounds).** Positive Bessel series with geometric tail majorants plus `e^{-3 beta} <= K_beta <= e^{3 beta}` and exact multiplicities `d(n_1,n_2,n_3)` give rigorous sector-trace intervals at `beta=1/100,1/1000,1/5000,1/50000`: e.g. at `beta=1/5000`, `p_flux in [1.498126166e-4, 1.501725987e-4]` and the cubic axial-basis ratio `R_{1,2,4} in [1.4962547, 1.5034540]`; at `beta=1/50000`, `R_{1,2,4} in [1.4996250, 1.5003450]`. Certified `X>c` at `beta=1/5000` (via `p_flux^- > delta/(1+delta)` and neutral lower bound `Z_0 >= c_0^3 exp(3 beta/4)>1`) and `X<c` at `beta=1/50000` via `Z^+ < e^c`. All 92 spanning-subset lower-ratio checks pass at every sampled beta.
  4. **Errata / scope flags (`ERRATUM` + toy-to-Wilson register).** The prior-wave E3 testbed log (`PASS=47 FAIL=4`) is stale relative to its script (`PASS=50 FAIL=1` after rerun); the surviving genuine error is its stated strong-coupling coefficient `c_2(beta)=beta^2/48` (true `c_2=2I_3(beta)/beta=beta^2/24+...`); its finite-beta `d_k` interval code omits the `/Z` normalization; its `O2` scope note says "fixed time depth 1" although the strong-coupling shape theorem holds for every fixed `T>=1`; the earlier conditional `(SC-min)` physical S2/generic claim is superseded at strong coupling by the unconditional face theorem.
  5. **Exact toy 2+1D Z2 finite-group sector table and square/rectangle separator (`TOY`, no 4D reading).** Exact rational 2+1D Z2 row-transfer matrices at rational `t=tanh(beta/2)` on spatial `2x2` (dim 32) and `2x3` (dim 128), split into four `Z_2^2` sectors, give exact finite-beta `R_pair,R_all`. At `t=1/40`, square `2x2` has `R_pair=0.995080 -> 1=K_pair` at strong coupling while rectangle `2x3` has `R_pair=0.516810 -> 1/2 < K_pair`; both have `R_all -> 1/2 < K_all=3/4`. All finite-`t` values satisfy strict LP inequalities.
- **Scope.** Strong-coupling faces: actual finite-N SU(2) Wilson boxes on fixed rectangular spatial tori, `beta->0`, every fixed integer `T>=1`. Certified finite-beta intervals: actual `(1,1,1)` SU(2) Wilson `T=1` box only. No principal-box `beta~1`, weak-coupling/continuum, `(P_sec)`, `(B_tun)`, sector-gap, mass-gap, or Clay claim is made. C04-L7 entries are finite-group `TOY`.
- **Constants.** `c=1/8192`; `delta=e^c-1=1.220777633837710765e-4` (exact rational bracket width `<1e-100`); `L=log(1/delta)=9.010852311502157`; thresholds at `A=0`: `r_all=0.999860499586031`, `r_13=0.999877937137777`, `r_23=0.999902349710222`, `r_1c=0.999918624758518`; `K_S` table: 35 blind, 28x`3/2`, 28x`5/4`, 35x`1`, 1x`7/8`.
- **Files.** `REPORT.md`, `CLAIM.md`, `checks.py`, `checks.log` (`SUMMARY: PASS=122 FAIL=0`, pure Python 3 stdlib, deterministic, reads no files).
- **One-line public summary.** Exact minimal-string enumeration verifies shape-resolved strong-coupling LP faces on seven finite SU(2) Wilson tori, a finite-beta strictness lemma proves actual Wilson data are strictly below the LP facets, certified rational enclosures bracket the actual `(1,1,1)` finite-beta Wilson ratios, and an exact 2+1D Z2 toy table separates square and rectangular boxes.
- **Opening exploited -> result -> ledger change.** The prior-wave strong-coupling shape/aspect LP face theorem, the prior-wave shape-resolved LP/K_S tables, the prior-wave cubic finite-beta report, and the prior-wave E3 testbed log with four FAIL lines are combined into: independent exact `N_e(L)` enumeration on seven tori (two new rows), all-127-subset face verification, the finite-beta strictness lemma, clean-room certified finite-beta enclosures on the `(1,1,1)` box, explicit errata on the prior log, and an exact toy 2+1D Z2 separator -> **C04-L3** moves from "strong-coupling faces proved; finite-beta certified actual-box data absent" to "strong-coupling faces independently verified on seven tori including side-2 cubic and S2 short-pair; finite-beta strictness proved; actual `(1,1,1)` finite-beta ratios and threshold sides certified"; **C04-L7** gains an exact rational finite-group transfer table/separator (toy scope). Principal-box continuum data remain `OPEN`.

---

## 1. Walsh dictionary, LP constants, and shape tables

On `K=Z_2^3`, for nonempty `S subset K\{0}`, the twist-subset LP constant is
`K_S = max { sum_{e!=0} p_e : p_e>=0, 2 sum_{e:k.e=1} p_e <= 1 for all k in S }`, equal to the dual `min sum_{k in S} y_k` with `y_k>=0`, `2 sum_{k:e.k=1} y_k >= 1` for all `e!=0`. It is finite iff `S` spans `K` over `F_2` (92 of 127 subsets). Exact rational primal/dual certificates transported by all 168 elements of `GL(3,2)` verify the complete distribution: 35 blind, 28 x `3/2` (bases), 28 x `5/4` (line-containing 4-sets), 35 x `1` (7 four-caps, 21 five-sets, 7 six-sets), 1 x `7/8` (all seven). The 9 `GL(3,2)` orbits have sizes `1,7,7,7,7,21,21,28,28`. Shape orbit-unions: cubic S3 has 2 blind / 1x`3/2` / 1x`5/4` / 2x`1` / 1x`7/8`; rectangular S2 has 11 blind / 4x`3/2` / 4x`5/4` / 11x`1` / 1x`7/8`, with five inclusion-minimal bounded orbit-unions (four size-3 and one size-4 cap `{1,2,5,6}` of value `1`). All exact checks pass (`checks.py` S1).

## 2. Exact minimal-string enumeration and strong-coupling faces

For a finite rectangular spatial torus `L=(L_1,L_2,L_3)`, minimum electric-string length is `ell_L(e)=sum_i L_i e_i`. The exact enumeration loops over all `{0,1}` link subsets of size `<= ell_L(7)`, keeps mod-2 Eulerian subgraphs (even vertex degree; Gauss law), assigns sector `e_i` as the parity of selected axis-`i` links crossing the cut `x_i=0`, and sums `prod_v s(deg_v)` with `s(2m)=Catalan(m)` (`1,1,2,5,14`) over subsets with `|S|=ell_L(e)`. Checks confirm the minimum length always equals `ell_L(e)`, `N_0=1`, positivity, coordinate-permutation symmetry, and:

| `L` | `N_e(L)` for `e=0..7` (bit0=x,bit1=y,bit2=z) | source |
|---|---|---|
| `(1,1,1)` cubic | `[1,1,1,2,1,2,2,5]` | matches prior table |
| `(2,1,1)` S2 unique-long x | `[1,1,2,4,2,4,6,18]` | matches prior table |
| `(1,1,2)` S2 short-pair | `[1,2,2,6,1,4,4,18]` | **new exact row** |
| `(1,2,2)` S2 unique-short x | `[1,4,2,12,2,12,12,92]` | matches prior table |
| `(2,2,1)` S2 unique-short z | `[1,2,2,12,4,12,12,92]` | matches prior table |
| `(3,2,1)` generic | `[1,2,3,24,6,18,24,258]` | matches prior table |
| `(2,2,2)` cubic side 2 | `[1,4,4,32,4,32,32,512]` | **new exact row** |

At strong coupling (`beta->0`, fixed `T>=1`), the leading sector weights are `p_e ~ N_e(L) x^{T ell_L(e)}`, `x=c_1/c_0 ~ beta/4`. Let `m=min_i L_i`, `A_min={i:L_i=m}`, `s=|A_min|`, and `c(k)=sum_{i in A_min} k_i`. Then `p_flux ~ s N_* x^{Tm}`, `max_{k in S} d_k ~ 2 N_* max_{k in S} c(k) x^{Tm}` where `N_*` is the common `N_e` on shortest-axis unit sectors, giving `R_sc(S;L)=s/(2 c_max(S;L))`. Exact checks against enumeration-derived leading coefficients confirm `R_sc <= K_S` on all 92 spanning subsets and the equality classification: cubic `(1,1,1)` and `(2,2,2)` have the unique sharp subset `{1,2,4}` (`K=3/2`); S2 short-pair `(1,1,2)` and `(2,1,1)` have exactly two sharp spanning subsets with `K=1` (the size-4 cap and its union with the long-axis twist; e.g. `{1,2,5,6}` and `{1,2,4,5,6}` for shortest bits 0,1); S2 unique-short `(1,2,2)`, `(2,2,1)`, generic `(3,2,1)` have `R_sc=1/2` on every spanning subset with no equality. For `(1,1,2)` the long-axis singleton `{4}` has zero leading defect: `d_4/p_flux -> 0`, so the cubic single-axial threshold cannot be transplanted across shapes. On `(1,1,1)` the four bounded cubic S3 orbit-unions other than the axial class are strict; one of five bounded is sharp.

## 3. Finite-beta strictness lemma (`PROVED`)

**Lemma.** Let `p_e>0` for all `e in Z_2^3`. For spanning `S`, `R_S := p_flux/max_{k in S} d_k`.
1. If `S != Z_2^3\{0}` then `R_S < K_S`.
2. If `S=Z_2^3\{0}` then `R_all=(7/8) max d_k` iff all seven `d_k` are equal, and `R_all < 7/8` otherwise.

*Proof.* For any feasible dual `y>=0` with `sum y=K_S` and `2 sum_{k.e=1} y_k>=1` for all `e!=0`,
`p_flux = sum_{e!=0} p_e <= sum_{e!=0} p_e (2 sum_{k.e=1} y_k) = sum_{k in S} y_k d_k <= K_S max d_k`.
Equality for the first inequality requires every constraint to be tight (all `p_e>0`); equality for the second requires `d_k=max d` on `supp(y)`. If all constraints are tight, `F(e):=2 sum_{k in S:k.e=1} y_k=1` for every `e!=0`; extending `y_k=0` outside `S` and inverting the Walsh transform gives `y_k = 1/8` for every `k!=0` (indeed `G(0)=sum y=K_S`, `G(e)=K_S-1` for `e!=0`, so `y_k=(1/8)[K_S+(K_S-1)(8 delta_{k,0}-1)]=1/8` for `k!=0` and `K_S=7/8`). Thus `supp(y)` is all seven twists, forcing `S=all seven`; for any other `S` strictness is forced. For `S=all seven`, `K_S=7/8` with `y_k=1/8`, and the Walsh identity `p_flux=(1/8)sum_{k!=0} d_k` gives `p_flux=(7/8)max d` iff all seven `d_k` equal `max d`. Square.

*Actual Wilson application.* For a finite SU(2) Wilson transfer operator `T_beta=D_beta^{1/2}K_beta D_beta^{1/2}` on any fixed finite torus and `T>=1`, each centre sector contains at least one gauge-invariant state and `K_beta >= e^{-beta P} I > 0` (`P` spatial plaquettes), so `T_beta` is strictly positive on each sector and `Z_e=Tr(Pi_e T_beta^T)>0`, hence `p_e>0`. Therefore finite-beta actual Wilson data are strictly inside every LP facet except the all-seven boundary; at `beta=1/5000` on `(1,1,1)` certified intervals give `d_(wt1) < d_(wt2) < d_(wt3)`, ruling out the all-seven tie. Random exact rational positive data (300 trials, all 92 spanning subsets) confirm both statements, and uniform `p_e=1/8` attains `R_all=7/8` with all `d_k=1`.

## 4. Certified finite-beta rational enclosures on the actual `(1,1,1)` box

For `T=1`, `Z_e(1)=Tr(Pi_e D_beta K_beta)`. Since `K_beta=omega([U,V])omega([V,W])omega([W,U])` lies between `e^{-3 beta}` and `e^{3 beta}` as a multiplication operator,
`e^{-3 beta} Tr(Pi_e D_beta) <= Z_e(1) <= e^{3 beta} Tr(Pi_e D_beta)`.
The neutral-space trace is evaluated exactly in rational interval arithmetic:
`c_n(beta)=sum_{k>=0} beta^{n+2k}/(2^{n+2k} k!(n+1+k)!)` with positive terms and geometric tail bound `t_{K-1} r/(1-r)`, `r=beta^2/(4K(n+K+1))`; `Tr(Pi_e D_beta)=sum_{n in parity e} d(n_1,n_2,n_3) c_{n_1}c_{n_2}c_{n_3}`, truncated at `n_i<=4` with rigorous tail `3 S_tail S_all^2` from `d(n)<=prod_i(n_i+1)` and `c_{n+1}/c_n<=beta/(2(n+2))`. Sector probabilities use `p_e in [Z_e^- / Z_tot^+, Z_e^+ / Z_tot^-]`, so `p_flux` and every `d_k` are rigorously bracketed; `R_S` uses `[p_flux^-/max d_k^+, p_flux^+/max d_k^-]`.

Results (`checks.py` S3; all endpoints exact rationals, floats shown rounded):

| `beta` | `p_flux` interval | `Z=Tr T` interval | tail bound |
|---:|---|---|---:|
| `1/100` | `[0.007045531957, 0.007943815100]` | `[0.977809246763, 1.03827359376]` | `7.90e-14` |
| `1/1000` | `[0.0007453270481, 0.0007543248515]` | `[0.997753121722, 1.00375763598]` | `7.82e-19` |
| `1/5000` | `[0.0001498126166, 0.0001501725987]` | `[0.999550124974, 1.00075030509]` | `2.50e-22` |
| `1/50000` | `[0.00001499812512, 0.00001500172510]` | `[0.999955001250, 1.00007500305]` | `2.50e-27` |

At `beta=1/5000` the cubic S3 orbit-union ratio intervals are: axial `{1,2,4}` (`K=3/2`) `[1.4962547,1.5034540]`; 6-set (`K=1`) `[0.74820216,0.75180216]`; cap `{1,2,4,7}` (`K=1`) `[0.49885132,0.50125156]`; `{3,5,6,7}` (`K=5/4`) `[0.49885132,0.50125156]`; all-seven (`K=7/8`) `[0.49885132,0.50125156]`. At `beta=1/50000` these shrink to `[1.4996250,1.5003450]`, `[0.74982002,0.75018002]`, `[0.49988501,0.50012502]`, `[0.49988501,0.50012502]`, `[0.49988501,0.50012502]`. The interval width comes from `e^{+-3 beta}` and is too coarse to certify `R<3/2` numerically near `beta->0` (the true gap is `O(beta)`); strictness there rests on the algebraic lemma of §3, not on interval width.

**Threshold sides.** At `beta=1/5000`, `p_flux^- > delta^+/(1+delta^+)`; combined with the neutral lower bound `Z_0 >= c_0^3 exp(3 beta/4) > 1` (single-site `n=0` state, Haar average `integral cos(theta([U,V]))=1/4`, Jensen) this implies `Z_flux>delta`, hence `X=log Tr T>log(1+delta)=c`. At `beta=1/50000`, `Z^+ < e^{c^-}`, so `X<c`. The `beta=1/1000` `p_flux` interval contains the published empirical floating `p_flux=0.000750187...`, a numerical cross-check only.

## 5. Exact toy 2+1D Z2 sector table and square/rectangle separator (`TOY`)

The standard Z2 row transfer matrix `T=C diag(kappa) C` on the cycle space of the spatial torus (`2x2`: dim 32, blocks 8; `2x3`: dim 128, blocks 32) has exact rational entries at rational `t=tanh(beta/2)`: `C_{m,m'}=sum_{S: dS=m xor m'} t^{|S|}` over face subsets, `kappa(m)=tanh(beta)^{|m|}`. Its four homology/centre-flux blocks give exact rational traces `Tr T_s = sum_{i,j} C_{ij}^2 kappa_j`; sector probabilities are `p_s=Tr T_s / sum Tr T`. The `F_2^2` LP constants are `K_pair=1` (each pair) and `K_all=3/4`. Exact results:

| torus | `t` | `(p_00,p_10,p_01,p_11)` | `R_pair` | `R_all` |
|---|---:|---|---:|---:|
| 2x2 square | 1/40 | `(0.99001,0.00497,0.00497,0.00005)` | 0.995080 | 0.502484 |
| 2x2 square | 1/10 | `(0.84744,0.07112,0.07112,0.01033)` | 0.936592 | 0.536309 |
| 2x2 square | 1/2 | `(0.26295,0.24970,0.24970,0.23766)` | 0.756172 | 0.737954 |
| 2x3 rectangle | 1/40 | `(0.99227,0.00025,0.00747,0.00001)` | 0.516810 | 0.500361 |
| 2x3 rectangle | 1/10 | `(0.86920,0.01662,0.10937,0.00482)` | 0.572766 | 0.519123 |
| 2x3 rectangle | 1/2 | `(0.26029,0.24118,0.25867,0.23986)` | 0.741892 | 0.739933 |

At `t=1/40`, square `2x2` approaches `K_pair=1` (0.995080) while rectangle `2x3` approaches `1/2 < K_pair` (0.516810); both approach `R_all=1/2 < 3/4`. Every finite-`t` row satisfies strict LP inequalities (`R_pair<1`, `R_all<3/4`). This is a finite-group toy separator only, with no 4D SU(2) Wilson reading.

## 6. Errata and toy-to-Wilson overclaim register

- **E1 (prior-wave E3 testbed log).** Its committed `checks.log` records `PASS=47 FAIL=4`, but is stale relative to its `checks.py` (log mtime precedes script). Rerunning the current script gives `PASS=50 FAIL=1`; the remaining genuine failure is its S0 assertion `c_2(beta)=beta^2/48+...` (and `cn_coeff(2,0)==1/48`); true `c_2=2I_3(beta)/beta=beta^2/24+...`, `cn_coeff(2,0)=1/24`. Its two old finite-beta LP `FAIL` lines and old 2D Z2 `FAIL` line are absent from the current rerun.
- **E2 (prior-wave E3 S3 interval code).** Its finite-beta `d_k` interval sums unnormalized `D`-sector traces without dividing by `Z=Tr T`; the reported ratio bracket is numerically close only because `Z=1+O(beta)`. The enclosures here use normalized `Z_e/Z` interval endpoints.
- **E3 (scope).** The prior-wave E3 note "all shape ratios are fixed-time-depth-1" is outdated: the prior-wave strong-coupling face theorem holds for every fixed `T>=1`. The earlier `(SC-min)` conditional statement for physical S2/generic boxes is superseded at strong coupling by the unconditional face theorem.
- **E4 (lane bookkeeping).** The campaign C04 ledger table lists this E3 lane against C04-L7 while the lane board and slot mission assign it to C04-L3; recorded for the Chief/Deputy.
- **O1.** Strong-coupling `R_sc` values are `beta->0` limits at fixed finite box and fixed `T`; they are not `beta~1` or continuum values.
- **O2.** LP constants `K_S` are sharp for positive centre-graded data; actual finite-beta Wilson data are strictly below every facet except the all-seven boundary, and only approach sharp facets asymptotically.
- **O3.** The strong-coupling face theorem does not supply the principal-box uniform-in-`N` input (`z_N<=A<delta`, spanning twist-defect bounds at `beta~1`); all continuum/principal-box C04 targets remain `OPEN`.
- **O4.** The 2+1D Z2 table/separator is toy/finite-group scope only; no 4D SU(2) Wilson claim.
- **O5.** Certified intervals are rigorous for the actual `(1,1,1)` SU(2) `T=1` box at the sampled rational `beta`; their `e^{+-3 beta}` width alone does not certify `R<3/2` near `beta->0` (the algebraic strictness lemma does).

## 7. Reproduction and check log

`python3 checks.py > checks.log` from the report directory (pure Python 3 stdlib, deterministic, reads no files): `SUMMARY: PASS=122 FAIL=0`, exit code 0. Sections: S0 constants/threshold ladder/corrected Bessel series; S1 exact 127-subset LP certificates, orbit table and shape tables; S2 exact minimal-string enumeration on seven tori and all-127 face checks; S3 certified finite-beta rational intervals and threshold sides on `(1,1,1)`; S4 finite-beta strictness lemma on 300 exact random positive data plus equality witness; S5 exact toy 2+1D Z2 transfer sectors and separator; S6 errata and scope register.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
