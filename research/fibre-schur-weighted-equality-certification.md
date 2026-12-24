# Exact equality criteria and weighted-coherence counterexamples for the fibre Schur bracket

## Summary

- **Scope:** finite-dimensional positive block operators `T = [[A,C],[C*,D]]` with `A>0`, `D>0`, `T>0`, `0<=T<=c0 I`, and exact rational certificates. This is finite-dimensional block algebra; no actual 4D SU(2) Wilson theorem or counterexample is claimed. Actual-Wilson uniform fibre-margin and weighted-coherence targets remain open.
- **Exact claims (finite-dimensional block algebra):**
  1. **Corrected lower-equality criterion.** With `B = C* A^{-1} C`, `S_V = D-B`, `alpha_D = 1/lambda_min(D)`, `alpha_SDPI = 1/lambda_min(S_V)`, one has `alpha_SDPI = alpha_D` **iff** `B <= D - lambda_min(D) I` (equivalently `S_V - lambda_min(D) I >= 0`). The condition `E_min(D) ∩ ker B != {0}` is necessary but **not sufficient**; an exact rational counterexample is `D=I_2`, `A=I_2`, `C=diag(0,1/2)`, giving `B=diag(0,1/4)`, `S_V=diag(1,3/4)`, `alpha_D=1`, `alpha_SDPI=4/3`. This corrects a parallel block-algebra note whose lower-equality statement used only the necessary common-eigenvector condition; its upper-equality theorem and effective-range/ceiling results are unaffected.
  2. **Upper-equality characterization (independent certification).** `alpha_SDPI = alpha_D/(1-kappa)` **iff** `E_min(D) ∩ E_max(D^{-1}B) != {0}`, where `kappa=lambda_max(D^{-1}B)`. `D=dI` is sufficient, not necessary (witness below).
  3. **Weighted-bracket equality/strictness.** Let `s=lambda_max(B)=W/n'^2` and `q=alpha_D W/n'^2=s/lambda_min(D)`. Then `kappa<=q`. For `q<1`,
     `alpha_D <= alpha_SDPI <= alpha_D/(1-kappa) <= alpha_D/(1-q)`.
     Equality in the weighted bound holds **iff** `E_min(D) ∩ E_max(B) != {0}`. The upper sandwich edge `kappa=alpha_D W/n'^2` is attained iff the same intersection is nonzero. The Schur bracket is at least as strong as the weighted bracket; there are exact witnesses with `kappa<q<1` where the Schur bound is attained and the weighted bound is strict.
  4. **Pointwise scope of `q>=1`.** `q>=1` does not pointwise force `S_V` singular or `alpha_SDPI=infinity`: exact witnesses give `q=1, alpha_SDPI=1`, `q=4, alpha_SDPI=1`, and `q=9, alpha_SDPI=400/39` (attaining the Schur upper bound). Any unboundedness statement for `q>=1` is necessarily a uniform supremum statement under joint ceilings, not a pointwise one.
- **Exact computation:** a pure-stdlib, deterministic, exact-rational check suite gives 68 PASS / 0 FAIL, including an exhaustive grid of 289 admissible 2-channel rational blocks validating every iff condition, exact PSD certificates for all witnesses, and corruption controls.

## 1. Definitions and elementary inequalities

Let `T = [[A,C],[C*,D]] > 0` on `H_c (+) H_v` with `0<=T<=c0 I`. Put
`B := C* A^{-1} C >= 0`, `S_V := D - B`, `lambda_D := lambda_min(D)`, `alpha_D := 1/lambda_D`, `alpha_SDPI := 1/lambda_min(S_V)`, `kappa := lambda_max(D^{-1}B)`, `s := lambda_max(B) = W/n'^2`, `q := alpha_D W/n'^2 = s/lambda_D`.
Since `S_V = D-B <= D`, `lambda_min(S_V) <= lambda_D`, so `alpha_SDPI >= alpha_D`. Since `T>0`, `S_V>0` and `0<=kappa<1`. Also `B <= sI`, `B <= kappa D` (from `D^{-1/2} B D^{-1/2} <= kappa I`), and `kappa <= q` (since `B <= sI <= q D`).

## 2. Corrected lower equality

Because `S_V <= D`, `lambda_min(S_V)=lambda_D` iff `S_V - lambda_D I >= 0`, i.e.
\[
\boxed{\ B\ \le\ D-\lambda_D I\ }.
\]
In particular, testing on `v in E_min(D)` shows `B` must annihilate the entire bottom eigenspace of `D`. Existence of one `0!=v in E_min(D) ∩ ker B` is necessary but not sufficient because `S_V` may have a strictly smaller eigenvalue outside `E_min(D)`.

**Exact counterexample to the insufficient condition.** `A=I_2`, `D=I_2`, `C=diag(0,1/2)`, `n'=2`, `c0=2`:
`T` is positive with `T<=2I`; `B=diag(0,1/4)`; `S_V=diag(1,3/4)`; `E_min(D)=R^2` and `ker B=span(e_1)`, so `E_min(D) ∩ ker B != {0}`; yet `alpha_D=1` and `alpha_SDPI=4/3`, strict. The corrected criterion fails because `B_{22}=1/4>0`.

## 3. Upper equality and weighted bracket

For upper equality,
\[
S_V-(1-\kappa)\lambda_D I=(\kappa D-B)+(1-\kappa)(D-\lambda_D I)\ge 0
\]
is a sum of two PSD terms; a zero eigenvalue occurs iff a nonzero vector lies in both kernels, i.e. `E_min(D) ∩ E_max(D^{-1}B) != {0}`. Thus `alpha_SDPI=alpha_D/(1-kappa)` iff that intersection is nontrivial.

For the weighted bracket, `B<=sI` gives
\[
S_V-(1-q)\lambda_D I=(D-\lambda_D I)+(sI-B)\ge 0.
\]
If `q<1`, this yields `alpha_SDPI<=alpha_D/(1-q)`; equality iff the two PSD terms share a kernel vector, i.e. `E_min(D) ∩ E_max(B) != {0}`. Likewise `kappa = sup_{v!=0} <v,Bv>/<v,Dv> <= s/lambda_D=q`, with equality iff a vector simultaneously saturates `<v,Bv> <= s||v||^2` and `<v,Dv> >= lambda_D||v||^2`, again iff `E_min(D) ∩ E_max(B) != {0}`. Since `alpha_D/(1-kappa)<=alpha_D/(1-q)`, the Schur bracket is never weaker.

## 4. Exact rational witnesses

| ID | `A`, `C`, `D`, `n'`, `c0` | exact invariants | purpose |
|---|---|---|---|
| E0 | `A=I_2`, `C=diag(0,1/2)`, `D=I_2`, `n'=2`, `c0=2` | `B=diag(0,1/4)`, `S_V=diag(1,3/4)`, `alpha_D=1`, `alpha_SDPI=4/3` | counterexample to common-vector sufficiency |
| E1 | `A=1`, `C=[1/2,0]`, `D=diag(1,2)`, `n'=2`, `c0=2` | `kappa=1/4`, `alpha_D=1`, `alpha_SDPI=4/3=alpha_D/(1-kappa)` | non-scalar `D` attains upper Schur equality |
| E2 | `A=1`, `C=[0,1/2]`, `D=diag(1,2)`, `n'=2`, `c0=3` | `kappa=1/8`, `q=1/4`, `alpha_D=alpha_SDPI=1 < 8/7 < 4/3` | `q<1` strictness |
| E3 | `A=1`, `C=[0,1]`, `D=diag(1,2)`, `n'=2`, `c0=3` | `kappa=1/2`, `q=1`, `S_V=I_2`, `alpha_SDPI=1` | `q=1` finite SDPI |
| E4 | `A=1`, `C=[0,2]`, `D=diag(1,10)`, `n'=2`, `c0=11` | `kappa=2/5`, `q=4`, `S_V=diag(1,6)`, `alpha_SDPI=1` | `q>1` finite SDPI |
| E5 | `A=I_2`, `C=diag(19/20,3)`, `D=diag(1,10)`, `n'=2`, `c0=11` | `kappa=361/400`, `q=9`, `S_V=diag(39/400,1)`, `alpha_SDPI=400/39=alpha_D/(1-kappa)` | Schur equality with `q>1` |
| E6 | `A=I_2`, `C=diag(2/3,3/4)`, `D=diag(1,2)`, `n'=2`, `c0=3` | `kappa=4/9`, `q=9/16`, `S_V=diag(5/9,23/16)`, `alpha_SDPI=9/5`, weighted bound `16/7` | Schur equality, weighted strict at `q<1` |
| E7 | `A=I_2`, `C=diag(1/2,1/2)`, `D=diag(1,2)`, `n'=2`, `c0=3` | `kappa=1/4`, `S_V=diag(3/4,7/4)`, `alpha_SDPI=4/3>1` | strict lower and upper equality |
| E8 | `A=I_2`, `C=diag(1/2,0)`, `D=I_2`, `n'=2`, `c0=2` | `kappa=s=q=1/4`, `S_V=diag(3/4,1)`, `alpha_SDPI=4/3` | simultaneous equality at `q<1` |

Every `T` satisfies exact rational PSD certificates `T>0` and `c0I-T>=0`.

## 5. Verification and reproducible checks

A pure-standard-library Python 3 script using exact `Fraction` arithmetic verifies:
- sharpness and admissibility of the inherited S1/S2/`T_c`/`T_delta` block families (including `c0>=1+1/n'^2` for S1, strict lower edge, `c0=(L/n)^4` legal tori);
- an exhaustive grid of 289 admissible 2-channel rational blocks (`A=I_2`, `C=diag(c1,c2)`, `D=diag(d1,d2)` over `d_i in {1/2,1,2,3}`, `c_i in {0,1/4,1/2,3/4,1}` with `S_V>0`), checking the bracket, corrected lower iff, upper iff, weighted iff, and upper-edge iff in all cases (60 lower-equality, 199 upper-equality, 243 `q<1`, 181 weighted/upper-edge equality cases);
- all E0-E8 rational PSD and intersection certificates;
- corruption controls (wrong PSD/sign/multiplicity/predicate inputs rejected).

Result: 68 PASS / 0 FAIL, deterministic exit status 0 for all checks. No floating-point arithmetic is used in any certified assertion, and no actual-Wilson claim is made.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
