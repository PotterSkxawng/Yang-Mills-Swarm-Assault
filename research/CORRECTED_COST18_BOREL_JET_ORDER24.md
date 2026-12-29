# Corrected Cost-18 `t=2` Borel Log-Germ Through `u^24 log u`

## Integrator card

- **Exact claims / labels:**
  1. `PROVED` (exact finite rational algebra; independent reproduction of the boundary-support comparator): for the old boundary-support one-step `b=2` coarse-activity polynomial through cost 18, `Q_0=-32,035,216`, `Q_1=-1,531,579,704`, `G_0=923,338`, `G_1=-24,063,276`; `Q_r=pi[u^r log u]B Phi_old` are negative for `0<=r<=14`, `Q_15>0`, and alternate in sign through `r=24` with no zeros.
  2. `PROVED` (new exact computation): adding the nine known cost<=16 missing even-spin monomials and the five cost-18 missing even-spin monomials gives the full corrected connected-odd cost<=18 Borel log-germ through `u^24 log u`: `Q_0=-38,000,400`, `Q_1=-1,831,151,992`, `Q_2=-21,234,143,413`, `Q_3=-629,276,828,575/6`, `G_0=1,124,746`, `G_1=-29,498,956`; all 25 `Q_r` are nonzero, `Q_0..Q_14<0`, `Q_15>0`, and `sgn(Q_r)=(-1)^{r+1}` for `15<=r<=24`. Thus no finite-order cancellation of the `t=2` log branch occurs through `u^24 log u`. Stokes ratio `Q_1/(2Q_0)=228,893,999/9,500,100=24.093851538405...`; leading lateral magnitude `2|Q_0|=76,000,800`.
  3. `COUNTEREXAMPLE` / `ERRATUM` / `SUPERSEDED`: the earlier late-Wave-38 boundary-support table through `u^24 log u` is exact only for the boundary-support (`partial S=B_0`) polynomial, not for the connected-odd coarse activity; its coefficients and leading lateral ambiguity `64,070,432 e^{-2 beta}` must not be exported as the corrected jet.
  4. `PROVED` (late-backlog triage): the remaining late-Wave-37 orphan contains only a metadata poller with no mathematical result; the other late-Wave-37 extras and late-Wave-38 reserve reports were already harvested, cited, or superseded in later waves. The boundary-support order-24 report was the one remaining uncited late item and is harvested here.
- **Scope:** exact finite formal spin-network/Borel-algebra facts for the one-step `b=2` coarse plaquette activity on the finite `8^4` torus. Not actual 4D SU(2) Wilson theorems. Actual-Wilson existence, mass gap, `E`, `(H2)`, `O4c`, all-area Borel cancellation, and legal-torus `2 in V_crit(L)` remain `OPEN`.
- **One-line summary:** The remaining uncited late-Wave-38 boundary-support Borel log-germ is harvested and repaired: the full corrected connected-odd cost<=18 `t=2` Borel jet is certified through `u^24 log u`, with all 25 rational coefficients nonzero and no finite-order cancellation.

## Setup

With `z=1/beta` and `u=1-t/2`, write `B f(t)=sum_{r>=0} Q_r(f)/pi * u^r log u + analytic`. For `S_nu(z)=sum_k b_k^(nu) z^k`, `b_k^(nu)=(nu+1/2)_k(1/2-nu)_k/(k! 2^k)`, one has `B S_nu(t)={}_2F_1(nu+1/2,1/2-nu;1;t/2)`. Put `R=S_2/S_1`, `Q=S_3/S_1`, `R_{3/2}=S_4/S_1`. The exact product rule is

`Q_r(fg)=r!^{-1} sum_{n=0}^r (-2)^{r-n} n! (Q_n(f) g_{r-n} + Q_n(g) f_{r-n})`

in the equivalent notation of the standard endpoint-expansion recursion; all arithmetic is exact `Fraction`.

The old boundary-support polynomial is `Phi_old = 2R^4+32R^8+672R^10+616R^12+22784R^14+240112R^16+657296R^18+1440R^4Q^6+384R^13R_{3/2}`. The missing connected-odd monomials add `96R^8Q+288R^10Q^2+3456R^12Q+96R^4Q^5+192R^10Q^3+5376R^12Q^2+67008R^14Q+192R^8Q^4+192R^3Q^5R_{3/2}` (cost<=16) and `2560R^8Q^5+1856R^10Q^4+672R^12Q^3+13824R^14Q^2+105600R^16Q` (cost 18).

## Full corrected connected-odd cost<=18 `Q_r`

| r | Q_r | r | Q_r |
|---:|---|---:|---|
| 0 | -38000400 | 13 | -8592251040353574946291/120916751155200 |
| 1 | -1831151992 | 14 | -9728985132483907655311/1354267612938240 |
| 2 | -21234143413 | 15 | +9970039537496693347219/9673340092416000 |
| 3 | -629276828575/6 | 16 | -7630429120673035470261253/4952750127316992000 |
| 4 | -53376077905147/192 | 17 | +152587042073026033759988111/90673425407803392000 |
| 5 | -859725939503989/1920 | 18 | -3452878396747380191224148003/1886007248482310553600 |
| 6 | -7265311502233307/15360 | 19 | +141278958607998334429053439639/71668275442327801036800 |
| 7 | -74096436515608417/215040 | 20 | -40208140272812130913245326660767/19111540117954080276480000 |
| 8 | -4930091147162842817/27525120 | 21 | +1073107872893959055810364662311849/481610810972442822967296000 |
| 9 | -534616340040364577/7864320 | 22 | -11038288288022512594728352088488091/4709083485063885380124672000 |
| 10 | -42085279688048308001/2202009600 | 23 | +531045061587092189733029116684727903/216617840312938727485734912000 |
| 11 | -64694212006000412193/16148070400 | 24 | -212177406944827514858490980654907302203/83181250680168471354522206208000 |
| 12 | -138821594245476815977/221459251200 | | |

## Checks and scope

- Exact pure-stdlib `Fraction` check script: 21 PASS / 0 FAIL, including old-support comparator reproduction (`Q_0=-32,035,216`, `Q_1=-1,531,579,704`, `G_0=923,338`, `G_1=-24,063,276`; sign change at `r=15` alternating through `r=24`), full corrected `Q_0..Q_3`, `G_0=1,124,746`, `G_1=-29,498,956`, all 25 coefficients nonzero, `Q_0..Q_14<0`, `Q_15>0`, alternating through `r=24`, `Q_0=-38,000,400=-K`, Stokes ratio `228,893,999/9,500,100`, leading magnitude `76,000,800`.
- Credit: internal finite spin-network/formal-series results from earlier waves were used as read-only constants; no external material copied. The report itself is self-contained exact rational algebra; no actual-Wilson claim follows.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
