# Sharp UV-transfer theorem for Smith Prop. 4.30: redundancy of the second (4.28) inequality and exact window threshold

**Campaign this report (C18, P4 synthesis/proof thread).** Workdir: `the working archive`. Repro: `python3 sharp_uv_transfer.py > sharp_uv_transfer.log` (**99 PASS / 0 FAIL**, pure Python stdlib, exact `Fraction` arithmetic plus 70-digit `Decimal`; source-locator section reads the local Smith TeX snapshot and a prior report OCR extracts read-only).

**Labels (stated once).** `PROVED`: Theorems 1-3 below, which are exact theorems about the Smith admitted-history band system and finite-dimensional rational algebra. `COUNTEREXAMPLE`: the explicit admitted 2-step histories violating the comparison when C1 fails, and the admitted band histories violating the third (4.31) bound for every `m<n0`. `QUOTE`: primary-text/TeX locator checks. `OPEN`: actual 4D SU(2) Wilson existence/mass gap (`(I1)`, `(I2)`, `E`/Hyp. 10.16, literal L10, all-field OS/E1/E4/Wightman) - unchanged. No toy/conditional statement below is an actual Wilson theorem.

---

## 1. Objects and source locks

From Smith's TeX snapshot `sec03.tex` (local read-only copy in `the working archive`):

- **Admitted history** (line 118): a history `(g_0,\dots,g_n)` is *admitted* if `g_j\in(0,\gamma]` for all `0\le j\le n`; `u_k:=g_k^{-2}`.
- **Window band** (Lemma `s03:lem:band`, lines 2495-2517): for every admitted history through `n` and every `0\le k\le n`,
  \[
  \tfrac12 A(n-k)-2E\le u_k-u_n\le\tfrac32 A(n-k)+2E,
  \qquad |u_{k+1}-u_k|\le D':=\tfrac32 A+2E,
  \]
  and `u_k\ge \frac12(u_n+A(n-k))`.
- **Prop. 4.30** (lines 2679-2730): with `0<\beta_{\rm B}\le1/7`, `\kappa_*>6`, `D'=\frac32A+2E`, assuming
  \[
  D'\gamma^2\le (1+\beta_{\rm B})^2-1 \tag{U1}
  \]
  \[
  2E\gamma^2\le 1-(1+\beta_{\rm B})^{-2} \tag{U2}
  \]
  \[
  (\gamma^2+C_{\kappa_*})\gamma^4\le\theta_{\rm B}, \tag{U3}
  \]
  Smith proves for every admitted history and `0\le m<n\le N`:
  \[
  g_n\le\bigl(1+D'g_n^2(n-m)\bigr)^{1/2}g_m\le(1+\beta_{\rm B})(n-m)^{1/2}g_m,
  \qquad g_m\le(1+\beta_{\rm B})g_n. \tag{4.30c}
  \]

Primary-text status (independently rechecked here from the prior report publisher-PDF OCR extracts): CRE p.255 has the sentence “`β_0>0` can be chosen arbitrarily small, if `g` is sufficiently small” (`cre.txt` line 278); LF2 p.389 has “take `β0 = 1/7`” (`lfr2.txt` line 763); LF2 p.356 has `E_-,E_+` independent of `k,T_\eta,U_k` (`lfr2.txt` line 34); the locator counts `cre.txt: "0.33"` exactly 2 and `lfr2.txt: "0.31"` exactly 1 reproduce prior reports. Smith Remark 4.7 still explicitly says its replacement of the literal two-sided `(0.31)` is “a reading … not a printed statement” (line 590-591), and notes the lower half of `(0.31)` on the last `n_0` steps “would require the last increments … positive” (lines 592-595). All these are `QUOTE` checks at OCR/TeX-snapshot level (no human page-image audit).

---

## 2. Theorem 1 (sharp band-to-comparison criterion; U2 is redundant)

**Theorem 1 (`PROVED`).** Let `A>0`, `E>0`, `0<\beta\le1/7`, `D'=\frac32A+2E`, and set
\[
E_2:=\max\!\left(2E-\frac A2,\,0\right).
\]
For every admitted history satisfying the window band (all three inequalities of Lemma `s03:lem:band`), the comparison conclusion `(4.30c)` holds under the single condition
\[
D'\gamma^2\le \beta(2+\beta)=(1+\beta)^2-1. \tag{C1}
\]
Moreover `(C1)` is necessary and sharp over the admitted band class: if `D'\gamma^2>\beta(2+\beta)`, the two-point admitted history
\[
u_1=\gamma^{-2},\qquad u_0=\gamma^{-2}+D'
\]
satisfies all band inequalities and violates the first comparison at `(m,n)=(0,1)`:
`g_1/g_0=\sqrt{1+D'\gamma^2}>1+\beta`. Consequently Smith's second inequality `(U2)` is **not needed** for Prop. 4.30 as stated for admitted histories.

**Proof.** Fix `0\le m<n\le N`, write `j=n-m\ge1`, and note `u_k\ge\gamma^{-2}` for every `k` because `g_k\le\gamma` (this uses the definition of admitted history; Smith's proof uses only `g_n\le\gamma`).

*First comparison.* From the band, `u_m-u_n\le D'j`. Put `d=u_m-u_n`. If `d\ge0`,
\[
\frac{g_n^2}{g_m^2}=\frac{u_m}{u_n}=1+\frac d{u_n}\le 1+d\gamma^2\le 1+D'j\gamma^2\le (1+\beta)^2j,
\]
where the last inequality is `(C1)` multiplied by `j` and `1\le j`. If `d<0`, then `g_n<g_m\le(1+\beta)\sqrt j\,g_m` trivially. This gives the first comparison in `(4.30c)`.

*Second comparison.* If `u_m\ge u_n` then `g_m\le g_n\le(1+\beta)g_n`. If `u_m<u_n`, the lower band gives
\[
e:=u_n-u_m\le 2E-\tfrac12Aj\le 2E-\tfrac12A\le E_2,
\]
since `j\ge1` and `E_2` is the positive part. Hence
\[
\frac{g_m^2}{g_n^2}=\frac{u_n}{u_m}=1+\frac e{u_m}\le 1+E_2\gamma^2.
\]
Since `E_2\le 2E\le D'`, `(C1)` implies `E_2\gamma^2\le \beta(2+\beta)=(1+\beta)^2-1`, so `g_m\le(1+\beta)g_n`.

*Sharpness.* For `u_1=\gamma^{-2}`, `u_0=\gamma^{-2}+D'`: `u_0-u_1=D'=\frac32A+2E` attains the upper band bound for `j=1`, exceeds the lower bound, `|u_0-u_1|=D'`, and `u_0\ge\frac12(u_1+A)`; both `g_0,g_1\in(0,\gamma]`. The first comparison fails exactly when `1+D'\gamma^2>(1+\beta)^2`, i.e. when `(C1)` fails. `\square`

**Corollary 1.1 (`PROVED`; exact improvement region).** `(U2)` is strictly stronger than the needed bound `E_2\gamma^2\le\beta(2+\beta)` in the parameter region where it binds before `(U1)`. With `(U1)` retained, the old feasible `\gamma^2` threshold is `\min\{\beta(2+\beta)/D',\, [\beta(2+\beta)/(1+\beta)^2]/(2E)\}`, whereas the sharp Theorem 1 threshold is `\beta(2+\beta)/D'`. The second term of the old minimum is strictly smaller exactly when
\[
D'<2E(1+\beta)^2
\iff \frac AE<\frac43\beta(2+\beta)
\]
(at `\beta=1/7`: `A/E<20/49`). There the sharp threshold enlarges admissible `\gamma^2` by the exact factor
\[
\frac{\gamma^2_{\rm new}}{\gamma^2_{\rm old}}
=\frac{2E(1+\beta)^2}{D'}
=1+\frac{2E\beta(2+\beta)-\frac32A}{D'}>1,
\]
at most `(1+\beta)^2` (maximized as `A\to0`; `\gamma` enlarged by at most `1+\beta=8/7`). For `A/E\ge20/49` the old `(U2)` was already redundant with `(U1)`.

**Why Smith's proof lost the improvement.** Smith bounds `g_m^2/g_n^2=u_n/u_m\le(1-2Eg_n^2)^{-1}` (line 2713), which uses `u_m\ge u_n-2E` and `g_n\le\gamma`; setting `u_n=\gamma^{-2}` gives `(1-2E\gamma^2)^{-1}\le(1+\beta)^2`, i.e. `(U2)`. That worst-case configuration has `u_m=\gamma^{-2}-2E<\gamma^{-2}`, hence `g_m>\gamma`: it is **not admitted**. On admitted histories the worst second-comparison ratio is attained at `g_m=\gamma`, `g_n<γ`, giving the sharp `1+E_2\gamma^2` bound above. Thus `(U2)` is an artifact of dropping the constraint `g_m\le\gamma`, not a real obstruction.

**Counterexample at the old boundary (`COUNTEREXAMPLE`, exact rational).** Take `E=10^{12}`, `A=\frac{25}{10}10^{11}=2.5\times10^{11}`, `\beta=1/7`, `\gamma^2=\frac54\,10^{-13}` (`\gamma=3.5355\times10^{-7}<e^{-10}`), so `D'=\frac{19}{8}10^{12}`, `E_2=\frac{15}{8}10^{12}`, `4E\gamma^2=\frac12\le1`. Then old `(U2)` fails:
\[
2E\gamma^2=\tfrac14>\tfrac{15}{64}=1-(1+\tfrac17)^{-2},
\]
while sharp `(C1)` holds:
\[
D'\gamma^2=\tfrac{19}{64}<\tfrac{15}{49}=\beta(2+\beta).
\]
The admitted 2-step history `u_0=\gamma^{-2}`, `u_1=\gamma^{-2}+E_2` satisfies the full band (with equality in the lower band bound) and the second comparison sharply:
\[
\frac{g_0^2}{g_1^2}=\frac{u_1}{u_0}=1+E_2\gamma^2=\frac{79}{64}<\frac{64}{49}=(1+\tfrac17)^2.
\]
The non-admitted configuration `u_1=\gamma^{-2}`, `u_0=\gamma^{-2}-2E` would give `(1-2E\gamma^2)^{-1}=4/3>64/49` but violates `g_0\le\gamma`. All rational identities are checked in `sharp_uv_transfer.log` §B-D.

---

## 3. Theorem 2 (β_B positivity is logically forced; β_B=1/7 is optimal)

**Theorem 2 (`PROVED`).** Fix `A,E,\gamma>0` satisfying `(C1)` for some `\beta\in(0,1/7]`. Since `\beta\mapsto\beta(2+\beta)` is strictly increasing on `(0,\infty)`, the same `(A,E,\gamma)` satisfies `(C1)` with `\beta=1/7`; hence `\beta_{\rm B}=1/7` is without loss of generality for Prop. 4.30 and maximizes the admissible `\gamma` interval. If `\beta_{\rm B}=0`, `(C1)` reads `D'\gamma^2\le0`, impossible for every `\gamma>0` because `D'=\frac32A+2E>0`.

Thus the formal defect flagged by a prior report (`0\le\beta_B` in Smith Thm 4.1(B4) and Lean sites) is substantive at the level of the band proof: `\beta_B>0` cannot be dropped. Conversely, because `\beta_B=1/7` always satisfies the monotone right side, the order “choose `\beta_B` before `\gamma`” is harmless: one may set `\beta_{\rm B}=1/7` first (consistent with CRE p.255 and LF2 p.389) and then choose `\gamma` satisfying the single inequality `D'\gamma^2\le15/49` together with `(U3)` and the other fixed smallness conditions. The clean statement patch is: put `\beta_{\rm B}=1/7` (or `0<\beta_{\rm B}\le1/7`), keep `(U1)` with `\beta_{\rm B}` and replace `(U2)` by no condition; `(U3)` remains unchanged. The exponent condition `\kappa_*>6` (line 2674) is sufficient for Smith's power-sum proof (the factor `g_n^{\kappa_*-6}` works for every `\kappa_*>6>2`); CRE's printed `\kappa_0\ge7` is only a slightly stronger sufficient condition, not an error requiring change.

---

## 4. Theorem 3 (the window `n_0=\lceil 8E/A\rceil` is sharp from the band)

Smith's `(4.31)` third bound (lines 2697-2702) uses
\[
n_0=\lceil 8E/A\rceil,\qquad u_k\ge h+\tfrac14 c_G\,m\log L=h+\tfrac14 A m\quad(m=N-k\ge n_0),\quad u_N=h,
\]
(the identity `c_G\log L=A` follows from line 658). Smith's Remark 4.7 says the corresponding literal lower half of `(0.31)` on the last `n_0` steps does not follow from the band (lines 592-595). The next theorem makes both the caveat and the constant `n_0` exact within the band class.

**Theorem 3 (`PROVED`).** Let `A,E>0`, let `\gamma>0` satisfy `4E\gamma^2\le1`, and let `h\ge\gamma^{-2}+2E`. For every integer `1\le m<n_0=\lceil8E/A\rceil`, define
\[
u_m=h,\qquad u_{m-j}=h+\tfrac12 A j-2E\quad(1\le j\le m). \tag{3.1}
\]
Then:

1. `(u_0,\dots,u_m)` is an admitted history (`g_k=u_k^{-1/2}\in(0,\gamma]` for all `k`) and satisfies every inequality of the Smith band Lemma `s03:lem:band`;
2. it violates the third `(4.31)` bound:
   \[
   u_0-h=\tfrac12 A m-2E<\tfrac14 A m\quad\Longleftrightarrow\quad m<\frac{8E}{A};
   \]
3. at `m=n_0` the same formula satisfies `u_0-h\ge\frac14 A m`; more generally, for every `0<c<A/2` the exact threshold for deriving `u_0-h\ge c\,A m` from the band is `m\ge 2E/(A/2-c)`.

**Proof.** *Admittedness:* for `j\ge1`, `u_{m-j}\ge h+\frac12A-2E\ge\gamma^{-2}+\frac12A>\gamma^{-2}` because `h\ge\gamma^{-2}+2E`; `u_m=h\ge\gamma^{-2}`. Hence all `g_k\le\gamma`.

*Band lower/upper:* For pairs with `n=m` and `k=m-j` (`j\ge1`), `u_k-u_m=\frac12Aj-2E`, which equals the lower bound; for `k>m-j` among nonterminal indices, `u_{m-j}-u_{m-i}=\frac12A(i-j)` (`i>j\ge1`), which lies in `[\frac12A(i-j)-2E,\frac32A(i-j)+2E]`. For any pair, the upper bound is immediate since the largest slope is `\frac12A` or terminal slope `u_{m-1}-u_m=2E-\frac12A\le D'`, and the lower band is `\ge -2E` or `\ge \frac12A j-2E`. The envelope inequality holds strictly for pairs among nonterminal indices (difference `\frac12u_n>0`), and for `k=m-j,n=m`:
`u_{m-j}\ge\frac12(h+Aj)\iff \frac12h-2E\ge0\iff h\ge4E`, which holds because `h\ge\gamma^{-2}+2E\ge6E` (`4E\gamma^2\le1\Rightarrow\gamma^{-2}\ge4E`).
*Increments:* `u_{m-j}-u_{m-j-1}=-\frac12A` for `j\ge1`, and `|u_{m-1}-u_m|=|2E-\frac12A|\le\max(2E,\frac12A)\le D'`.

Finally `u_0-h=\frac12Am-2E<\frac14Am` exactly when `m<8E/A`; the integer form is `m<n_0`. At `m=n_0\ge8E/A` the inequality holds. The general threshold follows from `\frac12Am-2E\ge cAm\iff m\ge2E/(A/2-c)`. `\square`

**Scope remark.** Theorem 3 is a statement about the band axioms alone: it proves that no derivation of the third `(4.31)` bound (or literal lower half of `(0.31)`) from the band can work for `m<n_0`, and that `n_0` is the exact band threshold for the coefficient `1/4`. It does **not** assert that an actual Balaban trajectory realizes the extremal sequence `(3.1)`; the actual increment signs are an `OPEN` analytic question, exactly as Smith's Remark 4.7 states.

Certified examples in `sharp_uv_transfer.log` §C: `(A,E)=(1,1)` (`n_0=8`) checks all `m=1,\dots,7` and `m=8`; `(A,E)=(2,1)` (`n_0=4`) checks `m=1,2,3`; `(A,E)=(3,1)` (`n_0=3`) checks `m=1,2`; every band inequality, admittedness, and violation `u_0-h<\frac14Am` is verified in exact `Fraction` arithmetic.

---

## 5. Consumer bridge and remaining proof chain

- **Prop. 4.30 / Theorem 4.8(v) input:** Theorem 1 replaces the two-variable `(U1)+(U2)` check by the single sharp `(C1)` check; Theorem 2 fixes `\beta_{\rm B}=1/7` without loss and confirms `\beta_B>0` is forced; Theorem 3 confirms that the `n_0`-window caveat in Remark 4.7 is not a proof artifact and that the bound `n_0` cannot be improved from the band. This is a strict repair/simplification of the UV-stability transfer segment (`PROVED` at the conditional band-system level; the actual Smith Theorem 4.8(v) remains `PROVED-CONDITIONAL` on the Remark 4.7 source-reading plus the printed Balaban inputs).
- **Consumer constants:** for unknown Balaban constants with `A/E<20/49`, the sharp condition permits `\gamma` up to `8/7` times larger than Smith's `(4.28)` allowed (`\gamma^2` factor `64/49` at `A\to0`), relaxing the smallness window in which later Proposition 4.30/Theorem 4.8(v)-(vii) constants must be chosen; for `A/E\ge20/49` no numerical gain but `(U2)` is redundant, so one fewer inequality must be tracked in the Lean/paper patch.
- **Unchanged open roots:** `(I1)` joining-scale local norm, `(I2)` increment-birth/residual-OPE, `E`/Hypothesis 10.16 mass gap, the actual-Gaussian/flow realization of the extremal band, literal L10, all-field E1/E4/Wightman and contact extensions remain `OPEN`. Nothing here proves actual 4D SU(2) Wilson existence or a mass gap; Clay remains open. The reported source checks are OCR/TeX-snapshot level, not a human page-image audit.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
