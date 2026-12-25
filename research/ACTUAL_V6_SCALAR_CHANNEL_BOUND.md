# Actual weight-6 scalar dictionary and a sharpened first-order channel lower bound (`dim Hom_{B4}(S1,V6) >= 38`)

## Integrator card

- **Exact claims / labels:**
  1. `PROVED` (exact finite jet-polynomial algebra, mod-p certified): the actual weight-6 gauge-invariant local-polynomial dictionary `V_6` of Smith (`s05:def:dictionary`) contains at least **11 linearly independent parity-even scalar words** and **5 linearly independent parity-odd (pseudoscalar) words** of total weight 6. The 11 even words span a trivial `B4`-subrepresentation and the 5 odd words a `det`-subrepresentation of `V_6`.
  2. `PROVED` (exact 384-element character algebra + 1): with `S1 = Sym^1 R^4 (x) R^4 (x) V_4` (`dim 336`, `V_4 = Sym^2(Lambda^2 R^4)`), `Hom_{B4}(S1,1)=3` and `Hom_{B4}(S1,det)=1`; therefore the actual dictionary satisfies the rigorous two-sided bracket `38 <= dim Hom_{B4}(S1,V_6) <= 1373`. The previous actual lower bound was `3`; the ambient multiplicity `1373` is unchanged and is not the actual multiplicity.
  3. `PROVED` (control reproduction): `dim V_4=21`, `dim V_5=120`, `dim V6big=780`, `Hom_{B4}(S1,V6big)=1373`, `Hom_{B4}(R4(x)V_4,V6big)=0`, and the scalar word `C_6` evaluates to `6` on the explicit constant-curvature witness.
  4. `OPEN` (unchanged): the exact actual multiplicity `dim Hom_{B4}(S1,V_6)` (now bracketed by `[38,1373]`), the dynamical size/vanishing of the first-order `d_C=6` OPE channel, and all actual 4D SU(2) Wilson analytic inputs `(I1)`, `(H-OPE-ext)`, exact coincident subtraction, `(I2)`, `E`, Ward/F3, scalar Wightman reconstruction and mass gap.
- **Scope:** finite-dimensional representation theory of Smith's polynomial dictionary (`sec05.tex`, `s05:def:dictionary`, `s05:lem:low`) and exact finite character algebra of the 384-element signed permutation group `B4`. This is a result about the *actual* dictionary space `V_6`, not the ambient `V6big` and not a Wilson OPE theorem.
- **Constants:** module prime `p = 1000000007`; parity-even scalar rank `A_lb = 11`; parity-odd scalar rank `B_lb = 5`; `Hom_{B4}(S1,1)=3`; `Hom_{B4}(S1,det)=1`; lower bound `3*11 + 1*5 = 38`; ambient upper bound `1373`; order-zero selection `Hom_{B4}(R4(x)V_4,V6big)=0`; `C_6(F0)=6`.
- **Files:** `REPORT.md`, `CLAIM.md`, `checks.py`, `checks.log` (`TOTAL PASS 13 FAIL 0`, pure Python 3 standard library, deterministic, no file reads).
- **One-line public summary:** Evaluating Smith's actual weight-6 gauge-invariant dictionary as jet polynomials at the gauge slice `A(0)=0` proves at least 11 parity-even and 5 parity-odd scalar weight-6 words are independent, raising the rigorous lower bound on the actual first-order channel dimension `dim Hom_{B4}(Sym^1 R^4 (x) R^4 (x) V_4, V_6)` from `3` to `38` (ambient upper bound `1373`).
- **Opening exploited:** the report erratum repairing the ambient-to-quotient inference (`Hom(S1,V6big)=1373` does not imply anything about `V_6 = V6big/K`); the only accepted actual bound was `dim Hom_{B4}(S1,V_6) >= 3` via `Hom(S1,1)=3` and the single scalar word `C_6 = tr(F^3)`. The named open target was the actual dictionary `V_6` and its unknown first-order multiplicity.
- **Ledger item moved:** C14-L2 (actual B4 weight-6 selection/multiplicity; the actual lower bound improves `3 -> 38`, and the scalar sectors `A >= 11`, `B >= 5` are computed) and C14-L3 (the first-order `d_C=6` channel's actual map space has dimension at least 38, strengthening nonvanishing and constraining any hypothetical dynamical cancellation). Actual-Wilson analytic inputs remain `OPEN`.

---

## 1. Why this is an unoccupied attack

earlier report/earlier report proved that the ambient 780-dimensional weight-6 tensor space `V6big` has `Hom_{B4}(S1,V6big)=1373` but only the lower bound `Hom_{B4}(S1,V_6) >= 3` for the **actual** dictionary `V_6`, obtained by multiplying the three invariant functionals `S1 -> 1` by the single scalar word `C_6`. Because `B4` is finite, the surjection `V6big -> V_6` splits as a `B4`-representation, so `Hom(S1,V6) <= Hom(S1,V6big)=1373`, but the gap `[3,1373]` was untouched.

This note attacks the actual space directly. It does not restate the selection rule or repeat the channel power algebra; it computes the two scalar parity sectors of `V_6` from the definition and converts their dimensions into new actual `Hom` maps.

## 2. Exact jet-polynomial model of `V_6`

By `s05:def:dictionary`, an element of `V_6` is a function on smooth connections `A` of the form `O(A)(0)` built from covariant letters `D^k F` of total weight 6 with `su(2)`-invariant multilinear forms in the letters and Lorentz contractions. Gauge invariance lets us evaluate at `0` in the gauge slice `A_mu(0)=0`. In that slice the third jet of `A` at `0` consists of free coordinates

```
G_{a,mu,nu} = d_mu A_nu^a(0)                        (48 coordinates),
H_{a,alpha,mu,nu} = d_alpha d_mu A_nu^a(0),  H symmetric in (alpha,mu) (120),
T_{a,alpha,beta,mu,nu} = d_alpha d_beta d_mu A_nu^a(0), T symmetric in (alpha,beta,mu) (240),
```

408 variables in total (ids `0..47`, `48..167`, `168..407` in `checks.py`). Weight-6 letters at `0` are the exact polynomials

```
F^a_{mu,nu}                 = G_{a,mu,nu} - G_{a,nu,mu},
(DF)^a_{alpha,mu,nu}        = H_{a,alpha,mu,nu} - H_{a,alpha,nu,mu}       (Bianchi automatic),
(D^2F)^a_{alpha,beta,mu,nu} = T_{a,alpha,beta,mu,nu} - T_{a,alpha,beta,nu,mu}
                              + sum_{b,c} eps_{abc} G_{b,alpha,beta} F^c_{mu,nu},
```

where the last summand is the exact Ricci term `[d_alpha A_beta, F_{mu,nu}]` at `A(0)=0`. Products of lower-weight letters of total weight 6 cannot have a linear factor (there is no invariant linear form on `su(2)`), so every weight-6 element is a linear combination of the three letter-weight partitions

```
(2,2,2):  F_{mu,nu} F_{rho,sigma} F_{kappa,lambda}       with color eps^{abc},
(3,3):    (DF) (DF)                                       with color delta^{ab},
(2,4):    F (D^2F)                                        with color delta^{ab}.
```

For scalar (Lorentz-singlet) words, the O(4) invariant tensors are generated by `delta` and `eps_4`; parity-even contractions use three `delta` pairings of the six tensor slots, parity-odd contractions use one `eps_4` on four slots and one `delta` on the remaining two (two `eps_4`'s reduce to `delta`'s). `checks.py` generates every such contraction (perfect matchings and `eps` slot choices), sums over Lorentz components and color indices, expands exactly into integer coefficients of the 408 jet variables, and reduces modulo the prime `p = 1000000007`. Integer polynomial arithmetic is exact; the only modular step is rank computation.

## 3. Certified ranks and parity sectors

For each partition the numbers of nonzero contraction words (rows) and mod-p ranks after sparse elimination are:

| partition | nonzero words | even rows / rank | odd rows / rank |
|---|---:|---:|---:|
| `(2,2,2)=F^3` | 20 | 8 / **1** | 12 / **1** |
| `(3,3)=(DF)^2` | 24 | 15 / **9** | 9 / **2** |
| `(2,4)=F D^2F` | 23 | 10 / **2** | 13 / **3** |
| **combined** | 67 | **11** | **5** |

The combined parity-even rank is `A_lb = 11` and the combined parity-odd rank is `B_lb = 5`; the combined ranks are strictly smaller than the sums `1+9+2=12` and `1+2+3=6`, so there is one cross-partition identity in each parity sector. As an independent witness, `checks.py` also evaluates all 67 words at 20 deterministic integer jets and reduces the resulting `67 x 20` matrix; it returns the same ranks `(11,5)` (`PASS S4`).

**Rigorous rank direction.** For any integer matrix, `rank mod p <= rank over Q` (a nonzero `r x r` minor mod p has nonzero determinant over Q). Hence the ranks reported are **lower bounds** on the dimensions of the corresponding spaces of polynomial functions. In particular there exist at least 11 independent parity-even scalar words and at least 5 independent parity-odd scalar words in `V_6`. The mod-p computation can only under-count, never over-count; the equality to the independent evaluation witness is an additional cross-check.

**B4 representation content of the two scalar sectors.** Precomposition by `R in O(4)` acts on `V_6` and preserves the scalar subspace. Every parity-even scalar word (an even number of `eps_4` contractions) is invariant under all of `O(4)`, hence is `B4`-fixed. Every parity-odd scalar word is `SO(4)`-invariant and changes sign under an orientation-reversing element; on `B4` this is exactly the one-dimensional character `det(g)`. Therefore the parity-even scalar subspace is a trivial `B4`-representation of dimension at least `11`, and the parity-odd scalar subspace is a `det`-isotypic `B4`-representation of dimension at least `5`. Thus

```
V_6  contains  1^{oplus A}  oplus  det^{oplus B}    as B4-representations,   A >= 11, B >= 5.
```

## 4. Exact character algebra and the new lower bound

`B4` is the 384-element group of `4 x 4` signed permutation matrices. Let `p_k(g)=tr(g^k)`. In `checks.py` we evaluate the characters `chi_{V_4}=chi_{Sym^2 Lambda^2}`, `chi_{S1}=p_1^2 chi_{V_4}`, `chi_{V6big}`, the trivial character `1`, and `det(g) in {+1,-1}` over all 384 elements and compute exact rational inner products `(1/384) sum_g chi_1(g) chi_2(g)`:

| inner product | exact value |
|---|---:|
| `Hom_{B4}(S1, 1)` | **3** |
| `Hom_{B4}(S1, det)` | **1** |
| `Hom_{B4}(S1, V6big)` (ambient) | 1373 |
| `Hom_{B4}(R^4 (x) V_4, V6big)` (order-zero ambient) | 0 |

Since `V_6` contains `1^{oplus A} oplus det^{oplus B}`, the Hom functor gives a `B4`-equivariant injection

```
Hom_{B4}(S1, 1)^{oplus A}  oplus  Hom_{B4}(S1, det)^{oplus B}   hookrightarrow   Hom_{B4}(S1, V_6),
```

so

```
dim Hom_{B4}(S1, V_6)  >=  A * Hom_{B4}(S1,1) + B * Hom_{B4}(S1,det)  >=  11 * 3 + 5 * 1  =  38.
```

On the other side, `V6big -> V_6` is a surjective `B4`-equivariant map and `B4` is finite, so the sequence splits and composition with a splitting embeds `Hom_{B4}(S1,V_6)` into `Hom_{B4}(S1,V6big)`. Hence the ambient 1373 remains a valid upper bound:

```
3  <=  38  <=  dim Hom_{B4}(S1, V_6)  <=  1373.
```

The lower bound improves the accepted actual value `3` by a factor larger than 12 and shows the first-order weight-6 channel is not merely a one-word `C_6` artifact: the parity-odd scalar sector alone contributes a `det` channel (`Hom(S1,det)=1`), and the parity-even sector contributes at least 33 maps. A hypothetical dynamical cancellation of the first-order `d_C=6` channel would have to kill a `B4`-map space of dimension at least 38, not just the 3-dimensional trivial-channel subspace.

## 5. What this does and does not change

- **Changes:** C14-L2 actual lower bound `dim Hom_{B4}(S1,V_6)` from `3` to `38`, with certified scalar sectors `A >= 11`, `B >= 5`; C14-L3 first-order `d_C=6` channel actual multiplicity is at least 38 (ambient 1373 still only ambient). The channel-margin conclusion `sigma=1`, `kappa<1` under fixed `d_C<=5` subtraction is unchanged; the nonvanishing side is strengthened.
- **Does not change:** exact equality `dim Hom(S1,V_6)` (still OPEN in `[38,1373]`), the actual OPE coefficients/coincident subtraction for Wilson, `(I1)`/density floor, `(I2)`, `E`, Ward/F3, scalar Wightman reconstruction, mass gap. No actual 4D SU(2) Wilson theorem or counterexample is claimed; the computation is finite representation theory of the actual dictionary.

## 6. Reproducibility

Run from the repository root:

```
python3 the working archive report/checks.py
```

The script uses only the Python 3 standard library, reads no files, uses deterministic integer arithmetic and a fixed LCG for evaluation jets, and writes `checks.log` with `TOTAL PASS 13 FAIL 0` (checks B0-B5 character/ambient values, C1 `C_6(F0)=6`, S1-S6 candidate counts, ranks, evaluation witnesses and final bound). Section S2-S3 pin `A_lb=11`, `B_lb=5`; S4 cross-checks by evaluation; S5 prints `38`. Files: `the working archive report/{CLAIM.md,REPORT.md,checks.py,checks.log}`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
