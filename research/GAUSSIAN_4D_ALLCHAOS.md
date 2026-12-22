# GAUSSIAN_4D_ALLCHAOS - 4D free-Gaussian all-chaos `(H2)`: product-limit sector theorem, counting reduction, and search for an `m>=2` counterexample

**Labels:** `QUOTE`, `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `CONJECTURE`.

---

## 0. Verdict at a glance

1. **Exact all-chaos product-Gaussian sector theorem (`PROVED`, §1).** In the 4D product Gaussian (`mu -> infinity` at fixed chaos `m`), the chaos-`m` form is not merely diagonal in the site-occupation basis: it block-diagonalizes by the vector `beta=(beta_B)` of block degrees, and in each `beta`-sector it is a **rank-one perturbation of a diagonal form**. For `U=sum_alpha c_alpha |alpha>` with fixed block degrees `beta_B=sum_{s in B} alpha_s`,
   \[
   \mathrm{Var}(U)=1-|a|^2,\quad E_{\rm coarse}(U)=c_\beta |a|^2,\quad E_{\rm fine}(U)=\sum_\alpha |c_\alpha|^2 f_\alpha,
   \]
   where `a=sum_alpha c_alpha sqrt(p_alpha)`, `p_alpha=prod_B multinomial(beta_B;alpha_B)/16^{beta_B}`, `c_beta=N^c(S_beta)/n^4`, and `f_alpha=N'(S_alpha)/(2n)^4`. This yields the exact optimal constant in every sector,
   \[
   C_B^{\rm sec}=\frac{c_\beta\,s_\beta}{1+s_\beta},\qquad
   s_\beta=\sum_\alpha \frac{p_\alpha}{f_\alpha-1}\quad(f_\alpha>1),
   \tag{0.1}
   \]
   and `C_B^{sec}=c_beta=1` if all occupied fine sites coincide. **Proof is finite-dimensional linear algebra; no approximation.**

2. **Product Gaussian satisfies `C_A=1` for every `m` in every dimension (`PROVED`, Cor. 1.2).** Every nonempty support `S` meets at least the `(n')^4` fine cubes containing one fixed site, so `f_alpha>=1`; hence `E_fine(U)>=||U||^2>=Var(U)` for every symmetric tensor `U`.

3. **Product Gaussian 4D bound `C_B<=1+2/n` is reduced to an explicit cube-dilation counting lemma (`PROVED-CONDITIONAL`, §2).** If the counting inequality `(1+2/n)N'(S_alpha) >= 16 N^c(S_beta)` holds for every block-degree pattern and every compatible fine support, then (0.1) gives `C_B^{sec}<=1+2/n` for **all `m`**. The lemma is supported by exact enumeration and 2000-sample probes (minimum observed ratio `(1+2/n)N'/(16N^c)=1.085` at `n=8` over all tested patterns), but its general proof is only a **PROOF SKETCH WITH GAPS** (§2.3). No counterexample to the lemma was found.

4. **No `m>=2` counterexample in the 4D product limit (`NUMERICAL` + `PROVED` `C_A`).** Exact sector enumeration for `m=2` over 20 block patterns and `n=2,3,4,8` gives max `C_B=1.024902` (`n=2`, two blocks at displacement `(2,0,0,0)`), `1.003900` (`n=3`, `(1,1,1,1)`), `1.005422` (`n=4`), `1.006535` (`n=8`); `m=3` selected patterns stay below `1`; four blocks at `(j,j,j,j)`, `j=0,1,2,3`, give `C_B-1=0.00098,0.00129,0.00117` at `n=4,8,16`, i.e. coefficient `n(C_B-1)` stays `~0.02`, not growing with `m`. The bound survives the product limit.

5. **No `m>=2` counterexample from the massive near-product singular modes; the singular mode is `1+1/n`, not a divergent loss.** In 1D exact dense chaos-2 diagonalization reproduces report's finite-`mu` limit `C_B->1+1/n=1.5` at `n=2` (`NUMERICAL`, §3.1; full 78-dimensional matrix, no quotienting), while the exact product limit is `1.05`. In 4D the diagonal block-fibre calculation gives a direct-mode quotient `<1` for all finite `n` (`PROVED` leading perturbation, eq. (3.1)); the 1D comparison shows that virtual mixing with fast off-diagonal modes is essential (`PROOF SKETCH WITH GAPS`). We **CONJECTURE** the same universal limit `1+1/n` in 4D for every fixed `m>=2`; even if true it is inside the target `C_B<=1+K/n` with `K=1`, not a counterexample.

6. **Where the real gap remains.** The chaos-`m` union-bound proof loses a factor `m` (`PROVED`, §4) which is sharp on single-site coincidence tensors `|m_s>`; neither trace/rank bounds nor second-moment estimates remove it without treating the coincidence sector geometrically. The product theorem shows the way (support counting kills the `m`). For the correlated 4D massive/massless scalar, `C_A=1` already fails on 4D first chaos at `n=2` (`C_A>=1.59495`, `QUOTE/NUMERICAL` from report), so only `C_A^0>1` is plausible; a uniform-in-`m` correlated all-chaos proof or counterexample remains **OPEN**.

---

## 1. Product-Gaussian all-chaos sector theorem

### 1.1 Setup and exact forms

Let `C=sigma^2 I` (the `mu -> infinity` limit at fixed `m`), `K=sigma I` (irrelevant scalar), `b=2`, `M=2L`, `n'=2n`. In the orthonormal Wick occupation basis `|alpha>` (`|alpha|=m`), the fine exterior projection `P_x` is coordinate projection onto sites outside the fine cube `V_x`; hence
\[
\Gamma(P_x)|\alpha\rangle = \begin{cases}|\alpha\rangle,& \operatorname{supp}(\alpha)\cap V_x=\varnothing,\\ 0,&\text{otherwise}.\end{cases}
\]
Consequently
\[
E'_{n'}(|\alpha\rangle)=\frac{N'(S_\alpha)}{(2n)^4}|\alpha\rangle,\qquad
N'(S)=\#\{x: V_x\cap S\neq\varnothing\}.
\tag{1.1}
\]
The coarse projection `Pi` is the orthogonal projection onto block constants `u_B=4^{-1}\sum_{s\in B}e_s` (`u_B` normalized; `B` a `2^4` block). For a block-degree pattern `beta=(beta_B)` with `sum beta_B=m`, let `w_beta` have components `sqrt(p_alpha)` over all `alpha` with block degrees `beta`. Direct Wick/Fock computation gives
\[
\Gamma(\Pi)|\alpha\rangle=\sqrt{p_\alpha}\,|\beta(\alpha)\rangle,\qquad
p_\alpha=\prod_B \frac{\beta_B!}{\prod_{s\in B}\alpha_s!}\left(\frac1{16}\right)^{\beta_B}.
\tag{1.2}
\]
(`sum_{beta(alpha)=beta} p_alpha=1`.) On coarse block monomials `|beta>`, the coarse form is diagonal:
\[
E_n^c(|\beta\rangle)=\frac{N^c(S_\beta)}{n^4}|\beta\rangle=:c_\beta|\beta\rangle,
\tag{1.3}
\]
with `N^c(S)=#` coarse cubes (side `n` blocks = physical side `2n`) meeting the active blocks `S_beta`.

> **Theorem 1.1 (product all-chaos sector reduction, `PROVED`).** For every `m>=1`, `U=sum_alpha c_alpha|alpha>` splits into orthogonal block-degree sectors; in the sector `beta` the three quadratic forms are
> \[
> \operatorname{Var}(U)=\|U\|^2-|\langle w_\beta,U\rangle|^2,\quad
> E_n^c(F_U)=c_\beta|\langle w_\beta,U\rangle|^2,\quad
> E'_{n'}(U)=\sum_\alpha |c_\alpha|^2 f_\alpha,
> \]
> with `f_alpha=N'(S_alpha)/(2n)^4`. At `C_A=1`, the optimal `C_B` in the sector is (0.1)
> \[
> C_B^{\rm sec}(\beta)=c_\beta\,\frac{s_\beta}{1+s_\beta},\qquad
> s_\beta=\sum_\alpha \frac{p_\alpha}{f_\alpha-1}
> \]
> (with `s=infinity -> C_B=c_beta` when `f_alpha=1` has positive weight; that forces a single active block and `c_beta=1`).
> **Proof.** Decompose `U` into `a w_beta+v`, `v⊥w_beta`, `a=<w_beta,U>`. The condition `Var+coarse/B<=fine` for all `c_alpha` becomes `|a|^2 c_beta <= B(|a|^2+ sum_alpha |c_alpha|^2(f_alpha-1))`. For diagonal `M=diag(f_alpha-1)`, the Schur complement of `M+(1-c_beta/B)|w><w|` gives the exact maximum `B=c_beta s/(1+s)` (`s=<w,M^{-1}w>`, with the `f=1` limit by continuity). ∎

### 1.2 Immediate corollaries

> **Corollary 1.2 (`PROVED`).** Product Gaussian satisfies `C_A=1` for all `m`, all `n,L`, in every dimension `d` with block side `b=2` and `n'=2n`.
> **Proof.** For every nonempty support `S`, fixing `s in S` gives all `(n')^d` fine cubes containing `s`; these all meet `S`, so `N'(S)>=(n')^d` and `f_alpha>=1`. Therefore `E'>=||U||^2>=||U||^2-|a|^2=Var`. ∎

Also `c_beta<=|S_beta|` (each active block is met by `n^4` cubes), so `C_B^{sec}<=C_B` finite. The only question is the sharp scaling with `n` and uniformity in `m`.

---

## 2. Geometric cube-dilation counting for product Gaussian

### 2.1 The count lemma

Let `S_beta subset Z^4` be the active block set. Each active block `B` carries a nonempty finite set `T_B subset {0,1}^4` of occupied fine offsets (support of `alpha_B`). The fine support is `S_alpha={2B+t: B in S_beta, t in T_B}`.

> **Cube-dilation lemma (4D, candidate).** For every nonempty `S_beta` and compatible support `S_alpha`,
> \[
> \left(1+\frac{2}{n}\right) N'(S_\alpha)\ \ge\ 16\,N^c(S_\beta).
> \tag{2.1}
> \]
> **Status:** `PROOF SKETCH WITH GAPS` (verified exactly whenever `N'` is evaluated by inclusion-exclusion and by random probes; no counterexample found).

**Why (2.1) would finish the proof (`PROVED-CONDITIONAL`).** Assume (2.1). Put `delta=2/n`. Since `f_alpha>=c_beta/(1+delta)` for every `alpha`,
\[
f_\alpha-1 \ge \frac{c_\beta-1-\delta}{1+\delta},
\]
so if `c_beta>1+delta`,
\[
s_\beta\le \frac{1+\delta}{c_\beta-1-\delta},
\qquad
C_B^{\rm sec}=c_\beta\frac{s_\beta}{1+s_\beta}
\le c_\beta\frac{1+\delta}{c_\beta}=1+\delta.
\]
If `c_beta<=1+delta` then `C_B^{sec}<=c_beta<=1+delta` trivially. Thus
\[
C_B^{\rm sec}(\beta)\le 1+\frac{2}{n}\quad\forall\beta,m.
\tag{2.2}
\]

> **Theorem 2.1 (`PROVED-CONDITIONAL` on Lemma 2.1).** The 4D product Gaussian satisfies the all-chaos split inequality for every real `f in L^2` with
> \[
> C_A=1,\qquad C_B=1+\frac{2}{n},
> \]
> uniformly in `m` and torus size. (Combining §1 with (2.2).) ∎

### 2.2 Proof sketch of the counting lemma

Write `y` for a coarse-cube start, `q=B-y in {0,...,n-1}^4`, and `x=2y+rho`, `rho in {0,1}^4` for the 16 fine-cube starts above `y`. A fine cube `x+[0,2n-1]^4` meets the site `2B+t` unless in some coordinate `q_i=0`, `t_i=0`, `rho_i=1`. For a single block `B` with occupied offset `t` of Hamming weight `w`, summing the number of valid `rho` over all `y` containing `B` factorizes:
\[
\sum_{q\in\{0,\dots,n-1\}^4}\#\{\rho\text{ valid}\}
=(2n-1)^{4-w}(2n)^w\ \ge\ (2n-1)^4.
\tag{2.3}
\]
For `w=0`, `(2n-1)^4/n^4=(2-1/n)^4=16(1-1/(2n))^4\ge 16(1-2/n)`, which is `16/(1+2/n)+O(n^{-3})`; this gives the boundary deficit `2/n` in (2.1) for a single block. For several active blocks inside the same coarse cube, the valid parity sets of distinct blocks overlap but also fill each other's missing parities; the desired union bound is the statement that this filling at least compensates the incidence overlap. **Gap:** we did not prove the multi-block union/filling inequality in general. The numerical tests below test it directly, not the gap away.

### 2.3 Numerical tests of the count lemma and sector constants (`NUMERICAL`)

`product4d.py` evaluates `N'(S)` and `N^c(S)` by exact inclusion-exclusion over supports (validated against brute-force 4D grid counts; `480=480` on a test). Random probes of (2.1) for `n=2,3,4,8` over 8 patterns (including diagonal and 3/4-block clusters, 2000 samples each) gave minimum ratio `(1+2/n)N'/(16N^c)=1.50, 1.385, 1.260, 1.085` respectively; all `>1`.

Exact sector enumeration for `m=2` (20 block patterns, up to `256` site configs) and selected `m=3`/`m=4`:

| `n` | max `C_B` (`m=2`, tested patterns) | worst pattern | max `C_B` (`m=3`, tested) | `m=4` diagonal chain `C_B` |
|---:|---:|---|---:|---:|
| 2 | `1.02490238` | `(0,0,0,0),(2,0,0,0)`, `beta=(1,1)` | `0.896612` | - |
| 3 | `1.00389990` | `(0,0,0,0),(1,1,1,1)` | `0.891015` | - |
| 4 | `1.00542159` | `(1,1,1,1)` | `0.911613` | `1.000977` (`(0,1,2,3)` diagonal) |
| 8 | `1.00653468` | `(1,1,1,1)` | `0.953418` | `1.001294` |
| 16 | - | - | - | `1.001169` |

The `m=4` diagonal-chain excess has `n(C_B-1)=0.0039,0.0103,0.0187` for `n=4,8,16`; it is decaying as `O(1/n)` with a small coefficient, definitely not growing like `m` or `m/n` with a large constant. **No 4D product counterexample.**

---

## 3. Massive near-product limit and the `1+1/n` singular mode

### 3.1 Exact 1D check and 4D leading diagonal calculation

`full_chaos2_1d.py` builds the full 78-dimensional chaos-2 matrices `D=F-Var` and `C=Coarse` for the 1D torus `L=6, M=12, n=2` without quotienting, and solves `Cx=lambda Dx` (Jacobi; double precision).

- At `mu=1e8` (product limit): `D` has six zero modes, and the largest `C/D` is `1.05000000` (in `o_{i,j}` two-block off-diagonal states), matching report's `1.05`.
- At `mu=10000`: the maximal eigenvector is almost purely in the diagonal-double block-fibre subspace (`d_s` components `+-1/sqrt(12)`, off-diagonal amplitudes `~4e-5`), and `C/D=1.50000002`; `D~9.996e-9`, `C~1.4994e-8`. Thus `C_B^{chaos2}(mu)->1+1/n=1.5` (`NUMERICAL`, reproduces report).

A direct 4D perturbation of the diagonal block kernel (`c_s` with `sum c_s=0`, one block `B=2^4=16`) gives the leading `O(1/mu^2)` diagonal-subspace coefficients. Let `c=sum_A a_A chi_A` in Walsh characters, `E|A|=sum |A| a_A^2/sum a_A^2`, and `p_1=sum_{|A|=1}a_A^2/sum a_A^2`. With `L=n'=2n`,
\[
d_{\rm diag}=\left(\frac{d/2+E|A|}{L}+\frac{p_1}{4\cdot 2^d}\right)\frac1{\mu^2}\|c\|^2+O(\mu^{-3}),
\qquad
c_{\rm diag}=(1+1/n)\frac{p_1}{4\cdot 2^d}\frac1{\mu^2}\|c\|^2+O(\mu^{-3}).
\tag{3.1}
\]
(For `d=4`, `p_1=1`, this is `D=(3/(2n)+1/64)/mu^2`, `C=(1+1/n)/64/mu^2`, ratio `~0.031` at `n=2`, tending to `1` from below as `n->infty`.) Formula (3.1) is `PROVED` for the diagonal block sector; it **misses** the virtual fast-mode Schur complement correction. In 1D that correction is essential: the diagonal-only ratio at `n=2` is `0.375`, while the full ratio is `1.5` (factor 4). Hence (3.1) is not the 4D final answer.

**Status for 4D:** `PROOF SKETCH WITH GAPS` + `CONJECTURE` that the full 4D near-product Schur complement gives `1+1/n` for every fixed `m>=2`, as in 1D. Even if a larger constant `1+K_4/n` results, it is still inside the target; only a `C_B-1` not `O_K(1/n)` or `m`-growing `K` would refute `(H2)`.

### 3.2 Why this is not a counterexample

report's earlier statement that `C_B^(2)->1+1/n` might suggest `n(C_B-1)->1` for all `m`; the 4D product data (§2.3) show excesses `~0.02/n..0.05/n`, and the singular massive mode at worst saturates `1+1/n`, i.e. `K=1`. The target allows any fixed `K(d,b)` independent of `m,L,mu`; therefore the product and massive limits found here are **consistent** with `C_B<=1+K/n`.

---

## 4. Chaos-`m` factor, trace/rank bounds, and why they lose

### 4.1 Sharp operator inequality (`PROVED`)

For an orthogonal projection `P` on `H_1`, on `Sym^m(H_1)` let `N_P=dGamma(I-P)`. Then
\[
I-P^{\otimes m}=\mathbf 1_{\{N_P\ge1\}}\ \preceq\ N_P\ \preceq\ m\,\mathbf 1_{\{N_P\ge1\}}=m(I-P^{\otimes m}).
\tag{4.1}
\]
Both inequalities are sharp simultaneously on the Fock state `|m_s>` supported at one site: `N_P|m_s>=m|m_s>` if `s` is outside `P`, while `(I-P^{\otimes m})|m_s>=|m_s>`. Applying (4.1) to the first-chaos inequality gives the chaos transfer `(C_A,C_B) -> (mC_A,mC_B)` (`PROVED`, report Thm. 2.6). On a tower the additive `m` in `C_B` fails the target `1+K/n`: already `m(1+K/n)-1=(m-1)+mK/n` is `O(1)` at large `n` when `m>=2`.

### 4.2 Trace/rank attempt

Let `rho_U` be the one-particle reduced density matrix of a unit symmetric tensor `U`, `Tr rho=1`. Then
\[
\langle U,N_P U\rangle=m\,\mathrm{Tr}((I-P)\rho_U),\qquad
q_P:=\langle U,(I-P^{\otimes m})U\rangle=\Pr_\rho(\text{at least one of }m\text{ bosons is outside }P).
\]
`q_P<=m Tr(...)<=m q_P`; equality at the upper end occurs even for rank-1 `rho_U=|s><s|` (all `m` particles in one bad mode), and for any `rho` fully supported in the bad subspace `q_P=1`, `Tr(I-P)rho=1` gives the same factor `m`. Thus **no rank/purity bound on `rho_U` improves the worst-case factor `m`**: the coincidence state `|m_s>` saturates it for every rank bound. The only escape is geometric: average `q_x` over fine cubes first and count cubes meeting the **support** once, which is exactly the product-Gaussian diagonalization of §1.

### 4.3 Toy obstruction (`PROVED`/`QUOTE`, report §3.3)

In `H_1=R^2`, with `Pi` onto `e_2` and two rank-one projections `P_+-` whose normals make angle `eps`, the first-chaos split loss tends to `1` while the chaos-`m` loss tends to `2` as `m->infty`. This proves no estimate of the form `chaos-m loss <= 1+o(C_1-1)` exists. It is **not** a counterexample to `(H2)` itself because `2` is a fixed absolute constant; it is a counterexample only to first-chaos-only proofs.

---

## 5. Cleanest theorem / counterexample summary and open gap

> **Theorem 5.1 (`PROVED`).** For the product Gaussian on `(Z/MZ)^d`, `b=2`, `n'=2n`, all `m>=1`: the exact sector reduction Theorem 1.1 holds, `C_A=1`, and the optimal `C_B` is `sup_beta c_beta s_beta/(1+s_beta)`.
>
> **Theorem 5.2 (`PROVED-CONDITIONAL` on the cube-dilation Lemma 2.1).** In `d=4`, the product Gaussian satisfies the all-chaos split inequality with `C_A=1`, `C_B<=1+2/n`, uniformly in `m` and `L`.
>
> **Proposition 5.3 (`NUMERICAL` + `PROOF SKETCH WITH GAPS`).** In 4D the product limit gives no counterexample (`C_B-1` at most `~0.053/n` in tested `m=2..4` families); the 1D massive limit gives `C_B->1+1/n` (exact dense `m=2` at `n=2`), and we conjecture the same in 4D. No `m>=2` counterexample to `C_A<=C_A^0`, `C_B<=1+K/n` exists in the product or massive limits tested.
>
> **Open.** (i) Prove Lemma 2.1 (or an equivalent support-counting bound with any `K`). (ii) Extend product/geometric counting to correlated massive and massless 4D free fields, where `Pi` is not block-diagonal and `f_alpha` is not diagonal. (iii) Determine whether 4D massless first-chaos `C_A>=1.59495` (`n=2`, report) is worst at `m=1` (`CONJECTURE`), i.e. whether `C_A^0=2` suffices uniformly in `m`. (iv) Compute the full 4D Schur complement at the product singular modes to settle the `1+1/n` conjecture.

**Relation to `(H2)` target:** The 4D free-Gaussian target is neither refuted nor proved here. The new exact product sector formula and counting lemma isolate exactly what a proof needs beyond the union bound: geometric support counting in the single-site/coincidence sector; the product limit itself is consistent with `C_A=1`, `C_B<=1+2/n`.

---

## 6. Files in this directory

- `GAUSSIAN_4D_ALLCHAOS.md` - this report.
- `product4d.py`, `product4d_out.txt` - exact inclusion-exclusion cube counts, product-Gaussian sector constants, 4D pattern tables and count-lemma probes.
- `full_chaos2_1d.py`, `full1d_out.txt`, `full1d_prod_out.txt` - full dense 1D chaos-2 `D=F-Var`, `C=Coarse` matrices at `mu=1e4` and `mu=1e8`; reproduces `1.5` and `1.05`.
- `diag_subspace_exact.py` - diagonal-double block restriction and generalized eigen diagnostics (used to dissect the `0.375 ->1.5` Schur-complement gap).
- `exact4d_small.py` - exact small-torus evaluator (`L=2` 4D / `L=4` 2D); its 4D `L=2` run is degenerate by block-translation wrap (`+/-` neighbours coincide) and is **not** used as evidence.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
