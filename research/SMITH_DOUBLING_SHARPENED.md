# Certified sharpening of Smith’s dyadic defect-doubling constant and continuum gap rate

**Campaign C18 (E4 computation/certification).** Work dir: `the working archive`.
**Inputs:** Smith TeX `sec09.tex:4136-4350` (Lemma 10.75, Prop. 10.76), `research/SMITH_AUDIT.md`, `research/OS_TRANSFER_GAP.md`, `research/E_ROUTES.md`.
**Companion:** `certify.py` (pure-stdlib `Fraction` certificate; `python3 certify.py`).

## Result (theorem, conditional only on Smith’s E as in the original lemma)

Smith’s Lemma 10.75 proves: if \(\delta_0=D_N(h;\ell_0)\le s_*=2/137\), then with \(C_*=1708/25\) and \(q=C_*\delta_0\),
\[
\delta_{j+1}\le C_*\delta_j^2,\qquad
\operatorname{gap}(H_{\mathbb T^{(j)}})\ge \ell_0^{-1}\log(1/q),
\qquad \vartheta(2^{j-1}\ell_0/a_N)\le 2C_*^{-1}q^{2^{j-1}} .
\]
We replace Smith’s rounded constants by a certified rational choice and obtain:

\[
\boxed{\ C_{\rm new}=\frac{426149}{6250}=68.18384\ <\ \frac{1708}{25}=68.32\ }
\]
with the same proof as Smith Step 5, using
\[
(b_0,b_1,b_2,b_3)=(1,\,2.00742,\,4.04515,\,8.21730),\quad
(c_0,c_1,c_2,c_3)=(0.50742,\,2.07587,\,8.69800,\,38.42500).
\]
All exact rational inequalities required in Smith’s proof hold (`certify.py`: `c_k >= c_of_b(b_k)`, `b_{k+1} >= 2 b_k + c_k s_*`, \(C_{\rm new}<1708/25\), \(q_{\rm new}<1\)); hence the same algebra gives, for every \(N\ge K\) and \(j\ge0\),
\[
\delta_{j+1}\le C_{\rm new}\delta_j^2,\quad
0<\delta_j\le C_{\rm new}^{-1}q_{\rm new}^{\,2^j},\quad
\operatorname{gap}(H_{\mathbb T^{(j)}})\ge \ell_0^{-1}\log(1/q_{\rm new})\ge \frac{23}{5000\,\ell_0},
\quad
\vartheta(2^{j-1}\ell_0/a_N)\le \frac{2}{C_{\rm new}}\,q_{\rm new}^{\,2^{j-1}}\ (j\ge1),
\]
where \(q_{\rm new}=2C_{\rm new}/137=426149/428125\approx0.995397\), \(1-q_{\rm new}=1976/428125\approx0.004615>23/5000\), and \(-\log q_{\rm new}>1-q_{\rm new}>23/5000\) (actual \(\approx0.004626\)). Under Smith’s E assumption this improves the certified uniform physical gap constant from \(\log(3425/3416)\approx0.00263120\) to \(>0.0046\) (actual \(\approx0.00463\)): a factor \(>1.75\). The trace estimate retains the form \(2C_{\rm new}^{-1}q_{\rm new}^{2^{j-1}}\) with prefactor \(\approx0.0293325\); for \(j\ge2\) it is strictly sharper than Smith’s because \(q_{\rm new}<q_{\rm Smith}\approx0.997372\).

**Optimality diagnostic (NUMERICAL, exact-arithmetic formula).** With Smith’s exact rational majorant \(\rho(u)=(1+u/6)/(1-u/3)\), \(c(b)=b^2\rho(bs_*)^2/(2-(bs_*\rho(bs_*))^2)\) is strictly increasing in \(b\ge0\), and the minimal admissible sequence is \(b_0=1,\ b_{k+1}=2b_k+c(b_k)s_*\), giving \(C_{\rm opt}\approx68.1822091741\). Thus the certified \(C_{\rm new}=68.18384\) is within \(1.7\times10^{-3}\) of the exact optimum of Smith’s scalar envelope; no substantial further gain is possible from re-choosing \((b_k,c_k)\). Also \(C(0)\to60\) as \(s\to0\), but at the fixed threshold \(s=2/137\) the relevant constant is \(68.1822\).

## Proof audit / red-team

1. **No new analytic input.** The proof is exactly Smith Lemma 10.75 Steps 1-7; only rational constants in Step 5 change. Step 4’s majorant \(e^u-1\le u\rho(u)\) for \(0\le u<3\) is Smith’s derivative check and is unchanged; \(b_3s_*=8.21730\cdot2/137<0.12<3\).
2. **Exact checks.** `certify.py` verifies every inequality with `fractions.Fraction` (no floating point in the certificate). The gap assertion uses \(-\log(1-x)>x\) for \(0<x<1\), so the \(23/5000\) lower bound needs no transcendental numerics.
3. **Consumers.** `Prop. 10.76` proof (`sec09.tex:4332-4349`) and `OS_TRANSFER_GAP` §3.2 use only \(C_*s_*<1\), \(0<\delta_j\le C_*^{-1}q^{2^j}\), and \(2C_*^{-1}\). Replacing \(C_*=1708/25\) by \(C_{\rm new}\) gives the same implication \(E\Rightarrow\) uniform gap + thermal condition \(\Rightarrow\) Hypothesis 10.16 and continuum OS gap, with improved rate \(\approx0.00463/\ell_0\), under the unchanged dyadic condition \(N2^{-j_N}\to0\).
4. **Scope and labels.** `PROVED` deterministic sharpening of Smith Lemma 10.75/Prop. 10.76 and `PROVED` via exact rational certificate (`certify.py`). `PROVED-CONDITIONAL` on Smith’s existence chain for the continuum OS conclusion. Smith’s seed \(E\) (\(D_N\le2/137\)) remains `OPEN` for 4D SU(2) Wilson; this is not an actual-Wilson mass-gap proof. No survey/skeleton and no change to any other constant.

**Public-safe artifacts:** this report and `certify.py`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
