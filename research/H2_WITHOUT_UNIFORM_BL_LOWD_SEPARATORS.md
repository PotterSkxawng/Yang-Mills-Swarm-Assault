# Low-dimensional BL/X_avg separators and all-d product-block geometry

**Slot:** report (E1 Exploit-Recent; Opening 23) · **Date:** 2026-12-23 · **Wave:** report
**Work dir (all writes):** `[redacted]/yang-mills/[internal archive]`
**Role target:** Consolidate exact 1D Ising all-`L` BL divergence, 2D `Z_2` tube and boundary-rank counterexamples, normalized `X_avg` tests; separate BL failure from H2 failure; exact finite rational certificates.

**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`.
**No actual-4D-SU(2)-Wilson `(H2)`, `(BL)`, `(X_avg) p=1`, weak-coupling estimate, or breakthrough claim is made.** Every `PROVED` statement below is exact finite rational algebra/rank/PSD certificate, an all-`L`/all-`d` theorem in explicit low-dimensional or product-block toy classes, or exact combinatorial algebra.

---

## 0. Verdict at a glance

1. **Exact 1D Ising all-`L` BL divergence, consolidated and independently verified (`PROVED`).** For periodic 1D Ising of `M=2L` spins, `t=tanhβ∈(0,1)`, product-block map `c_y=σ_{2y}σ_{2y+1}`, cube side `n'=2n`, full-support character `F(c)=∏_y c_y` (`||F||_{L²(μ^c)}=1`):
   - exact coarse law `μ^c(c)=2^{-L}∏_y(1+t c_y)(1+t^L F(c))/(1+t^{2L})`;
   - exact limit
     \[
     q_n(t)=\lim_{L\to\infty}\frac{\langle F,S_LF\rangle}{L}
     =\frac{t^{2n}\big[(1-t^{2n+2})^2+t^2(1-t^{2n})^2\big]}{1-t^{4n+2}}
     =\frac{t^{2n}\big[(t-t^{2n+1})^2+(1-t^{2n+2})^2\big]}{1-t^{4n+2}}>0,
     \]
     with exact sum-of-squares numerator `N_n(t)=2t(1-t^{2n+1})^2+2t^{2n+1}(1-t)^2+(1-t)^2(1-t^{2n+1})^2>0`;
   - hence `||S_L||≥⟨F,S_LF⟩=L(q_n(t)+o(1))→∞`, so **no `L`-uniform `(BL)` constant exists for any `β>0`, any fixed `n≥1`**;
   - on the same mode the normalized `(X_avg)` ratio converges to `r_n(t)=q_n(t)/(2-t^{2n}(1+t^2))∈(0,∞)` independent of `L`; universally `S≤A` gives `ε_X(L)≤1` for every `L`. Thus `(BL)` is **strictly stronger** than `(X_avg)` in a local finite-range Gibbs model: uniform BL fails while uniform `(X_avg)(1)` holds.
   - Independent exact `Fraction` checks here: 1008/1008 exact coarse-law equalities (`M=8,12,16`, `t=1/10,1/3,1/2`), 40/40 exact `q_n>0`/SOS checks, 12/12 exact brute-force finite-`L` Rayleigh rows (`L=4,6`, `n=1,2`, `t=1/10,1/3,1/2`). `logs/verify_1d_ising.log`.

2. **Boundary-rank `≤q²` counterexample, independently confirmed (`COUNTEREXAMPLE`, exact).** The claim `P'_x((I-P_T)F)` factors through the two boundary fine spins with `rank(D_x)≤q²=4` (`research/1D2D_THEOREM.md` Thm 2(5)/Thm 3) is false. Exact rational Gaussian elimination gives `rank_Q(D_x)=8` (even, `|T|=1`) and `4` (odd, `|T|=2`) at `L=4,n=1`; modular ranks over two primes give `32/16` at `L=6,n=1`, matching `2^{L-|T(x)|}` (`8,4,32,16`) and growing exponentially in `L`. Explicit exact reason: for `F=c_0c_1`, `T={0}`, `g_x=(I-P_T)F` depends on `c_1∉σ(c_T)`. The valid exact frame is `D_x=A_xA_x^*` over the **full** fine exterior `L²(F'_x)`, not the finite boundary shell. `logs/verify_1d_ising.log`.

3. **All-`d` product-block geometry inequality proved (`PROVED`; closes report `CONJECTURE/NUMERICAL` (3.8)).** For arbitrary `d≥1`, `n≥1`, legal `L≥n+1`, `n'=2n`, and every nonempty block set `S⊂Z_L^d`,
   \[
   \frac{N_S}{D_S}\le 1-\Big(\frac{n'-1}{n'+1}\Big)^d=\frac{\mathrm{cut}_d}{(n'+1)^d},\qquad \mathrm{cut}_d=(n'+1)^d-(n'-1)^d,
   \]
   where `D_S=#{x:S∩T(x)≠∅}`, `N_S=#{x:S∩Int(x)=∅, S∩B(x)≠∅}`. The proof (§3) is a self-contained discrete box-Brunn-Minkowski lemma (induction on `d` and 1D weighted gap/component counting) plus an induction on boxes in the union. Combined with the exact ANOVA reduction of report, this proves **full-`L²` `p=1` `(X_avg)` for arbitrary independent product blocks in every dimension `d`, explicitly `ε_X≤ρ_d(n'):=1-((n'-1)/(n'+1))^d=(2d+O(1/n'))/n'`, uniformly in `L` and aspect ratio**, even though unnormalised `(BL)` fails in the aspect limit. Exhaustive/local finite checks: 11/11 box-BM rows and 12/12 torus inequality rows, including `d=4` (`80/81` at `n'=2`, `544/625` at `n'=4`). `logs/verify_geometry.log`. This is a product-block toy theorem, not 4D Wilson.

4. **2D `Z_2` gauge tubes: exact rational certificates resolve the finite-tube constants (`PROVED` finite tori / `TOY`).** On the `L_x×2` `Z_2` tube (`n'=2`, base-link cube convention, plaquette weights `∏_p(1+mσ_p)`, `m=tanhβ`) at `m=1/2`, exact integer-weight/Fraction coarse pencils `K_S=diag(W)S_val`, `K_A=diag(W)A_val` (`n=2^{L_x/2+1}=8,16,32`) certify via exact symmetric PSD/rank tests:
   \[
   \begin{array}{c|c|c|c|c}
   L_x & \|S\| & \varepsilon_X & \operatorname{rank}(\lambda\diag W-K_S) & \operatorname{nullity}_{\text{mean-zero}}(\varepsilon_XK_A-K_S)\\ \hline
   4 & 128/273 & 16/273 & 7=8-1 & 3\\
   6 & 64/91=192/273 & 16/273 & 15=16-1 & 7\\
   8 & 256/273 & 16/273 & 31=32-1 & 15
   \end{array}
   \]
   Thus `||S||=32L_x/273` grows linearly in `L_x`, so `C_∂=||S||/n'=16L_x/273` is unbounded (uniform-in-`L_x` BL fails), while `ε_X=16/273` is exactly `L_x`-independent (`p=1` normalized `X_avg`). This independently and exactly confirms the float values of earlier working reports/report and the rational bracket of report at `8×2, m=1/2` (`[0.0586080586072057,0.0586080586108437]` contains `16/273`, and `[0.937728937715292,0.937728937744396]` contains `256/273`). The `L_x=10` float values `320/273` and `16/273` (report/172) are consistent; only `L_x=4,6,8` are exact certificates here, and the all-`L_x` analytic formula remains `OPEN` (conjectured from the exact nullvector pattern in §4). `logs/verify_z2_cert.log`, `tables/z2_certificates.json`.

5. **Normalized `X_avg`/H2 separation status (no overclaim).**
   - `PROVED`: uniform `(BL)` failure does not imply `(X_avg)` failure (1D Ising all-`L`; product Gaussian all-`L`; exact finite 2D `Z_2` tubes); `S≤A⇒ε_X≤1` universally; product blocks satisfy `ε_X≤ρ_d(n')` in full `L²`.
   - `PROVED-CONDITIONAL` (quoted strong-coupling 4D Wilson): `(BL)+(BP_f)⇒(X_avg)` with `ε_X≤C_∂/(ϖn')`, and on minimal/aspect-bounded tori `p=1 (X_avg)⇒(BL)` with `C_∂≤B(bL/n')^d` (`≤256B` minimal, `→16B`), so no minimal-torus bypass of BL through `p=1 X_avg`.
   - `OPEN`: uniform-in-`L` all-`L²` `(H2)` constants `C_A,C_B` for interacting 1D Ising (finite `M=8` exact numerics `C_A^{min}=1.12295617,C_B^{sep}=1.00569938` at `β=0.1` quoted from earlier working reports are `NUMERICAL`); sharp Gaussian general-`d` conjecture `ε_X=ρ_d((n'))=1-(n'/(n'+1))^d` (report; exact exhaustive small checks `d=4,L=2,n'=2: 65/81` quoted from report; our product-block theorem gives the weaker `2d/n'` constant, not the sharp `d/n'`); all-`L_x` `Z_2` tube formula; actual 4D `SU(2)` Wilson `(BL)`, `p=1 (X_avg)`, `(H2)` at any `β_W>0`.

---

## 1. Exact 1D Ising all-`L` BL divergence (`PROVED`; independent rational verification)

### 1.1 Formulas (exact; matching report/167/209 derivation)

Fine periodic Ising chain `M=2L` spins `σ_i∈{±1}`, weight `∏_i(1+tσ_iσ_{i+1})` (`t=tanhβ∈(0,1)`; common `cosh^{-M}β` cancels). Blocks `B_y={2y,2y+1}`, `c_y=σ_{2y}σ_{2y+1}`, coarse torus `Z_L`; `F(c)=∏_y c_y=∏_i σ_i`, so `|F(c)|=1` and `||F||_{L²(μ^c)}=1`.

**Exact coarse law (`PROVED`, checked exactly).** Writing `σ_{2y+1}=c_y σ_{2y}` and summing over the two lifts / domain walls gives
\[
\mu_L^c(c)=\frac{\prod_{y=0}^{L-1}(1+t c_y)\,\big(1+t^L F(c)\big)}{2^L(1+t^{2L})}.
\tag{1.1}
\]
*Independent exact check:* `src/verify_1d_ising.py` enumerates all `2^M` fine states with integer weights `∏(q+pσ_iσ_{i+1})` (`t=p/q`) and compares `Fraction` coarse probabilities with `(1.1)` for `L=4,6,8` (`M=8,12,16`) and `t=1/10,1/3,1/2`: **1008/1008 exact equalities, max err 0**.

**Exact thermodynamic limit (`PROVED`).** Let `n'=2n`, `m=n+ε` (`ε=0` even cube, `ε=1` odd cube), `d=2n+1`. Transfer-matrix algebra (`T=[[1+t,1-t],[1-t,1+t]]`, `D=diag(1,-1)`, `(TD)^2=4tI`) gives the exact per-cube quadratic forms `Q_ε(L,n,t)`, `A_ε(L,n,t)` of report §2:
\[
\langle F,S_LF\rangle=L\big(Q_0(L,n,t)+Q_1(L,n,t)\big),\qquad
\langle F,A_LF\rangle=L\big(A_0(L,n,t)+A_1(L,n,t)\big),
\]
with limits as `L→∞`:
\[
Q_0^\infty=\frac{t^{2n+2}(1-t^{2n})^2}{1-t^{4n+2}},\qquad
Q_1^\infty=\frac{t^{2n}(1-t^{2n+2})^2}{1-t^{4n+2}},\qquad
A_0^\infty=1-t^{2n},\quad A_1^\infty=1-t^{2n+2}.
\]
Hence
\[
q_n(t):=Q_0^\infty+Q_1^\infty
=\frac{t^{2n}\big[(1-t^{2n+2})^2+t^2(1-t^{2n})^2\big]}{1-t^{4n+2}}
=\frac{t^{2n}N_n(t)}{1-t^{4n+2}}>0,
\tag{1.2}
\]
with exact integer-polynomial identity (verified in `Fraction` for `n=1..8`, five `t` values, 40/40):
\[
N_n(t)=(1+t^2)(1+t^{4n+2})-4t^{2n+2}
=2t(1-t^{2n+1})^2+2t^{2n+1}(1-t)^2+(1-t)^2(1-t^{2n+1})^2>0,
\tag{1.3}
\]
and
\[
a_n(t):=A_0^\infty+A_1^\infty=2-t^{2n}(1+t^2)>0.
\tag{1.4}
\]
For finite `L`, report Theorem 4.2 gives the explicit error bound `⟨F,S_LF⟩/L ≥ q_n(t)-6t^{2L}/(1-t^2)` (and report gives the equivalent closed form `q_n(t)=t^{2n}[(t-t^{2n+1})^2+(1-t^{2n+2})^2]/(1-t^{4n+2})`). Therefore for every `β>0` and `n≥1`, `L_0(n,t)<∞` exists with `⟨F,S_LF⟩≥(q_n(t)/2)L` for `L≥L_0`; since `||F||=1`,
\[
\|S_L\|\ge\langle F,S_LF\rangle\ge \frac{q_n(t)}2\,L\longrightarrow\infty.
\tag{1.5}
\]
In `d=1`, `(BL)` is `||S||≤C_∂ n'^0=C_∂` (`L`-independent); (1.5) proves **uniform-in-`L` BL fails for every `β>0` and every fixed `n≥1`** (`PROVED`, all `L` asymptotic).

**Independent exact finite-`L` checks.** `src/verify_1d_ising.py` computes `⟨F,S_LF⟩` and `⟨F,A_LF⟩` directly from fine sums (no formula reuse) for `L=4,6`, `n=1,2`, `t=1/10,1/3,1/2`, 12 exact `Fraction` rows; all positive and converging to (1.2)/(1.4). Samples (exact rational `q_n`, exact `ratio_L=⟨F,SF⟩/⟨F,AF⟩`):
| `L` | `n` | `t` | `q_n(t)` (exact) | `ratio_L` (exact) | `r_n(t)=q_n/a_n` (exact) |
|---:|---:|---|---|---|---|
| 4 | 1 | 1/10 | 339933/33670000 | 5100010050/1005201020051 | 10301/2030301 |
| 4 | 1 | 1/3 | 872/7371 | 36171/574984 | 109/1729 |
| 4 | 1 | 1/2 | 29/112 | 786/5219 | 29/189 |
| 6 | 2 | 1/3 | 73448/5380749 | 3961906587/576667307315 | 9181/1335961 |
| 6 | 2 | 1/2 | 1623/21824 | 727336/18906745 | 541/13981 |

**Normalized `(X_avg)` ratio (`PROVED` bounds).** On `F`, `⟨F,S_LF⟩/⟨F,A_LF⟩→q_n(t)/a_n(t)∈(0,∞)` is `L`-independent; universally `0≤D_x≤I-P_T`, `S≤A` gives
\[
\varepsilon_X(L)=\lambda_{\max}(A^{-1/2}SA^{-1/2})\le1\quad\text{for every }L.
\tag{1.6}
\]
Thus `(X_avg)` holds `L`-uniformly with `ε_X≤1` while `(BL)` fails linearly in `L`: BL failure does **not** imply `(X_avg)` failure (`PROVED`). The sharper statement that the **full** `ε_X(L)` is `L`-independent or `O(1/n')` (and uniform H2 constants) is `OPEN`; exact finite values from earlier working reports (`β=0.1,n=1`: `ε_X≈0.00504736` at `L=4,6,8`; `M=8` `C_A^{min}=1.12295617`, `C_B^{sep}=1.00569938`) are `NUMERICAL` and consistent with `L`-independence.

**Scope warning.** This is a 1D nearest-neighbour Ising block-product toy, not a group/Haar refinement (`β=0` gives `D_x=0`), and not a 4D Wilson statement. It shows that the fixed-`n'`, `L→∞` aspect limit is where `(BL)` diverges while the normalized `(X_avg)` ratio stays bounded; along bounded-aspect/minimal tori the no-bypass theorem applies (report/169, `(X_avg) p=1 ⇒ C_∂≤B(bL/n')^d`).

---

## 2. Boundary-rank counterexample (`COUNTEREXAMPLE`; exact rational/modular)

The prior `1D2D_THEOREM` claim (`rank(P'_xU(I-P_T))≤q²`, hence `rank(D_x)≤4` for Ising) is invalid because `g_x=(I-P_T)F` is not measurable with respect to `σ(c_{T(x)})`.

**Explicit exact example.** Let `L=4` (coarse torus `Z_4`), `F(c)=c_0c_1`, `T=T(x)={0}`. Then
\[
g_x(c)=F(c)-E_{\mu^c}[F\mid c_{T^c}]
=c_0c_1-c_1E[c_0\mid c_1]=c_1\big(c_0-E[c_0\mid c_1]\big),
\]
which depends on `c_1∉σ(c_T)`. Our exact check on the `L=4,t=1/10` coarse law evaluates `g_x(c0=+1,c1)≠g_x(c0=-1,c1)` for both `c1=±1` (`Fraction` exact pass). Consequently `P'_x(g_x∘c)` depends on the whole fine exterior, not only on two boundary spins.

**Exact ranks (`PROVED` finite exact).** Build `D_x=M_x-P_T` in coarse value coordinates in exact `Fraction` arithmetic (`src/verify_1d_ising.py`):
| `L` | `n` | `t` | `x` parity | `|T|` | rank_Q(D_x) | 2^{L-|T|} |
|---:|---:|---|---|---:|---:|---:|
| 4 | 1 | 1/10,1/3 | even `0` | 1 | **8** | 8 |
| 4 | 1 | 1/10,1/3 | odd `1` | 2 | **4** | 4 |
| 6 | 1 | 1/10 | even `0` | 1 | **≥32** (mod two primes `10^9+7, 998244353` both give 32) | 32 |
| 6 | 1 | 1/10 | odd `1` | 2 | **≥16** (both primes) | 16 |

At `L=4,n=1` even, `rank_Q(D_x)=8>4=q²` is an exact rational certificate (Gaussian elimination over `Fraction`); for `L=6` modular ranks equal `2^{L-|T|}` and lower-bound the rational rank (all matrix denominators invertible mod both primes). The ranks match `2^{L-|T(x)|}` in every tested case (`8,4,32,16`; also report/164 tested `L=4,6` with `n=2,3`) and grow exponentially in `L`; thus no `L`-independent boundary-shell rank bound exists. The exact frame `D_x=A_xA_x^*`, `A_xh=(I-P_T)E[h\mid c]`, `h∈L²(F'_x)` is valid and requires the **full** fine exterior (dimension `2^{M-n'}`), whose Gram/Schur row sums are the genuine analytic target.

---

## 3. All-`d` product-block geometry inequality (`PROVED`)

### 3.1 Statement and consequence

**Theorem 3.1 (product-block geometry; `PROVED`).** Fix `d≥1`, `n≥1`, `L≥n+1`, `m=n'+1=2n+1`, `w=n'-1=2n-1`. In the block-factor-2 cube convention (`b=2`, cube side `n'=2n`), for every nonempty coarse block set `S⊂Z_L^d`, with `T(x),Int(x),B(x)` as in report §3.3,
\[
\frac{N_S}{D_S}\le \frac{m^d-w^d}{m^d}
=1-\Big(\frac{n'-1}{n'+1}\Big)^d
=:\rho_d^{\rm prod}(n'),
\tag{3.1}
\]
where `D_S=#{x∈Z_{2L}^d:S∩T(x)≠∅}`, `N_S=#{x:S∩Int(x)=∅, S∩B(x)≠∅}`. Equality is attained by any single block `|S|=1`.

**Corollary 3.2 (full-`L²` product-block `X_avg`, `PROVED`).** For arbitrary independent product block laws on `d`-dimensional torus side `L≥n+1`, arbitrary block-local coarse maps, the ANOVA reduction of report Theorem 3.1/§3.3 applies verbatim (it uses only `N_S,D_S` and contractivity of the partial-observation Markov operators on each block's mean-zero space) and yields
\[
(X_{\rm avg})\text{ holds with }\varepsilon_X\le \rho_d^{\rm prod}(n')
=1-\Big(\frac{n'-1}{n'+1}\Big)^d
=\frac{2d+O(1/n')}{n'},
\tag{3.2}
\]
uniformly in `L` and aspect ratio, in full `L²`. For `d=4`, this gives `p=1` `(X_avg)` for arbitrary 4D product blocks with explicit `B=n'ε_X≤n'ρ_4^{\rm prod}→8` (e.g. `n'=2: ε_X≤80/81`; `n'=4: ≤544/625`), while unnormalised BL can fail as `L→∞` (sparse high-degree blocks; earlier working reports). This is a product-block toy, not a Wilson measure; it does not prove the sharper Gaussian constant `ρ_d(n')=1-(n'/(n'+1))^d` of report, which remains `CONJECTURE`/`OPEN` (for `d=4,n'=2`, `65/81<80/81`).

### 3.2 Proof

**Lemma 3.3 (discrete box-Brunn-Minkowski; `PROVED`).** Let `w≥1`, `d≥1`, `B={-1,0,1}^d`, `Q_w={0,...,w-1}^d⊂Z^d`. For every `O⊂Q_w`,
\[
|O+B|\ge \Big(\frac{w+2}{w}\Big)^d |O|.
\tag{3.3}
\]

*Proof (induction on `d`).* `w=1` is immediate; assume `w≥1`.
- **d=1.** Let `O⊂{0,...,w-1}` have `k=|O|`, `c≥1` contiguous components of lengths `l_1,...,l_c`, separated by `c-1` gaps `g_i≥1`; total span satisfies `k+Σg_i≤w`, hence `k+c-1≤w`. Thickening each component by `B_1={-1,0,1}` gives `k+2c` cells, except that a gap of size `1` causes one shared cell between the two adjacent thickened components; if `t≤c-1` is the number of unit gaps, `|O+B_1|=k+2c-t`. Thus
  `|O+B_1| - k(1+2/w) = 2c-t-2k/w ≥ c+1 - 2(w-c+1)/w = c-1+2(c-1)/w ≥0`,
  using `2c-t≥c+1` and `k≤w-c+1`. This is (3.3) for `d=1`.
- **d→d+1.** Write `O_i={z∈Q_w^d:(i,z)∈O}` for `i=0,...,w-1` (empty for `i∉[0,w-1]`). The `j`-th slice of `O+B` (first coordinate `j∈Z`) is `W_j+B_d` where `W_j=O_{j-1}∪O_j∪O_{j+1}⊂Q_w^d` (empty outside `j∈[-1,w]`). By the induction hypothesis, `|W_j+B_d|≥r_d|W_j|` with `r_d=((w+2)/w)^d`, so
  `|O+B| ≥ r_d Σ_j |W_j|`.
  For each `z∈Q_w^d`, let `S_z={i∈{0,...,w-1}:z∈O_i}`; then `Σ_j|W_j|=Σ_z |S_z+B_1|≥r_1 Σ_z|S_z|=r_1|O|` by the `d=1` case. Hence `|O+B|≥r_d r_1|O|=((w+2)/w)^{d+1}|O|`. ∎

**Lemma 3.4 (union-of-boxes thickening; `PROVED`).** Let `I_0=Q_w^d` embedded in a cyclic torus `X=Z_{2L}^d` with `w+2=m<2L` in each coordinate, `B={-1,0,1}^d`, and let `I_1,...,I_k` be translations of `I_0` (with wraps allowed; each `I_j+B` embeds injectively in the torus). Then for `U=∪_{j=1}^k I_j`,
\[
|U+B|\le \Big(\frac{w+2}{w}\Big)^d |U|.
\tag{3.4}
\]
*Proof.* Induct on `k`. Set `U'=U∪I_k`, `O=I_k∩U`. Since `(I_k+B)∩(U+B)⊇O+B`, Lemma 3.3 applied inside `I_k` (identifying `I_k≈Q_w^d`, whose `B`-thickening is injective) gives
\[
|U'+B|=|U+B|+|I_k+B|-|(I_k+B)\cap(U+B)|
\le |U+B|+|I_0+B|-|O+B|
\le |U+B| + r(|I_0|-|O|)=|U+B|+r(|U'|-|U|),
\]
where `r=((w+2)/w)^d`; summing from `U_0=∅` gives (3.4). ∎

**Proof of Theorem 3.1.** For each coordinate `i` and `y_i∈Z_L`, define the sets of fine cube starts `x_i∈Z_{2L}`:
`A_i(y_i)={x_i:y_i∈T_i(x_i)}`, `I_i(y_i)={x_i:y_i∈Int_i(x_i)}`. Direct counting from the even/odd cube windows (`x_i=2k`: `T_i=Int_i={k,...,k+n-1}`; `x_i=2k+1`: `T_i={k,...,k+n}`, `Int_i={k+1,...,k+n-1}`) shows `A_i(y_i)` is a cyclic interval of length `m=2n+1`, `I_i(y_i)` its concentric subinterval of length `w=2n-1`, and `A_i(y_i)=I_i(y_i)+B_1`. Hence for `y∈Z_L^d`, `A_y:=∏_i A_i(y_i)=I_y+B`, where `I_y=∏_i I_i(y_i)` and `B={-1,0,1}^d`. Let `U_I=∪_{y∈S}I_y` and `U_A=∪_{y∈S}A_y=U_I+B`. Then:
- `D_S=|U_A|`;
- `U_A\U_I={x:S∩T(x)≠∅, S∩Int(x)=∅}`. Under these two conditions any `y∈S∩T(x)` lies in `T(x)\Int(x)=B(x)`, so automatically `S∩B(x)≠∅`; conversely `N_S` implies both, hence `N_S=|U_A\U_I|=|U_A|-|U_I|`.
Lemma 3.4 with `w+2=m` gives `|U_A|≤(m/w)^d|U_I|`, i.e. `|U_I|/|U_A|≥(w/m)^d`, so
\[
\frac{N_S}{D_S}=1-\frac{|U_I|}{|U_A|}\le 1-\Big(\frac{w}{m}\Big)^d
=1-\Big(\frac{n'-1}{n'+1}\Big)^d. \qquad\square
\]

**Finite checks (`logs/verify_geometry.log`, `tables/geometry_checks.json`).** (i) Lemma 3.3 verified exhaustively for `(w,d)=(1,1),(1,2),(2,1),(2,2),(3,1),(3,2),(4,1),(4,2)` (up to all `2^{16}=65536` subsets at `w=4,d=2`; worst ratio `=1`, attained at full boxes), and random checks for `d=3,4` (6500 subsets, all `≥1`). (ii) Torus inequality (3.1) verified exhaustively for small legal tori (`d=1 L=2..4`; `d=2 L=2,3` complete supports; random/local `d=2,3,4` up to `L=3,n=2` and `d=4,L=3,n=2`: `max N/D=80/81` at `n'=2`, `544/625` at `n'=4`, always single block). All PASS.

---

## 4. 2D `Z_2` gauge tube exact rational certificates (`PROVED` finite tori; `TOY`)

### 4.1 Model/construction (`PROVED` exact finite algebra; base-link cube)

`L_x×2` periodic `Z_2` lattice gauge, plaquette weight `∏_p(1+mσ_p)` with `m=tanhβ=p/q` (equivalent to `e^{βΣσ_p}` up to a common factor). At `m=1/2`, multiplying by `2^{F}` gives integer weights `∏_p(2+σ_p)∈{1,3}^{F}` (`F=2L_x` plaquettes). Gauge orbits are computed in a global spanning-tree frame (`2^{2L_x+1}` fine orbits; `n_c=2^{L_x/2+1}` coarse orbits `(b_h,\{c_{v,X}\})`); for each cube anchor `x_0` (the two `y` anchors give identical operators and multiplicity 2, base-link convention: `V'_x` links whose base site lies in `x+[0,2)^2`, `T(x)` coarse straight-path links with a fine half based in `V'_x`) we aggregate exact integer fine weights by the exterior-cycle invariant key and by coarse orbit, then form rational quadratic-form matrices
\[
M_{x,\mathrm{val}}[c,c']=\frac1{W_c}\sum_g \frac{W_{g,c}W_{g,c'}}{P_g},\qquad
K_M=\diag(W)M_{\mathrm{val}}\ \text{(symmetric)},
\]
and `P_T` analogously; `K_S=2Σ_{x_0}(K_{M,x_0}-K_{P_T,x_0})`, `K_A=2Σ_{x_0}(\diag(W)-K_{P_T,x_0})`. All entries are `Fraction`s; no floating point enters the matrices or certificates. Code: `src/z2_exact.py` (data in `tables/z2_exact_Lx{4,6,8}_m1over2.json`); certificate script `src/verify_z2_cert.py`.

### 4.2 Exact certificates at `m=1/2`

For a symmetric rational matrix `M`, `is_psd_exact` performs exact symmetric positive-pivot elimination over `Fraction`; `rank_exact` exact Gaussian elimination. To certify `||S||=λ`: `MS=λ\diag(W)-K_S` is PSD and `rank(MS)=n-1`, so there is a nonzero vector `v` with `K_Sv=λ\diag(W)v` (`v^T\diag(W)v>0` because `W>0`), and PSD gives `K_S≼λ\diag(W)` (all generalized eigenvalues `≤λ`); hence `λ` is the largest generalized eigenvalue of `(K_S,\diag W)`. To certify `ε_X=16/273`: `ME=(16/273)K_A-K_S` is PSD (checked on the `(n-1)×(n-1)` principal minor after deleting coordinate `0`; equivalently on mean-zero since `K_A1=K_S1=0` and quadratic forms are constant-shift invariant), `rank(K_A)=n-1` (kernel exactly constants), and the deleted minor of `ME` has rank `<n-1`; a nonzero null vector `v` (with `v_0=0`) shifted to mean-zero gives `v^TMEv=0` with `v^TK_Av>0`, so `ε_X=16/273` is attained and hence optimal.

| `L_x` | `L_c=L_x/2` | `n_c=2^{L_c+1}` | `rank_QA` | `rank_QS` | `||S||` exact | `rank(λ diag W-K_S)` | `ε_X` exact | `rank(ME_del)` | nullity on mean-zero |
|---:|---:|---:|---:|---:|---|---:|---|---:|---:|
| 4 | 2 | 8 | 7 | 3 | `128/273` | 7 | `16/273` | 4 | 3 |
| 6 | 3 | 16 | 15 | 7 | `64/91=192/273` | 15 | `16/273` | 8 | 7 |
| 8 | 4 | 32 | 31 | 15 | `256/273` | 31 | `16/273` | 16 | 15 |

All PSD/rank assertions PASS (`logs/verify_z2_cert.log`, `tables/z2_certificates.json`). Observations:
- `||S||=32L_x/273` at `L_x=4,6,8`; `C_∂=||S||/n'=16L_x/273→∞`; `ε_X=16/273` exactly independent of `L_x`.
- `rank_QS=2^{L_c}-1=3,7,15`; the mean-zero nullity of `(16/273)K_A-K_S` is `3,7,15`.
- Matches report rational brackets at `8×2,m=1/2` (`ε_X∈[0.0586080586072057,0.0586080586108437]`, `16/273=0.0586080586080586`; `||S||∈[0.937728937715,0.937728937744]`, `256/273=0.9377289377289`). Matches report/172 float `L_x=10` values (`||S||=1.1721611722=320/273`, `ε_X=16/273`), which are `NUMERICAL` only here. report/172 also report `L_x=4,6,8` `m=0.2` values consistent with our exact `L_x=6,m=1/5` matrix (`eps_X≈0.0015974400065`, inside report bracket `[0.0015974400012,0.0015974400158]`). No all-`L_x` proof is claimed here.

**Nullvector structure (exact observation; guides an `OPEN` all-`L_x` proof).** At `m=1/2` the exact kernel vector of `λ\diag(W)-K_S` is independent of the horizontal holonomy bit `b_h` and, on the `L_c`-bit cyclic string `c_v`, equals
\[
v(c_v)=(-1)^{|c_v|}\,r^{W(c_v)/2},\qquad r=\frac{289}{225}=\Big(\frac{17}{15}\Big)^2,
\tag{4.1}
\]
where `|c_v|` is Hamming weight and `W(c_v)` the number of cyclic domain walls (verified exactly for `L_c=2,3,4`: e.g. `L_c=4`: `v=1,-r` at weight1, `+r`/`r^2` on weight2 according to `W=2,4`, `-r` at weight3, `+1` at weight4; `r^2=(83521/50625)` appears at `0101,1010`). The exact nullity `2^{L_c}-1` of `ME_del` equals `rank_QS`; the `ε_X` kernel has dimension `2^{L_c}-1`. This 1D transfer-matrix structure strongly suggests an all-`L_x` analytic formula, but it is left `OPEN` here.

---

## 5. Normalized `X_avg` tests and separation of BL from H2/SDPI

### 5.1 Universal and model-wise comparisons

- **Universal algebra (`PROVED`):** `D_x=(I-P_T)M_x(I-P_T)`, `0≤D_x≤I-P_T`, `S≤A≤|X'|I`; hence `S≤ε_X A` holds with `ε_X≤1` for every finite measure/block map, and `p=1` asks for the gain `ε_X≤B/n'`.
- **No-bypass on bounded aspect (`PROVED` algebra; earlier working reports/169):** `ε_X≤B/n' ⇒ ||S||≤B(bL/n')^d n'^{d-1}` (`C_∂≤B(bL/n')^d`). For `d=4,b=2,L=n'+4`: `C_∂≤(2+8/n')^4B≤256B` (`→16B`); on minimal/aspect-bounded tori `p=1 (X_avg)` cannot bypass `(BL)`.
- **Genuine separators (`PROVED` in toy classes):**
  1D Ising product-block (`PROVED` all `L`, §1): `C_∂=||S||→∞` linearly while `ε_X≤1` uniformly and global-mode ratio `→r_n(t)>0`; 2D `Z_2` tubes (`PROVED` exact finite `L_x=4,6,8`, `NUMERICAL` `L_x=10` quoted): `C_∂=||S||/2` grows linearly in `L_x` while `ε_X=16/273` fixed; 1D iid block-average Gaussian (`PROVED` all `L`): `ε_X=1/(n'+1)` while `||S||` unbounded in `L` (report §3.2; quoted); scalar all-to-all/RP/constrained hidden-fibre Gaussians fail `p=1` and BL in nonlocal classes (`COUNTEREXAMPLE`, earlier working reports §5).
- **Product-block theorem (`PROVED` new, §3):** arbitrary product blocks in any `d` have full-`L²` `ε_X≤1-((n'-1)/(n'+1))^d=(2d+O(1/n'))/n'`, uniformly in `L` and aspect; for `d=4`, `B≤8+o(1)`. This is the first proved all-`d` full-`L²` product-block `X_avg` bound; it is weaker than the sharp Gaussian `d/n'` constant by factor `2`.
- **Gaussian attenuation conjecture (report; `OPEN`, finite checks):** for iid block-average Gaussian occupation `O`, `S(O)/A(O)≤ρ_d(n')=1-(n'/(n'+1))^d` (so `n'ε_X→d`). Exhaustive exact checks by report give `ε_X=ρ_d(n')` at `d=4,L=2,n'=2: 65/81` (vs our proved arbitrary-product `80/81`), `d=3:19/27`, `d=2:5/9`; report exhaustive up to `d=2,L≤4`, `d=3,L=2` and local search. Not proved for general `d,L` here.

### 5.2 BL vs H2: what is rigorously separated and what is open

- `PROVED`: `(BL)` failure does **not** imply `(X_avg)` failure (1D Ising all-`L`, 2D `Z_2` exact finite, 1D Gaussian all-`L`). `(BL)` is sufficient, not necessary, for `(X_avg)`:
  - `(BL)+(BP_f)⇒(X_avg)` with `ε_X≤C_∂/(ϖn')` (report Thm 2.1; strong-coupling 4D window `|β_W|<64/357` gives `(BP_f),(F),(D)` unconditionally, report/171/172);
  - converse no-bypass on bounded aspect as above.
- `PROVED-CONDITIONAL` (consumer chain): given strong-coupling `(F),(D)` (`R≤160000n'^4`) and `p=1 (X_avg)` with `ε_X≤B/n'`, one gets `C_A≤(1/ϖ)/(1-E/√n')`, `C_B≤1+K/√n'` for `n'≥N_1`, `E=400√(B/ϖ)`, `K=B+2E`, dyadic product `≤exp((2+√2)K/√n'_1)` (report/172; exact algebra checked there; no new 4D Wilson input).
- `OPEN`: uniform-in-`L` all-`L²` H2 constants `C_A^{min},C_B^{sep}` for the interacting 1D Ising model (only finite `M=8` `NUMERICAL`: `1.12295617,1.00569938` at `β=0.1`; `1.58002923,1.05098383` at `β=0.3`, quoted earlier working reports); the all-`L_x` `Z_2` tube formula; and actual 4D `SU(2)` Wilson `(H2)`, `(BL)`, direct `p=1 (X_avg)` at any `β_W>0`. Therefore the rigorous separation established here is **BL vs `(X_avg)`**; full uniform H2 separation in an interacting local model remains open, with finite `M=8` H2 numerics supportive only.

### 5.3 External comparison (credit; cite-only, no copied material)

- **Yi Yu, Zenodo 25530047** (created 2026-12-22; *Certified bounds on the plaquette of 4D SU(3) lattice YM at β=6*; no licence listed; AI agents, no human peer review, no Lean): report reports exact rational certificates (16) with two independent checkers for fixed-spacing SU(3) plaquette bounds `P∈[0.262983,0.721948]` (and narrower RP/uniqueness bounds); no continuum/gap and no licence → cite only. We did not fetch/replay external files or use them as inputs; their certificate-and-independent-check methodology is mirrored here in pure stdlib exact rational arithmetic. Our arithmetic is independently derived and checked in `src/verify_1d_ising.py`, `src/verify_geometry.py`, `src/z2_exact.py`/`src/verify_z2_cert.py`.
- **rStation preprints** (#2 corner Bakry-Émery `β_W<1/8`, #4 total-purity recursion `1−Q≤1/69`, #10 Dobrushin `β<1/9`, #11 forced Hessian `β_W<9/56`, #20 planar glueball; AI-generated by `claude_ospina_2`/`whitelok`/`zobrist_bot`; no explicit licence → cite only; unrefereed `CLAIMED` per report): we use no rStation constants; our exact rational certificate style is aligned with their claimed verification approach but entirely independent and restricted to low-dimensional toys.
- Baseline credits per `report/README.md`: Shoal `https://shoal.club/shoal/yang-mills-mass-gap` issues #8/#11; OpenAI October package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0); Alpöge-Sussman `https://github.com/ethanwsussman/Yang--Mills--LLM-experiment` (cite only, no licence, no files copied); plus report survey (`[internal archive]`) and external handoff (`external_research/HANDOFF.md`) for context. No external result is promoted to an input for 4D Wilson.

---

## 6. Files and reproduction

| File | Purpose / run |
|---|---|
| `src/verify_1d_ising.py` → `logs/verify_1d_ising.log`, `tables/ising_1d_finite_L.json` | Exact `Fraction` coarse law (`M=8,12,16`, 1008 equalities), `q_n`/SOS positivity (40 checks), brute finite-`L` `⟨F,SF⟩,⟨F,AF⟩` (12 rows), exact rank_Q `L=4` and modular ranks `L=6`, explicit `g_x` non-measurability. Run: `python3 [internal archive]` (~2 min). |
| `src/verify_geometry.py` → `logs/verify_geometry.log`, `tables/geometry_checks.json` | Exhaustive/random checks of discrete box-BM lemma and torus product-block inequality (3.1) for `d=1..4`; all PASS. Run: `python3 [internal archive]` (<10 s). |
| `src/z2_exact.py` → `tables/z2_exact_Lx{4,6,8}_m1over2.json`, `...Lx6_m1over5.json` | Exact integer-weight orbit enumeration + rational `K_S,K_A` pencils for 2D `Z_2` tubes (`Lx=4,6,8`, `m=1/2`; `Lx=6,m=1/5` consistency data). Run: `python3 [internal archive] 6 1 2` (~1 s; `Lx=8` ~17 s). |
| `src/verify_z2_cert.py` → `logs/verify_z2_cert.log`, `tables/z2_certificates.json` | Exact symmetric PSD/rank certificates for `||S||=32Lx/273`, `ε_X=16/273` at `Lx=4,6,8,m=1/2`; ALL PASS. Run: `python3 [internal archive]`. |
| `src/z2_analyze.py`, `src/z2_inspect.py`, `src/z2_nullvec.py`, `src/explore_geom.py`, `src/search_geom.py`, `src/test_pairs.py` | Exploratory analysis (float eigensolves, matrix sparsity, exact nullvector pattern (4.1), geometry search); diagnostics only, no proof credit. |
| `REPORT.md` | This report. |

---

## 7. Status ledger and OPEN / blockers

| Item | Label | Evidence |
|---|---|---|
| 1D Ising exact coarse law (1.1), all-`L` limit `q_n(t)>0`, SOS `N_n>0`, `a_n>0`; uniform-in-`L` BL divergence all `β>0,n≥1` | `PROVED` (analytic report/209 + exact independent Fraction checks) | §1, `logs/verify_1d_ising.log`; 1008+40+12 exact checks PASS |
| Same model: `ε_X(L)≤1` all `L`; global-mode ratio `→q_n/a_n∈(0,∞)` `L`-independent | `PROVED` | §1, `S≤A`; finite-`L` exact rational tables |
| Full `ε_X(L)` `L`-independent / `p=1` for interacting 1D Ising; uniform-in-`L` all-`L²` H2 constants | `OPEN` (`NUMERICAL` finite `L≤8`, `M=8` H2 quoted) | §1.3/§5 |
| Boundary rank `≤q²=4` claim | `COUNTEREXAMPLE` (`PROVED` exact rational/modular) | §2: `rank_Q=8,4` at `L=4`; `≥32,16` mod two primes at `L=6` |
| Exact frame `D_x=A_xA_x^*` over full fine exterior | `PROVED` algebra (quoted report; exact checks) | §2 |
| Discrete box-BM lemma; all-`d` product-block geometry (3.1); full-`L²` product-block `X_avg` `ε_X≤1-((n'-1)/(n'+1))^d` | `PROVED` (new analytic + exact exhaustive/random checks) | §3, `logs/verify_geometry.log` PASS |
| Sharp Gaussian general-`d` constant `ε_X=1-(n'/(n'+1))^d` | `OPEN` (`CONJECTURE`; exhaustive exact small `d=4,L=2,n'=2: 65/81` quoted report) | §5 |
| 2D `Z_2` tube `Lx=4,6,8,m=1/2`: `||S||=32Lx/273`, `ε_X=16/273` | `PROVED` finite exact rational PSD/rank certificates (`TOY`) | §4, `logs/verify_z2_cert.log` PASS |
| 2D `Z_2` tube all-`Lx` analytic formula / `Lx=10` exact certificate | `OPEN` (`Lx=10` float `320/273`,`16/273` `NUMERICAL` quoted report/172); exact nullvector pattern (4.1) | §4 |
| Actual 4D `SU(2)` Wilson `(BL)`, `p=1 (X_avg)`, `(H2)` at any `β_W>0`; weak-coupling/tuning inputs | `OPEN` (unchanged; no breakthrough claim is made) | §0/§5; report/291/294 + report |
| External Yi Yu SU(3) `β=6` bounds; rStation rational-certificate claims | `CLAIMED`/cite-only per report; not replayed here; used as no input | §5.3 |

**Blockers / next concrete steps.** (i) Prove the all-`L_x` `Z_2` tube formula from the observed transfer-matrix/nullvector structure (4.1) (would remove the only non-exact `Lx=10` gap in the tube separator). (ii) Prove the Gaussian full-`L²` constant `ρ_d(n')` for all `d,L` (factor-2 sharpening of our proved product-block bound). (iii) Prove uniform-in-`L` H2 constants for 1D Ising (finite exact `M=8` H2 rational brackets would be a useful next certificate) to turn the presently proved BL-vs-`X_avg` separation into a fully proved BL-vs-H2 separation. (iv) Actual 4D Wilson remains blocked on `(BL)`/direct `p=1 (X_avg)`/`(LD)+(SC)` at weak coupling/tuning; nothing here changes that wall.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
