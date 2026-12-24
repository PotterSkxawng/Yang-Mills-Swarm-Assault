# F1 Core Formalization and Reproducibility Certificate: Channel/Subtraction, Density Floor, and Weight-6 Selection

## Integrator card

- **Exact claims / labels.**
  1. `PROVED` (self-contained Lean 4 core, Init + Init.Omega only, no `sorry`, no custom axioms): scaled channel-exponent threshold `sigma(w,d;kappa,theta)<2 iff w+theta>5 and d+theta>5+kappa`; worst-channel threshold after subtracting `d<=m` is `w+theta>5 and m+theta>4+kappa`; fixed `m=5` margin `1+kappa` and `sigma<2 iff kappa<1`; adaptive minimal cutoff `m_min=floor(kappa)+5` with scaled margin `B+(K % B)` (`sigma=1+frac(kappa)`); exact finite geometric identity `(q-1) sum_{j<n} q^j + 1 = q^n`; finite cap-1 lower bound `q^{N-1} <= sum_{j<N} q^{N-1-j} e_j b_j` for `e_j,b_j>=1`; weighted pointwise-domination atom bound and finite floor criterion; plaquette-count arithmetic `24(n+1)^4 <= 384 n^4` (`n>=1`) and `2*384=768`; exact cross-multiplied integer encodings of rational seed constants.
  2. `PROVED` (exact-integer Python certificate, 21 PASS / 0 FAIL): independent enumeration of all 384 signed permutation matrices yields B4 dimensions, order-zero selection `Hom(R4 x V4,V6big)=0`, `Hom(R4 x V4,V5)=53`, ambient first-order table `Hom(Sym^m R4 x R4 x V4,V6big)=(0,1373,0,6841,0,19142,0)` for `m=0..6`, companion `Hom(Sym^m R4 x R4,V5)=(3,0,26,0,89,0)`, actual-weight-6 lower-bound repair `Hom(S1,1)=3` (`S1=R4 x R4 x V4`) with nonzero invariant scalar `C_6(F_0)=6` under all 384 elements, hence actual `dim Hom(S1,V6)>=3`; raw-factor identity grid.
- **Scope.** Finite/rational/algebraic/kinematic core only. No actual 4D SU(2) Wilson theorem is proved or refuted: actual-Wilson `(I1)`/density floor, extended OPE with exact coincident `d_C<=5` subtraction, `(I2)`, `E`/Hyp. 10.16, Ward/F3, scalar Wightman reconstruction, frame `E1`, and mass gap remain `OPEN`. The ambient multiplicity `1373` is not the actual `V_6` multiplicity; only `dim Hom(S1,V6)>=3` is claimed and exact actual multiplicity remains `OPEN` (honors the campaign erratum repairing the ambient-to-actual inference).
- **Constants.** `sigma_scaled = max(7B-wB-T, 7B-dB+K-T)` for `kappa=K/B`, `theta=T/B`; worst after cutoff `m`: `max(7B-wB-T, 6B-mB+K-T)`; `m_min=K/B+5` (floor integer division); `sigma(m_min)=B+(K mod B)` at `w=7,theta=0`; fixed `m=5`: `B+K`; `24(n+1)^4 <= 384 n^4` gives exponent `768`; `1708/25 * 2/137 = 3416/3425`, `3/274+1/274=2/137`, `1-3416/3425=9/3425`.
- **Files.** `research/F1_CORE_FORMALIZATION_CERTIFICATE.md` (this report); `lean/YM/F1Core/Core.lean` (Lean core); `research/checks/B4_weight6_certificate.py` + log (384-element exact certificate); `research/checks/core_certificate.py` + log (companion exact-arithmetic grid certificate).
- **One-line public summary.** Machine-checked finite/rational core and an exact 384-element B4 certificate for the channel/subtraction, density-floor, and weight-6 selection chain.
- **Opening exploited.** Prior campaign synthesis and its seed reports: exact channel sums and adaptive window; weighted norm dictionary, finite-volume density, channel margin and minimal subtraction; B4 weight-6 representation table and erratum; scale-adaptive/tower floor criteria and seed constants; plus the campaign final dossier repair of the ambient-to-actual multiplicity inference.
- **Ledger item moved.** Channel/subtraction theorem, minimal/adaptive subtraction, B4 weight-6 selection and finite floor/cap/core formalization.

## 1. Lean 4 core

File `lean/YM/F1Core/Core.lean` is self-contained (`import Init` + `import Init.Omega`; no Mathlib, no custom axioms, no `sorry`, no `native_decide`). It formalizes:

1. **Channel and subtraction algebra (scaled rational form).** For a common positive denominator `B` with rational `kappa=K/B`, `theta=T/B`, define `sigmaScaled B w d K T = imax (7B-wB-T) (7B-dB+K-T)` and `sigmaWorstScaled B w m K T = imax (7B-wB-T) (6B-mB+K-T)`. Theorems `sigmaScaled_lt_two_iff` and `sigmaWorst_lt_two_iff` prove the exact threshold equivalences: single channel `sigma<2 iff w+theta>5 and d+theta>5+kappa`; worst remaining channel after subtracting `d<=m` satisfies `sigma_worst<2 iff w+theta>5 and m+theta>4+kappa`. `fixed_m5_margin` and `fixed_m5_lt_two_iff` prove `sigma=1+kappa` and `sigma<2 iff kappa<1` at fixed `m=5,w=7,theta=0`.
2. **Adaptive minimal cutoff.** With `kappa=K/B>=0`, `mMin B K = K/B+5` (natural floor division). `mMin_is_min` proves it is the least natural `m` satisfying `4B+K < mB`; `adaptive_margin` proves the scaled worst margin at `mMin` is exactly `B + (K mod B)`, i.e. `sigma = 1 + frac(kappa) in [1,2)`.
3. **Exact geometric sums and cap-1 obstruction.** `psum q n = sum_{j=0}^{n-1} q^j`; `geom_identity` proves `(q-1)*psum q n + 1 = q^n` for `q>=1`. For the deterministic channel profile `wsum q e b N = sum_{j=0}^{N-1} q^{N-1-j} e_j b_j`, `wsum_lower_pow` proves `q^{N-1} <= wsum q e b N` whenever every `e_j>=1` and `b_j>=1`; scaling by `q^{N-1}` yields the cap-1 lower bound `>=1` for every `N>=1`, so no cap-1 weight profile can make an unremoved `d<=5` channel decay to zero.
4. **Density-floor/weighted plain bound.** `wpd_atom_bound` proves the atom inequality `w_A S_A <= C p_A L1` under `w_A <= C p_A` and `S_A <= L1`; `floor_criterion_atom` proves existence of an admissible weight with floor `f` at an atom iff `f <= C p`.
5. **Finite-volume plaquette-count arithmetic.** `plaquette_count_arith` proves `24(n+1)^4 <= 384 n^4` for `n>=1`; `density_exponent_arith` proves `2*(384 n^4)=768 n^4`.
6. **Seed rational constants.** `seed_product`, `seed_sum`, `seed_gap` are kernel-checked by `decide` in cross-multiplied natural-number form (`1708*2*3425 = 3416*(25*137)`, `(3+1)*137 = 2*274`, `3425-3416=9`).

### Compilation and axiom audit

Compiled with the pinned Lean 4.37.0-rc2 toolchain (core Init only, no Mathlib) via the bounded light-slot queue: **exit 0**. The only warnings are two deprecation hints (`if_pos`/`if_neg`) and two unused-hypothesis linter notes (`hB`). `#print axioms` results (`lean_compile.log`):

- no axioms: `wpd_atom_bound`, `floor_criterion_atom`, `seed_product`, `seed_sum`, `seed_gap`;
- only `propext`: `imax_eq_right`, `geom_identity`, `density_exponent_arith`;
- only standard axioms `propext`, `Classical.choice`, `Quot.sound`: all remaining exported theorems (`imax_lt_iff`, `sigmaScaled_lt_two_iff`, `sigmaWorst_lt_two_iff`, `fixed_m5_margin`, `fixed_m5_lt_two_iff`, `mMin_is_min`, `adaptive_margin`, `wsum_lower_pow`, `plaquette_count_arith`).

No `sorry`, no custom `axiom`, no `native_decide`. The file is compiled as a standalone core file without writing to the shared Lean library tree.

## 2. Exact B4 weight-6 and selection certificate

`B4_weight6_certificate.py` independently builds all 384 signed permutation matrices and computes exact integer characters from traces `tr(g^k)`, `k=1..12`, using:
`chi_{Lambda^2}=(p1^2-p2)/2`, `chi_{Lambda^3 R4}=(p1^3-3p1p2+2p3)/6`, `chi_DF=p1 chi_{Lambda^2}-chi_{Lambda^3 R4}`, `chi_V4=(chi_{Lambda^2}^2+chi_{Lambda^2}(g^2))/2`, `chi_V5=chi_{Lambda^2} chi_DF`, `chi_{Lambda^3(Lambda^2)}=(chi_{Lambda^2}^3-3 chi_{Lambda^2} chi_{Lambda^2}(g^2)+2 chi_{Lambda^2}(g^3))/6`, `chi_V6big=chi_{Lambda^3(Lambda^2)}+chi_{Lambda^2} chi_{Sym^2 R4} chi_{Lambda^2}+chi_DF^2` (dimension `20+360+400=780`), and Newton complete homogeneous `h_m` for `Sym^m R4` (`m<=6`).

Certified output (`B4_weight6_certificate.log`, **TOTAL PASS=21 FAIL=0**):

| Quantity | Exact value |
|---|---:|
| `dim R4, Lambda^2 R4, Lambda^3 R4, DF, V4, V5, V6big` | `4, 6, 4, 20, 21, 120, 780` |
| `Hom_{B4}(R4 x V4, V6big)` | `0` |
| `Hom_{B4}(R4 x V4, V5)` | `53` |
| `Hom_{B4}(R4 x V4, Lambda^2)` / `Hom(R4 x V4,V4)` | `0` / `0` |
| ambient `Hom(Sym^m R4 x R4 x V4,V6big)`, `m=0..6` | `(0,1373,0,6841,0,19142,0)` |
| companion `Hom(Sym^m R4 x R4,V5)`, `m=0..5` | `(3,0,26,0,89,0)` |
| `Hom(S1,1)`, `S1=R4 x R4 x V4` | `3` |
| `C_6(F0)=sum <F_{mu nu} x F_{nu rho},F_{rho mu}>` | `6` |
| `C_6` invariant under all 384 signed permutations | `true` |
| raw-factor grid `L*sum_{j<N}L^j = sum_{k=1}^N L^k` | `true` |

Statement-fidelity note: the certificate labels `1373` as the **ambient** `V6big` multiplicity only. The actual first-order lower bound `dim Hom_{B4}(S1,V6)>=3` follows from `Hom(S1,1)=3` composed with the nonzero invariant scalar `C_6 in V6`; the exact actual `V6` multiplicity beyond `>=3` is `OPEN`. This matches the campaign erratum and does not repeat the invalid ambient-to-actual inference.

## 3. Statement-fidelity audit and limitations

| Seed claim / target | Formal coverage here | Audit verdict |
|---|---|---|
| `sigma(w,d;kappa,theta)` and `sigma_worst<2` thresholds | Lean scaled-integer exact equivalence, arbitrary integer `w,d,m,K,T`, `B>0` | faithful for rational `kappa,theta`; no analytic assumption |
| minimal subtraction `m_min=floor(4+kappa)+1`, adaptive margin `1+frac kappa` | Lean `mMin` minimality and exact scaled margin at `w=7,theta=0`; Python grid certificate | faithful algebra; actual channel subtraction remains `OPEN` |
| fixed `m=5`, `sigma=1+kappa`, threshold `kappa<1` | Lean `fixed_m5_margin`, `fixed_m5_lt_two_iff` | faithful algebra |
| exact log-power channel sums (Eulerian/Faulhaber, `P>=0`) | Lean covers `P=0` geometric identity only; no log/polynomial sums formalized | partial: log-power refinement remains text/Python seed, not claimed in Lean |
| cap-1 impossibility | Lean finite lower bound `wsum>=q^{N-1}` for all `N`, arbitrary `e_j,b_j>=1`; Python finite grid | finite core `PROVED`; analytic "cannot decay to zero" limit is elementary text, not formalized in core Lean (no real analysis) |
| weighted norm dictionary / WPD | Lean atom bound and finite floor criterion; full `L^1->L^q` norm formula and `m=k^2` counterexample not formalized in Lean | partial: core atom/floor inequality `PROVED`; full norm dictionary not claimed |
| finite-volume density bound | Lean arithmetic count `N_P<=384 n^4` and exponent `768`; Haar/finite-config density algebra not formalized | arithmetic component `PROVED`; analytic measure bound is seed result, not re-proved in Lean |
| B4 weight-6 selection and first-order table | Python exact 384-element enumeration, 21/0 | `PROVED` finite representation arithmetic; actual `V6` multiplicity beyond `>=3` `OPEN` |
| seed constants `C_*=1708/25, s_*=2/137, C_*s_*=3416/3425` | Lean rational arithmetic and Python `Fraction` check | `PROVED` arithmetic; analytic seed remains `OPEN` |

No toy/finite/kinematic result is presented as an actual 4D SU(2) Wilson proof. All actual-Wilson inputs remain `OPEN`.

## 4. Reproducibility

- Lean check (light core, no Mathlib): pinned toolchain `lean` compiled `Core.lean` with **exit 0**; `lean_compile.log` records the compile output and `#print axioms` audit (only `propext`, `Classical.choice`, `Quot.sound`; several theorems axiom-free).
- Python B4 certificate: `python3 B4_weight6_certificate.py` (pure stdlib, deterministic, no file reads) → `TOTAL PASS=21 FAIL=0`.
- Python companion core certificate: `python3 core_certificate.py` (pure stdlib `fractions`, deterministic, no file reads) → exact grid checks for channel thresholds, adaptive cutoff, geometric identity, cap-1 bound, WPD/floor, plaquette arithmetic, seed rational identities.

## 5. Final status

- `PROVED` finite/rational/algebraic core (Lean and exact certificates): channel threshold algebra, fixed/adaptive subtraction margins, geometric identity, finite cap-1 lower bound, WPD atom/floor criterion, plaquette-count arithmetic, seed rational identities, B4 weight-6 tables and actual lower bound `>=3`.
- `OPEN`: actual 4D SU(2) Wilson `(I1)`, extended OPE/exact coincident subtraction, finite-`kappa` floor, `(I2)`, `E`, Ward/F3, scalar Wightman reconstruction, frame `E1`, seed `D_N<=2/137`, mass gap; exact actual `V6` first-order multiplicity beyond `>=3`; Clay problem.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
