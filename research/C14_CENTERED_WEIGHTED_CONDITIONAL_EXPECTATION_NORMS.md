# Centered mixed weighted conditional-expectation norms, centered floor phase diagram, and boundary errata

## Integrator card

- **Ledger item moved:** C14-L5 (weighted `L^p`/conditional-expectation norms, minimax floor loss, scale-adaptive variants). **Ledger status change:** adds the missing exact centered mixed weighted `L^1 -> L^p(w)` norm theorem and centered floor phase diagram for all `1 <= p <= infinity` and arbitrary weights; refutes three printed/working boundary statements by exact rational counterexamples (tower-floor constant `max(1, max f/q)`; a three-child tower example with wrong `CP`/`q`; prior-wave reverse-ratio centered mixed constants) and one printed continuous-maximiser formula (`N_c = Q/delta - 1`). Actual 4D SU(2) Wilson inputs remain `OPEN`.
- **Opening exploited:** the seed finite-space weighted `L^q -> L^p(w)` conditional-expectation theorem (uncentered, all `1<=p,q<=infinity`), the centered pointwise `L^p` constants, the general floor-loss criterion, the tower-martingale floor theorem and its printed constant Theorem 1B (`C_* = max(1, max f_j/q_{j,N})`) including its three-child example, the exact `(IB_eta)` extremal-maximiser formula, and the prior-wave working centered mixed weighted `L^1 -> L^q(w)` claim (`const_Mq`).
- **Exact claims and labels:**
  1. **Centered mixed weighted norm (PROVED, finite/abstract).** For a finite probability space, conditioning atoms `A` of masses `p_A`, at least two atoms, weight `w_A >= 0`, and
     `C^{0,mix}_{p,1}(w) := sup_{h centered, ||h||_1>0} (int w |E[h|G]|^p dnu)^{1/p}/||h||_1` (`1<=p<infinity`), with the pointwise `p=infinity` version `||w E[h|G]||_infinity/||h||_1`:
     `C = (w_(1)+w_(2))/2` for `p=1`; `C^p = 2^{-p}(a_(1)+a_(2))` with `a_A = w_A p_A^{1-p}` for `1<p<infinity`; `C = (1/2) max_A w_A/p_A` for `p=infinity`. If `G` is trivial (one atom), the centered operator is identically zero and `C=0` for every weight. Two-atom mean-zero functions attain the bounds.
  2. **Centered mixed floor phase diagram (PROVED, finite/abstract).** A constant floor `w_A >= f` is admissible with `C^{0,mix}_{p,1}(w) <= C_0` iff: `p=1`: `f <= C_0`; `1<p<infinity`: `f <= 2^p C_0^p /(p_min^{1-p}+p_second^{1-p})` (asymptotic `2^p C_0^p p_min^{p-1}`, exact centering gain over the uncentered floor `f <= C_0^p p_min^{p-1}` is `[2^{-p}(1+(p_min/p_second)^{p-1})]^{1/p} in [1/2, 2^{1/p-1}]`); `p=infinity`: `f <= 2 C_0 p_min` (factor `2` gain).
  3. **Tower-floor constant and three-child example (PROVED repair; COUNTEREXAMPLE/ERRATUM to printed `max(1,...)` and arithmetic).** The exact minimal terminal-normalized constant is `C_min = max_{0<=j<=N, A} f_j(A)/q_{j,N}(A)` (0 if all floors are 0), not `max(1, max f_j/q)`. A depth-1 binary split with floor `1/4` gives `C_min = 1/2 < 1` while the printed formula gives `1`. The inherited three-child example `p=5/12`, children `(1/6,1/6,1/12)` has true `CP = 9/25`, `q = 3/20`, and floor `1/20` gives `C_min = 1/3`; the printed `CP=3/20`, `q=1/16`, `C=4/5` come from dividing `sum c_B^2` by `p_A` instead of `p_A^2` and then multiplying by `p_A` again.
  4. **Reverse-ratio audit (COUNTEREXAMPLE/AUDIT of prior-wave working claim).** The prior-wave `const_Mq` maximizes `||h||_1^q/||E[h|G]||_q^q`, not the `L^1 -> L^q(w)` operator norm. On three uniform atoms with `q=2`, `w=1`: reverse maximum `8/9` (attained at `g=(2/3,-1/3,-1/3)`), operator norm squared `3/2` (attained at `g=(1,-1,0)`), product `4/3 != 1`, so they are not even reciprocals. On two atoms `(9/10,1/10)`, the operator norm squared is `25/9`, not the reported `9/25`.
  5. **Extremal maximiser typo (ERRATUM, minor).** The printed continuous maximiser `N_c = Q/delta - 1` of `F(N)=L^{-delta N}(1+N log L)^Q` should read `N_c=(Q/delta-1)/log L`; the continuous maximum `e^delta(Q/(e delta))^Q` and all conclusions are unchanged (the seed checker already used the correct formula). Example `L=2,Q=2,delta=1/2`: correct `N_c=3/log 2 ~=4.328` with integer argmax `4`, printed `3`.
- **Scope:** all results are finite probability-space/linear-algebraic theorems, exact rational counterexamples, or deterministic channel-model algebra. They are NOT actual 4D SU(2) Wilson theorems. Actual-Wilson `(I1)`, weighted density/operator-representative floor, `R_nu`-frame OPE with exact coincident `d_C<=5` subtraction, `(I2)`, `E`/Hypothesis 10.16, Ward/F3, Wightman reconstruction, and mass gap remain `OPEN`; Clay remains `OPEN`.
- **Constants:** uniform-3 `p=2` centered mixed norm squared `3/2`; lopsided `(9/10,1/10)` `p=2` squared `25/9`; binary depth-1 `C_min=1/2`; three-child `CP=9/25`, `q=3/20`, `C_min=1/3` (printed `3/20,1/16,4/5`); reverse-ratio `8/9`, `2/3`, product `4/3`; `N_c` example `3/log 2` versus `3`.
- **Files:** `REPORT.md`; `checks.py` (pure Python 3 standard library, deterministic, reads/writes no files); `checks.log` (**TOTAL PASS 1609 FAIL 0**).
- **One-line public summary:** Exact centered mixed weighted `L^1 -> L^p(w)` conditional-expectation norm, centered floor phase diagram, and sharp boundary errata for tower-floor, reverse-ratio, and extremal constants.
- **Opening -> result -> ledger change:** seed weighted/centered norm dictionary + tower-floor theorem + extremal formula -> exact centered mixed norm and phase diagram, explicit rational counterexamples to three printed/working formulas -> C14-L5 strengthened; finite/abstract only.

---

## 1. Centered mixed weighted `L^1 -> L^p(w)` norm (`PROVED`)

### 1.1 Setup

Let `(Omega,F,nu)` be finite, `G subset F` a sub-sigma-algebra with atoms `A in Atoms(G)`, masses `p_A=nu(A)>0`, `sum_A p_A=1`. Let `w: Omega -> [0,infinity)` be `G`-measurable with atom values `w_A`. For `1 <= p < infinity`, define

```
C^{0,mix}_{p,1}(w) := sup_{h: E_nu[h]=0, ||h||_1>0}
    ( int_Omega w |E_nu[h|G]|^p dnu )^{1/p} / ||h||_1 ,
```

and for `p=infinity` the pointwise version `sup ||w E_nu[h|G]||_infinity / ||h||_1`. Here "centered" means `E_nu[h]=0`. If `G` has a single atom, `E[h|G]=E[h]=0` for every centered `h`, so the operator is identically zero and `C^{0,mix}_{p,1}(w)=0` for every weight and every `p`; the formulas below assume `#Atoms(G) >= 2`.

### 1.2 Theorem 1 (exact constants)

Assume `#Atoms(G) >= 2`. Order the values `a_A := w_A p_A^{1-p}` for finite `p` (for `p=1`, `a_A=w_A`) as `a_(1) >= a_(2) >= ...`.

1. `p=1`: `C^{0,mix}_{1,1}(w) = (w_(1)+w_(2))/2`.
2. `1<p<infinity`: `(C^{0,mix}_{p,1}(w))^p = 2^{-p}(a_(1)+a_(2))`.
3. `p=infinity`: `C^{0,mix}_{infinity,1}(w) = (1/2) max_A w_A/p_A`.

Each bound is attained by a centered function supported on two `G`-atoms (for finite `p`, the two atoms maximizing `a_A`; for `p=infinity`, a maximizing atom and any other atom).

**Proof.** For `h` with `G`-conditional atom averages `g_A := E[h|G]|_A = m_A/p_A`, `m_A=int_A h dnu`, the centering constraint is `sum_A p_A g_A = sum_A m_A = 0`. On each atom,

```
|m_A| = | int_A h dnu | <= int_A |h| dnu,
```

so `||h||_1 >= sum_A |m_A| = sum_A p_A |g_A|`, with equality when `h` is constant on each atom with sign `sign(g_A)` (or 0 where `g_A=0`). Hence the supremum reduces to atom vectors `g in R^{Atoms}` with `sum_A p_A g_A=0`.

For such a vector, set `P={A:g_A>0}`, `N={A:g_A<0}`, `M := sum_{A in P} p_A g_A = -sum_{A in N} p_A g_A > 0`. Then `||h||_1 = 2M` at the minimal extension, and for finite `p` the output numerator is

```
int w |E[h|G]|^p dnu = sum_A p_A w_A |g_A|^p
  = M^p ( sum_{A in P} a_A alpha_A^p + sum_{A in N} a_A beta_A^p ),
```

where `alpha_A := p_A g_A/M >= 0` on `P`, `sum_{A in P} alpha_A=1`, and `beta_A := p_A |g_A|/M >= 0` on `N`, `sum_{A in N} beta_A=1`. Therefore

```
(C^{0,mix}_{p,1}(w))^p
  = 2^{-p} sup_{disjoint nonempty P,N} [ max_{alpha in simplex(P)} sum_{A in P} a_A alpha_A^p
                                         + max_{beta in simplex(N)} sum_{B in N} a_B beta_B^p ].
```

For `p>1`, `x |-> x^p` is convex on `[0,infinity)`, so a linear functional with nonnegative coefficients is maximized over a simplex at a vertex: `max_{alpha} sum a_A alpha_A^p = max_{A in P} a_A`; similarly on `N`. Choosing disjoint `P,N` to maximize the sum of their maxima gives precisely the two largest values `a_(1)+a_(2)` (take `P={A}`, `N={B}` for top two atoms). This proves (2). For `p=1` the function is linear, the same vertex argument gives `max_P a_A + max_N a_B` with `a_A=w_A`, proving (1). For `p=infinity`,

```
||w E[h|G]||_infinity / ||h||_1 = max_A w_A |g_A| / (2M).
```

Since `alpha_A = p_A |g_A|/M <= 1` when `A` is in the positive side (and analogously on the negative side), `w_A |g_A|/(2M) = w_A alpha_A/(2 p_A) <= w_A/(2 p_A)`, giving the upper bound `(1/2) max_A w_A/p_A`. Conversely take a maximizing atom `A` with `g_A=1/p_A` and any other atom `B` with `g_B=-1/p_B` (or any negative mass `M` on `B`): the vector is centered, `||h||_1=2`, and `||w g||_infinity = max(w_A/p_A, w_B/p_B)` up to scale, giving the stated bound. `q.e.d.`

### 1.3 Corollary 1 (centered mixed floor phase diagram; `PROVED`)

For `1<=p<infinity`, `C^{0,mix}_{p,1}(w)` is monotone in each `w_A` by its formula, so among weights with floor `w_A>=f` the minimum is attained at constant `w_A=f`. Put `p_min <= p_second` for the two smallest atom masses. Then a floor `w_A>=f` is admissible with `C^{0,mix}_{p,1}(w)<=C_0` iff:

- `p=1`: `f <= C_0` (no atom-mass penalty; the centered mixed `L^1 -> L^1` norm equals `f` on any partition);
- `1<p<infinity`:

```
f <= 2^p C_0^p / ( p_min^{1-p} + p_second^{1-p} )
   ~ 2^p C_0^p p_min^{p-1}      (p_min << p_second);
```

- `p=infinity`: `f <= 2 C_0 p_min`.

**Comparison with the uncentered seed theorem.** The uncentered `L^1 -> L^p(w)` norm has `(C^{un}_{p,1}(w))^p = max_A w_A p_A^{1-p}` for `1<=p<infinity` and `C^{un}_{infinity,1}(w)=max_A w_A/p_A`. At constant floor `f`, the ratio of centered to uncentered minimal constants is

```
C^{0,mix}/C^{un} = [ 2^{-p} ( 1 + (p_min/p_second)^{p-1} ) ]^{1/p}
                 in [1/2, 2^{1/p-1}]     (1<p<infinity),
```

equals `1` for `p=1`, and equals `1/2` for `p=infinity`. Thus centering buys at most a factor `2` in the operator constant (asymptotically `1/2` when the smallest atom dominates), not a floor-free regime for any finite `p>=1` when the input exponent is `L^1`. Note also that `p=1` has no centering gain in the mixed averaged norm, in contrast to the centered pointwise `L^1` constant's factor `2`: averaging the output `L^1` norm removes the pointwise spike advantage.

**Boundary cases.** (i) One atom: the centered operator is zero for every weight, so no positive floor can be inferred from a centered bound (it imposes no restriction on `w`). (ii) Zero weights allowed: formulas hold with `0` terms; if only one atom has positive weight, the second-largest `a_(2)=0` and the bound is still attained by balancing on a zero-weight atom. (iii) `p=infinity` uses the pointwise norm `||w E[h|G]||_infinity`, not the `p -> infinity` limit of `(int w|E|^p)^{1/p}` (which drops `w`); this matches the seed convention.

---

## 2. Tower-martingale floor constant: exact minimum and counterexamples (`PROVED` / `COUNTEREXAMPLE` / `ERRATUM`)

### 2.1 Exact theorem

Let `F_0 subset ... subset F_N` be a finite filtration, `p_j(A)=nu(A)` on atoms of `F_j`, and

```
q_{j,N}(A) = E_nu[p_N | F_j](A) = p_j(A) CP_{j,N}(A) = sum_{B in Atoms(F_N), B subset A} p_N(B)^2 / p_j(A).
```

Every nonnegative `nu`-martingale `(W_j)` with terminal bound `W_N <= C p_N` satisfies `W_j <= C q_{j,N}` pointwise (martingale floor theorem). Consequently, for a prescribed positive floor `f_j(A)`, a martingale with `W_j>=f_j` and `W_N<=C p_N` exists iff `C >= max_{0<=j<=N, A} f_j(A)/q_{j,N}(A)`. The construction is `W_j = C_min q_{j,N}` with `C_min := max_{j,A} f_j/q_{j,N}` (and `C_min=0`, `W=0` if all `f_j=0`). There is no `max(1,...)`: the terminal normalization only fixes the linear scale `W_N=C p_N`, not a lower bound `C>=1`.

### 2.2 Counterexample to the printed `max(1,...)`

The seed Theorem 1B prints `C_* = max(1, max_{j,A} f_j(A)/q_{j,N}(A))`; its own checker example reports `C_*=4/5<1`, already contradicting the `max(1,...)`. A minimal exact witness is the depth-1 binary split: `F_0` trivial atom mass `1`, `F_1` two atoms of mass `1/2`; `CP_{0,1}=2*(1/2)^2=1/2`, `q_{0,1}=1/2`. Take `f_0=1/4` and terminal floor `0`: `C_min=(1/4)/(1/2)=1/2`, attained by the martingale with terminal values `W_1(B)=C_min p_1(B)=1/4` on both terminal atoms and `W_0=E[W_1|F_0]=1/4` (unconditional mean `2*(1/2)(1/4)=1/4`). The printed `max(1,...)` gives `1`, not the exact minimum `1/2`. For every `C<1/2`, `W_0=E[W_1|F_0] <= C q_{0,1}=C/2<1/4`, so `1/2` is strictly minimal.

### 2.3 The three-child example arithmetic (`ERRATUM`)

The inherited three-child tower example has parent atom mass `p=5/12` and children masses `(1/6,1/6,1/12)` (summing to `5/12`). The true definitions give

```
CP = sum_B (p_B/p)^2 = ( (2/5)^2 + (2/5)^2 + (1/5)^2 ) = (4+4+1)/25 = 9/25,
q  = p * CP = sum_B p_B^2 / p = (1/16)/(5/12) = 3/20.
```

For floor `f=1/20`, the exact minimal constant is `C_min = (1/20)/(3/20) = 1/3`. The seed checker instead computed `CP = sum_B p_B^2 / p = 3/20` (missing one factor `p`), then `q = p*CP = 1/16`, giving the printed `CP=3/20, q=1/16, C=4/5`. The printed `CP` is actually the true `q`; the printed `q` is `sum_B p_B^2` (which is `p * q_true`, not `q_true`). All rational identities are exact in `checks.py` Section B.

---

## 3. Reverse-ratio audit of the prior-wave centered mixed quantity (`COUNTEREXAMPLE` / `AUDIT`)

The prior-wave working claim writes `M_q^q = 2^q/(a^{1-q}+(1-a)^{1-q})` from a subset-mass balance, calling it the centered mixed `L^1 -> L^q(w)` norm squared. In fact the quantity it computes is the **reverse ratio** `sup ||h||_1^q/||E[h|G]||_q^q` over two-valued subset-constant test functions on the unweighted partition: its checker tests `N^q/D_q == M_q^q` with `N=sum|m_A|=||h||_1` and `D_q^q=int|E[h|G]|^q`, i.e. `||h||_1^q/||E||_q^q`, not `||E||_q^q/||h||_1^q`.

**Uniform three atoms, `q=2`, `w=1`.** The reverse ratio over mean-zero `g` is maximized by spreading the two signs as evenly as possible: write `P=sum_{g>0}g`, `N=sum_{g<0}(-g)` (unweighted sums; on uniform atoms `p=1/3`), then `sum|g|=2P`, `sum g^2 >= P^2/k + P^2/(3-k)` for `k` positive atoms, so

```
||g||_1^2/||g||_2^2 = (1/3)(2P)^2/(sum g^2) <= (4/3) k(3-k)/3 <= 8/9,
```

attained at `g=(2/3,-1/3,-1/3)` (k=1 positive atom, two equal negative atoms). The seed formula gives `2^2/(3+3/2)=8/9`, matching this reverse maximum. But the operator norm of Theorem 1 is squared `3/2`, attained at the **two-atom** vector `g=(1,-1,0)`:

```
||g||_1=2/3,  int|g|^2=(1/3)(1+1)=2/3,  operator norm^2 = (2/3)/(4/9)=3/2.
```

The product is `(8/9)*(3/2)=4/3 != 1`: the two extrema are different vectors, so the reverse maximum is not even the reciprocal of the operator norm. The seed checker's own brute-force grid confirms `N^2/D_2^2 <= 8/9`; its inequality is true but bounds the reverse ratio, not the operator norm.

**Two atoms `(9/10,1/10)`, `q=2`, `w=1`.** The seed working note reports squared norm `9/25`. The exact operator norm squared from Theorem 1 is `2^{-2}(10+10/9)=25/9`; for `g=(1,-9)`, `||g||_1=9/5`, `int g^2=9`, so `||E||_2^2/||h||_1^2 = 9/(81/25)=25/9`. The reverse ratio is `9/25`; here two atoms force the same two-point extremizer, so the two quantities happen to be reciprocals.

**Verdict.** The prior-wave formula is not the centered mixed weighted `L^1 -> L^q(w)` operator norm; Theorem 1 supplies the exact operator norm and floor phase diagram. This is an `AUDIT`/`COUNTEREXAMPLE` to the working claim; no accepted campaign ledger result depends on the unsubmitted working note.

---

## 4. Minor erratum: continuous maximiser of `F(N)` (`ERRATUM`)

For `F(N)=L^{-delta N}(1+N log L)^Q` with `L>1`, `M=log L`,

```
d/dN log F(N) = -delta M + Q M/(1+NM),
```

so the unique continuous maximiser (for `Q>delta>0`) is `N_c=(Q/delta-1)/M=(Q/delta-1)/log L`, not the printed `Q/delta-1`. At the correct `N_c`, `1+N_c M=Q/delta` and `log F(N_c)=delta+Q log(Q/(e delta))`, giving the printed continuous maximum `e^delta(Q/(e delta))^Q`; the integer-maximiser statement and all asymptotic conclusions are unchanged. The seed checker used the corrected formula `(Q/delta-1)/M`; only the report text omitted `1/log L`. Example `L=2,Q=2,delta=1/2`: correct `N_c=3/log 2 ~=4.328`, integer argmax `4`; printed `3`.

---

## 5. Reproducibility and exact checks

Run from the repository root (pure Python 3 standard library; deterministic; no file reads/writes; no randomness):

```
python3 checks.py > checks.log 2>&1
```

`checks.log` records **TOTAL PASS 1609 FAIL 0**. Sections:

- **A (centered mixed norm):** exact formulas and two-atom extremizers over rational partitions/weights and `p in {1,2,3,4,infinity}`; explicit uniform-3 `3/2`, lopsided `25/9`, `p=1` top-two-weight values, `p=infinity` values; trivial one-atom zero boundary; rational-grid upper-bound checks; centering-gain ratio bounds `[2^{-p}, 2^{1-p}]` and floor thresholds at/below/above; all exact `Fraction`.
- **B (tower-floor constant):** binary depth-1 `C_min=1/2` versus `max(1,.)=1`; three-child true `CP=9/25`, `q=3/20`, `C_min=1/3` versus buggy `3/20, 1/16, 4/5`, conditional terminal mean recovery; balanced `m`-ary `q=m^{-N}` and `C_min=1/2` examples; exact `Fraction`.
- **C (reverse-ratio audit):** uniform-3 reverse maximum `8/9` vs support-2 reverse `2/3` vs operator `3/2`, product `4/3`; lopsided `9/25` vs `25/9`; brute-force reverse bound over mean-zero integer grid; exact `Fraction`.
- **D (extremal maximiser):** exact derivative zero at `(Q/delta-1)/M` in rational algebra; Decimal 60-digit illustration labelled `NUMERICAL` only (not a pass/fail predicate).

No external material is used as proof input; inputs are read-only prior campaign reports/checks. All results are finite/abstract probability or exact algebra; no actual-Wilson claim is made.

---

## 6. Exact labels and open leaves

- **PROVED (finite/abstract):** Theorem 1 centered mixed weighted `L^1 -> L^p(w)` norm and two-atom extremizers; Corollary 1 centered mixed floor phase diagram and exact centering gain; repaired tower-floor constant theorem `C_min=max f_j/q` (no `max(1,.)`).
- **COUNTEREXAMPLE / ERRATUM:** printed `max(1, max f/q)` in tower-floor Theorem 1B (binary witness `1/2<1`); three-child tower arithmetic (`CP=9/25, q=3/20, C=1/3` versus printed `3/20, 1/16, 4/5`); prior-wave reverse-ratio centered mixed quantity (uniform-3 `8/9` versus operator `3/2`, product `4/3`; lopsided `9/25` versus `25/9`); printed continuous maximiser missing `1/log L`.
- **OPEN:** actual 4D SU(2) Wilson `(I1)`/extended weighted density/operator-representative floor, `R_nu`-frame OPE with exact coincident `d_C<=5` subtraction, `(I2)`, `E`/Hypothesis 10.16, Ward/F3, scalar/frame Wightman reconstruction, mass gap, Clay problem.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
