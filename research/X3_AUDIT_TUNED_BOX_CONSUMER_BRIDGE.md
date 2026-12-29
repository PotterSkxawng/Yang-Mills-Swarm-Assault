# Independent audit of the tuned-box / principal-box consumer bridge: conventions, corrected single-link weights, floor sharpness, and scope firewall

**Public report - independent adversarial audit.** All actual 4D SU(2) Wilson target statements (tuned-box/principal-box threshold, Smith-E equivalence, mass gap, block-averaging bounds, local bound, Clay) remain **OPEN**. This note audits the finite algebra, constants, quantifiers and consumer wording used to bridge the transfer-limit layer to those targets; it proves no continuum or actual-Wilson theorem and constructs no actual-Wilson counterexample.

## 1. Representation convention and the exact low-sector multiplicity table

In the seed convention a link label `n` is `n=2j`, i.e. spin `n/2` with dimension `n+1` and character eigenvalue `c_n(β)=2I_{n+1}(β)/β`. SU(2) tensor products therefore step by 2 in `n`:
`V_{n/2}⊗V_{m/2} = ⊕_{k=|n−m|, step 2}^{n+m} V_{k/2}`.

For the `(1,1,1)` one-site spatial torus and `n_i≤1`, exact invariant tensor counting gives per-ordered-sector dimensions `m(000)=1`, `m(100)=1`, `m(110)=2`, `m(111)=5`. With permutation multiplicities `1,3,3,1`, the weight multiplicities are **`1,3,6,5` = 15 states**. A proposed `1,3,9,15` = 28-state table is inconsistent: it pairs a spin-1 step-1 tensor rule with the `I_{n+1}` weights. That table is withdrawn/retracted; the 15-state table and the corresponding `(110):2, (111):5` block dimensions are correct.

## 2. Corrected single-link weights, class envelope and two-sided class test

The single-link Peter-Weyl block `End(V_{n/2})` has dimension `(n+1)^2`, not `(2n+1)^2`. Thus `S_T=Σ_{n≥0}(n+1)^2 r_n^T` with `r_n=I_{n+1}(1)/I_1(1)`, and `A_T=e^{-6T}(S_T^3−1)` is a full-space upper bound on the gauge-invariant class exponent. Exact rational/Bessel enclosures give:

| `T` | corrected `S_T` | corrected `A_T=e^{-6T}(S_T^3−1)` | `A_T/δ` |
|---:|---:|---:|---:|
| 1 | `2.404881926` | `3.1998e-2` | `~262` |
| 2 | `1.245000694` | `5.712793e-6` | `0.04680` |
| 3 | `1.055974999` | `2.703321e-9` | `2.214e-5` |

Here `δ=e^{1/8192}−1=1.220777633837710765...e-4`. The corrected exact gauge-invariant class envelope at `β=1` is `29.997δ > δ` (`T=1`), `0.01006093δ < δ` (`T=2`), `5.35575e-6δ < δ` (`T=3`). Hence the relaxed two-sided class infimum remains above `c=1/8192` at `T=1` and strictly below `c` at `T=2,3`; the envelope-only route cannot certify the tuned-box ceiling at `T≥2` or on the principal box. This is a statement about the relaxed class, not about actual Wilson `X_T`.

The low-sector sum `Q=1+3r+6r^2+5r^3∈(2.13602683409403,2.13602683409405)` (`r=I_2(1)/I_1(1)`) is unchanged and yields the valid actual-Wilson fixed-slice lower bound `X_1>23.0356c>c` on the non-principal `(1,1,1)` slice at `β=1`; low-sector class ratio is `e^{-6}Q_1≈23.0667δ>δ`. The old `(2n+1)^2` values (`4.423925318`, `1.558870650`, `1.126231900`, `A_2=1.713115041e-5`, `A_3=6.526208e-9`) are conservative overcounts only, not exact constants.

## 3. Floor correction to the Laplace-Stieltjes shell sharpness theorem

The energy-shell identity `M_eff=m_1+s_N∫_0^∞ e^{-s_N u}G(u)du` is exact for every finite positive transfer spectrum (`G` is integer-valued). The majorant inequality `G≤H ⇒ M_eff≤m_1+s_N∫e^{-s_N u}H(u)du` is valid for all nondecreasing right-continuous `H≥0`. However, sharpness for arbitrary real-valued `H` is false: for `H(u)=u/(2(1+u))`, `0<H<1/2` for all `u≥0`, so every integer-valued `G≤H` is `G≡0` and `M_eff=m_1`, while `s_N∫e^{-s_N u}H(u)du>0`. Since `G≤H ⇔ G≤⌊H⌋`, the exact sharp constant over counting functions is `m_1+s_N∫e^{-s_N u}⌊H(u)⌋du` (floor, not ceiling), attained by atomic spectra in the limit. Polynomial/exponential sharpness remains valid for additive constant `C=0` or integer `C≥0`; real non-integer `C` loses its fractional part. Two further inherited repairs: `limsup m_{1,N}≤m_*` only gives eventual `m_{1,N}≤m_*+ε` (strengthen or absorb `ε=ρ/2`), and the normalized-spectrum domain for `q_T=a_*+logB−ρ` requires `0<ρ<a_*+logB`.

## 4. Quantifiers, source fidelity and consumer scope firewall

- **Tuned-box quantifier.** The official tuned-box assertion is the fixed-parameter form `∃t0>0, N0, ∀N≥N0: X_N(t0)≤c` (with `T_N=floor(N t0)`/pinned boxes), or equivalently the uniform shell bound `(FL_shell)`. A weaker-looking reformulation `∃t0>0,N0∀N≥N0∃T0∈[3,Nt0]: X(T0)≤c` is strictly weaker on arbitrary sequences (the abstract sequence `X(3)=0`, `X(T≠3)=1` satisfies it for every `t0>0` while the fixed-`s` form fails everywhere). Its use to reach a fixed-parameter sequence requires the quoted pinning inequality; the pinning input must be named explicitly. Consumer cards must not label the `T0(N)` version as the official definition without that input.
- **Exact side versus floor side.** Literal fixed-side Smith `E` requires exact time extent `T1=N t1`; the floor side `floor(N t1)` produces moving boxes (`floor(Nt1)/N<t1` at odd `N`) and requires a separate floor-smoothing input (OPEN).
- **Dyadic threshold window.** `c=1/8192` lies between `delta_11^max=6.686121378372e-5` and `delta_10^max=9.892662648327e-4`; `c` is **not** in `[delta_10^max,x_*]`. The forward dilation reaching `c` is `j=11`, with equivalence window `[delta_11^max,x_*]`, where `x_*=2.711571818314...e-3` is the unique root `Phi_*(x)=2/137`, `Phi_*(c)=2.7942523523224949e-5<2/137`. Also `R_*=-2log(64x_*)/log(63/32)=5.17079056...` (the printed plus-sign expression is negative); `L=(1/2)log(63/32)=0.338699411795903...`; `g(R)` table entries `g(6)=0.048222254151`, `g(20)=0.252686009318`, `g(64)=0.311823395446`, `g(128)=0.325261403622` satisfy `g(R)<L` and increase to `L`.
- **No forbidden implications.** `X≤c` does not imply `(H2)_diag`, all-tori `(H1)`, `BP_loc`, a diagonal limit/nontriviality, or regularity; neither `(H2)` nor `BP_loc` implies `X≤c` or `E`. Separators: a pure-link flat-refinement model has `(H2)` and `BP_loc(n,1)` while `X=3log2=2.07944>2>c`; an i.i.d. massless scalar time-slice model has `X=0` while `BP_loc` fails. Wall-I (`X≤c/E`) and Wall-II (`(H2)/H1/BP_loc`) are independent; conditional Wall-II gap statements require Def.-44 existence/nontriviality and uniform regularity separately.
- **Shortest proof chain.** The repaired consumer graph has unique minimal existence bundle `B_ex={BALABAN_B1_B3,R47,I2_STRESS,E_WILSON,AN_FRAME,SD_FRAME,WARD_FRAME,SHARP_TIME}` (8 leaves, 7 if the printed Balaban package is accepted), one minimal `CLAY_SU2` bundle with 8 singleton cuts, one `CLAY_ALL_G` bundle of size 9, and unchanged numerical gap subgraph (7 bundles/18 cuts); `I1_OPE` only feeds the OPE word. All 8 leaves remain OPEN for actual Wilson. `E→mass gap` is conditional on the quoted Smith chain (Lemma 10.75/Prop. 10.76/Hyp. 10.16 and existence/Wightman inputs), not an unconditional theorem.
- **Missing hypotheses named.** The consumer register names `M1` actual-Wilson tuned-box/`(FL_princ)`, `M2` trajectory/side matching, exact admissible side and pinning, `M3` pinned-box `(B_*)`, `M4` principal spectral/thermodynamic convergence `(P)_s/(CTL)_s`, `M5` quoted Smith/OS chain, `M6` uniform shell majorant/effective multiplicity (`(D2)` / `(W,M')`), `M7` uniform rescaled edge margin (`(D1)/(G)`), and `M8` Wall-II inputs. All remain OPEN.

## 5. Verification and limitations

The audit includes a deterministic pure-stdlib Python checker (`checks.py`; exact rational Taylor/Bessel enclosures for all load-bearing inequalities, high-precision decimal only for printed table cross-checks) covering constants, the corrected multiplicity/convention table, corrected `S_T/A_T/GI` envelope, floor-defect counterexample, shell duality, no-go constants, quantifier/floor witnesses, a 12-arrow forbidden-edge firewall, bundle/cut enumeration, and corruption controls; the recorded run is `77 PASS / 0 FAIL`, exit 0. Findings are scoped to exact finite algebra, abstract positive-transfer operators, finite consumer-graph logic and source audit; no actual 4D SU(2) Wilson existence, mass-gap, tuned-box, block-averaging, local-bound or Clay statement is proved or refuted.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
