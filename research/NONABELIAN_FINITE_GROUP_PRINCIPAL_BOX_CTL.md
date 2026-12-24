# report - Nonabelian finite-group principal-box CTL theorem, exact S3/Q8/A4 atoms, and a non-faithful counterexample

**Slot:** report (Exploitation Reserve, Toron/fixed-box/CTL; C01-C04 target) · **Wave:** report · **Workdir:** `working archive/report/`
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `COUNTEREXAMPLE`, `OPEN`; every statement below is an exact finite-group statement or an abstract principal-box theorem. **No actual 4D SU(2) Wilson theorem is claimed; actual Wilson `(CTL)_s`, `(P)`, `(B_tun)`, `E`, and mass gap remain `OPEN`.**

---

## 0. Verdict card

1. **`PROVED` - Principal-box CTL theorem for nonabelian finite groups (faithful-character Wilson weights).** Let `G` be a finite group with a real-valued faithful character `χ` of dimension `d` satisfying `χ(g)<d` for every `g≠e` (e.g. the 2D standard/defining character of `S_3`, the 2D character of `Q_8⊂SU(2)`, the 3D character of `A_4`). Put `a(g):=d−χ(g)>0` for `g≠e`, `a_*:=\min_{g≠e}a(g)`, shell `S_*:=\{g≠e:a(g)=a_*\}`. Use the finite-group Wilson-type positive weight `w_β(g)=e^{−β a(g)}` (max `1` at `e`), whose one-step convolution eigenvalues on the class-function space are
   \[
   \lambda_\rho(\beta)=\frac1{d_\rho}\sum_{g\in G}w_\beta(g)\chi_\rho(g)\qquad(\rho\in\operatorname{Irr}(G)),
   \]
   with `λ_0=\lambda_{\rm triv}=\sum_g w_\beta(g)`. Tune the principal box `L=2Ns`, `T=Ns` by `e^{-a_*\beta_N}=\sigma/N^2` (`σ>0` fixed). Then for every nontrivial irrep `ρ`,
   \[
   E_\rho^{(N,s)}:=-N\log r_\rho=2N^2s\log\frac{\lambda_0(\beta_N)}{\lambda_\rho(\beta_N)}
   \;\xrightarrow[N\to\infty]{}\;2\sigma s\,c_\rho,
   \qquad
   c_\rho:=|S_*|-\frac1{d_\rho}\sum_{g\in S_*}\chi_\rho(g)\ge0,
   \]
   with error `O(N^{-2\delta})` (`\delta>0` from the finite next-shell gap; explicit `O(N^{-1})` for `S_3`, `O(N^{-2})` for `Q_8`, `O(N^{-2/3})` for `A_4`). The neutral/trivial sector has only the vacuum (`L_{0,N}=0`); each nontrivial irrep sector has one transfer mode and limit `L_{\rho,N}(t)=e^{-tE_\rho^{(N,s)}}\to e^{-2\sigma s c_\rho t}`. Hence `(CTL)_s` holds with finite spectral support (one atom per nontrivial irrep, mass `1` each, energies `2σs c_\rho`), while `(P)` and `(FV-LIM)_∞` fail because `lim_{t\downarrow0}L_{\rho,N}(t)=1<\infty`.
   *Proof:* exact shell expansion `λ_0=1+|S_*|y+O(y^{1+\delta})`, `λ_\rho=1+(d_\rho^{-1}\sum_{S_*}\chi_\rho)y+O(y^{1+\delta})` with `y=e^{-a_*\beta_N}=\sigma/N^2`; subtract and exponentiate. ∎

2. **`PROVED` + exact rational certificates - three nonabelian tables.**
   - **`S_3`**, `χ=χ_std` (2D standard, values `2,0,−1`): `a_*=2`, shell = 3 transpositions, `(c_{\rm triv},c_{\rm sign},c_{\rm std})=(0,6,3)`. Tuning `x=e^{-β}=1/N` (`σ=1,s=1`): exact `λ_0=1+3N^{-2}+2N^{-3}`, `λ_{\rm sign}=1−3N^{-2}+2N^{-3}`, `λ_{\rm std}=1−N^{-3}`; limits `E_{\rm sign}→12`, `E_{\rm std}→6` (two distinct atoms).
   - **`Q_8`**, `χ=χ_2` (fundamental, values `2,−2,0`): `a_*=2`, shell = 6 elements `±i,±j,±k`, `(c_{\rm 1D,nontriv}^{×3},c_{2})=(8,6)`. Tuning `x=e^{-β}=1/N`: exact `λ_0=1+6N^{-2}+N^{-4}`, `λ_{\rm 1D}=1−2N^{-2}+N^{-4}`, `λ_2=1−N^{-4}`; limits `E_{\rm 1D}→16` (threefold degenerate), `E_2→12`.
   - **`A_4`**, `χ=χ_3` (3D, values `3,−1,0`): `a_*=3`, shell = 8 three-cycles, `(c_{\rm 1D,nontriv}^{×2},c_{3})=(12,8)`. Tuning `e^{-3β}=N^{-2}` and `N=m^3` (`x=e^{-β}=m^{-2}` rational): exact `λ_0=1+8x^3+3x^4`, `λ_{\rm 1D}=1−4x^3+3x^4`, `λ_3=1−x^4`; limits `E_{\rm 1D}→24` (twofold), `E_3→16`.
   Exact rational intervals for all finite-`N` energies (enclosing `−log(1−y)` by positive partial sum plus geometric tail) are logged in `checks.log`; samples: `S_3` `E_sign∈[11.962005639,11.962005639]` at `N=8` → `[11.999988690,11.999988690]` at `N=128`; `Q_8` `E_1D` `15.530503936→15.998047372`; `A_4` `E_3` `16.903644418→16.315781762` at `N=8→125` (slow rate `N^{-2/3}` as predicted).

3. **`PROVED` consistency with report `Z_q`.** For cyclic `Z_q⊂SU(2)` with `χ_2(g)=2\cos(2πk/q)`, `a(g)=2(1−\cos(2πk/q))`, `a_*=2(1−\cos(2π/q))`, shell `{±1}`, `c_m=2(1−\cos(2πm/q))`; the weight `e^{-βa(g)}=e^{2β(\cos-1)}` is report's `e^{β'\cos}` with `β'=2β`, and tuning `e^{-a_*\beta}=σ/N^2` is `e^{-(1-\cos)\beta'}=σ/N^2`; then `2σs c_m=4σs(1−\cos(2πm/q))`, exactly report Theorem 3. (No re-derivation of report's tables is claimed; this is the specialization check.)

4. **`COUNTEREXAMPLE` - faithfulness/unique-maximum is load-bearing for a naive "one positive atom per nontrivial irrep" statement.** On `G=Z_2×Z_2` take the non-faithful character `χ(x,y)=(−1)^x` (`d=1`). Its maximum `1` is attained at two elements `e,(0,1)`; with weight `wβ=e^{−β(1−χ)}` (`x=e^{−β}`), the exact Fourier eigenvalues are `λ_{(0,0)}=2(1+x^2)`, `λ_{(1,0)}=2(1−x^2)`, and `λ_{(0,1)}=λ_{(1,1)}=0` identically (`checks.py`, exact rational at `x=1/5`: `52/25,48/25,0,0`). Thus a nontrivial irrep with eigenfunction can have `λ_ρ=0` (no finite principal-box atom, `E_ρ=∞`), contradicting the unrestricted statement that every nontrivial irrep contributes a positive finite atom. The theorem's hypotheses (`χ(g)<d` for `g≠e`, i.e. faithfulness/unique maximum) exclude this degeneration; the same failure appears for the sign weight on `S_3` (even/odd shell, `λ_std=0`). This is a finite-group `COUNTEREXAMPLE`, not actual Wilson.

---

## 1. Proof details

### 1.1 Transfer operator on class functions and Fourier eigenvalues
For 2D lattice gauge theory on a spatial circle with finite structure group `G`, gauge-invariant states are conjugation-invariant functions on the holonomy `h∈G` (class functions, dimension `#Irr(G)`). One lattice time step is convolution by the positive class function `w_β`: `(Tf)(h)=Σ_{g∈G}w_β(g)f(g^{-1}h)` (normalization irrelevant to ratios). On the matrix coefficient of irrep `ρ` this central convolution acts as the scalar
`λ_ρ(β)=d_ρ^{-1}Σ_g w_β(g)χ_ρ(g)`; for trivial `ρ`, `λ_triv=Σ w_β=λ_0`. With spatial cycle `L=2Ns` and time `T=Ns`, the normalized sector ratio is `r_ρ=(λ_ρ/λ_0)^L`; the energy definition `E_ρ=-N\log r_ρ` gives `E_ρ=2N^2s\log(λ_0/λ_ρ)`. Since `w_β(g)→0` for all `g≠e` as `β→∞`, `λ_0→w(e)=1` and, because `Σ_{g∈G}χ_ρ(g)=0` for nontrivial `ρ`, `λ_ρ→w(e)=1`; positivity `λ_ρ>0` holds eventually (for the three certified groups all `N≥2` formulas are explicitly positive). The neutral sector is the trivial irrep with the vacuum removed, `L_{0,N}(t)=0`.

### 1.2 Shell asymptotics
Let `y=e^{-a_*\beta}` and choose `y=\sigma/N^2`. Because `G` is finite and `a(g)>a_*` outside `S_*∪{e}`, set `δ:=\min_{g\notin S_*\cup\{e\}}(a(g)/a_*-1)>0` (empty minimum harmless; finite next shell separately for non-faithful/degenerate kernels). Then
\[
\lambda_0=\sum_gw_\beta(g)=1+|S_*|y+O(y^{1+\delta}),\qquad
\lambda_\rho=w(e)+\frac1{d_\rho}\sum_{g\ne e}w_\beta(g)\chi_\rho(g)
=1+\frac{y}{d_\rho}\sum_{g\in S_*}\chi_\rho(g)+O(y^{1+\delta}).
\]
Hence
\[
\lambda_0-\lambda_\rho=y\,c_\rho+O(y^{1+\delta}),\qquad
\frac{\lambda_\rho}{\lambda_0}=1-c_\rho y+O(y^{1+\delta}),
\]
so `log(λ_ρ/λ_0)=-c_\rho y+O(y^{1+\delta})` when `c_\rho>0` (and `O(y^{1+\delta})` when `c_\rho=0`). Multiplying by `-2N^2s` and using `N^2y=σ` gives `E_ρ=2σs c_ρ+O(N^{-2δ})`. Since `c_\rho=(1/d_\rho)\sum_{g\in S_*}(d_\rho-\chi_\rho(g))≥0` (each `χ_ρ(g)≤d_ρ` with equality only if `ρ(g)=I`), all limits are nonnegative; `c_\rho=0` occurs exactly when `ρ` is trivial or `S_*` lies in `ker ρ` (finite atom at energy `0`). For `S_3,Q_8,A_4` every nontrivial `c_\rho` is strictly positive by direct exact summation (`checks.py`), and the next-shell gap is explicit from integer character values (`δ=1/2,1,1/3` respectively).

### 1.3 Finite-`N` exact formulas and interval certification
For `S_3`, `x=e^{-β}=N^{-1}` gives `a`-values `0,2,3` on `e`, transpositions, 3-cycles; transpositions have `a=2` (`3x^2`), 3-cycles `a=3` (`2x^3`), so `λ_0=1+3x^2+2x^3`; sign sums on transpositions `−1` and 3-cycles `+1` give `λ_sign=1−3x^2+2x^3`; standard character sums on transpositions `0`, 3-cycles `−1` each, divided by `d=2` give `λ_std=1+(2x^3(−1))/2=1−x^3`. For `Q_8`, `x=e^{-β}=N^{-1}` gives `w=1,x^2,x^4` on `e`, six imaginary elements, `−1`; trivial `1+6x^2+x^4`, nontrivial 1D `1−2x^2+x^4=(1−x^2)^2`, 2D `(1/2)(2−2x^4)=1−x^4`. For `A_4`, `x=e^{-β}=N^{-2/3}` (`N=m^3`) gives `w=1,x^3,x^4` on `e`, 3-cycles, double transpositions; direct sums give `λ_0=1+8x^3+3x^4`, `λ_{1D}=1−4x^3+3x^4` (each nontriv 1D), `λ_3=1−x^4`. `checks.py` independently recomputes these sums by summing over all group elements rather than trusting the closed forms, asserts exact equality, and brackets `E_ρ=2N^2(-log(λ_ρ/λ_0))` via the exact positive series `−log(1−y)=Σ_{k≥1}y^k/k` with geometric tail bound. All intervals are rigorous.

---

## 2. Files, reproduction, and red-team audit

- `checks.py` (~0.1 s, pure stdlib): exact permutation/quaternion group tables; character orthogonality for `S_3` (`6` elements, dims `1,1,2`), `Q_8` (`8`, dims `1,1,1,1,2`), `A_4` (`12`, χ3 plus one-dimensional quotient check); shell constants `c_ρ`; exact direct-sum verification of all `λ_ρ` formulas; rational interval energy tables; `Z_2×Z_2` counterexample. Run: `python3 working archive/report/checks.py` → `ALL report CHECKS PASSED`.
- **Red-team checks:** (i) the theorem requires `χ(g)<d` off `e` and `λ_ρ>0` eventually; the `Z_2×Z_2` example shows dropping faithfulness gives `λ_ρ=0` and invalidates the naive atom count; (ii) `A_4` has non-integer ratios between shell `a_*=3` and next shell `4`, so exact rational certification uses `N=m^3` and has rate `O(N^{-2/3})`, not `O(N^{-2})`; (iii) all displayed decimals are interval endpoints from `Fraction` arithmetic, never floats; (iv) no step asserts convergence of the full 4D Wilson trace - only the exact finite-group toy transfer operator.

## 3. Consumer bridge and exact labels

- **C03:** supplies the nonabelian extension of report's exact finite-group `Z_q` principal-box limit: `(CTL)_s` holds with finite atomic limit, while `(P)`/`(FV-LIM)_∞` fail; the `Z_2×Z_2` degeneration identifies faithfulness/unique-maximum as a precise missing hypothesis in any future general finite-group theorem.
- **C04/C02:** finite-group testbed realizes finite atomic flux sectors (one mode per nontrivial irrep, degeneracy by irrep multiplicity); it calibrates `(CTL)`/`(P)` and sector budgets but supplies no 4D SU(2) Wilson estimate or fixed-box trace bound.
- **Labels (final):** `PROVED` - finite-group transfer eigenvalues, shell asymptotics, principal-box CTL theorem under the stated faithful-character hypotheses, exact `S_3/Q_8/A_4` atom constants and rational interval tables, `Z_q` specialization check; `COUNTEREXAMPLE` - `Z_2×Z_2` (and `S_3` sign-weight) non-faithful/degenerate atom failure; `OPEN` - actual 4D SU(2) Wilson `(CTL)_s`, `(P)`, `(B_tun)`, `E`, mass gap, Clay problem.
- **Credits:** internal report (Z_q principal-box theorem and notation), report (finite-sector/twist dictionary), earlier working reports (fixed-box conventions), report/417 (constants and label discipline); no external data or code used; no `public repository` edits.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
