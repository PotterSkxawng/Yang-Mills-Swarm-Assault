# Machine-Checkable Finite Core for the Hostile Phoenix Moonshot

**Role:** formalization and reproducibility lane of the independent adversarial moonshot.
**Scope label (once):** all results below are exact finite/rational/model-class statements and a certified pure-stdlib computation plus Lean 4 kernel-checked finite algebra. **Actual 4D SU(2) Wilson lattice gauge theory and the Clay problem remain OPEN; no result below is an actual 4D Wilson existence or mass-gap proof or counterexample.**

## Summary

This package turns the strongest rational/finite algebraic content of the hostile moonshot seeds into two independent machine-checkable artifacts:

1. A deterministic, pure-Python-standard-library certificate (`certify.py` -> `certify.log`) with **227 PASS / 0 FAIL**, verifying exact rational identities, finite counterexamples, certified rational enclosures, and corruption tests.
2. A self-contained Lean 4 module (`Core.lean`, `import Init` only, no Mathlib) with **50 theorems, 0 warnings, 0 `sorry`, 0 custom axioms, and 0 banned commands**; every theorem's `#print axioms` reports exactly `[propext, Classical.choice, Quot.sound]` (`AxiomAudit.lean`, `axiom_audit.log`).

No numerical mismatch with the seed reports was found. One previously flagged seed erratum is independently re-confirmed and corrected below.

## 1. Headline claims and labels

| # | Claim | Label | Scope |
|---:|---|---|---|
| 1 | Explicit strictly positive rational symmetric 4x4 matrices `TA, TB` have `Tr=14`, `Tr^2=70`, and `Tr^3=368` vs `416`; rational orthogonal `HA, HB` satisfy `HA^T HA=I`, `HB^T HB=I`, `TA=HA diag(0,3,5,6) HA^T`, `TB=HB diag(1,2,4,7) HB^T`. Spectra are exactly `{0,3,5,6}` and `{1,2,4,7}`; gaps are `log(6/5)` and `log(7/4)`, with exact factor `>3` because `7/4 > (6/5)^3`. | `PROVED` (Lean-kernel-checked finite rational algebra) | finite 1D/reflection-positive transfer-matrix class; K=2 witness that traces through order 2 do not determine the gap. Not actual 4D Wilson. |
| 2 | Thue-Morse Prouhet-Tarry-Escott identities: for `m>=1`, the even- and odd-popcount subsets of `{0,...,2^m-1}` have equal power sums for `r=0,...,m-1`; at `r=m` the difference is `(-1)^m m! 2^{m(m-1)/2}`. | `PROVED` (generating-polynomial proof; Lean checks explicit instances `m=1..6`; Python checks `m=1..10` and the generating polynomial for `m=1..8`) | finite combinatorics; Lean quantifier range is explicitly finite. |
| 3 | Single-plaquette SU(2) loop-moment counterexample: the positive atomic class measure `nu=(1/10)(delta_{sqrt3}+delta_{-sqrt3})+(2/5)(delta_{1/sqrt2}+delta_{-1/sqrt2})` matches Haar loop moments for windings `1..5` with values `(0,-1,0,0,0)` and differs at winding `6` by exactly `+1/2`. | `PROVED` + Lean (`COUNTEREXAMPLE` for finite loop-moment determinacy) | single plaquette at zero coupling only. |
| 4 | Exact 2D SU(2) two-plaquette real-space RG series: `sum_j c_j(x)^2=c_0(2x)` to degree 20; `b_{1/2}/b_0=x^2/2-x^4/6+x^6/18-13x^8/720+...`; `y(x)=x^2/2-x^4/6+11x^6/144-7x^8/180+241x^10/11520-2809x^12/241920+...`; mismatch at `j=1` starts `-x^4/24` (`+x^6/24-161x^8/5760+23x^10/1440`) and at `j=3/2` starts `-x^6/72` (`+x^8/60-71x^10/5400`). | `PROVED` (exact rational formal-power-series certificate) | 2D SU(2) model class; Wilson-form closure fails in 2D. The 4D multi-plaquette analog is OPEN. |
| 5 | Single-plaquette Bessel heat-bath gap `1-I_2(2x)/I_1(2x)`: certified rational brackets `x=1: [0.566872573278,0.566872573278]` (width `1.348e-70`) and `x=1/2: [0.759806276130,0.759806276130]` (width `2.265e-89`); `I_2>I_3` certified at both points, which with the parity recurrence bounds all higher modes. | `PROVED` + certified intervals | single-plaquette global central heat-bath walk only; no volume-uniform gap. |
| 6 | Certified C20 positive-transfer constants: `delta=e^{1/8192}-1=1.2207776338377108e-4`; `eps_c=log(1+delta^2)=1.4902980201734589e-8`; `g(1/8192)-1/4097=4.4687116210274201e-8>0`; `x_M=g^{-1}(1/4097)` in a certified bracket of width `3.638e-21` around `1.22047966213827e-4`; `x-x_M=2.2346286172988e-8`; `B°` does not imply `M°` at the same box, margin `~5.9441e-8` at `N=100`; `eps_c<3x^2`. | `PROVED` + certified rational enclosures | abstract positive-transfer/partition algebra; actual-Wilson `(CB0)/(CB1)` inputs remain OPEN. |
| 7 | Actual 4D SU(2) Wilson existence, uniqueness, mass gap, UV/OS, all bridge roots, Clay problem. | `OPEN` | no claim here proves or refutes them. |

## 2. General Thue-Morse proof and finite coverage

Let `A_m={a in {0,...,2^m-1}: popcount(a) even}`, `B_m={a in {0,...,2^m-1}: popcount(a) odd}`, and `P_m(t)=sum_{a in A_m}t^a - sum_{b in B_m}t^b`. Unique binary subsets of `{1,2,...,2^{m-1}}` give

`P_m(t) = prod_{j=0}^{m-1} (1 - t^{2^j})`.

Near `t=1`, each factor is `-2^j(t-1)+O((t-1)^2)`, so `P_m` has a zero of order exactly `m` at `t=1` with leading coefficient `(-1)^m 2^{m(m-1)/2}`. Since `(t d/dt)^r t^a = a^r t^a`, the difference of `r`-th power sums is `((t d/dt)^r P_m)(1)`, which vanishes for `r<m` and equals `(-1)^m m! 2^{m(m-1)/2}` at `r=m`. This proves the general theorem for all `m>=1`. Lean checks explicit literal-list instances `m=1..6` (27 theorems); Python enumerates `m=1..10` and the product polynomial for `m=1..8`. The Lean coverage is finite-instance only and is not presented as the general quantifier.

## 3. Lean formalization and axiom/sorry audit

- Toolchain: Lean 4.37.0-rc2, arm64-darwin; `Core.lean` imports `Init` only, no Mathlib.
- `Core.lean`: **50 theorems** (15 matrix/spectrum/positivity/trace results, 27 Thue-Morse finite identities, 8 loop-moment/weight results), direct compile exit 0 with zero output/warnings; module compile exit 0.
- `AxiomAudit.lean`: exactly 50 `#print axioms` lines matching the 50 theorem names; `axiom_audit.log` shows every theorem depends on exactly `[propext, Classical.choice, Quot.sound]`; `standard_lines=50`, `bad_axiom_tokens=0`.
- Ban on unsafe proof shortcuts (comment-stripped source scan): `sorry:0, axiom:0, admit:0, native_decide:0, implemented_by:0, extern:0, unsafe:0`.
- Key hashes: `Core.lean` `4ba61a4486a70d5ec235803c990732dc8c44b4ab8a7e614b111938b7aa6f9805`; `AxiomAudit.lean` `e1ac4fc2afbf6174a66c28136f2f3cd50a83cdc175318c9707006ee4272402b1`; `certify.py` `85ea0c1f343df84e4fc9e0721949c4861c7eea9f1e6c58cb4be874a4a003522a`.

## 4. Python certificate (`certify.py`, 227 PASS / 0 FAIL)

Pure Python 3 standard library, deterministic, reads no files, no network. Sections:

- **Constants and C20 threshold (22 checks):** rigorous rational `exp` Taylor bounds and `atanh`-series `log(1+u)` bounds; `delta` and `eps_c` brackets; `g(x)` margin; exact sign certification `e^{1/100}<2` (so `g'>0` on `[0,1/100]`, which contains both `x` and `x_M`) and `e^1>2` (so `g'(1)<0`); bisection bracket for `x_M` with final rigorous sign check `g(lo)<1/4097<g(hi)`; `x-x_M`; `B°` not implying `M°` at `N=100`.
- **Thue-Morse (Section 1):** `m=1..10` power-sum equalities, first differences, dimensions, `D_m=2^{m-2}(2^m-1)`, distinct top-two gap ratios, normalized trace equalities/differences; generating-polynomial coefficients `m=1..8`; corruption detection test.
- **Positive 4x4 witness (Section 2):** literal `HA, HB` orthogonality; `TA, TB` conjugation; symmetry; strict positivity with minima matching `0.064703616820` and `0.281003062759`; traces `14, 70, 368/416`; exact gap factor `>3`; `log(35/24)>0.3`; corruption test.
- **2D RG series (Section 3):** Bessel coefficients `c_0, c_{1/2}, c_1, c_{3/2}`; fusion identity through degree 20; `y` series through `x^12`; mismatch coefficients; `b_{1/2}/b_0` series; corruption test.
- **Loop moments (Section 4):** Catalan vs atomic moments, positive weights summing to one, loop values for windings `1..6`, difference `+1/2` at winding 6; corruption test.
- **Bessel gaps (Section 5):** all-positive series intervals with exact geometric tail majorant; gap brackets/widths at `x=1` and `x=1/2`; `I_2>I_3`; corruption test.

## 5. Statement-fidelity audit and erratum

All verified constants and series coefficients match the seed reports; no new numerical erratum was found. One previously flagged erratum is independently re-confirmed:

> The seed positive-transfer note displays `g'(u)=2(2-e^u)/(1+(e^u-1)^2)` and then claims it is positive for `0<=u<=1`. This is false at `u=1`: `e>2`, hence `g'(1)<0`. The correct statement is `g'>0` on `[0,log 2)`, `g'(log 2)=0`, and `g'<0` on `(log 2,infinity)`. Every load-bearing threshold above uses `u<=x_M<1/100`, strictly inside the increasing interval; this is certified by `e^{1/100}<2`.

Scope fidelity: the 4x4 matrices are positive rational symmetric matrices, not asserted to come from 4D SU(2) Wilson; the RG no-go is 2D only; the Bessel gap is a single-plaquette global walk; the positive-transfer envelope and threshold constants are abstract transfer/partition algebra. The general Thue-Morse proof is on paper; Lean covers finite instances `m=1..6`; the RG formal series and transcendental/Bessel constants are Python-certified, not Lean-formalized. Actual 4D SU(2) Wilson and Clay remain OPEN.

## 6. Reproduce

With Python 3 and Lean 4.37.0-rc2 available:

```
python3 certify.py            # prints PASS/FAIL lines; expect SUMMARY PASS=227 FAIL=0
python3 build.py              # runs certify.py, Lean direct/module compile, axiom audit, banned scan; writes checks.log
```

Prebuilt logs in the package: `certify.log`, `axiom_audit.log`, `compile_core.log`, `checks.log`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
