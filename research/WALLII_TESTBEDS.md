# report (X3 Adversarial/Red-Team) - mass-gap routeI low-D testbeds: sharp Gaussian SC scaling, Sector2 active-interval theorem, and fixed-aspect ladder stress table

**Slot:** report (C13, Adversarial/Red-Team 3). **Date:** 2026-12-23.
**Scope:** exact low-dimensional/Gaussian/ladder testbeds only; no actual 4D SU(2) Wilson `(X_avg)/(BL)/(H2)` statement is proved or refuted (all remain `OPEN`). Labels are stated once at the end.

---

## 0. Verdict at a glance

1. **Gaussian `(SC)` long-correlation question settled sharply (`PROVED`).** For the translation-invariant periodic massive Gaussian of report (`N=2V` cycle, `Q=m^2I+\Delta`, cube length `V`, `n'=2V`, `\cosh\alpha=1+m^2/2`), in the general scaling `z=\alpha V` fixed (not only `m^2=1/V^2`, i.e. `z=1`),
   \[
   C_{\rm sec}(z,\rho)\ \longrightarrow\ \frac{4z\,f'(z)}{(1-\rho)f(z)}
   =\frac{4}{1-\rho}\,\frac{t\tanh^2 t}{t-\tanh t},\qquad t=\frac z2>0 .
   \]
   Writing `t-\tanh t=\int_0^t\tanh^2s\,ds`, monotonicity of `\tanh^2` and `\tanh t=\int_0^t\operatorname{sech}^2s\,ds\ge t\operatorname{sech}^2t` give the sharp two-sided bound
   \[
   \frac{4}{1-\rho}\ \le\ \lim_{V\to\infty}C_{\rm sec}(z,\rho)\ \le\ \frac{12}{1-\rho},
   \]
   with endpoints `4/(1-\rho)` as `z\to\infty` and `12/(1-\rho)` as `z\to0`. At `\rho=1/2` the range is `(8,24]`, sharp supremum `24`; the value `22.5487056\ldots` of report is the `z=1` slice, not a long-correlation maximum. Thus **no mass choice in this translation-invariant 1D Gaussian family breaks `(SC)`**; report's non-stationary weak-seam construction is genuinely needed.
2. **Exact structural theorem for the two-wall ladder Sector2 operator (`PROVED`).** In the earlier working reports `J_h\to\infty` two-wall sector on `m=M/2` hidden sites (window with `k=n'/2` hidden sites), the "active interval" condition used to build `P_x^{\rm act}` is exactly: at least one of the two domain walls lies among the `m-k-1` internal bonds of the complementary hidden arc. Inactive two-wall configurations are those with both walls in the remaining `k+1` bonds, so their exact fraction is
   \[
   \frac{\#\text{inactive}}{m(m-1)}=\frac{\binom{k+1}{2}}{\binom m2}=\frac{k(k+1)}{m(m-1)} .
   \]
   Verified exhaustively for all `m=3,\dots,7`, `1\le k<m` (`checks.py §3`). This clarifies that the quoted Sector2 operator is `M I-\sum_x P_x^{\rm act}` on an active subset, not the full conditional-expectation operator on the two-wall sector.
3. **Fixed-aspect ladder stress test (`NUMERICAL`, double-precision Lanczos; new larger-`M` rows `M=18,20,22,24`).** At `\alpha=n'/M=1/2`, `J_c=1/2`, `C_A^{(2)}` is monotone increasing in `M` and approaches `1` from below:
   `M=8,12,16,20,24 -> 0.500000, 0.650806, 0.756909, 0.834841, 0.894311`. No divergence along this fixed-aspect tower through `M=24` (so no evidence for a scale-uniform failure at fixed couplings and legal fixed aspect). By contrast at fixed small `n'=4`, `M=20` gives `1.123559>1` (`\alpha=0.2`), confirming the linear-in-`M` growth is a fixed-`n'`/`k=o(m)` effect, not a universal bound `C_A^{(2)}\le1$.
4. **Sharp failure mode for naive pinning bounds (`PROVED` consequence of quoted Sector2 reduction + numerical value).** Even at legal fixed aspect `\alpha=1/2`, `M=12,n'=6`, the Sector2 limit is `0.6508059 > n'/M=0.5`; hence for `J_c=1/2` and large finite ferromagnetic `J_h`, `C_A^{\min,\rm line}` exceeds the conditional-independence bound `n'/M` by `>34\%`. The bound `C_A^{\min,\rm line}\le n'/M` is a `J_h=0` phenomenon and cannot be relaxed to general `J_h` even along fixed-aspect towers.
5. **Sign-domain clarification for hidden-only exact law (`PROVED` by gauge bijection).** At `J_c=0`, the hidden-only ladder at `J_h<0` maps exactly to `|J_h|` under `h_k\mapsto(-1)^k h_k`; the exact formula quoted in report must use `q=e^{2|J_h|}` (their printed `q=e^{2J_h}` is valid only for `J_h\ge0`). Check: `M=8,n'=2,J_h=-1,J_c=0` gives `C_A=6.94976875=(e^4+1)/8`, matching the `|J_h|` formula, not `(e^{-4}+1)/8`.

**Bottom line for C13/mass-gap routeI:** the only decisive new no-go/erratum facts are (i) the sharp bounded `(8,24]` Gaussian `(SC)` window (killing long-correlation `(SC)` counterexample hopes in 1D), (ii) the exact active-interval fraction identity for the ladder perturbation operator, and (iii) the fixed-aspect ladder table showing saturation toward `1` at `\alpha=1/2` together with a fixed-aspect violation of the `n'/M` pinning bound outside `J_h=0`. Uniform-in-`L` interacting 1D Ising `(H2)` constants and actual 4D SU(2) Wilson remain `OPEN` (no a Clay-level result/a breakthrough claim).

---

## 1. Gaussian `(SC)` scaling theorem

Model and exact identities are those of report: `D(\ell)=m^{-2}[\ell-2q(1-q^\ell)/((1-q)(1+q^{\ell+1}))]`, `q=e^{-\alpha}`, `m^2=2(\cosh\alpha-1)`, layers `D(V-2r)-D(V-2r-2)`, `C_{\rm sec}=2V\sum_r\rho^r{\rm norm}_r/D(V)`. For `\alpha\to0`, `z=\alpha V` fixed, `D(\ell)=\alpha^{-3}f(\alpha\ell)+O(\alpha^{-2})`, `f(z)=z-2\tanh(z/2)=2(t-\tanh t)`. Hence `D(V-2r)-D(V-2r-2)=2\alpha^{-2}f'(z)+O(\alpha^{-1})` uniformly for `r=O(1)`, and geometric summation in `r` gives the limit stated in §0.1. The two-sided inequality is proved in two lines:
\[
t-\tanh t=\int_0^t\tanh^2s\,ds\quad\Rightarrow\quad
\frac{t}{3}\tanh^2t\le t-\tanh t\le t\tanh^2t,
\]
where the lower bound follows from `H(t)=3\int_0^t\tanh^2s\,ds-t\tanh^2t` having `H'=2\tanh t(\tanh t-t\operatorname{sech}^2t)\ge0`. Exact `V=4,8` Fraction checks are reproduced from the `D(\ell)` formula (`checks.py §1`); the value at `z=1,\rho=1/2` is `22.548705597`.

## 2. Sector2 active intervals, table and pinning red-team

The report `Sector2` constructor marks a hidden state active for a window iff the minimum wall count over interior completions equals `2`. With the window containing `k` consecutive hidden sites, the complement hidden arc has `m-k-1` internal bonds; the outside fixed spins already force one wall there or not. Thus inactive iff both of the two walls lie in the remaining `(k-1)+2=k+1` bonds, giving the exact count `\binom{k+1}{2}` out of `\binom m2`, fraction `k(k+1)/(m(m-1))` (`checks.py §3`, exhaustive `m=3..7`). The extended Lanczos table (`sector2.c`, `logs/sector2_table.log`, `J_c=1/2`, 55 steps) is:
| `M` | `n'` | `\alpha` | `C_A^{(2)}` |
|---:|---:|---:|---:|
| 8 | 4 | .500 | 0.500000 |
| 12 | 6 | .500 | 0.650806 |
| 16 | 8 | .500 | 0.756909 |
| 18 | 10 | .556 | 0.783568 |
| 20 | 10 | .500 | 0.834841 |
| 22 | 10 | .455 | 0.894048 |
| 24 | 12 | .500 | 0.894311 |
| 20 | 4 | .200 | 1.123559 |
Consequences in §0.3-0.4; all finite-`L`/Sector2 statements are toy testbed facts, not 4D Wilson.

## 3. Files and labels

Files (pure stdlib except optional C driver): `REPORT.md`, `checks.py` -> `logs/checks.log` (`5 PASS / 0 FAIL`), `sector2.c` + `logs/sector2_table.log`, `test_pinning.py` (report model sign check). Reproduce: `python3 checks.py`; `cc -O2 -o sector2 sector2.c && ./sector2 24 12 0.5 55`.

**Labels:** §0.1, §0.2, §0.5 and the `J_h<0` gauge correction: `PROVED` (exact analytic/testbed statements); §0.3-§0.4 table values: `NUMERICAL` (double-precision Lanczos, plus exact combinatorics in `checks.py`); beyond existing report reductions the fixed-aspect saturation proof is `OPEN`; actual 4D SU(2) Wilson `(X_avg)`, `(BL)`, `(H2)_diag`, pinning and mass gap: `OPEN`. No `COUNTEREXAMPLE` is claimed against an actual-Wilson assertion.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
