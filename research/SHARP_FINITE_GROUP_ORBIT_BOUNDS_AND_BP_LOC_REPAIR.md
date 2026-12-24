# Sharp finite-group orbit bounds, gap theorem, and repair of the nonabelian flat-refinement package

**Focus:** independent proof and adversarial audit of the sharp nonabelian commuting-tuple bounds and `BP_loc` extension, a new explicit gap theorem `κ_3(G) ≥ 30` for nonabelian `G ≇ S_3`, repair of two proof gaps in the emerging C22 finite-group package, and exact certified checks.

**Artifacts:** `REPORT.md`, `checks.py`, `checks.log` (pure Python 3 stdlib, deterministic, no file reads, **225 PASS / 0 FAIL**).

---

## 0. Results at a glance

Let `N_r(G)=|Hom(Z^r,G)|` be the number of ordered pairwise-commuting `r`-tuples, `k(H)` the conjugacy-class number of a finite group `H`, and
\[
\kappa_r(G):=\frac{N_{r+1}(G)}{|G|}.
\]

**Theorem A (`PROVED`, sharp bounds and gap).** For every finite nonabelian group `G`:
\[
\kappa_2(G)\ge 8,\qquad \kappa_3(G)\ge 21,
\]
with equality in either inequality iff `G ≅ S_3`. Moreover:
1. `κ_2(G) ≥ 10` and `κ_3(G) ≥ 30` whenever `G` is nonabelian and `G ≇ S_3` (strict gap above the `S_3` minima);
2. for every finite nontrivial group `H`, `κ_2(H) ≥ 4`, with equality iff `H ≅ C_2`; and `κ_2(H) ≥ 10` iff `H` is nonabelian and `H ≇ S_3`.

**Corollary (`PROVED` in the constrained flat-refinement pure-link class).** For every finite nonabelian `G`, the flat-coarse Haar-refinement law has exact defect `D=15 log κ_3(G)≥15 log 21 = 45.6678365...` (equality `S_3`); for `G ≇ S_3` nonabelian, `D≥15 log 30 = 51.0194...`. For abelian `G` of order `m≥2`, `D=45 log m≥45 log 2=31.1916231...` (equality `C_2`). Ratio above the `E` threshold: `15 log 21 /(2/137) = 3128.2468...`.

**Theorem B (`PROVED`, repaired nonabelian `BP_loc`).** For every finite group `G` and every conjugation-invariant layered support `S` of flat coarse connections, the conditioned fine Haar law satisfies `BP_loc(n_k,1)` with `ε=(n_0/L_0)^4`, on the correct gauge-invariant subspace. This supplies a corrected proof for the nonabelian extension; the naive proof step using arbitrary `g∈V_0` is false, and we give an explicit `S_3` witness.

**Repair C (`COUNTEREXAMPLE`/repair for the multi-layer clause).** The claim that a dyadic flat-refinement tower can use *independently chosen* layers `S_1,...,S_k` at each level is false: pushforward compatibility forces the flat holonomy layer to remain constant (`S_1=⋯=S_k`). Exact `Z_2` counterexample: `S_1=all` (`M=16, D=45 log2`) vs `S_2={trivial}` (`M=1, D=-15 log2`) cannot both occur in one dyadic tower.

**Scope.** All results are exact finite-group or constrained pure-link algebra. Actual 4D `SU(2)` Wilson `E`, `(H1)`, `(H2)_diag`, `BP_loc`, and the Clay mass gap remain open.

---

## 1. Orbit identities and proof of Theorem A

### 1.1 Orbit identities

**Lemma 1.1 (`PROVED`).** For every finite group `G`,
\[
\kappa_r(G)=\frac{N_{r+1}(G)}{|G|}
 =|\operatorname{Hom}(\mathbb Z^r,G)/G|
 =\sum_{[g]\subseteq G}\kappa_{r-1}(C_G(g)),
\]
with `κ_0:=1`. In particular `κ_1(G)=k(G)`, `κ_2(G)=Σ_{[x]}k(C_G(x))`, and `κ_3(G)=Σ_{[g]}κ_2(C_G(g))`.

*Proof.* Diagonal conjugation by `g∈G` fixes an `r`-tuple iff all its entries lie in `C_G(g)`; Burnside's orbit lemma gives `|Hom(Z^r,G)/G|=|G|^{-1}Σ_g N_r(C_G(g))=N_{r+1}(G)/|G|`. Grouping by classes `[g]` with `|[g]|=|G|/|C_G(g)|` gives the sum. ∎

### 1.2 Three-class lemma

**Lemma 1.2 (`PROVED`).** A nonabelian finite group with `k(G)=3` is isomorphic to `S_3`.

*Proof.* Let class sizes be `1,a,b`, `2≤a≤b`, `a+b=n-1`, `a,b|n`. If `a=2`, then `b=n-3` divides `n=b+3`, so `b|3`; hence `b=3,n=6`. If `a≥3`, then `b≡-1 (mod a)` and `a|n`, so `gcd(a,b)=1`; with `a,b|n` this gives `ab|n`, but `n=a+b+1<ab` since `(a-1)(b-1)≥4>2`, contradiction. Thus `n=6`, and the unique nonabelian group of order `6` is `S_3`. ∎

### 1.3 Proof of Theorem A

**Lemma 1.3 (`PROVED`).** Let `H` be nonabelian. Then `κ_2(H)≥8`, equality iff `H≅S_3`; if `H≇S_3`, then `κ_2(H)≥10`. Every nontrivial finite group `K` has `κ_2(K)≥4`, equality iff `K≅C_2`; and `κ_2(K)≥8` for every nontrivial `K≇C_2`.

*Proof.* For nontrivial abelian `K` of order `h`, `N_3(K)=h^3` so `κ_2(K)=h^2` (giving `4` at `h=2`, `≥9` for `h≥3`). For nonabelian `K`, the bounds below apply.

Let `H` be nonabelian, `z=|Z(H)|`, `k=k(H)`, `n=|H|`. Central classes give `z` terms `k(H)`. For noncentral `x`, `C_H(x)` is proper and contains `<Z(H),x>` of order `≥2z≥2`, so `k(C_H(x))≥2`; hence
\[
\kappa_2(H)\ge zk+2(k-z).
\]
- If `z=1`: `κ_2(H)≥3k-2`. If `k≥4`, this is `≥10`. If `k=3`, Lemma 1.2 gives `H≅S_3`, and `κ_2(S_3)=k(S_3)+k(C_2)+k(C_3)=3+2+3=8`.
- If `z≥2`: `k≥z+2`. Indeed if `k=z+1`, there is one noncentral class of size `n−z`; its centralizer has order `n/(n−z)≥2z`, yielding `n≤2z²/(2z−1)<z+1`, contradicting `n≥z+1`. Hence `κ_2(H)≥(z+2)k−2z≥(z+2)^2−2z=z²+2z+4≥12≥10`.

This gives `κ_2(H)≥8` with equality only `S_3`, and `≥10` for `H≇S_3`. For nontrivial `K≇C_2`: if abelian, `κ_2=h²≥9`; if nonabelian, `≥8` (or `≥10` unless `S_3`). ∎

**Theorem 1.4 (`PROVED`, `κ_3` bounds with gap).** For every finite nonabelian `G`:
\[
\kappa_3(G)\ge 21\quad(\text{equality iff }G\cong S_3),
\qquad
\kappa_3(G)\ge 30\quad\text{if }G\not\cong S_3.
\]

*Proof.* Write `κ_3(G)=z κ_2(G)+Σ_{noncentral [g]}κ_2(C_G(g))`, with `z=|Z(G)|`, `k=k(G)`.

*Case `z=1`.* If `G≅S_3`, direct class computation gives `κ_3(S_3)=8+4+9=21`. Otherwise `G≇S_3`, so `κ_2(G)≥10` by Lemma 1.3 and `k≥4` by Lemma 1.2. There are `k−1≥3` noncentral classes. Each centralizer is nontrivial, so each contributes `≥4`; a term equals `4` only when the centralizer is `C_2`. At most one noncentral class can have centralizer `C_2`: such a class has size `|G|/2`, and two disjoint such classes plus the identity would exceed `|G|`. All other terms are `≥8` by Lemma 1.3. Hence
\[
\kappa_3(G)\ge 10+4+8(k-2)\ge 30
\]
(the minimum is at `k=4`; if no term is `4`, the bound is `≥10+8(k-1)≥34`).

*Case `z≥2`.* We have `k≥z+2`, so `k−z≥2` noncentral classes. Since `G≇S_3`, `κ_2(G)≥10`, so central classes contribute `≥10z≥20`. For noncentral `g`, `C_G(g)` contains `<Z(G),g>` of order `≥2z≥4`. If `C_G(g)` is abelian, `κ_2(C)=|C|²≥16`; if nonabelian, `κ_2(C)≥8`. Thus each noncentral term is `≥8`, and
\[
\kappa_3(G)\ge 10z+8(k-z)\ge 20+16=36\quad(z=2),
\]
and even larger for `z≥3`. Therefore `κ_3(G)≥21` always, with equality only at the explicitly computed `S_3`; for `G≇S_3`, `κ_3≥30`. ∎

---

## 2. Flat-refinement defect and layered-tower repair

### 2.1 Sharp defect

For finite `G` of order `N≥2`, coarse torus `Λ_{L0}` (`V=L0^4`), block side `b=2^k`, flat coarse connections `ℱ_{L0}` and straight-path block map `c_b`, the standard spanning-tree count gives `|ℱ_{L0}|=N^{V-1}N_4(G)=N^{V-1}Nκ_3(G)`. Conditioning fine product Haar on `c_b(U)∈ℱ_{L0}` gives
\[
Z(S)=\kappa_3(G)N^{-3V},\qquad Z(2S)=\kappa_3(G)N^{-48V},\qquad
D=16\log Z(S)-\log Z(2S)=15\log\kappa_3(G).
\]
For a conjugation-invariant union `S` of flat holonomy gauge orbits with total tuple count `M_S`, the same count gives `D(S)=15\log(M_S/|G|)`. Theorem A gives the sharp minima:
- all finite `|G|≥2`: `D≥45 log2=31.1916231251...` at `C_2`;
- finite nonabelian: `D≥15 log21=45.6678365658...` at `S_3`;
- finite nonabelian `G≇S_3`: `D≥15 log30=51.019407115...`.

With `D_*=2/137=0.01459854...`, `15 log21/D_*=3128.2468...`, and `exp(2/2055)=1.0009737...`, so every full-flat nonabelian candidate fails `E` by a large uniform margin. (For restricted unions `M_S` can be chosen near `|G|e^{2/2055}`; e.g., dihedral reflection-tuple orbits, independently verified in §4.)

### 2.2 Independent layers in a dyadic tower: correction

A concurrent C22 draft states (as a sixth clause) that a multi-layer dyadic tower with **independently chosen** layers `S_1,...,S_k` satisfies `(H2)` with `(1,1,1)` at every step and top-level defect `15 log(M_{S_k}/|G|)`. As written for flat-holonomy layers this is **false**; we prove the compatibility obstruction.

**Proposition 2.1 (`PROVED`, layer compatibility).** Let `G` be finite and consider dyadic block refinements `c_2` of flat coarse connections. The pushforward of a flat connection `V` under `c_2` is flat and has the **same** holonomy tuple (up to simultaneous conjugacy): grouping each pair of adjacent links along a noncontractible loop preserves the total product around that loop. Consequently, if `μ^{(j)}` is the Haar refinement of the flat layer `S_j` and the dyadic tower requires `π_*μ^{(j)}=μ^{(j-1)}` (the `(H2)` intermediate-law relation), then the coarse pushforward of `μ^{(j)}` is the flat layer `S_j`, while `μ^{(j-1)}` has coarse flat support `S_{j-1}`; hence `S_j=S_{j-1}` for every `j`, i.e. `S_1=⋯=S_k` (as conjugation-invariant subsets of `Hom(Z^4,G)`).

**Exact counterexample (`COUNTEREXAMPLE` to the unqualified clause).** Take `G=Z_2`. Let `S_1=Hom(Z^4,Z_2)` (all 16 tuples; `M_{S_1}=16`, `D=45 log2=31.1916...`) and `S_2={(0,0,0,0)}` (`M_{S_2}=1`, `D=-15 log2=-10.3972...`). A top layer `S_2` has coarse pushforward supported on the single trivial-holonomy flat class, while the level-1 layer `S_1` has coarse support on all 16 flat classes; the two measures have incompatible supports, so the stated dyadic tower does not exist. The corrected multi-layer statement is: a compatible tower has one common layer `S` (top defect `15 log(M_S/|G|)`), or if only a top-level defect is intended, the lower layers must be the pushforward-compatible layers determined by `S_k`, not arbitrary independent `S_j`.

---

## 3. Nonabelian `BP_loc(n_k,1)`: completed proof and repair

Let `G` finite, `L_0≥2n_0+4`, `b=2^k`, `L_f=bL_0`, `n_k=bn_0`. Let `µ` be fine product Haar conditioned on `c_b(U)∈S`, where `S` is any nonempty conjugation-invariant set of flat coarse `G`-connections. Let `class(V)∈Hom(Z^4,G)/G` be the simultaneous-conjugacy holonomy label of a flat coarse connection `V`. Let `H_gi` be the closed subspace of gauge-invariant `L^2(µ)` functions and
\[
V_0:=\{g\in L^2(\mu):E[g\mid \mathrm{class}(V)]=0\ \forall\text{ classes in }\operatorname{supp}\mu\}.
\]

**Repair of the proof gap.** A literal step in the concurrent C22 draft argues for arbitrary `g∈V_0` (not assumed gauge invariant) that `F_g(V)=E[g|c_b=V]` is gauge-invariant. This is false: take `G=S_3`, the holonomy class `[ (s,e,e,e) ]` of a transposition `s`, and on flat coarse representatives set
\[
g(V)=\mathbf 1\{\mathrm{class}(V)=[(s,e,e,e)]\}\left(\mathbf 1\{h_1(V)=s_0\}-\tfrac13\right).
\]
On the three conjugates `(s',e,e,e)` the first holonomy coordinate takes each transposition once, so `E[g|class]=0`; hence `g∈V_0`. But `g(V)` is not invariant under coarse gauge transformations (it depends on the based representative `h_1(V)`), so `F_g=g` is not a function of `class(V)`; the tower step `E[F_g|class]=E[g|class]=0` does not imply `F_g=0`. Our `checks.py` §8 verifies the exact zero-mean values `(2/3,-1/3,-1/3)` and nonconstancy on the class.

The proof is repaired by working on `V_0 ∩ H_gi`, where all steps are valid.

**Lemma 3.1 (`PROVED`, local functions).** Every local real gauge-invariant `f` (support in a box of side `≤L_f/2`) satisfies `E_µ[f|V]=µ(f)` for every flat `V∈S`, hence every zero-mean such `f` lies in `V_0∩H_gi`.

*Proof.* The block paths meeting `supp f` project to a contractible coarse box `B` (span `≤L_0/2+2<L_0`). On `B`, a flat connection is pure gauge: there exist `a_x∈G` with `V_{xy}=a_x a_y^{-1}` (spanning-tree construction; flatness along cycles closes the remaining edges). Lift `a_x` to a fine gauge transformation constant on each block (nonabelian path product telescopes: `∏ h_i U_i h_{i+1}^{-1}=h_0(∏U_i)h_b^{-1}=a_x V_e a_y^{-1}=1`). Since Haar is bi-invariant, the conditional law of the transformed path links is independent of `V`; gauge invariance of `f` and integration over unaffected paths make `E[f|V]` a constant equal to `µ(f)`. ∎

**Lemma 3.2 (`PROVED`, vanish on gauge-invariant `V_0`).** For `g∈V_0∩H_gi`, `F_g(V)=E[g|V]=0` for all flat `V∈S`.

*Proof.* Coarse gauge transformations `V↦kVk^{-1}` lift to fine gauge transformations (block-constant lift), so gauge invariance of `g` and of fine Haar gives `F_g(kVk^{-1})=F_g(V)`. Thus `F_g` is a function of `class(V)`, and `F_g=E[F_g|class(V)]=E[g|class(V)]=0`. ∎

**Theorem 3.3 (`PROVED`, `BP_loc`).** For every finite `G` and every conjugation-invariant layered support `S`, `µ` satisfies `BP_loc(n_k,1)` with `ε=(n_0/L_0)^4`.

*Proof.* The exact Haar-refinement split inequality (quoted v7 Thm. 110, valid for compact/finite `G` with Haar) gives for every real gauge-invariant `g`:
\[
E'_{n_k}(g)\ge \mu(\mathrm{Var}(g\mid c_b))+E^{c_b}_{n_0}(F_g),\qquad
E'_{n_k}(g)=\Big(\frac{L_f}{n_k}\Big)^4\langle g,(I-K)g\rangle .
\]
For `g∈V_0∩H_gi∩L^2_0(µ)`, Lemma 3.2 gives `F_g=0` and `µ(Var(g|c_b))=E[g²]=‖g‖²`, so
\[
\langle g,(I-K)g\rangle\ge \Big(\frac{n_k}{L_f}\Big)^4\|g\|^2.
\]
`K` preserves `V_0∩H_gi∩L^2_0`: gauge invariance is preserved by cube conditional expectations; `class(V)` is measurable from links outside every fine cube of side `n_k` because `L_0≥2n_0+4` leaves noncontractible coarse loops in all four directions outside the projected cube, giving `E[P_x g|class]=E[g|class]=0` for `g∈V_0`. Spectral decomposition of the self-adjoint contraction `K` on this invariant subspace yields `‖K^t g‖_2≤(1-ε)^t‖g‖_2` for all `g∈V_0∩H_gi∩L^2_0` with `ε=(n_k/L_f)^4=(n_0/L_0)^4`. Every zero-mean local gauge-invariant `f` lies in this subspace by Lemma 3.1; this is `BP_loc(n_k,1)`. ∎

---

## 4. Certified checks and independent audit (`checks.py` → `checks.log`)

`python3 checks.py`: pure Python 3 stdlib, deterministic, no file reads, **225 PASS / 0 FAIL**. Sections:
1. **Group library and invariants (23 groups):** multiplication-table axioms, `k,κ_2,κ_3` for `C2..C6,V4; S3,D4,Q8,D5,D6,D8,Dic3,Dic4,A4,S4,S5,A5,SL(2,3),Heis3,S3×C2,S3×S3,Q8×C2,A4×C2`; asserts `κ_2≥8`, `κ_3≥21`, equality only `S3`, abelian `κ_2=|G|²`, `κ_3=|G|³`. Minima observed: nonabelian `κ_2`: `S3=8, A4=14, D5=16`; `κ_3`: `S3=21, A4=48, D5=70`.
2. **Brute-force tuple counts (9 groups):** exact enumeration of commuting 2/3/4-tuples confirms `N_2=|G|k`, `N_3=|G|κ_2`, `N_4=|G|κ_3` (e.g. `S_3:(18,48,126)`, `A_4:(48,168,576)`, `D_4/Q_8:(40,176,736)`).
3. **Layered orbit census (independent recomputation):** full orbit decompositions of `Hom(Z^4,G)`:
   - `S_3`: `126` tuples, `56` orbits, histogram `1^1,2^40,3^15`, `M_hold=6`, `M_fail=7`;
   - `Q_8`: `736` tuples, `376` orbits, `1^16,2^360`, `M_hold=8`, `M_fail=9`;
   - `D_5`: `700` tuples, `328` orbits, `1^1,2^312,5^15`, `M_hold=10`, `M_fail=11`;
   - `A_4`: `576` tuples, `166` orbits, `1^1,3^85,4^80`, `M_hold=12`, `M_fail=13`.
   Confirms the exact `M_hold=|G|` / `M_fail=|G|+1` layered threshold rows and orbit histograms in the concurrent C22 census.
4. **Dihedral near-threshold restricted family audit:** for `D_{2m}`, `m=3,5,7` odd, the two commuting-4-tuple orbits of `(s,s,s,e)` and `(s,s,s,s)` (reflection `s`, centralizer `C_2`) are distinct, each of size `m`, with the trivial orbit of size `1`; total `M=2m+1`; exact rational `log(1+1/q)` bounds certify `D_{1026}>2/137>D_{1030}` and `1027<1/(e^{2/2055}-1)=1027.0000811...<1028`. This confirms the concurrent red-team sharpness/calibration claim: no universal gap above `2/137` for restricted unions, while full-flat layers obey Theorem A.
5. **Constants:** 70-digit `D_*=2/137`, `15 log21`, `15 log30`, `45 log2`, `15 log(3/2)`, ratios and margins; exact `S_3` defect `15 log(126/6)=15 log21`, `C_2` defect `15 log(16/2)=15 log8`.
6. **Erratum on `Γ_∞`:** confirms the earlier displayed series `log Γ_∞(a)=Σ_{r≥1}(-1)^{r+1}a^r/[r(2^r-1)]` omits `log(1+a)`; correct formula is `log(1+a)+Σ_{r≥1}(-1)^{r+1}a^r/[r(2^r-1)]` (`|a|<2`). At `a=1` unpatched difference is exactly `log2`; patched series matches direct product to `1e-69`. The numerical `Γ_∞(5.5)` product and `varpi` values are unaffected (they used the product).
7. **Proof-gap witness (§3):** exact `S_3` transposition class values `(2/3,-1/3,-1/3)`, showing `g∈V_0` can be non-gauge-invariant.
8. **Layer-compatibility counterexample:** exact `Z_2` supports `|S_1|=16` vs `|S_2|=1`, defects `45 log2` vs `-15 log2`.

Additional minor textual note in the concurrent C22 Lemma B: for `k=3`, the displayed `c_2=2n/(n−2)` is `2+4/(n−2)`; at `n≥7` this lies in `(2,3)` (not `<2`), and integrality forces `n−2|4`, hence `n=6`. The conclusion `S_3` is unchanged.

---

## 5. Bridge status and labels (stated once)

- **Finite-group theorems:** `κ_2≥8` (equality `S_3`), `κ_2≥10` (nonabelian `G≇S_3`), `κ_3≥21` (equality `S_3`), `κ_3≥30` (`G≇S_3`), `κ_2(K)=4 ⇔ K=C_2`: **PROVED**.
- **Flat-refinement defect corollary:** `D≥45 log2` (all `|G|≥2`), `D≥15 log21` (nonabelian), `D≥15 log30` (`G≇S_3`): **PROVED** in the constrained flat-coarse pure-link class.
- **Nonabelian/layered `BP_loc`:** `BP_loc(n_k,1)` with `ε=(n_0/L_0)^4`: **PROVED** (with corrected gauge-invariant-subspace proof; naive unrestricted `V_0` step is false, witness given).
- **Independent-layer dyadic clause:** **COUNTEREXAMPLE** as stated; repaired compatibility `S_1=⋯=S_k`.
- **Restricted-union near-threshold dihedral family and `Γ_∞` erratum:** **PROVED** / exact arithmetic (`checks.py`, 225/0).
- **Actual 4D `SU(2)` Wilson `E`, `(H1)`, `(H2)_diag`, `BP_loc`, mass gap, Clay problem:** **OPEN**.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
