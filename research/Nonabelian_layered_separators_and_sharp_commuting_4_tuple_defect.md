# report (Exploitation Reserve: Bridges/Lean/statement) - Nonabelian layered separators and the sharp commuting-4-tuple defect

**Slot:** report (Exploitation Reserve; campaign C22/C23, bridge/statement exploitation). **Workdir / all writes:** `working archive/report/` only (public candidate via `release-process/submit_public.py --wave report --slot report`; `public repository` untouched). **Date:** 2026-12-23.
**Canonical labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`.

---

## 0. Verdict at a glance

1. **Universal sharp nonabelian flat-defect theorem (`PROVED`, complete proof §1).** For every finite group `G`, `|G|=q≥2`, let `N_d(G)=|Hom(Z^d,G)|` be the number of pairwise commuting `d`-tuples (`N_4=#\{(g_1,g_2,g_3,g_4):g_ig_j=g_jg_i\}`). Then
   \[
   \boxed{\ \frac{N_4(G)}{|G|}\ge 8\ \text{ for all }G,\quad \frac{N_4(G)}{|G|}\ge 21\ \text{ for all nonabelian }G,\ }
   \tag{0.1}
   \]
   with equality `8` iff `G≅C_2`, and equality `21` iff `G≅S_3`. Consequently the flat-constraint Haar-refinement defect `D(G)=15\log(N_4(G)/|G|)` satisfies `D(G)≥45\log 2=31.191623…` for every finite `|G|≥2`, and `D(G)≥15\log 21=45.667837…` for every nonabelian finite `G`; both exceed `D_*=2/137=0.0145985…` by factors `≥2136` and `≥3128`. This proves the uniform bound that the emerging report `audit_constants.log` recorded numerically as "new nonabelian sharp `15 log 21`" / "universal whole finite `15 log 8`"; independent exact checks reproduce the census values for `C2,C3,S3,A4,S4,D4,D5,Q8,S3×C2` and verify every proof inequality (`checks.log` §§1-2, 109 PASS / 0 FAIL).
2. **Full-support nonabelian forward separator (`PROVED` theorem in `G`-gauge-invariant layered pure-link class; `COUNTEREXAMPLE` to `E+FVC+(H1)+RP ⇒ (H2)_diag` there).** Extends the finite-abelian full-support separator of report Thm 4B / report Thm B (and the singular nonabelian Theorem 4A) to **every finite group `G`, nonabelian included**. For each finite `G` (`q=|G|≥2`), each nontrivial irreducible complex representation `ρ` of dimension `d` with real class function `φ=Re χ_ρ/d` (so `|φ|≤1`, `E_Haar φ=0`, `c_ρ:=E_Haar φ²≥1/(2d²)>0`), each `m∈(0,1)`, each `b=2^k≥2`, and legal fine/coarse sides `M=bL_0`, `n'=bn_0` (`L_0≥2n_0+4`), there is an explicit `G`-gauge-invariant 4D layered pure-link measure `μ` with:
   - full support and strictly positive density `(1-m)^{|S|}≤dμ/dHaar≤(1+(q-1)m)^{|S|}` on spatial links (`|S|=(1-b^{-2})M^2`), density `1` on temporal links;
   - every contractible box of side `<M` is exactly product-Haar; `(c_b)_*μ` is product Haar, so `(H1)` `BP(n_0,1)` and all lower split steps `S(1,1)` hold;
   - temporal transfer is rank-one, `μ` is reflection-positive across time planes, all excited traces `θ_i≡0`, so `D≡0` and `E`, FVC hold on every box and torus;
   - an explicit global-winding class observable `f_4` (real, gauge-invariant, but not local) satisfies `E[f_4|c_b]=0`, `Var_μ(f_4)≥c_ρ m²`, `E^c_{n_0}(F_{f_4})=0`, and `E'^{4D}_{n'}(f_4)≤(1-b^{-2})^{-2}n_0/L_0`;
   - any split `S(n',n_0;C_A,C_B)` at the top scale forces
     \[
     C_A\ge (1-b^{-2})^2\,c_\rho\,m^2\,\frac{L_0}{n_0}.
     \tag{0.2}
     \]
     Along legal tori with fixed `n_0,m,b` and `L_0→∞`, `C_A→∞`; e.g. at `b=2,m=1/2`: `S_3` sign character gives `C_A≥9L_0/(64n_0)` (`L_0=1024,n_0=2`: `C_A≥72`), `S_3` standard or `Q_8` 2D gives `C_A≥9L_0/(256n_0)` (`≥18`), `A_4` 3D gives `C_A≥L_0/(64n_0)` (`≥8`), `Z_3` real `1D` gives `C_A≥9L_0/(128n_0)` (`≥36`). Hence `E+FVC+(H1)+RP` (even with full support, positive density, local product Haar) does **not** imply uniform `(H2)_diag` in any finite-group layered pure-link class; no singular-support or abelianness objection survives.
3. **Scope / status (`OPEN` actual Wilson).** Theorem 1 and Theorem 2 are pure-link finite-group/model-class results, not actual finite-`β` 4D `SU(2)` Wilson theorems. Actual Wilson `E`, FVC, `(H1)`, `(H2)_diag`, `BP_loc`, `BP`, `(SC-W)`, `(FT-W)`, and the Clay mass gap remain `OPEN`; no breakthrough claim is made. `BP_loc` for the full-support layered measures of Theorem 2 is `OPEN` (the witness `f_4` is a global winding-line average, not a Def.-83 local function). Nonabelian `BP_loc` for the reverse flat-constraint separator is a separate C22 thread being completed in report; it is not used or assumed here.

---

## 1. Theorem 1: sharp universal lower bound on `N_4(G)/|G|` (`PROVED`)

### 1.1 Identities

Let `G` be finite, `q=|G|`, `K(G)=#` conjugacy classes, `k(H)=K(H)`, `f(H):=N_3(H)/|H|` for a subgroup `H≤G`.

**Lemma 1.1 (`PROVED`).**
\[
f(H)=\sum_{[h]\subset H} k(C_H(h)),\qquad
\frac{N_4(G)}{|G|}=\sum_{[g]\subset G} f(C_G(g)).
\tag{1.1}
\]
*Proof.* Choosing the first coordinate `h` of a commuting triple in `H` leaves a commuting pair in `C_H(h)`: `N_3(H)=Σ_{h∈H}N_2(C_H(h))`. Since `N_2(A)=|A|k(A)` and `[H:C_H(h)]=|H|/|C_H(h)|`,
`N_3(H)=Σ_{[h]}(|H|/|C_H(h)|)|C_H(h)|k(C_H(h))=|H|Σ_{[h]}k(C_H(h))`.
Similarly choosing the first coordinate of a commuting 4-tuple in `G` leaves a commuting triple in `C_G(g)`: `N_4(G)=Σ_{g∈G}N_3(C_G(g))=Σ_{[g]}(|G|/|C_G(g)|)|C_G(g)|f(C_G(g))`. ∎

### 1.2 Elementary `f(H)` lower bound

**Lemma 1.2 (`PROVED`).** If `H` is nonabelian finite, then `f(H)≥8`. If `H` is abelian of order `k`, then `f(H)=k²`.

*Proof.* Abelian: `N_3(H)=k³`, so `f=k²`. Now `H` nonabelian: `k:=k(H)≥3`, `z:=|Z(H)|≥1`. In (1.1), each of the `z` central classes has `C_H(h)=H` contributing `k`; each of the `k-z` noncentral classes has `C_H(h)` a proper nontrivial subgroup, hence `k(C_H(h))≥2` (a nontrivial group has `≥2` classes). Therefore
\[
f(H)\ge zk+2(k-z)=2k+z(k-2).
\tag{1.2}
\]
If `k≥4`, (1.2) gives `f≥2·4+1·2=10>8`. If `k=3`: `z=3` is abelian; if `z=2`, (1.2) gives `f≥8`; if `z=1`, the two noncentral classes have `f=3+k(C_1)+k(C_2)`. Both `k(C_i)=2` would force `C_i≅C_2` (a group with `2` classes is `C_2`: its nonidentity class size `n-1` divides `n`, hence `n=2`), so both classes would have size `q/2`, summing to `q` rather than `q-1`; hence one `k(C_i)≥3`, giving `f≥3+2+3=8`. ∎

### 1.3 Proof of Theorem 1

**Theorem 1.3 (`PROVED`).** For every finite group `G` of order `q≥2`: `N_4(G)/q≥8`, with equality iff `G≅C_2`. If `G` is nonabelian: `N_4(G)/q≥21`, with equality iff `G≅S_3`.

*Proof.*
**(a) Abelian.** `N_4(G)=q^4`, so `N_4/q=q^3≥8`, equality iff `q=2`.

**(b) Nonabelian, `k(G)=3`.** Write `z=|Z(G)|`, `n_c=k-z` = number of noncentral classes.
First, `n_c=1` is impossible for nonabelian `G`: the unique noncentral class has size `q-z` and centralizer order `c=q/(q-z)`. Since `z|q` and `z<q`, `z≤q/2`, so `q-z≥q/2` and `c≤2`; `c≥2`, so `c=2`, hence `q=2z` and `|G/Z(G)|=2` is cyclic, which forces `G` abelian (standard: `G/Z` cyclic ⇒ `G` abelian), contradiction.
Thus `k=3` gives `z∈{1,2}`, `n_c≥1`, and `z=3` is abelian; `z=2,n_c=1` is impossible by the preceding paragraph. Hence `z=1`, `n_c=2`. Let the two noncentral classes have centralizers of orders `c_1,c_2≥2`; then the class equation is `q/c_1+q/c_2=q-1`, i.e.
\[
\frac1{c_1}+\frac1{c_2}=1-\frac1q.
\tag{1.3}
\]
WLOG `c_1≤c_2`. If `c_1≥4`, LHS `≤1/2` while `1-1/q≥3/4` (as `q≥c_1≥4`), impossible. If `c_1=2`, then `c_2=2q/(q-2)=2+4/(q-2)` is an integer, so `q-2|4`; `q≥c_2` and nonabelian `q≥6` force `q=6,c_2=3`. If `c_1=3` and `c_2≥3`, LHS `≤2/3<1-1/q` for `q≥6`, impossible. Thus `(q,c_1,c_2)=(6,2,3)`, and every nonabelian group of order `6` is `S_3`. Directly, for `S_3`, the three classes have centralizers `S_3`, `C_2`, `C_3`, so `f(G)=3+2+3=8`, `f(C_2)=4`, `f(C_3)=9`; Lemma 1.1 gives `N_4(G)/6=8+4+9=21`.

**(c) Nonabelian, `k:=k(G)≥4`.** Put `z=|Z(G)|`, `n_c=k-z`. By the paragraph above `n_c≥2`. For each noncentral class `[g]`, `C_G(g)` is proper nontrivial. Lemma 1.2 gives `f(C_G(g))≥4`, with equality only when `C_G(g)≅C_2` (abelian order `2`; nonabelian gives `≥8`, abelian order `≥3` gives `≥9`).

- If `n_c=2`: then `k=z+2≥4` implies `z≥2`. Both `C_G(g)≅C_2` is impossible: the two noncentral classes would each have size `q/2`, total `q>q-z`. Hence one contributes `≥8` and the other `≥4`. Using (1.2),
  \[
  \frac{N_4(G)}{q}\ge f(G)+8+4\ge [2k+z(k-2)]+12
  =[2(z+2)+z^2]+12=z^2+2z+16\ge 4+4+16=24.
  \]
- If `n_c≥3`: each noncentral class contributes `≥4`, so
  \[
  \frac{N_4(G)}{q}\ge f(G)+4n_c\ge 2k+z(k-2)+4n_c
  =2(z+n_c)+z(z+n_c-2)+4n_c
  =6n_c+z^2+zn_c\ge 18+1+3=22.
  \]
Thus `N_4(G)/q≥22` in all cases `k≥4`, and equality `21` occurs only at `S_3`. Combining with (a) proves (0.1). ∎

### 1.4 Consequence for the flat-constraint Haar refinement

For the reverse separator of report §4.1 / report §4.1 (conditioning fine Haar links on flat coarse `G`-connections), the exact defect is `D(G)=15\log(N_4(G)/|G|)`. Theorem 1.3 proves uniformly:
\[
D(G)\ge 45\log 2>31.19>2/137\quad(G\text{ finite},\,|G|\ge2),\qquad
D(G)\ge 15\log 21>45.66>2/137\quad(G\text{ nonabelian}).
\tag{1.4}
\]
The ratio `15\log 21 / (2/137)=3128.2468…` is `3.32266…` times the old report bound `15\log(5/2)=13.7444…`. Exact checks: `S_3:126/6=21,D=45.667836…`; `A_4:576/12=48,D=58.068015…`; `D_4,Q_8:736/8=92,D=67.826829…`; `S_4:2016/24=84,D=66.462252…`; `D_5:700/10=70,D=63.727429…`; `S_3×C_2:2016/12=168,D=76.859460…`; `C_2:16/2=8,D=45\log2=31.191623…` (`checks.log` §1). The equality cases `C_2` and `S_3` are attained, so (0.1) is sharp.

---

## 2. Theorem 2: full-support forward separator for every finite group (`PROVED` class theorem)

### 2.1 Statement

Let `G` be any finite group, `q=|G|≥2`; fix `m∈(0,1)` (take `m=1/2` for numbers), `b=2^k≥2`, even `L_0≥2n_0+4` with `n_0≥2`, `M=bL_0`, `n'=bn_0<M`. On `Λ_M^3` let
\[
S=\{y=(y_2,y_3)\in(\mathbb Z_M)^2:\ y\notin (b\mathbb Z_{L_0})^2\},\qquad |S|=M^2-L_0^2=(1-b^{-2})M^2,
\tag{2.1}
\]
and for `y∈S` let `ℓ_y` be the direction-1 closed line at transverse coordinate `y` (its `M` links). Let `ρ` be a nontrivial irreducible complex representation of `G` of dimension `d`, with character `χ_ρ`; set `φ:=Re χ_ρ/d`. Then `|φ|≤1`, `E_Haar φ=0`, and
\[
c_\rho:=E_{\rm Haar}\,\phi^2=\frac1{2d^2}\bigl(E|\chi_\rho|^2+\operatorname{Re}E\chi_\rho^2\bigr)\ge\frac1{2d^2}>0
\tag{2.2}
\]
(equality `1/d²` whenever `χ_ρ` is real-valued; `1/(2d²)` for non-self-dual `χ_ρ`).

**Construction of the spatial slice `μ_sp`.**
1. Draw `τ∈G` uniformly; independently draw `ν_y∈G` (`y∈S`) with
   \[
   \Pr(\nu_y=g)=w(g):=\begin{cases}\dfrac{1+(q-1)m}{q},&g=e,\\[2mm]\dfrac{1-m}{q},&g\ne e,\end{cases}
   \tag{2.3}
   \]
   and `h_y∈G` uniformly; set `σ_y:=h_y(\tau\nu_y)h_y^{-1}`.
2. Conditionally on `σ=(σ_y)_{y∈S}`, draw the `M` links on each non-path line `ℓ_y` independently uniformly (Haar) subject to their ordered product being `σ_y`; draw all other spatial links (all path lines `y∈(b\mathbb Z_{L_0})^2` in direction 1, and all direction-2/3 links) i.i.d. uniform on `G`.

**4D layered law `μ`.** On `Λ_M^4`, draw temporal (direction-0) links i.i.d. uniform on `G`, and draw each spatial time slice independently from `μ_sp`. There are no temporal-plaquette constraints (temporal plaquettes are unconstrained random variables).

**Theorem 2.1 (`PROVED`; class theorem, not actual Wilson).** For every finite `G`, `ρ`, `m,b,L_0,n_0` as above, `μ` has properties:
1. **Gauge invariance and full support / density.** `μ` is `G`-gauge-invariant, `dμ/dHaar` is strictly positive and for every configuration
   \[
   (1-m)^{|S|}\ \le\ \frac{d\mu_{\rm sp}}{dU_{\rm Haar}}\ \le\ (1+(q-1)m)^{|S|}
   \tag{2.4}
   \]
   on spatial links; the 4D density relative to product Haar on all 4D links satisfies the same bracket (temporal density `1`).
2. **Local product Haar / coarse law.** Every link set meeting each `ℓ_y` in a proper subset - in particular every contractible box or cube of side `<M` - has exactly product-Haar marginal. `(c_b)_*μ` is product Haar on the coarse 4-torus `Λ_{L_0}^4`; hence coarse `(H1)` `BP(n_0,1)` holds and all lower dyadic split steps hold with `(C_A,C_B,Γ)=(1,1,1)`.
3. **RP, rank-one transfer, exact `E`/FVC.** `μ` is reflection-positive across time planes; the temporal transfer operator is rank one; all transverse excited traces `θ_i≡0`; therefore `D≡0≤2/137`, and `E` and FVC hold exactly on every box and torus.
4. **Witness observable.** Let `σ_y(U)` be the ordered product of direction-1 links along `ℓ_y` and
   \[
   f_4(U):=\frac1{|S|}\sum_{y\in S}\phi\bigl(\sigma_y(U|_{t=0})\bigr).
   \tag{2.5}
   \]
   Then `f_4` is real, gauge-invariant, `E_μ[f_4|c_b]=0`, `F_{f_4}=0`, and
   \[
   \operatorname{Var}_\mu(f_4)=E_\mu f_4^2
   =c_\rho\left[\frac1{|S|}+\Bigl(1-\frac1{|S|}\Bigr)m^2\right]
   \ \ge\ c_\rho m^2,
   \tag{2.6}
   \]
   \[
   E^{c}_{n_0}(F_{f_4})=0,\qquad
   E'^{4D}_{n'}(f_4)=E^{(3D)}_{n'}(f_4)\le \frac{M^3n'}{|S|^2}
   =\frac{n_0}{L_0}\Bigl(1-\frac1{b^2}\Bigr)^{-2}.
   \tag{2.7}
   \]
5. **Top split obstruction.** If `S(n',n_0;C_A,C_B)` holds for `μ` and the coarse block map `c_b`, then (2.2) and (2.6)-(2.7) force
   \[
   \boxed{\ C_A\ \ge\ (1-b^{-2})^2\,c_\rho\,m^2\,\frac{L_0}{n_0}\ }
   \tag{2.8}
   \]
   independently of `C_B>0`. For fixed `n_0,m,b`, the right side tends to `+∞` as `L_0→∞` along legal tori (bounded below by `(1-b^{-2})^2 m^2/(2d^2)\cdot L_0/n_0`); hence `E+FVC+(H1)+RP` does not imply uniformly bounded `(H2)_diag` in this full-support pure-link class.

### 2.2 Proof

**(1) Density and gauge invariance.** Fix `τ,g∈G`. Let `[g]` be the conjugacy class of `g`, of size `s`, and `C(g)` its centralizer (`|C(g)|=q/s`). Under `ν∼w` and independent uniform `h`, `σ=h(τν)h^{-1}=g` iff `τν∈[g]` and `h` is in the coset mapping `τν` to `g`; there are `s` choices of `ν`, and `|C(g)|` choices of `h` for each. Hence
\[
q\,\Pr(\sigma=g\mid\tau)=|C(g)|\sum_{\nu:\,\tau\nu\in[g]}w(\nu).
\tag{2.9}
\]
Since `w(ν)≥(1-m)/q` and `w(ν)≤(1+(q-1)m)/q` with the larger value only at `ν=e`, the sum is between `s(1-m)/q` and `[1+(q-1)m+(s-1)(1-m)]/q`; multiplying by `|C(g)|=q/s` gives
\[
1-m\ \le\ q\,\Pr(\sigma=g\mid\tau)\ \le\ 1+\frac{m(q-s)}{s}\ \le\ 1+(q-1)m.
\tag{2.10}
\]
For a spatial link configuration `U`, fixing the products `prod_{ℓ_y}(U)=g_y`, the conditional Haar density of the non-path line links is `∏_y q·1\{g_y=\sigma_y\}`, so averaging over `σ` (conditionally independent given `τ`) and `τ` yields
\[
\frac{d\mu_{\rm sp}}{dU_{\rm Haar}}(U)
=\frac1q\sum_{\tau\in G}\prod_{y\in S}\,q\,\Pr\bigl(\sigma_y=\operatorname{prod}_{\ell_y}(U)\mid\tau\bigr)
\in[(1-m)^{|S|},\,(1+(q-1)m)^{|S|}].
\tag{2.11}
\]
This is strictly positive for `m∈(0,1)` (full support), and gives (2.4); temporal links are Haar.

Gauge invariance: let `g(v)∈G` be any gauge transformation. The i.i.d. Haar links outside the non-path lines transform bijectively to i.i.d. Haar links and stay independent of `(τ,(ν_y),(h_y))`. The ordered product on `ℓ_y` transforms to `g(v_y)\,\sigma_y\,g(v_y)^{-1}=(g(v_y)h_y)(\tau\nu_y)(g(v_y)h_y)^{-1}`. Since `(h_y)` are i.i.d. uniform independent of `(τ,(ν_y))`, so are `(g(v_y)h_y)` for any fixed gauge `g`; thus the law of the transformed line products equals the law of `σ`, and the transformed configuration has the same law `μ_sp`. The 4D measure has independent Haar temporal links and independent slice copies, hence is gauge-invariant.

**(2) Local Haar and coarse pushforward.** On a line `ℓ_y`, fixing the total product `σ_y` makes any proper subset of its `M` links exactly i.i.d. Haar (each fixed proper subset `A`, the remaining links are uniform subject to one product constraint determined by the complement, and sum over the unfixed coset gives Haar on `A`). All other links are i.i.d. Haar; hence any link set meeting each `ℓ_y` in a proper subset is product Haar. A contractible box/cube of side `<M` meets a closed line of length `M` in at most `side<M` links, so it is product Haar (in particular local testbed property). The straight-path block map `c_b` in direction 1 uses only the path lines `(b\mathbb Z_{L_0})^2` (all i.i.d. Haar), and in directions 2,3 uses only direction-2/3 links (also i.i.d. Haar independent of the non-path lines); direction-1 blocks on path lines are products of disjoint Haar blocks. Hence `(c_b)_*μ_sp` is product Haar on `Λ_{L_0}^3` (and `(c_b)_*μ` product Haar on `Λ_{L_0}^4`, temporal blocks being Haar too). Product Haar satisfies `BP(n_0,1)` by tensorization / exact cube incidence, giving `(H1)` and lower steps `(1,1,1)`.

**(3) RP and exact `E`.** Time reflection swaps independent identically distributed slices and i.i.d. Haar temporal links, so `μ` is reflection-invariant. With no temporal plaquettes and Haar temporal links, each next time slice is an independent copy of `μ_sp`; the temporal transfer operator `Tf=\int f\,d\mu_{\rm sp}` (rank one, `T^2=T`) is positive (and reflection positivity follows from the usual transfer-matrix representation with `T≥0`; alternatively, the product-over-slices structure with independent Haar links gives the RP form blockwise as a square). All excited traces vanish: `θ_i≡0` on each transverse torus, so `D=Σ_iw_i[2\log1-\log1]=0`, and `E` and FVC hold exactly.

**(4) Witness, mean, variance, cube bound.** `f_4` depends on slice `t=0` only and is a class function of line holonomies, hence real and gauge-invariant. It is independent of `c_b` (which is a function of i.i.d. Haar links on path lines and directions 2,3, independent of `(τ,ν,h)` and of non-path line links); `Eσ_y` is uniform on `G` (because `τ` is uniform and `τν` is uniform; conjugating a uniform element by independent uniform `h` preserves uniform), so `Eφ(σ_y)=E_Haarφ=0` and `E f_4=0`; independence gives `E[f_4|c_b]=E f_4=0`, hence `F_{f_4}=0` and `E^c(F)=0`.

For `y≠y'`, conditioning on `τ` and using the class property `φ(hah^{-1})=φ(a)`:
\[
E[\phi(\sigma_y)\mid\tau]=E_\nu\phi(\tau\nu)
=(1-m)E_{\rm Haar}\phi+m\phi(\tau)=m\phi(\tau),
\tag{2.12}
\]
so `E[\phi(\sigma_y)\phi(\sigma_{y'})]=m^2E_\tau\phi(\tau)^2=m^2c_\rho`; and `E\phi(\sigma_y)^2=c_\rho` (as `σ_y` is uniform). Expanding the square of the average gives exactly (2.6).

For (2.7): write `P_x` for the 4D cube conditional expectation at anchor `x`. If the 4D cube `V_x` misses time slice `0`, then `f_4` is measurable from links outside `V_x`, so `P_xf_4=f_4`. If `V_x` meets slice `0`, then `V_x∩\{t=0\}` is a 3D cube of side `n'`, and product factorization over time slices plus independence of temporal links gives `P_x^{4D}f_4=P_{x_{\rm sp}}^{3D}f`. There are exactly `n'` temporal anchors whose cube contains slice `0` per spatial anchor, so
\[
E'^{4D}_{n'}(f_4)=\frac1{n'^4}\sum_{x\in\Lambda_M^4}\|f_4-P_xf_4\|_2^2
=\frac1{n'^3}\sum_{x_{\rm sp}\in\Lambda_M^3}\|f_4-P_{x_{\rm sp}}f_4\|_2^2=E^{3D}_{n'}(f_4).
\]
For a 3D cube at `x`, only the `≤n'^2` non-path lines whose transverse coordinate lies in the `n'×n'` footprint of the cube can have `σ_y` changed by conditioning on links inside the cube; for all other `y`, `σ_y` is measurable from outside. Each affected term satisfies `\|\phi(\sigma_y)-P_x\phi(\sigma_y)\|_2≤\|\phi\|_\infty≤1` (orthogonal projection contractive). Thus `\|f_4-P_xf_4\|_2≤ n'^2/|S|`; squaring and averaging over `M^3` spatial cube anchors gives
\[
E^{3D}_{n'}(f_4)\le\frac{M^3}{n'^3}\Bigl(\frac{n'^2}{|S|}\Bigr)^2=\frac{M^3n'}{|S|^2}
=\frac{M^3bn_0}{(1-b^{-2})^2M^4}=\frac{n_0}{L_0}\Bigl(1-\frac1{b^2}\Bigr)^{-2},
\]
using `|S|=(1-b^{-2})M^2` and `M=bL_0`. This is (2.7).

**(5) Split forcing.** Apply `S(n',n_0;C_A,C_B)` to the real function `f_4`:
\[
\frac{\mu(\operatorname{Var}(f_4\mid c_b))}{C_A}+\frac{E^c_{n_0}(F_{f_4})}{C_B}
\le E'^{4D}_{n'}(f_4).
\]
The second term is `0`; the first numerator is `E f_4^2≥c_\rho m^2` by independence/mean zero and (2.6); the right side is bounded by (2.7). Rearranging gives (2.8). ∎

### 2.3 Explicit constants and instantiation

For `b=2` (`(1-b^{-2})^2=(3/4)^2=9/16`) and `m=1/2` (`m^2=1/4`), (2.8) is
\[
C_A\ge \frac{9}{64}\,c_\rho\,\frac{L_0}{n_0}\ \ge\ \frac{9}{128\,d^2}\,\frac{L_0}{n_0}.
\tag{2.13}
\]
Exact instances (`n_0=2`, `L_0=8,16,64,1024`; all verified in `checks.log` §4):
- `G=S_3`, sign 1D (`d=1,c=1`): `C_A≥9L_0/(64n_0)`; values `9/16, 9/8, 9/2, 72`.
- `G=S_3`, standard 2D (`d=2,c=1/4`): `C_A≥9L_0/(256n_0)`; values `9/64, 9/32, 9/8, 18`.
- `G=Q_8`, 2D irrep (`d=2,c=1/4`): same `9L_0/(256n_0)`.
- `G=A_4`, 3D real irrep (`d=3,c=1/9`): `C_A≥L_0/(64n_0)`; values `1/16, 1/8, 1/2, 8`.
- `G=Z_3`, Re complex 1D (`d=1,c=1/2`): `C_A≥9L_0/(128n_0)`; values `9/32, 9/16, 9/4, 36`.
All diverge linearly in `L_0/n_0`; choosing `d` for any fixed finite `G` only changes the positive prefactor `c_\rho`, never the divergence. This covers all finite `SU(2)` subgroups (cyclic, binary dihedral `Dic_n`, `2T`, `2O`, `2I`) and every other finite group, including simple or perfect groups where no 1D character exists (`A_5` has `d=3,c=1/9`, etc.).

---

## 3. Bridge, consumer, and red-team audit

1. **What moved.** report Thm B / report Thm 4B proved the full-support positive-density forward separator only for finite **abelian** `G`; nonabelian groups were covered only by the singular hidden-holonomy report §4.2 / Theorem 4A with `C_A=∞` at one step and no full support. Theorem 2.1 removes both restrictions: full support, positive density, local product Haar, temporal rank-one transfer, `E+FVC+(H1)+RP`, explicit finite `Var(f_4)≥c_\rho m^2`, and divergent top split constant for **every finite group**, nonabelian included. Theorem 1.3 sharpens the flat-constraint reverse separator defect uniformly for every finite group (`N_4/|G|≥21` nonabelian, equality `S_3`; `≥8` all, equality `C_2`), proving and sharpening the census bound in report `audit_constants.log`.
2. **mass-gap route / block-averaging route consumer reading.** The logical implication `E+FVC+(H1)+RP ⇒ (H2)_diag` is false in a constrained/layered pure-link class even with full support and local Haar for every finite group; hence any actual-Wilson proof of `SC-W`/`(H2)_diag` from mass-gap route data must use finite-temperature Wilson dynamics quantitatively beyond gauge invariance, Haar refinement, full support, reflection positivity, exact `E`, and coarse `(H1)` - specifically, it must rule out the long-range winding-line correlations used here and control all intermediate non-Wilson tower laws. This reinforces report §4.2 and report §4B but no longer relies on singular support or abelianness. It does **not** refute `(H1)+(H2)+BP_loc ⇒ E` or any actual-Wilson implication: our witness measures fail full `BP`/`(H2)_diag`, while `E` holds; `BP_loc` for Theorem 2 measures is `OPEN` (the witness is global, not local), and the reverse flat-constraint separator with `BP_loc` retains `(H1)`/`BP` failure.
3. **Quantifier/constant audit.** (i) `D_*=2/137`, `D_*/15=2/2055`; thresholds `45\log2=31.191623…`, `15\log21=45.667836…` exact; (ii) `c_\rho` formula: for real-valued `χ`, `Eχ^2=E|χ|^2=1`; for non-real `χ`, orthogonality `⟨χ,\barχ⟩=0` gives `Eφ^2=1/(2d^2)`; lower bound `≥1/(2d²)` universal; `|φ|≤1` by `|χ(g)|≤d`; (iii) density channel exact enumeration for `S_3,m=1/2` gives `qP(σ|τ)∈[1/2,7/2]` in every pair (`checks.log` §3); (iv) geometry `|S|=M^2-L_0^2=(1-b^{-2})M^2`, `M^3n'/|S|^2=(1-b^{-2})^{-2}n_0/L_0` exact at all sampled `(b,n_0,L_0)`; (v) all 109 exact checks PASS, exit 0. No inherited constant erratum affects Theorems 1-2; the `L_0≥2n_0+4` legal range guarantees `n'<M` and contractibility.
4. **Limits / non-claims.** (a) Both theorems are finite-group pure-link/model-class statements; they are not finite-`β` 4D `SU(2)` Wilson laws, do not produce a Wilson Gibbs measure counterexample, and leave `E`, FVC, `(H1)`, `(H2)_diag`, `BP_loc`, `(SC-W)`, `(FT-W)`, mass gap `OPEN` for actual Wilson. (b) `BP_loc` for full-support layered measures of Theorem 2 is `OPEN`; the global function `f_4` is not local in the Def.-83 sense. (c) Nonabelian `BP_loc` for reverse flat-constraint separators belongs to the separate report thread and is not used here. (d) Theorem 2 gives a family indexed by `L_0→∞` with no uniform `C_A`; we claim no statement about the full `(H2)_diag` tower beyond the top split obstruction shown. (e) report's census of 40 nonabelian groups is finite evidence; Theorem 1.3 proves the universal statement for all finite groups. No breakthrough claim is made.

**Labels.** Theorem 1.3, Lemma 1.1, Lemma 1.2, Theorem 2.1: `PROVED` (exact finite-group algebra and model-class theorem). `E+FVC+(H1)+RP ⇏ (H2)_diag` in the full-support finite-group layered class: `PROVED` / `COUNTEREXAMPLE` in that constrained class. `BP_loc` for Theorem 2 measures, actual-Wilson wall bridges and mass gap: `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
