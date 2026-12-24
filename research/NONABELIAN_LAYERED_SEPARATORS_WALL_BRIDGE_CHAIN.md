# report - C22 P4 Synthesis: Sharp nonabelian finite-group separators, layered defects, and the shortest mass-gap route/II bridge chain

**Slot:** report (C22 Proof/Breach 4, synthesis thread) · **Wave:** report · **Date:** 2026-12-23
**Labels used once at the end.** All `PROVED` gauge results live in constrained pure-link finite-group classes or abstract transfer/group theory; none is an actual finite-beta 4D SU(2) Wilson theorem.

## 0. Verdict at a glance

1. **Actual finite-beta 4D SU(2) Wilson: both cross-wall implications remain `OPEN`; Clay problem unsolved.** No actual-Wilson estimate is closed or refuted here. All new theorems are exact finite-group/group-algebra results, constrained pure-link separators, or conditional algebra in the repaired `SC-W*` chain.
2. **Theorem 1 (sharp universal finite-group defect, `PROVED`).** For every finite group G of order >= 2, with N_G:=|Hom(Z^4,G)|=#{pairwise commuting 4-tuples in G},
   **N_G >= 8 |G|, with equality iff G is isomorphic to Z_2.**
   Consequently the flat-constraint Haar-refinement measure on every fine torus side b L_0 has exact defect
   **D(G) = 15 log(N_G/|G|) >= 45 log 2 = 31.191623125..., equality iff G = Z_2**,
   improving report/338's universal lower bound 15 log(3/2)=6.081977 to the sharp value (factor >5.13; `D/(2/137) >= 2136.63`). The holonomy-label proof of `(H2)` exact (1,1,1), `BP_loc(n_k,1)` exponent (n0/L0)^4, and failure of `(H1)`/full `BP` extends verbatim from abelian to all finite groups using report Lemma D (which already proves the nonabelian `BP_loc` step; report §7.2's "PROOF SKETCH WITH GAPS" label for nonabelian `BP_loc` is stale and is adjudicated `PROVED` here).
3. **Theorem 2 (layered nonabelian amplification and central extensions, `PROVED`).** Let G be a central extension 1 -> N -> G -> Q -> 1 with N subset Z(G), section s:Q->G, and alternating commutator cocycle beta(q_i,q_j)=[s(q_i),s(q_j)] in N. Then N_G = |N|^4 A(Q,beta), where A(Q,beta) is the number of commuting 4-tuples q in Q with beta(q_i,q_j)=e for all pairs, and
   **D(G) = 15 [3 log|N| + log(A(Q,beta)/|Q|)].**
   For extraspecial p-groups of order p^{1+2n} (nonabelian for all n>=1), Q=F_p^{2n}, beta is the standard symplectic form, and A(Q,beta) has the exact isotropic-subspace formula
   A = sum_{d=0}^{min(4,n)} [ prod_{i=0}^{d-1} (p^{2n-i}-p^i) / |GL_d(p)| ] * prod_{i=0}^{d-1}(p^4-p^i).
   Certified values: (p,n)=(2,1): A=46, N_G=736, ratio 92, D=67.826829 (Q_8 and D_8); (2,2): A=3376, N_G=54016, ratio 1688, D=111.469495; (2,3): A=407296, N_G=6516736, ratio 50912, D=162.567809; (3,1): A=321, N_G=26001, ratio 963, D=103.050801; (3,2): A=252801, N_G=20476881, ratio 84267, D=170.126184. Direct products multiply ratios: N_{GxH}=N_G N_H, D(GxH)=D(G)+D(H); an m-layer stack G^m has D=m D(G), minimum 45 m log 2 for (Z_2)^m, so layered defect is unbounded discretely with layer number.
4. **Theorem 3 (forward separator for arbitrary nonabelian hidden-layer labels, `PROVED` in the constrained layered pure-link class; `COUNTEREXAMPLE` there).** For every nontrivial finite group K and every nonconstant real class function g on K with mean zero and variance v>0 (for nontrivial irreducible characters, v=1 for the sign/standard characters of S_3, 2D character of Q_8, 3D character of A_4, and sign of Z_2; v=1/2 for Z_q fundamental q>=3), a 4D product-over-time pure-link K-gauge model with hidden holonomy sigma uniform in K on non-path lines satisfies: time transfer rank one, E and FVC hold exactly (D=0); coarse pushforward is product Haar, so `(H1)` BP(n0,1) and all lower split steps (1,1) hold; for every fine cube of side n'=b n with L>=2n+4, an unaffected non-path line exists because (n'/M)^2=(n/L)^2 <1/4 <= 1-b^{-2}, so P_x f_4 = f_4 a.s. for all x and **E'_{n'}(f_4)=0 exactly**. Hence the top split requires v/C_A + 0 <= 0, i.e. **C_A=+infinity**, and full fine `BP(n',varpi)` fails for every varpi>0. Thus E+FVC+(H1)+RP/rank-one does not imply `(H2)_diag` or BP for any nontrivial finite group, nonabelian included. This sharpens report Theorem B's valid but non-sharp cube bound (9/16)(L0/n0) to exact zero for the same construction.
5. **Theorem 4 (shortened conditional bridge chain, `PROVED-CONDITIONAL` on repaired SC-W*).** Combining report's sharp Gram leading constant with the exact stepwise constant gives, under level-uniform
   alpha_j <= C_A^0 - m =: b,  beta_{0,j} <= 1+K_0/n_{j-1},  kappa_j <= K_1/n_{j-1},  K_1 < n_0,
   the exact admissible step constant R_n = (1+K_0/n)/(1-K_1/n) * (1 + b (K_1/n)/(m(1-K_1/n))), valid at every level (including n_0=2), product Gamma_R = prod_{r>=0} R_{2^r n_0} < infinity with explicit certified tail R_n <= 1 + K_plus/n for n>=n0. Hence `(H2)_diag` holds with C_A=C_A^0, Gamma=Gamma_R, and with `(H1)` gives diagonal BP(n_k,varpi), varpi = min(1/2,1/C_A^0)/Gamma_R; continuum gap m_* = 16 varpi/(625 e^2 ell) conditional on existence/nontriviality/regularity. At (K_0,K_1,n_0)=(1,1,2), optimized (b,m)=(1,1.837) gives Gamma_R=17.41597, **varpi=0.020239186**, gap coefficient 7.01203e-5/ell: a factor 7.36 over report's exact-Gamma_inf(5.5) value 2.749875e-3 and 2424 over its exp(11) value 8.35085e-6. Table for eight parameter rows below.
6. **Bridge verdict.** The shortest rigorous chain is: for actual Wilson, mass-gap route `E` <=> FVC <=> `(B_*)` (quoted earlier working reports); `SC-W*` + `(H1)` => `(H2)_diag` => diagonal `BP(n_k,varpi)` => continuum gap (conditional existence/regularity); conversely `FT-W*` (full gap + total trace at t*<l0 + multiplicity ceiling + sharp budget) + `(H2)/BP_loc` => `E` (quoted report/338, Theorem A envelope). The two structural implications fail in pure-link classes in both directions by Theorems 1 and 3; no pure-link, transfer, RP, or gap/multiplicity-free argument can close either actual-Wilson bridge. The only exact remaining Wilson inputs are the named `SC-W*` (level-uniform SDPI/Gram) and `FT-W*` (thermal/trace/multiplicity) hypotheses, both `OPEN`.

## 1. Theorem 1: universal sharp N_G bound and exact flat-constraint defect

**Definitions.** For a finite group G let n_G=|G|, k(G)=number of conjugacy classes, and
N_G := |Hom(Z^4,G)| = #{(g_1,g_2,g_3,g_4) in G^4 : g_i g_j=g_j g_i all i,j}.
For H<=G let c_3(H) be the number of ordered commuting triples in H. Let mu_G on G-links of Lambda_{bL_0} be product Haar conditioned on c_b(U) being flat (report (2.1)). Its exact defect is D(G)=15 log(N_G/|G|) (report Lemma B; report/338).

**Lemma 1.1 (`PROVED`).** For every finite group H:
(i) #commuting pairs in H = |H| k(H);
(ii) c_3(H)/|H| = sum_{[h] in Conj(H)} k(C_H(h)) >= k(H);
(iii) N_G/|G| = sum_{[g] in Conj(G)} c_3(C_G(g))/|C_G(g)|.
*Proof.* (i) #commuting pairs = sum_{a in H} |C_H(a)| = sum_{[a]} (|H|/|C_H(a)|)|C_H(a)| = |H| k(H). (ii) c_3(H)=sum_{h in H} #commuting pairs in C_H(h) = sum_{[h]} (|H|/|C_H(h)|)|C_H(h)| k(C_H(h)) = |H| sum_{[h]} k(C_H(h)) >= |H| k(H). (iii) group commuting 4-tuples by first coordinate g: the remaining triple lies pairwise commuting in C_G(g), so N_G=sum_g c_3(C_G(g))=sum_{[g]} (|G|/|C_G(g)|) c_3(C_G(g)). QED.

**Lemma 1.2 (`PROVED`).** If G is nontrivial and k=k(G), then:
- if k>=4: N_G/|G| >= 2k + |Z(G)|(k-2) >= 3k-2 >= 10;
- if k=3: either G is abelian of order 3 (ratio 27) or G is isomorphic to S_3 (ratio 126/6=21);
- if k=2: G is isomorphic to Z_2 (ratio 16/2=8).
*Proof.* Every central class [g] has C_G(g)=G and contributes c_3(G)/|G|>=k by Lemma 1.1(ii). Every noncentral class has C_G(g) proper and contains the nonidentity central element g of C_G(g) together with e, so k(C_G(g))>=2 and its contribution is >=2. Thus N_G/|G| >= |Z(G)| k + 2(k-|Z(G)|) = 2k + |Z(G)|(k-2), giving the k>=4 claim.

k=2: if G is abelian then |G|=k=2, so G=Z_2. If nonabelian, |Z|=1 (if |Z|=2, the remaining elements form one noncentral class of size |G|-2 dividing |G|: only |G|=4 with centralizer 2, impossible; if |Z|>=3 then k>=3) and there is one noncentral class of size |G|-1 dividing |G|, forcing |G|-1=1, |G|=2, abelian, contradiction; so no nonabelian k=2.

k=3: if G abelian then |G|=3. Suppose nonabelian. If |Z|>=3 then |Z|=3=k forces G=Z(G) abelian. If |Z|=2, the remaining |G|-2 elements form one noncentral class of size |G|-2 dividing |G|; writing m=|G|/(|G|-2) in Z, m>=2 and |G|-2>=2 gives m<2 for |G|>4, contradiction; |G|-2=1 gives |G|=3 abelian; |G|=4 nonabelian impossible. If |Z|=1, the two noncentral classes have sizes m,n>=2 dividing |G| with |G|=1+m+n. For |G|>6 the two largest proper divisors sum to at most |G|/2+|G|/3=5|G|/6<|G|-1; checking |G|<=6 gives only |G|=6 with {m,n}={2,3}, and the unique nonabelian group of order 6 is S_3. Direct enumeration gives N_{S_3}=126 (verified in checks.py; k=3). QED.

**Theorem 1 (`PROVED`).** For every finite group G of order >=2, N_G >= 8|G| with equality iff G=Z_2. Hence D(G)=15 log(N_G/|G|) >= 45 log 2 = 31.191623125... with equality iff G=Z_2.
*Proof.* Combine Lemmas 1.1-1.2: k>=4 gives >=10>8; k=3 gives 21 or 27; k=2 gives 8 at Z_2. Equality only Z_2. QED.

**Corollary 1.3 (`PROVED` in constrained pure-link class).** For every finite group G with |G|>=2, mu_G has (H2) exact (1,1,1), BP_loc(n_k,1) exponent (n0/L0)^4, (H1)/full BP fail for every positive constant, and D>=45 log 2 > 2/137 (=31.1916 vs 0.0145985, factor >=2136.6). The extremal group is Z_2 (report's 45 log 2), and every nonabelian G is strictly worse (>=15 log 21 = 45.667837 at S_3). This proves `(H2)_diag + BP_loc` does not imply E for every finite group with a sharp universal bound, and confirms the nonabelian BP_loc step via report Lemma D (its gauge-invariant label [h(V)] is the conjugacy class of the four holonomies; the local-function conditional expectation F(V) is independent of V by piecewise-constant lifting of a coarse trivializing gauge transformation; the split bound on L^2(sigma(Z))^perp gives epsilon=(n0/L0)^4).

## 2. Theorem 2: layered central extensions and extraspecial exact defects

**Theorem 2 (`PROVED`).** Let 1 -> N -> G -> Q -> 1 be exact with N <= Z(G), choose a section s:Q->G, and let beta:QxQ->N be the alternating commutator map beta(q,q')=[s(q),s(q')]. Then
N_G = |N|^4 A(Q,beta), A(Q,beta):=#{ (q_1,...,q_4) in Q^4 : [q_i,q_j]=e and beta(q_i,q_j)=e for all i,j },
and D(G)=15 [3 log|N| + log(A(Q,beta)/|Q|)].
*Proof.* A 4-tuple g_i=n_i s(q_i) projects to commuting q_i iff its image in Q commutes; since N is central, [g_i,g_j]=[s(q_i),s(q_j)]=beta(q_i,q_j) independently of the n_i. Every valid q-tuple has exactly |N|^4 commuting lifts; an invalid one has none. Divide by |G|=|N||Q|. QED.

**Product/layer stack (`PROVED`).** N_{GxH}=N_G N_H (a 4-tuple commutes iff each component does); hence D(GxH)=D(G)+D(H). The m-layer stack G^m satisfies D(G^m)=m D(G); for (Z_2)^m, D=45 m log 2 -> infinity. This gives exact nonabelian layered model families (take any nonabelian H) with linearly amplified defect while (H2) exact and BP_loc remain those of the product? For direct product the flat-constraint measure is the product of the layer flat-constraint measures (coarse flat iff each layer flat), and both conditions hold layerwise; defect adds.

**Extraspecial p-groups (`PROVED` exact arithmetic).** Let p be prime, n>=1, and G be the extraspecial p-group of order p^{1+2n} with center N=Z_p and Q=F_p^{2n} carrying the standard nondegenerate alternating form beta(v,w)=x.y'-x'.y (group law (x,y,z)(x',y',z')=(x+x',y+y',z+z'+x.y')). Valid q-tuples are those whose F_p-span is totally isotropic. Counting ordered independent isotropic d-tuples gives prod_{i=0}^{d-1}(p^{2n-i}-p^i); dividing by |GL_d(p)| gives I_d isotropic d-subspaces, and each fixed d-space is spanned by prod_{i=0}^{d-1}(p^4-p^i) ordered 4-tuples; summing d=0..min(4,n) gives A. Certified table:

| (p,n) | order | A | N_G | N_G/|G| | D(G) |
|---|---:|---:|---:|---:|---:|
| (2,1) Q_8, D_8 | 8 | 46 | 736 | 92 | 67.826829 |
| (2,2) | 32 | 3376 | 54016 | 1688 | 111.469495 |
| (2,3) | 128 | 407296 | 6516736 | 50912 | 162.567809 |
| (3,1) | 27 | 321 | 26001 | 963 | 103.050801 |
| (3,2) | 243 | 252801 | 20476881 | 84267 | 170.126184 |

Brute-force commuting-tuple enumeration independently matches 736 for both Q_8 and D_8, 54016 for Heisenberg(2,2) order 32, 26001 for Heisenberg(3,1) order 27, and 126/576/2016-style values for S_3/A_4 etc. in checks.py.

## 3. Theorem 3: forward separator for arbitrary nonabelian hidden labels

Let K be a nontrivial finite group, b>=2 (take b=2 for the top dyadic step; b=2^k gives the composite side-b top map), L>=2n+4, M=bL, n'=bn, and let g:K->R be a class function with E_{sigma~Unif K}g(sigma)=0 and v:=Var g>0. (For finite K, any nonconstant real class function with mean zero qualifies; irreducible characters Re chi work; if chi complex, use Re chi or chi+conj. Exact variances in checks.py: Z_2 sign, S_3 sign and standard, Q_8 2D, A_4 3D all mean 0 variance 1.)

**3D slice construction.** On the 3D spatial torus Lambda_M^3 with links U_{x,mu} in K (mu=0,1,2; direction 0 is the Polyakov direction), call (x,mu) a path link iff x_nu is a multiple of b for every nu != mu. Give all path links i.i.d. uniform K variables independent of sigma~Unif K and i.i.d. vertex gauges ghat(x)~Unif K. Define the seam flat connection h_sigma by h_sigma(x,0)=sigma if x_0=0 and e otherwise, and h_sigma(x,mu)=e for mu=1,2. On all non-path links set U_{x,mu}=ghat(x) h_sigma(x,mu) ghat(x+e_mu)^{-1}. This is a probability measure on K-links.

For y in S:={y in Z_M^2 : y_1,y_2 are not both multiples of b}, let P_y be the direction-0 line product and g_y=g(P_y). Every link on the line through y is non-path (path criterion depends only on transverse coords), so the product telescopes over the seam: P_y=ghat(0,y) sigma ghat(0,y)^{-1}, hence g_y=g(sigma)=:X independent of y because g is a class function. Set f:=g(sigma). Then E f=0 and Var(f)=v.

**3D coarse pushforward.** For the side-b straight-path block map c_b, every coarse direction-mu link path at a base point with all coordinates multiples of b consists entirely of path links (transverse coordinates stay multiples of b), and these paths partition the path links. Their products are i.i.d. uniform on K (product of b independent uniform variables). Hence (c_b)_* mu_sp is product Haar on Lambda_L^3.

**4D product-over-time assembly.** On Lambda_M^4 (time coordinate x_0 and spatial coordinates 1,2,3; spatial torus side M), take temporal links (direction 0) i.i.d. uniform K; independently for each time slice x_0=t take an independent copy mu_sp^{(t)} of the 3D slice measure. This is pure-link K-valued and gauge invariant. Its time transfer operator is rank one T phi = int phi d mu_sp, so all excited traces vanish, theta_i=0, D=0, E and FVC hold on every torus and box. Coarse pushforward under side-b c_b in all four directions is product Haar: coarse temporal links are products of b independent uniform temporal links, coarse spatial links at coarse time y_0 use path links in the fine time slice x_0=b y_0 (since base points have all coordinates multiples of b), all independent uniform; so `(H1)` BP(n_0,1) holds and all lower dyadic pushforwards remain product Haar with exact S(n',n;1,1). Thus reflection positivity/rank-one, `(H1)`, and all lower split steps hold.

**Exact cube zero and C_A=infinity.** Put f_4(U):=f(U restricted to time slice x_0=1) (slice 1 is not a multiple of b since b>=2). The coarse map c_b uses only time slices with x_0 multiple of b and temporal links, so f_4 is independent of c_b: F_f=E[f_4|c_b]=E f=0 and mu(Var(f_4|c_b))=v. For the fine 4D cube V_x of side n', if V_x misses slice 1 then f_4 is outside-measurable and (f_4-P_x f_4)=0. Exactly n' time anchors meet slice 1; for them, time/other slices are independent, so conditioning reduces to the 3D cube conditional expectation P^3_{x_sp} on slice 1, giving
E'^{(4)}_{n'}(f_4)=E'^{(3)}_{n'}(f)=n'^{-3} sum_{x_sp} mu_sp((f-P^3_{x_sp} f)^2).
Every 3D cube footprint in the two transverse directions has at most (n')^2 points, while |S|=M^2-L^2=M^2(1-b^{-2}) >= (3/4)M^2. Since (n'/M)^2=(n/L)^2<1/4 (from L>=2n+4) we have (n')^2 < |S|. Choose y in S outside the transverse footprint; the entire direction-0 line through y lies outside V_{x_sp}, and its product P_y determines g(sigma)=f (class function). Thus f is measurable from links outside V_{x_sp}, so P^3_{x_sp}f=f a.s. for every translate, and **E'_{n'}(f_4)=0 exactly**.

The top split inequality S(n',n;C_A,C_B) at this step (fine cube n'=bn, coarse cube n; for b=2 the top dyadic step n_k=2 n) applied to f_4 reads v/C_A + 0 <= 0, forcing **C_A=+infinity** independent of C_B. Also full fine BP(n',varpi) fails for every varpi>0 since E'_{n'}(f_4)=0<varpi v. This proves:
- For every nontrivial finite group K (nonabelian included), E+FVC+(H1)+RP/rank-one transfer does NOT imply `(H2)_diag` or BP in the constrained layered pure-link class.
- The construction also works with a genuinely nonabelian hidden-layer label: take K nonabelian and g a nontrivial irreducible character; sigma ranges over all of K, not merely a cyclic direct factor.
- report Theorem B's bound C_A >= (9/16)(L0/n0) is valid but not sharp; for the same construction the exact value is E'=0 and C_A=+infinity (already implicit in report's exact cube-conditional-expectation argument; record as sharpening, not an error).

## 4. Theorem 4: shortened SC-W* bridge chain with exact product constants

**Hypotheses (`SC-W*`, same as report/338, `QUOTE`/`PROVED-CONDITIONAL`).** There exist C_A^0>1, m>0, K_0,K_1>=0 such that along every legal dyadic tower level j=1..k, every intermediate law, uniformly in torus, cutoff, tuning and level, with coarse side n=n_{j-1} and fine side n'=2n:
alpha_j <= C_A^0 - m =: b,  beta_{0,j} <= 1+K_0/n,  kappa_j <= K_1/n,  and K_1<n_0 (so kappa_j<=1/2<1 for all j).

**Theorem 4 (`PROVED` algebra; `PROVED-CONDITIONAL` for the Wilson bridge).** Under these hypotheses, set
R_n := (1+K_0/n)/(1-K_1/n) * (1 + b (K_1/n)/(m(1-K_1/n))).
Then at every dyadic step S(2n,n; C_A^0, R_n) holds (where R_n is the sharpened Gram sufficient constant using the exact bounds), the product
Gamma_R := prod_{r=0}^infinity R_{2^r n_0} < infinity,
so `(H2)_diag` holds with C_A=C_A^0 and Gamma=Gamma_R. If `(H1)` BP(n_0,varpi_0) holds (e.g. varpi_0=1/2), Cor. 102/composition gives BP(n_k,varpi) with varpi=min(varpi_0,1/C_A^0)/Gamma_R, and conditional on a Def.-44 diagonal limit, nontriviality and bounded-Z/AC regularity the continuum spectral gap is m_* = 16 varpi/(625 e^2 ell).

*Proof.* Using delta^2 <= alpha beta kappa/(1-kappa) <= b beta kappa/(1-kappa) and beta <= beta_0/(1-kappa), the Gram criterion (C_A^0-alpha)(C_B-beta)>=delta^2 is satisfied whenever C_A^0-alpha>=m and C_B>= beta_0/(1-kappa)*(1+b kappa/(m(1-kappa))) <= R_n. The product converges because R_n=1+K_lead/n+O(n^{-2}) with K_lead=K_0+K_1+b K_1/m and sum_r 1/(2^r n_0)<infinity. For a certified tail, put X=K_1/n_0<1, d=b/m; for all n>=n_0, 1/(1-x)<=1+x/(1-X) and 1+d x/(1-x)<=1+d x/(1-X) with x=K_1/n, yielding R_n <= 1+K_plus/n with
K_plus = K_0 + (1+d)K_1/(1-X) + [d K_1^2/(1-X)^2 + (1+d)K_0 K_1/(1-X)]/n_0 + d K_0 K_1^2/(n_0^2(1-X)^2);
hence the tail after J factors is <= exp(2 K_plus/(2^J n_0)), making each table row a certified interval. QED.

**Certified table (Decimal 60-digit products, J=220, tail-1 <1e-50; optimization over b>=1 by golden section, then exact Decimal evaluation at rounded (b,m)).**

| (K_0,K_1,n_0) | b=C_A^0-m | m | u=C_A^0 | K_lead | Gamma_R | varpi | gap coeff 16 varpi/(625 e^2) |
|---|---:|---:|---:|---:|---:|---:|---:|
| (1,1,2) | 1 | 1.837 | 2.837 | 2.544 | 17.41597 | 0.020239186 | 7.01203e-5 |
| (0,1,2) | 1 | 1.837 | 2.837 | 1.544 | 7.30465 | 0.048254895 | 1.67183e-4 |
| (1,1,4) | 1 | 1 | 2 | 3 | 4.76473 | 0.10493769 | 3.63565e-4 |
| (0,1,4) | 1 | 1 | 2 | 2 | 2.99765 | 0.16679713 | 5.77883e-4 |
| (0,0.5,2) | 1 | 1 | 2 | 1 | 2.99765 | 0.16679713 | 5.77883e-4 |
| (1,0.5,2) | 1 | 1 | 2 | 2 | 7.14710 | 0.069958459 | 2.42377e-4 |
| (0,1,10) | 1 | 1 | 2 | 2 | 1.51309 | 0.33044989 | 1.14487e-3 |
| (1,0.125,2) | 1 | 1 | 2 | 1.25 | 3.07800 | 0.16244322 | 5.62798e-4 |

**Comparison.** At the headline row (K_0,K_1,n_0)=(1,1,2), report's exact-Gamma_inf(5.5) value (using old K=11) was varpi=2.749875e-3; ours is 0.020239186 (factor 7.36). Its naive exponential majorant exp(11) gave 8.35085e-6; ours is factor 2424. report's exponential-bound table value 0.02786294 at (1,1,2) is not used: the exponential majorant exp(2K/n0) is claimed there only for sufficiently large starting level, while the exact product R_{2^r n_0} used here is valid at every level, including n_0=2, where R_2=6 (for K_0=K_1=b=m=1) exceeds 1+K/n. Thus Theorem 4 is safe at small n_0 and strictly improves the certified constants over the safe old-K exact product.

**Full shortest chain (with labels).**
1. mass-gap route `E` <=> FVC exact package <=> single-cubic `(B_*)` (`QUOTE` report, report; constants theta_*=0.007353207196, eta_*=e^{1/2055}-1=4.867364e-4).
2. `E` + `SC-W*` => `(H2)_diag` => diagonal `BP(n_k,varpi)` => continuum gap m_*=16varpi/(625e^2 ell) (Theorems 4, conditional on existence/nontriviality/regularity; actual Wilson `OPEN`).
3. `(H2)+BP_loc` + `FT-W*` => `E`; `FT-W*` total-trace/full-gap/multiplicity budget: full gap Delta_i>=m_i, total excited trace theta_i(t*)<=Theta_i, multiplicity <=M_i, and sum_i w_i g_{M_i}(min(Theta_i e^{-m_i(l0-t*)},M_i)) <= 2/137, with g_M(X)=2log(1+X)-log(1+X^2/M) (report/338 Theorem A; sufficient sharp envelope; actual Wilson `OPEN`). Literal FT-W false (finite-spectrum witnesses A-D, quoted), zero-flux-only/twist versions refuted.
4. Pure-link structural separators: mass-gap routeI direction fails via Theorem 1 (all finite G, sharp D>=45 log 2); mass-gap route direction fails via Theorem 3 (all nontrivial finite K, E'=0, C_A=infinity). Single-orbit flat control has all Wall-II conditions and D=-15 log|G|<0 but loses RP, so it does not refute `(H1)+(H2)+BP_loc=>E`.
5. No actual finite-beta 4D SU(2) Wilson bridge input is proved; top-tier/a candidate result count 0 for this report.

## 5. Errata, adjudications, and consumer notes (single bullet each)

- **Adjudication report §7.2 (nonabelian BP_loc):** the label `PROOF SKETCH WITH GAPS` for nonabelian finite G is stale; report Lemma D proves BP_loc(n_k,1) for every finite group G, with the conjugacy-class holonomy label and piecewise-constant coarse-to-fine gauge lifting. No gap remains in the constrained reverse separator for arbitrary finite G. All finite-group rows of report/338 are confirmed; our Theorem 1 adds the sharp universal lower bound.
- **Sharpening (not errata) report Theorem B:** the bound E'^{(3)}_{n'}(f) <= (16/9)(n'/M) sigma^2 and C_A >= (9/16)(L0/n0) is valid, but the unaffected-line argument gives P_x f=f a.s. and E'=0 exactly; C_A=+infinity for the same model. This agrees with report §4.2's exact-zero argument.
- **Convention audit:** report's c_4(G) equals N_G of earlier working reports; values Q_8,D_8:736; A_4:576; S_3:126; S_4:2016; Z_2:16 all match brute force and c_4(G)>=2|G|-1 is superseded by N_G>=8|G|.
- **Constant audit:** report's table at n_0=2 should not be quoted from the exponential majorant alone; use the exact product Gamma_R here. Exact f'(t)=2(1-t)/((1+t)(1+t^2)) and all trace/twist constants inherited unchanged (theta_*=0.0073532072, eta_*=4.867364e-4, Gamma_inf(5.5)=181.8264, Gamma_inf(1.5)=3.42758).
- **External scope:** no external result used as a theorem input; existing external status (Clay unsolved; an external public claim package existence only, etc.) is unchanged and no external license material is copied.

## 6. Reproducibility

Run from the slot directory: `python3 checks.py > checks.log`. Output log contains all PASS lines and final `SUMMARY: ALL report CHECKS PASSED` (exit 0). Script is pure Python 3 stdlib (`fractions`, `decimal`, `itertools`, `math`), deterministic, no file reads, no network; run time ~20 s dominated by exhaustive 27^4 and 32^4 commuting-tuple enumerations. It verifies exact N_G for Z2,Z3,Z4,V4,S3,Q8,D8,A4,Heisenberg(2,2), Heisenberg(3,1); extraspecial formula A, N_G, ratios and central log identity; product/m-layer laws; character variances (S3, Q8, A4); forward geometry counts and legal inequalities; SC-W R_n product, certified tails, optimized varpi table, and comparison factors.

## 7. Exact labels

- **PROVED:** Theorem 1 (N_G>=8|G|, equality iff Z_2; sharp universal D(G)>=45 log 2); Lemma 1.1/1.2; Corollary 1.3 (reverse separator constants for all finite G, citing report Lemma D for BP_loc); Theorem 2 (central-extension N_G formula, product/layer scaling, extraspecial isotropic formula and table); Theorem 3 (forward nonabelian layered separator: E/FVC/rank-one+H1 but E'=0 and C_A=infinity); Theorem 4 algebra (exact R_n product, Gamma_R, tail majorant).
- **PROVED-CONDITIONAL:** Theorem 4 end-to-end SC-W* bridge `(H1)+SC-W* => (H2)_diag => BP(n_k,varpi) => continuum gap`, conditional on the named level-uniform SDPI/Gram hypotheses and existence/nontriviality/regularity package.
- **COUNTEREXAMPLE:** constrained pure-link finite-group separators of Theorems 1-3 (not finite-beta Wilson Gibbs measures): `(H2)_diag+BP_loc` not imply E; `E+FVC+(H1)+RP/rank-one` not imply `(H2)_diag` or BP.
- **QUOTE:** report FVC, report `(B_*)`, report Lemma D and flat counts, report sharp Gram closure and exact-zero forward argument, report multiplicity envelope and FT-W* budget, external existence context.
- **OPEN:** actual finite-beta 4D SU(2) Wilson `SC-W*`, `FT-W*`, E, `(H2)_diag`, BP_loc, continuum mass gap, Clay problem; no actual-Wilson top-tier/a candidate result implication proved or refuted.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
