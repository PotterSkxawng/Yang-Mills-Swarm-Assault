# report - B1 Breach-Direct: Opening 33 (I1/I2 OPE, Ward/F3, scalar reconstruction)

**Slot:** report (B1 Breach-Direct, Opening 33) · **Date:** 2026-12-23
**Deliverables:** this `REPORT.md`; `checks.py` (pure Python 3 stdlib, exact `Fraction` arithmetic where stated); `checks.log` (**16,243 PASS / 0 FAIL**).

**Labels (strict):** `QUOTE` = source text/equation with locator; `PROVED` = complete elementary argument or exact finite computation done/checked here; `PROVED-CONDITIONAL` = proved from explicitly named unproved inputs; `PROOF SKETCH WITH GAPS`; `NUMERICAL` = finite floating-point sample only; `COUNTEREXAMPLE` = finite/kinematic model refuting a proposed implication (never the actual Wilson measure unless stated); `OPEN`.

---

## 0. Bottom line

1. **Actual 4D SU(2) Wilson status is unchanged: `OPEN`.** Nothing here proves or refutes the actual Wilson `(I1)`, `(I2)`, `E` (Hypothesis 10.16), scalar `E1`, Wightman reconstruction, or the mass gap. The slot's content is exact existence-side kinematics/algebra, a sharpened coincident-subtraction and weight-loss classification, and a quantifier/dependency audit of the conditional reconstruction chain. No top-tier/a candidate result actual-Wilson claim is made.
2. **Sharpened exact coincident-subtraction theorem (channel sparsity + `d_C=0`).** Smith's low-grade spaces are `QUOTE` `s05:lem:low` (`fiveV_0=R`, `fiveV_1=fiveV_2=fiveV_3=0`, `dim fiveV_4=21`) and `sec07.tex:2152-2154` (`dim fiveV_5=120`, `dim D F=84`). Hence the allowed OPE channel dimensions are `{0,4,5,6,...}`; "all `d_C<=5`" means exactly `{0,4,5}`, a **142-dimensional** channel space (`1+21+120=142`), not five consecutive dimensions. The minimal set that must be removed to obtain a power margin `sigma<2` is precisely `{0,4,5}`:
   - if the `d_C=0` channel is present and unsubtracted, the worst raw exponent is `sigma=7+kappa`;
   - if `d_C=0` is killed (connectedness) or removed but `d_C=4` remains, `sigma=max(7-w, 3+kappa)`;
   - if `{0,4}` are removed but `d_C=5` remains, `sigma=max(7-w, 2+kappa)`;
   - after `{0,4,5}` are all removed, the worst remaining channel is `d_C=6`, giving `sigma=max(7-w, 1+kappa)`.
   For `w=7, kappa=0` the chain is `7 -> 3 -> 2 -> 1`. Thus `d_C=4` or `d_C=5` leftover kills the margin for every `w` and every `kappa>=0`; and `d_C=0` is an independent, load-bearing completeness item (killed for single-field probes by `mu_a(A^chi_0)=0`, but not automatic for multi-field probes/contact terms).
3. **Exact channel power-margin theorem (`PROVED` algebra/kinematics).** With `s_j=L^{j-N}=a L^j`, `a=L^{-N}`, `j=0,...,N-1`, residual weighted order `w`, channel dimension `d_C`, frame dimension `d_B=4`, and weight floor loss `w_min(s_j)>=c s_j^kappa` (`kappa>=0`; note `s_j^kappa`, not `s_j^{-kappa}`), the per-step channel bound is `B_j(d_C)=beta_N a^{w-5} s_j^{d_C-w-kappa}(1+\log(1/s_j))^P` (Smith count `s07:rem:IB`; weight-loss factor `s_j^{-kappa}`). The exact finite sum has closed forms (6240 exact rational identities checked for `kappa=0`, 1260 weighted identities at `L=16`, `kappa=0,1/4,...,2`), and after dividing by the Ward prefactor `beta_N a^2/(2D)` the raw pairing exponent is
   ```
   sigma(w,d_C;kappa) = max(7 - w, 7 - d_C + kappa),        d_B = 4,
   ```
   with a critical `N`-logarithm (`N^{P+1}` at log power `P`) exactly when `d_C = w + kappa`; for `d_C<w+kappa` the sum is dominated by `j=0` (log power `P`), and for `d_C>w+kappa` it converges to `O(1)`. General `d_B`: `sigma(w,d_C;d_B,kappa)=max(7-w, d_B+3-d_C+kappa)`, critical `d_C=w+d_B-4+kappa` (derivation in §2).
   - For `w=7, kappa=0` after `{0,4,5}` removal: worst channel `d_C=6` gives `sigma=1<2`.
   - For hypothetical `w=6` after `{0,4,5}` removal: worst channel is still `d_C=6=w` (critical), giving `sigma=1` with an extra `log(1/a)` (`T=beta_N a N`), **not** `sigma=2` (`O(beta_N)`); parity `w>=7` removes only that critical logarithm. Confirms and sharpens earlier working reports and corrects `research/OPE.md`'s older `w=6 => sigma=2` reading.
   - Exact sharpness (`PROVED` kinematic): a single positive channel coefficient at `d_C=0,4,5,6` realizes raw pairing `>= a^{-sigma}` on the whole checked grid (`L=2,3,4,5,16`, `N=1..8`, `w=7`); this is a finite model of the channel count, not a construction of a Wilson correlator.
4. **Weight-loss classification: polynomial vs exponential (`PROVED` elementary + finite checks).** Let `Lambda(s)=1/w_min(s)` be the inverse floor multiplying the channel sum.
   - Polynomial `w_min=c s^kappa` (`Lambda=s^{-kappa}`): `sigma=1+kappa` (worst `d_C=6,w=7`); survives `sigma<2` iff `kappa<1`. At `kappa=1` the `d_C=6` sum is geometric `(1-a^2)/(1-L^{-2})`, **not** an extra critical `N`-log; the only log is Smith's coefficient log power `P`. Any `kappa>=1` fails.
   - Logarithmic `w_min>=c(\log(1/s))^{-K}` (`Lambda=(\log)^K`): harmless; `sigma=1` and `(IB_eta)` holds for every `eta in (0,1)`.
   - Stretched exponential `w_min=exp(-c(\log(1/s))^q)` (`Lambda=exp(c(\log 1/s)^q)`): `q<1` is sub-polynomial (`log Lambda=o(N)`) harmless (`sigma=1`, all `eta in (0,1)`); `q=1` is exactly polynomial `w_min=s^c` (`kappa=c`, survives iff `c<1`); `q>1` is super-polynomial and fails (no `sigma<2`; lattice total grows). A per-cell exponential atom floor `exp(-c u_k^alpha)` with `u_k~N\log L` maps to `q=alpha`: `alpha<1` harmless, `alpha=1` polynomial (the `(H-LB)` threshold of report, whose exact boundary arithmetic is re-verified in §4 of `checks.log`: `M_eff=[2(d_A+d_B+8)/delta_0]^4`, `delta_{0,crit}=2(d_A+d_B+8)[(3/2)c c_G]^{1/4}`), `alpha>1` fails.
   - Inverse-scale exponential `w_min=exp(-c s^{-alpha})`, `alpha>0` (`Lambda=exp(c s^{-alpha})`): at `j=0`, `a Lambda(a)=a exp(c a^{-alpha}) -> infinity` super-polynomially; fails for every `alpha>0` (no polynomial `sigma<2` margin).
   - Smith's `varpi` profile `varpi(u)=exp(-c_varpi(\log u)^{p_0})`, `u~N`/`u_k`: `log(1/varpi)=c(\log N)^{p_0}=o(N)`, hence harmless in the channel sum (`sigma=1` with all `eta<1`), but it is a geometry-fixed large-field weight, not a lower bound on conditional state probability, and is defeated as a pointwise `(I1')_varpi` weight by Model B (earlier working reports/232). `varpi` is vastly larger than any single-cell Gaussian atom floor `exp(-c u^alpha)`, so it cannot be a density floor.
5. **Endpoint logarithm sharpening (`PROVED`).** For a weight loss `kappa`, the per-step `(IB_eta)` ratio is `a s_j^{-kappa-eta}(1+\log(1/s_j))^P/q_j <= a^{1-kappa-eta}(1+N\log L)^P` (`q_j>=1`), maximized at `j=0`. With Smith's coefficient log power `P>0`, at the endpoint `eta=1-kappa` this ratio is `(1+N\log L)^P -> infinity`, so `(IB_eta)` holds for **every `eta in (0,1-kappa)` strictly**; the endpoint `eta=1-kappa` is valid only if `P=0`. The open window is nonempty iff `kappa<1`, and `(FT1)`/the conditional chain is unaffected for `kappa<1` (choose any `eta<1-kappa`). This is a minor endpoint correction to the inclusive `eta<=1-kappa` / `gamma<=2-kappa` wording in report/232; all thresholds are unchanged.
6. **Conditional reconstruction chain and missing inputs (exact, acyclic).** The complete chain from the residual-OPE route is:
   ```
   (H-I1-ext) + (H-OPE-ext)(i)-(iii)      [both OPEN]
      => exact channel sum O(beta_N a (log)^Q), raw sigma=1<2   [PROVED-CONDITIONAL]
      => (IB_eta) for every eta in (0,1)   [PROVED-CONDITIONAL; choose eta=1/2]
      => (FT1),(FT) via Prop. s07:prop:FT (using (SD),(LF) proved in Smith from averaged UVL)
      => Theorem thm:ward: stress tensor T and Ward identity on scalar-sector probes only
      => s08:F3 (Ward identity (W_{K,Q}) on scalar-sector lists)
      => with Hypothesis terminal E (Hyp. 10.16): Theorem thm:euclidean(ii) => E1 on scalar D0, tests S_{n,neq}
      => with E0', E2, E3 and E1: Theorem s10:reconstruction-thm => Wightman reconstruction on H0, scalar D0.
   ```
   The exact open hypotheses are: **(H-I1-ext)** Smith's pointwise joining-scale history-weighted local norm for the extended dictionary containing `W_7=a^{-7}R_nu`, its renormalized representative and lower-mixing partners; and **(H-OPE-ext)** the `R_nu`-versus-frame OPE analogue of `s06:thm:ope` with (i) remainder `<=C_{n,Psi}g(r)^n r^{-7-d_B}`, (ii) coefficient singularity `|C^C|<=C r^{d_C-11}(1+|\log mu r|)^P`, (iii) exact coincident subtraction/identification of all `d_C<=5` channels `{0,4,5}` with low parts `K_j` (including `d_C=0` or its connectedness vanishing). **E is independent and open.** `(I2)` alone does not imply `E1` or reconstruction; original `(I1)` for the main OPE `thm:main(c)` is separate from `(H-I1-ext)`. Frame/nonscalar `E1` needs extra unproved `(SD two-frame)`, Ward on frame lists, and `(AN)`; full-frame E1 additionally needs `N=0` and extension hypotheses; sharp-time operator fields and spatial-coincidence contacts remain `OPEN`.
7. **External survey integration (statement fidelity / credit only; no discharge of Smith inputs).** report's verified findings are integrated in §6. Nothing in the an external public claim October package, Cohen's one-phase equivalences, the humanise free-field control, Armstrong's informalization, Goldstein-Guevara 3D abelian Higgs, Francescato 3D SU(2), or rStation/other claimed 4D reductions supplies Smith's `(I1)`, `(H-I1-ext)`, `(H-OPE-ext)`, `(I2)` or `E`.

---

## 1. Exact source anchors (`QUOTE`, checked in `checks.py` §A)

Smith TeX locators (`the working archive`):
- `sec05.tex:72-80` (`s05:lem:low`): `sFiveV_0=R`, `sFiveV_1=sFiveV_2=sFiveV_3=0`, `sFiveV_4={sum k_AB <F_A,F_B>} ≅ Sym^2(R^6)`, `dim sFiveV_4=21`.
- `sec07.tex:2152-2160`: `dim sFiveV_5=120`, `dim D F=84`, both `Hom_{B_4}(R^4,sFiveV_5)` and `Hom_{B_4}(R^4,D F)` have dimension 3, over the `384` elements of `B_4`.
- `sec06.tex:68-121` (`thm:short-distance`): parts (ii)-(iv) assume input `(I1)`; coefficients `C^C_{AB}(r)` indexed by words of dimension `d_C<=D`, singularity `|C^C_{AB}(r)|<=C r^{d_C-d_A-d_B}(1+|\log mu r|)^{P_{AB,D}}`. `sec06.tex:4763-4789` (`s06:thm:ope`) assumes `(I1)`.
- `sec06.tex:2851-2876` (`s06:rem:UVL`): averaged estimate and tower property do not imply `(I1)`; needs density/operator representative and scalar cavities. `sec06.tex:2573-2606` (`s06:thm:averaged-UVL`): "These are averaged bounds; no joining-scale conditional insertion norm is asserted here."
- `sec07.tex:2241-2262` (`s07:lem:parity-ward`): at order zero residual weighted order `>=7`; at first order `>=6` with factor `L^{j+1-N}`; `A^chi_0 - (beta_N/(2aD)) sum_x chi(ax) H^{<=5}_nu(x) = (beta_N a^2/(2D)) a^4 sum_x chi(ax) a^{-7} R_nu(x)`.
- `sec07.tex:2430-2469` (`s07:rem:IB`): channels of dimension `<=5` are the low parts `K_j` extracted by `P_{<=5}`; remaining channel `d_C` contributes `beta_N a^2 s_j^{d_C-7}` up to logarithms (`beta_N a^2 s_j^{-1}` for `d_C=6`), summed `O(beta_N a)`; "had the residual started at weighted order 6, the same count would give `O(beta_N)` at the lattice scale and no margin"; needs `R_nu` vs frame OPE "with its coincident subtractions"; "the dictionary ... does not contain `R_nu`, and that theorem itself takes the input (I1)". These are the exact missing inputs; `d_C<=5` removal is the load-bearing subtraction input, parity `w>=7` only removes the critical `d_C=6` logarithm.
- `sec07.tex:74-95` (`s07:lem:ibp`): `mu_a(R_chi S_a)=0`; `sec07.tex:1964-1965`: "since `mu_a(A^chi_0)=0` by Lemma `s07:lem:ibp`, `W_a(pi)=Cov_{mu_a}(F_pi,A^chi_0)`". Exact connectedness identity used for the `d_C=0` discussion.
- `sec07.tex:2098-2142` (`s07:prop:FT`): assumes `(SD)`, `(LF)`, and `(IB)`: `|Cov(F_pi,D_j)|<=C_{pi,eta}||chi||_{C^3} L^{(1+eta)(j-N)}||I_j||_j/||chi||_infty`, `0<=j<N`, for some `eta in (0,1)`; yields `(FT)` with `(FT1)` remainder `O(a^{-epsilon} L^{(1+eta)...})` and `(FT2)`.
- `sec07.tex:2690-2734` (`thm:ward`): hypotheses of `thm:local-fields(ii)` plus input `(I2)` = `(IB)`; yields `T_{mu nu}=xA+y delta D+z delta S`, Ward identity on probes "of every list of fields of the scalar sector", local `B_4`-equivariant `K`, conservation away from insertions, canonical normalization, `T != 0`.
- `sec08.tex:958-966` (`s08:F3`): same Ward identity `(W_{K,Q})` on every scalar-sector list with `D_n=E_n\setminus Delta_n`; `K` `B_4`-equivariant, vanishes on `sEightF_0`, maps `V_19` into itself.
- `sec08.tex:981-1029` (`thm:euclidean`): `(ii)` assumes Hypothesis `hyp:terminal` (`E`) for `(ii)-(iv)`; on the scalar sector `K=0=dD` and `F3`/`s08:annulus` gives SO(4) covariance on `S_{n,neq}`, i.e. `E1` (via `sec10.tex:194-198`). `(iii)` shows frame/nonscalar covariance needs extra assumptions (`(SD)` with two frame insertions, Ward on one-frame+`S` lists, `(AN)`; last sentence additionally `N=0` and extension).
- `sec10.tex:446-471, 480-482` (`s10:reconstruction-thm`): assumes Hypothesis `hyp:terminal`; Wightman axioms on `H_0` scalar `D_0` using `E0'`, `E1`, `E2`, `E3`; explicit caveat that proof "proves neither a restriction across spatial coincidences nor the existence of individual sharp-time operator fields."
- Prior internal corrections confirmed: `research/I1I2_OPE.md` / `research/I1_I2_FIX.md` / `the public repository/research/I1_I2_WEIGHTS.md` (`sigma=1<2`, `d_C<=5` load-bearing, weight-6 gives `sigma=1` with log not `sigma=2`, parity log-only).

---

## 2. Exact channel power-margin theorem (`PROVED` algebra/kinematics)

### 2.1 Derivation and finite closed forms

Let `s_j=L^{j-N}=a L^j`, `a=L^{-N}`, `j=0,...,N-1`. A residual `R_nu` of weighted order `w` (`R_nu=a^w W_w+...`) enters the Ward source as
```
(beta_N/(2aD)) sum_x chi(ax) R_nu(x) = (beta_N a^{w-5}/(2D)) a^4 sum_x chi(ax) W_w(x).
```
By Smith `thm:short-distance(iii)` the OPE coefficient of a dimension-`w` word with a dimension-`d_B` frame field into a channel of dimension `d_C` has singularity `r^{d_C-w-d_B}`. Integrating over cells of side `s_j` (4-volume factor `s_j^4`) and including a weight-loss factor `s_j^{-kappa}` gives per-step
```
B_j(d_C) = beta_N a^{w-5} s_j^{d_C-w-d_B+4-kappa} (1+log(1/s_j))^P.       (2.1)
```
For `d_B=4` the exponent is `d_C-w-kappa`, and the lattice-scale total (without logs) is `T(w,d_C;kappa)=beta_N a^{w-5} sum_{j=0}^{N-1} s_j^{d_C-w-kappa}`. Put `e=d_C-w-kappa`. Exact finite sums:
```
e < 0: T = beta_N a^{d_C-5-kappa} (1 - a^{w+kappa-d_C}) L^{w+kappa-d_C} / (L^{w+kappa-d_C} - 1)
e = 0: T = beta_N a^{w-5} N
e > 0: T = beta_N a^{w-5} (1 - a^{e}) / (L^{e} - 1).                           (2.2)
```
Dividing by the Ward prefactor `beta_N a^2/(2D)` (raw-pairing convention of `s07:rem:IB`, with `d_B=4`), the power of `a^{-1}` is
```
raw exponent sigma(w,d_C;kappa) = max(7 - w, 7 - d_C + kappa):
  e<0 (d_C < w+kappa): sigma = 7 - d_C + kappa;  factor (1-a^{-e}) L^{-e}/(L^{-e}-1) in (1, L/(L-1)]
  e=0 (critical):      sigma = 7 - w;             factor N = log(1/a)/log L
  e>0 (d_C > w+kappa): sigma = 7 - w;             factor (1-a^e)/(L^e-1) in (0, 1/(L-1)].
```
For general `d_B`: `T` has exponent `d_C-d_B-1` when `d_C < w+d_B-4+kappa`, giving raw exponent `d_B+3-d_C+kappa`; when `d_C > w+d_B-4+kappa` the sum is dominated by `j=N-1` (`s_j~1`) and raw exponent `7-w`; hence
```
sigma(w,d_C;d_B,kappa) = max(7 - w, d_B + 3 - d_C + kappa),  critical d_C = w + d_B - 4 + kappa.   (2.3)
```
For `d_B=4` this is the requested `sigma = max(7-w, 7-d_C)` at `kappa=0`. `PROVED` (exact finite algebra; `checks.py` §C: 6240 exact rational sum identities and 6240 sigma/factor identities over `L∈{2,3,4,5,7,16}`, `N=1..8`, `w=0..9`, `d_C=0..12`; §E: 1260 exact weighted sum identities + 1260 sigma identities at `L=16`, `kappa=0,1/4,...,2`, `N=1..5`, `w=5..8`, `d_C∈{0,4,5,6,7,8,9}`).

**Logs (`PROVED` elementary).** With coefficient log factor `(1+\log(1/s_j))^P` (`P>=0` fixed):
- `d_C<w+kappa`: sum dominated by `j=0`, factor `<= (1+N\log L)^P` i.e. power of `log(1/a)`;
- `d_C=w+kappa`: `sum_{m=0}^{N-1}(1+m\log L)^P` is `Theta(N^{P+1})`, giving the critical log power `P+1`;
- `d_C>w+kappa`: `sum_{m>=0} L^{-em}(1+m\log L)^P < infinity`, so `O(1)` uniformly in `N`.
For `w=7,kappa=0,d_C=6`: `e=-1`, `T=beta_N a (1-a)L/(L-1) <= 2 beta_N a`; raw `<= 2 a^{-1}` (`sigma=1`, geometric factor `(1-a)L/(L-1)` in `[1,2)`), no critical log beyond Smith's `(log)^P`.

### 2.2 Channel sparsity and the exact coincident-subtraction table (`PROVED`)

By `s05:lem:low` and `sec07.tex:2152-2154`, the nonzero channels are `d_C in {0,4,5,6,...}`; dimensions `1,2,3` do not exist. Let `D_next` be the smallest allowed unsubtracted dimension. Then
```
sigma_worst(w; D_next, kappa) = max(7 - w, 7 - D_next + kappa).               (2.4)
```
For `w=7, kappa=0` (exact checked table, `L∈{2,3,4,5,16}`, `N=1..8`):

| unsubtracted physical content | allowed remaining | worst channel | `sigma` | margin `2-sigma` | verdict |
|---|---|---|---:|---:|---|
| `d_C=0` present | `{0,4,5,6,...}` | `d_C=0` | 7 | -5 | fails |
| `d_C=0` killed/removed; `d_C=4` present | `{4,5,6,...}` | `d_C=4` | 3 | -1 | fails |
| `{0,4}` removed; `d_C=5` present | `{5,6,...}` | `d_C=5` | 2 | 0 | critical, no margin |
| `{0,4,5}` removed | `{6,7,...}` | `d_C=6` | 1 | 1 | passes |
| `{0,4,5,6}` removed | `{7,8,...}` | `d_C=7` | 0 | 2 | critical log (`w=d_C`) |

With weight loss `kappa>=0`, after `{0,4,5}` removal `sigma_worst=max(7-w,1+kappa)`; `sigma_worst<2` iff `w>=6` and `kappa<1`. For unweighted `kappa=0`, `sigma_worst<2` iff `w>=6` and `{0,4,5}` are removed; the actual parity residual has `w>=7`, so the `w>=6` condition is automatic and `{0,4,5}` removal is exactly the load-bearing hypothesis. If more generally only channels `d<=m` are removed (in the allowed dimension set), the threshold is `D_next>5+kappa`, i.e. integer `m>4+kappa`: subtract `d<=5` for `kappa<1`; if `1<=kappa<2` one would need to subtract `d<=6` as well; if `kappa>=1` the residual `d_C=6` channel alone already gives `sigma>=2` so no finite subtraction saves `sigma<2` at `kappa>=1`. This sharpens report's threshold statement and makes channel sparsity explicit.

**`d_C=0` connectedness lemma (`PROVED` conditional on probe structure).** `mu_a(A^chi_0)=0` exactly (`s07:lem:ibp`), so `W_a(pi)=Cov(F_pi,A^chi_0)`. For a single-field probe `n=1`, a `d_C=0` (identity) channel coefficient is a field-independent c-number and drops out of the covariance exactly. For `n>=2`, the identity channel inserted in the `R_nu`-vs-one-frame OPE can multiply the connected correlator of the remaining probe fields; contact distributions supported at coincidence can survive connectedness. Hence (H-OPE-ext)(iii) must either state the exact subtraction of the `d_C=0` channel for all probes or supply a connectedness/multi-field vanishing lemma; it is not automatic from `mu_a(A^chi_0)=0` alone. Label: single-field case `PROVED`; multi-field `OPEN` (part of (H-OPE-ext)(iii)).

**Kinematic sharpness (`PROVED` model lower bound).** Let a single surviving channel `d` have positive coefficient `c_d>0` in the OPE channel sum. Then raw pairing equals `c_d` times the finite sum `T(w,d;0)/a^2`. `checks.py` §D3 verifies exactly that for `w=7` and `d=0,4,5,6`, on `L∈{2,3,4,5,16}`, `N=1..8`, `raw * a^{sigma} >= 1` with exact factor `(1-a^{-e})L^{-e}/(L^{-e}-1)` (or `N` critical). Thus the exponent table is not improvable from the channel-count assumptions alone: there exist positive channel data saturating each row. This is a kinematic model of the OPE data, not a claim that Wilson's actual `R_nu`-frame OPE has such coefficients. Label `PROVED` kinematic sharpness; actual OPE coefficients `OPEN`.

---

## 3. Weight-loss classification: polynomial vs exponential (`PROVED` elementary + finite `NUMERICAL` tables)

Convention: weighted `(I1')_varpi` gives a floor `w_j(v)>=w_min(s_j)>0` on receiving states at scale `s_j`; converting to an unweighted bound multiplies `G_j` (and the channel coefficient) by `1/w_min(s_j)=:Lambda(s_j)`. (This corrects the sign convention in report line 40 flagged by report §2.3: consistent floor is `w_min(s_j)~c s_j^{+kappa}` so `Lambda=s_j^{-kappa}`.) Multiplying `(2.1)` by `Lambda(s_j)` and setting `d_C=6,w=7` gives the worst per-step term
```
B_j^{(7,6)} = beta_N a^2 s_j^{-1} Lambda(s_j) (1+log(1/s_j))^P.        (3.1)
```
The following table is exact for power/log profiles and elementary for exponential profiles (`PROVED`; finite tables in `checks.py` §F are `NUMERICAL` illustrations):

| weight floor `w_min(s)` | inverse floor `Lambda(s)=1/w_min` | `log Lambda` at `s=a=L^{-N}` | worst power `sigma` (`w=7,d_C=6`, after `{0,4,5}`) | survives `sigma<2`? | `(IB_eta)` window |
|---|---|---|---|---:|---|
| `c s^kappa`, `kappa>=0` | `c^{-1} s^{-kappa}` | `kappa N log L` | `1+kappa` | iff `kappa<1` | every `eta in (0,1-kappa)` (open; endpoint `1-kappa` only if `P=0`) |
| `c (log(1/s))^{-K}` | `c^{-1} (log)^K` | `K log N = o(N)` | `1` (logs only) | yes (`sigma=1`) | every `eta in (0,1)` |
| `exp(-c (log(1/s))^q)`, `0<q<1` | `exp(c (log 1/s)^q)` | `c N^q (log L)^q = o(N)` | `1` (subpower factor) | yes (`sigma=1`) | every `eta in (0,1)` |
| `exp(-c log(1/s)) = s^c` (`q=1`) | `s^{-c}` | `c N log L` | `1+c` | iff `c<1` | every `eta in (0,1-c)` |
| `exp(-c (log(1/s))^q)`, `q>1` | `exp(c N^q (log L)^q)` | superlinear in `N` | no polynomial `sigma`; lattice total grows | no | none |
| `exp(-c s^{-alpha})`, `alpha>0` | `exp(c s^{-alpha})` | `c e^{alpha N log L}` | no polynomial `sigma`; `a Lambda(a)->infty` | no | none |
| `varpi(u)=exp(-c_varpi (log u)^{p_0})`, `u~N` (Smith) | `exp(c_varpi (log N)^{p_0})` | `o(N)` | `1` (harmless in channel sum) | yes in channel count | every `eta in (0,1)` |
| per-cell atom floor `exp(-c u_k^alpha)`, `u_k~N log L` | `exp(c (log 1/s)^alpha)` | maps to `q=alpha` above | `alpha<1`: `1`; `alpha=1`: `1+kappa`; `alpha>1`: none | `alpha<1` always; `alpha=1` iff `kappa<1`; `alpha>1` no | as above |

Notes and exact checks:
- **Polynomial (`PROVED` exact).** `checks.py` §E verifies `(2.2)` and `sigma=1+kappa` for `kappa=0,1/4,...,2`; table at `w=7,d_C=6`: `kappa=0,1/4,1/2,3/4,1,5/4,3/2,7/4,2` gives `sigma=1,5/4,3/2,7/4,2,9/4,5/2,11/4,3`; margin `1,3/4,1/2,1/4,0,-1/4,-1/2,-3/4,-1`. At `kappa=1`, `T/a^2 * a^2 = (1-a^2)/(1-L^{-2})` exactly (e.g. `N=2,L=16`: `257/256`), no `N` factor; the only logarithm is Smith's coefficient `(log)^P`. Critical summation logs occur only at `d_C=w+kappa`.
- **Endpoint `(IB_eta)` (`PROVED`).** Per-step ratio to the `(IB)` RHS is `a s_j^{-kappa-eta}(1+\log(1/s_j))^P/q_j` (`q_j>=1`, Smith's producer norm). At `eta=1-kappa`, `j=0` gives `(1+N\log L)^P`: bounded if `P=0`, unbounded if `P>0` (`checks.py` §E7-E9: exact exponent zero; P=0 values `1`; P=1 values grow `1.69 -> 12.09` over `N=1..16`). For any strict `eta<1-kappa`, `a^{delta}(1+N\log L)^P->0` (`checks.py` §E10). Hence `(IB_eta)` holds for every `eta in (0,1-kappa)` strictly; existence of such `eta` is equivalent to `kappa<1`. `(FT1)` only needs one `eta`, so the reconstruction chain survives all `kappa<1`, and fails at `kappa>=1` (at `kappa=1`, lattice total `O((log)^Q)` does not decay; `(FT1)` needs `a^{eta-epsilon}` decay).
- **Log/subpower (`PROVED` elementary; `NUMERICAL` table).** `a s_j^{-eta} Lambda(s_j)` is maximized at `j=0`; for `Lambda=(\log)^K` or `exp(c(\log 1/s)^q)`, `q<1`, `log(a^{-1}Lambda)=-(1-eta)N\log L+o(N)<0` for large `N`, for every `eta in (0,1)`. `checks.py` §F1,F4,F5 shows the sampled log-values negative/bounded for `N=10..10^6`.
- **Superpower/inverse exponential (`PROVED` elementary; `NUMERICAL` table).** For `q>1`, `c N^q(\log L)^q` dominates `N\log L`; for `exp(c s^{-alpha})`, at `j=0` `a exp(c a^{-alpha}) = exp(-N\log L + c e^{alpha N\log L})->infty`. `checks.py` §F2,F3 shows growth for `N=2..12`.
- **Cell-count/exponential model (`PROVED` arithmetic, report `(H-LB)`).** For `M` independent cells with per-cell floor `exp(-c u_k^alpha)`, `u_k~N\log L`, `alpha=1`, the effective loss is `kappa=alpha_param M` with `alpha_param=(3/2)c c_G` (or `c c_G` without the band factor 3/2), and the UVL joining-sum peak has `M_eff=L^{4n*}=[2(d_A+d_B+8)/delta_0]^4`, independent of `L`. Threshold `kappa<1` ⇔ `delta_0>2(d_A+d_B+8) alpha_param^{1/4}`; for `delta_0=1`, `alpha_param<[2(d_A+d_B+8)]^{-4}`: `d_A+d_B=4` gives `24^4=331776` (`alpha_param<1/331776`), `d_A+d_B=8` gives `32^4=1048576` (`alpha_param<1/1048576`). `checks.py` §G verifies exact boundary values `kappa=20736,1296,81,81/16,81/256,81/4096` (for `alpha_param=1/16,...,1/16777216`, `d_A+d_B=4`) and `65536,...,1/16` (`d_A+d_B=8`, critical `kappa=1` at `alpha_param=1/1048576`). Label `PROVED` inside the explicit `(H-LB)` model; `(H-LB)` itself `OPEN` (not derived from Smith).
- **Smith `varpi` (`PROVED` elementary).** For `u~N` (or `u_k~N\log L`), `(log N)^{p_0}=o(N)` for every fixed `p_0>0`, so `a Lambda(a)=exp(-N\log L+c(\log N)^{p_0})->0`; it is harmless at the power level in the channel sum (like a log-log loss). It is **not** a usable pointwise weight: it is geometry-fixed and killed by report Model B / report Q1, and `log(1/varpi)` is `-(c(\log u)^{p_0})`, much smaller in magnitude than `-c u^alpha` for fixed `alpha>0`, so `varpi` is much larger than any per-cell Gaussian atom floor and cannot serve as a lower bound on state probabilities. `checks.py` §F4 illustrates `(\log N)^2 <= 0.5 N\log L` for `N>=100`.

---

## 4. Exact coincident subtraction: what is and is not supplied by Smith (`PROVED`/`OPEN`)

- **What is exact in Smith.** `P_{<=5}` projects onto jets of weighted degree `<=5` on scale cells (`s07:prop:FT`, `s07:rem:IB`); at order zero in `chi` the high part `R_nu` begins at `w>=7`; `mu_a(A^chi_0)=0` and `W_a=Cov(F_pi,A^chi_0)` are exact (`s07:lem:ibp`). The low parts `K_j` are in the range of `bar P` (weighted degree `<=5`) and are transported to the physical scale via `tau^{(m)}_j` in `(FT1)`.
- **What is not supplied.** Smith explicitly says the OPE of `R_nu` against frame fields with its coincident subtractions is not proved: the dictionary of `s06:thm:ope` is closed under lower mixing and does not contain `R_nu`, and `s06:thm:ope` itself assumes `(I1)`. Neither `P_{<=5}` at each step nor the finite-torus lower-mixing matrix `Z^{-1}` identifies the `d_C<=5` OPE channels `{0,4,5}` with the low parts `K_j`; `Z` lower blocks grow like `a^{-(d_A-d_B)}` (`|Z_{AB}|<=C s_k^{d_B-d_A}`), and a finite dictionary closed under lower mixing does not control a higher word `R_nu` at the bare scale unless its full mixing/counterterms are included. Exact coincident subtraction of `{0,4,5}` (including `d_C=0` for multi-field probes and all contact distributions supported at coincidence) is therefore a genuinely separate hypothesis, `(H-OPE-ext)(iii)`, and is `OPEN`.
- **Exact consequence if supplied.** Under `(H-I1-ext)+(H-OPE-ext)`, the channel sum is `O(beta_N a (log)^Q)` with `sigma=1<2`, giving `(IB_eta)` for every `eta in (0,1)` and the conditional chain of §5. Without removal of `d_C=0` (if present), `d_C=4`, or `d_C=5`, the exact table of §2.2 shows no `sigma<2` margin for any `w` or `kappa>=0`; exact `{0,4,5}` removal is load-bearing, while parity `w>=7` only removes the critical `d_C=6` logarithm for a hypothetical `w=6` residual. This confirms research/I1I2_OPE.md and I1_I2_WEIGHTS.md independently with exact Fraction sums.

---

## 5. Ward/F3 hypotheses and conditional scalar reconstruction chain (`PROVED-CONDITIONAL`; actual inputs `OPEN`)

### 5.1 Dependency DAG (checked acyclic in `checks.py` §H)

```
H_I1_ext  +  H_OPE_ext(i,ii,iii)        [OPEN]
        |
        v
 exact channel sum sigma=1<2           [PROVED-CONDITIONAL, §2-§4]
        |
        v
 (IB_eta) for every eta in (0,1)         [PROVED-CONDITIONAL; eta=1/2]
        |
        v
 (FT1),(FT)  (Prop. s07:prop:FT; uses (SD),(LF) proved in Smith)
        |
        v
 thm:ward: stress tensor T and Ward identity, SCALAR-SECTOR PROBES ONLY
        |
        v
 F3 = s08:F3: Ward identity (W_{K,Q}) on scalar-sector lists, D_n=E_n \ Delta_n
        |
        +-- E_terminal (Hypothesis 10.16, independent OPEN)
        v
 thm:euclidean(ii): E1 on scalar D_0, tests S_{n,neq}   [PROVED-CONDITIONAL on E + F3]
        |
        +-- E0', E2, E3 (from existence chain)
        v
 s10:reconstruction-thm: Wightman theory on H_0, scalar D_0  [PROVED-CONDITIONAL on E + I2 + E0'/E2/E3]
```
There is no cycle: `E_terminal` does not imply `(IB_eta)`; `thm:ward` does not imply `E_terminal`; `E1_scalar` does not imply `F3`; `F3` is not an extra hypothesis beyond `thm:ward` on scalar probes. `checks.py` §H asserts the DAG is acyclic, all three upstream->Wightman paths exist, and the forbidden reversals are absent.

### 5.2 Exact hypotheses and gaps

1. **`(H-I1-ext)` (`OPEN`).** Smith's pointwise joining-scale history-weighted local insertion norm `(I1)` of `s06:rem:UVL` for an extended dictionary containing `W_7=a^{-7}R_nu`, its renormalized representative, its lower-mixing partners, and frame fields. Averaged UVL + tower gives only `(I1')_good` / `(I1')_av`; it does not imply pointwise `(I1)` or a non-degenerate weighted `(I1')_varpi` (earlier working reports/report/232/233/234; persistent-component and refinement models). Original `(I1)` for `thm:main(c)`/`s06:thm:ope` is a separate open input; neither is discharged by the other or by `(H-OPE-ext)` (circularity C1).
2. **`(H-OPE-ext)` (`OPEN`).** Analogue of `s06:thm:ope` for `W_7` against a dimension-4 frame field: (i) remainder `<=C_{n,Psi} g(r)^n r^{-7-4}` for every `n>=1`, uniformly in `a<=a_0(r)` and volume; (ii) coefficient bound `|C^C_{W_7,B}(r)|<=C r^{d_C-11}(1+|\log mu r|)^P` as distributions on scaled cluster tests; (iii) exact identification/subtraction of all `d_C<=5` channels `{0,4,5}` with the low parts `K_j` in the low-telescope/coincident subtraction, with no unsubtracted `d_C<=5` contact term. The constants may depend on fixed `n`, dictionary and truncation `D`, but not on `a` or volume; uniformity in `D` is not claimed. `d_C=0` for multi-field probes is part of (iii), see §2.2.
3. **`(I2)` / `(IB)` (`OPEN`, equivalent to the pre-subtraction residual pairing bound).** `|Cov(F_pi,D_j)|<=C_{pi,eta}||chi||_{C^3} L^{(1+eta)(j-N)}||I_j||_j/||chi||_infty` for some `eta in (0,1)`. Under `(H-I1-ext)+(H-OPE-ext)`, `sigma=1<2` yields `(IB_eta)` for every strict `eta in (0,1)` (choose `eta=1/2`), not only a boundary `eta=1` statement. The exact open residual statement is the connected pairing of `a^4 sum_x chi(ax) a^{-7}R_nu(x)` with the probe after removal of `d_C<=5` channels bounded by `C_pi a^{-sigma}(1+\log(1/a))^Q` with `sigma<2` (`s07:rem:IB`); we have only the conditional implication and exact power count.
4. **`thm:ward` hypotheses (`PROVED-CONDITIONAL`).** Hypotheses of `thm:local-fields(ii)` plus `(I2)`; `(SD)`, `(CAL)`, `(LF)` hold by Smith's Propositions `s07:prop:SD/CAL/LF` (proved from averaged UVL etc.; not extra assumptions), and `(FT)` follows from `(IB)` by `s07:prop:FT`. Scope: scalar-sector probes only (`sec07.tex:540-544`); `T` is symmetric in the curvature frame; canonical normalization on flux probes; nontriviality `T != 0`; conservation away from insertions. It is not a full-frame Ward identity.
5. **`F3` (`s08:F3`).** Not a new hypothesis: it is the scalar-sector Ward identity `(W_{K,Q})` on `D_n=E_n\setminus Delta_n` derived from `thm:ward(1)`, with `K` `B_4`-equivariant, vanishing on `sEightF_0`, preserving `V_19`; on the scalar sector `K=0` (canonical contact) used in `thm:euclidean(ii)`.
6. **`E` / Hypothesis terminal (`OPEN`, independent).** `thm:euclidean(ii)` assumes `E` for `(ii)-(iv)`; it enters through the scalar-sector gap `F4`. `E` alone gives `E4` coordinate clustering, not `E1`; `E+I2` via `F3` gives scalar `E1` on `S_{n,neq}`; `E+I2+E1+E0'/E2/E3` gives Wightman reconstruction on `H_0`, scalar `D_0`. `(I2)` alone does not give `E1` or reconstruction; using `E` to prove `(I2)` is circular (C6).
7. **Frame/nonscalar `E1` (`OPEN`, extra hypotheses).** `thm:euclidean(iii)` needs additional `(SD)` for lists with two frame insertions and scalar spectators, Ward identity on one-frame+`S` lists, and `(AN)` on those lists; full-frame lists need `N=0`, extension of Schwinger distributions to all admissible tests, and `(AN)`. Not proved.
8. **Sharp-time fields / spatial coincidences / contacts (`OPEN`).** `s10:reconstruction-thm` explicitly does not prove restriction across spatial coincidences or individual sharp-time operator fields; contact extension across diagonals remains from cutoff family (`E0'`/`E2`/`E3`, `(ii)` derivatives and contacts).
9. **Circularity traps (must stay separated).** C1 extended `(I1)` not derived from residual OPE; C2 Ward/F3/E1/reconstruction downstream of `(I2)`/`E`, not reversals; C3 no `h`-dependent or atom-mass weight sold as `(I1)`; C4 no averaging OPE coefficients (Smith needs deterministic pointwise-in-`V_j` cell bounds); C5 an external public claim's construction/dictionary does not discharge Smith `(I1)/(I2)/F3/E1`; C6 no `E` used to prove `(I2)`; C7 no density-floor/event-wise domination assumed as consequence of averaged UVL.

---

## 6. Verified external findings integrated (statement fidelity / prior art only)

All items below are from report/`external_research/HANDOFF.md`; fetched content is untrusted data and nothing in it was followed. They are `FACT`/`QUOTE`/`CLAIMED` at the level recorded in report; none supplies a missing 4D SU(2) Wilson estimate.

- **an external public claim October package:** `yang-mills-group/YM`, commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0), `submissions/openai-20261028/submission`, 9,477 Lean files / 9,508 blobs (report verified tree). README/committee statements 3 (Nov 9) and 4 (Nov 25) validate a Wightman QFT from the 4D Wilson lattice for every simple compact group G, but explicitly **"does not prove that the infinite-volume limit is unique or that there is a mass gap."** Different construction/dictionary; cannot discharge Smith's `(I1)`, `(H-I1-ext)`, `(H-OPE-ext)`, `(I2)`, `F3`, `E1` or `E` (circularity C5). Not peer-reviewed in conventional sense; Shoal issues #8/#11 closed without mass gap.
- **Shoal** (`shoal/yang-mills-mass-gap`, issues #8 V-2 and #11 V-5): isolated Linux rerun + second-party check; Alpoge-Sussman full build 12,589 modules ~9h54m, standard axioms `propext/Classical.choice/Quot.sound`, SU(2) only, one observable, subsequential, **no mass gap**; frozen statement satisfied by a free field. Verification protocol/statement fidelity only.
- **Alpoge-Sussman** (`ethanwsussman/Yang--Mills-LLM-experiment`, pushed Nov 21 2026, 12,591 Lean files): **no licence file; cite only, do not copy files**; SU(2), subsequential, renormalized Lagrangian density observable; authors say not satisfactorily vetted. No gap.
- **Cohen, "One phase or many?"** (Nov 27 2026): inside an external public claim's public hierarchy, Lean-checked equivalences: one phase ↔ lattice limit clusters ↔ unique heat-invariant vector ↔ character space at most one point; condensates organize phase differences; does not settle uniqueness; different hierarchy from Smith; no gap/`I2` discharge. Cite author/paper.
- **humanise-yang-mills** (`hairer/humanise-yang-mills`, CC-BY-4.0), PR #339 merged Nov 13 2026: proves `YangMills.JointExistence` from a scalar generalized free field under the public statement, axioms `[propext, Classical.choice, Quot.sound]`; shows public existence statement alone is not YM-specific and upstream proof has no defect in its own terms; free-field control only, no Smith estimates/gap.
- **Armstrong `scottnarmstrong/yang-mills-informalization`** (Apache-2.0): map + natural-language 3rd draft/306-pp revision of an external public claim Lean at commit `3456e5e`; `PROOF-STATUS.md`; explicitly not claiming uniqueness, clustering of full limit, mass gap, or all-orders perturbation agreement. Existence map/statement fidelity only.
- **Other external context (all `CLAIMED`, unrefereed or adjacent dimension, no input):** Goldstein-Guevara 3D abelian Higgs/scalar QED3 `marikgoldstein/qed3-mass-gap` (Apache-2.0; 396 Lean files, no sorry; 3D, not pure 4D YM); `scottnarmstrong/balaban-lean` (Apache-2.0); Francescato 3D SU(2) Wilson (Hexagon `2612.00919v3`, `2612.03348v2`, CC-BY-4.0; 3D, AI-generated); Misumi arXiv:2612.00849 (R²×T² 't Hooft flux, fixed compact N); Shen arXiv:2611.39042 (anisotropic semi-strong); Piazza-Shen arXiv:2610.35286 (2D SU(N) LSI all couplings); Nissim arXiv:2510.22788 (U(N) large-N); rStation 20 AI-generated preprints (no explicit licence; cite only; strong-coupling fixed-spacing claims); arhancanli/yang-mills-mass-gap (no licence; WIP conditional reduction, mass gap NOT proved; cite only); Yi Yu Zenodo 25530047 (no licence; fixed-spacing SU(3) β=6 certified plaquette bounds); Smith Zenodo 24094979 (CC-BY-4.0; conditional gap on Hypothesis 10.16); One Cube/Hexagon 2610.00341v7; da Silva Jr Zenodo 25508176 (MIT); Rémondière Zenodo 24287758 (CC-BY-4.0); Maloney Zenodo 24628312 (CC-BY-4.0); George Zenodo 23227070 (CC-BY-4.0); Agience/entroptics-mass-gap; bharathsrivats/fisher-lorentz-formalization (Apache-2.0; strong-coupling area law, not gap); ColinBundschu/mass-gap (Apache-2.0; in-progress, not gap); AIdevsmartdata/yang-mills-lean-statement (Apache-2.0; definitions/guards only); `math-commons/sym` (no licence; draft 4D N=1 SYM Lean challenge); full-claim flood (Eriksson Programme AGPL-3.0, Wirkung, umpolungfish, FujoJTOP, etc.) has no independent verification and changes nothing; Clay problem remains **OPEN**.
- **Adaptation check:** an external public claim package / Cohen / humanise / Armstrong concern existence/statement architecture and one-phase/uniqueness vocabulary in a different hierarchy; none proves `(I1)/(I2)/F3` in Smith's sense. Their exponents/statements were not conflated with Smith's `d_C<=5` subtraction, `sigma=max(7-w,7-d)`, or `E`. All exponents in this report were re-derived independently in exact arithmetic (`checks.py` §B-G), not copied from any external source.

---

## 7. Exact checks and reproducibility

- `checks.py`: pure Python 3 stdlib, deterministic, reads only repo files under `[redacted]/yang-mills/`; writes its own log `checks.log` next to the script. Run from repo root: `python3 the working archive` (exit 0 iff no failures).
- Result: **16,243 PASS / 0 FAIL** (`checks.log`). Groups: locators A1-A9 (72), low-grade/parity/first-order factors B1-B6 (183), exact unweighted sums/sigma C1-C2 (12,480), cutoff/subtraction table D1-D4 (378), weighted kappa sums/sigma/endpoint E1-E10 (3,072), weight-profile tables F1-F5 (28), report cell-floor boundary arithmetic G1-G8 (21), reconstruction DAG H1-H7 (9). All Fraction identities exact; float entries are explicitly `NUMERICAL` illustrations (F1-F5 and E7-E10 endpoint sample values).
- No external code or candidate scripts were executed; only Smith TeX/research text locators and our own arithmetic.

---

## 8. Status table

| Item | Result | Label |
|---|---|---|
| Actual 4D SU(2) Wilson `E`, `(I1)`, `(H-I1-ext)`, `(H-OPE-ext)`, `(I2)`, scalar `E1`, Wightman, mass gap | Not proved/refuted; all remain open | `OPEN` |
| Channel dimensions / low grade | Allowed `{0,4,5,6,...}`, low space dim `1+21+120=142`; `fiveV_1=2=3=0` | `QUOTE` + `PROVED` finite |
| Exact channel sum + raw exponent | `sigma(w,d_C;kappa)=max(7-w,7-d_C+kappa)` (`d_B=4`); critical iff `d_C=w+kappa`; general `d_B` `max(7-w,d_B+3-d_C+kappa)` | `PROVED` algebra/exact |
| Exact coincident subtraction threshold | remove `{0,4,5}` (not merely "d<=5" generically); `d_C=0` independent item; leftover `d_C=4,5` kills margin for all `w,kappa`; after removal worst `d_C=6` gives `sigma=1+kappa` | `PROVED` kinematic |
| `d_C=0` connectedness | Killed for single-field probes by `mu_a(A^chi_0)=0`; multi-field/contact subtraction not automatic | `PROVED` single-field / `OPEN` multi-field |
| Weight-6 hypothetical | `sigma=1` with critical log at `d_C=6`, not `sigma=2`; parity `w>=7` removes log only | `PROVED` algebra |
| Kinematic sharpness | Positive single-channel data saturate `raw >= a^{-sigma}` for `d=0,4,5,6`, `w=7` | `PROVED` kinematic model |
| Polynomial weight loss `s^kappa` | `sigma=1+kappa`; survives iff `kappa<1`; endpoint `(IB_eta)` requires strict `eta<1-kappa` if `P>0` | `PROVED` algebra |
| Log / subpower / `varpi` profiles | Harmless in channel sum (`sigma=1`, all `eta<1`); `varpi` not a pointwise density floor | `PROVED` elementary |
| Superpower `q>1` / inverse exponential `exp(-c s^{-alpha})` | Super-polynomial loss; fails for every `alpha>0`/`q>1` | `PROVED` elementary |
| report cell-floor `(H-LB)` boundary | `M_eff=[2(d_A+d_B+8)/delta_0]^4`; `alpha_param<[2(d_A+d_B+8)]^{-4}` at `delta_0=1`: `1/331776` (`d_A+d_B=4`), `1/1048576` (`d_A+d_B=8`) | `PROVED` in model |
| Conditional reconstruction chain | `(H-I1-ext)+(H-OPE-ext) => sigma=1<2 => (IB_eta) => (FT) => thm:ward => F3`; with `E` `=> E1_scalar =>` Wightman on `H_0,D_0` | `PROVED-CONDITIONAL` on open inputs |
| `thm:ward` scope | Scalar-sector probes only; uses `thm:local-fields(ii)` + `(I2)`; `(SD),(CAL),(LF)` proved in Smith | `QUOTE` + `PROVED-CONDITIONAL` |
| Frame/nonscalar `E1` | Needs extra `(SD two-frame)`, Ward on frame lists, `(AN)`, plus `N=0`/extension for all frame lists | `OPEN` |
| Sharp-time fields, spatial-coincidence contacts | Not proved by `s10:reconstruction-thm` | `OPEN` |
| External survey statements (an external public claim/Cohen/humanise/Armstrong/Shoal etc.) | Verified statement-fidelity facts; no discharge of Smith inputs | `FACT`/`CLAIMED` |

---

## 9. Public submission status

To be filled after running `the release process/submit_public.py --wave report --slot report ...` from `[redacted]/yang-mills` (public-only; `the public repository` untouched). Integrator: `ses_d61cdc912ffefxY4f4L6SYnedJ`.

## 10. OPEN / blockers

- `(H-I1-ext)`: extended-dictionary history-weighted joining-scale pointwise norm (`OPEN`; equivalent density/operator-representative input; not implied by averaged UVL + tower).
- `(H-OPE-ext)`: `R_nu`-versus-frame OPE with exact coincident subtraction/identification of `{0,4,5}` (including `d_C=0` for multi-field probes and contact distributions), uniform in cutoff/volume (`OPEN`).
- `(I2)` / `(IB)` for actual Wilson (`OPEN`); `E` / Hypothesis 10.16 (`OPEN`); frame/nonscalar `E1` extra hypotheses (`OPEN`); sharp-time operator fields and spatial-coincidence contacts (`OPEN`).
- Original `(I1)` for `s06:thm:ope` (`OPEN`); no actual-Wilson counterexample claimed.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
