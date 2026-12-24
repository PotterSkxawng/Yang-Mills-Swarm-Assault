# earlier report - Uniform finite-group commuting-tuple growth and sharp flat-torus defect bounds in every dimension

**Slot:** earlier report (exploitation reserve, C22/C23) · **Date:** 2026-12-23

**Labels.** Theorem 1 (finite-group growth), Theorem 2 (flat-count and defect identities), and the universal/nonabelian bounds below are `PROVED`. The census table and all arithmetic checks are certified exact computation (`NUMERICAL` in the narrow sense of finite enumeration only; every count is exact integer arithmetic). The only `OPEN` item is the global classification of the nonabelian minimum of `a_4` outside the certified census; actual finite-beta 4D SU(2) Wilson bridges `SC-W` and `FT-W*` remain `OPEN`. Nothing here is an actual 4D SU(2) Wilson theorem or a Clay claim.

## 1. Bottom line

Let `G` be a finite group and, for `d >= 1`, let

\[
N_d(G):=|\mathrm{Hom}(\mathbb Z^d,G)|=\#\{(g_1,\ldots,g_d)\in G^d:\ g_i g_j=g_j g_i\ \forall i,j\},\qquad a_d(G):=N_d(G)/|G|.
\]

1. **Theorem 1 (`PROVED`; exact orbit recurrence and sharp growth).** For every finite group `G` and `d >= 1`:
   - `a_d(G)` is a positive integer equal to the number of `G`-conjugacy orbits on commuting `(d-1)`-tuples;
   - `a_1 = 1`, `a_2 = k(G)` (the number of conjugacy classes), and
     \[
     a_{d+1}(G)=\sum_{[t]\in \mathrm{Hom}(\mathbb Z^{d-1},G)/G} k\bigl(C_G(t)\bigr)
     \qquad(d\ge 1);
     \]
   - for every nontrivial `G`, `a_{d+1}(G) >= 2 a_d(G)`, hence `a_d(G) >= 2^{d-1}` for all `d >= 1`;
   - equality `a_d(G)=2^{d-1}` for some (equivalently every) `d >= 2` holds iff `G` is the cyclic group `C_2`;
   - if `G` is nontrivial and not `C_2`, then `a_2 >= 3` and `a_d >= 3*2^{d-2}` (`d >= 2`);
   - if `G` is nonabelian, then `a_2 >= 3`, `a_3 >= 8`, and `a_d >= 2^d` for all `d >= 3`.
2. **Corollary (`PROVED`; sharpening of the finite-group reverse separator).** The 4D flat-constraint pure-link separator has defect
   \[
   D_4(G)=15\log\frac{N_4(G)}{|G|}.
   \]
   Theorem 1 gives, for every nontrivial finite group `G`,
   \[
   D_4(G)\ge 45\log 2=31.1916231251\ldots,\qquad D_4(G)\ge 2/137,
   \]
   with equality in the first inequality iff `G=C_2`; for nonabelian `G`,
   \[
   D_4(G)\ge 15\log 16=60\log 2=41.5888308336\ldots
   \]
   The ratio to the Wall threshold is at least `(45 log 2)/(2/137) = 2136.626184...`. This replaces the weak report finite-group bound `N_G/|G| >= 3/2` (`D >= 15 log(3/2) = 6.08198`) by the sharp universal `N_G/|G| >= 8` (`D >= 45 log 2`); see Section 6 for the inherited-constant audit.
3. **Theorem 2 (`PROVED`; dimension-d flat count and defect identity).** On the `d`-dimensional torus `T_L^d` (`V=L^d`, `d>=2`) with the flat-constraint Haar-refinement measure of a finite group `G`,
   \[
   |\mathcal F_d|=|G|^{V-1}N_d(G),\qquad Z_d(S)=N_d(G)\,|G|^{-(d-1)V-1},
   \]
   \[
   \boxed{\ D_d(G):=2^d\log Z_d(S)-\log Z_d(2S)=(2^d-1)\log\frac{N_d(G)}{|G|}=(2^d-1)\log a_d(G).\ }
   \]
   Combining with Theorem 1: for every `d >= 2` and every nontrivial finite `G`,
   \[
   D_d(G)\ge (2^d-1)(d-1)\log 2\ge 3\log 2=2.0794415416\ldots > 2/137,
   \]
   with equality for fixed `d` iff `G=C_2`. For nonabelian `G` and `d >= 3`, `D_d(G) >= d(2^d-1)\log 2`; at `d=3` this equals `21 log 2 = 14.55609...`, attained by `S_3`. Thus the finite-group flat-constraint reverse separator holds uniformly in dimension `d>=2` and in the group, with a dimension-uniform and group-uniform explicit lower bound. `(H2)` exact `(1,1,1)` and `BP_loc(n_k,1)` (exponent `(n_0/L_0)^d`) carry over verbatim from the dimension-4 proof (earlier report Lemmas C-D, with the dimension-d Haar refinement map); coarse `(H1)` and full `BP` fail as in earlier report Lemma E. The case `d=4` is the physical 4D torus and recovers earlier report with the sharpened constants above.
4. **Certified census (`certify.py`, pure stdlib, 1120 checks, 0 failures).** Exact integer counts `N_2,N_3,N_4` for 59 finite groups (39 nonabelian), including `S_3,S_4,S_5,A_4,A_5`, dihedral/dicyclic families, `SL(2,3)=2T`, `GL(2,3)`, binary octahedral `2O`, `SL(2,5)=2I`, `GL(3,2)=PSL(2,7)`, Frobenius groups, Heisenberg and extraspecial 2-groups, products and a wreath product. All satisfy the Theorem 1 bounds; equality `(a_2,a_3,a_4)=(2,4,8)` occurs only at `C_2`. Census minima: abelian `a_d` minimum `2^{d-1}` at `C_2`; nonabelian `a_3` minimum `8` and `a_4` minimum `21`, both at `S_3`. Orbit counts on commuting tuples independently verify `a_d` for `d=2,3,4` on 50 groups, plus `d=5,6` for selected groups (`S_3`: `(a_2,\ldots,a_6)=(3,8,21,56,153)`, matching `a_d(S_3)=(3^d+3*2^d-3)/6`). Brute-force flat-connection counts on small tori give `|\mathcal F|=|G|^{V-1}N_2` for `C_2` (`L=2,3`), `C_3` (`L=2`), and nonabelian `S_3` (`L=2`: `3888=6^3*18`). The dimension-d coefficient identity is checked symbolically for `d=2..8`.

## 2. Theorem 1: proof

Write `N_d=N_d(G)` and `a_d=N_d/|G|`. For `d>=2` let `O_{d-1}:=\mathrm{Hom}(\mathbb Z^{d-1},G)/G` be the set of simultaneous-conjugacy orbits on commuting `(d-1)`-tuples.

**(a) Orbit interpretation.** For each tuple `t`, let `C_G(t)` be its centralizer. The orbit of `t` has size `|G|/|C_G(t)|`, and the number of `d`-tuples `(g_1,\ldots,g_d)` with fixed last `(d-1)` entries `t=(g_2,\ldots,g_d)` is exactly `|C_G(t)|` (choose `g_1` centralizing `t`). Hence
\[
N_d=\sum_{t\in\mathrm{Hom}(\mathbb Z^{d-1},G)}|C_G(t)|
   =\sum_{[t]\in O_{d-1}}\frac{|G|}{|C_G(t)|}\,|C_G(t)|
   =|G|\,|O_{d-1}|.
\]
Thus `a_d=|O_{d-1}|` is a positive integer; `a_1=|O_0|=1` and `a_2=|G/G|=k(G)`.

**(b) Exact recurrence.** Project an orbit `[(g_1,\ldots,g_d)]` of commuting `d`-tuples to `[(g_2,\ldots,g_d)]\in O_{d-1}`. Fix a representative `t=(g_2,\ldots,g_d)`. The possible first coordinates are `g_1\in C_G(t)`, and the residual action of the stabilizer `C_G(t)` is conjugation on `C_G(t)`. The fiber over `[t]` therefore has `k(C_G(t))` elements. Counting the fibers of `O_d\to O_{d-1}` gives
\[
a_{d+1}=|O_d|=\sum_{[t]\in O_{d-1}} k\bigl(C_G(t)\bigr).
\tag{2.1}
\]
In particular, `a_3 = sum_{[g]\in \mathrm{Conj}(G)} k(C_G(g))`.

**(c) Lower bounds.** Assume `G` is nontrivial. For every commuting tuple `t`: if some entry of `t` is nonidentity, that entry lies in `C_G(t)`, so `C_G(t)` is nontrivial; if all entries are identity, `C_G(t)=G` is nontrivial. Every nontrivial finite group has at least two conjugacy classes (the identity class and the class of any nonidentity element), so `k(C_G(t)) >= 2`. By (2.1), `a_{d+1} >= 2 a_d`, and induction from `a_1=1` gives `a_d >= 2^{d-1}` for all `d>=1`. Also `a_2=k(G)>=2`.

If `G` is not `C_2`, then `k(G)>=3`: a group with `k(G)=2` has class equation `|G|=1+(|G|-1)` with one nonidentity class of size `|G|-1`, whose centralizer has order `|G|/(|G|-1)`, forcing `|G|=2`. Hence `a_2 >= 3`, and `a_d >= 3*2^{d-2}` for `d>=2`.

**(d) Equality classification.** If `a_d=2^{d-1}` for some `d>=2`, then the chain `a_d >= 2 a_{d-1} >= ... >= 2^{d-2}a_2 >= 2^{d-1}` is everywhere an equality, so `a_2=k(G)=2`, hence `G=C_2`. Conversely `C_2` is abelian, so `N_d=C_2^d` and `a_d=2^{d-1}`. This proves the equality statement.

**(e) Nonabelian `a_3 >= 8`.** Let `G` be nonabelian, `k=k(G)>=3`, `z=|Z(G)|`. Central classes satisfy `C_G(g)=G` and contribute `k`; there are `z` of them. Every noncentral centralizer is a proper nontrivial subgroup, hence has `k(C)>=2`. Therefore
\[
a_3\ge z k+2(k-z)=2k+z(k-2)\ge 2k\ge 6.
\]
If `k>=4` this is at least `8`. If `k=3` and `z>=2`, it is `6+z>=8`. If `k=3,z=1`, there are two noncentral classes with representatives `x,y`; if both `k(C_G(x))=k(C_G(y))=2`, then both centralizers are finite groups with two conjugacy classes, hence both are `C_2`, so both classes have size `|G|/2`; then `|G|=1+|G|/2+|G|/2=|G|+1`, impossible. Thus one centralizer has `k>=3` and `a_3>=3+2+3=8`. Combined with (2.1), for nonabelian `G` and `d>=3`, `a_d >= 8*2^{d-3}=2^d`. QED.

**Remarks.** `a_4` nonabelian census minimum is `21` at `S_3`; the proven universal bound is `16`, so the sharp global nonabelian `d=4` minimum `21` remains `OPEN` outside the finite census. For `d=2,3` the nonabelian minima are sharp: `a_2>=3` at `S_3` and `a_3>=8` at `S_3`, with `D_2=3 log 3` and `D_3=21 log 2` attained by `S_3`.

## 3. Theorem 2: dimension-d flat torus and defect identity

On the `d`-dimensional torus `T_L^d` (`L>=2`, `V=L^d` vertices, `E_c=dV` links), let `\mathcal F_d` be the set of flat `G`-connections. A spanning tree gauge fixing gives exactly `|G|` gauge transformations trivializing the tree per flat connection, and tree-fixed flat connections are in bijection with `d` commuting holonomies (the `d` coordinate cycles generate `pi_1(T^d)=Z^d`). Therefore, for finite `G` (nonabelian included),
\[
|\mathcal F_d|=|G|^{V-1}N_d(G).
\tag{3.1}
\]
Under product Haar on fine links, the block products are independent uniform `G`-variables, so the flat-constraint weight has
\[
Z_d(S)=\frac{|\mathcal F_d|}{|G|^{dV}}=N_d(G)\,|G|^{V-1-dV}=N_d(G)\,|G|^{-(d-1)V-1}.
\tag{3.2}
\]
For the doubled box `2S`, `V'=(2L)^d=2^d V`, so `Z_d(2S)=N_d(G)|G|^{-(d-1)2^d V-1}` and
\[
2^d\log Z_d(S)-\log Z_d(2S)
=2^d\bigl(\log N_d-((d-1)V+1)\log|G|\bigr)
 -\bigl(\log N_d-((d-1)2^d V+1)\log|G|\bigr)
=(2^d-1)\log\frac{N_d}{|G|}.
\tag{3.3}
\]
The `V`-terms cancel identically; `D_d` is independent of `L,b,k`. This proves Theorem 2.

**Structural properties (dimension-d version of earlier report Lemmas C-E).** The measure is the straight-path Haar refinement of the uniform flat coarse law; the dimension-d Haar refinement inequality gives `(H2)` at every dyadic step with `(C_A,C_B,\Gamma)=(1,1,1)`. The measurability of the holonomy-conjugacy class outside every fine `d`-cube and the spectral gap argument of earlier report Lemma D use only `L=L^d`, `n_k=bn_0`, `L_0>=2n_0+4`; they give `BP_loc(n_k,1)` with `epsilon=(n_0/L_0)^d`. The trivial-holonomy indicator `phi` is gauge-invariant, nonconstant, and outside-measurable for every cube, so full `BP(n_k,varpi)` and coarse `(H1)` fail for every positive `varpi`. Hence for every `d>=2`, every nontrivial finite `G`, every `n_0>=2`, even `L_0>=2n_0+4`, `b=2^k`:
\[
(H2)\text{ exact }(1,1,1),\qquad BP_{\rm loc}(n_k,1),\qquad E_d\text{ fails since }D_d\ge(2^d-1)(d-1)\log 2>2/137,
\]
while `BP` and `(H1)` fail. In particular `(H2)_diag + BP_loc` does not imply `E_d` in this constrained pure-link class for any finite nonabelian `G`, uniformly in dimension. Actual finite-beta Wilson measures are outside this class and remain `OPEN`.

## 4. Exact constants and certified census

**Sharp constants (Theorem 1).**

| d | universal min `a_d` (at `C_2`) | universal min `D_d` | nonabelian proven min `D_d` | census nonabelian min `D_d` |
|---:|---:|---:|---:|---:|
| 2 | 2 | `3 log 2 = 2.07944154` | `3 log 3 = 3.29583687` | `3.29583687` (`S_3`) |
| 3 | 4 | `14 log 2 = 9.70406053` | `21 log 2 = 14.55609079` | `14.55609079` (`S_3`) |
| 4 | 8 | `45 log 2 = 31.19162313` | `60 log 2 = 41.58883083` | `15 log 21 = 45.66783703` (`S_3`) |

The threshold is `D*=2/137=0.0145985401...`; already the universal `d=2` lower bound exceeds it by a factor `142.46`, and the `d=4` bound by `2136.63`.

**Selected exact census rows** (all 59 groups in `certify.log`; `a_d=N_d/|G|`):

| G | `|G|` | ab | `N_2` | `N_3` | `N_4` | `a_2` | `a_3` | `a_4` | `D_4` |
|---|---:|---|---:|---:|---:|---:|---:|---:|---:|
| `C_2` | 2 | Y | 4 | 8 | 16 | 2 | 4 | 8 | 31.19162 |
| `C_3` | 3 | Y | 9 | 27 | 81 | 3 | 9 | 27 | 49.43755 |
| `V_4` | 4 | Y | 16 | 64 | 256 | 4 | 16 | 64 | 62.38325 |
| `S_3` | 6 | N | 18 | 48 | 126 | 3 | 8 | 21 | 45.66784 |
| `S_4` | 24 | N | 120 | 504 | 2016 | 5 | 21 | 84 | 66.46225 |
| `A_4` | 12 | N | 48 | 168 | 576 | 4 | 14 | 48 | 58.06802 |
| `A_5` | 60 | N | 300 | 1320 | 5820 | 5 | 22 | 97 | 68.62066 |
| `D_4` | 8 | N | 40 | 176 | 736 | 5 | 22 | 92 | 67.82683 |
| `D_5` | 10 | N | 40 | 160 | 700 | 4 | 16 | 70 | 63.72743 |
| `Q_8` | 8 | N | 40 | 176 | 736 | 5 | 22 | 92 | 67.82683 |
| `2T=SL(2,3)` | 24 | N | 168 | 1008 | 5856 | 7 | 42 | 244 | 82.45752 |
| `GL(2,3)` | 48 | N | 384 | 2688 | 18816 | 8 | 56 | 392 | 89.56893 |
| `2O` | 48 | N | 384 | 2688 | 18816 | 8 | 56 | 392 | 89.56893 |
| `2I=SL(2,5)` | 120 | N | 1080 | 8880 | 76320 | 9 | 74 | 636 | 96.82798 |
| `GL(3,2)=PSL(2,7)` | 168 | N | 1008 | 5376 | 29736 | 6 | 32 | 177 | 77.64225 |
| `Heis_3` | 27 | N | 297 | 2835 | 26001 | 11 | 105 | 963 | 103.05080 |
| `ES_32` | 32 | N | 544 | 5888 | 54016 | 17 | 184 | 1688 | 111.46950 |
| `ES_128` | 128 | N | 8320 | 290816 | 6516736 | 65 | 2272 | 50912 | 162.56781 |
| `Q_8 x C_2` | 16 | N | 160 | 1408 | 11776 | 10 | 88 | 736 | 99.01845 |
| `S_3 x S_3` | 36 | N | 324 | 2304 | 15876 | 9 | 64 | 441 | 91.33567 |
| `S_3 wr C_2` | 72 | N | 648 | 4320 | 27216 | 9 | 60 | 378 | 89.02341 |

All arithmetic is exact integer; `D` printed from `Decimal` 80-digit `ln` and only for orientation (the proof uses exact integer inequalities). Every row satisfies `a_3>=2a_2`, `a_4>=2a_3`, `a_4>=2^{3}`, and `D_4>D*`.

**Orbit and flat-count checks.** For 50 groups the script explicitly forms `G`-orbits on commuting `k`-tuples (`k=1,2,3`) and verifies the orbit counts equal `(a_2,a_3,a_4)`; for selected small groups it extends to `k=4,5` (`d=5,6`). Exact closed-form check: `a_d(S_3)=(3^d+3*2^d-3)/6` gives `3,8,21,56,153` for `d=2..6`. Brute-force enumeration of flat `G`-connections on 2D tori confirms `|\mathcal F|=|G|^{V-1}N_2` for `(G,L)=(C_2,2),(C_2,3),(C_3,2),(S_3,2)`: flat counts `32,1024,243,3888` respectively. The symbolic coefficient identity (3.3) is checked for `d=2..8`.

## 5. Reproducibility

`certify.py` (attached) is pure Python 3 standard library, deterministic, self-contained (all group multiplication tables built internally; no external packages, no network, no file writes). Run `python3 certify.py > certify.log`; output ends with `ALL CHECKS PASSED: 1120`. Group construction checks: identity index `0`, Latin property for all groups; full associativity check for all groups of order `<=72`; matrix/quaternion constructions for the larger groups. Matrix groups place the identity first explicitly. The earlier in-progress earlier report census log ended with an identity-index assertion; a rerun with the current library completes, and this independent self-contained implementation reproduces all counts with no mathematical discrepancy. Its commuting-tuple generator intersects the candidate centralizers at every recursion step (checked by exact orbit counts), and all `N_2,N_3,N_4` values match the rerun independently.

## 6. Audit, errata, and scope

1. **Inherited-constant audit (improvement, not contradiction).** earlier report/earlier report/earlier report quote the finite-group universal lower bound `N_G >= 2|G|-1`, hence `N_G/|G| >= 3/2` and `D_4 >= 15 log(3/2) = 6.08198`. This bound is correct but far from sharp: Theorem 1 gives `N_G/|G| = a_4 >= 8` for every nontrivial finite `G`, with equality only at `C_2`, so `D_4 >= 45 log 2 = 31.191623`, a factor `5.128` larger than `15 log(3/2)` (and `D` vs `D*` ratio `2136.63` vs `416.67`). Any public text quoting `N_G/|G| >= 3/2` as the universal bound should upgrade to `>= 8` (or `>= 16` for nonabelian from `a_4>=16`).
2. **report `Q_8` and `2T` values.** Reproduced exactly: `N_4(Q_8)=736` (`a_4=92`, `D_4=67.826829`), `N_4(2T)=5856` (`a_4=244`, `D_4=82.457523`); `2O` and `GL(2,3)` both give `N_4=18816` (`a_4=392`, `D_4=89.568928`); `2I=SL(2,5)` gives `N_4=76320` (`a_4=636`). The nonabelian pitfall (raw commuting tuples, not orbit count) is avoided in all table entries.
3. **Dimension-d scope.** `d=4` is the physical 4D torus separator of earlier report; `d=2,3` and `d>=5` are lower/higher-dimensional pure-link flat-constraint families used to test dimension uniformity. `E_d` denotes the corresponding dimension-d Wall defect criterion; `E` for actual 4D Wilson is untouched.
4. **What remains `OPEN`.** Actual finite-beta 4D SU(2) Wilson `SC-W`/`FT-W*`, `(H1)+(H2)_diag+BP_loc => E` in reflection-positive classes, and the global nonabelian `a_4` minimum (`21` certified on 39 nonabelian groups) remain `OPEN`. The separators here are in the constrained pure-link finite-group class only.
5. **Credits.** Internal mathematical inputs: earlier report Theorem 1/Lemmas A-E (flat-count and defect identity in 4D, `(H2)`, `BP_loc`, `(H1)`/`BP` failure); earlier report/339/342/345 (separator hierarchy, `D=15 log(N_G/|G|)` constants and scope warnings); in-progress C22 computation thread earlier report (finite-group census of `N_2,N_3,N_4`, which this report repairs/completes and extends). No external literature or code is used; all code here is new pure-stdlib code.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
