# Line-locked print certificate for complex-\(B\) holomorphy in Balaban RG1/RG2

## Integrator card

- **Claims and labels.**
  - `PROVED` (page-locked printed-source verdict): the published page images of T. Balaban, *Renormalization Group Approach to Lattice Gauge Field Theories II. Cluster Expansions*, Commun. Math. Phys. **116** (1988) 1-22, DOI `10.1007/BF01239022`, printed Lemma 1 (p. 9, (1.33)-(1.36)) and Lemma 2 (p. 11, (1.41)-(1.43)) state that \(\mathbf V'_k(Y,\mathbf U,\mathbf J,B)\) and \(\mathbf V_k(Y,\mathbf U,\mathbf J,B)\) are “defined and **analytic** on the space”
    \[
    \mathbf U^c_{k+1}(Y,(1+\beta)\alpha_0,(1+\beta)\alpha_1,\alpha_0)\times\{B:|B|<\varepsilon_1g_k^{-1}\ \text{on }Y\}. \tag{1.34}
    \]
    The printed proof body (pp. 5-7, 10) explicitly uses \(\mathfrak g^c\)-valued functions, complex-valued \(s(Y_0)\), the fixed-point map \(B'=g_kCB-h\widetilde D(g_kCB)\) (1.19), the bound \(g_k|B|<\varepsilon_1\) (1.20), and states on p. 6 that \(\mathbf H_k(s(Y_0),B')\) is “an analytic function of \(s(Y_0),B\), for \(|s(Y_0)|\le e^{\kappa_1}\) and \(g_k|B|<\varepsilon_1\).” The same paper's Part I, *Renormalization Group Approach to Lattice Gauge Field Theories I*, Commun. Math. Phys. **109** (1987) 249-301, DOI `10.1007/BF01215223`, printed pp. 251-252 and 262-263, defines \(G^c,\mathfrak g^c\) and the space \(\mathbf U^c_j(X,\alpha_0,\alpha_1,\gamma_0)\) as the union of orbits of configurations with \(U\) valued in \(G^c\) and \(J\) valued in \(\mathfrak g^c\), and states that \(\mathbf E^{(j)}(X,g_{j-1},U,J)\) is “defined and analytic on the space \(\mathbf U^c_j(X,\alpha_0,\alpha_1)\).”
  - `PROVED` (line-locked source cross-check): the manuscript TeX source of Smith's theorem states (B3)(b) that \(\mathcal V_U,\mathcal W_U\) are “holomorphic and independent of \(g\)” on \(\{|z(b)|<\varepsilon_1\}\), real for real arguments, citing exactly Balaban RG2 (1.33)-(1.43); (B5) states the activities are “holomorphic on the complex domains,” citing Lemmas 1-2 and (1.33)-(1.36), (1.41)-(1.43); the proof uses Cauchy's estimate on complex lines through \(z\).
  - `PROVED-CONDITIONAL` (downstream): complex-\(B\) holomorphy of the printed RG2 activities is now print-locked at the page-image level; the downstream activity packaging and Wilson-chain steps remain conditional on the printed inputs. **No actual 4D SU(2) Wilson closure, `(O4c)` theorem, `B_eff` value, mass gap, or continuum claim is made.**
- **Scope.** Primary-source page-image audit and machine-checkable certificate for the printed complex-\(B\) statements; no new analyticity proof beyond the printed statements, no counterexample, no lattice-dynamics conclusion.
- **Constants.** RG2: 22 pages, 2,267,099 bytes, SHA-256 `5ce83489877f4315a831899d2460e1941caaa9a5620111eef04666b351c5cb47`; RG1: 54 pages, 5,473,440 bytes, SHA-256 `744262cb3f4a6a4f9cc7c806c993e2fac773591ebc1dd3c261e10dab4abcedb7`; printed domain (1.34) as displayed above; printed analyticity domain \(g_k|B|<\varepsilon_1\) and \(B'\)-domain \(\{B':e^{16\kappa_1}|B'|\le a_1\text{ on }Y\}\); 12 locked claims, 48 line locators; verifier baseline `PASS=771 FAIL=0`, public certificate `PASS=793 FAIL=0`; corruption suite 60/60 mutations rejected, 0 escapes (two clean baselines + 60 mutations = `PASS=62 FAIL=0`).
- **Files.** `REPORT.md`; `print_lock_certificate.json` (working full certificate); `public_certificate.json` (submitted as `COMPLEX_B_RG2_PRINT_LOCK_CERTIFICATE.json`); `build_certificate.py`; `verify_print_lock.py`; `run_corruption_tests.py`; `checks.log`; rendered page/crop PNGs in the working corpus (publisher PDFs are not redistributed; images are verification renders only).
- **One-line public summary.** Page-image-locked certificate showing that Balaban's published RG2 Lemmas 1-2 and Part I's definition of \(\mathbf U^c_j\) explicitly print joint analyticity in complex \(B\) on the displayed domain, removing the OCR-only doubt with hash-pinned page/crop locators and a corruption-tested verifier.
- **Opening exploited -> result -> ledger change.** Opening: the prior wave left complex-\(B\) holomorphy `PROVED-CONDITIONAL` on an OCR reading of RG2 (`rg2.txt`), with strict print-only `OPEN` at the joint-holomorphy input because OCR printed `W_{k+1}` for the actual printed \(\mathbf U^c_{k+1}\) and no page-image lock existed. Result: published RG2 and RG1 PDFs were acquired and page-locked; the actual printed domain (1.34), proof-body analyticity sentence (p. 6), Part I definition of \(\mathbf U^c_j\) (p. 262), and Smith TeX lines (B3)(b)/(B5) are recorded with hashes, OCR bounding boxes, visual transcriptions, and a deterministic verifier; all corruption mutations rejected. Ledger change: the complex-\(B\) holomorphy / line-level print-lock item moves from “OCR-only conditional; strict print-only open” to **line-locked printed complex-\(B\) holomorphy** at source-verdict level; downstream remains conditional and all actual-Wilson targets remain OPEN.

---

## 1. Source identity and provenance

Two published primary PDFs were used (open-access publisher scans via Project Euclid, Springer-Verlag copyright; short quotations only, no page images copied into the public package):

| Source | Citation | DOI / Euclid | Pages | Bytes | SHA-256 |
|---|---|---|---:|---:|---|
| RG2 | T. Balaban, *Renormalization Group Approach to Lattice Gauge Field Theories II. Cluster Expansions*, Commun. Math. Phys. **116** (1988) 1-22 | `10.1007/BF01239022` / `cmp/1104161193` | 22 | 2,267,099 | `5ce83489877f4315a831899d2460e1941caaa9a5620111eef04666b351c5cb47` |
| RG1 | T. Balaban, *Renormalization Group Approach to Lattice Gauge Field Theories I. Generation of Effective Actions in a Small Field Approximation and a Coupling Constant Renormalization in Four Dimensions*, Commun. Math. Phys. **109** (1987) 249-301 | `10.1007/BF01215223` / `cmp/1104116842` | 54 | 5,473,440 | `744262cb3f4a6a4f9cc7c806c993e2fac773591ebc1dd3c261e10dab4abcedb7` |

The RG2 title page image prints `Commun. Math. Phys. 116, 1-22 (1988)`, `© Springer-Verlag 1988`, and the RG2 title/author line; both PDFs are 432-433 × 684 pt page scans with an ABBYY FineReader text layer. **The text layer is used only for line locators; the rendered page images are authoritative.** OCR defects corrected by visual inspection include: RG2 p. 9 prints `U^c_{k+1}` where the OCR text layer has `W k+`; pp. 7/10 print primed \(\mathbf U'^c_{k+1}\) (larger box) and \(\mathbf U^c_{k+1}\) (for \(Y\)); p. 6 prints \(\widetilde D\) in (1.19) where OCR drops the tilde; p. 11 prints displays (1.42)-(1.43) that the OCR layer drops or garbles.

## 2. Page-locked statements

Each quotation below was verified on the rendered page image and recorded in `print_lock_certificate.json` together with the OCR line bounding boxes from the PDF text layer; the verifier re-extracts those boxes and checks the OCR text and coordinates.

### 2.1 RG2 proof body (pp. 5-7, 10)

- **p. 5.** “Let us start with a bound for the function \(H(s(Y_0))X\), \(X\) is an arbitrary \(\mathfrak g^c\)-valued function on \(Y_0^{(k)}\), the parameters \(s(Y_0)\) are complex valued and satisfy the bound \(|s(\Delta)|\le e^{\kappa_1}\) for \(\Delta\subset Y_0\setminus\square^4\), \(\kappa_1\) is a sufficiently big positive number.”
- **p. 6, (1.19)-(1.20).** \(B'=g_kCB-h\widetilde D(g_kCB)\) and \(|B'|\le O(1)g_k|B|+4C_2(O(1)g_k|B|)^2\le C_1g_k|B|<C_1\varepsilon_1\), “where \(C_1\) is an absolute constant, and \(g_k|B|<\varepsilon_1\).”
- **p. 6, bottom sentence.** “Gathering together the above statements and estimates we obtain that \(\mathbf H_k(s(Y_0),B')\) is an analytic function of \(s(Y_0),B\), for \(|s(Y_0)|\le e^{\kappa_1}\) and \(g_k|B|<\varepsilon_1\).”
- **p. 7.** “From the results of Sect. 1.3 it follows that the term (1.23) is an analytic function of configurations \(\mathbf U,\mathbf J\), defined on the space \(\mathbf U'^c_{k+1}(\square_0,(1+2\beta)\alpha_0,(1+2\beta)\alpha_1,\alpha_0)\). … we take its subspace \(\mathbf U^c_{k+1}(Y,(1+\beta)\alpha_0,(1+\beta)\alpha_1,\alpha_0)\). All terms (1.23) with the localization domain \(Y\) are defined and analytic on this space.”
- **p. 10.** After replacing \(U_{k+1},J_{k+1}\) by \(\mathbf U,\mathbf J\): “We obtain an analytic function on the space \(\mathbf U'^c_{k+1}(T_\eta,\alpha'_0,\alpha'_1)\) … it is the space of \(\mathbf U,\mathbf J\) satisfying the conditions I.(i)-(iii) on the whole lattice \(T_\eta\).” After (1.38): “It is an analytic function of \((\mathbf U,\mathbf J)\) in the space \(\mathbf U'^c_{k+1}(T_\eta,\alpha'_0,\alpha'_1)\), and of \(B'\) in the domain \(\{B':e^{16\kappa_1}|B'|\le a_1\text{ on }Y\}\) … The underintegral expression is analytic in \(\sigma(Y)\) on the polydisc \(|\sigma(Y)|\le e^{\kappa_1}\).”

### 2.2 RG2 Lemma 1 (p. 9) and Lemma 2 (p. 11)

- **Lemma 1 (p. 9, (1.33)-(1.36)).** The fluctuation action difference is \(\sum_{Y\in\mathbf D_k}\mathbf V'_k(Y,U_{k+1},B)\); for each term there exists \(\mathbf V'_k(Y,\mathbf U,\mathbf J,B)\), “defined and analytic on the space”
  \[
  \mathbf U^c_{k+1}(Y,(1+\beta)\alpha_0,(1+\beta)\alpha_1,\alpha_0)\times\{B:|B|<\varepsilon_1g_k^{-1}\text{ on }Y\}, \tag{1.34}
  \]
  depending on configurations \(\mathbf U,\mathbf J,B\) restricted to the interior of \(Y\), satisfying (1.35) and the absolute bound (1.36) with \(E_0\varepsilon_1 C_1M^q\exp C_2\kappa_1\exp(-(1-2\delta)\kappa d_k(Y))\).
- **Lemma 2 (p. 11, (1.41)-(1.43)).** The fluctuation field action is \(\mathbf P^{(k)}(g_k,U_{k+1},B)+\{\cdots\}=\sum_{Y\in\mathbf D_k}\mathbf V_k(Y,U_{k+1},B)\); for each term there exists \(\mathbf V_k(Y,\mathbf U,\mathbf J,B)\) “defined and analytic on the space (1.34)” and satisfying (1.35), with
  \[
  \mathbf V_k(Y,B)=\tfrac12\langle Q(Y,B),B,B\rangle+\mathbf V''_k(Y,B), \tag{1.42}
  \]
  the matrix-element bound (1.43) on \(Q(Y,B,b,b')\), and \(\mathbf V''_k(Y,B)\) obeying (1.36). “The functions \(\mathbf V_k(Y,\mathbf U,\mathbf J,B)\), and both terms in (1.42), are gauge invariant … for \(G^c\)-valued transformations \(u\) in a sufficiently small neighborhood of all \(G\)-valued transformations.”

### 2.3 Part I definitions (RG1 pp. 251-252, 262-263)

- **p. 251.** “the effective actions should be considered as analytic functions **defined on spaces of complex field configurations**.”
- **p. 252.** “Therefore we also consider the complexified group \(G^c\). Elements of this group are defined as matrices of the form \(U=U'U\), where \(U\in G\) and \(U'=\expi A'\), \(A'\in\mathfrak g^c\); \(\mathfrak g^c\) is the complexification of the real Lie algebra \(\mathfrak g\).”
- **p. 262.** “The gauge field configuration \(\mathbf U\) is defined at bonds of \(X\) and has values in \(G^c\), the configuration \(\mathbf J\) is also defined at bonds of \(X\) and has values in \(\mathfrak g^c\). … The space \(\mathbf U^c_j(X,\alpha_0,\alpha_1,\gamma_0)\) is a union of orbits \([(\mathbf U,\mathbf J)]\) determined by configurations \(\mathbf U,\mathbf J\) satisfying the four conditions written below. (i) \(\mathbf U=U'U\), \(U\) has values in the group \(G\), … (ii) \(U'=\expi\xi A'\), \(A'\) has values in the algebra \(\mathfrak g^c\), …”
- **p. 263.** “We assume that the function \(\mathbf E^{(j)}(X,g_{j-1},\mathbf U,\mathbf J)\) is **defined and analytic on the space** \(\mathbf U^c_j(X,\alpha_0,\alpha_1)\), with some positive, absolute constants \(\alpha_0,\alpha_1\) … for all configurations \((\mathbf U,\mathbf J)\in\mathbf U^c_j(X,\alpha_0,\alpha_1)\).” Gauge invariance is stated for all \(G^c\)-valued gauge transformations.

### 2.4 Manuscript TeX line lock (Smith)

The line-locked TeX ranges are (B3)(b), lines 168-186: \(\mathcal V_U,\mathcal W_U\) “holomorphic and independent of \(g\)” on \(\{|z(b)|<\varepsilon_1\}\), real for real arguments, with \(|\mathcal V_U(z)|\le\frac12a\|z\|^2\), \(|\mathcal W_U(z)|\le a'N_b\), citing Balaban RG2 (1.33)-(1.43); (B5), lines 229-251: activities “holomorphic on the complex domains” and bounded as in (1.36)/(1.43), citing Lemmas 1-2 and (1.33)-(1.36), (1.41)-(1.43); and Cauchy lines 1090-1094: “Cauchy's estimate on the complex lines through \(z\)” for a holomorphic \(f\) bounded on \(\{|z(b)|<\varepsilon_1\}\).

## 3. What the page lock settles

1. **The printed space (1.34) is complex.** \(\mathbf U^c_{k+1}\) is defined in Part I pp. 262-263 as the complexified configuration space of \(G^c\)-valued \(\mathbf U\) and \(\mathfrak g^c\)-valued \(\mathbf J\), and RG2's proof body uses \(\mathfrak g^c\)-valued functions and complex \(s(Y_0)\). The printed \(B\)-ball \(\{B:|B|<\varepsilon_1g_k^{-1}\text{ on }Y\}\) is the complex fluctuation ball appearing in the analyticity statement on p. 6; it is not a real-\(B\)-only domain.
2. **Both lemmas print the joint product domain.** Lemma 1 prints “defined and analytic on the space” followed by (1.34); Lemma 2 prints “defined and analytic on the space (1.34)” and adds the decomposition (1.42) and \(G^c\)-gauge invariance.
3. **The OCR defect is resolved.** The OCR text layer on p. 9 misrecognizes the bold complexified symbol \(\mathbf U^c_{k+1}\) as `W k+`; the rendered page image clearly prints \(\mathbf U^c_{k+1}\) with superscript \(c\). OCR also drops the tilde of \(\widetilde D\) in (1.19) and displays (1.42)-(1.43); all were corrected from the page image in the certificate.
4. **No secondary note is needed for the print verdict.** The cited missing secondary note is not required to read the printed RG2 statement; Smith's (B3)(b)/(B5) are line-locked as a derived packaging of printed RG2 (1.33)-(1.43).
5. **Scope boundary.** This is a source-level print verdict and certificate. It does not reprove the printed analyticity theorem, does not close the other Wilson-chain hypotheses, and does not assert any actual 4D SU(2) Wilson existence, mass-gap, or coupling-constant value.

## 4. Machine-checkable certificate and corruption tests

`print_lock_certificate.json` (with its sanitized public copy `public_certificate.json`) contains:

- source metadata and SHA-256 pins for both publisher PDFs;
- 12 claim records, each with exact printed transcription, journal/PDF page, section/lemma label, and OCR line locators (page, line index, bounding box in PDF points, raw OCR text);
- 48 line locators re-checked against a fresh PDF text extraction by `verify_print_lock.py`, with required locator counts and phrase stems per claim;
- rendered page and crop PNG metadata: SHA-256, bytes, PNG dimensions, DPI, crop origin/requested/clamped pixel geometry, and exact-rational coverage checks mapping claim line boxes into crop pixel boxes;
- line-hash locks for the three Smith TeX ranges;
- verdict fields including the printed domain, complexification primitive, proof-body analyticity sentence, corrected OCR defects, and explicit scope/residuals.

**Verification results.** On the baseline certificate, `verify_print_lock.py` reports `SUMMARY PASS=771 FAIL=0 TOTAL=771`; the public sanitized certificate reports `SUMMARY PASS=793 FAIL=0 TOTAL=793`. `run_corruption_tests.py` applies 60 deterministic mutations to deep copies of the certificate (hash flips of PDFs/images/TeX lines, page counts, DOI/URL, visual transcriptions changing \(\mathbf U^c\) to `W`, dropping “analytic,” altering the (1.34) domain, dropping locators or shifting bounding boxes, OCR-text edits, image hash/geometry/origin/coverage tampering, Smith TeX line/range edits, verdict and OCR-defect fields, schema/ledger changes, and public-path/token leaks); all 60 are rejected with 0 escapes (`SUMMARY PASS=62 FAIL=0 TOTAL=62`, including the two clean baselines). The verifier recomputes all hashes and PDF bounding boxes independently rather than trusting stored values.

**Reproduction.** From the working directory, run `python3 build_certificate.py`, `python3 verify_print_lock.py`, `python3 verify_print_lock.py --cert public_certificate.json --public --quiet`, and `python3 run_corruption_tests.py`; the scripts are pure Python 3 stdlib apart from standard PDF metadata/text-extraction utilities for the OCR line locators. The certificate pins the exact PDF hashes, so the published PDFs must match the recorded sources.

## 5. Credits and residual scope

Primary sources: T. Balaban, RG1 (CMP **109** (1987) 249-301, DOI `10.1007/BF01215223`, Project Euclid `cmp/1104116842`) and RG2 (CMP **116** (1988) 1-22, DOI `10.1007/BF01239022`, Project Euclid `cmp/1104161193`), open-access publisher scans; short quotations are for verification and credit. Manuscript TeX source: M. Smith's constructive-RG manuscript (`sec03.tex`), used only for line-locked citation text. No unlicensed material is redistributed. Actual 4D SU(2) Wilson `(O4c)/(LOC2*)`, `c_2^\infty=B_L`, history independence, `B_eff=B_L`, and mass gap remain **OPEN**; this certificate moves only the complex-\(B\) holomorphy print-lock item at source-verdict level.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
