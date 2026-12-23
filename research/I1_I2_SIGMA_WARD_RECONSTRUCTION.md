# report - B2 Breach-Independent: Opening 33 (I1/I2 OPE, Ward/F3 and scalar reconstruction)

**Slot:** report · **Role:** B2 Breach-Independent · **Wave:** report
**Date:** 2026-12-23
**Labels:** `PROVED` = exact algebra/finite exact check or direct combination of quoted source estimates; `PROVED-CONDITIONAL` = proved from explicitly named open inputs; `PROOF SKETCH WITH GAPS`; `NUMERICAL` = finite arithmetic/table only; `COUNTEREXAMPLE` = explicit kinematic/finite model refuting a proposed implication (not actual Wilson theory); `OPEN`.
**Checks:** `checks.py` (pure Python stdlib) → `checks.log`: **140 PASS / 0 FAIL**.

---

## 0. Bottom line

1. **Exact unified power-margin theorem (`PROVED` algebra; conditional OPE reading `PROVED-CONDITIONAL`).** For a residual starting at weighted order `w` and an OPE channel of dimension `d_C=d`, with per-step Smith-count term `B_j(d)=beta_N a^{w-5} s_j^{d-w} (1+log(1/a))^P` (`s_j=aL^j`, `a=L^{-N}`, `j=0..N-1`), exact summation gives
   \[
   \text{raw pairing (after dividing by the fixed }\beta_Na^2\text{ factor)}
   =a^{w-7}\sum_{j=0}^{N-1}s_j^{d-w}
   =\Theta\!\left(a^{-\sigma(w,d)}(\log(1/a))^{\ell}\right),
   \]
   \[
   \boxed{\ \sigma(w,d)=\max(7-w,\,7-d)=7-\min(w,d)\ }
   \]
   with a **critical logarithmic enhancement** `ell=P+1` when `d=w` (critical sum `sum_j 1=N=(1/log L)log(1/a)`) and `ell=P` otherwise (geometric sum dominated by one endpoint). This identity is verified by exact `Fraction` arithmetic for `L in {2,3,5,7}`, `N=1..8`, `w=4..9`, `d=0..10` (2,112 exact identities).
2. **Sharp threshold (`PROVED` algebra).** For integer weighted orders/dimensions,
   \[
   \sigma(w,d)<2 \iff w\ge6\ \text{and}\ d\ge6.
   \]
   For Smith's actual order-zero residual `w=7`, every channel `d>=6` has `sigma=max(0,7-d)<=1<2` (with an extra log at `d=7`, harmless); for a hypothetical `w=6` residual, `d=6` is critical `sigma=1` with log, `d>=7` has `sigma=1`; for `d<=5`, `sigma=max(7-w,2)>=2` for **every** `w`. Thus:
   - **exact removal/subtraction of all `d_C<=5` channels is load-bearing** (`d=4` gives `sigma=3`, divergent; `d=5` gives `sigma=2`, no margin; `d=0` constant would give `sigma=7` if present in a non-connected pairing);
   - **parity `w>=7` is not the source of the power margin**: compared with hypothetical `w=6`, it removes only the critical `d=6` logarithm (`N -> 1`), changing `a^{-1}log(1/a)` to `a^{-1}` up to coefficient logs. This independently confirms and unifies the report weight-6 erratum.
3. **Imperfect-subtraction tolerance table (`PROVED` power-counting algebra).** If a channel `d<=5` is subtracted only up to a relative factor `a^eta` (`eta>=0`), its raw contribution is `a^{eta+d-7}`, i.e. effective `sigma_eta=7-d-eta`; `sigma_eta<2` iff `eta>5-d`: **`d=5`: any `eta>0`; `d=4`: `eta>1`; `d=0`: `eta>5`.** With no subtraction (`eta=0`) the margins are `sigma=2,3,7`. Exact subtraction is `eta=infinity`. This is a kinematic benchmark, not an estimate of Smith's subtraction error.
4. **Exact coincident subtraction is a named open input, not supplied by Smith's dictionary.** `d_C<=5` low channels are singular at coincidence and must be identified with the low parts `K_j` extracted by `P_{<=5}` and removed distributionally; `d_C=1,2,3` vanish identically (`s05:lem:low`), `d_C=0` is the constant/identity channel (killed by connected covariance in the connected pairing), `d_C=4` is the 21-dimensional curvature-bilinear space, and `d_C=5` is the borderline channel. Smith's `s07:rem:IB` explicitly says the dictionary of `s06:thm:ope` does not contain `R_nu` and that theorem itself assumes `(I1)`.
5. **Exponential vs polynomial weight losses (`PROVED` algebra + `NUMERICAL` table).** In the joining-scale sum the transported root factor contributes polynomial `L^{nQ}` with `Q=d_A+d_B+8`; the separation weight `e^{-delta d/s}` contributes `e^{-(delta/2)L^n}` and beats every polynomial (`ratio_n=L^Q e^{-(delta/2)L^n(L-1)} -> 0` super-exponentially). If the exponential weight were replaced by a polynomial weight `(d/s_k)^{-M}=L^{-Mn}`, the series would converge iff `M>Q=d_A+d_B+8`; the root-count weight `M=8` fails for every `d_A+d_B>=0` (at `Q=12,M=8,L=3` the ratio is `81`, partial sum `4.36e7` at `N=4`). Exponential decay in separation cannot replace the missing coincident OPE/subtraction: at coincidence the exponential factor is absent and the `d<=5` channels are local/singular.
6. **Conditional scalar reconstruction chain and Ward/F3 hypotheses re-verified from primary Smith locators.** The conditional chain is
   `(H-I1-ext)+(H-OPE-ext) => (I2)/(IB) with sigma=1 => Prop. s07:prop:FT (FT) => Thm thm:ward (I2) => F3 (s08:F3) => twisted identity + s08:spin-form => Thm s08:thm:euclidean(ii) => E1 scalar => Thm s10:reconstruction-thm (scalar Wightman on H_0)`, with `E/Hypothesis 10.16 => F4` entering `(ii)` only through F4. F3 is scalar-sector only; nonscalar/frame E1 additionally needs `(SD)` on two-frame lists, Ward identity on frame lists, and `(AN)`, all unproved. Sharp-time fields and restriction across spatial coincidences remain absent.
7. **Actual Wilson status unchanged (`OPEN`).** No actual 4D SU(2) Wilson `(I1)`, `(I2)`, `E`, mass gap, nonscalar E1, sharp-time field, or Wightman reconstruction is proved or refuted here. External survey results (report) are statement-fidelity/credit context only and discharge none of these inputs.

---

## 1. Independent exact check: unified `sigma=max(7-w,7-d)`

### 1.1 Source convention and setup

From Smith `s07:lem:parity-ward` (`sec07.tex:2241-2261`, verified locator): for `H_nu=H_nu^{<=5}+R_nu`, the remainder `R_nu` starts at order `a^7` and contributes
\[
A^\chi_0-\frac{\beta_N}{2aD}\sum_x\chi(ax)\mathsf H^{<=5}_\nu(x)
=\frac{\beta_Na^2}{2D}\,a^4\sum_x\chi(ax)\,a^{-7}R_\nu(x).
\]
For a hypothetical residual starting at weighted order `w`, write `R_nu=a^w W_w+...`. Then the Ward source is
\[
\frac{\beta_N}{2aD}\sum_x\chi(ax)R_\nu(x)
=\frac{\beta_Na^{w-5}}{2D}\int\chi(x)W_w(x)\,dx
=\frac{\beta_Na^2}{2D}\,a^{w-7}\int\chi W_w,
\]
so the **raw pairing** in the fixed Smith convention (divide by `beta_N a^2/(2D)`) is the pairing of `a^{w-7}\int\chi W_w` with the probe. This matches `w=7` where the raw insertion is `a^4 sum chi a^{-7} R_nu`.

By the dimension count of `thm:short-distance`(iii) (`s06.thm:ope`/`thm:short-distance` locator), the OPE of a dimension-`w` word `W_w` with a dimension-4 frame field into a channel of dimension `d` has coefficient singularity `r^{d-w-4}` (for `w=7`: `r^{d-11}`); integrated over a dyadic shell/cell block at scale `s_j` in 4D (volume `s_j^4`) it gives per-step term
\[
B_j(d;w)=\beta_N a^2\,\bigl(a^{w-7}s_j^{d-w}\bigr)(1+\log(1/a))^P
=\beta_N a^{w-5}s_j^{d-w}(1+\log(1/a))^P .
\]
The sum over `j=0..N-1` is therefore `beta_N a^2` times the raw geometric sum. (This is the algebra behind `s07:rem:IB`; its proof for actual `R_nu` is `OPEN`, see §4.)

### 1.2 Exact closed form (`PROVED`)

Let `a=L^{-N}`, `s_j=a L^j`. For every `w,d`:
\[
a^{w-5}\sum_{j=0}^{N-1}s_j^{d-w}=
\begin{cases}
a^{d-5}\,\dfrac{L^{w-d}(1-a^{w-d})}{L^{w-d}-1}, & d<w,\\[2ex]
a^{w-5}N, & d=w,\\[2ex]
a^{w-5}\,\dfrac{1-a^{d-w}}{L^{d-w}-1}, & d>w,
\end{cases}
\]
and the raw pairing `R=a^{w-7}\sum_j s_j^{d-w}` is the same right side divided by `a^2`:
\[
R_{w,d}(L,N)=
\begin{cases}
a^{d-7}\,\dfrac{L^{w-d}(1-a^{w-d})}{L^{w-d}-1}, & d<w,\\[2ex]
a^{w-7}N, & d=w,\\[2ex]
a^{w-7}\,\dfrac{1-a^{d-w}}{L^{d-w}-1}, & d>w.
\end{cases}
\]
The leading coefficients satisfy:
- `d<w`: `1 <= L^{w-d}(1-a^{w-d})/(L^{w-d}-1) <= L/(L-1)` (exact check for all tested `L,N,w,d`);
- `d>w`: `0 < (1-a^{d-w})/(L^{d-w}-1) <= 1/(L-1)` (exact check);
- `d=w`: raw `=a^{w-7}N=a^{-(7-w)}\log(1/a)/\log L`, critical logarithm.

Hence in all three regimes
\[
R_{w,d}=\Theta\!\left(a^{-(7-\min(w,d))}(\log(1/a))^{\ell}\right),
\qquad \sigma(w,d)=7-\min(w,d)=\max(7-w,7-d),
\]
with `ell=P+1` at `d=w` and `ell=P` otherwise. The exact finite identities pass for 2,112 `(L,N,w,d)` tuples (`checks.log` §2).

### 1.3 Values, threshold, critical logs (`PROVED`)

| `w` \ `d` | `d=0` | `d=4` | `d=5` | `d=6` | `d=7` | `d>=8` |
|---|---:|---:|---:|---:|---:|---:|
| `w=7` (actual order zero) | `sigma=7` (a^-7) | `sigma=3` | `sigma=2` | `sigma=1` | `sigma=0` + log | `sigma=0` |
| `w=6` (hypothetical) | `sigma=7` | `sigma=3` | `sigma=2` | `sigma=1` + log | `sigma=1` | `sigma=1` |

- `sigma(w,d)<2` iff `w>=6` and `d>=6` (integer weights/dimensions).
- For `w=7`, subtracting all `d<=5` leaves worst `d=6`: `sigma=1`, raw `O(a^{-1}(log)^Q)`, lattice total `O(beta_N a(log)^Q)`.
- Without subtraction, `d=4` gives `sigma=3` (divergent) and `d=5` gives `sigma=2` (critical, no `gamma>1` margin in `(IB)`), for both `w=7` and `w=6`; `d=0` would give `sigma=7` in a non-connected pairing.
- Hypothetical `w=6` after exact `d<=5` removal: worst `d=6` is critical `sigma=1`, `raw=a^{-1}N=a^{-1}log(1/a)/log L` (`O(a^{-1}log(1/a))`), still `sigma=1<2`; `d>=7` contributes `O(a^{-1})`. Thus `w>=7` buys a logarithmic improvement (removes the critical `d=6` `N` factor), not a power of `a`. This supersedes the old report/`research/OPE.md` `O(beta_N)` (`sigma=2`) weight-6 sharpness claim, independently confirming earlier working reports/report and report's reconciled `sigma=7-min(d_C,w)`.
- Critical log bound verified: for `L in {2,3,5,7}`, `N=1..20`, `P=0..4`,
  `sum_{j=0}^{N-1}(1+(N-j)log L)^P <= N(1+N log L)^P` (`NUMERICAL`/elementary; exact check in `checks.log`), so `d=w` adds one logarithm power `P -> P+1`.

### 1.4 Parity independent check (`PROVED`)

Smith `s07:lem:parity-ward` states every `B_4`-equivariant map `Sym^m(R^4)⊗R^4 -> fiveV_w` vanishes unless `w ≡ m+1 (mod 2)`. Enumerating `w=2r+k>5` for orders `m=0..4` gives min `w=7` at `m=0` (odd only), min `w=6` at `m=1` (even only), and the first-order factor `L^{j+1-N} in (0,1]` exactly for `L in {2,3,5,7}`, `N=1..8`, `j=0..N-1` (max `1` at `j=N-1`). Parity constrains `R_nu`'s jet, not the OPE channel dimension; `d_C=6` is not removed by parity (`checks.log` §1). `s05:lem:low` (`sec05.tex:72-79`) gives `fiveV_0=R`, `fiveV_1=fiveV_2=fiveV_3=0`, `fiveV_4 ≅ Sym^2(R^6)` of dimension 21; hence among `d_C<=5` only `d=0`, `d=4`, and possibly `d=5` occur.

---

## 2. Exact coincident subtraction: statement, tolerance, and what is not supplied

### 2.1 What "exact coincident subtraction" must mean here

In the `R_nu`-frame OPE (Smith `s07:rem:IB`), channels of dimension `d_C<=5` are singular at coincident points and are "identified with the low parts `K_j` that `P_{<=5}` extracts at every step". A proof needs an OPE of the residual `R_nu` against frame fields with:
1. **channel identification/matching**: the `d_C<=5` coefficient distributions coincide with the low parts `K_j` (so the `P_{<=5}` subtraction at each step cancels them in the Ward source `A^\chi_0` and there is no leftover low contact term);
2. **distributional subtraction**: because `C^C_{R_nu B}(r) ~ r^{d_C-11}` is singular as `r->0`, the subtraction is a coincident/contact subtraction (analogue of Smith's signed normal-product subtraction and `s06:thm:ope` coefficient distributions), not ordinary Taylor subtraction of a smooth function;
3. **bounded high channels**: after removal, the `d_C>=6` channels satisfy `|C^C_{R_nu B}(r)| <= C r^{d_C-11}(1+log(1/r))^P`, equivalently the connected raw pairing of `a^4 sum_x chi(ax) a^{-7}R_nu(x)` with the probe after removal is `C_pi a^{-sigma}(1+log(1/a))^Q` with `sigma<2` (`s07:rem:IB` exact phrasing).

### 2.2 Low-channel ledger (`QUOTE`+`PROVED`)

- `d=0`: constant/identity channel. In a connected pairing `Cov(F_pi, c·1)=0` for deterministic `c` (linearity of covariance; exact finite sample check in `checks.log` §3), so it drops if the pairing is genuinely connected. If an unremoved nonconstant `d=0` coefficient remained, it would be catastrophic (`sigma=7`).
- `d=1,2,3`: zero identically (`fiveV_1=fiveV_2=fiveV_3=0`, `s05:lem:low`).
- `d=4`: 21-dimensional curvature-bilinear space; unremoved `sigma=3` (raw `>=a^{-3}`).
- `d=5`: if present; unremoved `sigma=2` (raw `>=a^{-2}`, critical no margin).

### 2.3 Imperfect-subtraction tolerance (`PROVED` kinematic algebra)

Suppose a low channel `d<=5` is only subtracted up to a relative `O(a^eta)` residue (`eta>=0`), so its raw term is multiplied by `a^eta`. Since `d<=5<w` for `w>=6`, the geometric sum is dominated by `j=0`; the raw contribution is `Theta(a^{eta+d-7})`, i.e. `sigma_eta=7-d-eta`. Therefore `sigma_eta<2` iff `eta>5-d`:
`d=5: eta>0`; `d=4: eta>1` (at `eta=1` it is `sigma=2`, no margin); `d=0: eta>5`. Exact subtraction corresponds to `eta=infinity`. Verified exactly over `d in {0,4,5}` and rational `eta` grid (`checks.log` §3). This benchmarks why "exact" (or at least power-saving beyond `a^{5-d}`) is needed; actual Smith subtraction errors are not estimated.

### 2.4 What Smith does and does not supply

`QUOTE` Smith `s07:rem:IB` (`sec07.tex:2462-2468`, verified):
> "What a proof needs is the operator product expansion of the residual `R_nu` against the frame fields with its coincident subtractions, the analogue of Theorem `s06:thm:ope` for that pair ... This is not proved here: the dictionary of Theorem `s06:thm:ope` is closed under lower mixing with admissible components and does not contain `R_nu`, and that theorem itself takes the input (I1)."

The source also says (`sec06.tex:2852-2874`, `s06:rem:UVL`):
> "The averaged estimate and the tower property do not imply it: the history-weighted norm has to be produced by the density/operator representative and its scalar cavities, and the original mass of a prescribed persistent component cannot be transferred to a normalized function after the fact."

Thus exact coincident subtraction + extended OPE is `OPEN`; we do not construct it or estimate its subtraction error. The finite power-counting theorem in §1 is `PROVED-CONDITIONAL` on `(H-I1-ext)+(H-OPE-ext)` and does not close `(I2)`.

---

## 3. Exponential vs polynomial weight losses

### 3.1 Joining-scale bound and exact threshold (`PROVED` algebra; table `NUMERICAL`)

In the scalar averaged joining bound (`s06:thm:averaged-UVL` + contraction, as organized in earlier working reports and independently re-derived here), step `k<j-m_0` contributes at most
\[
C\,s_k^{-d_A-d_B}(r/s_k)^8(1+\log(r_*/s_k))^Q e^{-\delta_0 r/(2s_k)}.
\]
Putting `r/s_k=L^n`, `n=j-k+O(1)>=m_0-1`, gives the `n`-th term
\[
C\,r^{-d_A-d_B}\,L^{nQ}\,e^{-(\delta_0/2)L^n}(\text{logs}),\qquad Q=d_A+d_B+8.
\]
The term ratio is
\[
\frac{T_{n+1}}{T_n}=L^Q e^{-(\delta_0/2)L^n(L-1)}\longrightarrow0
\]
super-exponentially in `n`; by the ratio test the series converges to a constant depending only on `d_A,d_B,L,delta_0,m_0,P`, uniformly in `r,a,N,volume`. The polynomial root factor `(1+D/s_k)^8` (from root/transfer counts) is beaten by the exponential separation factor `e^{-delta d/s_k}` for every fixed `Q`.

Checks (`checks.log` §4, `NUMERICAL` table): for `L=2,3`, `delta=0.5,1`, `Q=8,12,16,20`, `n=0..11`, the term peaks at `n_peak=2..6` and decays thereafter; final ratio `<0.5` and last term `< max` in every case. For `L=3,delta=0.5`, the ratio first drops below `1/2` at `n_*=3,4,4,4` for `Q=8,12,16,20`.

### 3.2 If exponential is replaced by polynomial weight (`PROVED` algebra)

If the separation weight is replaced by a polynomial `(d/s_k)^{-M}=L^{-Mn}` with fixed `M`, the term is `L^{n(Q-M)}`; the sum over `n>=m_0-1` converges iff `M>Q=d_A+d_B+8`. In particular, a weight of degree `M=8` (the same degree as the root factor) fails for every `d_A+d_B>=0` (because at `Q=8,M=8` terms are constant `1`, summing to `N`). At `Q=12,M=8,L=3` the ratio is `3^4=81`; partial sum through `n=4` is `43,584,804` (exact `Fraction`, `checks.log` §4). Thus the exponential loss is qualitatively stronger than any fixed-degree polynomial weight unless `M>d_A+d_B+8`.

### 3.3 Why exponential decay does not substitute for coincident subtraction (`PROVED` observation)

The exponential weight only controls **separated** births/spectators (`s06:lem:spectator`, `s06:thm:averaged-UVL`). The missing OPE channels in `s07:rem:IB` are **coincident** births of the dimension-7 residual with a dimension-4 frame field; at coincidence the separation exponential is absent, and the singular `d_C<=5` channels produce power divergences (`sigma=3,2,7`). Hence no exponential separation gain can replace the exact `d_C<=5` coincident subtraction or bound the `d_C>=6` channel coefficients; that requires the extended OPE theorem and `(I1)`.

---

## 4. Ward/F3 hypotheses and conditional scalar reconstruction chain

### 4.1 Verified primary locators (`QUOTE`+`PROVED`)

All line numbers were checked against local Smith TeX (`the working archive`; hashes `sec06 da0361f9cb1bcc68`, `sec07 0f5cfd284ebfe28a`, `sec08 6d8db1e10089f9c5`, `sec10 8573025c42d6fad5`; full list in `checks.log` §0):

| Locator | Source | Content checked |
|---|---|---|
| `s06:rem:UVL` `sec06.tex:2852` | Smith §6/7 | `(I1)` pointwise joining-scale conditional norm not implied by averaged UVL + tower; "averaged estimate and the tower property do not imply it" |
| `s06:thm:averaged-UVL` `sec06.tex:2574` | Smith §6 | averaged estimate only; "no joining-scale conditional insertion norm is asserted here" |
| `s06:thm:ope` `sec06.tex:4763`, `s06:eq:joint-size` `4815` | Smith §6 | OPE theorem assumes `(I1)`; joining-size bound in history-weighted class |
| `s07:prop:FT` `sec07.tex:2098` | Smith §7 | assumes `(SD)`,`(LF)` and `(IB)`; concludes `(FT)` |
| `s07:lem:parity-ward` `sec07.tex:2241` | Smith §7 | residual `R_nu` starts at `a^7`; order-zero min `w=7`, first-order min `w=6` with factor `L^{j+1-N}` |
| `s07:rem:IB` `sec07.tex:2430` | Smith §7 | needs `R_nu`-frame OPE with coincident subtractions; dictionary does not contain `R_nu`; wants raw `C a^{-sigma}(1+log)^Q`, `sigma<2` |
| `thm:ward` `sec07.tex:2690` | Smith §7 | under hypotheses of `thm:local-fields`(ii) and `(I2)`, constructs stress tensor `T=xA+y delta D+z delta S`, Ward identity on scalar-sector probes, etc. |
| `s08:F3` `sec08.tex:958` | Smith §8 | T is symmetric tensor in frame span; satisfies Ward identity `(W_{K,Q})` on every scalar-sector list with `K` B4-equivariant, vanishing on `fiveV_0`, mapping `V_19` into itself |
| `s08:annulus` `sec08.tex:422`, `s08:spin-form` `sec08.tex:478` | Smith §8 | annulus theorem + canonical contact `K=dD` gives `SO(4)` covariance on `S_{n,neq}` |
| `s08:thm:euclidean` `sec08.tex:981` | Smith §8 | `(ii)` scalar-sector `O(4)` covariance uses `F3` (twisted identity) and Hypothesis 10.16 only through `F4`; `(iii)` nonscalar frame additionally assumes `(SD)` two-frame, Ward identity on frame lists, `(AN)`, and `N=0`/full frame support |
| `s10:os-axioms` `sec10.tex:104` | Smith §10 | `(E1)` scalar-sector `O(4)` invariance under Hypothesis 10.16 + rate `m`; E0′,E2,E3, translations unconditional |
| `s10:reconstruction-thm` `sec10.tex:447` | Smith §10 | scalar-sector `D_0` Wightman theory on `H_0` under Hypothesis 10.16; no spatial coincidences, no sharp-time fields |

### 4.2 Hypotheses of Ward/F3

- `thm:ward` needs the hypotheses of `thm:local-fields`(ii) and input `(I2)` in the form `(IB)` assumed in `s07:prop:FT` (which gives `(SD)`,`(CAL)`,`(LF)`,`(FT)` via Smith's propositions). It does not hold from existence-chain structure alone: the `(IB)` input is the unproved item, localized in `s07:rem:IB` to the extended `R_nu`-frame OPE with coincident subtractions and `(I1)`.
- `s08:F3` is derived from `thm:ward`(1) and holds only on lists of the **scalar sector** (scalar `S` and derivatives); the contact `K` is B4-equivariant, vanishes on `fiveV_0`, and preserves `V_19`. Thus F3 does **not** immediately give frame/nonscalar covariance.
- In `thm:euclidean`(ii), Hypothesis 10.16 enters only through `F4` (nonzero scalar-sector gap `||e^{-tH}(1-P_Omega)||<=e^{-mt}`); `F3` plus `s08:annulus` gives the twisted identity and canonical contact on the scalar sector, then `s08:spin-form` gives `SO(4)` covariance on `S_{n,neq}`; combined with `B_4` this is `O(4)` scalar E1.
- Nonscalar/frame E1 (`thm:euclidean`(iii)) requires in addition `(SD)` for lists with two frame insertions and scalar spectators, the Ward identity `(W_{K,Q})` with contact `K` on lists with one frame insertion + copies of `S`, and `(AN)`; plus either `N=0` and all-frame-list distributions on `C_c^∞(E_n\Delta_n)` satisfying `(W_{K,Q})`/`(AN)`, or the frame-covariance alternative. None of these extra hypotheses is proved in Smith; they are `OPEN`.

### 4.3 Conditional scalar reconstruction DAG (`PROVED-CONDITIONAL`)

```
H-I1-ext  (Smith (I1) for extended dictionary incl. W_7=a^{-7}R_nu, lower-mixing partners, frame fields)
H-OPE-ext (analogue of s06:thm:ope for W_7 vs dim-4 frame field; coefficients r^{d_C-11},
           remainder, exact identification/subtraction of all d_C<=5 channels with low parts K_j)
   --(sigma=1 exact power count §1)-->  (I2): (IB) with gamma=2 (eta=1)
   --s07:prop:FT (under (SD),(LF))--> (FT)
   --thm:ward (under local-fields(ii) hypotheses)--> Ward/stress T=xA+y delta D+z delta S
   --s08:F3--> F3 (scalar-sector Ward with B4-equivariant contact K)
E = Hypothesis 10.16 (terminal clustering/gap seed, rate m>0) --> F4 (scalar gap)
F3 + s08:annulus --> twisted identity with canonical contact K=dD on scalar sector
twisted identity + s08:spin-form --> SO(4) covariance on S_{n,neq}
B4 covariance + SO(4) covariance --> thm:euclidean(ii) --> s10:os-axioms(E1) scalar E1 on D_0
E0', E2, E3, translations (existence chain) + E1 scalar + E (Hyp 10.16)
   --> s10:reconstruction-thm: scalar-sector Wightman theory on H_0 for D_0
```

All arrows are Smith's printed implications or exact algebra in §1; the DAG is acyclic (17 nodes, checked in `checks.log` §5). The conditional conclusion is `PROVED-CONDITIONAL`; the premises `(H-I1-ext)`, `(H-OPE-ext)` (including exact `d_C<=5` coincident subtraction), `(I1)`, `(I2)`, `E`, and the extra nonscalar hypotheses `(SD)` two-frame, Ward on frame lists, `(AN)` are all `OPEN`. Also not included in the scalar reconstruction: nonscalar frame/stress Wightman fields, individual sharp-time operator fields, restriction across spatial coincidences (Smith `sec10.tex:581`), uniqueness of infinite-volume limit, or actual Wilson mass gap.

### 4.4 Missing inputs (complete list for Opening 33)

1. **`(I1)`**: pointwise history-weighted joining-scale local-norm conditional expectation (`s06:rem:UVL`); averaged UVL + tower only gives `(I1')_good` / `(I1')_av`, which do not imply `(I1)` (earlier working reports/report/234 finite countermodels; independently no new proof here).
2. **`(H-I1-ext)`**: `(I1)` for extended dictionary containing `W_7=a^{-7}R_nu`, its renormalized representative, lower-mixing partners, frame fields.
3. **`(H-OPE-ext)`**: `R_nu`-frame OPE with coefficient singularities `r^{d_C-11}`, all-order remainder, and **exact coincident subtraction of all `d_C<=5` channels identified with `K_j`**, no leftover contact. Not supplied by `s06:thm:ope`: dictionary closed under lower mixing does not contain `R_nu`, and theorem itself assumes `(I1)`.
4. **`(I2)` / `(IB)`** (unless derived from 2+3 as conditional reduction).
5. **`E` / Hypothesis 10.16**: terminal clustering/mass-gap seed with rate `m>0`; gives `F4` and coordinate `E4`.
6. **Nonscalar/frame E1 extras**: `(SD)` on two-frame lists, Ward identity on one-frame + scalar lists, `(AN)`, frame-list support hypotheses.
7. **Existence-side context (not opened here)**: `β_B>0` statement/print check and Remark 4.7 UV-transfer reading, plus later Smith chain inputs; these are outside Opening 33's OPE/Ward scope but remain on the full existence path (see `research/UV_OS_RECONSTRUCTION.md`, report reports).
8. **No actual Wilson object** (`(I1)`, `(I2)`, `E` for 4D SU(2) Wilson) is proved by any of the above; the mass gap remains `OPEN`.

---

## 5. External adaptation (verified via report survey; credit ledger)

All external findings are treated as statement-fidelity/method context; **none closes `(I1)`, `(I2)`, `E`, exact coincident subtraction, or the 4D mass gap**. Credits (see report `REPORT.md` and `external_research/HANDOFF.md`, fetched snapshot 2026-12-23 04:20Z):

- **an external public claim October package**: `yang-mills-group/YM`, commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0); tree verified by report: 9,477 Lean files / 9,508 blobs in `submissions/openai-20261028/submission`; README/committee: Wightman QFT from 4D Wilson lattice for every simple compact G, but **no unique infinite-volume limit and no mass gap**. Its formal OPE/stress/Ward results are in its own RG/field construction, not proved equivalent to Smith's dictionary/`R_nu`; they do not discharge `(I1)`/`(I2)`/F3. Quote: "does not prove that the infinite-volume limit is unique or that there is a mass gap" (report executive table, sourced from pinned repo README).
- **Shoal** `shoal/yang-mills-mass-gap` <https://shoal.club/shoal/yang-mills-mass-gap>, issues #8 (V-2 isolated rerun/mode separation) and #11 (V-5 Alpöge-Sussman build 12,589 modules, standard axioms, SU(2), one observable, subsequential, no mass gap): open verification project, not a proof; no gap input.
- **Alpöge-Sussman** `ethanwsussman/Yang--Mills-LLM-experiment` (commit snapshot 2026-11-21T01:22Z, **no license file**; cite only, do not copy): SU(2), subsequential, simplest renormalized Lagrangian density observable, OS axioms, asymptotic freedom; authors state not satisfactorily vetted; no gap.
- **Cohen, "One phase or many?"** (2026-11-27, `othermindset.com/papers/one-phase-or-many-v1.pdf`): Lean-checked equivalences inside an external public claim's hierarchy: one phase ↔ lattice limit clusters ↔ unique heat-invariant vector ↔ character space ≤1 point; does not settle uniqueness or mass gap; no input to `(I1)/(I2)/F3`.
- **humanise free-field control**: `hairer/humanise-yang-mills` (CC-BY-4.0), PR #339 merged 2026-11-13: proves `YangMills.JointExistence` from a scalar generalized free field under the public statement, axioms `[propext, Classical.choice, Quot.sound]`; shows the public statement is not YM-specific (negative control for statement fidelity), shows no defect in upstream Lean proof; no gap/OPE input.
- **Armstrong informalization**: `scottnarmstrong/yang-mills-informalization` (Apache-2.0), pin `3456e5e` referenced by report: 8 parts/32 units, 989 statements, 278-pp 3rd draft / 306-pp Gunaratnam revision; explicitly not claiming uniqueness, clustering, or mass gap; no input to Opening 33.
- **Other external material**: Goldstein-Guevara 3D abelian Higgs/scalar QED3 (`marikgoldstein/qed3-mass-gap`, Apache-2.0; Hexagon 2611.00321v2/2611.00369v2 CC-BY-4.0) and Francescato 3D SU(2) (Hexagon 2612.00919v3/2612.03348v2 CC-BY-4.0) are adjacent lower-dimensional/Lean-template results, not 4D proofs; rStation AI preprints, arhancanli conditional WIP (no license; cite only), da Silva Jr, One Cube, Smith Zenodo 24094979, etc. are conditional/unrefereed and supply no estimate for `(I1)/(I2)/E`. Full survey and licensing in `the working archive` and `external_research/HANDOFF.md`.
- **Statement-fidelity conclusion**: an external public claim's "formal OPE/stress" and Cohen's phase equivalences cannot be substituted for Smith's `(I1)`/`(I2)`/F3; humanise's free-field construction shows the public existence statement alone has a non-YM model; Armstrong's map covers the existence-half architecture, not the OPE/Ward extension or mass gap. All exponents rechecked independently here (§1-§3) do not rely on external claims.

---

## 6. Files and checks

| File | Content |
|---|---|
| `the working archive` | this report |
| `the working archive` | pure stdlib deterministic checks (source locators/hashes, parity, exact Fraction channel sums/closed forms/thresholds/tolerance, critical log bound, exponential vs polynomial table, DAG acyclicity, credit tokens) |
| `the working archive` | run output: **140 PASS / 0 FAIL** |

Run: `python3 the working archive` (from `[redacted]/yang-mills`). Reads campaign files read-only; no third-party imports; no writes outside slot.

## 7. Submission status / OPEN

- Public submission prepared via `the release process/submit_public.py --wave report --slot report --theme existence --src the working archive --dest research/I1_I2_SIGMA_WARD_RECONSTRUCTION.md` (private inbox only; integrator `ses_d61cdc912ffefxY4f4L6SYnedJ` owns review/commit/push; `the public repository` never edited).
- **OPEN:** actual 4D SU(2) Wilson `(I1)`, `(I2)`, exact `d_C<=5` coincident subtraction/`R_nu`-frame OPE, extended dictionary closure, `E`/Hypothesis 10.16, nonscalar frame E1 extras, sharp-time fields/spatial-coincidence restriction, mass gap. No actual-Wilson theorem or counterexample is claimed.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
