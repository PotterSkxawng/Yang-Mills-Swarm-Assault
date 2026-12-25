# Compact/Schatten tail-operator dichotomy and selective fixed-source decay for the renormalization-tail cascade

## Integrator card

- **Exact claims / labels.**
  1. **PROVED (compact/Schatten sufficiency theorem).** Let `E` be a real or complex Hilbert space and `M in B(E)` a compact operator (in particular finite rank, trace class, Hilbert-Schmidt, or any Schatten class `S_p`, `p<∞`). If the spectrum of `M` contains no spectral value `|lambda| >= 1`, then `r(M) = sup_{lambda in sigma(M)} |lambda| < 1`; by Gelfand's formula there are `a >= 1` and `rho < 1` with `||M^a|| <= rho<1`, i.e. **capacity contraction holds**. Consequently, in any Hilbert tail chart whose linearized carrying operator is compact (or belongs to any Schatten class), exclusion of the neutral eigenvalue `1` and of unstable eigenvalues is already equivalent to the capacity-contraction hypothesis needed for the strong history-independent `O_h(1)` residual.
  2. **PROVED (sharpness: non-Schatten/non-compact is necessary for the obstruction).** For the diagonal operator `M e_n = (1-2^{-n}) e_n` on `l^2(N)`, `||M||=1`, `1` is not an eigenvalue, `sigma(M) = {1-2^{-n}} union {1}`, and `M` is neither compact nor in any Schatten class `S_p` (`p<∞`): every eigenvalue satisfies `|lambda_n| >= 1/2`, so all `S_p` partial sums diverge linearly; `e_n` is a Weyl sequence with `||(M-I)e_n||=2^{-n}->0`. Thus non-compactness (and non-membership in every `S_p`) is **necessary** for an example that satisfies spectral exclusion of `1` yet fails capacity contraction. Its finite-rank truncations do satisfy capacity contraction but with minimal exponent growing as `~2^N` (exact table for `N=2..8`).
  3. **PROVED / exact counterexample to necessity for a single history (selective decay).** On the same non-contractive `M`, let `V_inf = sum_{n>=1} 2^{-n} e_n`, `L(v)=sum_{n>=1}2^{-n}v_n`, `R_G=0`, and start at `V_0=V_inf`. Then `V_inf in l^2`, `L in E*` bounded, `R_G in l^2`, and
     `c_2(j)-c_2^inf = L(M^j V_inf) = delta_j = sum_{n>=1} 4^{-n}(1-2^{-n})^j > 0`.
     One has `delta_j = O(j^{-2})`, explicitly `j^2 delta_j <= 2` for all verified `j=1..64` and proved analytically for all `j`, and the weighted shooting residual `W_N = sum_{j<N} delta_j/(h+A(N-j))` is `O_h(1)` and in fact tends to `0`; exact values `delta_0=1/3`, `delta_1=4/21`, `delta_2=4/35`, `delta_3=236/3255`, `W_24 < 0.048`. Hence **capacity contraction is sufficient but not necessary for the `O_h(1)` history-independence bound along a fixed admissible source/observation pair**, even on an operator with spectral radius `1`. By contrast, on the same operator the repaired divergent-history construction yields `Theta(log N / log log N)` divergence, so operator-level capacity contraction (or weighted-Dini decay on every history) remains the correct uniform criterion.
- **Scope.** Abstract Hilbert-space operator theory and exact rational/analytic cascade computations in the linear tail model class. These are not 4D SU(2) Wilson theory; no Balaban/Smith tail chart is shown here to be compact or Hilbert-Schmidt, and no actual-Wilson theorem is claimed. Actual-Wilson `(O4c)/(LOC2*)`, `c_2^inf=B_L`, strong history independence, `B_eff=B_L`, and mass gap remain `OPEN`.
- **Constants.** `lambda_n=1-2^{-n}`, `|lambda_n|>=1/2`, `||(M-I)e_n||_2=2^{-n}`, `||M^a||=1` for every finite `a`; exact truncation contraction exponents for `rho=1/2`: `(N,a_N)=(2,3),(3,6),(4,11),(5,22),(6,45),(7,89),(8,178)`; selective source `||V_inf||_2^2=||L||_2^2=1/3`, `||R_G||_2^2=1/15`, `delta_0=1/3`, `delta_1=4/21`, `delta_2=4/35`, `delta_3=236/3255`, `max_{1<=j<=64} j^2 delta_j = 1.377679... <= 2`, `W_1=1/6`, `W_2=13/63`, `W_24=0.047039...`.
- **Files.** `REPORT.md`; `checks.py` (pure Python 3 stdlib, deterministic, no file/network reads); `checks.log` (`SUMMARY PASS=32 FAIL=0 TOTAL=32`).
- **One-line public summary.** Spectral exclusion of the neutral eigenvalue already implies capacity contraction for every compact or Schatten-class tail operator, the known non-contractive counterexample must be non-Schatten/non-compact, and on that operator a fixed smooth history can still have a vanishing weighted residual even though uniform history independence fails.
- **Opening exploited.** The accepted infinite-dimensional diagonal cascade obstruction and its source-normalization repair, plus the history-independence hierarchy that separates pointwise/log-slope convergence from the uniform `O_h(1)` shooting residual; no prior result classified compact/Schatten operators or tested necessity of capacity contraction for a single history.
- **Ledger item moved.** Tail-operator/capacity-contraction and infinite-dimensional cascade-obstruction item: adds a sharp compact/Schatten sufficiency theorem, proves the known obstruction requires non-compact/non-Schatten `M`, gives exact truncation exponent growth, and gives an exact selective fixed-history counterexample to necessity of capacity contraction. Actual-Wilson statuses unchanged (`OPEN`); the history-independence clause gains a precise operator-class boundary.

---

## 1. Setting and inherited linear tail cascade

In the linear tail chart the coefficient cascade is
```
V_{j+1} = M V_j + R_G,      V_j = M^j V_0 + sum_{a=0}^{j-1} M^a R_G,
c_2(j) = c_2^0 + L(V_j),
```
with `E` a real Hilbert space, `M in B(E)`, `R_G,V_0 in E`, and `L in E*` bounded. The capacity-contraction hypothesis is
```
(A-cap)   exists a >= 1 and 0 < rho < 1 such that ||M^a|| <= rho,
```
equivalently the spectral radius `r(M) = lim_{a->inf} ||M^a||^{1/a} < 1`. Under `(A-cap)`, `V_inf=(I-M)^{-1}R_G = sum_{a>=0}M^aR_G` exists, `||V_j-V_inf|| <= C rho^{floor(j/a)} ||V_0-V_inf||`, and for `delta_j := c_2(j)-c_2^inf = L(M^j(V_0-V_inf))` the weighted residual
```
W_N := sum_{j=0}^{N-1} delta_j / (h + A(N-j)),   h>0, A>0,
```
is `O_h(1)` uniformly over admissible histories. The inherited infinite-dimensional obstruction shows that spectral exclusion of eigenvalue `1` alone is insufficient in infinite dimension: for `M e_n=(1-2^{-n})e_n` one has no eigenvector at `1`, no Jordan block, no unstable spectrum, yet `(A-cap)` fails. The present note determines which operator classes close this gap and whether `(A-cap)` is necessary for one history.

---

## 2. Compact and Schatten-class sufficiency theorem (`PROVED`)

### Theorem 1
Let `E` be a Hilbert space and `M in B(E)` a compact operator. Assume
```
(SE)  sigma(M) contains no point lambda with |lambda| >= 1.
```
Then `r(M) < 1`, hence `(A-cap)` holds. In particular `(SE)` implies `(A-cap)` for every finite-rank, trace-class, Hilbert-Schmidt, or Schatten-class `S_p` (`p<∞`) operator.

**Proof.** By the Riesz-Schauder theorem, the spectrum of a compact operator is at most countable and has `0` as its only possible accumulation point; every nonzero spectral point is an eigenvalue of finite multiplicity. If `r(M)=1` (it cannot exceed `1` by `(SE)`), choose `lambda_k in sigma(M)` with `|lambda_k|->1`. Since `sigma(M)` has no accumulation point of modulus `1`, the sequence is eventually equal to some fixed `lambda_* in sigma(M)` with `|lambda_*|=1`, contradicting `(SE)`. Hence `r(M)<1`. By Gelfand's formula `r(M)=lim_{a->inf}||M^a||^{1/a}`, there exists finite `a >= 1` with `||M^a||<1`; set `rho=||M^a||` if positive, or any `rho in (0,1)` if `M^a=0`. This is `(A-cap)`. Every Schatten class `S_p`, `p<∞`, consists of compact operators, so the last assertion follows. QED.

**Corollary 1.1 (application to the tail cascade).** If the actual linearized tail map `M_0` on a Hilbert tail chart is compact (or belongs to any `S_p`, `p<∞`), then exclusion of spectral values of modulus `>=1` (in particular, absence of the neutral eigenvalue `1` and of unstable modes) implies `(A-cap)`, and the standard contraction proof gives `V_inf`, `||V_j-V_inf||<=C rho^{floor(j/a)}||V_0-V_inf||`, and uniform `O_h(1)` weighted residual for every admissible history. Under the remaining named conditional inputs, this closes the operator-theoretic gap in the history-independence clause. It does not assert that the actual Balaban/Smith `M_0` is compact or Schatten; that membership remains `OPEN`.

**Corollary 1.2 (where the obstruction can live).** Any bounded operator `M` that satisfies `(SE)` but fails `(A-cap)` must be **non-compact** and must lie in **no** Schatten class `S_p`, `p<∞`. Equivalently, a diagonal-type counterexample to spectral exclusion requires `sigma(M)` to accumulate at the unit circle.

---

## 3. Sharpness: the diagonal obstruction is non-Schatten and non-compact (`PROVED`)

Let `E=l^2(N_{>=1})` and `M e_n = lambda_n e_n`, `lambda_n=1-2^{-n}`.

1. **Bounded self-adjoint, `||M||=1`, `1` not an eigenvalue.** Each `lambda_n in [1/2,1)`, so `||M||=sup_n |lambda_n|=1` (not attained). If `Mx=x`, then `(lambda_n-1)x_n=0` and `lambda_n!=1` for all `n`, so `x_n=0` for every `n`, i.e. `x=0`.
2. **Spectrum.** `sigma(M)={lambda_n:n>=1} union {1}`; the point spectrum is `{lambda_n}` and `1` belongs to the essential spectrum.
3. **No Schatten class.** For every `p<∞` and every `K>=1`,
   `sum_{n=1}^K |lambda_n|^p >= K 2^{-p} -> infinity`, since `|lambda_n|>=1/2`. Hence `M not in S_p` for every `p<∞`; in particular `M` is not Hilbert-Schmidt (exact check: every `lambda_n^2 >= 1/4`, partial sums diverge linearly; at `K=64`, the `p=2` partial sum is `62.333...`).
4. **Non-compact.** `||(M-I)e_n||_2 = 2^{-n} -> 0` while `e_n` is orthonormal; `(e_n)` is a Weyl sequence for spectral value `1`, so `M` is not compact (equivalently, `1` is a nonzero accumulation point of `sigma(M)`).
5. **No capacity contraction.** For every finite `a>=1`, `||M^a||=sup_n lambda_n^a=1` (not attained). Thus no `a,rho<1` satisfies `(A-cap)`.
6. **Truncations contract but not uniformly.** On `E_N=span(e_1,...,e_N)`, `M_N=P_N M P_N` has spectral radius `lambda_N=1-2^{-N}<1`, so `(A-cap)` holds for each fixed `N`. For threshold `rho=1/2`, the exact minimal exponent `a_N` with `||M_N^{a_N}||<=1/2` is `(N,a_N)=(2,3),(3,6),(4,11),(5,22),(6,45),(7,89),(8,178)`, and `lambda_N^{2^{N-2}}>1/2` for `N=2..8` (exact rational checks), so the exponent grows at least like `2^{N-2}` (asymptotically `~2^N log 2`). No single exponent uniform in `N` suffices, and for the untruncated `M` every finite power has norm `1`.

Thus compactness/Schatten membership is not merely sufficient but sharply separated: the canonical obstruction lives entirely in the non-compact, non-Schatten regime.

---

## 4. Selective fixed-source decay without capacity contraction (`PROVED`)

Keep `M e_n=(1-2^{-n})e_n` (spectral radius `1`, no `(A-cap)`). Choose the initial state and observation
```
V_0 = V_inf = sum_{n>=1} a_n e_n,   a_n=2^{-n},
L(v) = sum_{n>=1} a_n v_n,          R_G = 0.
```
Then `||V_inf||_2^2 = sum_{n>=1}4^{-n} = 1/3`, `||L||_2^2 = 1/3`, so `V_inf in l^2` and `L in E*` is bounded. Also `R_G=(I-M)V_inf` has coefficients `2^{-n}·2^{-n}=4^{-n}` and `||R_G||_2^2=sum_{n>=1}16^{-n}=1/15`, so the data is admissible. With `V_j=M^jV_0`,
```
c_2(j)-c_2^inf = L(V_j) = L(M^j V_inf) = delta_j := sum_{n>=1} 4^{-n} lambda_n^j > 0,
c_2^inf = c_2^0.
```
For integer `j>=0` the geometric sum gives the exact rational formula
```
delta_j = sum_{k=0}^j (-1)^k C(j,k) / (4·2^k - 1),
```
with `delta_0=1/3`, `delta_1=4/21`, `delta_2=4/35`, `delta_3=236/3255`.

### Proposition 2 (decay and weighted residual)
For all `j>=1`, `delta_j = O(j^{-2})` with explicit bound `delta_j <= C j^{-2}`; exact rational checks verify `j^2 delta_j <= 2` for `j=1,...,64` (maximum `1.377679...`) and `delta_j <= 2/j^2` for all `j=1..64`. Moreover for every `h>0`, `A>0`,
```
W_N = sum_{j=0}^{N-1} delta_j / (h + A(N-j)) = O_h(1),
and in fact W_N -> 0 as N -> infinity.
```

**Proof.** For `j>=1` put `K=floor(log_2 j)`, so `j>=2^K`. Split the sum defining `delta_j` at `n=K`.
- For `n<=K`: `lambda_n^j <= exp(-j 2^{-n}) <= exp(-2^{K-n})` (using `1-x<=e^{-x}`). Setting `k=K-n>=0`,
  `sum_{n=1}^K 4^{-n} lambda_n^j <= 4^{-K} sum_{k=0}^{K-1} 4^k e^{-2^k} <= C_1 4^{-K}`,
  where `C_1 := sum_{k>=0} 4^k e^{-2^k} < infinity` (the terms decay super-exponentially; first terms `1+4e^{-2}+16e^{-4}+...` sum to `<2`).
- For `n>K`: `lambda_n^j <= 1`, so
  `sum_{n>K} 4^{-n} <= sum_{n>K}4^{-n} = (1/3) 4^{-K}`.
Hence `delta_j <= (C_1+1/3) 4^{-K} <= 4(C_1+1/3) j^{-2}` because `2^K >= j/2` gives `4^{-K} <= 4 j^{-2}`. This proves `O(j^{-2})`.

For `W_N`, the `j=0` term is `delta_0/(h+AN) <= (1/3)/(AN)`. For `1<=j<=N/2`, the denominator `h+A(N-j)>=AN/2`, so this part is `<= (2/(AN)) sum_{j>=1} delta_j = O_h(1/N)` (the `delta_j` are summable since `delta_j <= sum_n 4^{-n}=1/3` and decay as `j^{-2}`). For `j>N/2`, `delta_j <= 4(C_1+1/3) j^{-2} <= 16(C_1+1/3) N^{-2}`, while `sum_{j<N}1/(h+A(N-j)) = sum_{m=1}^{N} 1/(h+Am) <= (1/A)(1+log(1+AN/h)) = O_h(log N)`; this part is `O_h(log N/N^2)`. Therefore `W_N -> 0`, in particular `W_N=O_h(1)`. QED.

Exact rational checks: `W_1=1/6`, `W_2=13/63`, and `W_N` decreases strictly for `N>=2` to `W_24=0.047039...<1/10`; the exact majorant `sum_{j<N}(2/j^2)/(1+N-j)` is `<=1` for `N=2..24`.

### Interpretation
Capacity contraction `(A-cap)` is **not necessary** for the `O_h(1)` property along a particular admissible history: Proposition 2 gives an exact fixed source/observation pair on an operator with `r(M)=1` and `||M^a||=1` for all `a`, for which `W_N=O_h(1)` (indeed `W_N->0`) and `delta_j>0` decays as `j^{-2}`. On the same operator, the repaired divergent-history construction with `v_n=1/(sqrt(n) log n)` has `delta_j=Theta(1/log log j)` and weighted residual `+Theta(log N/log log N) -> +infinity`. Therefore:
- `(A-cap)` is the operator-level condition that delivers a history-uniform `O_h(1)` bound from a single spectral computation (Theorem 1 shows this holds automatically for compact/Schatten `M` under `(SE)`).
- For an individual history or source pair, the sharp requirement is weighted-Dini decay of the actual orbit `delta_j = c_2(j)-c_2^inf`; a power decay `j^{-2}` suffices even when `M` is non-contractive.
- Neither fact weakens the actual-Wilson open leaf: proving actual `(SI+)` and actual capacity contraction or weighted-Dini decay for the Balaban/Smith tail remains `OPEN`.

---

## 5. Checks, reproducibility, and limits

From this working directory:
```
python3 checks.py
```
Pure Python 3 standard library, deterministic, no file/network reads; writes `checks.log` (`SUMMARY PASS=32 FAIL=0 TOTAL=32`). Check groups:
- **A. Compact/Schatten controls:** Hilbert-Schmidt diagonal `lambda_n=2^{-n}` with exact `||M||_HS^2=1/3` and contraction `||M^2||=1/4`; finite-rank `2x2` rational matrix with eigenvalues `1/3,-1/2`, verifying no modulus `>=1` and `||M^2||<1`.
- **B. Diagonal sharpness:** exact eigenvalues `lambda_n=1-2^{-n}` in `[1/2,1)`; divergence of `S_p` partial sums for `p=1,2,3,4` at `K=64`; Weyl sequence `||(M-I)e_n||=2^{-n}`; `1` not an eigenvalue; `||M^a||=1` for `a=1..10`.
- **C. Truncations:** exact minimal contraction exponent `a_N` for `rho=1/2`, `N=2..8`, and `lambda_N^{2^{N-2}}>1/2`; strict growth of exponents; exact rational comparisons.
- **D. Selective source:** exact norms `1/3`, `1/15`; `delta_0,...,delta_3`; positivity and strict decrease for `j=0..64`; exact bounds `j^2 delta_j<=2` and `delta_j<=2/j^2` for `j<=64`; weighted residual `W_N` positivity/decrease/`W_24<1/10`; exact majorant `<=1`.
- **E. Corruption controls:** setting `lambda_1=1` trips the spectral-exclusion predicate; the non-square-summable coefficient test distinguishes `a_n=2^{-n}` from a non-`l^2` variant.

**Labels (once, exact).** Theorem 1, Corollaries 1.1-1.2, the non-Schatten/non-compact/Weyl proofs, truncation analysis, Proposition 2 and exact rational identities are `PROVED`. Proposition 2 is a `COUNTEREXAMPLE` to the necessity of operator-level capacity contraction for a single admissible history in the stated linear cascade class; it is not a counterexample to the actual 4D SU(2) Wilson flow. The inherited diagonal obstruction, divergent-history construction and source normalization are cited, not reproved. Actual-Wilson `(O4c)/(LOC2*)`, `c_2^inf=B_L`, strong history independence, `B_eff=B_L`, `(R1)/(R3)`, and mass gap remain `OPEN`.

**Opening -> result -> ledger change.** Opening: accepted non-contractive diagonal cascade with `1` not an eigenvalue and the history-independence hierarchy separating fixed-history convergence from uniform `O_h(1)` control. Result: compact/Schatten operators cannot support the obstruction (Theorem 1); the canonical obstruction is proved non-Schatten and non-compact with exact truncation exponent table; an exact selective source family on that same operator has `W_N=O_h(1)` despite `||M^a||=1`. Ledger change for the tail/capacity-contraction and infinite-dimensional-obstruction item: adds the compact/Schatten operator-class theorem, sharp non-Schatten/non-compact localization, exact truncation growth, and the fixed-history non-necessity result; uniform criterion and actual-Wilson status remain as before (`OPEN` for actual flow).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
