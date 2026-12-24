# Exact Rational Ceilings at the Pinned beta=1 Wilson Slice: Sharp Norm Tail, Block-Class No-Go, and Certified Truncation Budgets

## Integrator card

- **Exact claims / labels:**
  1. `PROVED` / `CERTIFIED` exact orderly enumeration of gauge-invariant centre-sector dimensions of the character-truncated 4D SU(2) Wilson `(1,1,1)` slice for cutoffs `N=1..12`; totals `15, 99, 421, 1359` at `N=1..4` reproduced and extended (`N=5` 3633, `N=6` 8470, `N=7` 17802, `N=8` 34497, `N=9` 62623, `N=10` 107745, `N=11` 177255, `N=12` 280735).
  2. `PROVED` / `CERTIFIED` at pinned coupling `beta=1`: exact rational interval enclosures of `r_N=I_{N+2}(1)/I_1(1)`, `rho_N^sharp=sqrt(r_N)/(2-sqrt(r_N))`, `delta_N^sharp=e^3 c_0^3 rho_N^sharp` for `N=1..24`; exact identity `delta_N^{report}/delta_N^sharp=4-r_N` interval-verified for all 24; first cutoff with `delta_N^sharp<delta=e^c-1` is `N=9` (with `N=8` strictly above `delta`); certified `N_min(eps)` table (`eps=1e-2 -> 4`, `1e-4 -> 7`, `1e-6 -> 10`, `1e-12 -> 18`), each passing cutoff certified with the previous one strictly failing.
  3. `PROVED` block-class no-go / exact unavoidable ceiling: at `beta=1` the actual Wilson diagonal block `D` plus ANY `K` satisfying `0<=K<=e^{3 beta} I` admits `K=e^3 I` (or `K=e^3 I_P` on any retained block), for which `X_1=log(Tr D/c_0^3) >= log(2.13602683409...) > c=1/8192`; hence block-max/PSD-only hypotheses cannot certify `X_1<=c` on the `(1,1,1)` slice at `beta=1` for any cutoff. Scope: admissible block class, not the actual Wilson multiplication operator `K=omega([U,V])omega([V,W])omega([W,U])`.
  4. `PROVED` / `CERTIFIED` sector-resolved sharp ceilings at `beta=1`, `N=1..12`, all 8 centre sectors: exact intervals for `a_e^2`, `b_e^2`, `s_e`, `delta_e^sharp`; plus a rigorous factorization upper bound on `e^{3 beta}Tr(Q_e D_e)` (explicitly an upper bound via `d(n)<=prod(n_i+1)`, not the exact sector trace tail). At `N=4` the norm ceiling is strictly below the trace upper bound in the `(0,0,0)` and pair sectors and above it in `(1,1,1)`; by `N=8` the trace upper bound is strictly below the norm ceiling in all four cubic symmetry classes.
  5. `PROVED` exact rational sharpness witness: with `a=4,b=3,M=1`, `z=4/5`, `q=2/5`, `K=(1/5)[[1,2],[2,4]]`(rank-one PSD, trace 1), `D=diag(16,9)`, the residual `T-PTP=[[0,24/5],[24/5,36/5]]` has characteristic polynomial `lambda^2-(36/5)lambda-576/25` and exact top eigenvalue `48/5 = M a^2 b/(2a-b)`, proving the sharp compression bound is attained inside the rational admissible class.
  6. `PROVED` / `CERTIFIED` tuned-box threshold table `a_*+log M` for `M=1..16` with exact rational enclosures (`a_*` interval width `2.78e-25`; e.g. `M=1: 9.010852311502157...`, `M=16: 11.783441033742...`).
- **Scope:** all new certificates are exact finite algebra/rational arithmetic for the 4D SU(2) Wilson `(1,1,1)` slice or its admissible block class at pinned `beta=1` (plus anchors `beta=3/2,2`). Actual 4D SU(2) Wilson principal/post-AF moving-box `X_N(s)<=1/8192`, `(B_tun)`, `(P)`, and Smith `E` remain **OPEN**; no actual-Wilson proof or counterexample is claimed.
- **Constants:** `c=1/8192=1.220703125e-4`; `delta=e^c-1 in [0.00012207776338377108,...,...]` width `<1e-31`; `a_*=log(1/delta)=9.010852311502157...`; `c_0(1)=2I_1(1)=1.13031820798497...`; `e^3=20.0855369231877...`.
- **Files:** `CLAIM.md`, `checks.py` (pure Python 3 stdlib, deterministic, no third-party packages, no seed imports, no file reads), `checks.log` (exit 0, `ALL CHECKS PASS`), `tables/pinned_ceiling_beta1.csv`, `tables/sector_sharp_beta1.csv`, this `REPORT.md`.
- **One-line public summary:** Exact rational certificates at the pinned beta=1 Wilson slice pin the sharp norm-only truncation ceiling, prove a block-class no-go ceiling above 1/8192, and extend certified dimension and sector-resolved truncation tables.
- **Opening exploited:** earlier report sharp two-block compression ceiling and exact Bessel interval engine; earlier report sector trace-tail and sharp sector ceiling; earlier report/earlier report gauge-invariant state multiplicities and tail architecture; earlier report/081 tuned-box identity and sector convex certificate.
- **Ledger item moved:** C01-L1 exact ceiling/table sub-lane (certified block-class unavoidable ceiling `>c`, exact `N_abs=9` and `N_min` budgets at `beta=1`; actual-Wilson target stays `OPEN`); C01-L5 numeric sharp-tail table and rational sharpness witness (informational; red-team lane owns the main counterexample decision).

---

## 1. Opening exploited -> result -> ledger status change

The report sharp-tail theorem proves that for any block-diagonal `D=D_P oplus D_Q` with `||D_P^{1/2}||<=a`, `||D_Q^{1/2}||<=b<=a`, and any bounded self-adjoint `0<=K<=M I`, the two-block compression residual obeys
`||D^{1/2}KD^{1/2}-P(D^{1/2}KD^{1/2})P|| <= M a^2 b/(2a-b)`,
attained by an explicit rank-one `K`. On the 4D SU(2) Wilson `(1,1,1)` slice with character cutoff `N`, this gives the sharp norm ceiling
`delta_N^sharp(beta)=e^{3 beta} c_0(beta)^3 sqrt(r_N)/(2-sqrt(r_N))`, `r_N=I_{N+2}(beta)/I_1(beta)`, and `rho_N^sharp=delta_N^sharp/(e^{3 beta}c_0^3)=sqrt(r_N)/(2-sqrt(r_N))`.
The report seed table covered `beta in [0.05,2]` with `N<=20` and stated dimensions only to `N=4`.

This report exploits that opening with a clean-room exact-`Fraction` interval implementation and moves C01-L1/C01-L5 as follows:

- **Exact dimensions:** extends the gauge-invariant multiplicity enumeration to `N=12` (exact integers, centre-sector resolved; first four totals match the seed `15,99,421,1359`, sector vector at `N=4` matches `[285,192,192,134,192,134,134,96]`).
- **Pinned `beta=1` ceiling table:** certifies `rho_N^sharp`, `delta_N^sharp`, `delta_N^{report}`, the exact identity `delta_N^{report}/delta_N^sharp=4-r_N`, and inversion cutoffs `N_min(eps)` and `N_abs` (`delta_N^sharp<delta`) through `N=24`, with every minimality claim certified by a disjoint interval at `N-1`.
- **Exact unavoidable ceiling in the admissible block class:** uses the exact Wilson diagonal block `D` and the admissible positive choice `K=M I_P` to show `X_1=log(Tr D_P/c_0^3)>c` at `beta=1` for every cutoff `N>=1`. Thus any proof of `X_1<=c` at this slice must use Wilson-specific structure of the actual multiplication operator `K` (Fourier decay/locality/positivity beyond `0<=K<=MI`), not merely block maxima and the PSD bound.
- **Sector-resolved sharp ceilings at `beta=1`:** supplies exact `a_e^2,b_e^2,s_e,delta_e^sharp` for all 8 sectors and `N=1..12`, plus rigorous upper bounds on `e^{3 beta}Tr(Q_eD_e)` (marked upper bounds; factorization multiplicity majorant).
- **Rational sharpness witness:** attains the compression constant exactly with rational `K,D`, confirming sharpness without any floating point.

**Ledger status change:** C01-L1 remains `OPEN` for the actual 4D SU(2) Wilson principal tuned box; this report changes the exact computation/table sub-status by proving the block-class no-go ceiling `X_1>c` at the pinned `beta=1` slice and certifying the sharp cutoff budgets (`N_abs=9`; `N_min(1e-6)=10`, `N_min(1e-12)=18`). C01-L5 receives an independent exact rational interval table and an exact rational equality witness.

---

## 2. Exact rational interval engine and negative control

All certificates use only `fractions.Fraction` outward-rounded intervals (`Iv(lo,hi)`). Bessel values use the positive series
`I_n(beta)=sum_{k>=0}(beta/2)^{n+2k}/(k!(n+k)!)`
truncated once the next-term ratio `q=(beta/2)^2/((k+1)(n+k+1)) < 1/2` and the dropped term is `<10^{-24}` of the partial sum, with rigorous tail `T_k q/(1-q)`. Exponentials use the positive Taylor series with the same geometric tail bound. Logarithms use the `atanh` series after power-of-two range reduction (`ln 2 = 2 atanh(1/3)`), with tail `term*y^2/(1-y^2)`. Square roots are bracketed by exact integer `isqrt` at scale `10^{28}` followed by exact rational check/adjustment. Every displayed rational inequality was verified on exact `Fraction` endpoints; printed decimals are only renderings.

**Negative control (corruption test):** at `beta=1, N=4`, the certified ratio `delta_4^{report}/delta_4^sharp` lies in `[3.99996021, 3.99996021]`; a corrupted claim `delta_4^{report}=delta_4^sharp` (ratio 1) is rejected because the interval is disjoint from `1`. The summary line requires all named checks true and exits 0 only on `ALL CHECKS PASS`.

Constants certified: `delta=e^c-1` has interval width `8.01e-32` around `1.2207776338377108e-4`, `c_0(1)=2I_1(1)` is `1.13031820798497...`, `e^3=20.0855369231877...`.

---

## 3. Exact gauge-invariant dimensions `N=1..12`

For link labels `n_i>=0`, `d(n_1,n_2,n_3)=#{(j_1,j_2,j_3): 0<=j_i<=n_i, |j_1-j_2|<=j_3<=j_1+j_2}` and centre sector `e=(n_1 mod 2,n_2 mod 2,n_3 mod 2)`. Exact enumeration:

| `N` | total dim | `(0,0,0)` | single sector (x3) | pair sector (x3) | `(1,1,1)` |
|---:|---:|---:|---:|---:|---:|
| 1 | 15 | 1 | 1 | 2 | 5 |
| 2 | 99 | 28 | 14 | 8 | 5 |
| 3 | 421 | 28 | 39 | 60 | 96 |
| 4 | 1359 | 285 | 192 | 134 | 96 |
| 5 | 3633 | 285 | 375 | 508 | 699 |
| 6 | 8470 | 1552 | 1173 | 900 | 699 |
| 7 | 17802 | 1552 | 1935 | 2444 | 3113 |
| 8 | 34497 | 5845 | 4701 | 3812 | 3113 |
| 9 | 62623 | 5845 | 7014 | 8478 | 10302 |
| 10 | 107745 | 17340 | 14505 | 12196 | 10302 |
| 11 | 177255 | 17340 | 20244 | 23744 | 27951 |
| 12 | 280735 | 43561 | 37443 | 32298 | 27951 |

Cubic symmetry holds at every `N` (single-sector and pair-sector triples equal). `N=4` sector vector in the ordering `(000),(100),(010),(001),(110),(101),(011),(111)` is `[285,192,192,134,192,134,134,96]`, matching earlier report/earlier report.

---

## 4. Pinned `beta=1` sharp norm-ceiling table

Exact rational enclosures at `beta=1` (`rho_N^sharp`; `delta_N^sharp`; `rho_N^{report}`), selected rows:

| `N` | `rho_N^sharp` | `rho_N^{report}` | `delta_N^sharp` | `delta_N^sharp<delta`? |
|---:|---:|---:|---:|---|
| 1 | 0.10991073 | 0.435332 | 3.18805 | no |
| 2 | 0.036050604 | 0.144028 | 1.04568 | no |
| 3 | 0.011079635 | 0.0443132 | 0.321374 | no |
| 4 | 0.0031640139 | 0.0126559 | 0.0917749 | no |
| 5 | 0.00084179034 | 0.00336716 | 0.0244168 | no |
| 6 | 0.00020995155 | 0.000839806 | 0.00608982 | no |
| 7 | 4.940969e-5 | 0.000197639 | 0.00143317 | no |
| 8 | 1.1035409e-5 | 4.41416e-5 | 0.000320091 | no |
| 9 | 2.3505154e-6 | 9.40206e-6 | 6.81787e-5 | **yes** |
| 10 | 4.7941259e-7 | 1.91765e-6 | 1.39058e-5 | yes |
| 11 | 9.3956077e-8 | 3.75824e-7 | 2.72528e-6 | yes |
| 12 | 1.774548e-8 | 7.09819e-8 | 5.14723e-7 | yes |

All 24 rows `N=1..24` verify the exact identity ratio `delta_N^{report}/delta_N^sharp=4-r_N` by interval overlap. The first absolute passing cutoff is `N_abs=9`; the previous cutoff `N=8` is certified strictly above `delta=e^c-1`. Certified `N_min(eps)` for `rho_N^sharp<=eps` (with the previous cutoff certified strictly above `eps`): `10^{-1}:2, 10^{-2}:4, 10^{-3}:5, 10^{-4}:7, 10^{-5}:9, 10^{-6}:10, 10^{-8}:13, 10^{-10}:15, 10^{-12}:18`.

Anchor checks: at `beta=3/2`, `N_abs=12`, `N_min(1e-2,1e-4,1e-6)=(4,8,12)`; at `beta=2`, `N_abs=15`, `N_min=(5,9,13)`; all identity interval checks pass.

---

## 5. Exact block-class unavoidable ceiling at `beta=1`

On the `(1,1,1)` slice, `T=D^{1/2}KD^{1/2}` with `D` diagonal in the gauge-invariant electric basis, eigenvalues `prod_i c_{n_i}(beta)`, `c_n=2I_{n+1}(beta)/beta`, and `0<=K<=e^{3 beta}I` because `K` is multiplication by `W=omega([U,V])omega([V,W])omega([W,U])`, `0<W<=e^{3 beta}`.

**Proposition (block-class ceiling > c).** At `beta=1`, let `P=P_N` be any character cutoff `N>=1` and let `K=e^3 P` (or `K=e^3 I`). Then `0<=K<=e^3 I`, and
`X_1=log(Tr T/lambda_max(T))=log(Tr D_P/lambda_max(D_P)) >= log(Tr D_{<=1}/c_0^3) > c=1/8192`.

**Exact certificate:** sum the 15-state `n_i<=1` invariant subspace contribution using exact Bessel intervals: `Tr D_{<=1} >= 3.08467117395...`; divide by `c_0(1)^3 <= (1.13031820798497...)^3` gives lower bound `2.13602683409...`, while `e^c=1.00012207776...`. Hence `X_1 >= log(2.13602683409...) > c`.

**Interpretation and scope.** Every hypothesis using only the exact diagonal block values `D_P,D_Q` and the PSD bound `0<=K<=M I` is satisfied by this admissible `K`; yet the box fails `X_1<=c` by a huge margin. Therefore no block-max/PSD-only argument (at any cutoff `N`, including the `N=4` production slice) can prove `X_1<=c` on the `(1,1,1)` slice at `beta=1`. A proof must use Wilson-specific structure of the actual multiplication operator `K` (Fourier decay, locality, factorization, or exact high-label matrix elements). This is an exact obstruction for the proof architecture, not a statement about the actual Wilson `K` and not a counterexample to the principal-box target.

---

## 6. Sector-resolved sharp ceilings at `beta=1` (`N=1..12`)

For each sector `e in Z_2^3`, retained maximum `a_e^2=prod_i c_{e_i}`, overflow maximum `b_e^2=max_i c_{m_i(e_i)} prod_{j!=i} c_{e_j}` with `m_i(e_i)` the smallest integer `>N` of parity `e_i`, `s_e=b_e/a_e`, and sharp sector ceiling `delta_e^sharp=e^{3 beta} a_e^2 s_e/(2-s_e)`. The sector trace upper bound `tau_e^{up}=e^{3 beta} * 3 max_i [S_{e_i}(>N) prod_{j!=i} S_{e_j}(>=0)]` uses `d(n)<=prod(n_i+1)` and exact 1D Bessel sums (it is an upper bound, not an exact trace tail). Selected rows (enclosures are tight at the printed digits):

| `N` | sector | `a_e^2` | `b_e^2` | `delta_e^sharp` | `tau_e^{up}` | smaller ceiling |
|---:|---|---:|---:|---:|---:|---|
| 4 | `(0,0,0)` | 1.4441 | 4.0864e-6 | 0.02442 | 0.002172 | trace |
| 4 | `(1,0,0)` | 0.34687 | 5.7464e-5 | 0.04513 | 0.009386 | trace |
| 4 | `(1,1,0)` | 0.083315 | 1.3802e-5 | 0.01084 | 0.007947 | trace |
| 4 | `(1,1,1)` | 0.020012 | 3.3153e-6 | 0.002604 | 0.005225 | norm |
| 8 | `(0,0,0)` | 1.4441 | 3.1914e-11 | 6.818e-5 | 2.659e-8 | trace |
| 8 | `(1,0,0)` | 0.34687 | 7.0344e-10 | 1.569e-4 | 1.856e-7 | trace |
| 8 | `(1,1,0)` | 0.083315 | 1.6896e-10 | 3.768e-5 | 1.604e-7 | trace |
| 8 | `(1,1,1)` | 0.020012 | 4.0584e-11 | 9.051e-6 | 1.062e-7 | trace |
| 12 | `(0,0,0)` | 1.4441 | 6.0571e-17 | 9.393e-8 | 6.876e-14 | trace |
| 12 | `(1,0,0)` | 0.34687 | 1.819e-15 | 2.523e-7 | 6.63e-13 | trace |

The full table (`N=1..12`, 96 rows) is in `tables/sector_sharp_beta1.csv`; cubic symmetry of the three single-wrap and three pair sectors is certifiably preserved.

---

## 7. Exact rational sharpness witness

Take `a=4`, `b=3`, `M=1`, `D=diag(16,9)`, `P=diag(1,0)`, `z=4/5`, `q=2/5`,
`K=[[1-z,q],[q,z]]=[[1/5,2/5],[2/5,4/5]]`.
Then `K` is rank-one PSD (`det K=0`, `tr K=1`, diagonal entries in `[0,1]`), hence `0<=K<=I`. The residual
`T-PTP=[[0, abq],[abq, b^2 z]]=[[0,24/5],[24/5,36/5]]`
has characteristic polynomial `lambda^2-(36/5)lambda - 576/25 = 0`, whose larger root is exactly `48/5`. The theorem bound is `M a^2 b/(2a-b)=16*3/(8-3)=48/5`. This is an exact rational equality witness (no irrational `q` needed), proving the compression constant is sharp in the rational admissible class.

---

## 8. Tuned-box threshold table and consumer bridge

With `X_T<=c <=> S_T<=delta <=> q_T-log M_eff>=a_*`, `a_*=log(1/delta)`, certified intervals (`a_*` width `2.78e-25`):

| `M` | `a_*+log M` | `M` | `a_*+log M` |
|---:|---:|---:|---:|
| 1 | 9.010852311502 | 9 | 11.208076888838 |
| 2 | 9.703999492062 | 10 | 11.313437404496 |
| 3 | 10.109464600170 | 12 | 11.495758961290 |
| 4 | 10.397146672622 | 14 | 11.649909641117 |
| 7 | 10.956762460557 | 16 | 11.783441033742 |

Consumer implication: at a pinned box with edge gap `q_T=a_*`, any effective multiplicity `M_eff>1` forces failure; a certified `q_T` bracket gives a certified lower bound on `M_eff` or a certified margin. The exact ceiling table at `beta=1` tells C01-L1/C01-L4 consumers that, on the `(1,1,1)` slice at the pinned coupling, the norm-only tail needs `N>=9` just to fall below `delta` in absolute units and `N>=18` for relative `rho<=1e-12`; at `N=4` the sharp relative tail is `0.003164`, a factor `4-r_4≈3.99996` below the report value `0.0126559` but still far above the `1e-4` level.

---

## 9. Reproducibility and exact scope

Reproduce from the report directory: `python3 checks.py` (pure Python 3 standard library; deterministic; no network, no third-party packages, no seed imports, no file reads; creates `tables/pinned_ceiling_beta1.csv` and `tables/sector_sharp_beta1.csv`). It exits 0 and prints `ALL CHECKS PASS`; `checks.log` is the captured run.

**Labels (final).** Exact dimension enumeration, sharp-tail intervals, identity `4-r_N`, `N_min`/`N_abs` minimality certificates, sector ceilings, rational sharpness witness, tuned threshold intervals, and corruption rejection: **PROVED / CERTIFIED** (exact finite algebra/rational interval arithmetic). Block-class no-go `X_1>c`: **PROVED** for the admissible block class at the `(1,1,1)` slice `beta=1`; it is not an actual-Wilson counterexample. Sector trace comparison uses an upper bound and is **CERTIFIED** as an upper-bound comparison only. Actual 4D SU(2) Wilson principal/post-AF moving-box `X_N(s)<=1/8192`, `(B_tun)`, `(P)`, Smith `E`, and mass gap: **OPEN**.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
