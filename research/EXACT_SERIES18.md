# report - Exact area-18 support/amplitude certification, complete \(\beta^{18}\) coarse-activity coefficient, Borel \(t=2\) table through cost 18, and legal-torus audit

**Slot:** report (C09, E1 Computation/Certification 1) · **Date:** 2026-12-23
**Scope:** exact finite-support character-series / spin-network certification for the one-step \(b=2\) coarse-plaquette activity \(E_{c1}(\beta)=\langle\chi_{1/2}(V_P)\rangle_{\mu^c}\) (formal strong-coupling series), its Borel \(t=2\) leading-log table, and exact restricted-sector arithmetic for the legal-torus \(a=2\) question. **No actual 4D SU(2) Wilson theorem, mass-gap theorem, continuum-limit theorem, or Clay-problem claim is made.**
**Labels:** `PROVED` = exact finite enumeration/audit, exact rational spin-network evaluation, or exact rational/algebraic computation reproduced in the submitted pure-stdlib scripts; `AUDIT`/`ERRATUM` = correction/refinement of inherited statements; `OPEN` = unresolved actual-Wilson or all-order statements. State labels once at the end.

---

## 0. Verdict at a glance

1. **`PROVED` (computer-assisted exact audit) - area-18 support inventory and symmetry decomposition.** The area-18 all-fundamental support list has **101,616** connected supports with mod-2 boundary equal to the \(2\times2\) coarse loop \(B_0\); with areas 4, 8, 10, 12, 14, 16 counts \((1,16,96,308,3424,16568)\) the cumulative total is **122,029**. Our independent audit verified for every listed support: distinct sorted plaquette set, exact boundary \(B_0\) (8 links), and link-connectivity (`logs/orbit_eval18.log`). Under the 64-element stabiliser of \(B_0\) (plane \(D_4\) about \((1,1)\) times transverse signed permutations), area 18 decomposes into **1,764 orbits** with size multiset \(\{16^{29},32^{309},64^{1426}\}\), summing to \(29\cdot16+309\cdot32+1426\cdot64=101,616\); areas \(4,8,10,12,14,16\) decompose into \(1,1,4,12,76,339\) orbits matching the inherited distributions exactly.

2. **`PROVED` (exact rational evaluation, two independent evaluators) - area-18 all-fundamental amplitudes and first negative amplitudes at area 18.** Evaluating every one of the 1,764 area-18 orbit representatives with exact oriented-epsilon DSU (`fund_integral_dsu`) and re-checking the negative orbits plus positive spot checks with the independent exact Gram-projector evaluator (`fund_integral_gram`) gives
   \[
   A_{18}=\sum_{|S|=18} A_S=\frac{41081}{16384},\qquad
   c_{R,18}=2^{18}A_{18}=657296,
   \]
   with exact weighted amplitude distribution
   \[
   128\!\left(-\frac1{262144}\right)+32\!\left(\frac1{524288}\right)
   +26880\!\left(\frac1{131072}\right)+73696\!\left(\frac1{32768}\right)
   +880\!\left(\frac1{16384}\right)=\frac{41081}{16384}.
   \]
   Areas 4-16 reproduce \(A_4=\frac18,A_8=\frac18,A_{10}=\frac{21}{32},A_{12}=\frac{77}{512},A_{14}=\frac{89}{64},A_{16}=\frac{15007}{4096}\) and their exact distributions. **New sign phenomenon:** the **128 supports in four size-32 orbits** with amplitude \(-1/262144=-2^{-18}\) are the first negative all-fundamental graph amplitudes in the series through area 18 (`logs/verify18_negatives.log`). Each has all support-plus-boundary link multiplicities equal to 2 (edge-manifold), \(V=22,E=40,F=18\), Euler characteristic \(V-E+F=0\), and is detected as nonorientable by boundary-orientation propagation (`logs/orientability18.log`). The positive-only amplitude sum is \(41089/16384\); the negative orbits contribute \(-1/2048\), reducing \(A_{18}\) by \(0.0195\%\) without changing its sign. **`AUDIT`/`ERRATUM` refinement:** the earlier statement that every support with max link multiplicity 2 has positive amplitude \(2^{V-E}\) requires a vertex-manifold/orientability hypothesis; edge multiplicity 2 alone is insufficient at area 18 (the four negative orbits already violate positivity).

3. **`PROVED` (exact rational series composition) - complete \(\beta^{18}\) coarse-activity coefficient.** Composing the exact Bessel-ratio series through order \(\beta^{18}\) with all fundamental areas \(4,\dots,18\) and the two cost-16 mixed-spin families (the cost-\(\le18\) mixed inventory is exhausted by Case A \(\frac{10}{81}\rho_{1/2}^4\rho_1^6\) and Case B \(\frac{3}{256}\rho_{1/2}^{13}\rho_{3/2}\); no area-18 mixed face contributes at cost 18) gives
   \[
   \boxed{\ E_{c1}(\beta)\big|_{\beta^{18}}
   =-\frac{5694677477}{547930452787200}
   \approx-1.039306621494105\times10^{-5}\ }.
   \]
   Exact decomposition:
   | contribution to \(\beta^{18}\) | exact value |
   |---|---:|
   | area-18 leading \(A_{18}(t_1)^{18}\) | \(41081/4294967296\) |
   | area \(\le16\) all-half corrections | \(-2729195033/136982613196800\) |
   | cost-16 mixed A correction | \(-65/4076863488\) |
   | cost-16 mixed B correction | \(-37/2013265920\) |
   | **all-half total** | \(-5675871557/547930452787200\) |
   | **full total** | \(-5694677477/547930452787200\) |
   The inherited \(\beta^{16}\) coefficient is re-confirmed exactly: \(-3427667/11415217766400\). The area-18 leading contribution is positive, while lower-area and mixed corrections dominate negatively; the full \(\beta^{18}\) coefficient is therefore negative and about \(34.6\times\) larger in magnitude than \(\beta^{16}\) (`logs/series18_exact.log`, `tables/series18_exact.csv`).

4. **`PROVED` (exact rational Borel leading-log algebra) - \(t=2\) table through cost 18; no leading-log cancellation.** For every term \(C\prod_f \rho_{n_f/2}^{m_f}\) the exact Borel \(t=2\) leading-log coefficient is
   \[
   C_{\log}(t=2)=-\frac{2}{\pi}\,C\prod_f(n_f+1)^{m_f}\sum_{n_f\ {\rm odd}}m_f ,
   \]
   giving `C_num = pi*C_log` by term:
   | term | activity cost | `C_num` | cumulative `C_num` |
   |---|---:|---:|---:|
   | area 4 all-half | 4 | -16 | -16 |
   | area 8 all-half | 8 | -512 | -528 |
   | area 10 all-half | 10 | -13440 | -13968 |
   | area 12 all-half | 12 | -14784 | -28752 |
   | area 14 all-half | 14 | -637952 | -666704 |
   | area 16 all-half | 16 | -7683584 | -8350288 |
   | area 18 all-half | 18 | **-23662656** | -32012944 |
   | mixed A | 16 | -11520 | -32024464 |
   | mixed B | 16 | -10752 | **-32035216** |
   Cumulative through cost 16 reproduces \(-8372560/\pi\). Through cost 18 the exact cumulative is
   \[
   C_{\log}(t=2)\big|_{\text{cost}\le18}=-\frac{32035216}{\pi}
   \approx-10197125.958833,\qquad 2|C_{\rm num}|=64070432
   \]
   in the lateral ambiguity \(2|C_{\rm num}|e^{-2\beta}(1+O(\beta^{-1}))\). **All `C_num` are negative**; no term or cumulative leading log cancels. The negative area-18 amplitudes reduce the area-18 leading-log numerator by \(4608/\pi\) relative to the positive-only sum (\(-23662656\) vs \(-23667264\), a \(0.0195\%\) partial cancellation) and never flip the sign. Every finite term is analytic in \(|t|<2\) with a non-removable branch at exactly \(t=2<c_*=3\pi^2/11=2.6917102912\); hence no uniform Borel disk \(|t|<c_r\) with \(c_r>c_*\) is available for the termwise graph truncation (`tables/borel_terms18.csv`). Full all-area/all-spin cancellation of the \(t=2\) branch remains `OPEN` (same obstruction as before; finite-support data cannot decide it).

5. **`PROVED` (restricted exact sectors) / `OPEN` (full legal-torus question) - legal-torus \(L\ge8\) \(a=2\) membership/atypical-value audit.** Exact arithmetic (`logs/legal_torus_audit.log`) certifies:
   - **Real \(\{0,\pi\}\) sector on \(L^4\), \(L\ge8\):** action \(A=2\) requires exactly one \(-I\) plaquette (each \(-I\) costs 2). A plaquette lies in 4 cubes; a single \(-I\) face makes those 4 cubes have odd cube parity, violating the 4D cube/Bianchi constraint (explicitly checked: 4 odd cubes). The link-star 6-face support is an exact cocycle with action \(6\cdot2=12\), so any nontrivial real \(\{0,\pi\}\) configuration has \(A\ge12\); \(A=2\) is impossible.
   - **Constant abelian flux on \(L^4\):** \(A_L=L^4(1-\cos(2\pi/L^2))\). Using \(1-\cos x\ge x^2/2-x^4/24\) and rational \(\pi\in[314159/100000,355/113]\), for all \(L\ge8\)
     \[
     A_L\ge 2\pi_{\rm lo}^2-\frac{2\pi_{\rm hi}^4}{3L^4}
     \ge \frac{192950127394921849667}{9782841660000000000}
     =19.723321\ldots>2
     \]
     (float values \(19.723359551,19.736077279,\dots\) for \(L=8,12,\dots\)).
   - **Lift of the nonlegal \((2,2,1,1)\) real action-2 saddle** to legal \(L^4\) has action \(2L^2\ge128\).
   - **Atypical values at infinity:** the affine toy \(f(x,y)=2+x+x^2y\) has no critical point yet \(f(t,-1/t)=2\) identically (exact check), showing that finite critical-value exclusion alone does not exclude an atypical value at \(2\); the 4D Wilson atypical-value set at \(2\) is not classified. Complex constant-link witnesses (including the quoted \(A_{\mathbb C}=-2\) numerical point) are not exact certificates and do not produce a legal \(L\ge8\) value \(2\).
   **Bottom line:** restricted real mechanisms on legal \(L\ge8\) tori all miss \(2\); membership of \(2\) in the full legal-torus critical-value set (non-\(\{0,\pi\}\) real, complex, atypical at infinity) and H2 convolution coincidences remain `OPEN`, with no actual-Wilson conclusion.

---

## 1. Method, inputs, and reproducibility

All computations use pure Python 3 stdlib (`fractions.Fraction`); no third-party imports. Inputs read-only: report area-18 support list `data18.txt` (122,029 lines; copied to `data/data18.txt` for reproducibility); inherited constants are recomputed rather than trusted. The spin-network evaluator `src/exact_eval.py` is adapted from report (same DSU and Gram methods; credit report).

Files in this package:
- `src/orbit_eval18.py` - audits boundary/connectivity/distinctness; constructs 64 symmetry permutations; orbit decomposition; exact amplitude on every orbit rep; writes `tables/allhalf_amplitudes18.csv`, `tables/orbits18.csv`, `logs/orbit_eval18.log`.
- `src/verify18_negatives.py` - independent Gram re-evaluation of the 4 negative orbits and positive spot checks; writes `logs/verify18_negatives.log`.
- `src/orientability18.py` - edge-manifold/Euler/orientability audit of the negative orbits; writes `logs/orientability18.log`.
- `src/series18.py` - exact Bessel-ratio formal series through \(\beta^{18}\), area-18 assembly, Borel leading-log table; writes `tables/series18_exact.csv`, `tables/borel_terms18.csv`, `logs/series18_exact.log`.
- `src/legal_torus_audit.py` - exact restricted-sector legal-torus arithmetic; writes `logs/legal_torus_audit.log`.
- `src/final_checks.py` - asserts all headline numbers; writes `logs/checks.log` (`PASS: counts, amplitude distributions, A18=41081/16384, 1764 orbits, beta18, Borel cumulative -32035216/pi, 4 negative size-32 orbits`).

**Reproduce:** `python3 src/orbit_eval18.py && python3 src/verify18_negatives.py && python3 src/orientability18.py && python3 src/series18.py && python3 src/legal_torus_audit.py && python3 src/final_checks.py`.

**Red-team / consumer bridge:** (i) The area-18 list is not re-enumerated in this slot; its exact boundary/connectivity/distinctness/orbit-partition audit is `PROVED`, and the area-18 count agrees with independent C09 enumerations. (ii) Exact amplitudes and series are certified two ways (DSU vs Gram for support integrals; independent formal-series composition agreeing with separate C09 \(\beta^{18}\) logs). (iii) The sign finding is a real structural correction at area 18: negative amplitudes exist, are confined to four size-32 orbits of edge-manifold supports with \(\chi=0\), and only partially cancel the area-18 leading Borel log. (iv) Nothing here replaces the full nonlinear all-area/all-spin Borel cancellation proof or the legal-torus complex/non-\(\{0,\pi\}\) analysis; those consumers must treat \(t=2<c_*\) and the legal-torus \(a=2\) gap as `OPEN`.

---

## 2. Exact label summary

`PROVED` (exact computer-assisted finite arithmetic): area-18 list audit and 64-symmetry orbit decomposition (101,616 supports; 1,764 area-18 orbits); exact all-fundamental amplitude distribution and \(A_{18}=41081/16384\), including the 128 negative supports; complete \(\beta^{18}\) coefficient \(-5694677477/547930452787200\) and exact breakdown; exact Borel \(t=2\) leading-log table through cost 18 with cumulative \(-32035216/\pi\); restricted legal-torus exclusions ({0,π} action-2 impossible, abelian flux >19.72, lifted saddle ≥128). `AUDIT`/`ERRATUM`: negative amplitude supports refine the inherited "max link multiplicity 2 implies positive \(2^{V-E}\)" statement; inherited \(\beta^{16}\), area≤16 distributions, and cost≤16 Borel cumulative are re-confirmed. `OPEN`: full all-area/all-spin Borel cancellation, full legal-torus \(a=2\) membership/atypical values, actual 4D SU(2) Wilson \(a=2\) branch/mass-gap/Clay problem.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
