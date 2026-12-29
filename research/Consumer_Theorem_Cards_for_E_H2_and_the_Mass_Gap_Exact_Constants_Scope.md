# Consumer Theorem Cards for the Partition-Function Defect E, the Block-Averaging Inequality H2, and the Mass Gap: Exact Constants, Scope Lock, and Overclaim Corrections

**Theme:** principal - Wave report - Consumer theorem cards and actual-Wilson scope enforcement

## 1. Result summary

Three distinct, still-open scalar inputs carry the route to a 4D SU(2) Wilson mass gap: Smith's partition-function defect `E`, the One Cube diagonal split inequality `(H2)_diag` with coarse `(H1)`, and the v4 one-cube datum `(M0)` or pressure ladder `(P)`. We give consumer-ready conditional theorem cards for all three with every constant and open hypothesis explicit, prove a four-way matched-length ordering between the E gap floors and the H2 gap ceilings, certify an acyclic terminal-contract scope graph in which every actual-Wilson target requires at least one open leaf and no arithmetic or model-class node reaches a target, and issue twenty exact-arithmetic overclaim corrections. A pure-stdlib deterministic certificate runs 63 checks with 0 failures. **No actual 4D SU(2) Wilson theorem is proved; `E`, `(H2)_diag`, `(M0)`, `(P)`, the mass gap, and the Clay problem remain open.**

## 2. Consumer-ready theorem cards

### 2.1 Smith E to mass gap

On `G=SU(2)` along the exact-shooting bare coupling `beta_N(h)` with spacing `a_N=L^{-N}` and admissible side `ell0 in 2M_B N`, let
`D_N(h;ell0) = 16 log Z_N(ell0) - log Z_N(2 ell0)`.

- **Open hypothesis `E_Smith`:** there exist `ell0` and `K` with `D_N(h;ell0) <= 2/137` for all `N>=K`.
- **Conditional conclusion** (given also the quoted continuum existence/Wightman package): `ker H = C Omega`, `spec H subset {0} union [m_{ell0},inf)` with
  `q = C_* sup_{N>=K} D_N <= (1708/25)(2/137) = 3416/3425 < 1`,
  `1-q = 9/3425`,
  `m_{ell0} >= ell0^{-1} log(3425/3416) > 0.002631195 / ell0`
  (certified `1/381 < log(3425/3416) < 1/380`).
- **One-cutoff form:** `D_K <= 3/274` and `C_B e^{-dK} <= 1/274`, since `3/274 + 1/274 = 2/137`.
- **Improved inherited dyadic constant:** `C_prev = 426149/6250 = 68.18384 < 1708/25`, `q_prev = 426149/428125 = 0.9953845255...`, `1-q_prev = 1976/428125 > 23/5000`, hence gap `> 23/(5000 ell0) = 0.0046/ell0`. Ratio over the baseline certificate: `437/250 = 1.748`.
- **Equivalent trace form `(B_*)`:** threshold `x_* = 0.002711571818314...` (`x_*/(1/8192) in (22.2,22.3)`), rational certificate `x_0 = 13/5000`, `s_0 = e^{13/5000}-1 in (0.00260338,0.00260339)`, MAC(2) bridge `512/35072 = 2/137`. Dyadic band: `delta_10^max = (25/1708)(3416/3425)^{1024} in (9.89266e-4, 9.89267e-4) > 1/8192`; legal repair at level 11: `delta_11^max in (6.686e-5, 6.687e-5) < 1/8192`; `delta_10^max < 13/5000 < x_*`.

Missing inputs: `E_Smith`, the existence/Wightman package, terminal weak-coupling control of the strong-coupling seed, and `(B_*)` on actual Wilson. All open.

### 2.2 One Cube H2 to mass gap

On the straight-path dyadic tower `L_k = 2^k L_{0,k}` with coarse cube side `n_j = 2^j n0`, `(H2)_diag` is the split inequality with constants `C_{A,j} <= C_A < infinity` and `prod_{i=j}^k C_{B,i} <= Gamma` uniformly.

- **Quoted coarse input (Cor.166):** for `k>=12`, `b=2^k`, `0<=beta_k<=k+2`, `n0>=2`, even `L_{0,k}` with `2n0+4 <= L_{0,k} <= exp(2^k/(17k))`, the actual Wilson block law satisfies `BP(n0,1/2)` (sample `k=12,n0=2,L0=4096` certified legal).
- **Cor.102:** `(H2)_diag` gives `BP(n_k,varpi)` with `varpi = min(1/2,1/C_A)/Gamma`.
- **Repaired Theorem A'/B2** (conditional on diagonal `BP`, diagonal Def.-44 limit/nontriviality, and observable regularity/AC): `spec H subset {0} union [m_*^imp,inf)`, `0` simple, with
  `m_* = 16 varpi/(625 e^2 ell)` and `m_*^imp = varpi/(16 e^2 ell) = min(1/2,1/C_A)/(16 e^2 Gamma ell)`.
- **Exact factors and ceilings:** `m_*^imp/m_* = 625/256 = 2.44140625`, `(625/256)(16/625) = 1/16`; `m_* <= 8/(625e^2 ell)` with `8/(625e^2) in (0.0017322,0.0017323)`; `m_*^imp <= 1/(32e^2 ell)` with `1/(32e^2) in (0.0042292,0.0042293)`.
- **Route ceiling:** `varpi <= 1/2`, with equality iff `C_A <= 2` and `Gamma = 1`. Hence `C_A <= 2` ties at best, `C_A > 2` strictly hurts through `1/C_A`, and `Gamma > 1` loses strictly linearly in `1/Gamma`.
- **Exact feasible boundary:** with `H' = Ran U oplus V`, `lambda_perp = lambda_min(L'|_V)`, `alpha = 1/C_A in (0,lambda_perp)`, `S_H(alpha) = L'_{HH} - L'_{HV}(L'_{VV} - alpha I)^{-1} L'_{VH}`, feasibility is equivalent to `C_A >= 1/lambda_perp` and `C_B >= lambda_max(S_H(alpha)^{-1/2} T_c S_H(alpha)^{-1/2})`. Along a dyadic tower one needs `sup_j C_A^{min,(j)} < infinity` and `sum_j log^+ C_{B,j}^{min} < infinity`. Scalar sample `L'=[[5,1],[1,2]]`, `T_c=3`: `S_H(alpha)=5-1/(2-alpha)` gives `C_B^min = 57/85, 21/31, 9/13, 5/7` at `alpha = 1/10, 1/4, 1/2, 3/4`.

Missing inputs: `(H2)_diag`, diagonal Def.-44 limit and nontriviality, observable regularity/AC. In the constrained linearised Maxwell second-chaos model class `C_A^min` grows like `~0.624 L^4`, showing uniform `C_A` can fail in a model class; actual Wilson remains open.

### 2.3 One Cube datum M0 to mass gap

With `psi_T = 2 log Z_{(2T)^3 x T} - log Z_{(2T)^4} >= 0`, the open hypothesis `(M0)` at `T` is `psi_T(beta_W) <= 1/4097` along tuning. The proved abstract short core gives unique vacuum and `spec H subset {0} union [Delta,inf)`, `Delta = t0^{-1} log(63/32) > 0.677/t0` (`log(63/32) in (0.6773988,0.6773989)`), with `T0 <= N t0`, `t0>0`. The v4 Theorem 1 chain is conditional on `(W)` and `Z*` along tuning, or on the moving-box pressure ladder `(P)`; all are open. The numerical inequality `1/4097 < 2/137` (ratio `8194/137 in (59.8,59.9)`) is not a strength comparison because the observables and geometries differ.

### 2.4 Matched-length constant ordering (exact arithmetic)

At matched physical length `ell`,
`8/(625e^2) < log(3425/3416) < 1/(32e^2) < 23/5000`.

Thus the best One Cube improved ceiling exceeds the Smith baseline floor by more than `1.6x` (`~1.607x`), while the improved Smith floor exceeds even the best One Cube ceiling by more than `1.087x` (`~1.0877x`). This orders the quoted conditional constants only; it is not a Wilson sharpness theorem.

## 3. Actual-Wilson scope-lock certificate

A typed terminal-contract hypergraph (26 nodes, 16 rules) separates: eight actual-Wilson open leaves (`E_Smith`, `(H2)_diag` family, `BP_loc` tuning, `(M0)`, `W` package, existence), two tuning-only open alternates, proved arithmetic constants, quoted `(H1)`, constructible `UV_FEAS`, six model-class nodes, non-target sinks, one conditional node, and the targets mass gap and Clay.

- The graph is acyclic.
- Closing only accepted nodes (arithmetic, quoted, constructible, model) derives none of `BP_DIAG`, mass gap, or Clay.
- The exact inclusion-minimal open bundles for the mass gap are `{E_Smith}`, `{(H2)_diag, Def44 diagonal limit, regularity}`, `{BP_loc tuning, Def44 diagonal limit, regularity}`, and `{M0, W package}`; for Clay add the existence leaf to each. Every bundle is nonempty, contains only open leaves, and no bundle contains an arithmetic, quoted, constructible, or model-class node.
- There are six inclusion-minimal open cut sets for the mass gap, each blocking all four bundles and inclusion-minimal.
- Model-class nodes reach only an obstruction sink; O4c/CFN tuning nodes reach only a tuning sink; `UV_FEAS` is constructible, not an open leaf and not a gap/Clay premise in this subgraph.
- `E_Smith` and the H2 family are logically isolated: no rule derives one from the other.

## 4. Overclaim and forbidden-substitution corrections

All rows are exact checked comparisons in the certificate.

| # | Do not quote | Correct statement |
|---|---|---|
| 1 | `1/8192 in [delta_10^max, x_*]` | `delta_10^max in (9.89266e-4, 9.89267e-4) > 1/8192`; use `j=11`: `delta_11^max in (6.686e-5, 6.687e-5) < 1/8192` |
| 2 | `q_new = 0.995397` or truncated `0.9953844...` | exact `426149/428125 = 0.995384525547...` |
| 3 | `C_new = 68.18344` | exact `426149/6250 = 68.18384` |
| 4 | quote `m_*^imp = varpi/(16e^2 ell)` as v7 Theorem 66 | repaired A'/B2 coefficient `1/16`; old Theorem 66 coefficient `16/625`; factor `625/256` |
| 5 | `varpi` can exceed `1/2`, or larger/smaller `C_A` helps | `varpi <= 1/2`, equality iff `C_A <= 2` and `Gamma = 1`; `C_A<2` ties, `C_A>2` hurts, `Gamma>1` loses linearly |
| 6 | `1/4097` is "stronger than" `2/137`, or transfer thresholds/floors across routes | ratio `8194/137 in (59.8,59.9)`, different observables; keep each route's own constant |
| 7 | C11/O4c/CFN outputs imply E, H2, or mass gap | no graph path; model spectator `15 log 2` gives `D/(2/137) in (712,713)` |
| 8 | mass gap implies E, or E is equivalent to the gap | gapped 2D Ising low-T / 2D Z2 flat model has `3 log 2 > 2 > 2/137` (model class) |
| 9 | pure-link separator is an actual-Wilson counterexample | `45 log 2 > 30 > 2/137` (ratio `>2000`) is finite-group/constrained pure-link only |
| 10 | `h_2(q) = 3/4 + q^4/(q^2+1)^2` | `h_2(q) = 3/4 + q^2/(q^2+1)^2`; `h_2(2) = 91/100` (wrong gives `139/100`) |
| 11 | torus-split rate `min(kappa0/2, delta0/16)` | `kappa_V = min(kappa0/2, 3delta0/16)`; at `(1,1)`: `1/16 -> 3/16`, ratio 3 |
| 12 | normal-form remainder exponent `M=32` | row-sum gives `a=3`, `M(a)=4a+8=20`; `M=32` only fallback; do not mix |
| 13 | fixed-rate six-leg exponent `p0=6` | fixed-rate `p0=24`; Wick counts 23 pairings, 463 monomials, weighted 2183 |
| 14 | `B_eff=B_L` follows from `(O4c)`/contraction/`c2(j)->B_eff` | false as implication; contraction model gives `B_eff in {1/8, 9/40}` straddling `B_L(13) in (149/1000, 3/20)`; needs independent `R1,R3` |
| 15 | `kappa=1/71`, `C_coh=1`, `alpha_D=1` are Wilson inputs | 1D product-Gaussian testbed constants only; RP leakage `675/3619` exceeds all `n=2..50`, ratio at `n=2` in `(13.24,13.25)` |
| 16 | 1D trace-pair gaps `log(6/5)`, `log(7/4)` are "mass gap" | 1D chain spectral gaps; equal `Z1=14, Z2=70`, differ `Z3=368` vs `416` |
| 17 | single-plaquette heat-bath gap is the Wilson mass gap | one-plaquette global random-walk benchmark only |
| 18 | `BP_loc` rate `1-m^4` | contested: `15/16` at `m=1/2`, probe `1/10 > 1/16`; excluded; use rate-independent separators |
| 19 | omit `UV_FEAS` downstream of the UV-stability step; compressed `{BAL,R47}` frontier | include constructible `UV_FEAS`; witness `45/686 > 201/10000 = R1(1/100)` while admissible at `beta=1/7` (`15/49`) and `1/10` (`21/100`) |
| 20 | full-range `(H2)_diag`, or `BP_loc` replaces H2; Maxwell growth is a Wilson counterexample | only IR/Smith-matched H2 is legal; `BP_loc` has its own local bundle; Maxwell `~0.624 L^4` growth is model-class only |

Further scope guards: no `E <-> H2` implication; pure-link separator witnesses are model-class only; superseded multi-edge coherence formulas and old complete cost-18 Borel jets must not be quoted.

## 5. Files and reproducibility

`scope_contract.py` is pure Python 3 standard library, deterministic, reads no files, writes only `scope_contract.log`: **TOTAL PASS=63 FAIL=0 TOTAL=63**. Public package files: this report, `scope_contract.py`, `scope_contract.log`. No external files copied, no network used, no unlicensed material. All actual 4D SU(2) Wilson targets (`E`, `(H2)_diag`, Def44 diagonal limit, regularity, `(M0)`, `(P)`, `(W)`, `BP_loc`, `O4c`, existence/Wightman, mass gap, Clay) remain **open**.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
