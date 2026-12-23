# report (C10 Bridge/Consumer 2) - Cross-A sign-Gram audit, weighted coherence transport, and sharp M2 cost

**Scope.** Product-Gaussian 4D straight-path block-average coherence `R_coh(g)=||Σ_x w_x(g)||²/Σ_x||w_x(g)||²`; weighted coherence `(W)`; shelf/seam offsets; common-mode elimination; transport to `M2: κ≤K/n'^2`. All new algebra below is exact Hilbert-space/finite computation (pure-stdlib `Fraction` checks in `checks.py` → `checks.log`, 58 PASS / 0 FAIL). No claim is made about actual 4D SU(2) Wilson beyond the stated conditional reduction.

## 1. Exact cross-A Gram theorem (repairs the sign-Gram proof gap)

Let `α=(m_e)_{e∈S}` be a coarse Hermite multi-index, `q_e:=2^{-m_e}`, `Q_B:=∏_{e∈B}q_e`, `λ_e:=2^{-m_e/2}`, and for a cube `x` with cut set `A=C(x)∩S`, outside-half sign vector `σ∈{±}^A`,
`w_x(He_α)=W_{A,σ}(α)= (∏_{e∈A}λ_e He_{m_e}(u_{e,σ_e}))∏_{f∈S\A}He_{m_f}(c_f) - Q_A He_α(c)`
when `I(x)∩S=∅`, and `0` otherwise. Per-edge Hermite orthogonality (`E[He_m(u_σ)He_m(u_σ')]=δ_{σσ'}m!`, `E[He_m(u_σ)He_m(c)]=λ_e m!`, `E[He_m(c)He_m(c)]=m!`, `E[He_m(u_+)He_m(u_-)]=0`) gives, with `δ_{σ~σ'}:=1` iff the signs agree on `A∩A'`:

\[
\boxed{\ \langle W_{A,\sigma},W_{A',\sigma'}\rangle
=\alpha!\,Q_{A\cup A'}\bigl(\delta_{\sigma\sim\sigma'}-Q_{A\cap A'}\bigr)
=\alpha!\,Q_AQ_{A'}\Bigl(\frac{\delta_{\sigma\sim\sigma'}}{Q_{A\cap A'}}-1\Bigr).\ }
\]

**Derivation.** Write `W_{A,σ}=P_{A,σ}-C_A`. The four inner products are:
`⟨P_{A,σ},P_{A',σ'}⟩=α!Q_{A∪A'}δ_{σ~σ'}`;
`⟨P_{A,σ},C_{A'}⟩=⟨C_A,P_{A',σ'}⟩=⟨C_A,C_{A'}⟩=α!Q_{A∪A'}Q_{A∩A'}=α!Q_AQ_{A'}`.
Hence `⟨W,W'⟩=P-P - M - M + M = α!Q_{A∪A'}(δ-Q_{A∩A'})`. This reduces to the known same-`A` formula: diagonal `α!(Q_A-Q_A²)`, distinct signs `-α!Q_A²`, and adds the previously missing overlap term. In particular `A∩A'=∅` gives `δ=1,Q=1`, so disjoint seam blocks are orthogonal, but overlapping `A≠A'` are **not**.

**Positive-kernel decomposition.** The `P-P` kernel factors over edges: `⟨P_A,P_{A'}⟩/α!=⊗_e k(q_e)` on states `(0,+,−)`, with `k(q)=[[1,q,q],[q,q,0],[q,0,q]]`. Its eigenvalues are `q` and the roots of `[[1,√2q],[√2q,q]]`, so `k(q)≽0` for `0<q≤1/2` since `det=q(1-2q)≥0`. The `C` part is the rank-one PSD kernel `α!Q_AQ_{A'}`. Thus the full Gram is `K^+-K^-` with `K^+` product-PSD and `K^-` rank-one PSD. This is the correct starting point for any all-chaos bound; the report sign-Gram argument dropped the `A∩A'≠∅` terms.

## 2. Decisive counterexample to `A`-seam orthogonality; status of sharp C=1

Take `α=(1,1)` on two coarse paths `e,f`, `A={e},σ=+`, `A'={e,f},σ'=(+,+)`. Then `q_e=q_f=1/2`, `Q_A=Q_{A'}=1/4`, `Q_{A∪A'}=1/4`, `Q_{A∩A'}=1/4`, so

\[
\langle W_{e,+},W_{ef,++}\rangle=\tfrac14(1-\tfrac14)=\tfrac18>0,
\]

while disjoint supports give `0`, and same-`A` distinct signs give `-1/16`. This confirms earlier working reports against report/117/earlier working reports: the claim "`A≠A'` seam blocks are orthogonal" is false, so the published full-chaos `C=1` proof has a real gap. Consequently the product-Gaussian sharp constant is **not** settled by that proof; valid bounds are `1≤C_*≤2` (equality `R=n'^3` for collinear adjacent pairs at `n'≥4`, and the elementary monomial-support bound `R≤2n'^3`). Exact finite enumeration finds no `R>n'^3` in the clusters tested; the table gives exact `R/n'^3` values (all `<1` unless exact equality):

| geometry (base-in-cube) | `n'` | multi-index | exact `R/n'^3` |
|---|---:|---|---:|
| single edge | 4 | `(2)` | `2/3` |
| perpendicular star pair | 2 | `(2,2)` | `367/414` |
| perpendicular star pair | 2 | `(3,3)` | `3583/3710` |
| perpendicular star pair | 2 | `(4,4)` | `30847/31230` |
| perpendicular star pair | 2 | `(5,5)` | `254719/255998` |
| 3-edge star | 2 | `(3,3,3)` | `125021/125300` |
| 3-edge star | 2 | `(4,4,4)` | `15727957/15734100` |
| 3-edge star | 2 | `(5,5,5)` | `1560289279/1560412156` |
| collinear adjacent pair | 4 | `(1,1),(2,2),(3,3)` | `1` exactly |

Thus the exact arithmetic certifies the cross-A coupling and locates the open lemma precisely: a PSD/row-sum bound for the full Gram `α!Q_AQ_A'(δ/Q_{A∩A'}-1)` integrated against the geometric counts `N(A,σ)` (with the interior-exclusion `I(x)∩S≠∅` setting `w_x=0`). Pattern evidence (star ratios increasing to 1 as degrees grow) is consistent with `C_*=1`, but no proof is claimed.

## 3. Weighted coherence ↔ M2: exact transport theorem and sharp constant

Let `T=n'^{-4}Σ_x R_x=[[A,C],[C*,D]]` with `A,D≻0`, `\kappa:=||A^{-1/2}CD^{-1}C^*A^{-1/2}||`, `\mathcal{W}:=||A^{-1/2}CC^*A^{-1/2}||=\sup_g ||C^*g||²/A(g)`, `τ:=||D||`, `α_D:=||D^{-1}||`, `c_0:=|Λ|/n'^4`. Then the sharp sandwich (re-derived and checked) is

\[
\tau^{-1}\mathcal{W}\ \le\ \kappa\ \le\ \alpha_D\mathcal{W},\qquad \mathcal{W}\le\tau\le c_0,\qquad \kappa\le1,\qquad \alpha_D\le\alpha:=||T^{-1/2}PT^{-1/2}||.
\]

Both factors are sharp on scalar blocks: S1 `T=[[1,1/n'],[1/n',2/n'^2]]` has `\mathcal{W}=1/n'^2` (`(W)_1`) and `\kappa=1/2` (M2 fails); S2 `T=[[1,1],[1,n'^2]]` has `\kappa=1/n'^2` (M2 holds) and `\mathcal{W}=1` (`(W)_K` fails for `K<n'^2`). Hence `(W)_K ⇔ M2` only up to the fibre factors `(α_D,τ)`; the sharp transport cost is `\kappa≤α_D\mathcal{W}`, and on fixed-aspect legal tori `τ≤c_0` gives the reverse `\mathcal{W}≤c_0κ`.

**Coherence-to-M2 factorization.** With `L(g):=D_coh(g)/(n'^4A(g))∈[0,1]` (`D_coh=Σ_x||w_x||²`, `D_coh≤n'^4A`), `\mathcal{W}(g)=R_coh(g)L(g)/n'^4`. Therefore uniform `R_coh≤C_R n'^3` and `L≤C_L/n'` imply `\mathcal{W}≤C_RC_L/n'^2` and

\[
\boxed{\ \kappa\le \alpha_D C_R C_L/n'^2.\ }
\]

Sharp Wilson benchmark: the `V_2` flat-face channel has `R_coh^{(2)}=n'^2(2n'^2-2n'+1)/(2n'-1)<n'^3→n'^3`, `A_0=(n'+1)(n'+3)/n'^2→1`, so `N_2/(n'^6A_0)=q_2=(2n'^2-2n'+1)/(128(n'+1)(n'+3))↑1/64`; equivalently `\mathcal{W}^{(2)}∼1/(64n'^2)`. Thus `K_M2≥1/64` (when `α_D=1`) is the sharp V2 constant; product-Gaussian quadratic trial `g=c²−1` has `R_coh=(2/3)n'^3`, `L=3/(4(2n'+1))`, `\mathcal{W}=1/(2n'(2n'+1))`, `κ=1/(2n'+1)^2`, `n'^2κ→1/4`, giving `(C_R,C_L)=(2/3,3/8)` and `K=1/4`.

**Seam offsets and common-mode elimination.** Closed-link 16-offset overlap row sum is `W_actual(n')=64n'^3−216n'^2+248n'−97` (`47,1535,7439,20831` at `n'=2,4,6,8`), with per-offset sum `16R_w=64n'^3−288n'^2+448n'−240≤64n'^3`, `R_w=(n'−1)^4−(n'−2)^4=4n'^3−18n'^2+28n'−15`; the raw union `(2n'−1)^4−(2n'−4)^4` gives `2145` at `n'=4` and is not the fixed-cube row sum. The dense reflection-positive all-to-all Gaussian (covariance `I+ aJ/N`) has exact constant-sector `κ(ρ,a)=a²(1−ρ)²(1+2a)/[(1+a(2−ρ))(1+a(2−ρ)+2a²(1−ρ))]`, with `κ(1/16,1)=675/3619`, `\mathcal{W}=675/69184`, `R_coh∼(45/47)L^4=Θ(n'^4)` (and `κ(1/16,a)→15/31` as `a→∞`); it refutes any universal `O(n'^3)`/M2 from positivity, RP and bounded covariance alone, and isolates pathwise independence/common-mode elimination as the missing Wilson input. Local finite-range Gaussian testbeds (report) pass `κ=O(n'^{-2})` numerically; a local finite-range non-Wilson Gibbs counterexample remains open.

## 4. Consumer bridge and missing lemmas

- mass-gap routeI/SDPI consumer: conditional on `(W)_K` uniformly with `α_D≤α_0`, `κ_j≤α_0K/(4n_{j-1}²)≤(\alpha_0K/4)/n_{j-1}` feeds fixed-margin Gram closure with `K_1=α_0K/4` (exact algebra; report optimized margin `K_1*=n_0(1−a)²/[4(1+a)]`).
- Remaining exact missing inputs for actual Wilson: (i) a valid proof (or counterexample) for the product-Gaussian all-chaos constant `C_*∈[1,2]` using full cross-A Gram; (ii) an all-`g`/all-order Wilson coherence or direct `(W)` bound with uniform fibre factors `(α_D,τ)`; (iii) seam-orthogonality/common-mode elimination for Wilson. None follows from toy/model results.
- Internal lineage credited: report/115/117/130/134/196/356/360/363/376/175 and report seam/coherence sources, quoted as data and independently re-derived where used. External context only (no 4D input): Donaldson-? none used as proof; Shoal `shoal/yang-mills-mass-gap` issues #8/#11; October 2026 package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0); Alpöge-Sussman (cite only, no licence); Piazza-Shen arXiv:2610.35286; Francescato Hexagon 2612.00919v3/2612.03348v2 (CC-BY-4.0); no unlicensed files copied.

## 5. Label ledger

| Claim | Label |
|---|---|
| Exact cross-A Gram formula; `K^+` product-PSD decomposition; disjoint-support orthogonality; `A≠A'` overlap nonzero (`1/8` at `α=(1,1)`) | `PROVED` |
| Refutation of report/117/report/360 "`A≠A'` orthogonal" step | `COUNTEREXAMPLE` |
| Product-Gaussian all-chaos sharp `C=1`; exact value of `C_*∈[1,2]` | `OPEN` (published proof gap; `2n'^3` valid) |
| Exact finite cluster ratios in table (including collinear equality `1`) | `PROVED` finite exact computation |
| `τ^{-1}\mathcal{W}≤κ≤α_D\mathcal{W}`; `κ≤α_D C_RC_L/n'^2`; S1/S2 sharpness; V2 `q_2→1/64`; seam polynomials; RP `κ=675/3619` | `PROVED` algebra/exact |
| Actual 4D SU(2) Wilson `R_coh≤Cn'^3`, `(W)`, M2, `(SO)/(CM)` | `OPEN` |
| Optimized R9 margin / Cor.102 transport with Wilson hypotheses | `PROVED-CONDITIONAL` |

**Bottom line.** The cross-A Gram formula closes the audit opened by report: the old sign-Gram proof of `C=1` is invalid because overlapping `A`-blocks have positive Gram entries (exact `1/8`), while a correct PSD decomposition and exact small-cluster computations locate the remaining all-chaos lemma without finding any counterexample to `C_*=1`. Weighted coherence and M2 are sharply locked by `κ≤α_D\mathcal{W}` with sharp fibre constants, giving the exact transport `κ≤α_D C_RC_L/n'^2` and the sharp Wilson `V_2` constant `1/64`; actual Wilson remains open.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
