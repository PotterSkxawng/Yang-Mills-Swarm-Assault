# Finite algebraic no-gos for alternate-framework Yang-Mills bootstraps: a kernel-checked core

**Scope.** This note records exact finite and model-class results about alternate-framework routes to 4D SU(2) Wilson lattice gauge theory: trace-only transfer-matrix bootstrap non-identifiability, single-plaquette loop-moment truncation, exact real-space RG decimation in two dimensions, and a single-plaquette heat-bath benchmark. **Actual 4D SU(2) Wilson existence, the mass gap, and the Clay problem remain OPEN; no result below is a 4D Wilson theorem.** All claims are exact finite algebraic statements or explicitly marked model-class/computational statements.

## 1. Results

### Result 1 - Trace-only transfer-matrix bootstrap is not identifiable (counterexample)

For `m = K+1 >= 1`, let `A_m` and `B_m` be the even/odd-popcount subsets of `{0,...,2^m-1}`. Define diagonal rational transfer matrices `T_A = diag(a : a in A_m)`, `T_B = diag(b : b in B_m)`. The generating identity

`sum_{a in A_m} e^{a t} - sum_{b in B_m} e^{b t} = prod_{j=0}^{m-1} (1 - e^{2^j t})`

has a zero of order `m` at `t=0` with leading coefficient `(-1)^m 2^{m(m-1)/2}`. Hence:

- `Tr(T_A^r) = Tr(T_B^r)` for `1 <= r <= K`;
- `Tr(T_A^m) - Tr(T_B^m) = (-1)^m m! 2^{m(m-1)/2}` (values `-1, 4, -48, 1536, -122880, 23592960` for `m=1..6`);
- with `D_m = 2^{m-2}(2^m-1)` (`m>=2`), the normalized traces agree for `n=1..K` and first differ at `n=K+1`; the top-two gap fractions differ (`m=2`: gap infinity for spectrum `{0,3}` vs `log 2` for `{1,2}`; `m=3`: `log(6/5)` vs `log(7/4)`; `m=4`: `log(5/4)` vs `log(14/13)`).

**Explicit strictly positive rational `K=2` pair.** Orthogonal rational conjugations of `D_A=diag(0,3,5,6)` and `D_B=diag(1,2,4,7)` give symmetric matrices `T_A,T_B` with all 16 entries strictly positive (minimum entries `0.0647036...` and `0.2810030...`), `Tr(T_A)=Tr(T_B)=14`, `Tr(T_A^2)=Tr(T_B^2)=70`, `Tr(T_A^3)=368`, `Tr(T_B^3)=416`, and eigenvalues exactly `{0,3,5,6}` and `{1,2,4,7}`. Thus exact vacuum traces `Z_1,...,Z_K` do not determine the mass gap: `K=2` traces through order 2 match while gaps `log(6/5)` and `log(7/4)` differ by a factor `35/24`.

For the kernel certificate the rational matrices are cleared by common denominators `L_A=10985`, `L_B=18785`: integer matrices `M_A=L_A H_A`, `M_B=L_B H_B`, `D_A,D_B` as above, `N_A=M_A D_A M_A^T`, `N_B=M_B D_B M_B^T`, and `T_A=N_A/L_A^2`, `T_B=N_B/L_B^2` with `L_A^2=120670225`, `L_B^2=352876225`. Kernel-checked integer identities verify `M^T M = M M^T = L^2 I`, `N = M D M^T`, symmetry, all-entry positivity, eigenvector columns `N M = L^2 M D`, trace powers, and `6/5 < 7/4`.

### Result 2 - Exact 2D SU(2) real-space RG does not close on Wilson form (2D model class; 4D analog OPEN)

For `SU(2)` with normalized Haar measure and characters `chi_j`, expand `exp(x chi_{1/2}(U)) = sum_j c_j(x) chi_j(U)`, with `c_j(x) = (2j+1) I_{2j+1}(2x)/x` (`I_n` the modified Bessel function). Integrating the shared link of two adjacent 2D plaquettes uses Schur orthogonality `integral dg chi_{j1}(g a) chi_{j2}(g^{-1} b) = delta_{j1 j2} chi_{j1}(ab)/d_{j1}` and yields the single-loop weight

`W_x(V) = sum_j b_j(x) chi_j(V)`, `b_j(x) = c_j(x)^2/(2j+1)`.

Matching the `j=1/2` coefficient to a Wilson form `A exp(y chi_{1/2}(V))` forces the unique formal series `y(x)` because `q(y)=c_{1/2}(y)/c_0(y)` has `q'(0)=1`. Exact rational power-series arithmetic through degree 20 gives:

- `b_{1/2}/b_0 = x^2/2 - x^4/6 + x^6/18 - 13x^8/720 + ...`;
- `y(x) = x^2/2 - x^4/6 + 11x^6/144 - 7x^8/180 + 241x^10/11520 - 2809x^12/241920 + ...`;
- `b_1/b_0 - c_1(y)/c_0(y) = -x^4/24 + x^6/24 - 161x^8/5760 + 23x^10/1440 + ...`;
- `b_{3/2}/b_0 - c_{3/2}(y)/c_0(y) = -x^6/72 + x^8/60 - 71x^10/5400 + ...`.

The first mismatch at order `x^4` is exactly `-1/24`, and at order `x^6` for `j=3/2` is `-1/72`. Therefore no analytic coupling flow represents the exact 2D decimation by a single Wilson coupling. **The 4D link lies in six plaquettes and the 4D multi-loop assertion is OPEN; only the 2D model-class theorem is proved.**

### Result 3 - Finite single-plaquette loop moments do not determine the next loop (counterexample)

On `SU(2)` with Haar measure, `t = chi_{1/2}(U) = 2 cos(theta)` has even moments `m_{2k} = Catalan(k)` (`m_0=1, m_2=1, m_4=2, m_6=5, m_8=14, m_10=42`). The loop polynomial for winding `n` is `P_n(t) = 2 T_n(t/2)`, with `P_1=t, P_2=t^2-2, P_3=t^3-3t, P_4=t^4-4t^2+2, P_5=t^5-5t^3+5t, P_6=t^6-6t^4+9t^2-2`.

The positive atomic class measure

`nu = (1/10)(delta_{sqrt 3} + delta_{-sqrt 3}) + (2/5)(delta_{1/sqrt 2} + delta_{-1/sqrt 2})`

has even moments `m_{2k} = (1/5) 3^k + (4/5) (1/2)^k`, i.e. `1, 1, 2, 11/2, 65/4, 389/8` for `k=0..5`. Its Wilson-loop expectations agree with Haar for windings `n=1,...,5` (`W = 0,-1,0,0,0`) and differ at winding `n=6` by exactly `+1/2` (Haar `W_6=0`, `nu` `W_6=1/2`, since raw `m_6` differs by `11/2-5=1/2`). Thus truncated loop moments through winding 5 admit a positive spurious solution with different physics at winding 6. This is a finite-loop-moment counterexample, not a full Schwinger-Dyson solution.

### Result 4 - Single-plaquette heat-bath spectral gap (certified brackets, single plaquette only)

For the central heat-bath random walk on one `SU(2)` plaquette with Gibbs weight `exp(x chi_{1/2}(V))`, Peter-Weyl diagonalizes the walk with eigenvalues `I_{2j+1}(2x)/I_1(2x)`; the gap is `1 - I_2(2x)/I_1(2x)` when `I_2 > I_3` (with the parity recurrence `I_{n+1}<I_{n-1}` bounding all higher orders). Exact positive-term rational Bessel series bounds with geometric tail give certified brackets:

- `x=1`: gap in `[0.566872573278, 0.566872573278]`, interval width `< 1.348e-70`;
- `x=1/2`: gap in `[0.759806276130, 0.759806276130]`, interval width `< 2.265e-89`;
- at both points `I_2 > I_3` is certified by interval bounds;
- small-`x` series: `gap(x) = 1 - x/2 + x^3/12 - x^5/48 + O(x^7)`.

**Scope note.** The general-`x` formula uses the order monotonicity `I_2(z)>I_3(z)` for all `z>0`; the finite computation certifies `I_2>I_3` and the gap bracket at `x=1` and `x=1/2` only. This is a global single-plaquette walk, not the local link heat bath of a 4D lattice; no volume-uniform gap or 4D mass-gap implication is claimed.

## 2. Machine-checked Lean core

`MoonshotCore.lean` (pure `Init` import, exact `Int`/`Nat`, no Mathlib) compile-checks under Lean `v4.37.0-rc2` with exit code 0 and contains 41 theorems:

- 11 theorems for the Thue-Morse / Prouhet finite certificates: explicit subset values, power-sum equalities and first differences for `m=1..6`, and formula values.
- 16 matrix certificate theorems: integer-scaled orthogonality, `N = M D M^T`, symmetry, all-entry positivity (`allPos` Boolean checker plus a soundness proof), eigenvector columns, trace powers, and gap fraction comparison for the positive `K=2` pair.
- 1 arithmetic comparison theorem `6*4 < 7*5`.
- 9 loop-moment theorems: raw moments match at `m_0,m_2,m_4`, raw `m_6` differs by `1/2`, Chebyshev loop evaluations for Haar and `nu`, W_1..W_5 match, W_6 differs by `+1/2`.
- 4 cleared-denominator rational power-series theorems for the first RG mismatch: `conv5 Y Y = [0,0,0,0,9]`, the degree-4 fundamental-ratio residual identity, the two mismatch component identities (values `10368`, `5184`), and the final numerator vector `[0,0,0,0,-5184]` with `(-5184)*24 = -124416` (so coefficient `-5184/124416 = -1/24`).

`AxiomAudit.lean` prints axioms for all 41 theorems: every theorem either depends on no axioms or on a subset of `propext`, `Classical.choice`, `Quot.sound`; zero `sorryAx`, zero nonstandard axioms. Comment-stripped source contains no `sorry`, `admit`, `axiom`, `native_decide`, `unsafe`, `opaque`, `implemented_by`, or `extern`, and no `#eval`.

**Coverage boundary.** The general-`m` Thue-Morse generating-function proof, the mapping from Bessel character coefficients to the integer-scaled series vectors, and the analytic conclusions ("no analytic coupling flow", "log monotonicity", real-measure realization) are prose/standard analysis, not Lean theorems. The infinite-series RG computations through degree 20 and Bessel interval brackets are exactly recomputed by `check_certificate.py` (143 deterministic checks, pure Python standard library, exact rational arithmetic, no file or network access); the Lean kernel covers the finite Thue-Morse/Prouhet instances, the explicit positive rational transfer pair, the loop-moment certificate, and the degree-4 RG coefficient identities.

## 3. Artifacts and reproduction

- `MoonshotCore.lean` - Lean 4 core, 41 theorems, `import Init` only.
- `AxiomAudit.lean` - `#print axioms` for all 41 theorems.
- `check_certificate.py` - exact rational certificate for all four results (143 PASS / 0 FAIL); output in `check_certificate.log`.
- `axiom_audit.log` - axiom audit output.

Reproduction commands (from the directory containing the artifacts):

```sh
lean -o MoonshotCore.olean MoonshotCore.lean
LEAN_PATH=. lean AxiomAudit.lean
python3 check_certificate.py
```

**Labels and scope (stated once).** `PROVED` (Lean-kerneled finite statements with standard axioms): the 41 theorems of `MoonshotCore.lean` (Thue-Morse m=1..6 instances and formulas, explicit positive K=2 transfer pair invariants and traces, single-plaquette loop-moment W_1..W_6 certificate, degree-4 RG coefficient identities giving `-1/24`). `PROVED` (prose/model-class): general-K Thue-Morse trace non-identifiability; 2D SU(2) exact-RG Wilson non-closure with first mismatch `-x^4/24`; certified Bessel gap brackets at `x=1,1/2`. `COUNTEREXAMPLE`: positive K=2 transfer pair for trace-only bootstrap; positive atomic loop-moment measure with W_6 difference `+1/2`. `NUMERICAL`/certified computation: Bessel interval brackets. `OPEN`: actual 4D SU(2) Wilson existence, mass gap, and Clay problem; 4D exact-RG closure; general-`x` order-monotonicity formalization; local 4D heat-bath/uniform volume gap.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
