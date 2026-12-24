# Spin-network sign obstruction, cubical non-embeddability, and certified small-support positivity for SU(2) Wilson

**Campaign role:** independent alternate-framework proof/breach (spin networks, loop gas, cubical 2-complexes; not the coherence/moment-bootstrap line).
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `COUNTEREXAMPLE`, `OPEN`. No statement below is an actual 4D SU(2) Wilson mass-gap or continuum theorem; the Clay problem remains `OPEN`.

---

## 0. Result card

1. **Local seam obstruction recertified (`PROVED`).** The 4-fundamental link tensor has the orthogonal spin-channel decomposition
   \[
   T=P_0\otimes P_0+\tfrac13 P_1\otimes P_1
   \]
   (all 256 entries exact, trace 4), hence is positive semidefinite in the spin-channel basis, while in the four $\delta/\varepsilon$ pairing structures its coefficients are $(+\tfrac13,+\tfrac13,-\tfrac16,-\tfrac16)$. Therefore no nonnegative local $\delta/\varepsilon$ pairing/positive-loop-fugacity gas represents SU(2) Wilson at any $\beta>0$; the obstruction is class-qualified.

2. **New minimal closed degree-2 counterexample (`COUNTEREXAMPLE`, exact).** There is a closed square complex $K_5$ with **5 square faces, 10 links, 2 vertices, Euler characteristic $\chi=-3$ (nonorientable genus 5)**, every link of degree exactly 2, every pair of distinct faces sharing exactly one distinct link, every face having the lattice two-plus/two-minus incidence pattern, and
   \[
   \operatorname{Amp}_{K_5}(\tfrac12,\dots,\tfrac12)=-\frac{1}{256},\qquad
   I(K_5;\beta)=-\frac{1}{256}\,t_{1/2}(\beta)^5+O(\beta^7)=-\frac{\beta^5}{8192}+O(\beta^7)<0 .
   \]
   Thus **degree-2 (surface) support, pairwise single-edge intersection, and lattice face incidence are not enough for positivity**: orientability is essential. This sharpens the earlier abstract 4-face, 5-link example ($\operatorname{Amp}=-1/8$, orientation-parity obstruction $[2,2,2,3]$).

3. **Cubical non-embeddability lemma (`PROVED`).** In the standard cubical lattice $\mathbb Z^4$, the maximum size of a family of unit squares pairwise sharing edges with all shared links distinct is **3** (attained by three coordinate faces at a cube corner). Proof: two squares attached to opposite edges of a fixed unit square are disjoint. Since $K_5$ would require a 5-clique of this kind, **$K_5$ has no cubical embedding in $\mathbb Z^4$** (the older 4-face example is independently killed by its orientation-parity ledger). Brute-force clique search in a boxed neighborhood agrees (max 3; exact check E).

4. **Certified lattice-embeddable positivity up to the tested weights (`PROVED` finite exact).**
   - complete $1^4$ torus: all **63** nonempty closed supports have strictly positive exact amplitudes (minimum $1/4$; maximum $227/288$ at all six plaquettes);
   - all boundaries of unions of at most **4 unit cubes in $\mathbb Z^3$**: **5,246** distinct boundaries (4,437 with seam links of degree 4), all amplitudes strictly positive; the seam values are exact powers of 2 (4,261 of $2^{-16}$, 170 of $2^{-12}$, 6 of $2^{-8}$);
   - all boundaries of unions of at most **3 3-cells in $\mathbb Z^4$**: **16,595** distinct boundaries all with positive exact amplitude;
   - all boundaries of unions of at most **2 3-cells on the $2^4$ torus**: **2,080** distinct boundaries all positive (the 864 weight-12 seam classes have exact amplitude $1/256$).

5. **Status of global lattice positivity (`OPEN`).** Whether every closed cubical 2-cycle embedded in $\mathbb Z^4$ (or $2^4$/$L^4$ torus) has nonnegative amplitude for all $\beta$ is **not resolved**. No negative lattice-embeddable support was found; the counterexamples above are abstract square complexes failing geometric embeddability. Actual 4D SU(2) Wilson strong-coupling positivity/`(CF)_SN`/`(UCA*)` and the mass gap remain `OPEN`.

---

## 1. Exact framework

Let $A$ be a finite closed oriented 2-complex made of square faces. For a face $p$, write its four links cyclically in the lattice convention $(l_0,l_1,l_2,l_3)$ with signs $+,+,-,-$; the holonomy trace is $\operatorname{Tr}(U_{l_0}U_{l_1}U_{l_2}^{-1}U_{l_3}^{-1})$. For the SU(2) Wilson character expansion $e^{(\beta/4)\operatorname{Tr}U}=\sum_j c_j(\beta)\chi_j(U)$ one defines the connected-support coefficient
\[
I(A;\beta)=\int\prod_{\ell\in L(A)}dU_\ell\prod_{p\in A}\operatorname{Tr}(\text{holonomy}_p)
 =\sum_{\mathbf k}\Big(\prod_p t_{k_p/2}(\beta)\Big)\operatorname{Amp}_A(\mathbf k),
\]
where, in the normalization of the seam literature, $t_{1/2}(\beta)=\beta/2+O(\beta^3)$ is the single-plaquette activity; the all-fundamental term has $\mathbf k=(1,\dots,1)$ and is exactly $\operatorname{Amp}_A(\tfrac12,\dots,\tfrac12)\prod_p t_{1/2}(\beta)$. The exact all-fundamental amplitude is computed by the Temperley-Lieb/Weingarten slot formula: each link of degree $2m$ contributes $(m+1)!^{-1}$ times a sum over pairings of its $2m$ slots, and each closed loop contributes $2(-1)^{q/2}$ with its orientation sign.

Calibration (`checks.log` B): unit cube sphere $1/16$, two edge-touching cubes $1/256$, $2\times2$ slab sphere $1/16384$, ring torus of $32$ squares $2^{-32}$. For an orientable degree-2 closed surface of genus $g$ with $F$ faces, $E=2F$ links and $V=F+2-2g$ vertices, the formula gives $\operatorname{Amp}=2^{V-E}=2^{2-2g-F}>0$, consistent with the general degree-2 theorem.

---

## 2. Theorem 1 - local seam tensor and the class-qualified no-go

For $U\in SU(2)$ define $T^{efgh}_{abcd}=\int U_{ab}U_{cd}U^{-1}_{ef}U^{-1}_{gh}\,dU$. With $P_0((a,c),(e,g))=\frac12\varepsilon_{ac}\varepsilon_{eg}$ and $P_1=I-P_0$ (on the four pair indices $(a,c)$ and $(e,g)$), exact enumeration over all $2^8=256$ bit tuples gives (`checks.log` A):
\[
T=P_0\otimes P_0+\tfrac13 P_1\otimes P_1,\qquad \operatorname{Tr}T=4.
\]
Expanding $P_1\otimes P_1$ in the four $\delta/\varepsilon$ pairing structures gives coefficients $(\tfrac13,\tfrac13,-\tfrac16,-\tfrac16)$. Consequences (`PROVED`):
- $T$ is positive semidefinite in the orthogonal spin-channel basis (eigenvalues $1$ and $1/3$), so the local obstruction does **not** extend to arbitrary local invariant tensors;
- any representation of SU(2) Wilson at $\beta>0$ by a nonnegative local $\delta/\varepsilon$ pairing/loop gas is impossible (negative coefficients $-1/6$);
- the obstruction in the wider spin-channel class is necessarily global, as shown in §3-§4.

---

## 3. Theorem 2 - new degree-2 nonorientable counterexample $K_5$ (`COUNTEREXAMPLE`, exact)

Take links $0,\dots,9$ and faces (slots $0,1$ plus, $2,3$ minus):
```
p0 = [3, 6, 5, 0]
p1 = [9, 8, 6, 7]
p2 = [3, 8, 2, 1]
p3 = [4, 9, 0, 1]
p4 = [4, 5, 2, 7]
```
Exact facts (`checks.log` C):
1. every link appears in exactly 2 faces (degree 2);
2. every pair of distinct faces intersects in exactly one link (the 10 pairs give 10 distinct links);
3. no face list repeats a link; every face has the lattice two-plus/two-minus pattern;
4. the complex is **nonorientable**: none of the $2^5=32$ face-orientation assignments balances all link incidences (each degree-2 link needs opposite signs);
5. gluing edge orientations gives $V=2$ vertices, $E=10$, $F=5$, $\chi=V-E+F=-3$, i.e. a closed nonorientable surface of genus 5;
6. exact Temperley-Lieb evaluation gives
   \[
   \operatorname{Amp}_{K_5}(\tfrac12,\dots,\tfrac12)=-\frac{1}{256}.
   \]
   Since $t_{1/2}(\beta)=\beta/2+O(\beta^3)$,
   \[
   I(K_5;\beta)=-\frac{1}{256}\Big(\frac{\beta}{2}\Big)^5+O(\beta^7)
   =-\frac{\beta^5}{8192}+O(\beta^7)<0
   \quad(\beta>0\text{ small}).
   \]

**Meaning.** The earlier abstract $4$-face example has $\operatorname{Amp}=-1/8$ but is eliminated by both multi-link face sharing and an orientation-parity obstruction (`checks.log` D). $K_5$ shows that even a **genuine closed degree-2 square surface with pairwise single-link face intersections** has negative all-fundamental amplitude once it is nonorientable. Thus any positivity proof for SU(2) spin-network activities cannot rely on local tensor positivity, degree-2 link elimination, or pairwise-linear incidence alone: **orientability/geometric cubical constraints are load-bearing**. On the other hand $K_5$ is not a counterexample to the lattice Wilson measure because of Theorem 3.

---

## 4. Theorem 3 - cubical non-embeddability lemma (`PROVED`)

**Lemma.** Let $S$ be a unit square in $\mathbb Z^4$. Any two unit squares $S',S''\neq S$ that share the two opposite edges of $S$ (one each) are disjoint, hence do not share a link.

*Proof.* Let the opposite edges be parallel in direction $u$, lying in hyperplanes $x_v=0$ and $x_v=1$ (coordinates along the two axes of $S$; other coordinates fixed). A unit square $S'\neq S$ containing the edge at $x_v=0$ has all vertices with $x_v\le0$: it either extends in the same plane into $x_v\in[-1,0]$, or lies in another coordinate plane through that edge and keeps $x_v=0$. Similarly $S''$ containing the edge at $x_v=1$ has all vertices with $x_v\ge1$. Hence $S'\cap S''=\varnothing$ for units separated by one lattice step. (In the same plane the intervals $[-1,0]$ and $[1,2]$ are disjoint; in transverse planes $x_v=0$ and $x_v=1$ are disjoint; a square containing the edge at $x_v=0$ cannot extend into $x_v>0$ without coinciding with $S$.) $\square$

**Corollary (`PROVED`).** If unit squares $S_1,\dots,S_k$ in $\mathbb Z^4$ pairwise share links, and the shared link is distinct for each unordered pair (equivalently every link belongs to at most two of them), then $k\le3$.

*Proof.* Fix $S_1$. Each $S_j$ ($j>1$) shares one of the four edges of $S_1$ with $S_1$; the shared links are distinct, so the $k-1$ squares use distinct edges. If $k\ge4$, three or more edges of $S_1$ are used; among any three edges of a square two are opposite, giving two neighbors attached to opposite edges, contradicting the Lemma. Thus $k-1\le2$, $k\le3$. The bound is attained by three faces at a corner of a unit cube. $\square$

The exact clique search in a boxed neighborhood of $\mathbb Z^4$ agrees (`checks.log` E: max clique 3) and exhibits the cube-corner 3-clique. Since $K_5$ requires five faces pairwise sharing ten distinct links, $K_5$ cannot be embedded as a cubical subcomplex of $\mathbb Z^4$. Theorem 2 is therefore an **abstract complex / non-lattice** obstruction, not a counterexample to a cubical Wilson support.

---

## 5. Theorem 4 - certified lattice-embeddable positivity

All amplitudes below are exact rationals computed by the slot evaluator (`certify.py`; exhaustive logs).

1. **Complete $1^4$ torus (`PROVED` exact).** There are six plaquette cycles (one per coordinate plane pair) using links $0,1,2,3$; every nonempty subset of the six is a closed oriented square support. Exact evaluation of all $2^6-1=63$ supports gives strictly positive amplitudes: minimum $1/4$, maximum $227/288$ (all six plaquettes); single plaquette $1/2$; three mutually orthogonal planes $1/2$ (`checks.log` F; full table in `torus1.log`). Hence the smallest 4D SU(2) Wilson torus has no negative connected-support coefficient at all-fundamental level.

2. **$\mathbb Z^3$ polycube boundaries (`PROVED` finite exact).** Enumerating all translation classes of unions of $k\le3$ unit cubes allowing edge/vertex contacts yields **251** distinct boundary 2-complexes: 75 with all links degree 2 (positive closed surfaces) and 176 with degree-4 seam links. Exhaustive exact evaluation: all 251 strictly positive; seam amplitudes take exactly $2^{-8}$ (6) and $2^{-12}$ (170) (`checks.log` G1-G2). Extending to $k\le4$ cubes yields **5,246** distinct boundaries (809 degree-2, 4,437 seam), all strictly positive; seam values are $2^{-16}$ (4,261), $2^{-12}$ (170), $2^{-8}$ (6) (`s3denum4.log`).

3. **$\mathbb Z^4$ 3-cell boundaries (`PROVED` finite exact).** Enumerating all translation classes of unions of $k\le3$ 3-cells (all four hyperplane orientations) gives **16,595** distinct boundaries, all with strictly positive exact amplitude (`search_k3.log`: `distinct boundaries 16595 pos 16595 neg 0`). No negative lattice-embeddable support appears.

4. **$2^4$ torus boundaries (`PROVED` finite exact).** All boundaries of subsets of at most two 3-cells on the $2^4$ torus: **2,080** distinct boundaries (including 64 single-cell cube boundaries and 2,016 pair boundaries), all strictly positive; the 864 weight-12 seam classes decompose into 96 with degree histogram $(2^{16},4^4)$ and 768 with $(2^{20},4^2)$, all with exact amplitude $1/256$ (`torus2_k2.log`, `checks.log` G3).

5. **Not claimed:** these finite positivity checks do not prove global lattice positivity, nor any actual 4D Wilson estimate. A negative lattice-embeddable support may exist at higher weight; it was not found. The sharp remaining lens is: are nonorientable/geometrically frustrated cubical 2-cycles excluded at every weight by the cube-geometry (Theorem 3 gives only the local clique obstruction)? `OPEN`.

---

## 6. Consumer bridge and red-team audit

- **C08 spin-network/recoupling positivity:** Theorem 1 gives the exact positive spin-channel decomposition; Theorem 2 shows a pure local/degree-2 positivity statement is false without orientability; Theorems 3-4 separate abstract from cubical supports. Any `(CF)_SN`/`(UCA*)` claim must therefore state the lattice-embeddability/orientability hypothesis explicitly and cannot infer global activity positivity from local T-positivity or degree-2 graphs alone.
- **C07 polymer positivity:** the negative $\delta/\varepsilon$ coefficients and the $K_5$ degree-2 negative amplitude are exact obstructions to positive local pairing/loop-gas representations in their stated classes; they do not refute actual Wilson positivity because $K_5$ is not cubically embeddable and Wilson supports are cubical.
- **Agreement with the alternate-framework map:** consistent with prior tensor-network/stochastic-localization/loop-equation obstructions: no generic structural property (local positivity, degree-2 surfaces, moment/trace data, RP+area law) supplies the missing Wilson estimate. The exact missing lemma is an all-weight cubical positivity theorem or a counterexample at higher weight.
- **Red-team checks:** `checks.log` has 30 PASS / 0 FAIL, including evaluator calibration, all 256 seam-tensor entries, $K_5$ nonorientability (all 32 flips), vertex/Euler count, exact $-1/256$, and exhaustive small lattice counts. The $1^4$ minimum $1/4$ and maximum $227/288$ were independently re-derived. Labels: Theorems 1, 3 and finite Theorem 4 are `PROVED`; $K_5$ and $report$-184 are `COUNTEREXAMPLE`; global cubical positivity and all actual 4D SU(2) Wilson targets (`E`, `(H2)`, `(CF)_SN`, `(UCA*)`, mass gap) are `OPEN`.

---

## 7. Reproducibility

`python3 certify.py` (pure Python 3 stdlib, deterministic, reads no files) prints all checks and `SUMMARY: PASS=30 FAIL=0` (`checks.log`). Exact exhaustive scripts and logs in the working directory (`search.py`, `search3d_enum.py`, `torus2.py`, `s3denum4.log`, `search_k3.log`, `torus2_k2.log`, `torus1.log`) reproduce the counts above; all arithmetic uses `fractions.Fraction`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
