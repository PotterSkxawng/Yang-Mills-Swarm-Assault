# Wilson-curve rigidity and the Bessel-recurrence defect (report)

**Slot:** report (Scout, Opening 27 / R11) · **Date:** 2026-12-23
**Status:** exact single-plaquette/intermediate-law classification; **no 4D Wilson mass-gap or `(H2)` claim**.
**Repro:** source script `the working archive`, log `the working archive` (**52 PASS / 0 FAIL**, pure Python 3 stdlib).

## Results

**1. Rigidity theorem (`PROVED`).** Let `mu` be a gauge-invariant single-plaquette probability law on SU(2) with class character ratios `r_0=1`, `r_n = int chi_n dmu/(n+1)` (so `|r_n|<=1`). Define
`W_n(r)=(n+1)r_n(r_n-r_{n+2})-(n+2)r_{n+1}(r_{n-1}-r_{n+1})`.
For nonvanishing `r_n`, `W_n=r_n r_{n+1}[(n+1)q_{n+1}-(n+2)q_n]` with `q_n=(r_{n-1}-r_{n+1})/r_n`. Hence `W_n=0` for all `n>=1` iff `r_n=I_{n+1}(beta)/I_1(beta)` for a unique `beta in R` (with `beta=0` Haar), apart from centre-supported boundary measures (`|r_n|=1`). In particular the single-plaquette density is the Wilson weight `propto exp(beta cos theta)` a.e. The same theorem holds for U(1) Wilson with `W_n^{U1}=n r_n(r_n-r_{n+2})-(n+1)r_{n+1}(r_{n-1}-r_{n+1})`.

**2. Sharpness (`PROVED`/`COUNTEREXAMPLE`).** Infinite `W_n=0` alone is not rigid: fixing `lambda=2/beta` and arbitrary `r_1` gives a two-parameter family solving the recurrence (`r_{n-1}-r_{n+1}=lambda(n+1)r_n`) for all `n>=1`; the non-Wilson `K_{n+1}` mixture grows factorially. Explicit rational example: `lambda=8`, `a=383/6144` gives `W_n=0` exactly for all listed orders and `r_6=961/64>1`. Thus the probability bound `|r_n|<=1` is the load-bearing hypothesis.

**3. Finite truncations do not force Wilson (`PROVED`).** `W_1=...=W_N=0` leaves a two-parameter family, and positive truncated character densities exist for every finite `N`. Exact rational witnesses with strictly positive densities (all Bernstein coefficients on `[-1,1]` positive):
- `N=1`: `(r_0..r_3)=(1,215/2592,1/216,-1/2592)`, min Bernstein coefficient `58/81`, `r_3<0`;
- `N=2`: `(r_0..r_4)=(1,383/6144,1/384,-1/6144,1/128)`, `q_4(x)=33/32+(129/512)x-(7/16)x^2-(1/192)x^3+(5/8)x^4`, min Bernstein coefficient `853/3072`, `r_3<0`.
Both are non-Wilson positive truncated laws.

**4. Blocking defect (`PROVED` formal germs; finite-`beta` sign `NUMERICAL` from report).** For the exact 2D character-RG rung-1 law `R_n=r_n^4`,
`W_1^{(2)}(R)=(19/884736)beta^8-(7/884736)beta^10+(373/212336640)beta^12-(155/509607936)beta^14+...`
(equivalently half-convention `19/1769472 beta^8`). For `n>=2`, `W_n^{(2)}(R) ~ (n+1)[1-((n+1)/(n+2))^3](beta/2)^{8n}/((n+1)!)^8` (checked exactly `n=2,3`); for rung `p=4^j`, `W_1 ~ [2/4^{2p}-3/24^p] beta^{2p}>0`. Any law with the 4D one-step mismatches `r_2/r_1^2=16/81+o(1)`, `r_3=o(r_1^2)` has universal leading `W_1^{(2)}=(38/27)r_1^2+...` (`PROVED-CONDITIONAL` on quoted earlier working reports germs), so the exact 4D blocked law leaves the Wilson curve at the same universal leading rate as 2D rung 1.

**5. Other laws.** U(1) Wilson satisfies `W_n^{U1}=0` (`PROVED`); U(1) Villain `r_n=e^{-n^2/(2kappa)}` violates it (`W_1^{U1}=0.127102` at `kappa=1`); cyclic `Z_q` heat-kernel laws `q=3..6` violate both (`NUMERICAL`); the SU(2) Poisson-kernel law `r_n=t^n` has `W_1^{(2)}=-t^2(1-t^2)` exactly. `Z_2` Fourier extension (`r_even=1, r_odd=t`) is a `lambda=0` centre-supported boundary solution with `|r_2|=1`, not a strict SU(2) density.

**6. UV positivity boundary (independent `NUMERICAL` check, 70-digit Decimal).** Strict `N_pos(10)=22` (`q_22` min `+8.902951e-8`; `q_21` min `-1.228765e-7`); `N_pos(20)=44` (`q_42` min `-2.140690e-15` at `x~-0.9947665`; `q_44` min `+4.021460e-16` at `x~-0.9955352`); strict `beta_fail(4,8,12,20)=(3.038131,4.628435,6.325701,9.804773)`; `alpha_*=2.233423063746` solves `sqrt(1+alpha^2)-alpha asinh(alpha)=-1`. The linear law `N_pos~alpha_* beta` is quoted from report/039/151 (`PROOF SKETCH`/asymptotic+`NUMERICAL`), not newly proved here.

## Status and credits
Actual 4D SU(2) Wilson `(H2)_diag`, `(BL)`, `(X_avg)`, SDPI, `E`, continuum limit and mass gap remain **OPEN**. Prior internal facts are quoted from report, report/150/151/152/154, report/294, report, report, report/101 (with corrected strict positivity table `(44,112,224)` at `beta=20,50,100`, corrected coarse activity `21/32 t^10`, `77/512 t^12`, `89/64 t^14`, withdrawn `t^8/288` pair claim, and withdrawn LC4D `M=1` pass). External work is quoted from the report survey: Francescato 3D SU(2) (Hexagon `2612.00919v3`, `2612.03348v2`, CC-BY-4.0, claimed/conditioned on certificates, 3D), Misumi arXiv:2612.00849 (`R^2 x T^2` flux, fixed compact `N`), Shen arXiv:2611.39042 (anisotropic semi-strong), Nissim arXiv:2510.22788 (U(N) large-N), Piazza-Shen arXiv:2610.35286 (2D LSI); none closes the 4D intermediate-law target.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
