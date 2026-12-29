# Exact Soundness Verdict on the Tower-Series Helper `F2` and the 2D SU(2) Wilson Tower Certificates

**Date:** 2026-12-24. **Scope:** exact finite rational/interval computation audit; no actual 4D SU(2) Wilson theorem, continuum result, or mass-gap claim. All actual 4D SU(2) Wilson targets remain **OPEN**.

## Integrator card

- **Exact claims / labels:**
  - `COUNTEREXAMPLE` (exact rational witness): the tower-series helper `F2(x) = sum_{m>=1} exp(-x m(m+2)/3)` in the 2026 exact-rational interval-engine audit is not a sound upper enclosure. Its tail check implements `e1*q/(1-q)` instead of the `e1/(1-q)` bound stated in the accompanying Lemma A.5 (missing the first omitted term `e1`), and its `nmax=450` loop exits with a bare partial sum when the tail check never fires. Exact witnesses: `x=31/5` gives `F2(x).hi` below a certified lower bound by `1.391070e-89`; `x=154/25` by `5.207361e-89`; `x=25/4` by `2.671549e-90`; `x=1/1000` (nmax cap) by `2.655287e-30`. Only the upper endpoint fails; the lower endpoint remains a valid lower bound.
  - `PROVED` (repair): replacing the tail by `ceil_div(e1.hi*S, S-q.hi)` (scaled `e1/(1-q)`) and adding a valid tail at `m=nmax` (or a domain guard when it cannot be bounded at scale `S`) makes `F2` sound. The repaired helper contains an independent 220-digit Decimal oracle on `100/100` sweep points `x=k/10, k=1..100` and on both exact witnesses.
  - `PROVED` (impact): the original 138-check audit still reproduces `138 PASS / 0 FAIL`. `F2` is sound at the actual 2D SU(2) Wilson tower evaluation points `xB_lo, xB_hi, x0_lo, x0_hi, a_*`; independent certified margins survive: `F2(xB_lo)>delta` by `>7.838e-39`, `F2(xB_hi)<delta` by `>1.566e-39`; `F2(x0_lo)>1` by `>4.775e-35`, `F2(x0_hi)<1` by `>2.593e-34`; `1+F2(a_*)>exp(1/8192)` by additive `>3.66745e-11`, equivalently `X(a_*)-c > 0` with log margin `~3.667002e-11`. Thus the tower conclusions (`x_B=9.010852611921107...`, `x_0=0.486569500586318...`, bare-edge failure `X(a_*)-c>0`) survive; the original proof text does not certify them until `F2` is patched.
  - `PROVED` (bounded differential stress audit): no defect found in the other interval primitives (`exp`, `ln`, `sqrt`, `pi`, modified Bessel `I`, and `theta3`/`theta_free` on the tested safe domain `x>=1/4`) against a 220-digit Decimal oracle. The separately reported small-`x` `theta3` defect is not re-claimed here.
- **Constants:** endpoint scale `P=360`, `S=2^360`; witness gaps `1.391070e-89`, `5.207361e-89`, `2.671549e-90`, `2.655287e-30`; tower margins `7.838e-39`, `1.566e-39`, `4.775e-35`, `2.593e-34`, `3.66745e-11`; at `x=31/5`, omitted first-term lower bound `32669872655022441743` scaled units vs added tail `5` scaled units.
- **One-line summary:** An exact rational counterexample shows the tower-series helper `F2` uses a tail bound missing its first omitted term and silently drops its tail at its iteration cap; the 2D SU(2) Wilson tower root certificates survive by independent certified margins, and a repaired sound `F2` is supplied and verified.
- **Opening exploited:** the certification report's claim that every PASS in its 138-check audit is backed by exact rational interval endpoints; the unclaimed helper `F2` directly supplies the 2D SU(2) Wilson tuned-tower roots.
- **Ledger effect:** certified-computation soundness and stale/unsound-artifact exposure advance with an exact counterexample plus repaired theorem and independent survival margins; certified constants and clean-room replay receive the patch target. Actual-Wilson targets remain `OPEN`.

## 1. Defect (line-locked)

In the 2026 interval-engine audit, `F2` sums `exp(-x m(m+2)/3)`. At each multiple of 8 it sets `a1=(m+1)(m+3)/3=a_{m+1}`, `c=(2m+5)/3`, `e1=exp(-x a1)` (the first omitted term), `q=exp(-x c)`, and adds `tail = ceil(e1*q/(1-q))`. The correct bound in the report's Lemma A.5 is `e1/(1-q)`; the code is short by `e1`. If `tail <= 32` never triggers before `m=450`, the loop exits and returns the partial sum with no tail.

## 2. Exact counterexamples

Endpoints are integers scaled by `S=2^360`. A certified lower bound is `sum_{m=1..M} exp_iv(-x a_m).lo + exp_iv(-x a_{M+1}).lo`; all terms are positive.

| witness `x` | mechanism | break/m_final | `F2.hi` scaled integer | certified lower scaled integer | gap `lower - F2.hi` |
|---|---|---:|---:|---:|---:|
| `31/5` | wrong tail formula | `8 / 8` | `4766359315077723145090098904810524465357719795630697708043159925221738351033101758068526766710332977814615` | `4766359315077723145090098904810524465357719795630697708043159925221738351033101758068559436582988000256337` | `32669872655022441722` (`1.391070e-89`) |
| `154/25` | wrong tail formula | `8 / 8` | `4960889253830252634132156406314115911854619922598745639887563684059685739751527884056002719680491003440528` | `4960889253830252634132156406314115911854619922598745639887563684059685739751527884056125016780180204542222` | `122297099689201101694` (`5.207361e-89`) |
| `25/4` | wrong tail formula | `8 / 8` | `4533889435969922220291437540040726596002078998254220676638255712149623504119434073585787661958023383970189` | `4533889435969922220291437540040726596002078998254220676638255712149623504119434073585793936204081432703709` | `6274246058048733520` (`2.671549e-90`) |
| `1/1000` | `nmax=450` cap, no tail | `None / 450` | `110514579283338548300722639517722309307409904169894686898616336075111488277317741086316377785048710927489701656` | `110514579283338548300722639517728545362267297178788395833639096497764269041072911827120322298054384216222743555` | `6236054857393008893708935022760422652780763755170740803944513005673288733041899` (`2.655287e-30`) |

At `x=31/5`, the omitted first term lower bound `exp_iv(-(31/5)*33).lo = 32669872655022441743` scaled units exceeds the added tail `5` scaled units by `6.534e+18`; a 220-digit Decimal oracle independently confirms `true - F2.hi = 1.391070e-89`.

## 3. Repair and survival of the tower certificates

The repaired helper uses `tail = ceil_div(e1.hi*S, S-q.hi)` for `e1/(1-q)`, adds that tail at `m=nmax` if convergence has not triggered, and raises a domain guard if `q.hi>=S`. It contains the Decimal oracle on the four witness points (`31/5`, `1/1000`, `1/2`, `9`) and on all 100 sweep points `k/10`.

Re-running the original 138-check audit still gives `138 PASS / 0 FAIL` (16.7 s); the tower root brackets reproduce exactly (`x_B` width `7.704e-35`, `x_0` width `1.541e-34`). Independent certified bounds at those exact endpoints establish the signs with the margins listed in the integrator card; an independent lower bound `1+F2(a_*)-exp(1/8192) > 3.66745e-11` confirms `X(a_*)-c>0`. Thus the tower constants survive, and the required action is to patch `F2` before re-exporting the interval-engine certificate claim; no numeric tower constant changes.

## 4. Other interval primitives (bounded differential audit)

Against a 220-digit Decimal oracle: `exp` (16 points), `ln` (12), `sqrt` (9), `pi` (200-digit value, width `4.258e-109`), modified Bessel `I` (32 `(n,x)` points), and `theta3`/`theta_free` on `x>=1/4` (7/4 points) all contain the oracle. This is a bounded stress test, not a proof of absence of all bugs. All results are finite exact-computation/comparator facts; no actual 4D SU(2) Wilson or Clay claim is made.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
