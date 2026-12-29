# Certified exact rational step-dependence of nested Gaussian-factor second-moment constants

## Integrator card

- **Exact claims / labels.**
  1. **`PROVED` (exact rational finite-model certificate).** In the periodic 1D quartic block-spin model with nested block averages, the Gaussian-factor second-moment constants are exact rational numbers obtained by differentiating `log det K|ker M^j − log det K|ker M^{j+1}` at `W=0` using the exact linear response of the constrained minimizer. At `L=2, λ=1`:
     - `M_c=4`: `b_0 = 17/72`, `b_1 = 3624365/3258288`;
     - `M_c=8`: `b_0 = 103283/707472`, `b_1 = 23544389174390405/38421514448878176`.
     Hence `b_0 ≠ b_1` exactly (model-class step dependence), with certified disjoint rational intervals and exact separations `b_1−b_0 > 7/8` (`M_c=4`) and `> 2/5` (`M_c=8`).
  2. **`ERRATUM` / upgrade of inherited numerical constants.** The previously quoted decimal values `0.236110922647`, `1.112350097476` (`M_c=4`) and `0.145988666156`, `0.612791418719` (`M_c=8`) are central-difference approximations at `h=2·10^{-3}`. Their errors relative to the exact fractions are `1.8846·10^{-7}`, `2.4631·10^{-6}`, `1.5036·10^{-7}`, `3.8588·10^{-7}` respectively; the exact fractions supersede them. The inequality `b_0 < b_1` is unchanged.
  3. **`PROVED` (PSD / spectral / Sturm certificate).** Every constrained Hessian `U K_0 U^T` appearing in the derivative formula is positive definite by exact rational LDL pivots; the squarefree characteristic polynomials have all distinct roots positive by exact Sturm counts (`M_c=4`: 3, 5, 9; `M_c=8`: 5, 9, 15 distinct positive roots), and exact LDL of `A − I/4` certifies `λ_min > 1/4`, while Gershgorin gives `λ_max ≤ 14`.
  4. **`PROVED` (line-locked source audit).** The audited Smith `sec03.tex` snapshot (SHA-256 `513bc045c79119860537e0510b38d0267fb1f45a98c001970b0c36ad8fbb5142`) defines `log Z^(k)` via `Δ^(k)` and states `b_j = c[log Z^(j)]` per step; it proves `|B_n − c_G n log L| ≤ E`, and contains **no** printed `b_j=b` assertion (0 hits). Bałaban OCR locators confirm the `j`-indexed composition/operators. The Lean snapshot defines step-indexed `PiZ T k` and `bcoef T k`, proves `bj_eq` separately per `(j : Nat)`, and has **0** cross-step `bcoef` equality lines among 1,077 Lean files.
  5. **`COUNTEREXAMPLE` (model class only).** Nested composite Gaussian factors rescaled to their own unit lattice need not have equal second-moment constants across depths; the exact certificate proves this in the model class. It does **not** say whether the actual 4D SU(2) Wilson constants `b_j` happen to be step-independent.
  6. **`OPEN`.** Actual Bałaban `Δ^(k)` step equality (human page-image/operator identity), actual 4D SU(2) Wilson existence/UV-OS/mass gap, and the Clay problem remain open.
- **Scope:** exact finite-dimensional model-class algebra plus a line-level text/OCR/Lean audit. No computation of Bałaban's actual infinite-volume operator; no actual-Wilson or 4D theorem.
- **Constants:** exact fractions above; `b_1/b_0 = 3624365/769318` (`M_c=4`) and `6804328471398827045/1621033201316782946` (`M_c=8`); `b_j(λ) = λ b_j(1)`; rescaling multiplier `L^{(d−4)m}` equals `1` in `d=4` and `1/2` in `d=3` (`L=2,m=1`); alternating model `b_j = 1 + (−1)^j/10` satisfies `|B_n − n| ≤ 1/10`.
- **Files:** `REPORT.md`; `certify.py` → `certify.log` (**134 PASS / 0 FAIL / 134 total**, pure Python 3 standard library, deterministic); `certify.json` (machine-readable exact fractions, intervals, pivots, Sturm counts, hashes).
- **One-line public summary:** Exact rational certification upgrades the nested block-spin step-dependence counterexample from floating-point values to exact fractions with interval, PSD and Sturm certificates, while the Smith/Bałaban text and Lean snapshot contain no `b_j=b` theorem and actual 4D Wilson step invariance stays open.
- **Opening exploited:** Prior floating central-difference 1D quartic block-spin counterexample and line-locked source obstruction to `b_j≡b`, together with the exact dimension-4 rescaling identity `L^{(d−4)m}=1` and the alternating-kernel DS2 model.
- **Ledger item moved:** Step invariance of the Bałaban (B3)(c)/Smith second-moment constants. The counterexample is upgraded from `NUMERICAL` to an exact rational `PROVED` finite-model certificate + `COUNTEREXAMPLE` (model class), with a sharpened erratum of the earlier decimal constants and a machine-checkable PSD/Sturm/source certificate; actual-Wilson instantiation remains `OPEN`.

---

## 1. Model and exact derivative theorem (`PROVED`, finite-dimensional)

Let `n = M_c B` with `B = L^{j+1}`, periodic `i ∈ Z_n`, and
\[
S(\phi)=\sum_{i=0}^{n-1}\Bigl[\tfrac12(\phi_{i+1}-\phi_i)^2+\frac{\lambda}{4}\phi_i^4\Bigr],\qquad \lambda>0.
\]
For depth `j`, let `W=(W_0,\dots,W_{M_c-1})` be a coarse field and impose the block-average constraint
\[
(M^{j+1}\phi)_q:=\frac1B\sum_{i=qB}^{(q+1)B-1}\phi_i=W_q .
\]
Let `U_k := ker M^k` (with `U_0={0}`) and `φ(W)` be the minimizer of `S` on the fibre `M^{j+1}φ=W`. Define
\[
\log Z^{(j)}(W)=\frac12\log\det K(\phi(W))\big|_{U_j}-\frac12\log\det K(\phi(W))\big|_{U_{j+1}},
\qquad K(\phi)=L_{\rm cyc}+3\lambda\,\mathrm{diag}(\phi_i^2),
\]
where `L_cyc` is the periodic graph Laplacian (`2` on the diagonal, `−1` at cyclic neighbours), matching the nested fibre decomposition with `ker M^0={0}`. The analogue of the Smith second-moment coefficient is
\[
b_j:=\sum_{x\in Z_{M_c}}\Pi_j(0,x)\,d(x)^2,\qquad \Pi_j(\alpha,\beta):=\frac{\partial^2\log Z^{(j)}}{\partial W_\alpha\partial W_\beta}\Big|_{W=0},
\]
with signed periodic distance `d(x)=x` for `x ≤ M_c/2` and `x−M_c` otherwise.

**Exact derivative.** At `W=0` the minimizer is `φ(0)=0`, hence `K(0)=K_0=L_cyc`. On `U_{j+1}` the quadratic form `K_0` is positive definite (exact LDL certificate below), so `φ(W)` is real-analytic near `0` by the finite-dimensional implicit function theorem. Differentiating the stationarity condition in `U_{j+1}` gives the linear response `φ_α := ∂φ/∂W_α|_0` satisfying
\[
C\phi_\alpha=e_\alpha,\qquad Z^\top K_0\phi_\alpha=0,
\]
where `C=(1/B)` block-average matrix and the rows of `Z` span `U_{j+1}`. Since `K(φ)=K_0+3λ diag(φ_i^2)`, one has `∂K/∂W_α|_0=0` and `∂²K/∂W_α∂W_β|_0=6λ diag(φ_α⊙φ_β)`. Therefore, with `B_k=U_k^\top K_0 U_k` and `D_{αβ}=diag(φ_α⊙φ_β)`,
\[
\Pi_j(\alpha,\beta)=3\lambda\Bigl[\operatorname{tr}\bigl(B_j^{-1}U_j^\top D_{\alpha\beta}U_j\bigr)-\operatorname{tr}\bigl(B_{j+1}^{-1}U_{j+1}^\top D_{\alpha\beta}U_{j+1}\bigr)\Bigr],
\]
with the first term zero for `j=0` (`U_0={0}`). Every matrix and response vector is rational; hence `b_j ∈ Q` exactly. No finite difference, floating-point arithmetic, or truncation enters the value. In particular `b_j(λ)=λ b_j(1)` (the ratio `b_1/b_0` is `λ`-independent).

All bases, ranks, block-average equations, normal equations, symmetry and reflection identities are checked in `certify.py`; `Pi` is symmetric and reflection-symmetric (`Π(0,a)=Π(0,M_c−a)`).

## 2. Exact values, intervals and inherited-constant erratum

Computed at `L=2, λ=1`:

| Model | depth `j` | exact `b_j` | decimal (first 30+ digits) |
|---|---|---|---|
| `M_c=4` | 0 | `17/72` | `0.236111111111111111111111111111...` |
| `M_c=4` | 1 | `3624365/3258288` | `1.112352560608515883187735399694...` |
| `M_c=8` | 0 | `103283/707472` | `0.145988816518533595675871271230...` |
| `M_c=8` | 1 | `23544389174390405/38421514448878176` | `0.612791804594726212136535761624...` |

Certified exact bounds:
- `M_c=4`: `0 < b_0 < 1/4 < 1 < b_1 < 5/4`, and `b_1−b_0 = 2855047/3258288 > 7/8`;
- `M_c=8`: `0 < b_0 < 1/6 < 3/5 < b_1 < 2/3`, and `b_1−b_0 = 1727765090027348033/3701272558575264288 > 2/5`.

Rigorous 20-decimal intervals (rational endpoints in `certify.json`):
- `M_c=4`: `b_0 ∈ [0.23611111111111111111, 0.23611111111111111112]`, `b_1 ∈ [1.11235256060851588318, 1.11235256060851588319]`; disjoint gap `> 0.8762414494`.
- `M_c=8`: `b_0 ∈ [0.14598881651853359567, 0.14598881651853359568]`, `b_1 ∈ [0.61279180459472621213, 0.61279180459472621214]`; disjoint gap `> 0.4668029880`.

**Erratum / upgrade.** The previous finite-difference values at `h=2·10^{-3}` differ from the exact rational values by `+1.8846·10^{-7}` (`M_c=4,j=0`), `+2.4631·10^{-6}` (`M_c=4,j=1`), `+1.5036·10^{-7}` (`M_c=8,j=0`), and `+3.8588·10^{-7}` (`M_c=8,j=1`), consistent with `O(h^2)` central-difference truncation. Halving `h` moves each numerical value toward the exact fraction (e.g. `M_c=4,j=1`: `1.112350097476 → 1.112351944332 → 1.112352403965` at `h=2·10^{-3},10^{-3},5·10^{-4}` versus exact `1.1123525606085...`). The exact fractions are the certified values.

## 3. PSD / spectral / Sturm certificates

For each matrix `A = U K_0 U^T` used in the derivative formula:

| model | subspace | dim | exact LDL | min LDL pivot | Sturm distinct positive / negative / squarefree degree | `λ_min > 1/4` by LDL of `A−I/4` | Gershgorin `λ_max ≤` |
|---|---|---:|---|---|---|---|---|
| `M_c=4,j=0` | `U_1` | 4 | PD | `96/17` | 3 / 0 / 3 | yes | 8 |
| `M_c=4,j=1` | `U_1` | 8 | PD | `3264/577` | 5 / 0 / 5 | yes | 8 |
| `M_c=4,j=1` | `U_2` | 12 | PD | `2112/1085` | 9 / 0 / 9 | yes | 14 |
| `M_c=8,j=0` | `U_1` | 8 | PD | `3264/577` | 5 / 0 / 5 | yes | 8 |
| `M_c=8,j=1` | `U_1` | 16 | PD | `3766656/665857` | 9 / 0 / 9 | yes | 8 |
| `M_c=8,j=1` | `U_2` | 24 | PD | `916608/467765` | 15 / 0 / 15 | yes | 14 |

(`U_0={0}` is the trivial zero subspace for `j=0`.) The exact LDL pivots prove positive definiteness with multiplicity; the squarefree characteristic polynomial has all distinct roots positive by exact Sturm counts (`p/gcd(p,p')`). Trace and determinant consistency of the Faddeev-LeVerrier characteristic polynomials is also checked. Hence the constrained Hessians are positive definite, the implicit-function linear response is valid, and the spectrum of every restricted Hessian lies in `(1/4, 14]` in exact rational arithmetic.

## 4. Line-level source audit (`PROVED` text/OCR/Lean, not page-image)

- **Smith TeX snapshot SHA-256:** `513bc045c79119860537e0510b38d0267fb1f45a98c001970b0c36ad8fbb5142` (matches the previously audited snapshot).
- **Verified TeX locators:** line 126 (constants uniform in step/depth/torus, not an equality of `b_j`), line 188 (`(B3)(c)` `log Z^(k)(U)` defined via `Δ^(k)(U)`), lines 722/729/731 (`b_j` indexed by `j`; `B_n=Σ_{j<n}b_j`; `|B_n−c_G n log L|≤E`), line 958 (torus locality at a fixed step), line 1164 (`b_k` coupling-independent and depth/torus-independent, not step-indexed constancy), line 1337 (`c[Ψ]=β[Ψ]=Σ_x Π^Ψ_{12}(x)x_1x_2`), line 1339 (`b_j=c[log Z^(j)]` in units of step `j+1`), lines 1419/1422 (per-`j` Gaussian factor and rescaling invariance of `c`), lines 1475/1477 (`V_j=M^j(U*)`, `U*=U_j(V_j)`), lines 1564/1566/1568 (`Z^(j)` is a level functional; `Δ^(j)` from `G_j+A∘U_j` on `{M(V)=V_{j+1}}`).
- **No printed `b_j=b` equality:** regex scan over the whole `sec03.tex` for `b_j=b`, `b_j≡b`, `b_k=b` returns **0** hits. The TeX asserts no cross-step equality theorem.
- **Bałaban OCR locators:** `pbg.txt` lines 144 (Q_j compositions of j one-step averaging operators), 198-202 (`j`-dependent gauge-fixing recursion), 1127/1133/1153 (operators defined from `Ω_0,…,Ω_k`; `k`-indexed `Δ_k`/`C^(k)`); `rg1.txt` lines 296 and 473 (`Z^(k)` uses PBG (3.156) at `j=k`); `uv3.txt` (63) cites operator `A_k`. These are publisher-OCR extracts, not human page-image verification.
- **Lean snapshot:** `TwoLoop.lean` defines step-indexed `PiZ (T : TorusData I) (k : ℕ)` and `bcoef (T : TorusData I) (k : ℕ)`; `SecondMomentScale.lean` proves `bj_eq` for each `(j : ℕ)` and its `rescale` theorem carries the explicit side condition `(Blk.card : ℝ) * s^2 = 1`; `TorusData` is step-indexed. Across all **1,077** Lean files in the snapshot, regex scan finds **0** lines containing a cross-step `bcoef ... = ... bcoef` equality. Thus the formal snapshot also contains no `b_j=b` theorem.

## 5. Inherited rescaling and DS2 checks

- Exact rescaling table: for a block of `L^{dm}` fine roots seeing curvature `s=L^{-2m}`, `card·s^2 = L^{(d-4)m}`; with `L=2`, this is exactly `1` for `d=4`, `m=1,2,3,4`, and `2^{-m}≠1` for `d=3`. This confirms the dimension-4 critical identity that makes the conditional unit-lattice rescaling consistent, without supplying the missing operator-identity premise.
- Alternating kernel model: `A_L=1`, `E=1/10`, `b_j=1+(−1)^j/10` gives `|B_n−n|≤1/10` for `n=0..6` while `b_0=11/10≠9/10=b_1`. Thus the cumulative one-loop bound (DS2) alone does not force step constancy.

## 6. Corruption controls (all pass)

1. Sign-flipped Hessian `K→−K`: first LDL pivot `−6` is rejected.
2. Omitting the linear-response term (`φ_α = lift_α`, `Z^T K_0 φ=0` ignored) gives `b_1=0` instead of `3624365/3258288`; rejected.
3. Wrong Hessian cubic factor (`2/3` or `2` instead of `3`) changes `b_1`; rejected.
4. Overlapping candidate intervals (`[0.23,0.26]` vs `[0.24,1.12]`) are rejected by the disjointness predicate.
5. Tampered fraction `b_0=16/72` is rejected against independent recomputation.
6. Appending a false `b_j=b_0` line to a copy of `sec03.tex` changes its SHA-256 and is caught by the equality regex.
7. Injecting a fake Lean theorem `bcoef T 0 = bcoef T 1` is caught by the cross-step regex.
8. Injecting the dimension-3 factor `1/2` into the dimension-4 rescaling identity is rejected.

## 7. Reproduction, credits, final labels

```
python3 certify.py > certify.log   # exit 0; SUMMARY: 134 PASS / 0 FAIL / 134 total
```

`certify.json` records exact fractions, decimal expansions, rational intervals, LDL pivots, Sturm counts, source hashes and all 134 named checks. Pure Python 3 standard library, deterministic, no third-party packages, no file writes except `certify.json` (and shell redirection to `certify.log`).

**Credits.** T. Bałaban, Comm. Math. Phys. 85, 86, 98, 99, 102, 109, 116, 119, 122 I-II (publisher OCR extracts; no page images copied). A. T. Smith, Zenodo 24094979, DOI 10.5281/zenodo.24094979 (CC-BY-4.0), including the deposited Lean companion and `sec03.tex` snapshot. No external code copied.

**Final labels.**
- **`PROVED`:** exact rational derivative formula and values `b_0, b_1` for `M_c=4,8` at `L=2,λ=1`; certified disjoint rational intervals; exact LDL positive definiteness and Sturm/spectral enclosures `(1/4,14]`; line-locked TeX/OCR/Lean source facts; exact rescaling table and alternating DS2 model.
- **`ERRATUM`:** previous finite-difference decimals are replaced by exact fractions (differences `1.50·10^{-7}` to `2.46·10^{-6}`); conclusion `b_0≠b_1` survives.
- **`COUNTEREXAMPLE` (model class only):** nested block-spin Gaussian factors have `b_0≠b_1` exactly; rescaling invariance does not imply step invariance of the second-moment constants.
- **`OPEN`:** actual Bałaban operator/`Δ^(k)` step equality at human page-image level; actual 4D SU(2) Wilson existence, UV-OS continuum, mass gap and Clay problem. No actual-Wilson or Clay conclusion is claimed.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
