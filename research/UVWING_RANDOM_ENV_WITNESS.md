# report - C21 P3: Random-environment Wilson-mixture fine/fibre witness, and scope barriers for `(GC*)`/`(CD−_poly-W)`

**Slot:** report (Campaign C21, Proof/Breach 3) · **Wave:** report · **Work dir:** `working archive/report/`.

**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`.

---

## 0. Verdict at a glance

1. **Actual fixed-coupling 4D SU(2) Wilson status is unchanged.** `(GC*_1)`, `(CD−_poly-W)`, `(CD−_subexp-subseq-W)`, `(SVG-W)` remain **OPEN** for a single fixed-coupling Wilson measure along the UV-wing sequence. Full-range `(H2)_diag` no-go remains `PROVED-CONDITIONAL` on quoted Cor. 166/102 + a fixed-coupling witness/covariance bound. No top-tier/a candidate result actual-Wilson upgrade.

2. **New `PROVED` theorem - random-environment Wilson mixture has an explicit fine/fibre witness along the exact UV-wing aspect sequence.** Let `\Lambda_L=(\mathbb Z/L)^4`, `S(U)=\sum_p(1-\tfrac12\Re\Tr U_p)=\sum_p O_p(U)` (`O_p\in[0,2]`), and let `\mu_\beta` be the 4D SU(2) Wilson measure at coupling `\beta\ge0`. Fix `\beta_*>0` and set the **random-coupling mixture**
   \[
   \mu^{\rm mix}_L:=\tfrac12\,\mu_0+\tfrac12\,\mu_{\beta_*}\quad\text{on }\Lambda_L .
   \tag{0.1}
   \]
   Each component is an exact 4D SU(2) Wilson measure; `\mu^{\rm mix}_L` is gauge-invariant, translation-invariant, and reflection-positive. Let `f_L` be the global plaquette average
   \[
   f_L:=\frac1{6L^4}\sum_{p} O_p,\qquad |f_L|\le2,\qquad \Delta:=\langle O_p\rangle_{\mu_0}-\langle O_p\rangle_{\mu_{\beta_*}}
   =1-m(\beta_*)>0 .
   \tag{0.2}
   \]
   Then for every cube side `n<L` and every `L`,
   \[
   \operatorname{Var}_{\mu^{\rm mix}_L}(f_L)\ \ge\ \frac{\Delta^2}{4}>0,
   \qquad
   E'_n(f_L)\ \le\ \frac{16\,n^4}{L^4}.
   \tag{0.3}
   \]
   Along the UV-wing scales `n_k=n_0 2^k`, `L_k=2^{3k/2}` (`n_0\ge2`, even `k`),
   \[
   \frac{E'_{n_k}(f_{L_k})}{\operatorname{Var}_{\mu^{\rm mix}_{L_k}}(f_{L_k})}\ \le\ \frac{64\,n_0^4}{\Delta^2}\,2^{-2k}\ \longrightarrow\ 0 .
   \tag{0.4}
   \]
   Thus `\lambda_{n_k}(\mu^{\rm mix}_{L_k})\to0`: an explicit **gauge-invariant fine/fibre witness**, built from actual 4D SU(2) Wilson fibers, exists for the random-environment mixture. More generally the same holds for any coupling law `\nu` on `[0,\infty)` with `\operatorname{Var}_\nu(m(\beta))>0` (Theorem 1).

3. **`COUNTEREXAMPLE` to the abstract random-environment barrier / convex-mixture extension of the product-measure barrier.** The report product-measure theorem (`E'_n(f)\ge\operatorname{Var}(f)` for every product measure, in particular `\mu_0`, report/314) does **not** survive convex mixtures, even when every fiber is an exact 4D SU(2) Wilson measure and the mixture is reflection-positive and gauge-invariant. Hence any fixed-coupling no-go must use fixed-`\beta` structure; gauge invariance + reflection positivity + "all fibers are Wilson/product" alone cannot rule out a fine/fibre witness. This is a statement about the mixture class, **not** a witness for any single fixed-coupling Wilson measure.

4. **Secondary certified probe (`NUMERICAL`).** Small exact numerical generalized-eigenvalue checks for degree-2 Gaussian chaos on 1D circulant fields `L=3,4`, `n=1,2`, `m/M=1/2` give `\min E'_n(f_A)/\operatorname{Var}(f_A)\in[0.8758,0.9728]\ge m/M` (`checks.log` §4). No violation of the bounded-spectrum Gaussian barrier is found; the uniform all-chaos Gaussian barrier remains **OPEN** (report).

---

## 1. Definitions and the fixed-coupling UV-wing target (`QUOTE`/`PROVED`)

Work on `\Lambda_L=(\mathbb Z/L\mathbb Z)^4`. For `\beta\ge0`,
\[
d\mu_{\Lambda_L,\beta}(U)=\frac{e^{-\beta S(U)}}{Z}\,dU_{\rm Haar},\qquad
S(U)=\sum_p O_p(U),\qquad O_p(U):=1-\tfrac12\operatorname{Re}\operatorname{Tr}U_p\in[0,2].
\tag{1.1}
\]
For a translated cube `V_x` of side `n` (site cube `x+\{0,\dots,n-1\}^4`; `V_x` the links with both endpoints in it - any corpus convention differs by `O(n^4)` links), let
\[
P_x f:=\mathbb E[f\mid\mathcal F_{V_x^c}],\qquad
E'_n(f):=\frac1{n^4}\sum_{x\in\Lambda_L}\mathbb E\bigl[\operatorname{Var}(f\mid\mathcal F_{V_x^c})\bigr].
\tag{1.2}
\]
This is the corpus resampling Dirichlet form (`\langle f,Q_nf\rangle`, report Lemma O). Recall `(GC*_1)\iff\lambda_{n_k}\to0`, where `\lambda_n(\mu):=\inf_{f\ \mathrm{gi},\,\operatorname{Var}>0}E'_n(f)/\operatorname{Var}(f)`; the fixed-`\beta_k` UV wing has `\beta_k=k+2`, `L_{0,k}=2^{k/2}`, `b_k=2^k`, `L_k=2^{3k/2}`, `n_k=2^kn_0`, `d_k=\lfloor\sqrt{n_kL_k}\rfloor`. All actual-Wilson statements remain **OPEN**.

---

## 2. Theorem 1: random-environment Wilson mixtures and the exact witness

### 2.1 Statement (`PROVED`)

**Theorem 1.** Let `\nu` be any Borel probability measure on `[0,\infty)` and for each `L` define
\[
\mu^{\nu}_L:=\int_{[0,\infty)}\mu_{\Lambda_L,\beta}\,d\nu(\beta).
\tag{2.1}
\]
Let `m(\beta):=\langle O_p\rangle_{\mu_{\Lambda_L,\beta}}` (independent of the plaquette `p` by translation invariance) and
`\overline m:=\int m(\beta)\,d\nu(\beta)`. Then:
1. `\mu^{\nu}_L` is SU(2)-gauge-invariant, translation-invariant and, if every `\mu_{\Lambda_L,\beta}` is reflection-positive, also reflection-positive (for every `\beta\ge0` Wilson is RP; positivity is preserved under integration in `\beta`).
2. For `f_L=(6L^4)^{-1}\sum_p O_p` and every `n<L`,
   \[
   \operatorname{Var}_{\mu^{\nu}_L}(f_L)\ \ge\ \int\bigl(m(\beta)-\overline m\bigr)^2\,d\nu(\beta)
   =\operatorname{Var}_{\nu}(m(\beta)),
   \qquad
   E'_n(f_L)\ \le\ \frac{16\,n^4}{L^4}.
   \tag{2.2}
   \]
3. Consequently, if `\operatorname{Var}_{\nu}(m(\beta))>0`, the l.h.s. ratio is at most
   `16\,n^4/(L^4\operatorname{Var}_\nu(m))\to0` along `n=n_0 2^k`, `L=2^{3k/2}`, and `\lambda_{n_k}(\mu^{\nu}_{L_k})\to0`.

### 2.2 Proof (`PROVED`)

**Mixture variance decomposition.** For each `\beta`, write `m(\beta)=\mathbb E_\beta[O_p]`.
By the law of total variance for the mixture (2.1),
\[
\operatorname{Var}_{\mu^\nu_L}(f_L)
=\int \operatorname{Var}_{\mu_{\Lambda_L,\beta}}(f_L)\,d\nu(\beta)
+\int\bigl(\mathbb E_{\mu_{\Lambda_L,\beta}}[f_L]-\overline m\bigr)^2d\nu(\beta)
\ge \operatorname{Var}_{\nu}(m(\beta)),
\tag{2.3}
\]
because `\mathbb E_{\mu_\beta}[f_L]=m(\beta)` by translation invariance. This gives the first bound in (2.2).

**Plaquette/cube counting.** There are `6L^4` oriented coordinate plaquettes on `\Lambda_L`: `\binom42=6` plane orientations times `L^4` base points. The site cube `V_x^{site}` has `n^4` sites; a direction line inside it has `n-1` internal links, so the number of links with both endpoints in the cube is
`4(n-1)n^3\le 4n^4`. Each link belongs to exactly `2(d-1)=6` plaquettes (for each of the 3 transverse directions, two parallel plaquettes), so changing all links in `V_x` changes at most `24n^4` plaquette variables. Each `O_p\in[0,2]` has oscillation at most `2`, hence
\[
\operatorname{osc}_{V_x}(f_L)\le 2\cdot\frac{24n^4}{6L^4}=\frac{8n^4}{L^4}.
\tag{2.4}
\]
Popoviciu's inequality gives `\operatorname{Var}(f_L\mid\mathcal F_{V_x^c})\le(\operatorname{osc}_{V_x}f_L)^2/4\le16 n^8/L^8`. Averaging over the `L^4` translated cubes with the normalization `n^{-4}` in (1.2) yields
\[
E'_n(f_L)\le \frac{L^4}{n^4}\cdot\frac{16n^8}{L^8}=\frac{16n^4}{L^4}.
\tag{2.5}
\]
The combinatorial counts and the exact rational constants were checked on `\Lambda_4` (`n=2`: `1536=6\cdot4^4` plaquettes, `32=4(n-1)n^3` internal links, `120\le 24n^4=384` touching plaquettes, oscillation `5/32\le 1/2=8n^4/L^4`; `checks.log` §2).

**Strict monotonicity and non-degeneracy.** At `\beta=0`, `\mu_{\Lambda_L,0}` is product Haar and `\mathbb E_0[O_p]=1-\tfrac12\mathbb E_{\rm Haar}\Re\Tr U=1` (Haar orthogonality). For `\beta>0`, set `Z(\beta)=\int e^{-\beta S(U)}dU_{\rm Haar}`. Since `S` is not constant and `e^{-\beta S}>0` everywhere on the finite-dimensional compact link space, `\operatorname{Var}_{\mu_\beta}(S)>0`, and
\[
\frac{d}{d\beta}\,\mathbb E_{\mu_\beta}[S]
=\frac{d}{d\beta}\Bigl(-\frac{Z'(\beta)}{Z(\beta)}\Bigr)
=-\operatorname{Var}_{\mu_\beta}(S)<0
\tag{2.6}
\]
for every `\beta>0`. By translation invariance `\mathbb E_{\mu_\beta}[S]=6L^4m(\beta)`, so `m` is strictly decreasing. Hence `m(\beta_*)<m(0)=1` for every `\beta_*>0`; in particular for the two-point law `\nu_*=\tfrac12\delta_0+\tfrac12\delta_{\beta_*}`, `\operatorname{Var}_{\nu_*}(m)=\tfrac14(1-m(\beta_*))^2=\Delta^2/4>0`. This proves (0.2)-(0.3). Substituting `n_k=n_0 2^k`, `L_k=2^{3k/2}` gives `16 n_k^4/L_k^4=16 n_0^4 2^{4k}/2^{6k}=16 n_0^4 2^{-2k}`, and dividing by `\Delta^2/4` gives (0.4). Finally, `f_L` is bounded, real, gauge-invariant and translation-invariant, hence an admissible test function in the Lemma O / `(GC*_1)` formulation. `\blacksquare`

### 2.3 Exact finite check and constants (`NUMERICAL`/exact rational, `checks.log` §§1-3)

`checks.py` §1 verifies `L_k=2^{3k/2}`, `n_k=2^k n_0`, `n_k^4/L_k^4=n_0^4 2^{-2k}`, `E'_{n_k}` bound `16n_0^4 2^{-2k}`, and the factor-16 decrease per `+2` in `k` for `k=12,14,20,40,100` (e.g. `n_0=2`: bound `16\cdot16\cdot2^{-24}\approx1.53\times10^{-5}` at `k=12`, `\approx2.27\times10^{-11}` at `k=20`, `\approx5.0\times10^{-35}` at `k=100`). `checks.py` §3 verifies the exact rational identity
`\operatorname{Var}_{\rm mix}(f)=\tfrac12\operatorname{Var}_0(f)+\tfrac12\operatorname{Var}_1(f)+\tfrac14(m_0-m_1)^2`
on several data pairs (`Fraction` arithmetic).

### 2.4 Scope and red-team notes

- **Not a fixed-coupling Wilson theorem.** `\mu^{\rm mix}_L` is a mixture over couplings; its `(GC*)`-type witness exploits the hidden environment coupling inferred from outside blocks, producing an `O(1)` variance in the global plaquette average while the conditional variance inside any single cube is `O(n^4/L^4)`. For a single fixed `\beta`, there is no `\operatorname{Var}_\nu(m)` term; the same `f_L` has both `\operatorname{Var}` and `E'_n` of order `L^{-4}` and yields no ratio witness. Actual fixed-`\beta` Wilson remains **OPEN**.
- **What is refuted.** Any argument asserting a uniform positive lower bound on `\lambda_n` (or "no fine/fibre witness") from gauge invariance + reflection positivity + fiberwise product/Wilson structure alone is false: (0.4) is an explicit counterexample in that abstract class. It also shows the report product-measure theorem is not convex-mixture stable.
- **Not claimed.** No counterexample to `(GC*_1)` or `(CD−_poly-W)` for fixed-coupling 4D SU(2) Wilson; no mass-gap or Clay claim.

---

## 3. Secondary Gaussian degree-2 chaos probe (`NUMERICAL`; all-chaos `OPEN`)

report proved the rank-one nonlinear Gaussian barrier `E_n(g(a\cdot X))/\operatorname{Var}\ge m/M` for arbitrary univariate `g`; report proved the quadratic Wick identity and left the uniform degree-2/all-chaos barrier open. As a red-team probe we formed the exact generalized-eigenvalue problem over symmetric `A` for the quadratic Wick observable `f_A=X^TAX-\operatorname{Tr}(AC)` on a 1D torus with circulant covariance `C` (`mI\le C\le MI`), using
\[
E'_n(f_A)=\frac1n\sum_z\bigl[4\operatorname{Tr}(AK_zAC)-2\operatorname{Tr}((AK_z)^2)\bigr],
\qquad \operatorname{Var}(f_A)=2\operatorname{Tr}((AC)^2),
\tag{3.1}
\]
where `K_z` is the conditional covariance of `X_{V_z}` given the outside. Results (`m/M=1/2`, `checks.log` §4):

| `L` | `n` | covariance kind | `\min E'_n(f_A)/\operatorname{Var}(f_A)` | ratio to `m/M` |
|---:|---:|---|---:|---:|
| 3 | 1 | cos | 0.94404 | 1.888 |
| 3 | 2 | cos | 0.97222 | 1.944 |
| 3 | 1 | low-mode | 0.87581 | 1.752 |
| 4 | 1 | cos | 0.94118 | 1.882 |
| 4 | 2 | cos | 0.97281 | 1.946 |

No violation of the conjectured `≥ c(m/M)` barrier was found (also at `m/M=0.2` the observed ratios were `\ge2.3\,m/M` in exploratory runs). Status: `NUMERICAL`, small circulant probe only; a proof for arbitrary symmetric `A`/all chaos remains **OPEN**.

---

## 4. Bridge / consumer use for C21 and downstream

1. **Witness architecture found (random-environment class).** The mixture model (0.1) is an explicit gauge-invariant, reflection-positive, `SU(2)` Wilson-fibered measure with `\lambda_{n_k}\to0` at the exact UV-wing aspect ratio `n_k/L_k=n_0 2^{-k/2}`. It demonstrates that the obstruction in fixed-`\beta` Wilson cannot come from gauge invariance, reflection positivity or product-fiber behavior abstractly; a fixed-coupling proof must exploit a fixed-coupling correlation/spectral property (equivalently `(SVG-W)` or near-vacuum RP spectral weight).
2. **Sharp boundary for barrier theorems.** Barrier statements must be stated for a single fixed coupling (or a log-concave/unimodal measure class closed under no hidden mixture); extending report/314 product barriers to convex mixtures is false (`COUNTEREXAMPLE`, Theorem 1).
3. **Fixed-coupling target unchanged.** The exact remaining target is a single fixed-`\beta_k` bounded gauge-invariant `f_k` with `E'_{n_k}(f_k)/\operatorname{Var}(f_k)\to0` or `|\operatorname{Cov}_{\mu_k}(O_0,O_{d_ke_0})|\ge c_k` with `\log(1/c_k)+\log(1+d_k)=o(d_k/n_k)`. Both **OPEN**.

---

## 5. Status table

| Statement | Label | Basis / scope |
|---|---|---|
| `\mu^{\rm mix}_L=\tfrac12\mu_0+\tfrac12\mu_{\beta_*}` gauge-invariant, translation-invariant, RP; each fiber exact 4D SU(2) Wilson | `PROVED` | §2.1; standard Wilson RP |
| `\operatorname{Var}_{\mu^{\rm mix}}(f_L)\ge\Delta^2/4>0` (`\Delta=1-m(\beta_*)>0`) | `PROVED` | §2.2 law of total variance; monotonicity (2.6) |
| `E'_n(f_L)\le16n^4/L^4`; along `n_k=n_0 2^k`, `L_k=2^{3k/2}` ratio `\le64n_0^4\Delta^{-2}2^{-2k}\to0` | `PROVED` | §2.2 cube/plaquette counting + Popoviciu; exact checks §2-3 |
| Random-environment class admits explicit gauge-invariant fine/fibre witness along UV-wing aspect sequence; mixture extension of product-measure barrier false | **`PROVED` / `COUNTEREXAMPLE`** (mixture class) | Theorem 1, (0.4) |
| Fixed-coupling `(GC*_1)`, `(CD−_poly-W)`, `(CD−_subexp-subseq-W)`, `(SVG-W)` for 4D SU(2) Wilson | **`OPEN`** | no fixed-`\beta` witness/counterexample here |
| Full-range `(H2)_diag` false unconditionally | **NOT PROVED**; `PROVED-CONDITIONAL` | quoted Cor. 166/102 + fixed-`\beta` witness |
| Degree-2 Gaussian chaos probe `\min E'_n/\operatorname{Var}\ge m/M` (`L=3,4`, circulant cases) | `NUMERICAL` | §3; exact formula (3.1); full all-chaos barrier `OPEN` |

---

## 6. Files

- `REPORT.md` - this report.
- `checks.py` - pure stdlib deterministic checks: §1 UV-wing arithmetic/`E'_n` bounds; §2 exact 4D torus cube/plaquette enumeration on `L=4,n=2`; §3 exact `Fraction` mixture-variance identity; §4 small Gaussian degree-2 chaos generalized-eigenvalue probe.
- `checks.log` - captured output: **39 PASS, 0 FAIL** (exit 0).
- `explore_gauss.py`, `explore_quad.py` - exploratory scratch scripts (not asserted outputs).

All writes confined to `working archive/report/`; no shared files or `public repository` edited; external sources only as noted in prior report reports (no new external claims).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
