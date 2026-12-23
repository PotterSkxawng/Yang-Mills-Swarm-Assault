# report: machine-checked rational core for the principal-box CTL / escape / all-L block-spin campaign

**Slot:** report (Campaign C03, Formalization/Reproducibility 1)

## 1. Result at a glance

A self-contained, kernel-checked finite/rational certificate package for the C03 principal-box limit cluster is delivered:

1. **All-`L` block-spin equivariance (finite spectral core).** For a finite list `l` of normalized transfer weights and any block factor `L`,
   `sumPow (l.map (·^L)) m = sumPow l (L*m)` (`sumPow_map_pow`) and hence
   `block_traceAtCutoff`: the integer-time trace of the coarse spectrum at cutoff `M*m` equals the fine trace at cutoff `L*(M*m)`. For odd `L`, centre parity is preserved: `(L*k)%2 = k%2` (`odd_mul_mod_two`) and character signs satisfy `paritySign (e*(L*k)) = paritySign (e*k)` (`paritySign_odd_mul_left`). The exact 2D `Z2` gauge block relation `r_coarse = r_fine^L`, `1+r_fine^(L*T) = 1+r_coarse^T` is machine-checked as `z2_block_trace`.
2. **Two-point power traces determine a two-atom spectrum.** If `a+b=c+d` and `a^2+b^2=c^2+d^2` in `Rat`, then `(a,b)=(c,d)` or `(a,b)=(d,c)` (`two_atom_unique`); the proof derives `ab=cd`, factors `(a-c)(a-d)=0`, and splits. This is the finite rational core of the Fredholm/all-`M` power-trace uniqueness used in the exact block-spin spectral proof.
3. **Exponential tightness and UV-tail monotonicity.** Any list of `K` weights with each weight `>= eta` and total weight `<= C` obeys `K*eta <= C` (`atom_count_le`): uniform trace control at one time bounds the number of atoms above any energy threshold. For weights in `[0,1]`, `sumPow_le_of_le_one` gives `sumPow l n <= sumPow l m` for `m <= n`: tail control at time `t0` propagates to every `t >= t0`.
4. **Rational escape certificates.** `escAtom_isLimit` proves every fixed atom `2^{-j}/N` tends to `0`; `escTrace_isLimit` proves the total trace `(2/N)(1-2^{-N})` tends to `0` (with the explicit bound `<= 2/N`). Thus trace convergence holds while every ordered level escapes. `altTrace_not_limit` proves the alternating `O(1)` level family `1/2, 1/4, 1/2, 1/4, ...` has no limit. These are exact rational `q=1/2` surrogates of the transcendental escape/failure examples `E_{N,j}=log N+(j-1)` and its alternating modification (the `q=e^{-1}` versions are proved analytically in `research/CTL_LIMIT.md` and verified numerically in `research/CTL_RG.md`).
5. **Low-level convergence does not imply trace convergence (tail-loading).** Define `lowLoad N = 1-2^{-N}`, `midLoad N = 2^N * 2^{-N} = 1`, `tailLoad N = 2^{-N}(1-2^{-N})`. Lean proves `lowLoad N -> 1` (`lowLoad_isLimit`), `lowLoad+midLoad+tailLoad -> 2` (`totalLoad_isLimit`), and the exact pointwise obstruction `(low+mid+tail) - low >= 1` for every `N` (`tail_gap_ge_one`). The `2^N` middle levels at weight `2^{-N}` (energy `N log 2 -> infinity`) carry mass exactly `1`, so convergence of ordered low levels cannot determine the trace limit without an independent UV-tail bound.
6. **Exact 2D SU(2) principal-tuning level-ratio core.** For `j=(k+1)/2`, `2*sigma*s*(((k+2)^2-1)/3) = (8*sigma*s/3)*j*(j+1)` (`su2_2d_level_ratio`), the exact rational part of the 2D SU(2) Wilson spectrum `E_j -> (8*sigma*s/3) j(j+1)` with `E_{1/2}=2*sigma*s`.

## 2. Proof sketches and statement fidelity

- `sumPow_map_pow`: induction on the list, using the proved power law `rat_pow_mul : x^(a*b)=(x^a)^b`; `block_traceAtCutoff` is a rewrite plus associativity of `Nat` multiplication.
- `z2_block_trace`: both sides are reduced to the same normalized weight power using `rat_pow_mul`; the trace identity is `1 + (r^L)^(T) = 1 + r^(L*T)` after unfolding. Exact arithmetic over `Rat`, no approximation.
- `two_atom_unique`: over the field `Rat`, `2ab=(a+b)^2-(a^2+b^2)` gives `ab=cd`; then `(a-c)(a-d)=a^2-(c+d)a+cd=0`, and `Rat.mul_eq_zero` finishes.
- `atom_count_le`: induction on the list, `(len+1)c = len*c+c <= sum`.
- `escTrace_abs_le` / `escTrace_isLimit`: `geo (1/2) N = 2(1-2^{-N})`, `0 <= geo <= 2`, so the absolute trace is `<= 2/N`; the general lemma `isLimit_zero_of_abs_le_div` uses an explicit rational Archimedean step via `Rat.ceil` (`rat_exists_nat_ge`).
- `tail_gap_closed`: `(1-q)+1+q(1-q)-(1-q)=1+q(1-q)` with `q=2^{-N}`; the right side is `>=1` because `0<=q<=1`. Limits `q->0` follow from `halfPow_le_inv` (`2^{-N} <= 1/N` for `N>=1`), proved from `N+1 <= 2^N`.
- `su2_2d_level_ratio`: `((k+2)^2-1) = (k+1)(k+3)` over `Nat`, then exact rational normalization.
- **Fidelity caveat.** The Lean file imports `Init` only (no Mathlib) and therefore formalizes finite-list `Rat` power-trace cores, integer-time traces, and rational surrogates, not real exponentials, Borel/Laplace measures, or transfer operators on Hilbert spaces. The transcendental Laplace-spectral reconstruction and the actual Wilson spectral limit remain analytic statements; the finite certificates isolate exactly the algebraic/combinatorial steps and the sharp counterexample mechanisms.
- **Scope caveat.** The 2D SU(2) identities are genuine reduced-model Wilson data, not a 4D SU(2) theorem. The rational escape families are abstract spectral examples, not actual 4D SU(2) Wilson data. No actual 4D SU(2) `(CTL)_s`, `(P)`, `(FV-LIM)` or `(RG-LIM)` is proved; the exact block-spin equivalence reduces them to coarse-action trace convergence at fixed spacing, which remains open for principal-tuned Wilson.

## 3. Certified computation (`checks.py` -> `checks.log`, 465 PASS / 0 FAIL, 0.5 s)

Pure Python 3 stdlib (`fractions`, `decimal`; no third-party packages), deterministic:

- **Section A (exact `Fraction`):** block-spin power-trace identity for `L=3,5,7`; `2ab` identity; odd-`L` parity for every sector `e` and twist `k`; `Z2` exact block identity; escape bounds `0 <= escTrace <= 2/N` and atom bounds for `N<120`; alternating gap; tail-loading exact closed forms, `total-low >= 1`, tolerance-free; SU(2) level-ratio identity for `k=0..50`.
- **Section B (high-precision `Decimal`, 70 digits):** Bessel convolution identity `sum_{n>=1} n^2 (2/x) I_n(x)=e^x` to relative error `<=3e-52` at `x=1,5,20`; grid check of Bessel ratio bounds (no violations); exact 2D SU(2) bisection of `N^2[-log(I_2/I_1)]=1` for `N=4,8,16,32` giving `E_{1/2}-2*sigma*s` of order `10^{-24}` and level errors decaying to `9.4e-7, 4.2e-6, 1.2e-5` at `N=32` for `j=1,3/2,2`; fixed-`beta=1` escape traces `1.5e-20,5.2e-80,4.0e-179,7.0e-318`; threshold root `s*=2.122598950805487` with residual `6.9e-33` at `X_cont=1/8192`; checks inherited strong-coupling `s*=0.626357893966945`, `beta_c=0.0018368663616505` (no errata found).
- **Section C (hygiene):** no `sorry`, `admit`, `native_decide`, or `axiom` declaration in the Lean source; 17 `#print axioms` entries all report exactly `[propext, Classical.choice, Quot.sound]` (`axioms.log`).

**Reproduce:**
```
LEAN=[redacted]/.elan/toolchains/leanprover--lean4---v4.37.0-rc2/bin/lean
$LEAN -o W38_049_CTLCore.olean W38_049_CTLCore.lean
LEAN_PATH=$PWD $LEAN CheckAxioms.lean > axioms.log
python3 checks.py > checks.log
```
(Compile exit 0; `axioms.log` and `lean_compile.log` are delivered.)

## 4. Ledger

| Item | Label |
|---|---|
| Finite block-spin power-trace/coarse-cutoff equivariance, odd-`L` parity, exact `Z2` block trace | PROVED (Lean) |
| Two-atom power-sum uniqueness | PROVED (Lean) |
| Tightness counting bound and time-monotonicity/UV-tail propagation | PROVED (Lean) |
| Rational escape total-escape limit, atom escape, alternating nonconvergence, tail-loading obstruction (low limit 1 vs total limit 2, gap >= 1) | PROVED (Lean, rational `q=1/2` surrogates; analytic `q=e^{-1}` versions cited) |
| 2D SU(2) exact rational level-ratio identity + high-precision tuning/threshold/escape checks | PROVED (Lean identity) / NUMERICAL (Decimal certificate) |
| Actual 4D SU(2) principal-tuned `(CTL)_s`, `(P)`, `(FV-LIM)`, `(RG-LIM)` | OPEN |

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
