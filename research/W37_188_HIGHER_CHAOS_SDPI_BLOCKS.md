# report - E2 Exploit-Bridge: Higher-chaos SDPI exact blocks (Opening 21)

**Slot:** report (E2 Exploit-Bridge, Opening 21) · **Date:** 2026-12-23
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN` (plus `QUOTE` for inherited statements). No claim here is an actual 4D SU(2) Wilson estimate; Clay problem remains `OPEN`.

---

## 0. Verdict at a glance

1. **Exact product-Hermite block reduction and a new compressed-`kappa` identity (`PROVED`).** In the 1D product Gaussian block-average model (`b=2`, `M=2L` sites, `n'=2n`, coarse cube `n`, form prefactor `a=L/n`), the `m`-th Wiener chaos splits into block-degree sectors `ms=(m_0,\dots,m_{L-1})`, `\sum m_y=m`. In every sector the coarse subspace `H_c` is **one-dimensional**, spanned by the pure-`u` Hermite vector `v_k=\sqrt{P_{ms}(k)}`, with `P_{ms}(k)=\prod_y\binom{m_y}{k_y}2^{-m_y}`; the fine cube form is diagonal in the site-occupation (product-Hermite) basis with eigenvalues `t_0(k)=C(k)/M` (`C(k)` = number of length-`n'` fine cubes meeting the occupied sites); the coarse cube form is `t_B |v\rangle\langle v|`, `t_B=N^c(\mathrm{supp}(ms))/L`. The exact sector Gram blocks are (Prop. 2.1)
   \[
   \alpha=\frac1a\lambda_{\max}(I-vv^T,\operatorname{diag}t_0),\quad
   \beta=t_B\,\mathbb E_P[t_0^{-1}],\quad
   \delta^2=\frac{t_B}{a}\operatorname{Var}_P(t_0^{-1}),\quad
   \varepsilon_D=1-\frac{\mathbb E_P[t_0]}{t_B},\quad
   \ell=\frac a{t_B}\operatorname{Var}_P(t_0),
   \]
   and the compressed M2 operator has the exact scalar value
   \[
   \boxed{\ \kappa_{\rm sec}=1-\frac{1}{\mathbb E_P[t_0]\,\mathbb E_P[t_0^{-1}]}
   =1-\frac{1}{\beta\,(1-\varepsilon_D)}\ }
   \tag{0.1}
   \]
   (the second equality is an exact identity on every scalar-coarse sector). First chaos has `C(k)=2n` identically on every occupied block; hence **`\kappa\equiv0` at `m=1` in every sector** (`PROVED`). The new `\kappa` column reproduces the certified earlier working reports anchors (`L=4,n=2,m\le2`: `\beta=15/14`, `\delta^2=1/100`, `\varepsilon_D=1/16`, `\ell=1/48`) and adds exact `\kappa_{\max}=1/71`.

2. **Sharp exact chaos-2 compressed-`kappa` formulas and global `m=2` maxima (`PROVED`).** Four exact extremal sectors:
   - single block of degree 2: `\kappa=1/(4n+1)^2`, `\beta=(4n+1)/(4n+2)`, `\delta^2=1/[4(2n+1)^2]`, `\ell=1/(16n^2)`, `\varepsilon_D=-1/(4n)`;
   - two adjacent blocks of degree 1 (`L\ge n+2`, `n\ge2`): `\kappa=1/(8n^2+16n+7)`, `\beta=1+1/(8n^2+16n+6)`, `\ell=1/[8n(n+1)]`, `\varepsilon_D=0`;
   - two blocks separated by `n` blocks on `L=2n`: `\beta=1+1/(8n-2)`, `\varepsilon_D=1/(8n)`;
   - separated pairs with both gaps `>n` have deterministic `C`, so `\kappa=0`.
   Exhaustive exact rational `m=2` sector maxima for `n=1..4` (and formulas for all `n`, verified `n\le6`):
   \[
   \kappa_{\max}^{(2)}(n)=\begin{cases}1/25,&n=1\quad(\text{single block}),\\[1mm]1/(8n^2+16n+7),&n\ge2\quad(\text{adjacent pair}),\end{cases}
   \qquad
   \beta_{\max}^{(2)}=1+\frac1{8n-2},\quad \varepsilon_{D,\max}^{(2)}=\frac1{8n}.
   \]
   Thus **the compressed M2 bound `\kappa\le K/n^2` holds already at second chaos in this exact testbed, with the sharp asymptotic constant `K=1/8` in `n`-units (`1/2` in `n'=2n` units)**, and **first-chaos truncation gives `\kappa=0`, i.e. completely misses the leading `\kappa` constant** (`COUNTEREXAMPLE` to first-chaos sufficiency for compressed M2). This resolves report §5.3's slow growth `\kappa n'^2=0.16,0.225,0.283,0.322`: those values converge to `1/2`, not diverge.

3. **All-chaos product Gaussian: exact binary formula, scans, and candidate (`PROVED` formula + `NUMERICAL`/`CONJECTURE` extremality).** For any binary support with cyclic gaps `d_j` (`\sum d_j=L`) and iid Bernoulli endpoint choices `\varepsilon_j`, `C=\sum_j\min(2d_j+\varepsilon_j-\varepsilon_{j+1},2n)` and
   \[
   \kappa=1-\frac{1}{\mathbb E[C]\,\mathbb E[1/C]},\qquad
   \beta=2B\,\mathbb E[1/C],\qquad
   \varepsilon_D=1-\frac{\mathbb E[C]}{2B},\qquad
   \delta^2=4Bn\,\operatorname{Var}(1/C),\qquad
   \ell=\frac{\operatorname{Var}(C)}{4Bn},
   \]
   with `B=\sum_j\min(d_j,n)` (`PROVED`; re-derives report's `\varepsilon_D=r_n/(8B)` and `\beta` gap formula). Exhaustive exact binary scans (`n\le4`, `L\le\min(10,3n+4)`) and non-binary sector scans (`m\le4`, `L\le7`) give exactly the chaos-2 maxima in item 2 for `n=2,3,4` (and `n=1` non-binary single-block `1/25`), and never exceed them. **Candidate `CONJECTURE`:** for all `L,n\ge2` and all chaos degrees, `\kappa\le1/(8n^2+16n+7)`, `\beta\le1+1/(8n-2)`-type, attained at `m=2`; `\kappa n^2\to1/8`. **Contrast with the defect:** report's exact all-chaos `\varepsilon_D=\lfloor L/n\rfloor/(8L)\le1/(8n)` is attained at degree `\lceil L/n\rceil`, growing with `L`, not at `m=2`; `\beta`'s extremizer also grows with `L/n`, while `\delta^2,\ell,\kappa` are all worst at `m=2`. Higher chaos creates the SDPI defect `\beta-1,\varepsilon_D` and sharpens it to degree `\sim L/n`, but does not increase compressed `\kappa` beyond chaos 2 in all scanned sectors.

4. **Non-Gaussian reflection-positive leakage (`PROVED` RP/non-Gaussian; `NUMERICAL` `\kappa`).**
   - *Latent-mixture block/fibre law:* `2N` Rademacher bits `(c_y,d_y)`, coarse `\sigma`-algebra generated by `c`; mixture over a uniform `Z\in\{\pm1\}` with each bit equal to `Z` independently with probability `(1+\alpha)/2`. It is non-Gaussian and **reflection-positive** (`\mathbb E[F\,\theta F]=\mathbb E_Z[(\mathbb E_Z F)^2]\ge0` for every real `F` on a reflection half). With cube averages over all `V=1` subsets and `\alpha=1/\sqrt N` (matching the `I+J/N` Gaussian pairwise correlation `1/N`):
     | `N` | `\alpha` | `\kappa` (non-Gaussian) | `\kappa_G` same-cov Gaussian const mode | `\beta` | `\varepsilon_D` | `\alpha_{\rm SDPI}` |
     |---:|---:|---:|---:|---:|---:|---:|
     | 2 | 0.70711 | 0.15625000 | 3/35=0.085714 | 1.333333 | 1/9 | 2.6266 |
     | 3 | 0.57735 | 0.26042452 | 1/8=0.125000 | 1.609098 | 1/6 | 4.3178 |
     | 4 | 0.50000 | 0.26756015 | 0.144385 | 1.506555 | 0.094634 | 5.8518 |
     Thus a **non-Gaussian RP block/fibre law has persistent `\kappa` bounded away from 0 as `N` grows (in fact larger than the same-covariance Gaussian constant mode)**, extending the earlier working reports Gaussian RP obstruction (`\kappa=675/3619`) from Gaussian to non-Gaussian measures. It refutes any proof of generic compressed SDPI `\kappa\le K/n^2` using only positivity/RP/non-Gaussianity/permutation symmetry/coarse-law structure; it is **not** actual SU(2) Wilson and finite `N\le4` is `NUMERICAL` (exact dense double precision; `N=2` rational-looking `5/32,4/3,1/9` not interval-certified).
   - *Local non-Gaussian RP test (1D Ising ring block-product channel, `M=8,L=4,n=2`):* exact full fine space `2^8=256` reproduces report `\alpha,\beta,\delta,\varepsilon_D,\ell` to 6 decimals and adds compressed `\kappa`:
     | Ising `\beta_{\rm Is}` | `\alpha` | `\beta_{\rm SDPI}` | `\delta^2` | `\varepsilon_D` | `\ell` | `\kappa` (new) |
     |---:|---:|---:|---:|---:|---:|---:|
     | 0 | 1 | 1 | 0 | 0 | 0 | 0 |
     | 0.25 | 1.192541 | 1.002277 | 2.742e-4 | 0.001871 | 0.000623 | 0.00040735 |
     | 0.50 | 1.670895 | 1.031148 | 6.466e-3 | 0.022969 | 0.011823 | 0.00855356 |
     | 1.00 | 6.398656 | 1.174643 | 6.553e-2 | 0.109611 | 0.093089 | 0.07148094 |
     Local (nearest-neighbour) non-Gaussian RP leakage is small at weak coupling and grows with coupling; the nonlocal latent-mixture model above is the persistent obstruction.

5. **Verdict on "prove or refute compressed SDPI bounds".** `PROVED`: exact product-Gaussian sector formulas and `\kappa` identity; exact sharp `m=2` compressed bound `\kappa\le1/(8n^2+16n+7)` (`n\ge2`), so **compressed M2 `\kappa\le K/n^2` is TRUE in the product Gaussian with optimal constant `K=1/8` (`1/2` in `n'` units)**; first-chaos cannot see it (`\kappa=0`), and `m=2` is the worst degree in all exact scans. `COUNTEREXAMPLE` (non-Gaussian RP, finite `N` numerical): compressed M2 is **FALSE for generic non-Gaussian RP block/fibre laws** (`\kappa` stays bounded away from 0 for `N=2,3,4`, no `n^{-2}` decay). `OPEN`: all-chaos extremality for arbitrary torus/aspect, and all actual 4D SU(2) Wilson claims. No external input from report closes `E/H1/H2/P`.

---

## 1. Exact product-Gaussian setup and sector reduction

Let `M=2L`, sites `0,\dots,M-1` iid `N(0,1)`, blocks `y=0,\dots,L-1` containing sites `\{2y,2y+1\}`, orthogonal one-particle modes `u_y=(e_{2y}+e_{2y+1})/\sqrt2` (coarse) and `d_y=(e_{2y}-e_{2y+1})/\sqrt2` (fibre). Coarse variable `c_y=(x_{2y}+x_{2y+1})/2` spans `u_y`. In the `m`-th Wiener chaos `L^2=\bigoplus_m\operatorname{Sym}^m(H_1)`, conditional expectations are second quantizations `\Gamma(P)`: `\Pi=\Gamma(Q_\parallel)` projects onto symmetric tensors generated by `\{u_y\}`; fine cube `P_x` projects onto `\{e_j:j\in V_x\}`; coarse cube uses `Q_y` on `\{u_z:z\in U_y\}`. All forms are diagonal in total chaos degree `m` and preserve block total degrees `ms=(m_y)`, `\sum m_y=m`.

In sector `ms`, the orthonormal site-occupation Wick basis is indexed by `k=(k_y)`, `0\le k_y\le m_y`, with site occupations `k_y` on `2y` and `m_y-k_y` on `2y+1`. The pure-coarse vector in this basis is `v_k=\sqrt{P_{ms}(k)}`, `P_{ms}(k)=\prod_y\binom{m_y}{k_y}2^{-m_y}`. Define `t_0(k)=C(k)/M`, `C(k)=\#\{x: V_x\cap S(k)\ne\varnothing\}`, and `t_B=\#\{z:U_z\cap\mathrm{supp}(ms)\ne\varnothing\}/L`. Forms (`a=L/n`): `E=a\langle\,\cdot,\operatorname{diag}(t_0)\,\cdot\rangle`, `A=\|\cdot-vv^T\cdot\|^2`, `B=a t_B|\langle v,\cdot\rangle|^2`.

**Proposition 2.1 (exact scalar-coarse Gram blocks, `PROVED`).** In every sector `ms`, with `P=P_{ms}`, the entries are `(0.1)` and `\alpha=(1/a)\lambda_{\max}(I-vv^T,\operatorname{diag}t_0)`. The compressed operator `\kappa=\|T_{cc}^{-1/2}T_{cv}T_{vv}^{-1}T_{vc}T_{cc}^{-1/2}\|` equals `(0.1)`. Consequently `\kappa=1-1/(\beta(1-\varepsilon_D))`. ∎

*Proof of `\kappa` identity:* `T=a\operatorname{diag}(t_0)`, `H_c=\mathbb Rv`. The scalar Schur complement is `S=T_{cc}-T_{cv}T_{vv}^{-1}T_{vc}=a/\mathbb E_P[t_0^{-1}]`, while `T_{cc}=a\mathbb E_P[t_0]`; hence `1-\kappa=S/T_{cc}=1/(\mathbb E_P[t_0]\mathbb E_P[t_0^{-1}])`. Also `\beta(1-\varepsilon_D)=t_B\mathbb E[t_0^{-1}]\cdot\mathbb E[t_0]/t_B`. ∎

*Checks (`checks.py` §1, 74 PASS / 0 FAIL overall):* exact `Fraction` values at `L=4,n=2,m\le2` match all certified earlier working reports anchors and give new `\kappa=1/71`; identity `\kappa=1-1/(\beta(1-\varepsilon_D))` verified on every sector `L\le6,n\le3,m\le3`.

---

## 2. Exact chaos-2 formulas and maxima

For `m=2` there are two sector types: single block degree 2 and two blocks degree 1 at cyclic distance `g` (`1\le g\le L-1`). Exact evaluation (`checks.py` §2) gives:

- **Single block degree 2:** `C\in\{2n,2n+1\}` each probability `1/2`; `B=n`; `t_B=n/L`. Thus `\kappa=1/(4n+1)^2`, `\beta=(4n+1)/(4n+2)`, `\delta^2=1/[4(2n+1)^2]`, `\ell=1/(16n^2)`, `\varepsilon_D=-1/(4n)`.
- **Two blocks degree 1, gaps `g` and `L-g`:** if `n\ge2`, `g=1`, `L\ge n+2`, then `B=n+1` and `C\in\{2n+1,2n+2,2n+3\}` weights `(1/4,1/2,1/4)`. With `c=2n+2`, `\mathbb E[C]=c`, `\mathbb E[1/C]=(2c^2-1)/(2c(c^2-1))`, giving `\kappa=1/(2c^2-1)=1/(8n^2+16n+7)`, `\beta=1+1/[2(c^2-1)]=1+1/(8n^2+16n+6)`, `\ell=1/[8n(n+1)]`, `\varepsilon_D=0`. For `g\ge2` (`L` large enough), `C` shifts to mean `2n+2g`, giving strictly smaller `\kappa=1/[2(2n+2g)^2-1]` while `g<n`; if both gaps `>n`, `C=4n` deterministic and `\kappa=0`.
- **Period-`n` pair (`L=2n`, gaps `n,n`):** `C=4n-1` with prob `1/2`, `4n` with prob `1/2`, `B=2n`, giving `\beta=1+1/(8n-2)`, `\varepsilon_D=1/(8n)`; its `\kappa=1-1/(\mathbb E[C]\mathbb E[1/C])` is strictly below the adjacent-pair value (checked exactly in `checks.py`). It maximizes `\beta` and `\varepsilon_D` at `m=2`.

Maxima over all `m=2` sectors (`L=n+1,\dots,2n+2`), exact rational (`checks.py` §2):

| `n` | `\kappa_{\max}^{(2)}` | sector | `\beta_{\max}^{(2)}` | `\varepsilon_{D,\max}^{(2)}` | `\delta^2_{\max}{}^{(2)}` | `\ell_{\max}^{(2)}` |
|---:|---:|---|---:|---:|---:|---:|
| 1 | `1/25` | single block degree 2 | `7/6` (`L=2`) | `1/8` | `1/36` | `1/16` |
| 2 | `1/71` | adjacent pair | `15/14` | `1/16` | `1/100` | `1/48` |
| 3 | `1/127` | adjacent pair | `23/22` | `1/24` | `43/7056` | `1/96` |
| 4 | `1/199` | adjacent pair | `31/30` | `1/32` | `67/16335` | `1/160` |

`\kappa_{\max}` is `1/(4n+1)^2` at `n=1` and `1/(8n^2+16n+7)` for `n\ge2` (adjacent pair beats single block for `n\ge2`: compare `8n^2+16n+7<16n^2+8n+1\iff(n-1)(2n+3)>0`). `\delta^2_{\max}` is single-block at `n\le2` and adjacent at `n\ge3` (report's formula).

**Corollary 2.2 (`PROVED`, product Gaussian chaos 2).** The compressed M2 bound `\kappa\le K/n^2` holds with `K=1/8` asymptotically sharp: `n^2\kappa_{\max}\to1/8` (`n'^2\kappa_{\max}\to1/2`). At `C_A=1`, the entropy-one first chaos gives `\kappa=0` (`COUNTEREXAMPLE` to first-chaos sufficiency for M2). ∎

---

## 3. Chaos 2+ defect, binary all-chaos scan, and what higher chaos does

For binary support with gaps `d_j`, exact `C`-distribution gives the formulas in §0 item 3. Exact scans (`scan_kappa.py`, saved `scan_kappa.out`; `checks.py` §3): binary supports `n=1` `L\le7`, `n=2..4` `L\le10`; non-binary sectors `m\le4` `L\le7`. Results:
- `n=1`: binary max `\kappa=1/49` at `L=2` full pair; adding non-binary single-block degree 2 improves to `1/25` (found at `L=2` and all `L\ge2`); no `m\le4` sector exceeds `1/25`.
- `n=2`: max `\kappa=1/71` at adjacent pair (`L=4,5,\dots`), all tested `m\le4` sectors `\le1/71`; `\beta` max `15/14` at period-2 pair; `\varepsilon_D` max `1/16`.
- `n=3`: max `\kappa=1/127` at adjacent pair; `\beta` max `23/22`; `\varepsilon_D` max `1/24`.
- `n=4`: max `\kappa=1/199` at adjacent pair; `\beta` max `31/30`; `\varepsilon_D` max `1/32`.
- Exact binary `\varepsilon_D` / `\beta` all-chaos formulas re-derive report: `\varepsilon_{D,\max}=\lfloor L/n\rfloor/(8L)\le1/(8n)` attained at degree `\lceil L/n\rceil`; `\beta` period-`n` gap limit `1+1/(8n)`; `\delta^2,\ell` max at `m=2`.
- **Conclusion (`PROVED` exact formulas/scans; all-chaos extremality `CONJECTURE`/`NUMERICAL`):** higher chaos creates and sharpens the global SDPI defect `\varepsilon_D` and `\beta-1` (degree `\sim L/n`), while compressed `\kappa` and `\delta^2,\ell` are worst at `m=2`. The sharp all-chaos product-Gaussian compressed constant is `K=1/8` (`1/2` in `n'` units) if the adjacent-pair extremality `CONJECTURE` holds for all `m,L`; the exact `m=2` lower bound alone already proves `\limsup n^2\kappa_{\max}\ge1/8`.

---

## 4. Non-Gaussian RP leakage

1. **Latent-mixture model (non-Gaussian, RP).** Defined in §0 item 4. Proof of RP: conditional on `Z`, all `2N` bits are iid; for any function `F` supported on a collection `A` of blocks and reflection `\theta` swapping `A` with `\theta A`, `\mathbb E[F(x_A)\,\theta F(x_A)]=\sum_z p_z\,(\mathbb E[F\mid Z=z])^2\ge0`. Non-Gaussianity: bits are Rademacher (`\pm1`), not Gaussian (all odd joint cumulants of `c_y=\pm1` vanish but e.g. `c_y d_{y'}` are products of bounded bits; marginal measures discrete, whereas any nondegenerate Gaussian is continuous; more quantitatively fourth moment `\mathbb E[c_y^4]=1=3(\mathbb E[c_y^2])^2` is Gaussian-consistent for each bit, but the vector has discrete `2^{2N}` support and mixture distribution differs from `N(0,I+J/N)`).
   Exact dense computation (`latent_rp.py`, `latent_rp.out`, `latent_matched.out`) for `V=1` cube average, matched `\alpha=1/\sqrt N`: `\kappa=0.15625,0.260425,0.267560` for `N=2,3,4`, all exceeding the constant-mode Gaussian value `(1-r)^2/((1+r)(5+r))`, `r=\rho/(3-2\rho)`, `\rho=1/N` (`0.0857,0.1250,0.1444`). `\kappa` does not decay in `N` in this range. `NUMERICAL` finite-`N` obstruction; asymptotic all-`N` bound `OPEN`.
2. **Local 1D Ising block-product channel (non-Gaussian, transfer/RP).** `M=8,L=4,n=2,n'=4`, exact full fine Hilbert space `2^8=256`, script `ising_kappa.py`: values in §0 table; `\kappa=0` at `\beta_{\rm Is}=0`, `0.000407` at `0.25`, `0.008554` at `0.5`, `0.071481` at `1.0`. These are `NUMERICAL` (dense double precision, reproduced SDPI columns to `10^{-6}` against report's independently computed table). Unlike the all-to-all latent model, this local RP law is `n^{-2}`-compatible in spirit at weak coupling; the persistent obstruction is nonlocality.

---

## 5. Cohen one-phase hierarchy, external inputs, and consumer/transfer bridge

- **Cohen, "One phase or many?"** (A. R. Cohen, 2026-11-27; cite only, not replayed here) gives Lean-checked equivalences inside an external public claim's public hierarchy between "one phase", lattice-limit clustering, unique heat-invariant vector, and character-space singleton (report §0/§6). Those are infinite-volume phase/uniqueness statements; they supply neither a chaos-resolved finite-block SDPI/Gram estimate nor a `\kappa` bound. Our state/observable definitions follow the finite-torus `(\mu',c)` SDPI setup (`SDPI_H2`, `SDPI_GRAM_CLOSE`), not the Cohen infinite-volume state class; no implication between them is claimed.
- **report external survey:** no external result closes `E`, `(H1)`, `(H2)`, or `P`; strongest external strong-coupling/LSI windows (rStation `\beta_W<9/56`, SZZ, etc.) and 3D/2D results do not provide 4D weak-coupling chaos-uniform estimates. Credit: Shoal `shoal/yang-mills-mass-gap` issues #8/#11 (<https://shoal.club/shoal/yang-mills-mass-gap>); an external public claim package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0); Alpöge-Sussman `ethanwsussman/Yang--Mills-LLM-experiment` (cite only, no licence); Cohen "One phase or many?"; report report; earlier working reports/report/116/129/132 internal reports.
- **Transferable lemma/bridge (downstream targets):**
  1. Scalar-coarse identity `\kappa=1-1/[\beta(1-\varepsilon_D)]` (Prop. 2.1) gives downstream Opening 15/20/21 consumers an exact compatibility check between M2 (`\kappa`), M1 (`\beta_0`), and defect `\varepsilon_D` in any sector where the coarse subspace is one-dimensional; it explains why first-chaos `\kappa=0` is not an upper bound and why `\kappa` must be computed at `m\ge2`.
  2. The exact `m=2` sharp constants `K=1/8` (`n`-units; `1/2` `n'`-units) provide a **necessary kill-test** for any claimed all-`f` product-Gaussian/Gaussian-approximation proof of direct M2: it must reproduce `\kappa\ge1/(8n^2+16n+7)` from the adjacent two-block sector; any Gaussian-core bound with smaller constant is false. Conversely the non-Gaussian RP latent counterexample is a kill-test for any proof of generic compressed M2 from RP/positivity/non-Gaussianity alone.
  3. Consumer chain target moved: Opening 20/`R9` Gram closure consumes `\kappa\le K_1/n` (fixed-margin) or `K_1/n^2` (`C_A^0=1`); our exact product-Gaussian result verifies the `\kappa` input on the Gaussian testbed with optimal constant and warns that `\alpha=1` (no margin at `C_A^0=1`) persists in product Gaussian, while actual SU(2) Wilson `(D2)/\kappa` remains `OPEN`.

---

## 6. Files and reproducibility

All in `[redacted]/yang-mills/the working archive`:
- `explore.py` - float sector engine (validated against certified anchors); `scan_kappa.py` → `scan_kappa.out` (binary exact `C`-distribution maxima + non-binary `m\le4` scans).
- `checks.py` → `checks.log` - authoritative exact `Fraction` checks: 74 PASS / 0 FAIL, covering anchors, identities, `m=2` exact formulas/maxima `n\le6`, binary scan limits `n\le4`.
- `ising_kappa.py` → `ising_kappa.out` - 1D Ising full-space `\kappa` (imports read-only report `sdpi_lib`, `sdpi_ising`).
- `latent_rp.py` → `latent_rp.out`, `latent_matched.out` - non-Gaussian RP latent-mixture exact dense model (`N=2,3,4`; imports read-only `sdpi_lib` for generic dense algebra only).
- `REPORT.md` - this report.

**Open/blockers:** all-chaos extremality `\kappa_{\max}=1/(8n^2+16n+7)` for arbitrary `L,n\ge2` is proved at `m=2` and supported by exact scans (`CONJECTURE`); latent-mixture persistence is `NUMERICAL` for `N\le4` (no all-`N` asymptotic proof); the Cohen equivalence was not independently replayed (`QUOTE`/`CLAIMED` from report). No actual 4D SU(2) Wilson estimate is proved or refuted; `E,H1,H2,P` remain `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
