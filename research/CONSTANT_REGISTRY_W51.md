# Global headline-constant registry: report reconciliation, conflict adjudication and corrected constants

## Summary

This note updates the global headline-constant registry from the report baseline (45 rows, 40 reports) through the report corpus (snapshot 2026-12-24 05:40 UTC: 488 reports, 469 with constant blocks). A deterministic pure-standard-library audit independently re-checks the carried-forward base constants and 48 new headline constants, with exact rational arithmetic (`fractions.Fraction`) and 100-digit decimal intervals (own Machin pi, atanh log, Taylor exponential and Bessel series). Result: **117 checks passed, 0 failed**, including 4 negative/corruption controls.

The audit resolves one new leader conflict and one new display-rounding erratum, confirms several inherited errata, and certifies corrected values. All mathematical targets for actual 4D SU(2) Wilson lattice gauge theory remain open; every row below is finite algebra, exact computation, a reduced/model-class/testbed statement, or conditional.

## 1. New conflict: adaptive-width K=420 certificate supersedes the single-width leader

A block-adaptive Gaussian-width K=420 Ritz certificate (18 parity/SO(2)-weight blocks, 155 exact rational clusters, 420 states, widths 154 at `1e-7` and one at `6e-7`, exact inertia at 310 endpoints) strictly dominates the single-width `a=21/20` K=420 constants that a later consumer report still calls the flat-chart leader.

| Quantity | Single-width `a=21/20` | Adaptive-width (leader) |
|---|---:|---:|
| `B(1)/delta` certified interval | `[697.351845804749..., 697.351915539937...]` | `[697.639572590785634..., 697.639642603050821...]` |
| `Omega_allow(1)` | `(6.547290, 6.547291)` | `(6.5477025977, 6.5477026981) ⊂ (6.547702, 6.547703)` |
| Failure threshold `beta_+` | `16777216000000000000/190258889741517720843 = 0.088180983411` | `10^18/11341200595182647021 = 0.088174086298` |
| Ritz non-failure sheet `beta_-` | `0.088180973062` | `0.088173968562` |

Exact checks: `1/X_+^3 = beta_+` for both certificates; adaptive lower ratio `697.6395725907856341969...` exceeds the single-width upper `697.351915540`; adaptive `ln(B/delta)` lies in `(6.547702, 6.547703)`; threshold ordering `0.088173968562 < 0.088174086298 < 0.088180973062 < 0.088180983411 < 0.088181268583 < 0.0881838 < 0.0882`. The single-width values remain valid for the labelled `a=21/20` subspace, but are not the leader; the consumer threshold `0.088181268583` is weaker than both.

## 2. New erratum: 15-decimal upper endpoint rounded downward

In the adaptive-width certificate, the exact certified upper ratio is

`B_ub/delta_lb = 36245438956476918.../... = 697.639642603050821078529676662...`

The printed 15-decimal upper endpoint `697.639642603050788` lies **below** this exact value by `3.30785e-14`, so it cannot serve as a 15-decimal upper bound. The stored exact rational endpoints `ratio_lb_frac`, `ratio_ub_frac` are valid; the lower display `697.639572590785633` is a conservative outward truncation (exact rounds to `...634`). Use the exact rationals, or the outward 15-decimal interval `[697.639572590785634, 697.639642603050822]` (rounded upper `697.639642603050821`). The 12-decimal interval `(697.639572590785, 697.639642603051)` and `Omega ∈ (6.547702, 6.547703)` are valid unchanged.

## 3. Confirmed and certified corrections

- **Seed 9-decimal lower display.** The exact certified ratio from the Lean-kernel-checked rational core is `697.3518458047493179845...`. Printed `697.351845805` rounds up by `2.50682e-10` and is not a strict lower bound; corrected strict lower is `697.351845804`. Upper `697.351915540` is valid; the 6-decimal bracket `697.351845 < B/delta < 697.351916` is valid.
- **`Phi_*` vs `Phi_vol`.** Consumer lines print `Phi(1/8192)=2.30149097e-4`; that value is `Phi_vol(1/8192)=2.3014909716850123e-4`. The consumer map is `Phi_*(1/8192)=2.7942523523224948e-5`. Both are below `2/137`, so the inequality survives, but the margin interpretation changes (`Phi_vol > 8 Phi_*`).
- **Dense-cover coefficient.** The false correction `7/512 -> 3/512` at `n=2` is reversed: `T2(n)=(5n+4)/(64n^3)`, `b_c=1+2/n`, so `T2/b_c=(5n+4)/(64n^2(n+2))` equals `7/512` at `n=2`; `3/512 = T2(4)`, and `T2(4)/b_c(4)=1/256`. `T2(3)=19/1728`, ratio `19/2880`.
- **Ordered-phase flat cap.** The accepted flat/ordered-limit cap is quartic: `lambda_flat=(1-1/n')^4`, `A_ord(n0)=(2n0/(2n0-1))^4`. Values for `n0=1..5`: `16, 256/81, 1296/625, 4096/2401, 10000/6561`. Cubic `A_ord=(2n0/(2n0-1))^3` is stale: it wrongly admits `n0=4` (`5*512/343=7.463<=8`), while quartic excludes it (`5*4096/2401=8.529>8`); `n0=5` is the first feasible boundary start (`6*10000/6561=9.144<=10`). Values at `n'=2..32`: `1/16, 81/256, 625/1296, 2401/4096, 50625/65536, 923521/1048576`.
- **Strong-coupling margin chain.** At `beta_W=11123/20000`, the stale pre-`R_n11` row is `total=0.014991710657798652`, margin `8.289342e-6`. The published row `0.014998990690`, margin `1.009310e-6`, omits `R_caps16+R_caps18=1.551395646e-9`. Including `R_n11=7.281583584e-6` and caps 12/16/18 gives `total=0.014998992241382946`, margin `1.007758617e-6`; including all known `F<=18` shells gives `total=0.014998992371723`, margin **`1.007628277e-6 > 1e-6 > 0`**. A rounded-input value `1.007758416e-6` is `2.01e-13` below the exact complete margin.
- **`kappa_V` / torus kernel rate.** Sharp torus ceiling is every `eta < min(kappa_0, delta_0/4)` (supremum, not attained); kernel rate ceiling is `delta_0` with a polynomial prefactor, polynomial-free at `delta_0/2`. Old working `min(kappa0/2, 3delta0/16)` is dominated; `min(kappa0/2, delta0/16)` is withdrawn as ceiling; consumer-safe `1/16` remains a valid weaker working constant.
- **Small-coupling floors.** Old `3/(4n'^4)` equality is refuted; exact single-link trial `3/(16n')`, optimized `3/(8n')`, with `3/(4n'^4) < 3/(16n') < 3/(8n')` for `n'>=2`.
- **Bessel tail majorant.** At `beta=100,m=10`, inherited `rho=100/126=0.79365079` is below the true `I12(100)/I11(100)=0.8910799364`. Valid Amos bound `beta/(n+sqrt(n^2+beta^2))=0.89603181 <= beta/(beta+n)=100/111=0.90090090`; the `N=2237/2238` crossover survives.
- **Inherited `delta` remainder.** The old bound `(x^5/120)/(1-x/7)` for `delta=e^{1/8192}-1` after `x^4/24` is low by `6.565e-28` (relative `5.38e-24`); correct denominator `1-x/6`; signs and `122077763/10^12 < delta < 122077764/10^12` unchanged.
- **Product-Haar and zero-coupling constants.** Corrected `N_hit=n'^3(n'+2)`, `lambda=1+2/n'` (old `(n'+1)^2 n'^2`, `(1+1/n')^2` stale); zero-coupling margin `1+2/n` gives `2, 5/3, 3/2, 4/3, 5/4, 9/8` at `n=2,3,4,6,8,16`; anchor counts `n^3(n+2)=32,135,384,875` vs old `(n+1)^2n^2=36,144,400,900` at `n=2,3,4,5`.
- **Weight-6 multiplicities and subtraction threshold.** Ambient `1373=36+632+705`, bosonic-only `1048=36+632+380`, actual `V6` dictionary (dim `500=20+270+210`, `V6big=780`, `V6bos=590`, `J4=45`, `DF=20`) `889=36+473+380`; kernel `484=159+325`, `V6-V6big` kernel `280=90+190`. Fixed-subtraction `sigma=max(1,kappa)` gives exact threshold `kappa<2` (stale `sigma=1+kappa`, `kappa<1` is only sufficient).
- **Fixed-torus `C_A=C_B`.** The independent referee sharpens the all-coupling fixed-torus constant from `2exp(4 beta P)=2exp(24 beta M^4)` to `R<=exp(2 beta P)=exp(12 beta M^4)` (or `2R`), with `P=6M^4`; non-uniform in volume/coupling.
- **Symbol reuse.** `x_*=0.0027115718183142349` (E-map root) and `x_*=1.2204796621382701e-4` (wrapping threshold) are distinct objects; label them explicitly.

## 4. Certified base constants carried forward

Verified in the same audit: `c=1/8192=2^-13`; `delta=e^c-1=1.220777633837710765...e-4`; `a_*=9.010852311502157306...` (stale `...839` offset `6.817e-13` rejected); `P=delta/(1+delta)=1.2206286222255873e-4`; `C_*=1708/25`, `D_*=2/137`, `q_max=3416/3425`, `log(3425/3416)=0.002631195787865...`; `Phi_*(c)=2.7942523523224948e-5`, `Phi_vol(c)=2.3014909716850123e-4`; `L=(1/2)ln(63/32)=0.338699411795903...`; `delta_10^max=9.892662648e-4=8.104c`, `delta_11^max=6.686121e-5<c`; Bessel `Q(1) ∈ [2.13602683409403, 2.13602683409405]`, `X_1 >= 0.00281196425972 = 23.0356c`; threshold ladder `r_min=0.999755874275555 < r_c=0.999837249517037 < r_all=0.999860499586031 < r_13=0.999877937137777 < r_23=0.999902349710222 < r_1c=0.999918624758518 < 1`; `c_0=1-e^{-1/2055}=4.864996255274679e-4`, `eta_*=e^{1/2055}-1=4.867364226148006e-4`; dilation `16+2^p=17,18,20,24,32`, `1/(16-2^p)=1/15,1/14,1/12,1/8`; finite-group counts Q8 `2*8^16+3*4^16=562962838323200` (coarse 176), 2+1D `8960/28`; S3 `6^4+2^4+3^4=1393` (coarse 11), 4D `2821153019713` (coarse 49); `64/pi^6=0.066570334...`, `-4/pi=-1.273239544...`, `sqrt3*pi=5.441398092703...`, `3pi^4=292.227273...`, `b0=pi^2/2=4.934802200544679...`, `e^{-b0}=0.007191883<0.0073`.

## 5. Reproducibility and scope

The audit is pure Python 3 standard library, deterministic, with no network; it reads only the adaptive-width cluster/certificate JSON and the Lean-core certificate JSON read-only. It includes corruption controls confirming that the printed `...788` upper display cannot be an upper endpoint, that `697.351845805` cannot be a strict lower bound, that `Phi_*` and `Phi_vol` differ by more than 8x, and that the cubic cap admits `n0=4` while the quartic cap excludes it.

**Scope firewall.** Every actual 4D SU(2) Wilson target - `(B°)`, `(B_tun)`, Smith's `E`, `(H2)_diag`, `(H1)`, SDPI/M2, `BP_loc`, mass gap and Clay - remains open. No finite-model, reduced-chart, testbed or conditional result is presented as an actual 4D SU(2) Wilson theorem.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
