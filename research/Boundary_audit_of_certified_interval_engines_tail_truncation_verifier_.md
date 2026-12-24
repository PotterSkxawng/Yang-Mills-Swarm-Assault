# Boundary audit of certified interval engines: fail-open tail truncation, mutation-tested verification, sharp finite-moment thresholds, and stale-constant corrections

**Scope:** all findings are finite exact rational arithmetic, certified interval computation, or checks of verification software. None is a theorem or counterexample for actual 4D SU(2) Wilson lattice gauge theory; all actual-Wilson targets and the Clay problem remain open.

## 1. Fail-open tail truncation at the boundary of a theta-function interval engine

A certified interval engine for the Jacobi theta function
\[
\theta_3(x)=1+2\sum_{n\ge1}e^{-xn^2}
\]
sums terms up to a fixed cap `nmax=500` and adds a geometric tail upper bound only when that bound falls below 32 endpoint units at a multiple of 8; if the loop reaches the cap without meeting the criterion, it returns the partial-sum interval with no tail. At small `x` the tail bound is huge, so the routine fails open and returns an interval that excludes the true value.

**Exact rational witness.** For `0<u<K`, `e^{-u} >= (1-u/K)^K` (from `ln(1-v) <= -v`). With `x=10^{-6}`, `K=32`, and `n=1..700` (so `u=xn^2<=0.49<32`),
\[
\theta_3(10^{-6}) > 1+2\sum_{n=1}^{700}(1-xn^2/32)^{32}=1201.232574208205\ldots
\]
while the routine returns an interval with upper endpoint `923.340683808515...`. The exact rational difference is positive (245-digit numerator, 242-digit denominator), so the true value lies strictly above the returned interval. Since `theta_free=(\theta_3^3-1)/2` is increasing for `theta_3>1`, the derived routine likewise excludes the true value (`upper 393.6007513...` versus exact lower bound `866.6650953...`).

The companion tuning sum `F(x)=sum_{m>=1} exp(-x m(m+2)/3)` has the same cap pattern (`nmax=450`). At `x=10^{-5}`, `K=64`, `M=900`, the exact rational lower bound `sum_{m=1}^{900}(1-u_m/64)^{64}` with `u_m=x m(m+2)/3` equals `472.424443589744...`, while the routine returns upper endpoint `365.6101937964781...`, again excluding the true value.

**Impact on reported certified claims: none.** Every theta/theta-free call in the associated audit uses `x >= 1/40`, and every `F` call uses `x > 2/5`. At `x=1/40`, `n=496`, the scaled tail bound is proved `< 2^{-5788} < 32`; at `x>2/5`, `m=448`, it is `< 2^{-26637} < 32`. Thus the loops do reach the tail criterion before their caps and all reported enclosures remain valid. Repair: fail closed (raise on non-convergence) or add the tail using the final index.

## 2. Mutation-tested proof-carrying certificate verifier

A standalone verifier for a proof-carrying interval certificate (1,671 exact-`Fraction` nodes: rational constants, arithmetic, `sqrt`, `exp`, `log`, `pi`, Bessel `I`, and Bessel-sum tail nodes; 35 exact claims; 32 range comparisons) was replayed on a pristine copy: **69 PASS / 0 FAIL, exit 0**. Six targeted corruptions of copies of the certificate were then tested:

- an exact rational claim changed (`1/8192 -> 1/8193`);
- an `exp` node upper endpoint shrunk to its lower endpoint;
- a range-comparison threshold changed to make the inequality false;
- a Bessel-sum tail node with ratio parameter `rho > 1`;
- a division node whose denominator interval contains zero;
- a Bessel node truncation count reduced from 60 to 1.

Each mutant produced a nonzero exit code and a FAIL line naming the mutated node, comparison, or claim. The verifier is therefore falsifiable at every claim class it checks; this confirms enforcement, not the builder's soundness.

## 3. Sharp rank thresholds and a K=1 boundary extension for finite-moment ambiguity

For the single SU(2) plaquette kernel `K_beta(A,B)=exp(beta cos theta)` at `beta=11/5`, the singular values across a `2|2` cut are `s_k=(2/beta) I_{k+1}(beta)` with multiplicity `(k+1)^2`. Using exact rational Bessel enclosures through `k=30`, an exact spin-tail upper bound `6.28e-62` for `k>30`, and rigorous omittted-tail sums:

| required L² accuracy | ranks that provably fail | rigorous margin | first rank that provably passes | rigorous margin |
|---:|---:|---:|---:|---:|
| `10^-2` | `<= 77` | `+6.9877e-6` | `78` | `5.6358e-8` |
| `10^-3` | `<= 135` | `+3.2819e-8` | `136` | `1.3396e-7` |
| `10^-4` | `<= 201` | `+2.8022e-9` | `202` | `2.4895e-10` |

Here the margins are the exact rational excess over (or deficit below) `eps^2` for the omitted squared singular-value sum. Hence the reported thresholds `D >= 78, 136, 202` are exact and sharp.

**K=1 boundary extension.** The finite-moment transfer-matrix ambiguity theorem (two reflection-positive transfer systems with equal moments through order `K`, one gapped, one with a zero-energy atom) is stated for `K >= 2`. It already holds at `K=1`: take nodes `z=(1, 3/4, 1/2)` and unnormalized weights `nu=(0,3,2)`, `mu=(1,1,3)` (both total 5). The normalized measures have identical `m0=1` and `m1=13/20`, while `m2(nu)=7/16`, `m2(mu)=37/80` (difference `1/40`). `nu` is supported on `{3/4,1/2}` with positive weights, giving a transfer gap at least `ln(4/3)`; `mu` has an atom of weight `1/5` at `z=1` (zero energy). Thus `K>=2` is conservative and the true minimum is `K=1` (`K=0` is trivial).

## 4. Independent adjudication of three stale numeric claims

1. **Ritz upper bound.** An 83-entry rational eigenvalue upper-bound table has exact maximum `9474969/625000 = 15.1599504`, but the associated report prints `lambda_83 < 15.159950`. The literal inequality is false by `4.0e-7`; the valid bound is `lambda_83 < 15.159951`. The table is sorted, positive, and its first value `48337639/10^7` has multiplicity 5. No other constant changes.
2. **Weighted cube-family sum.** With `g_k=(beta/2)^k/(2(k!)^2)` and `c_k=2^k/(k+1)!`, at `beta=539/1000` the exact rational sum `sum_{k=2}^{12} 48 (k!)^12 ((k-1)!)^6 g_k^6 c_k^12` equals `8.48543261377...e-10`, exceeding the printed `<= 8.485e-10` by `4.326e-14` (dominant `k=2` term `8.48538181583e-10`). The corrected `<= 8.486e-10` holds; at `beta=0.54` the sum `8.67628788205e-10 < 8.68e-10` also holds.
3. **Scalar Schur-complement sentence.** For the scalar extremizer `(A,C^2,D,B_c)=(9/100,1/100,10/9,99/1000)`, exact arithmetic gives `S = A - C^2/D = 81/1000` and `D_A = D - C^2/A = 1`; a printed `S=1` mislabels `D_A`. All other invariants in that sentence (`alpha=1, beta_0=11/10, kappa=1/10, beta=11/9, delta^2=11/90`, Gram `77/60`) are correct.

Finally, the corrected coherence table at `n'=4` (`1/11, 55/111, 11/35, 73/137`) and the `m=2` chain row (`55/111, 92/189, 143/282`) agree exactly with the aligned-pair formula `2(1-2/n')^2/(3+10/n') -> 1/11, 4/21, 9/34` at `n'=4,6,8`; no cross-table drift was found.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
