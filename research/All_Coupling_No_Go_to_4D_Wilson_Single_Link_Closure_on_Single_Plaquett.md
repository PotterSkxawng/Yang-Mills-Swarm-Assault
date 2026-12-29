# All-Coupling No-Go to 4D Wilson Single-Link Closure on Single-Plaquette Form

## Integrator card

- **Claims and labels:** `PROVED` all-coupling finite-volume no-go / `COUNTEREXAMPLE` to the 4D Wilson single-link closure lemma on single-plaquette form, together with a certified exact computation (`PROVED`).
- **Scope:** actual 4D SU(2) Wilson lattice gauge theory on a finite periodic four-dimensional torus `Lambda_L=(Z/LZ)^4`, `L>=4`, after integrating out one link, for every real nonzero coupling `beta`. This is a local finite-torus theorem about the exact single-link marginal. It is not a continuum-limit, thermodynamic-limit, mass-gap, existence or Clay theorem, and it does not refute constructive renormalization-group routes that allow general non-Wilson interactions.
- **Exact constants:** `2(d-1)=6` incident plaquettes per link; six complementary `3`-link paths around the decimated link; `18=6*3` distinct star links; `6` distinguished links, one per path; every remaining plaquette contains at most `2` of them and omits at least `4`; `C_6(x)=2(G(6x)-6G(4x)+15G(2x))` with `x=beta/2`, `G=log F`, `F(y)=I_1(2y)/y`; `C_6(x)=320 x^6-3584 x^8+(163072/5)x^10+...`; sixth central finite difference `alt[6]=46080`; derivative numerator `360u^2`; `phi(u)=log(1+9u)-6log(1+4u)+15log(1+u)`; `R(x)=F(6x)F(2x)^15/F(4x)^6=exp(C_6(x)/2)`.
- **Files:** `checks.py` (pure Python 3 standard library, deterministic exact arithmetic, no file or network access), `checks_output.txt` (`SUMMARY PASS=25 FAIL=0`, including 14 rejected corrupted certificates), and this report.
- **One-line public summary:** A six-link central-flip finite difference annihilates every single-plaquette Wilson marginal, but equals a strictly positive Bessel-log cumulant for every real nonzero coupling, so exact single-link integration of 4D SU(2) Wilson never closes on single-plaquette form at any nonzero coupling, including `beta=1`.
- **Opening exploited:** the small-coupling single-link decimation no-go and its open finite-coupling range, the six-plaquette star-kernel connected cumulant `C_6`, and the 2D exact-decimation non-closure whose 4D finite-coupling version remained open.
- **Result and status change:** the 4D single-link Wilson closure lemma is refuted for every real `beta != 0`, not merely `0<|beta|<epsilon`; the obstruction is explicit `Delta log W_beta=C_6(x)>0`, and `beta=0` is the unique real coupling where closure holds. The actual 4D SU(2) Wilson continuum, mass gap and Clay problem remain `OPEN`.

---

## 1. Target lemma and verdict

**Bridge lemma (4D Wilson single-link closure on single-plaquette form).** On `Lambda_L=(Z/LZ)^4`, `L>=4`, with SU(2) link variables and actual Wilson weight

```
w_beta({U}) = exp( (beta/2) sum_P chi_{1/2}(U_P) ),
```

integrate out one link `g`. The closure lemma asserts that the marginal weight `W_beta` on the remaining links is again of single-plaquette Wilson form:

```
log W_beta({U}_{E\{g}}) = C(beta) + sum_{P not containing g} b_P(beta) chi_{1/2}(U_P)
```

for some real constant `C(beta)` and arbitrary real per-plaquette couplings `b_P(beta)`.

**Verdict.** The lemma is false for every real nonzero `beta` and every `L>=4`. The obstruction is a six-link central-flip finite difference `Delta` that annihilates every single-plaquette Wilson form identically, while on the actual marginal it equals `C_6(x)` (`x=beta/2`), which is strictly positive for every real `x != 0`. At `beta=1` (`x=1/2`), `C_6(1/2)=0.938652071895...>0`. At `beta=0` the marginal is product Haar and is single-plaquette Wilson form with zero couplings, so `beta=0` is the unique real coupling where closure holds.

---

## 2. Geometry and the six-link annihilator (Theorem 1)

Fix `g=U_mu(x0)`. It lies in `2(d-1)=6` elementary plaquettes (`d=4`). For each incident plaquette `p`, remove the occurrence of `g` from its boundary word; if `g` appears with sign `+1`, rotate the boundary word to start with `g`; if `g` appears with sign `-1`, use `chi(U)=chi(U^{-1})` and rotate the inverse word to start with `g`. Then

```
chi_{1/2}(U_p) = chi_{1/2}(g B_p),
```

where `B_p` is a product of exactly three remaining links. On `L>=4` the six sets of three links are pairwise disjoint: there are `18=6*3` distinct star links, none equal to `g` (checked on `L=4,5`; the local star around `g` has radius 1 and is identical for every `L>=4`).

Choose one distinguished link `ell_p` in each `B_p`. The six `ell_p` are distinct and each lies in exactly one path. Let `T_p` be the involution multiplying the link variable of `ell_p` by the central element `-I`, and define

```
Delta := prod_{p=1}^6 (T_p - I).
```

**Proposition 2.1 (`PROVED`).** `Delta` annihilates every function on the remaining links of the form

```
F({U}) = C + sum_{P not containing g} b_P chi_{1/2}(U_P)
```

with arbitrary real `C` and arbitrary real coefficients `b_P`.

**Proof.** Each `T_p-I` kills constants. Fix a remaining plaquette `P` not containing `g`. Its holonomy `U_P` uses the four link variables on `partial P`. Since `ell_1,...,ell_6` are six distinct links and `P` has only four links, `P` omits at least one `ell_p`. For such `p`, `T_p` changes a link variable not occurring in `U_P`, so `(T_p-I) chi_{1/2}(U_P)=0`; hence `Delta chi_{1/2}(U_P)=0`. Summing over `P` proves the claim. `square`

In fact the certificate shows every remaining plaquette contains at most `2` of the six distinguished links on `L=4,5` (intersection distribution `{0:1512, 1:6, 2:12}` at `L=4` and `{0:3726, 1:6, 2:12}` at `L=5`), so the annihilation margin is four omitted links, not merely one.

---

## 3. Exact evaluation of `Delta log W_beta` (Lemma 2)

Set `x=beta/2` and work on the background configuration with all remaining links identity except the flipped distinguished links. For `p in S subset {1,...,6}`, let `epsilon_p=-1` and otherwise `epsilon_p=+1`; then `B_p=epsilon_p I`. The marginal is

```
W_beta = exp( (beta/2) sum_{P not containing g} chi_{1/2}(U_P) ) * Z_g({B}),
Z_g({B}) = integral_{SU(2)} dg prod_{p=1}^6 exp( x chi_{1/2}(g B_p) ).
```

At `B_p=epsilon_p I`, using `chi_{1/2}(-U)=-chi_{1/2}(U)`,

```
Z_g(epsilon_1 I,...,epsilon_6 I) = integral dg exp( x (sum_p epsilon_p) chi_{1/2}(g) )
                                  = F( x sum_p epsilon_p ),
F(y) := integral_{SU(2)} dU exp(y chi_{1/2}(U)) = I_1(2y)/y = sum_{m>=0} y^{2m}/(m!(m+1)!).
```

Let `G(y):=log F(y)`. By Proposition 2.1 the explicit single-plaquette sum has zero `Delta`-difference, so on this background

```
Delta log W_beta = sum_{S subset [6]} (-1)^{6-|S|} G(x sum_p epsilon_p)
                 = sum_{k=0}^6 (-1)^k C(6,k) G((6-2k)x) =: C_6(x).
```

Since `(-1)^{6-k}=(-1)^k` and `G` is even,

```
C_6(x) = 2( G(6x) - 6 G(4x) + 15 G(2x) ).
```

Exact rational expansion gives

```
G(y) = y^2/2 - y^4/24 + y^6/144 - y^8/720 + 13 y^10/43200 - ...
C_6(x) = 320 x^6 - 3584 x^8 + (163072/5) x^10 + O(x^12).
```

The integer sixth difference `sum_k (-1)^k C(6,k)(6-2k)^6 = 46080 = 64*720` reproduces `C_6[6]=46080/144=320`.

---

## 4. All-coupling positivity (Lemma 3)

**Lemma 3 (`PROVED`).** `C_6(x)>0` for every real `x != 0`.

**Proof.** Use the Hadamard product for the modified Bessel function `I_1`: with `j_{1,n}>0` the positive zeros of `J_1`, `I_1(2t)=t prod_{n>=1}(1+4t^2/j_{1,n}^2)`. Set `alpha_n:=j_{1,n}/2`; then

```
F(t) = prod_{n>=1}(1+t^2/alpha_n^2),
G(t) = log F(t) = sum_{n>=1} log(1+t^2/alpha_n^2),
```

converging absolutely for every real `t` because `sum_n 1/alpha_n^2<infinity`. Let `t=2x` and

```
phi(u) := log(1+9u) - 6 log(1+4u) + 15 log(1+u),   u>=0.
```

Then, combining the three absolutely convergent sums term by term,

```
G(6x)-6G(4x)+15G(2x) = sum_{n>=1} phi(t^2/alpha_n^2).
```

Now `phi(0)=0` and exact polynomial algebra gives

```
phi'(u) = 9/(1+9u) - 24/(1+4u) + 15/(1+u)
        = [9(1+4u)(1+u) - 24(1+9u)(1+u) + 15(1+9u)(1+4u)] / [(1+9u)(1+4u)(1+u)]
        = 360 u^2 / [(1+9u)(1+4u)(1+u)] > 0    for every u>0.
```

Hence `phi(u)>0` for every `u>0`. For `x != 0`, every term `phi(t^2/alpha_n^2)` is strictly positive, so

```
C_6(x) = 2 sum_{n>=1} phi(t^2/alpha_n^2) > 0.   square
```

This is a global proof; the Taylor series of `C_6` at `0` has radius `j_{1,1}/12=0.319...` and would not by itself reach `x=1/2`.

---

## 5. All-coupling no-go (Theorem 4)

**Theorem 4 (`PROVED`; `COUNTEREXAMPLE` to the closure lemma).** Let `L>=4` and let `W_beta` be the exact marginal of the actual 4D SU(2) Wilson weight on `Lambda_L` after integrating out one link `g`. For every real `beta != 0` there do not exist a real `C(beta)` and real couplings `b_P(beta)` (`P` not containing `g`) such that

```
log W_beta = C(beta) + sum_{P not containing g} b_P(beta) chi_{1/2}(U_P)
```

on `G^{E\{g}}`.

**Proof.** If such `C,b_P` existed for some `beta != 0`, Proposition 2.1 would give `Delta(log W_beta)=0` identically. Lemma 2 gives `Delta log W_beta=C_6(beta/2)` on the central background, and Lemma 3 gives `C_6(beta/2)>0`. Contradiction. `square`

**What is refuted.** The local exact-RG closure step "integrating one link of actual 4D SU(2) Wilson preserves single-plaquette Wilson form with arbitrary per-plaquette couplings" is false at every nonzero real coupling, including the finite-coupling regime `beta~1`. **What is not refuted.** Existence of a continuum limit, mass gap, constructive RG with general multi-loop/multi-plaquette/non-Wilson actions, or any global thermodynamic statement. All remain `OPEN`.

---

## 6. Certified exact computation

`checks.py` is deterministic pure Python 3 standard library, reads no files, uses no network, and works in exact `Fraction` arithmetic except for a labelled decimal preview in the printed log. Running `python3 checks.py` prints `SUMMARY PASS=25 FAIL=0` (captured in `checks_output.txt`).

- **A (torus star combinatorics):** constructs the actual `L=4,5` periodic 4D tori and one link `g`; verifies `1536` plaquettes and `6` incident plaquettes at `L=4` (`1530` remaining), six three-link paths `B_p`, pairwise disjointness, `18` distinct links, six distinguished links each in exactly one path, and the intersection count with every remaining plaquette (maximum `2`).
- **B (exact rational series):** `F` from `1/(m!(m+1)!)` through degree `28`; `G=log F` from the exact recurrence `F'=G'F`; `C_6[d]=G[d]*alt[d]` with `alt[d]=sum_k (-1)^k C(6,k)(6-2k)^d`; checks evenness, vanishing through `x^4`, `C_6[6]=320`, `C_6[8]=-3584`, `C_6[10]=163072/5`, `alt[6]=46080`, and the mixed-difference identity term by term.
- **C (`phi` algebra):** exact rational Taylor coefficients `(-1)^(k+1)(9^k-6*4^k+15)/k` through degree `24`; coefficients `k=1,2` zero, `k=3` equals `120`, alternating sign with positive numerator for `k>=3`; `9^k-6*4^k+15>0` for `k=3..60`; exact polynomial numerator of `phi'` equals `[0,0,360]`.
- **D (rigorous Bessel intervals):** positive-term rational series for `F(y)` with explicit geometric tail bound until tail `<= lo*10^-30`; interval arithmetic for `R(x)=F(6x)F(2x)^15/F(4x)^6=exp(C_6(x)/2)`; exact certified inequality `R_lo>1` at `x=1/8,1/4,1/2,1,2` (`beta=1/4,1/2,1,2,4`), independently confirming `C_6>0` at `beta=1` and neighbors. Decimal previews from certified lower bounds: `C_6(1/8)~0.0010338`, `C_6(1/4)~0.0435688`, `C_6(1/2)~0.9386521`, `C_6(1)~8.3228560`, `C_6(2)~37.0346`.
- **E (verifier and corruption tests):** an independent verifier recomputes every load-bearing fact from definitions; `14` deliberately corrupted certificates (mutated combinatorics counts, series coefficients, `alt[6]`, `phi` coefficients, derivative numerator, and falsified `R` enclosures) are all rejected.

---

## 7. Relations and scope guards

- A previous small-coupling decimation theorem proved failure only for `0<|beta|<epsilon` by a six-link Fourier mode. The present report keeps the same bridge target but replaces the Fourier/Taylor argument with a six-link central-flip finite difference and proves failure at all real nonzero `beta`.
- A previous six-plaquette star-fusion computation studied the same scalar `C_6` in the star-argument variables at selected couplings. The new content here is the identification `Delta log W_beta=C_6(x)` with an actual single-plaquette-Wilson annihilator on the full remaining-link marginal, plus the all-coupling proof `C_6(x)>0` for every `x != 0` using the Bessel product.
- Only standard results are used: SU(2) character expansion/Schur orthogonality and the Hadamard product for `I_1`. No unlicensed external material is copied.
- Scope guard: every statement is a finite-volume actual 4D SU(2) Wilson local-marginal theorem. No continuum, thermodynamic, mass-gap, existence or Clay claim is made; all such targets remain `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
