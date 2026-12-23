# Sharp compression tail and certified truncation ceilings for 4D SU(2) Wilson slice

**Slot:** report (Campaign C02, E3 Computation/Certification 3) · **Workdir:** `[internal archive]`.
**Target:** fixed-box transfer trace/truncation ceilings, certified `(1,1,1)` slice intervals, lower-dimensional/consumer bridges. Actual principal-box 4D SU(2) Wilson crossover target remains out of reach; no claim is made on it.

## 0. Bottom line

1. **Exact sharp compression-norm theorem.** For any block-diagonal positive \(D=D_P\oplus D_Q\) with \(\|D_P^{1/2}\|\le a\), \(\|D_Q^{1/2}\|\le b\le a\), any bounded self-adjoint \(K\) with \(0\le K\le MI\), and \(T=D^{1/2}KD^{1/2}\), \(B=PTP\),
   \[
   \sup_{K}\|T-B\|=\frac{M a^2 b}{2a-b}.
   \]
   The extremum is attained on a two-state block with \(D=\mathrm{diag}(a^2,b^2)\) and an explicit rank-one \(K\). This resolves the optimal PSD/compression norm-tail constant left open by earlier working reports (the report rank-one "sharpness" was invalid; the two-state ratio is not universally \(1/4\)).
2. **Sharp Wilson-slice tail.** On the 4D SU(2) `(1,1,1)` spatial slice with character cutoff \(N\), \(a=c_0^{3/2}\), \(b=\eta_N=a\sqrt{r_N}\), \(M=e^{3\beta}\), \(r_N=c_{N+1}/c_0=I_{N+2}(\beta)/I_1(\beta)\), hence
   \[
   \delta_N^{\sharp}(\beta)=e^{3\beta}\frac{c_0^3\sqrt{r_N}}{2-\sqrt{r_N}}
   =\frac{\delta_N^{\mathrm{report}}(\beta)}{4-r_N},\qquad
   \rho_N^{\sharp}=\frac{\sqrt{r_N}}{2-\sqrt{r_N}}=\frac{\rho_N^{\mathrm{report}}}{4-r_N}.
   \]
   The improvement factor is \(4-r_N\in(3,4)\) (asymptotically \(4\) at weak character tail, \(3\) at \(r_N=1\)). The trace tail \(M\,\mathrm{Tr}(D_Q)\) remains sharp in the same class.
3. **Certified rational ceilings.** Exact Bessel/exp interval arithmetic certifies \(\rho_N^\sharp,\delta_N^\sharp\) for \(\beta\in[0.05,2]\), \(N\le20\) (`tables/sharp_tail_table.csv`, `logs/sharp_tail.log`). The exact identity \(\delta_N^{\mathrm{report}}/\delta_N^\sharp=4-r_N\) is interval-checked. Cutoffs for a fixed relative norm tail drop by up to two character levels (e.g. at \(\beta=2\), \(1\%\) target \(N:6\to5\); \(0.1\%\) \(N:8\to7\); \(0.01\%\) \(N:10\to9\)); exact \(N_{\min}\) tables are below. Relative radius still tends to \(1\) as \(\beta\to\infty\) for fixed \(N\), so no fixed cutoff is uniform along weak-coupling tuning.
4. **Recertified `(1,1,1)` combined brackets.** Replacing \(\delta_N^{\mathrm{report}}\) by the sharp \(\delta_N^\sharp\) and re-evaluating exact rational \(\mathrm{Tr}(DQ_N)\)-tails shrinks all report conditional \(X(1)\) intervals by a factor \(\approx 4\) (widths \(0.250\)-\(0.259\) of published; e.g. \(\beta=0.5,N=4\): \(X(1)\in[0.498479378,0.504169900]\) vs report \([0.490034482,0.512735354]\)). The truncated entries are still the report floating quadrature inputs, so these remain conditional on exact truncated matrix entries; the tail half is exact rational. The finite-box failure \(X(1)\gg c=1/8192\) is unchanged.
5. **Consumer bridge.** For any spatial box with \(L\) links and \(P\) plaquettes and any coordinate character cutoff, the same theorem gives
   \(\delta_N^\sharp=e^{\beta P}c_0^L\sqrt{r_N}/(2-\sqrt{r_N})\), uniformly for 4D, 3D/2+1D and 2D testbeds and finite-group character cutoffs with the obvious \(r_N=(D_Q^{\max}/D_P^{\max})\). Exact finite testbeds with no cutoff (4D Z2 \(2^3\), 2+1D Z2 \(4\times4\), 2D SU(2) torus) are unchanged and remain toy diagnostics.

## 1. Sharp compression theorem

**Theorem 1 (sharp norm tail).** Let \(\mathcal H=\mathcal H_P\oplus\mathcal H_Q\), \(P\) the projection onto \(\mathcal H_P\), \(D=D_P\oplus D_Q\ge0\) with \(\|D_P^{1/2}\|\le a\), \(\|D_Q^{1/2}\|\le b\), \(0<b\le a\). Let \(K\) be bounded self-adjoint with \(0\le K\le M I\), \(M>0\), and put \(T=D^{1/2}KD^{1/2}\), \(B=PTP\). Then
\[
\|T-B\|\le \frac{M a^2 b}{2a-b}.
\]
Moreover the constant is optimal: for every \(0<b\le a\) there is a two-dimensional example attaining equality.

**Proof.** Write \(x=(u,v)\in\mathcal H_P\oplus\mathcal H_Q\) with \(\|u\|^2+\|v\|^2=1\), and \(w=D_Q^{1/2}v\). If \(w=0\) then \(\langle (T-B)x,x\rangle=0\). Otherwise put \(\hat w=w/\|w\|\), \(d=\langle \hat w,(K/M)\hat w\rangle\in[0,1]\), and \(\zeta=\|w\|/b\in[0,1]\) (since \(\|w\|\le b\|v\|\le b\)). For every unit \(u'\in\mathcal H_P\), the \(2\times2\) compression of \(K/M\) onto \(\mathrm{span}\{u',\hat w\}\) lies between \(0\) and \(I\); with diagonal entries \(a'\in[0,1]\), \(d\) and off-diagonal \(c'\),
\[
|c'|^2\le\min(a'd,(1-a')(1-d))\le d(1-d).
\]
(For fixed \(d\), \(\max_{a'\in[0,1]}\min(a'd,(1-a')(1-d))=d(1-d)\) at \(a'=1-d\).) Hence \(\|P K\hat w\|\le M\sqrt{d(1-d)}\). Now \(T-B\) has blocks \(\begin{pmatrix}0&D_P^{1/2}K_{PQ}D_Q^{1/2}\\ D_Q^{1/2}K_{QP}D_P^{1/2}&D_Q^{1/2}K_{QQ}D_Q^{1/2}\end{pmatrix}\), so
\[
|\langle (T-B)x,x\rangle|
\le 2\|D_P^{1/2}u\|\,\|K_{PQ}w\|+\langle w,K_{QQ}w\rangle
\le M\Big(2ab\,\zeta\|u\|\sqrt{d(1-d)}+b^2\zeta^2 d\Big).
\]
Since \(\|v\|\ge\zeta\) and \(\|u\|^2+\|v\|^2=1\), we have \(\|u\|\le\sqrt{1-\zeta^2}\). Let \(\eta=\zeta\sqrt d\in[0,1]\). Because \(\zeta^2,d\in[0,1]\) with product \(\eta^2\), AM-GM gives \(\zeta^2+d\ge2\eta\), hence \((1-\zeta^2)(1-d)\le(1-\eta)^2\). Therefore
\[
|\langle (T-B)x,x\rangle|
\le M\big(2ab\,\eta(1-\eta)+b^2\eta^2\big)
= M\big(2ab\,\eta-(2ab-b^2)\eta^2\big)
\le \frac{M a^2b}{2a-b},
\]
the quadratic maximum occurring at \(\eta=a/(2a-b)\in(0,1]\). Since \(T-B\) is self-adjoint, \(\|T-B\|=\sup_{\|x\|=1}|\langle (T-B)x,x\rangle|\), proving the bound. ∎

**Sharpness.** On \(\mathbb C^2\), take \(D=\mathrm{diag}(a^2,b^2)\), \(P=\mathrm{diag}(1,0)\), \(\varrho=a/(2a-b)\in[\tfrac12,1]\), and
\[
K=M\begin{pmatrix}1-\varrho&q\\ q&\varrho\end{pmatrix},\qquad q=\sqrt{\varrho(1-\varrho)}.
\]
This \(K\) is PSD with trace \(M\) and determinant \(0\), hence \(0\le K\le MI\). The residual is
\[
T-B=M\begin{pmatrix}0&abq\\ abq&b^2\varrho\end{pmatrix},
\]
whose largest eigenvalue is \(M(b^2\varrho+\sqrt{b^4\varrho^2+4a^2b^2q^2})/2=M a^2b/(2a-b)\). This proves equality. ∎

**Corollary 1 (sharp trace tail).** Under the same hypotheses, \(\sup_K \mathrm{Tr}(T-B)=M\,\mathrm{Tr}(D_Q)\), attained at \(K=MP_Q\).

*Proof.* \(\mathrm{Tr}(T-B)=\mathrm{Tr}(D_Q^{1/2}K_{QQ}D_Q^{1/2})\le M\mathrm{Tr}(D_Q)\); equality for \(K=MP_Q\). ∎

## 2. Application to the 4D SU(2) `(1,1,1)` Wilson slice

On the `(1,1,1)` spatial torus the normalized transfer operator is \(T=D^{1/2}KD^{1/2}\) with \(D=\mathrm{diag}(\prod_{i=1}^3 c_{n_i})\), \(c_n(\beta)=2I_{n+1}(\beta)/\beta\), and \(K=\omega([U,V])\omega([V,W])\omega([W,U])\), where \(\omega\ge0\), so \(0\le K\le e^{3\beta}I\). The character cutoff \(n_i\le N\) is the coordinate projection \(P\); \(D\) commutes with \(P\). On the retained block \(D_P^{\max}=c_0^3\) (at \(n=(0,0,0)\)), so \(a=c_0^{3/2}\); on the omitted block \(D_Q^{\max}=c_{N+1}c_0^2\), so \(b=\sqrt{c_{N+1}c_0^2}=a\sqrt{r_N}\), with
\[
r_N(\beta)=\frac{c_{N+1}}{c_0}=\frac{I_{N+2}(\beta)}{I_1(\beta)}.
\]
Theorem 1 with \(M=e^{3\beta}\) gives the sharp operator-norm tail
\[
\boxed{\ \delta_N^\sharp(\beta)=e^{3\beta}c_0^3\,\frac{\sqrt{r_N}}{2-\sqrt{r_N}}\ }
\]
and relative to the trivial upper bound \(\|T\|\le e^{3\beta}c_0^3\),
\[
\rho_N^\sharp(\beta)=\frac{\sqrt{r_N}}{2-\sqrt{r_N}}.
\]
report used \(\delta_N^{\mathrm{report}}=e^{3\beta}c_0^3(2\sqrt{r_N}+r_N)\) and \(\rho_N^{\mathrm{report}}=2\sqrt{r_N}+r_N\). Since \((2+\sqrt r)(2-\sqrt r)=4-r\),
\[
\frac{\delta_N^{\mathrm{report}}}{\delta_N^\sharp}=\frac{\rho_N^{\mathrm{report}}}{\rho_N^\sharp}=4-r_N\in(3,4].
\]
For \(\beta\to\infty\) with fixed \(N\), \(r_N\to1\), so \(\rho_N^\sharp\to1\) (while \(\rho_N^{\mathrm{report}}\to3\)): the norm-only relative radius still approaches the trivial value \(1\), and no fixed \(N\) can be uniform along weak-coupling tuning. Notice the theorem uses only \(D\) block maxima, \(0\le K\le e^{3\beta}I\); the bound is sharp in that norm/positivity class, so further improvement must use Wilson-specific structure (factorization/locality of \(K\)).

**Certified exact-rational table.** All \(\delta_N^\sharp,\rho_N^\sharp\) are enclosed by exact outward-rounded rational Bessel intervals (`tables/sharp_tail_table.csv`). Selected values (upper bounds; \(\rho^{\mathrm{report}}_{\rm rel}\) shown for comparison):

| \(\beta\) | \(N\) | \(\rho_N^\sharp\) upper | \(\rho_N^{\mathrm{report}}\) upper | \(\delta_N^\sharp\) upper | ratio interval contains \(4-r_N\) |
|---:|---:|---:|---:|---:|---|
| 0.5 | 4 | \(5.762\times10^{-4}\) | \(2.305\times10^{-3}\) | \(2.835\times10^{-3}\) | yes (~3.999999) |
| 1.0 | 4 | \(3.164\times10^{-3}\) | \(1.266\times10^{-2}\) | \(9.177\times10^{-2}\) | yes (~3.999960) |
| 1.5 | 4 | \(8.327\times10^{-3}\) | \(3.330\times10^{-2}\) | \(1.681\) | yes (~3.999727) |
| 2.0 | 4 | \(1.611\times10^{-2}\) | \(6.444\times10^{-2}\) | \(26.16\) | yes (~3.998994) |

Minimal character cutoff \(N_{\min}\) for relative norm radius \(\rho_N^\sharp\le\varepsilon\) (sharp theorem vs report radius), exact table from `logs/sharp_tail.log`:

| \(\beta\) | \(\varepsilon=10^{-2}\) sharp/report | \(10^{-3}\) sharp/report | \(10^{-4}\) sharp/report | \(10^{-6}\) sharp/report | \(10^{-8}\) sharp/report |
|---:|---|---|---|---|---|
| 0.05 | 1 / 2 | 2 / 3 | 3 / 4 | 5 / 5 | 6 / 7 |
| 0.10 | 2 / 2 | 3 / 3 | 4 / 4 | 5 / 6 | 7 / 8 |
| 0.15 | 2 / 2 | 3 / 4 | 4 / 5 | 6 / 7 | 8 / 8 |
| 0.20 | 2 / 3 | 3 / 4 | 4 / 5 | 6 / 7 | 8 / 9 |
| 0.30 | 2 / 3 | 4 / 4 | 5 / 5 | 7 / 8 | 9 / 10 |
| 0.50 | 3 / 4 | 4 / 5 | 6 / 6 | 8 / 9 | 12 / 12 |
| 0.75 | 3 / 4 | 5 / 6 | 6 / 7 | 9 / 10 | 12 / 14 |
| 1.00 | 4 / 5 | 5 / 6 | 7 / 8 | 10 / 12 | 14 / 14 |
| 1.50 | 4 / 6 | 6 / 7 | 8 / 9 | 12 / 12 | 16 / 16 |
| 2.00 | 5 / 6 | 7 / 8 | 9 / 10 | 14 / 14 | 16 / 18 |

The sharp theorem saves one or two character levels at fixed tolerance; e.g. at \(\beta=2\), \(0.01\%\) needs \(N=9\) instead of \(10\), and \(1\%\) needs \(N=5\) instead of \(6\).

## 3. Recertified conditional intervals on the `(1,1,1)` slice

Using the same conservative rational enclosure of the report `Tr B`, `Tr B^2`, `Tr B^4` inputs as report (relative padding \(10^{-11}+10^{-15}\)), exact exp/log interval arithmetic, exact \(\mathrm{Tr}(DQ_N)\)-upper bounds (`tables/dq_tail_table.csv`), and replacing \(\delta_N^{\mathrm{report}}\) by \(\delta_N^\sharp\), we obtain tighter conditional brackets. Entries are floats rendering rational endpoints; full table in `tables/combined_sharp.csv` (all 15 rows; containment in report published intervals checked by `code/combined_sharp.py`).

| \(\beta\) | \(N=4\) sharp \(X_1\) bracket | width sharp | width report | sharp/report |
|---:|---|---:|---:|---:|
| 0.05 | \([0.038968101,\ 0.038972384]\) | \(4.28\times10^{-6}\) | \(1.71\times10^{-5}\) | 0.250 |
| 0.10 | \([0.080801726,\ 0.080829943]\) | \(2.82\times10^{-5}\) | \(1.13\times10^{-4}\) | 0.250 |
| 0.20 | \([0.172540924,\ 0.172758610]\) | \(2.18\times10^{-4}\) | \(8.71\times10^{-4}\) | 0.250 |
| 0.30 | \([0.273905622,\ 0.274729442]\) | \(8.24\times10^{-4}\) | \(3.29\times10^{-3}\) | 0.250 |
| 0.50 | \([0.498479378,\ 0.504169900]\) | \(5.69\times10^{-3}\) | \(2.27\times10^{-2}\) | 0.251 |

Widths shrink by \(0.250\)-\(0.259\) across all \(N=2,3,4\) rows. Lower endpoints rise and upper endpoints fall; all lower endpoints still exceed \(c=1/8192\) by orders of magnitude, so the fixed-slice \(X(1)>c\) conclusion is unchanged. These remain conditional on exact evaluation of the truncated matrices (report floats; quadrature error caveat from report/029 unchanged); the operator/trace tail part and all interval enclosures above are exact rational.

## 4. Truncation ceilings, testbeds, consumer bridge

- **Exact tail ceiling in the norm-only class.** Theorem 1 says no certificate using only \(D_P^{\max},D_Q^{\max}\) and \(0\le K\le MI\) can improve \(\delta_N\) below \(M a^2b/(2a-b)\); the extremal two-state construction attains it. The trace tail \(M\mathrm{Tr}(D_Q)\) is likewise exact (Corollary 1). Thus \(\delta_N^{\sharp}\) is the optimum of the report proof architecture; going further requires non-norm Wilson input.
- **General boxes/dimensions.** On any spatial lattice with \(L\) links and \(P\) plaquettes, the same character cutoff has \(a=c_0^{L/2}\), \(b=a\sqrt{r_N}\), \(M=e^{\beta P}\), giving \(\delta_N^\sharp=e^{\beta P}c_0^L\sqrt{r_N}/(2-\sqrt{r_N})\) (factor \(4-r_N\) over the triangle-inequality bound). This covers 2+1D/3D/4D spatial boxes and finite-group or Z2 character truncations with \(r_N=D_Q^{\max}/D_P^{\max}\). For exact finite matrices with full support (report's 4D Z2 \(2^3\), 2+1D Z2 \(4\times4\), 2D SU(2) torus) the tail is identically zero; those remain toy diagnostics and do not alter the principal-box target.
- **Referee reconciliation.** report §5.2/report §5 item 5 left the optimal PSD/compression norm constant open; our theorem settles it. report's two-state \(K=\frac12\binom{1\ 1}{1\ 1}\) gives ratio \(\to1/4\) only in the small-\(r\) limit; the exact maximum is \(1/(4-r)\), reaching \(1/3\) at \(r=1\). report's original rank-one construction had ratio \(0\), as report/029 found.

## 5. Files and reproduction (pure Python 3 stdlib)

All under `[internal archive]`:
- `code/interval_exact.py` - outward-rounded rational interval primitives, exact Bessel \(c_n\)/exp/log.
- `code/sharp_tail.py` → `tables/sharp_tail_table.csv`, `logs/sharp_tail.log` - certified \(\delta_N^\sharp,\rho_N^\sharp\), ratio identity, \(N_{\min}\) tables.
- `code/dq_tail.py` → `tables/dq_tail_table.csv`, `logs/dq_tail.log` - exact fixed-point/rational \(\mathrm{Tr}(DQ_N)\) upper bounds.
- `code/combined_sharp.py` → `tables/combined_sharp.csv`, `logs/combined_sharp.log` - recertified conditional `(1,1,1)` brackets.
- `code/checks.py` → `logs/checks.log` - independent checks (random two-state inequality 5000 samples, sharpness construction, exact identity, report table containment, N_min sample, combined containment): **6 PASS / 0 FAIL**.

## 6. Labels and open items

**Labels:** Theorem 1, Corollary 1, sharpness construction, exact Bessel/rational tail identities and interval enclosures: **PROVED** (finite algebra/rational arithmetic; sharpness is an explicit **COUNTEREXAMPLE** to any norm-only improvement below \(\delta_N^\sharp\)). Recertified `(1,1,1)` combined brackets: **PROVED-CONDITIONAL** on exact evaluation of the report truncated matrix entries (floating quadrature inputs; tail proof unconditional). Numerical comparisons with earlier working reports tables: **NUMERICAL**. Actual 4D SU(2) Wilson principal-box \(X_N(s)\le1/8192\) at \(\beta_{\rm eff}=O(1)\), \((U1)/(U2)/(P)/(B_{\rm tun})/E\), and the mass gap: **OPEN**.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
