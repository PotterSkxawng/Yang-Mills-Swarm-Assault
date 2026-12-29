# Cross-Wave Opening Cards: Late Exact-Constant Verdicts for Lattice Yang-Mills Exploitation

**Scope:** source-locked exploitation briefs consolidating reports that landed late on 23 December 2026, together with independent verification of every quoted constant. No new mathematical theorem, proof, or counterexample is claimed here; every actual 4D SU(2) Wilson target (existence, uniqueness, mass gap, continuum, and Clay) remains `OPEN`. Model-class, finite-group, finite-torus, and external Lean/certificate results are labelled as such.

## What this report adds

A previous priority deck was frozen before a late cluster of reports landed. This report supplies seven concise exploitation cards for the late delta: six mathematical/technical cards plus one kill-and-replace register for inherited constants. Each card names the opening, the exact verified content, one concrete next move, a kill/refute test, and a scope guard. A deterministic pure-standard-library check suite (`source_locks.py`, transcript `source_locks.log`) independently re-derives all quoted numbers: **69 PASS / 0 FAIL**.

## Card 1 - Weighted coherence: late refutations and the open Wilson channel

- In the product-Gaussian straight-path testbed the sharp weighted-coherence constant is `K_W* = sup R_w = 2` (not attained at finite `n'`): the 8-edge two-shell star gives `R_w = 2n'/(n'+8) -> 2`, while `R_w <= 2n'/(n'+3) < 2`.
- Lemma L (`L <= 1/n'`) is false for `n' > 8`: `L = 2/(n'+8)`; at `n'=10`, `1/9 > 1/10`. The conditional `K_W = 1` claim is refuted.
- Corrected 4-star weighted value: `1044495/1572608` at `n'=4`; the old diagonal-only `1048591/1572608` overstates by `16/6143`. Collinear saturation is exact for `n' >= 3`, while at `n'=2` one has `R_coh = 24/11 = (3/11)n'^3`. Cross-`A` Gram `<W_{e,+},W_{ef,++}> = +1/8`; old seam orthogonality is an erratum.
- **Next move:** stop citing Lemma L or `K_W=1`; test the Wilson `chi_{1/2}`/`V_2` channel directly, or line-lock the first Gaussian-only step of the coherence proof. Actual-Wilson coherence remains `OPEN`.

## Card 2 - Cost-18 even-spin family changes the cost-20 series and Borel ledger

- A new cost-18 missing even-spin family consists of an all-half area-16 connected odd support `O` (`∂O = B0`) plus one even spin-1 face `Q` (`twoj=2`), `Q ∉ O`, with all four links of `Q` covered by `O`. There are **17,472** configurations in **326** orbits under the 64-element `B0` stabilizer; amplitudes are `1/24576` (384 configurations) and `1/32768` (17,088 configurations), giving `384/24576 + 17088/32768 = 275/512`.
- Corrected-partial series coefficients: `[β^18] E_c1 = -8019352517/547930452787200` and `[β^20] E_c1 = 264754504951/65751654334464000 = 4.026583173166303e-6`. The old partial `57453578057/21917218111488000`, the nine-missing correction `7075507289/3287582716723200`, and the new family `-9625/12884901888` recompose this value exactly.
- Borel `t=2` leading-log cumulative through cost 20: `K = 38,500,624` (`C_log = -38,500,624/π`), from old-support `33,016,720` + nine-missing `2,104,704` + new family `3,379,200` (`= 2*(275/512)*(2^16*3)*16`).
- Conditional thresholds if no further even-spin contributions occur: `β20 > 0` iff `A20 > -264754504951/62705664000 ≈ -4.222178477` (old `-2.748726721` is stale); Borel strict negativity iff `A20 > -2406289/2621440 ≈ -0.917926407` (old `-0.78718` is stale).
- **Errata:** old-support cost-20 completeness claims are valid only in the `∂S=B0` class; the earlier β18 value `-8580682517/547930452787200` and `K=10,477,264` omit the new family/cost-18 sector. **Next move:** flag any table citing the old values; complete the cost-18/20 even-spin enumeration and the area-20 all-half `A20/2^20` term. Scope: exact finite strong-coupling spin-network algebra on the `8^4` torus; actual Wilson stays `OPEN`.

## Card 3 - Repaired layered `BP_loc` rate and finite-group separator constants

- In the constrained pure-link layered sign-character model, crossing modes do not amplify the posterior factor. For every local real `f` supported in a box of side `<= M/2`, `E_{n'}(f) >= (1 - c_*) Var(f)` with `c_* = m^2 tanh^2(K_s atanh m)` and `K_s = M^2 - n'^2 >= 240`; hence the repaired rate is `ϖ_sup = 1 - m^2 tanh^2(K_s atanh m)`. At the legal minimal geometry `(b,n0,L0,M,n')=(2,2,8,16,4)` and `m=1/2`, `ϖ_sup = 1 - (1/4)((3^240-1)/(3^240+1))^2 = 3/4 + 3^240/(3^240+1)^2 = 0.75 + 3.0974e-115`. The inherited `15/16` rate remains withdrawn; the counterexample `1/10 > 1/16` stands.
- For every finite nonabelian group `G`, the commuting-tuple bounds are `κ_2 = N_3/|G| >= 8` (equality iff `S_3`) and `κ_3 = N_4/|G| >= 21` (equality iff `S_3`); for `G ≇ S_3`, `κ_2 >= 10` and `κ_3 >= 30`. The finite-group flat-refinement defect is `D_4 >= 15 ln 21 = 45.667836565851…` (`S_3`), `>= 15 ln 30 = 51.017960724932…` for `G ≇ S_3`, and `>= 45 ln 2 = 31.191623125198…` universally; `15 ln 21 / (2/137) = 3128.24680476…`.
- **Errata:** the "`κ_2(H)>=10` iff nonabelian and `H ≇ S_3`" classification is false - `C_4` is abelian yet `κ_2(C_4)=4^3/4=16 >= 10` (correct: `κ_2=4↔C_2`, `8↔S_3`, `9↔C_3`); displays `15 ln 30 = 51.0194…` and `15 ln 21 = 45.66783703` are wrong. **Next move:** use repaired `ϖ_sup` only in the layered class and `15 ln 21` only as a finite-group benchmark; do not re-import `15/16` or restricted-flat constants as Wilson evidence.

## Card 4 - Actual-Wilson raw-link gap collapse and the gauge-invariant open target

- On the actual 4D SU(2) Wilson Gibbs measure on every finite periodic `L^4` torus (`L >= 2`, all finite `β`), the continuous-time single-link heat-bath Glauber chain on raw links obeys `gap_ct(L,β) <= 4 E[V(x_eff)] <= 1`, with equality `gap_ct(L,0)=1`. Here `x_eff = (β/2)|s_e| <= 3β` (six staples, `|s_e|<=6`) and `V(x)=I_2(2x)/(2x I_1(2x)) <= min(1/4, 1/(2x))`, `V(0)=1/4`.
- At fixed `L`, `lim_{β→∞} gap_ct(L,β)=0` with `limsup_{β→∞} β·gap_ct(L,β) <= 2/3`. For random-scan, `gap_rs = gap_ct/(4L^4)` and `limsup β·gap_rs <= 1/(6L^4)`; `C_var = 1/gap_ct` grows at least as `(3/2)β`. The witness is `f(U)=Re Tr(U_e)/2`, with `Var_μ(f)=1/4` for all `β` because every link marginal is Haar, while its conditional variance is `V(x_eff)`.
- **Next move:** any gauge-invariant or gauge-fixed spectral-independence/Poincaré certificate must avoid raw-link coordinate test functions; the slow mode is pure gauge-orbit orientation. Construct a gauge-invariant test function (e.g. smeared `Re Tr U_p` or a block variable) and compute `D_ct/Var` at weak coupling, or prove a gauge-fixed inequality and state the gauge-fixing cost. A gauge-invariant `f` with `D_ct(f)/Var(f) = O(1/β)` would extend the collapse. Scope: finite torus, raw links, finite `β`; continuum/mass gap `OPEN`.

## Card 5 - Actual-Wilson single-link decimation does not close on Wilson form

- For the actual 4D SU(2) Wilson weight on a periodic torus `L >= 4` at `0 < |β| < ε`, integrating out one link produces a marginal that is not of single-plaquette Wilson form for any choice of constant and per-plaquette couplings. One link lies in `2(d-1)=6` plaquettes; `C(6,2)=15` unordered pairs generate distinct six-link loops `γ_pq = B_p B_q^{-1}` on the remaining links, and every remaining plaquette misses at least 4 of the 6 loop links, so its character Fourier support cannot overlap the six-link mode.
- Exact expansion with `x = β/2`: `c_0 = 1 + x^2/2 + x^4/12 + …`, `c_{1/2} = x + x^3/3 + …`, and `log W_β = 6 log c_0 + (β/2) Σ_{P∌g} χ_{1/2}(U_P) + (β^2/8) Σ_{p<q} χ_{1/2}(γ_pq) + O(β^4)`, since `(c_{1/2}/c_0)^2/2 = x^2/2 - x^4/6 + O(x^6)`. On `L=4`: `1536` plaquettes, `6` incident, `15` pairs, `1530` remaining. The `ε>0` is not explicit and no volume-uniformity is claimed.
- **Next move:** treat single-link Wilson closure as dead; do not re-derive. Unclaimed next questions: two-link or `2x2`-block decimation (enumerate new loop/multi-trace couplings), a finite non-Wilson coupling set that closes, or an explicit lower bound for `ε`. General-action RG with polymer/hardened actions is not obstructed. Scope: finite-torus actual Wilson lattice theorem at small coupling.

## Card 6 - Failing lemma `(UG-W)` and external imports that must stay conditional

- The constructive-QFT blueprint reduces the mass-gap chain to `(UG-W)`: along principal tuning `a_N=1/N`, `T_N=floor(Ns)`, one needs `Δ_{N,s}(β_N) = -N log(λ_1/λ_0) >= c > 0` for all large `N,s` (equivalently `γ_{N,s} >= c/N`). `(UG-W)` is `OPEN` for actual Wilson; together with `(E-OS)` it gives mass gap `>= c` by an abstract, `PROVED` cutoff-scaling theorem (chain conditional).
- Exact constants: `c=1/8192=2^-13`; `δ=e^c-1=1.2207776338377108e-4`; `a_*=log(1/δ)=9.010852311502157…`; `ε_c=log(1+δ^2)=1.490298020173…e-8`; `2c-1/4097=1/16781312`. Five weaker quantifier readings are killed: massless scalar `Δ_s=π/s→0`; `T=[[3/4,1/4],[1/4,3/4]]` with gap `log 2` (lattice-unit gap forces an ultralocal limit); fixed-`β` strong-coupling gaps are not principal tuning; one-box `X<=c` gives only `E_1>=a_*/s` which decays; the correct window is `p_N=1/(2N+1)` with `Δ_N=N log((2N+1)/(2N-1)) ∈ (1, 2N/(2N-1)] → 1`.
- **External Lean artifact (credit):** `anaxia-research/4Y-M` (MIT), commit `6cc48089cedaf719cde2911d0058bbf42b922460`: 106 Lean files, 23,086 lines, zero forbidden tokens after comment stripping; 693 `#print axioms` lines match `axioms.txt` (677 depend only on subsets of `{propext, Classical.choice, Quot.sound}`, 16 axiom-free). Exact rational replay confirms `starBound(1/3,1012,575769/500000)=A/15003/(575769/500000)^504`, `A=3855517133398885537833564700672`, is `< 1/28684` (2908-digit sides, 2906-digit margin), `6γq=2494999/2500000<1`, `x*=log(2/(1+e^{-1/14341}))=3.4864464384…e-5 > 1/28684`, `(32/63)^(13/2)/64<1/4160`, and `d_N=[25,34,44,54,63,73,112]` for `N=1..6,10`. **However**, `StarCert.certificate_third` is conditional on arbitrary `X,ψ` with hypotheses `hE3` and `hstar`, and is never instantiated for Wilson pressure; README statistics are stale (100 modules→104, 1591 theorems→1744 surface keywords, 20,200→23,086 total lines, 2749→3036 audited constants); local kernel replay is `OPEN` (external CI only). Accept only as a `PROVED-CONDITIONAL` component library and rational arithmetic; reject the "box certificate" as an unconditional input.
- **External certificate template (credit):** Yi Yu, *Certified bounds on the plaquette of 4D SU(3) lattice Yang-Mills at β=6*, Zenodo DOI `10.5281/zenodo.25530047` v10 (open access, AI+programs, no human review/Lean). The hand-proof transfer layer passes a line-locked audit (48/48; inherited certificate replay 244/0): `6` planes/site, `3` sites/plaquette, `18` sets/site, `μ(f_Φ)=-6P`, `36P` at `β=6`, `6(β'-6)P`, `||A_e||_1<=24/6=4`, and `K<=4 Σ_e |y_e ρ_e|` (not numerically evaluated). It is a fixed-spacing `SU(3)` plaquette bound; not `SU(2)`, existence, uniqueness, continuum, or mass gap.
- **Next move:** treat `(UG-W)` as the named analytic wall; in external-proof-claim triage, admit 4Y-M rational/finite lemmas and the certificate transfer architecture as templates only, never `hE3/hstar`, a Wilson pressure bound, or a `SU(3)` interval as actual-Wilson input.

## Card 7 - Kill-and-replace register for inherited constants

| Stale / withdrawn value | Corrected value | Action |
|---|---|---|
| `K_W=1` conditional; Lemma L `L<=1/n'` | `K_W*=2`; `L=2/(n'+8)` fails at `n'=10` (`1/9>1/10`) | delete Lemma-L/`K_W=1` citations |
| 4-star weighted `1048591/1572608` | `1044495/1572608`, difference `16/6143` | replace |
| layered `ϖ=15/16` | `ϖ_sup = 1 - m^2 tanh^2(K_s atanh m)`; at `K_s=240,m=1/2`: `3/4+3^240/(3^240+1)^2 = 0.75+3.097e-115` | model-class only; not Wilson |
| `15 ln 30 = 51.0194…`; `15 ln 21 = 45.66783703` | `51.01796072493233…`; `45.66783656585134…` | replace; fix `κ_2` "iff" |
| old-support cost-20 `[β^20]`, `K=33,016,720`, threshold `-2.748726721` | corrected-partial `[β^20]=264754504951/65751654334464000`, `K=38,500,624`, threshold `-4.222178477`; `[β^18]=-8019352517/547930452787200` | old-support-only; replace |
| cost-20 complete list `{A,B,C,D}` | erratum: valid only in old `∂S=B0` class; new cost-18 family `275/512` | flag |
| "mass gap ⇔ B_*"; improved H2 gap unconditional | `E ⇔ B_*(x)` only; baseline `m_* = 16varpi/(625 e^2 ell)`; improved `m_*^imp = varpi/(16 e^2 ell)` only if `n_k→∞` (ratio `256/625=0.4096`) | replace |
| generic factor-7 flux gap `8.9435/8.9444` | generic `log(1/q_*)=6.998509…`; orbit-3 `8.097121…`; sevenfold `8.944419…` | withdrawn; use actual degeneracy |
| `S1_5` as weakest/equivalent target | strictly stronger than `E`; counterexample `D=0.0145967633<2/137` while `θ(l0/32)/s_5=2^{31/32}=1.9571>1` | retire |
| trace obstruction dimension `2^(K+1)`; 4-atom loop measure minimal | minimal `d=K+1`; minimal atoms `r_N=ceil((N+1)/2)`; 3-atom `ν_3` gives `W_6=-1`; all-`K` Prouhet `ΔW_m=(-1)^m m! 2^{(2-m-m^2)/2}` | scope guards; model-class |
| `g` increasing on `[0,1]`; `(CB1)` X-form for all `ε_*` | increasing only on `[0,ln 2]`; repaired `(CB1-psi)/(CB1-X sharp)`; `ε_c=1.49029802017e-8`, `x_M=1.2204796621e-4` | fix consumer statements |
| 4Y-M README 100 modules / 1591 theorems / 20,200 lines / 2749 audited; "box certificate proved" | 104 modules / 106 files / 1744 theorem-lemma keywords / 23,086 lines / 3036 audited; `certificate_third` conditional on `hE3,hstar` | cite conditional only |
| Yi Yu as `SU(2)`/continuum/gap; Shoal PR #954 independent | not `SU(2)`/existence/continuum/gap; same-author rerun, not independent | scope guard |

## Consumer contract constants verified in passing

`q_max=C_*D_* = (1708/25)(2/137)=3416/3425`; `δ_10^max=(25/1708)(3416/3425)^1024 < 13/5000`; `δ_11^max < 1/8192 < 1/4097`; `x_*` is the unique root of `Φ_*(x)=2/137`, bracketed by `0.00271157 < x_* < 0.00271158` with 80-digit evaluation giving `x_*=0.00271157181831…` and `s_*=e^{x_*}-1=0.00271525145429…`; the rational certificate at `x_0=13/5000` satisfies `Φ_*(x_0)=0.0133898425346801 <= 0.014300116441… < 2/137`; `m_*/m_*^imp=256/625`; `q_*=0.0009132425171…` solves `2 ln(1+t)-ln(1+t^2)=1/548`.

## Reproducibility

`source_locks.py` is a deterministic pure Python 3 standard-library script (no file reads, no network; exact `Fraction`/big-integer arithmetic and 80-digit `Decimal` evaluation). It prints 69 PASS and 0 FAIL lines. It verifies quoted constants only; it does not replay the full proofs, enumerations, or Lean kernel builds of the cited sources.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
