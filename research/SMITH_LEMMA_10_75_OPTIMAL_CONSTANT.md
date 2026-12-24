# Exact optimal constant in Smith's dyadic defect-doubling lemma

## Integrator card

- **Exact claims / labels:** (1) The exact minimum of the four-step scalar-envelope constant in Step 5 of Smith's Lemma 10.75 is the rational number $C_{\rm opt}=68.182209174104400744783602099871\ldots$ (`PROVED`: exact `Fraction` recurrence plus elementary monotonicity proof); every admissible Step-5 tuple satisfies $C\ge C_{\rm opt}$, with equality iff it is the exact optimal tuple. (2) Consequently Smith's Lemma 10.75 and Proposition 10.76 hold with $C_*=C_{\rm opt}$: $q_{\rm opt}=C_{\rm opt}s_*=0.995360717870137237\ldots<1$, and the seed-to-gap rate satisfies $m_{\ell_0}\ge\ell_0^{-1}\log(1/q_{\rm opt})>93/(20000\,\ell_0)=0.00465/\ell_0$ (`PROVED` exact arithmetic for the bound; `PROVED-CONDITIONAL` on the unchanged Hypothesis E / fixed-box seed and the rest of the existence chain). (3) An explicit compact rational certificate with 5-decimal parameters gives $C_5=68.182583437063041622\ldots<C_{\rm prev}=68.18384=426149/6250$ and $1-C_5s_*>23/5000$ (`PROVED`).
- **Scope:** Exact optimization only within the four-step scalar envelope used in Smith's Lemma 10.75 Step 5 (fixed rational majorant $\varrho(u)=(1+u/6)/(1-u/3)$, fixed threshold $s_*=2/137$, four steps $b_0,\ldots,b_3$). It is not a global optimum over all possible proofs, and it proves no analytic estimate. Actual 4D SU(2) Wilson existence, mass gap, Hypothesis E, the OPE input, the Ward input and the Remark 4.7 source reading remain `OPEN`.
- **Constants:** Smith printed $C_*=1708/25=68.32$, $q_*=3416/3425$; prior certified $C_{\rm prev}=426149/6250=68.18384$, $q_{\rm prev}=426149/428125$, $1-q_{\rm prev}=1976/428125$; exact optimum $C_{\rm opt}=68.182209174104400744\ldots$ with $68182209/10^6<C_{\rm opt}<68182210/10^6$ and $681822091741/10^{10}<C_{\rm opt}<681822091742/10^{10}$; $q_{\rm opt}=2C_{\rm opt}/137=0.995360717870137237\ldots$; $1-q_{\rm opt}=0.004639282129862762849\ldots$; $C_{\rm prev}-C_{\rm opt}=0.001630825895599\ldots>1/625$; $-\log(q_{\rm opt})>1-q_{\rm opt}+(1-q_{\rm opt})^2/2+(1-q_{\rm opt})^3/3=0.004650076882\ldots>93/20000$.
- **Files:** `REPORT.md`; `certify.py` -> `certify.log` (51 PASS / 0 FAIL, pure stdlib, deterministic, no file reads); `certificate.json` (exact 1449-digit numerator / 1447-digit denominator, decimals, SHA-256 digests); `locator_check.py` -> `locator_check.log` (20 PASS / 0 FAIL, read-only anchor check).
- **One-line public summary:** The exact minimum of Smith's four-step scalar-envelope constant is $C_{\rm opt}=68.1822091741044\ldots$, certified with exact rational arithmetic; it improves the dyadic defect-doubling constant from $68.18384$ and the conditional gap-rate coefficient from $0.0046$ to $0.00465$.
- **Opening exploited:** The prior campaign's numerical optimality diagnostic for the Lemma 10.75 scalar envelope ($c(b)$ strictly increasing; $C_{\rm opt}\approx 68.1822091741$) that left the exact optimum and a compact certificate open, together with the line-locked Smith TeX anchors `sec09.tex:4136-4350` (SHA-256 `7f6e2d7e9ae9cc2d8d47cb4aa17c65c7e3c2c8d1597e37521816a82f607149ff`).
- **Ledger item moved:** C13-L7 (seed-to-gap constant in the construction of the continuum measure); consumer C13-L1/L8.

---

## 1. Setting: the scalar envelope in Smith's Lemma 10.75

Smith's Lemma 10.75 ("Dyadic doubling of the defect", `sec09.tex:4157-4302`) assumes the fixed-box seed $\delta_0=D_N(h;\ell_0)\le s_*=2/137$ and proves $\delta_{j+1}\le C_*\delta_j^2$, $0<\delta_j\le C_*^{-1}(C_*\delta_0)^{2^j}$, and the gap bound $\operatorname{gap}(H_{\mathbb T^{(j)}})\ge\ell_0^{-1}\log(1/(C_*\delta_0))$ with the printed constant $C_*=1708/25$. The only place where the numerical constant is chosen is Step 5 (`sec09.tex:4226-4280`).

Step 4 proves, for $0\le u<3$,
$$\varrho(u)=\frac{1+u/6}{1-u/3},\qquad e^u-1\le u\,\varrho(u),$$
and $\varrho$ is strictly increasing: $\varrho'(u)=1/[2(1-u/3)^2]>0$. Step 5 fixes a tuple $(b_0,b_1,b_2,b_3;c_0,c_1,c_2,c_3)$ of nonnegative rationals and verifies
$$b_k s_*<\frac14,\qquad (b_k s_*\varrho_k)^2<2,\qquad
\frac{b_k^2\varrho_k^2}{2-(b_k s_*\varrho_k)^2}\le c_k\quad(0\le k\le3),$$
$$2b_k+c_k s_*\le b_{k+1}\quad(0\le k\le2),\qquad
C=8c_0+4c_1+2c_2+c_3,$$
where $\varrho_k=\varrho(b_k s_*)$. Then the induction gives $\mathsf p_\mu(v_0+w)\le b_k\delta$ whenever at most $k$ entries of $w$ equal 2, and expanding $\mathsf D(v_0+\mathbf1)$ gives $\mathsf D(v_0+\mathbf1)\le C\,\delta^2$.

For the exact optimization, define for $b\ge0$
$$u=bs_*,\qquad v(u)=u\,\varrho(u),\qquad
c(b)=\frac{b^2\varrho(u)^2}{2-v(u)^2}\quad\text{when }v(u)^2<2.$$
Because $\delta\le s_*$ and $\delta\mapsto (b\delta\varrho(b\delta))^2/(2-(b\delta\varrho(b\delta))^2)$ is increasing on the feasible interval, the inequality required for all $\delta\in[0,s_*]$ is exactly $c_k\ge c(b_k)$ with $v(b_k s_*)^2<2$.

**Admissible Step-5 tuple.** Call $(b_0,\ldots,b_3;c_0,\ldots,c_3)\in\mathbb Q_{\ge0}^8$ admissible if $b_0\ge1$, $v(b_k s_*)^2<2$ and $c_k\ge c(b_k)$ for $0\le k\le3$, and $b_{k+1}\ge2b_k+c_k s_*$ for $0\le k\le2$. These are precisely the numerical hypotheses checked in Smith's Step 5, except that Smith's extra harmless checks $b_k s_*<1/4$ are implied on the optimal tuple (and are rechecked in `certify.py`).

## 2. Exact optimum: theorem and proof

### Lemma 1 (strict monotonicity of $c$; `PROVED`)

On the feasible interval $0\le b<b_{\max}$ where $v(b s_*)^2<2$, the function $c(b)$ is strictly increasing.

**Proof.** For $0\le u<3$, $\varrho(u)>0$ and $\varrho'(u)=1/[2(1-u/3)^2]>0$, so $v(u)=u\varrho(u)$ is strictly increasing ($v'(u)=\varrho(u)+u\varrho'(u)>0$). Put $w(v)=v^2/(s_*^2(2-v^2))$; then $w'(v)=4v/[s_*^2(2-v^2)^2]>0$ on $0\le v<\sqrt2$, and $c(b)=w(v(b s_*))$. A composition of strictly increasing maps is strictly increasing; the pole at $v=\sqrt2$ is excluded by the feasible condition. $\square$

### Theorem 1 (exact optimal constant; `PROVED`)

Define the rational sequence
$$b_0^*=1,\qquad c_k^*=c(b_k^*),\qquad b_{k+1}^*=2b_k^*+c_k^*s_*\quad(k=0,1,2),$$
and
$$C_{\rm opt}=8c_0^*+4c_1^*+2c_2^*+c_3^*.$$
Then:
1. $(b_0^*,\ldots,b_3^*;c_0^*,\ldots,c_3^*)$ is an admissible Step-5 tuple and $b_0^*<b_1^*<b_2^*<b_3^*$, with $(b_k^*s_*\varrho(b_k^*s_*))^2<2$ and $b_k^*s_*<1/4$.
2. Every admissible tuple satisfies $c_k\ge c_k^*$ and $b_k\ge b_k^*$ for $0\le k\le3$, hence $C\ge C_{\rm opt}$; equality holds iff the tuple equals the optimal tuple.
3. $C_{\rm opt}$ is an exact rational number (the reduced fraction has a 1449-digit numerator and a 1447-digit denominator), with
   $$68.182209174104400744783602099871\ldots=C_{\rm opt},\qquad
   \frac{681822091741}{10^{10}}<C_{\rm opt}<\frac{681822091742}{10^{10}},$$
   and $C_{\rm opt}<426149/6250<1708/25$.

**Proof.** (1) $s_*=2/137$, $\varrho(s_*)=412/409$, $c_0^*=1592962568/3139357601\approx0.50741673$, and $b_1^*=6301970130/3139357601\approx2.00740754$. The remaining entries are positive rationals by the same formula; exact computation gives $b_2^*\approx4.04511917$, $b_3^*\approx8.21721427$ and $b_3^*s_*\approx0.11995933<1/4$, with $\max_k(b_k^*s_*\varrho(b_k^*s_*))^2<0.0151<2$ (all exact checks in `certify.py` A2-A7). Since $c_k^*>0$, $b_{k+1}^*>2b_k^*>b_k^*$.

(2) Let $(b,c)$ be admissible. $b_0\ge1=b_0^*$. Inductively, if $b_k\ge b_k^*$, feasibility gives both $b_k<b_{\max}$ and $b_k^*<b_{\max}$, and Lemma 1 gives $c_k\ge c(b_k)\ge c(b_k^*)=c_k^*$. Then
$$b_{k+1}\ge2b_k+c_ks_*\ge2b_k^*+c_k^*s_*=b_{k+1}^*.$$
Hence $C=\sum_{k=0}^3 2^{3-k}c_k\ge\sum_{k=0}^3 2^{3-k}c_k^*=C_{\rm opt}$. If any inequality is strict, then (using $c_k^*>0$ and strict monotonicity of $c$ on the feasible interval) that strictness propagates to $C>C_{\rm opt}$; thus equality forces $b_0=1$, $c_k=c_k^*$, $b_k=b_k^*$ for all $k$.

(3) $s_*$ and $\varrho$ are rational and $c(b)$ is a rational function, so all $b_k^*,c_k^*,C_{\rm opt}$ are exact rationals. The bracket and comparisons are exact integer/rational checks (`certify.py` A7-A8, B2-B5). $\square$

### Corollary 1 (sharpened Lemma 10.75 and gap rate; `PROVED` algebra)

Let $\delta_0\le s_*$ and let $\delta_j$ be as in Smith's Lemma 10.75. Then for every $j\ge0$,
$$\delta_{j+1}\le C_{\rm opt}\delta_j^2,\qquad
0<\delta_j\le C_{\rm opt}^{-1}q_{\rm opt}^{\,2^j},\qquad
\operatorname{gap}(H_{\mathbb T^{(j)}})\ge\ell_0^{-1}\log(1/q_{\rm opt})>\frac{93}{20000\,\ell_0}>\frac{23}{5000\,\ell_0}>\ell_0^{-1}\log(3425/3416),$$
with $q_{\rm opt}=C_{\rm opt}s_*=2C_{\rm opt}/137=0.995360717870137237\ldots$ and $1-q_{\rm opt}=0.004639282129862762849\ldots$. In the notation of Proposition 10.76 with $q=C_{\rm opt}\sup_{N\ge K}D_N(h;\ell_0)\le q_{\rm opt}$ and $m_{\ell_0}=\ell_0^{-1}\log(1/q)$ one has $m_{\ell_0}\ge\ell_0^{-1}\log(1/q_{\rm opt})>93/(20000\,\ell_0)$, and for every $j\ge1$
$$\vartheta(2^{j-1}\ell_0/a_N)\le 2C_{\rm opt}^{-1}q^{2^{j-1}}
=2C_{\rm opt}^{\,2^{j-1}-1}\Bigl(\sup_{N\ge K}D_N(h;\ell_0)\Bigr)^{2^{j-1}}.$$
The trace bound equals Smith's at $j=1$ (both give $2\sup D_N$) and is strictly sharper than Smith's for every $j\ge2$, with worst-case ratio $(C_{\rm opt}/C_*)^{2^{j-1}-1}$ (about $0.997983$ at $j=2$).

**Proof.** Steps 1-4 and 6-7 of Smith's proof use only the Step-5 inequalities and $C s_*<1$; Theorem 1 gives these with $C=C_{\rm opt}$, so the same induction yields $\delta_{j+1}\le C_{\rm opt}\delta_j^2\le q_{\rm opt}\delta_j\le\delta_j\le s_*$, $q_j=C_{\rm opt}\delta_j\le q_{\rm opt}^{2^j}$ and $\delta_j=q_j/C_{\rm opt}\le C_{\rm opt}^{-1}q_{\rm opt}^{2^j}$. Positivity is Smith's $\delta_j\ge8\mathsf p_\mu(j\mathbf1)>0$. For the gap, $\vartheta(n)\le\delta_j/4<(C_{\rm opt}^{-1}/4)q_{\rm opt}^{2^j}<q_{\rm opt}^{2^j}$ because $4C_{\rm opt}>1$, then use the lattice-structure proposition (iv) exactly as in Smith Step 7. For the elementary bound, put $x=1-q_{\rm opt}\in(0,1)$; then $-\log(q_{\rm opt})=-\log(1-x)=\sum_{m\ge1}x^m/m>x+x^2/2+x^3/3=0.004650076882\ldots>93/20000$ (exact `Fraction` check B9), and $93/20000>23/5000>9/3425>0$, while $\log(3425/3416)<\log(1/(3416/3425))$ etc. as in Smith. Proposition 10.76's proof uses only $0<q\le C s_*<1$ and the Lemma 10.75 bounds, so substituting $C_{\rm opt}$ for $C_*$ gives its conclusions verbatim; the trace display uses $2C_{\rm opt}^{-1}q^k=2C_{\rm opt}^{k-1}\delta^k$ with $k=2^{j-1}$ and $\delta=\sup D_N$. $\square$

**Remark (improvement over the prior certified constant).** The prior campaign certified $C_{\rm prev}=426149/6250=68.18384$ from rounded parameters, with $q_{\rm prev}=426149/428125$ and $1-q_{\rm prev}=1976/428125>23/5000$, giving gap coefficient $>0.0046$. Theorem 1 gives the exact floor $C_{\rm opt}<C_{\rm prev}$ with $C_{\rm prev}-C_{\rm opt}=0.001630825895599\ldots>1/625$, $q_{\rm opt}<q_{\rm prev}$ with difference $2.3807677\cdot10^{-5}$, and raises the certified gap coefficient from $0.0046$ to $0.00465$ (actual series lower bound $0.004650076882\ldots$; actual $-\log q_{\rm opt}\approx0.004650077$). All prior constants remain valid; no inherited value is refuted.

## 3. Exact certificate data and a compact rational certificate

**Exact optimal tuple (first entries).**
$$b_0^*=1,\qquad b_1^*=\frac{6301970130}{3139357601},\qquad
b_2^*=\frac{425891528133566419232441489229123415828301569179060684360}{105285285930780031822366959678759805981755342573680848241},$$
$$c_0^*=\frac{1592962568}{3139357601},\qquad
c_1^*=\frac{69617523359285313369824619538723309823262792450}{33537207069765745945158083849256842270055026641},$$
and in decimal
$$(b_0^*,b_1^*,b_2^*,b_3^*)=(1,\ 2.00740754350271930,\ 4.04511916711295669,\ 8.21721426549230862),$$
$$(c_0^*,c_1^*,c_2^*,c_3^*)=(0.507416729936272080,\ 2.07582948736498900,\ 8.69785129174807425,\ 38.4238548016581196).$$

**Exact optimal constant.** $C_{\rm opt}=8c_0^*+4c_1^*+2c_2^*+c_3^*$ is stored in full in `certificate.json` (1449-digit numerator, 1447-digit denominator). Digests:
- SHA-256 of the reduced fraction string `num/den`: `aebe4e144ec2303451b3d071a1b2485a6039e4aaae7005218abd9bb320cc3efc`;
- SHA-256 of the numerator: `dffac0339030fac27f31d356f9615a5cc3586ddc13c6ca6c7f0c73a3d67185b2`;
- SHA-256 of the denominator: `e04892ea87bbde542eafa1a51d1ec33d0a90f013777e21abd7eb6cdb1aa4792d`.

**Compact explicit rational certificate.** Take $b_0=1$ and recursively round up to 5 decimals:
$$b_1=\frac{200741}{100000},\qquad b_2=\frac{404513}{100000},\qquad b_3=\frac{205431}{25000},\qquad c_k=c(b_k).$$
Then $c_0=1592962568/3139357601$, and every Step-5 inequality holds with $b_{k+1}\ge2b_k+c_ks_*$ (all exact). The constant is
$$C_5=\frac{1272324490103238041120048099185918221023692263935022014617003325540706611286574641826844895639743}{18660549746955192506700801418932860425207967333410735045944252124406587713591777602300102213404}=68.182583437063041622\ldots,$$
with $C_{\rm opt}<C_5<C_{\rm prev}$, $q_5=2C_5/137=0.995366181562964111\ldots$ and $1-q_5=0.004633818437035888\ldots>23/5000$. This gives a hand-checkable 5-decimal certificate already strictly better than $C_{\rm prev}$, while $C_{\rm opt}$ is the exact floor.

## 4. Checks, controls, and source anchors

**`certify.py` -> `certify.log`: 51 PASS / 0 FAIL.** Pure stdlib (`fractions`, `decimal`, `hashlib`, `json`, `os`, `sys`), deterministic (two reruns byte-identical), no file reads; all decisions use exact `Fraction`. Sections:
- **A (21 checks):** the optimal tuple satisfies every Step-5 inequality, with equality in the squaring and recursion inequalities; $b_k^*$ strictly increases; $C_{\rm opt}=8c_0^*+4c_1^*+2c_2^*+c_3^*>0$.
- **B (11 checks):** $C_{\rm opt}<C_{\rm prev}<C_*$, $C_{\rm prev}-C_{\rm opt}>1/625$; exact brackets $681822091741/10^{10}<C_{\rm opt}<681822091742/10^{10}$ and $68182209/10^6<C_{\rm opt}<68182210/10^6$; $q_{\rm opt}<q_{\rm prev}<q_*=3416/3425<1$; $1-q_{\rm opt}>4639/10^6>23/5000>9/3425$; series lower bound $x+x^2/2+x^3/3>93/20000$; prior $1-q_{\rm prev}=1976/428125>23/5000$.
- **C (10 checks):** independent re-verification of Smith's printed tuple $(1,251/125,4047/1000,4111/500;51/100,52/25,871/100,77/2)$ and of the prior rounded tuple $(1,200742/100000,404515/100000,821730/100000;50742/100000,207587/100000,869800/100000,3842500/100000)$, confirming $C_*=1708/25$, $q_*=3416/3425$, $C_{\rm prev}=426149/6250$, $q_{\rm prev}=426149/428125$.
- **D (9 checks):** 65-point exact-grid corroboration that $c$, $\varrho$ and $u\varrho(u)$ are strictly increasing; corruption controls: lowering $b_0$ below 1 violates $b_0\ge1$; lowering any $b_k^*$ ($k=1,2,3$) by $10^{-12}$ violates the recursion; lowering any $c_k^*$ by $10^{-12}$ violates $c_k\ge c(b_k)$; naive independent 6-decimal upward rounding of all $b_k^*$ is not a valid certificate (the recursion fails at $k=1$); the recursive 5-decimal tuple is valid with $C_{\rm opt}<C_5<C_{\rm prev}$ and $1-C_5s_*>23/5000$.

**`locator_check.py` -> `locator_check.log`: 20 PASS / 0 FAIL.** Read-only: verifies `sec09.tex` size 290635 bytes and SHA-256 `7f6e2d7e9ae9cc2d8d47cb4aa17c65c7e3c2c8d1597e37521816a82f607149ff`, the exact anchor tokens at lines 4154, 4157, 4220, 4221, 4226, 4230, 4239, 4241, 4257, 4279, 4304, 4308, 4316, and confirms that the prior report contains the numerical optimality diagnostic and the constants $C_{\rm opt}\approx68.1822091741$, $C_{\rm prev}=426149/6250$.

## 5. Red-team audit and limits

1. **No new analytic input and no circularity.** The proof uses only Smith's Lemma 10.75 Step-5 algebraic framework and exact rational arithmetic; it never assumes the conclusion. The gap bound is derived in the same way as Smith's, with $C_{\rm opt}s_*<1$ checked exactly.
2. **Scope of optimality.** Theorem 1 is exact for all Step-5 tuples valid on $[0,s_*]$ with the fixed majorant $\varrho$. A different majorant (e.g. the exact $e^u-1$) or a proof not of this finite-envelope form could in principle do better; no claim is made there.
3. **Monotonicity domain.** $c(b)$ is strictly increasing only on the feasible interval $v(bs_*)^2<2$; every admissible tuple lies in this interval by definition, and the optimal $b_3^*s_*\approx0.12$ is far inside it. The grid checks D1-D2 are corroboration; the proof is the derivative argument of Lemma 1.
4. **Prior constants.** Smith's $C_*=1708/25$ and the prior $C_{\rm prev}=426149/6250$ and their certificates are re-verified and remain valid; they are not errata. The exact optimum differs from the prior numerical diagnostic only by giving an exact rational identity and a proof of minimality.
5. **No actual-Wilson promotion.** Everything is conditional on Smith's Hypothesis E (fixed-box seed $D_N(h;\ell_0)\le2/137$, or its listed equivalent forms) and the rest of the existence chain, with the Remark 4.7 source reading still `PROOF SKETCH WITH GAPS`. Actual 4D SU(2) Wilson existence, uniqueness, mass gap, all-field E1/E4/Wightman, OPE input, Ward input and Clay remain `OPEN`.

## 6. Reproduction and final labels

```sh
python3 certify.py          # writes certify.log (51 PASS / 0 FAIL) and certificate.json
python3 locator_check.py    # read-only anchors; 20 PASS / 0 FAIL
```

**Final labels.** `PROVED`: Lemma 1, Theorem 1, Corollary 1 algebra, exact brackets and hashes, compact certificate $C_5$, all 51 checks in `certify.py`, all 20 locator checks. `PROVED-CONDITIONAL`: Smith Lemma 10.75 / Proposition 10.76 conclusions with $C_*=C_{\rm opt}$ under Hypothesis E and the unchanged existence chain. `NUMERICAL` (diagnostic only): decimal printouts of the exact rationals; they are not inputs to any decision. `OPEN`: Hypothesis E, the OPE and Ward inputs, the Remark 4.7 source reading, all-field E1/E4/Wightman, uniqueness, mass gap, Clay problem.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
