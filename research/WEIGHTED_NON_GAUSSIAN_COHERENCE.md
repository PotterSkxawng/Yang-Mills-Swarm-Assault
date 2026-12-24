# Direct Fine-Space Weighted Coherence on Non-Gaussian Product Laws, a Finite-Alphabet Lemma L Counterexample, and Product-Haar Weighted Degeneracy

## Summary

This report certifies weighted coherence `(W)` on non-Gaussian finite-alphabet and finite non-abelian two-half product laws by exact evaluation on the raw fine probability space, rather than only through Gram or state-count formulas. The main findings are:

1. For symmetric iid two-half pure-point product laws, the weighted functional `(N,D,B)` depends on the law only through the effective edge weights `p_e`, the eigenvalues of the single-edge operator `A_e = T_e^* T_e` in `[0,1/2]`. The weighted formulas of the product-Gaussian testbed therefore carry over to all such product laws.
2. Direct fine-space computation over nine finite-alphabet models (`q=2,3,4,6,8`), including non-abelian `S_3` and `Q_8` commutator maps, reproduces the exact formulas for single edges, pairs, non-eigenfunction tables, and non-product tables: `522 PASS / 0 FAIL` with exact rational arithmetic.
3. The 8-edge vertex star for the two-bit sum model `c=a+b` (coarse law `(1/4,1/2,1/4)`, eigenfunction `h=(1,0,-1)`, eigenvalue `1/2`) gives exactly `R_coh=n'^3`, `L=2/(n'+8)`, and `R_w=2n'/(n'+8)` for `n'=4,6,8,10,12`. Thus Lemma L (`L<=1/n'`) fails at `n'=10` (`1/9>1/10`) and `K_W>=2` holds already for a finite-alphabet non-Gaussian product law; neither phenomenon is Gaussian-specific.
4. For product-Haar `S_3` and `Q_8` coarse maps `c=U_0 U_1`, the raw weighted functional has `N=D=0`, `B>0`, `A>0`, so `R_w=0` and `L=0`, not `0/0`. Exact SU(2) character-ring arithmetic is also certified.
5. Actual four-dimensional `SU(2)` Wilson coherence and weighted coherence remain open. No actual-Wilson theorem or counterexample is claimed here.

## Setting and weighted identities

Let `Phi_{e,0},Phi_{e,1}` be iid draws from a finite half law `pr` on `{0,...,q-1}` and `c_e=m(Phi_{e,0},Phi_{e,1})` with symmetric `m(a,b)=m(b,a)`. Let `nu(c)=sum_{m(a,b)=c} pr(a)pr(b)`. Define `(T h)(a)=E_b h(m(a,b))` and `A_e=T^*T` on `L^2(nu)`. For an eigenfunction `v` with `A_e v=mu v`, `mu in [0,1/2]`, the three functions `T^+v`, `T^-v`, and `v-T^+v-T^-v` are orthogonal with squared norms `mu||v||^2`, `mu||v||^2`, `(1-2mu)||v||^2`. Thus each eigenfunction generates an effective three-state symbol with `Pr(+)=Pr(-)=mu=:p_e` and `Pr(M)=1-2p_e`.

For a product eigenmode on support `S`, let `N_I` be the number of cube anchors containing both fine halves of at least one path and let `N(A,s)` count admissible anchors with cut set `A` and cut signs `s`. With `p_A=prod_{e in A} p_e`,

```
K_{(A,s),(B,t)}/||v||^2 = p_{A u B} 1[s=t on A n B] - p_A p_B,
N = sum_{s,t} N_s N_t K_{s,t},
D = sum_s N_s p_{A_s}(1-p_{A_s}),
B = N_I + sum_s N_s(1-p_{A_s}),
R_coh = N/D,   L = D/B,   R_w = N/(n'^2 B).
```

Moreover `B=n'^4 A(g)` for `A(g)=<g,QTQg>` with `T=n'^{-4} sum_x (I-P'_x)`, and `R_w=n'^2 ||C^* g||^2/A(g)` with `C^*g=-n'^{-4}sum_x w_x(g)`; the direct computations verify both identities exactly.

## Direct fine-space certificate

The companion script builds the full fine state space `q^{2k}` with exact probabilities, computes `P'_x Jg` by exact conditional averaging over inside halves, `Q` by exact conditional averaging over coarse tuples, and `w_x=(I-Q)P'_x Jg` for every cube anchor touching a half site. It accumulates `N=||sum_x w_x||^2`, `D=sum_x||w_x||^2`, and `B=sum_x(||g||^2-||P'_x Jg||^2)`. All arithmetic is exact rational (`Fraction`), deterministic, and reads no files.

Models certified (characteristic polynomial, symmetry, `0<=A_e<=(1/2)I` on mean-zero space, and eigenvectors): `fair2_sum` `{1/2,0}`; `bias23_sum` `{1/2,0}`; `bias23_or` `{1/4}`; `bias23_xor` `{1/10}`; `unif3_sum` `{1/2,1/6,0}`; `unif4_sum` `{1/2,1/6,1/12,0}`; `unif3_unord` `{1/2,1/2,0}`; `S3_comm` `{2/9}`; `Q8_comm` `{1/5}`. The script verifies exact `N,D,B,R_coh,R_w,L` for every positive eigenmode on single edges at `n'=2,3`, for collinear pairs on five models, and for non-eigenfunction and non-product coarse tables. Selected exact values:

- `fair2_sum`, collinear pair `mu=1/2`, `n'=2`: `R_coh=24/11`, `L=11/60`, `R_w=1/10`; `n'=3`: `R_coh=27=n'^3`, `L=1/10`, `R_w=3/10`.
- `bias23_xor`, `mu=1/10`, collinear `n'=2`: `R_coh/n'^3=1859/1899`, `L=1899/47900`, `R_w=1859/23950`.
- `unif3_sum`, `mu=1/6`, collinear `n'=2`: `R_coh/n'^3=371/395`, `L=395/6012`, `R_w=371/3006`.
- `S3_comm`, `mu=2/9`, single edge `n'=2`: `R_coh=40/7`, `L=28/207`, `R_w=40/207`; collinear `n'=2`: `R_coh/n'^3=143/161`, `L=2576/29565`, `R_w=4576/29565`.
- `Q8_comm`, `mu=1/5`, single edge `n'=2`: `R_coh=6`, `L=8/65`, `R_w=12/65`; collinear `n'=2`: `R_coh/n'^3=51/56`, `L=112/1425`, `R_w=68/475`.
- Non-eigenfunction single-edge tables `g=(3/5)h_1-(2/7)h_2` at `n'=2`: `unif3_sum` gives `R_coh=3200/4469`, `L=4469/20676`, `R_w=200/5169`; `unif4_sum` gives `R_coh=640/1423`, `L=1423/6252`, `R_w=40/1563`.
- Non-product table `g=(2/3)h(c_0)-(5/4)h(c_0)h(c_1)` on `fair2_sum` collinear pair: `n'=2` gives `R_coh=5400/3499`, `L=3499/17596`, `R_w=675/8798`; `n'=3` gives `R_coh=6075/353`, `L=353/3018`, `R_w=225/1006`.

All tested configurations satisfy `R_coh<=n'^3`, `R_w<=2`, and `L<=1/2`.

## Finite-alphabet star8 counterexample to Lemma L

In the `fair2_sum` model, `c=a+b` with iid uniform bits gives coarse law `(1/4,1/2,1/4)`. The mean-zero function `h=(1,0,-1)` satisfies `A_e h=(1/2)h` and `||h||^2=1/2`. Take the 8-edge vertex star (four outgoing and four incoming coarse edges at one vertex) and the product eigenfunction over all eight edges.

At `n'=2` the geometry has `N_I=47`, eight single-edge cut states of count `8` each, and one all-eight cut state of count `1`. Direct evaluation on all `2^16=65536` fine states matches the full Gram formula for all 9 states and gives exactly

```
N=8372479/16777216,  D=1048831/16777216,  B=20479/65536,
R_coh=8372479/1048831 (<8),  L=1048831/5242624,  R_w=8372479/20970496.
```

For every `n'>=4`, the geometry has exactly eight single-edge cut states each of count `n'^3`, with `N_I=n'^3(n'+4)`. Hence

```
D=2n'^3,  N=2n'^6,  B=n'^3(n'+8),  R_coh=n'^3,  L=2/(n'+8),  R_w=2n'/(n'+8).
```

| `n'` | `R_coh` | `L` | `n'L` | `R_w` |
|---:|---:|---:|---:|---:|
| 4 | 64 | 1/6 | 2/3 | 2/3 |
| 6 | 216 | 1/7 | 6/7 | 6/7 |
| 8 | 512 | 1/8 | 1 | 1 |
| 10 | 1000 | 1/9 | 10/9 | 10/9 |
| 12 | 1728 | 1/10 | 6/5 | 6/5 |

Therefore Lemma L (`L<=1/n'`) is false for every `n'>8` already in this two-bit non-Gaussian model: at `n'=10`, `L=1/9>1/10`. Also `R_w>1` for `n'>8`, and `R_w=2n'/(n'+8)<2` increases to `2` (`2-R_w=16/(n'+8)`). Thus the weighted lower bound `K_W>=2` (supremum, not attained) holds in the finite-alphabet product-law class, and the Lemma L failure is not specific to Gaussian laws.

## Product-Haar and SU(2) character checks

For `S_3` and `Q_8` product-Haar maps `c=U_0 U_1` with mean-zero `h=1_{id}-1/q`, direct fine-space evaluation at `n'=2,3` gives `N=D=0`, `B=n'^3(n'+1)||h||^2>0`, `A=B/n'^4>0`, `R_w=0`, and `L=0`. At `n'=2`, `S_3` has `B=10/3`, `A=5/24`; `Q_8` has `B=21/8`, `A=21/128`. Thus the weighted functional is well-defined and zero, unlike the unweighted ratio `0/0`.

For `SU(2)`, exact character-ring arithmetic is verified with `chi_j=U_{2j}(u)` and class-angle moments `E[u^{2k}]=Catalan_k/4^k`: orthonormality `E[chi_j chi_k]=delta_{jk}`, dimensions `chi_j(1)=2j+1`, and fusion `chi_a chi_b=sum_{c=|a-b|}^{a+b} chi_c` for spins up to `j=9/2` with `a+b<=9/2`. In the product-Haar `beta=0` baseline, `T_e=0` on mean-zero functions and the weighted functional has `R_w=0` with `B=n'^3(n'+1)||h||^2>0`. Actual `SU(2)` Wilson at positive coupling is not a product law and is outside this result.

## Scope and status

Every positive result here is an exact theorem or exact finite rational computation for symmetric iid two-half finite-alphabet product laws, finite non-abelian commutator/product models, or `SU(2)` character algebra. The weighted product-law functional lift is independently derived here; the same weighted product-law theorem is claimed in a companion lane. Actual four-dimensional `SU(2)` Wilson all-function all-order coherence `R_coh<=C n'^3`, weighted coherence `(W)`, seam/common-mode elimination, and the mass gap remain open. No actual-Wilson theorem, counterexample, or continuum claim is made.

The companion certificate script and its log contain the full deterministic `522 PASS / 0 FAIL` output and read no files.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
