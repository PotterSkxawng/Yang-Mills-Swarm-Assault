# Exact fiber identity linking compressed coherence κ to (β, ε_D), with all-chaos product-Gaussian certificates and block-averaging route consumer consequences

**Role:** Campaign C14, Bridge/Consumer 1. **Date:** 2026-12-23.
**Scope warning:** All exact results below are for the 1D product-Gaussian block-averaging testbed (all `L>n`, all Wiener chaos) and exact SU(2) character single-plaquette facts quoted from a prior report. They are not 4D SU(2) Wilson estimates; actual-Wilson `(H2)`, M2/`κ`, and the Clay problem remain `OPEN`.

## 0. Verdict at a glance

1. **Exact all-chaos, all-`(L,n)` fiber identity (`PROVED`).** In the product-Gaussian SDPI testbed of prior reports, for every Hermite fiber `β=(β_0,…,β_{L−1})` (every Wiener chaos degree `m`, every legal torus `M=2L`, `n'=2n`, `L>n`), with `λ_0=λ_0(α)` the diagonal fine-Riesz eigenvalue and `p` the split law on the fiber, one has `λ_0 ≥ 1`, `m_1 := E_p[λ_0]`, `E_1 := E_p[1/λ_0]`, and
   \[
   \boxed{\ \kappa_\beta = 1-\frac{1}{m_1 E_1}
   =1-\frac{1}{\beta_{\mathrm{sdpi},\beta}\,(1-\varepsilon_{D,\beta})}
   =\frac{\beta_{\mathrm{sdpi},\beta}(1-\varepsilon_{D,\beta})-1}{\beta_{\mathrm{sdpi},\beta}(1-\varepsilon_{D,\beta})}\ }
   \tag{1}
   \]
   Equivalently, `κ_β ≤ Γ/(1+Γ) ⇔ β_sdpi,β (1−ε_D,β) ≤ 1+Γ`. This is an exact algebraic consequence of the fiber formulas (a prior report §2) and holds for every chaos degree; first chaos (`m=1`) has `κ=0`, while `m≥2` can have `κ>0`.

2. **Sharp adjacent-pair family and all-chaos candidate extremizer (`PROVED` formula; `OPEN` global extremality).** The `m=2` adjacent-coarse-block fiber `β=(1,1,0,…,0)` on a torus with `L≥n+2` has exact values
   \[
   \beta_{\mathrm{sdpi}}=1+\frac{2}{n'},\qquad \varepsilon_D=0,\qquad
   \kappa_{\mathrm{adj}}(n')=\frac{1}{2(n'+2)^2-1},\qquad
   K_{\mathrm{adj}}:=m_1E_1=\frac{2(n'+2)^2-1}{2(n'+2)^2-2},
   \tag{2}
   \]
   so `n'^2 κ_adj → 1/2` (`n'=4,6,8,10: 1/71,1/127,1/199,1/287`). Exact scans (all fibers `L=4,n=2,m≤4`; exact binary supports on `L≤10`, degree `≤8`; plus float scans `L=4,m≤7`, `L≤8`) never exceed (2); a general all-chaos proof of `sup_β κ_β=κ_adj` remains `CONJECTURE/OPEN`. What is proved is the exact formula (2), the exact identity (1), and the exact finite scan certificates.

3. **Cancellation witness - separate M1 and defect bounds do not control `κ` (`COUNTEREXAMPLE` to separate-bound consumer reasoning; exact rational).** At `n=2,L=8` (`n'=4`) the period-4 binary fiber `β=(0,1,0,1,0,1,0,1)` has
   \[
   \beta_{\mathrm{sdpi}}=\frac{299}{280},\qquad \varepsilon_D=\frac{1}{16},\qquad
   \beta_{\mathrm{sdpi}}(1-\varepsilon_D)=\frac{897}{896},\qquad \kappa=\frac{1}{897}.
   \tag{3}
   \]
   Thus both `β−1=19/280≈0.0679` and `ε_D=1/16=0.0625` are larger than for the adjacent pair (`β−1=1/70≈0.0143`, `ε_D=0`), yet the product is `897/896 < 71/70`, so `κ=1/897 < 1/71`. A consumer that bounds `β≤1+B/n'` and `ε_D≤E/n'` separately loses the `O(1/n'^2)` scale in `κ`; closing compressed M2/`κ≤K/n'^2` requires **joint cancellation** of the leading `β` excess and `ε_D` (or direct control of `m_1E_1−1`).

## 1. Proof of (1)

On a fiber the coarse subspace is one-dimensional (`span(e)`), `T=diag(λ_0)` in the `p`-orthonormal split basis, `T_A=I−|e><e|`, `T_B=λ_BIeo` with `λ_B` the coarse coverage. Hence (a prior report §2) `β_sdpi=λ_B E[1/λ_0]`, `ε_D=1−E[λ_0]/λ_B`, so `β_sdpi(1−ε_D)=E[λ_0]E[1/λ_0]=m_1E_1`. For the compressed coefficient `κ=<PT e,D^{-1}PT e>/<e,Te>` with `w(a)=λ_0(a)−m_1`, solving `λ_0 x−w=c` with `E[x]=0` gives `c=E[w/λ_0]/E[1/λ_0]` and
\[
m_1(1-\kappa)=E_p[\lambda_0] - E_p[w^2/\lambda_0] + \frac{E_p[w/\lambda_0]^2}{E_p[1/\lambda_0]}
=\frac{1}{E_p[1/\lambda_0]}. \qquad\square
\]
Indeed `E[w/λ_0]=1−m_1E_1` and `E[w²/λ_0]=m_1(m_1E_1−1)`, giving `m_1(1−κ)=1/E_1`. Equality `m_1E_1≥1` is Cauchy-Schwarz (`0≤κ≤1`). No chaos-degree or aspect assumption enters beyond the product-Gaussian fiber structure.

## 2. Certified exact computations

Files: `src/verify_identity.py` (self-contained exact `Fraction` script), `logs/verify_identity.log`; exploratory scanners `src/scan_fibers.py`, `src/scan_clusters.py`, `logs/binary_scan.log`, `logs/fibers_L4.log`. Run:
```sh
python3 verify_identity.py
```
Recorded output:
- Identity checked with exact rational `κ` (independently solved via the `p`-orthogonal vertical basis) on **69 fibers** `L=4,n=2,M=8,n'=4,m=1..4`: all PASS; cumulative `κ_max=1/71` at `β=(0,0,1,1)` (adjacent pair).
- Exact adjacent-pair values for `n'=4,6,8,10`: `κ=1/71,1/127,1/199,1/287`, matching `1/[2(n'+2)^2−1]`; `n'^2κ=0.225352,0.283465,0.321608,0.348432 → 1/2`.
- Exact cancellation witness (3): `β_sdpi=299/280`, `ε_D=1/16`, `K=897/896`, `κ=1/897`.
- Exact binary-support scan `n=1..4`, `L≤10` (`r≤deg 8`): best `K` equals the adjacent-pair value in every case (no exceedance), e.g. `n=2: 71/70`, `n=4: 199/198`.
- Float scans `L=4,n=2,m≤7` peak at `m=2` adjacent pair `K=71/70`; `L=6,m≤6` checked with no exceedance (log `logs/fibers_L6.log`); earlier a prior report exact scans (`L=8,m≤4`, `L=10,m≤3`, `L=12,m≤2`) are consistent with the same candidate extremizer.

## 3. block-averaging route / mass-gap route consumer chain and transfer constants

1. **Compressed M2 / a prior report and two-`α` bridge (C11-C12).** prior reports give the exact criterion `κ=1−λ_min(A^{-1/2}SA^{-1/2})=‖A^{-1/2}CD^{-1}C^*A^{-1/2}‖` and `c_0^{-1}Λ≤κ≤αΛ`. In the all-chaos product-Gaussian block class, (1) collapses this criterion to the single joint product `β_sdpi(1−ε_D)`. Consumer consequence: a proof of compressed M2 `κ≤K/n'^2` cannot be assembled from separate M1 (`β≤1+K_1/n'`) and defect (`ε_D≤K_2/n'`) estimates; it needs the difference `β(1−ε_D)−1=O(1/n'^2)` (or a direct Gram/leakage bound). Conversely, any joint bound `β_sdpi(1−ε_D)≤1+Γ` transfers immediately to `κ≤Γ/(1+Γ)` and, with uniform `α_D` or the two-`α` sandwich, to the SDPI margin.
2. **H2/Cor. 102 tower (C10, C12).** Along dyadic towers the product-Gaussian adjacent-pair mode gives `κ_j=1/[2(n'_j+2)^2−1]`, summable (`∑_j κ_j<∞`, since `n'_j=2^j n'_0`), matching the observed product-Gaussian `O(1/n'^2)` non-Wilson baseline; the exact coefficient is `K≥1/2` in any `κ≤K/n'^2` claim. The period-family cancellation (3) explains how the larger M1 beta excess `β−1~1/(4n')` coexists with `κ~1/n'^2`: the defect `ε_D~1/(8n)` cancels it. This sharpens the C14 baseline and rules out replacing a joint `(β,ε_D)` estimate by independent margins.
3. **Higher-chaos truncation / C14-a prior report.** Since `κ_1=0` and the maximum first appears at `m=2` (adjacent pair), first-chaos truncation is not an upper bound for compressed `κ` either. The exact identity (1) holds for every `m`, so an all-chaos proof may work entirely with the scalar `λ_0` distribution (mean and inverse-mean) rather than the vertical operator inverse; the remaining gap is precisely the all-`m` bound `m_1E_1≤[2(n'+2)^2−1]/[2(n'+2)^2−2]`.
4. **SU(2) character-chaos / Wilson rigidity (a prior report, C05-C06).** A prior report proves for the SU(2) single-plaquette character model that for every `β>0` and `k≥2`, the full moment exceeds its first-character (`D≤1`) truncation (Catalan-triangle positivity), and first-chaos truncation is not an upper bound; actual Wilson lattice character cumulants remain `OPEN`. Combined with (1), any block-averaging route consumer that replaces all-chaos character/SDPI data by a fixed finite character or chaos depth is invalid in both the Gaussian and SU(2) character testbeds. Wilson rigidity (`W_n=0` + `L^1` decay ⇒ Wilson; centre mixtures show unrestricted failure) supplies no substitute for this quantitative joint bound; C14 consumer must route through a prior report all-chaos tail/majorant and C10/C12 summability.

## 4. Status table

| Item | Label |
|---|---|
| Exact fiber identity `κ=1−1/[β_sdpi(1−ε_D)]` (product Gaussian, all chaos/`L>n`) | `PROVED` |
| Adjacent-pair exact formula (2) and `n'^2κ_adj→1/2` | `PROVED` |
| Exact identity/certificates on 69 fibers and binary scan `n≤4,L≤10` | `PROVED` (computer-certified rational) |
| Cancellation witness (3) showing separate M1/defect bounds lose `1/n'^2` | `COUNTEREXAMPLE` (exact rational, to consumer reasoning) |
| Global all-chaos supremum `sup_β κ_β=κ_adj` | `CONJECTURE`/`OPEN` (finite exact/float scans support) |
| Actual 4D SU(2) Wilson `(H2)`, M2 `κ`, SDPI, Clay mass gap | `OPEN` |

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
