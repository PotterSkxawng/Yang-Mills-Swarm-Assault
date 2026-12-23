# Adversarial audit of the SDPI Gram / cross-leakage / Cor. 102 closure

**Role:** report Campaign C12 red-team audit. Pure-stdlib reproducible checks: `checks.py` → `checks.log`, **108 PASS / 0 FAIL**.

## 1. Operator lemma survives audit (`PROVED`)

For `T=[[A,C],[C*,D]]≻0`, `S=A−CD^{-1}C*≻0`, `D_A=D−C*A^{-1}C≻0`, `T_A=P_v`, `T_B=diag(B_c,0)`, with
`α=‖D_A^{-1}‖`, `β_0=‖A^{-1/2}B_cA^{-1/2}‖`, `β=‖B_c^{1/2}S^{-1}B_c^{1/2}‖`, `κ=‖A^{-1/2}CD^{-1}C*A^{-1/2}‖=λ_max(M)` and `M=D^{-1/2}C*A^{-1}C D^{-1/2}`, one has `δ²≤αβκ` for arbitrary positive Hilbert blocks. The Woodbury proof is dimension-free; exact rational checks cover block inverses, `(T^{-1})_{vv}=D_A^{-1}`, Woodbury, and `δ²≤αβκ` on positive 4×4 blocks and diagonal multi-mode families.

**Erratum E1 (harmless).** The general identity is `β≤β_0/(1−κ)`, not equality. Exact 4×4 counterexample: `A=D=I_2`, `C=diag(1/2,3/5)`, `B_c=diag(1,1/10)` gives `α=25/16`, `κ=9/25`, `β_0=1`, `β=4/3 < 25/16=β_0/(1−κ)`. The closure uses only the inequality.

## 2. Sharpness of `C_B^*(n)` (`PROVED`)

For every admissible `n>K_1≥0`, `K_0≥0`, `u_0>0`, `m>0`, set `u=u_0+m`, `r=u/m`, `κ=K_1/n`, `β_0=1+K_0/n`. The scalar block `A=1`, `D=1/[u_0(1−κ)]`, `C=√(κD)`, `B_c=β_0` attains `α=u_0=u−m`, `κ=K_1/n`, `β_0=1+K_0/n`, with exact Gram frontier
`C_B^*(n)=(1+K_0/n)(1+rK_1/(n−K_1))`.
At `C_B=C_B^*(n)` the Gram matrix is PSD with determinant zero; for `C_B<C_B^*(n)` it fails. Hence report's `C_B^*` is sharp in the full hypothesis class, not only at one benchmark. Exact rational `Fraction` LDL certificates verify multiple parameter sets.

## 3. Exact sharp finite-`n` optimizer and threshold (`PROVED` characterization; high-precision constants)

For a dyadic tower `n_j=2^j n_0`, `κ_j=K_1/n_j`, `u_0=1+a`, `u=u_0+m`, the sharp closure is `C_{B,j}^*=(1+K_0/n_j)(1+rκ_j/(1−κ_j))`. With `c_j=u_0κ_j=u_0K_1/n_j` and coarsest BP constant `v_0=ϖ_0∈(0,1/2]`, the exact product `Γ(m)=∏_j C_{B,j}^*` satisfies
`d/dm log Ψ(m)=(1/m)[Σ_j c_j/(m+c_j) − m/(u_0+m)]`, whose bracket is strictly decreasing from `+∞` to `−1`; its unique root `m*` is the global optimum unless the cap boundary `M_0=1/v_0−u_0>0` cuts it (`m*≤M_0` ⇒ optimum `m=M_0`). At `v_0=1/2` this reproduces the leading branch with the exact `c_j=u_0K_1/n_j` (not the lossy `n_j−K_1` denominator).

The leading boundary threshold for general `v_0` is
`K_1^*(v_0)= n_0 v_0(1/v_0−u_0)²/(2u_0)`, reducing at `v_0=1/2` to `n_0(1−a)²/[4(1+a)]`. The exact dyadic threshold is the unique root of `Σ_j c_j/(M_0+c_j)=M_0 v_0`. At `(a=0,v_0=1/2)` and `x=K_1/n_0`, `Σ_j x/(2^j+x)=1/2` gives `x_*=0.29708689728187595…`, strictly above `1/4`; at `n_0=2`, `K_1=0.59417379456…` versus leading `0.5`. For `v_0=1/3,1/4` at `n_0=2`, exact thresholds are `1.68261248559…` and `2.92741720433…` versus leading `1.33333333333…` and `2.25`.

At benchmark `(K_0,K_1,n_0,a,v_0)=(0,1,2,0,1/2)`: `m*=1.40006362503…`, `u*=2.40006362503…`, `logΓ=1.88523238651…`, `ϖ=0.06324573187…`. report's leading value is `0.07573933483…` (not achievable as a certified lower bound), its rigorous tail bound is `0.02575447283…`; exact sharp / tail bound `=2.45571836…`.

## 4. Audit corrections to the full Cor. 102 propagation

- **E2 (quantifier gap).** Cor. 102 verbatim requires `(H1)` on an **infinite** set of tori `L_k` for each fixed `k`. Cor. 166 supplies `BP(n_0,1/2)` only for `L_{0,k}≤e^{2^k/(17k)}`, finitely many `L_k` per fixed `k`; it does not instantiate Cor. 102 literally. Repair: use Theorem 101 + repaired Theorem A′ on one diagonal torus per `k`, or separately assume infinite-set `(H1)`. Existence/nontriviality of the Def.-44 diagonal limit and observable regularity/AC are separate inputs not contained in `(M1)-(M4)`.
- **E3 (early levels).** `C_B^*(n)` needs `n>K_1`. If `n_0≤K_1`, early levels need finite `C_{B,j}` from the actual split inequality or must be absorbed after starting at `j_start`; reindexing multiplies `ℓ` by `2^{j_start}` and weakens the gap.
- **E4 (leading vs certified).** report's `0.0757393` is leading objective only; exact product gives `0.0632457`, above its rigorous `0.02575` tail bound. The exact finite-`n` threshold `0.29709…n_0` supersedes `n_0/4` as the true dyadic boundary threshold.

## 5. Final labels

Operator lemma and sharpness/optimizer characterizations `PROVED`; high-precision constants `NUMERICAL`; E1 equality claim `COUNTEREXAMPLE` (wording-only erratum); E2-E4 `ERRATUM`/`PROVED`; conditional Cor. 102 closure `PROVED-CONDITIONAL`; actual 4D SU(2) Wilson inputs `(M1)-(M4)`, `(H1)`/limit/regularity, and continuum mass gap `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
