# BALABAN_INPUT_VERIFY - report verification of the remaining Balaban external inputs

**Working directory / all outputs:** `[internal archive]`
**Companion evidence:** `balaban_input_checks.py` → `balaban_input_checks.log`; fetched primary-PDF text extracts in this directory (listed below).

**Labels (strict):** `QUOTE` = verbatim/OCR-preserved text with locator; `PROVED` = complete small argument checked here; `PROVED-CONDITIONAL` = proved from explicitly named hypotheses; `CLAIMED` = printed/reconstructed assertion not line-audited here; `OPEN`; `RED FLAG`; `NUMERICAL` = finite arithmetic only.

**Access note (important, and a residual limitation for every "print-verified" phrase).** Publisher-PDF full texts of the Balaban papers were retrieved on 2026-12-21/22: Project Euclid PDFs for CMP 98, 99 (both papers), 109, 116, 119, 122 I-II through `r.jina.ai` (OCR/markdown extracts `jina_avg.txt`, `pbg.txt`, `reg.txt`, `rg1.txt`, `rg2.txt`, `cre.txt`, `lfr1.txt`, `lfr2.txt`); actual PDFs of CMP 102 (UV3, VAR) from University of Michigan Deep Blue (`uv3b.pdf`, `var.pdf`; text `uv3.txt`, `var.txt`). These are **primary published texts**, not the earlier secondary notes. Equations were OCR'd, sometimes badly; therefore (i) every critical equation below was cross-checked against a second locator/transcription where OCR was garbled, and (ii) this is **not** a human page-image/print-copy check. `(3.132)` in particular is unreadable in our OCR and its displayed formula is taken from Sussman's page-pinned transcription plus PBG's printed context.

---

## 0. Bottom line

1. **(B1) (`PROVED-CONDITIONAL` on standard variational theorem; printed sources verified).** RG1 (1.1) p.260 and VAR (`Bal85v`, CMP 102) Theorem 1 p.279 + §G pp.305-308 give existence, uniqueness, minimality, analyticity/holomorphic extension of the background minimizer. RG1 (2.2)-(2.3) p.265 gives the compatibility/nesting of minimizers. **Fix:** Smith's (B1) cites `Bal85b` (regular spaces) rather than `Bal85v` (VAR), where these facts are proved; add `Bal85v`.

2. **(B2) (mostly printed/proved; one literal sub-input remains a printed-but-unproved claim).** PBG Theorems 3.1-3.4, Cor. 3.5-3.6, Thms 3.9-3.11 (pp.397-416) supply positivity, uniform bounded inverses, exponential kernel decay and random-walk expansions for `G'=M_a^{-1}`, `G=K^{-1}`, and `(C')^{-1}=(Q'G'^2Q'^*)^{-1}`. **Residual gaps:** (i) `C^{-1}=(QGQ^*)^{-1}` has kernel bound **(3.132), PBG p.422, printed without proof** (only "can be analyzed in the same way … we will not repeat"); Sussman's `BP_PBG_3132.md` gives a detailed reconstruction (`CLAIMED`, not line-audited here); (ii) a **random-walk expansion of `C^{-1}`** is not written in PBG; (iii) Smith's citation "Theorems 3.1-3.12" is over-broad because Theorem 3.12 (p.423) explicitly excludes the covariant-Laplacian inequality of (3.42) for `G,G_1`. **Material mitigation:** `(3.132)` is not load-bearing in §4.5 - Lemma 4.22(O1) itself derives kernel decay of `C,C'` and their inverses from weighted coercivity, and O2 uses only `(C')^{-1}=W` (PBG Thm 3.9). Weakening (B2) removes the gap.

3. **(B3)(a) (`PROVED` in printed literature).** RG1 Theorem 3 p.264 states the inductive assumptions (1.1)-(1.22); RG2 (CMP 116) completes its proof (abstract p.1, Lemma 3 (2.38)/(2.41) pp.20-21, p.22 "proof of Theorem 1.3"). Localization/bound (1.7), (1.18), (0.25)-(0.27) verified. No gap; note RG1 alone is incomplete - RG2/Bal88a is essential.

4. **(B3)(b) (`QUOTE`+`PROVED-CONDITIONAL` reconstruction).** RG1 (2.12)-(2.14) pp.268-269 and RG2 Lemma 1-2, (1.33)-(1.43), pp.9-11, plus (2.18)-(2.24) pp.16-18, contain the fluctuation integral, decomposition into quadratic form plus holomorphic remainder, and the Gaussian smallness conditions. Smith's exact packaging `W(g,U,B)=g^{-2}V_U(gB)+W_U(gB)` with `|V_U|≤½a||z||²`, `|W_U|≤a'N_b`, and the margin `C^{-1}≥(2a+ϑ)1` is a **derived reading, not verbatim printed in the cited equations**: the margin is equivalent to a uniform upper bound `||C^{(k)}(U)||≤(2a+ϑ)^{-1}`, available from PBG Theorem 3.15 (3.187) with constants chosen in the standard small-parameter order; `V_U` vanishes to order ≥3 so the bound with small `a` follows on `{|z|<ε1}`. **Fix:** cite PBG Thm 3.15 (and RG2 Lemma 2) and/or state this as a derived lemma; specialist check of constant order `a,ε1` vs `B_0` still worthwhile.

5. **(B3)(c) (`PROVED`, primary text).** RG1 (1.4)-(1.5) p.261 defines `Z^{(k)}`; RG1 (1.6) defines `𝔈^{(k+1)}`. **Bal85d (63) is verified at CMP 102 p.272**, and RG2 p.21 explicitly cites it: "The expansion was constructed in [16], see the formula (63) there"; RG2 also prints the uniform-in-step constant fix "with an absolute constant instead of E0. We define ½E0 as equal to this constant." No gap.

6. **(B3)(d) (`PROVED`, primary text).** RG1 (1.20)-(1.22) p.264 defines the vacuum-polarization tensor and `β_{j+1}` by the second-moment formula (1.22); the torus limit and exponential decay are RG1 (5.1)-(5.10) pp.292-293; the marginal decomposition/cancellation is (5.37)-(5.43) pp.297-298 and (5.42) p.298. Smith's `β^B_{k+1}=Σ_x Π_{μν}(x)x_μx_ν` is exactly (1.22), and Smith's Lemma 4.17 already proves the second-moment equality. No gap.

7. **Bal85a (15) (`QUOTE`+`PROVED`).** CMP 98 p.19 eq. (15) verified; p.19 says (14) is its linear term; p.24: "this definition is local … depends only on the bond variables `U_b` for `b⊂B^k(c_-)∪B^k(c_+)`"; Prop. 3 and (124)-(125) pp.36-37 give the analytic linearized average supported on the endpoint blocks. The support assertion in Smith (O1/O2) follows. No gap.

8. **Bal85c (3.116)-(3.117) (`QUOTE`+`PROVED` consequence).** PBG pp.418-419 verified: (3.117) gives `(Dλ,J)=0`, i.e. `D^*J=0`, and the gauge-variation identity for the quadratic form. `HD=0` at a **critical point with `J=0`** follows: differentiate `⟨Dλ,J(U)⟩=0` along a variation `A` at `J=0`, using `dJ=H`. **Caveat:** this does not hold at a merely constrained stationary point with nonzero multiplier; Smith only uses it on the constant-curvature formal family where the multiplier vanishes, so the use is sound but the wording "at stationary backgrounds" should be sharpened.

9. **Bal87 (2.2)-(2.11) (`QUOTE`+`PROVED-CONDITIONAL`).** RG1 pp.265-268 verified: (2.2)-(2.3) unique critical/minimal point and compatibility with `U_{k+1}(W)`; (2.4)-(2.11) the change of variables, gauge fixing, action expansion, threshold `χ_k`, and Gaussian factor. Existence/uniqueness of (2.2) follows from VAR Theorem 1/nesting. No gap.

10. **Remark 4.7 / `β_B>0` (upgraded from "secondary-only" to primary-text-supported).** In CMP 119, the two-sided bound of RG1 (0.31) (which CRE cites as "(I.0.33)"/"(0.33) [I]"; Smith's Remark 4.7 already notes this citation-label mismatch) occurs only (i) in Theorem 1's statement p.262 and (ii) on **p.246** in the non-adopted second choice of `ε0` (our full-text count confirms exactly two occurrences of "0.33"; **p.246, not p.248**). CRE p.255 prints (2.6) and the sentence "`β_0>0` can be chosen arbitrarily small, if `g` is sufficiently small"; (2.7)-(2.9) pp.255-256 and summation (2.44)-(2.46) p.263 are printed. LF2 p.355 states Theorem 1 with the coupling assumption and says the proof of Theorem 2 "has not been published yet"; LF2 p.389 prints "take `β_0=1/7`". Thus the Remark 4.7 reading is supported at statement/text level; it remains a **reading** (not a printed theorem) and we did not line-audit every use inside CRE/LF1/LF2. **Fix:** add `0<β_B≤1/7` to Smith's (B4)/B6 notation and Lean `B4C`/`RGIn`, citing CRE p.255 and LF2 p.389.

11. **Smith existence half / L10.** The §4.5 one-loop chain and containment obligation Theorem 4.8(i)-(iv) are now human-checkable conditional on **published** Balaban (B1)-(B3) after the small patches above (still subject to report's "not every Lemma 4.22 line re-audited" caveat and Lean incompleteness). The UV-transfer step Theorem 4.8(v) is `PROVED-CONDITIONAL` on the Remark 4.7 reading + `β_B>0`. **Full Smith existence half Theorem 1.1 is not thereby a human proof**: it still consumes (B5)/(B6) readings, `(I1)`, `(I2)` and §§5-11. **Literal L10 remains `OPEN`**: no second-order coefficient/flow, no prescribed two-loop initial coupling, no forward derived-flow invariant region; Balaban's Theorem 2 proof is still unpublished (LF2 p.355).

---

## 1. Item-by-item table

| Input | Printed statement/locator (primary text verified) | Check here | Status / exact residual |
|---|---|---|---|
| **(B1)** | RG1 (1.1) p.260 "exactly one regular, critical orbit … minimal orbit"; VAR Thm 1 p.279 (existence/minimality/unique critical orbit), §G pp.305-308 (analyticity/expansion of `U_k(V)`); RG1 (2.2)-(2.3) p.265 (critical point compatibility) | Reconstructed nesting/compatibility from VAR uniqueness; citation correction `Bal85b`→`Bal85v` | `QUOTE`+`PROVED-CONDITIONAL`; **no math gap**, fix locator |
| **(B2) `G',G,(C')^{-1}`** | PBG Thms 3.1,3.3,3.2,3.4,3.9,3.10,3.11; Cor 3.5-3.6; constants independent of sequence p.399; positivity Thm 3.11 p.416; Thm 3.12 exception p.423; covariance bound Thm 3.15 p.432 | Statements verified; proofs printed (some proof steps referenced to PRT1/PRT2 as PBG states) | `QUOTE`/`CLAIMED` printed proof; **citation range over-broad** due Thm 3.12 Δ-exception |
| **(B2) `C^{-1}` / (3.132)** | PBG p.422: bound printed after "can be analyzed in the same way … We will not repeat these considerations here, let us write only bounds" | Proof not printed; Sussman `BP_PBG_3132.md` reconstruction read (not line-audited) | `CLAIMED`/`RED FLAG` if literal B2; **not load-bearing** (§4.5 O1 proves inverse kernel decay; O2 uses `(C')^{-1}`) |
| **(B3)(a)** | RG1 Thm 3 p.264; RG2 abstract p.1, Lemma 3 (2.38)/(2.41) pp.20-21, p.22; RG1 (1.7),(1.18),(0.25)-(0.27) | Verified theorem + completion; no extra hidden hypothesis | `QUOTE` + printed proof; no gap |
| **(B3)(b)** | RG1 (2.12)-(2.14) pp.268-269; RG2 Lemma 1-2, (1.33)-(1.43) pp.9-11, (2.18)-(2.24) pp.16-18 | Integral/decomposition/bounds verified; `V_U,W_U` and Gaussian margin reconstructed | `QUOTE`+`PROVED-CONDITIONAL` derived packing; not verbatim; add PBG Thm 3.15/cite derivation |
| **(B3)(c)** | RG1 (1.4)-(1.5) p.261, (1.6); Bal85d (63) p.272; RG2 p.21 explicit citation and absolute-constant normalisation | Eq. (63) identity + random-walk sentence; RG2 citation and uniform constant verified | `QUOTE` + `PROVED`; no gap |
| **(B3)(d)** | RG1 (1.20)-(1.22) p.264; (5.1)-(5.10) pp.292-293; (5.37)-(5.43), (5.42) pp.297-298; p.264 limit sentence; p.298 coupling-dependence sentence | Formula for `β` and decay/limit verified; Smith Lemma 4.17 supplies second-moment identity | `QUOTE` + `PROVED`; no gap |
| **Bal85a (15)** | CMP 98 p.19 (15) and linearisation sentence; p.24 locality sentence; Prop. 3/(124)-(125) pp.36-37 | Definition/linearisation/locality/analyticity verified | `QUOTE` + `PROVED` support; no gap |
| **Bal85c (3.116)-(3.117)** | PBG pp.418-419 (3.116), (3.117); (3.115) p.418 | Identities verified; `HD=0` derived; caveat zero current | `QUOTE` + `PROVED` at `J=0`; sharpen wording |
| **Bal87 (2.2)-(2.11)** | RG1 pp.265-268; (2.3) compatibility; (2.4)-(2.11) algebra | Critical point via VAR Thm1/nesting; change of variables/Gaussian factor verified | `QUOTE` + `PROVED-CONDITIONAL`; no gap |
| **Bal85d (63)** | CMP 102 p.272 eq. (63) + following "generalized random walks … localized expressions" sentence; RG2 p.21 | Verified in UV3 PDF text and RG2's own citation | `QUOTE` + `PROVED-CONDITIONAL` on PBG (3.185); no gap |
| **(3.132)** | PBG p.422 | Printed without proof; Sussman reconstruction; bypassed by O1 | `CLAIMED`; literal B2 gap; removable |
| **Remark 4.7** | CRE Thm 1 p.262 with (I.0.33); CRE p.246 alternative `ε0`; (2.6) p.255; (2.7)-(2.9) p.256; (2.44)-(2.46) p.263; LF2 Thm 1 p.355; LF2 p.389 | Full-text occurrence check: `0.33` twice; `(2.6)`/`β0>0` sentence; summation (2.46); LF2 `β0=1/7`; no literal `(0.31)` elsewhere | `QUOTE` + `PROVED-CONDITIONAL` reading; not a printed theorem; p.246 confirmed |
| **`β_B>0`** | CRE p.255 after (2.6); LF2 p.389 `β0=1/7` | Existence of positive small `β_0` and example verified in primary text | `QUOTE`; Smith B4/Lean statement omission = formal fix, not math gap |

---

## 2. Detailed findings and proof reconstructions

### 2.1 (B1) Background minimizers

`QUOTE` (RG1 (1.1), p.260):
> "For such a configuration there exists exactly one regular, critical orbit of the functional `U ↦ A(U)`, `U: U_k = M^k(U) = V` on `T^{(k)}`, and it is a minimal orbit (a set of minima). This variational problem was investigated in the paper [15], see Theorem 1 there."

`QUOTE` (VAR Theorem 1, CMP 102 p.279, text extract). For `V` satisfying `(7)` with `ε1≤a1`, there exists a minimal orbit in `U_k({Ω_j},B3ε1)∩𝔅_k(𝔅_k,V)`; it is the unique critical orbit in the space (6) if `B3ε1≤ε0` and `ε0≤a0`; the minimal configurations obey the regularity bounds (9)-(10). §G pp.305-308 proves `U_k=U_k(V)` is analytic in `V` (in axial and Landau gauges) and extends to `G^c`-valued configurations near real ones.

**Reconstruction of compatibility/nesting.** Let `W` be a regular coarse configuration on `T^{(k+1)}`. The functional `V↦𝒢(V)+A(U_k(V))` on `{V:M(V)=W}` is the action of `U_k(V)` on the `(k+1)`-step fibre: every `U` with `M^{k+1}(U)=W` has `V=M^k(U)` and `A(U)=A(U_k(V))+nonnegative`, with equality iff `U` is a minimizer `U_k(V)`. Hence the unique minimizer of `V↦A(U_k(V))` on the fibre is `V^{(k)}=M^k(U_{k+1}(W))` in the axial gauge (up to residual gauge); this is exactly RG1 (2.2)-(2.3). Iterating gives `U_n(W)=U_j(M^j(U_n(W)))`, which is Smith's statement after Theorem 4.1(B1) in the proof of Lemma 4.18.

**Citation defect only.** `Bal85b` (CMP 99 "Spaces of regular gauge field configurations…") supplies regularity/gauge-fixing spaces, not the variational existence/uniqueness theorem; the latter is `Bal85v` (CMP 102, 277-309), already in Smith's bibliography but not attached to (B1). Add `\cite{Bal85v}` alongside RG1 (1.1),(2.2)-(2.3).

### 2.2 (B2), operator identifications, and (3.132)

With terminal-coordinate identifications `K = Δ_a`, `M_a = Δ'_a` (PBG (3.24), (3.26)), `G'=M_a^{-1}`, `G=K^{-1}`, `C=QGQ^*`, `C'=Q'G'^2Q'^*`:

- **Positivity/coercivity:** PBG Theorem 3.11 p.416 (for `Δ'_a,G',(Q'G'^2Q'^*)^{-1},Δ_a,G`); `C` positive since `G>0` and `Q` is onto block bonds; `C'` positive by Theorem 3.2/3.9.
- **Kernel decay and walks:** Theorem 3.1 pp.397-398 gives `G'` kernel decay (and `Δ G'`); Theorem 3.3/3.10 gives `G` kernel decay and walk expansion; Theorem 3.2/3.9 gives `(Q'G'^2Q'^*)^{-1}` kernel bound `(3.48)` and walk expansion. The constants do not depend on the domain sequence `{Ω_j}` (p.399), hence are uniform in step/torus. Theorem 3.4 p.400 extends to complex backgrounds satisfying (3.37)-(3.38).
- **Exception:** Theorem 3.12 p.423: Theorems 3.3, 3.10, 3.11 hold for `G,G_1` "with one exception"; the exception is the covariant-Laplacian inequality in (3.42), which "does not hold for `G,G_1`". This is harmless for Smith's use (no `ΔG` estimate is invoked), but the blanket citation "Theorems 3.1-3.12" in (B2) should be narrowed to Theorems 3.1-3.4, 3.9-3.11 (and 3.12 with the exception) and Cor. 3.5-3.6. The proofs of Theorems 3.1-3.3 are printed with routine steps referred to PBG's earlier papers PRT1/PRT2 (PBG p.410); not re-derived here.
- **`(3.132)`: printed without proof.** `QUOTE` (PBG p.422, OCR):
  > "The operators `(QGQ^*)^{-1}`, or `(QG_1Q^*)^{-1}`, can be analyzed in the same way as the operator `(Q'G'^2Q'^*)^{-1}`. We will not repeat these considerations here, let us write only bounds."
  Then follows (3.132), i.e. (in Sussman's page-pinned transcription) `|(QG♯Q^*)^{-1}(c,c')| ≤ O(1)(L^jη)^{-2}(L^{j'}η)^{-d}e^{-δ_1d(c,c')}` for `G♯∈{G,G_1}`. The displayed formula is illegible in our OCR; the sentence and placement are verified. Sussman's `[internal archive]` gives a 6-step proof from PBG/CMP96 inputs `(I1)-(I8)`, explicitly noting no circularity (`#BQ.1-1`); it is unrefereed and we did not line-audit every estimate. No printed proof exists.
- **`C^{-1}` walk expansion:** PBG does not print a walk expansion for `(QGQ^*)^{-1}`; it says only "analyzed in the same way." If (B2) is read literally as asserting this, it is an unprinted sub-input independent of (3.132).
- **Why (3.132) is not needed for §4.5.** Smith's Lemma 4.22(O1), current TeX lines 2124-2156, proves weighted coercivity `Re⟨v,C_θ(U)v⟩≥¾c_C‖v‖²`, `Re⟨v,C'_θ(U)v⟩≥¾c_{C'}‖v‖²` for `|θ|≤θ_5`, then (lines 2151-2155) takes `φ(·)=|·−r(k)|` and uses
  `A_{jk}=e^{-θφ(r(j))}⟨e_j,A_θe_k⟩` (since `φ(r(k))=0`)
  for both `A∈{C,C'}` and `A^{-1}` (using `(A^{-1})_θ=(A_{-θ})^{-1}` bounded). This gives exponential kernel decay of `C,C',C^{-1},C'^{-1}` with rate `θ_5`, without (3.132). O2's coefficient matrix is `W=(C')^{-1}`, covered by PBG Theorem 3.9. **Recommendation:** replace (B2)'s "`C^{-1}` admits a random-walk expansion" with the O1-derived kernel decay, or cite Sussman's proof; either removes (3.132) from the load-bearing path.

### 2.3 (B3)(a): small-field effective actions

`QUOTE` (RG1 Theorem 3, p.264): there are positive `κ0, M(κ), γ, ε0, ε1, α0, α1` such that if `κ≥κ0`, `M≥M(κ)` and `0<g_k≤γ` for `k=0,…,K`, the sequence `A_k` defined by (0.17)-(0.20) satisfies all inductive assumptions (1.1)-(1.22). `QUOTE` (RG2 abstract p.1): "It is proved that the terms of the expansion satisfy the inductive assumptions. This completes the construction of the sequence of effective actions in the small field approximation." RG2 Lemma 3 p.20, (2.38), and (2.41) p.21 give the localized bound; p.21-22 closes the proof ("hence the proof of Theorem 1.3"). RG1 (1.7), (1.18), (0.25)-(0.27) were checked. **Status: printed proof complete in RG1+RG2; no mathematical gap found.** The additional sum bound `Σ_{X∋□}e^{-κ'd_j(X)}≤c_Σ` for `κ'≥κ/2` is a standard consequence of (0.25) with `κ` large; no extra proof issue.

### 2.4 (B3)(b): fluctuation integral, decomposition, Gaussian margin

`QUOTE`/structure (RG1 (2.12)-(2.14), pp.268-269): after eliminating `δ(QB')` and setting `B'=g_kCB`, the new term is
`E^{(k+1)}(g_k,U_{k+1}) = log ∫ dμ_{C^{(k)}}(B) χ_k exp[P^{(k)}(g_k,U_{k+1},B)+\{\cdots\}]`
normalized by its value at `U_{k+1}=1`. RG1 p.268 explicitly notes the exponential vanishes at `g_k=0` for fixed `B`, and the quadratic form is (1.5), defining `Z^{(k)}`.

`QUOTE` (RG2 Lemma 1, (1.33)-(1.36), pp.9-10): the fluctuation action is a localized sum `Σ_Y V'_k(Y,U_{k+1},B)` with `V'_k` analytic on `𝔘^c_{k+1}(Y,(1+β)α0,(1+β)α1,α0)×{|B|<ε1g_k^{-1}}` and bound (1.36) with absolute `C1,C2,q`. RG2 Lemma 2, (1.41)-(1.43), p.11: the action decomposes into a quadratic form `V''_k(Y,U,J,B)` plus remainder `V'_k(Y,B)` obeying (1.36); matrix elements obey (1.43). RG2 (2.18)-(2.24), pp.16-18: Gaussian integration with `α5` small and `α5||C^{(k)}(Z_0,0)||<1/2`; determinants `det(Re C^{(k)}(Z_0,0))` etc.

**Reconstruction of Smith's packaging.** Write `z=gB`; the quadratic Gaussian term is `q(B)=½⟨B,C^{-1}B⟩`; the remaining fluctuation action is `g^{-2}V_U(gB)+W_U(gB)` where `V_U` consists of the terms carrying `g^{-2}` (vanishing jets through order 2; cf. Smith Remark 4.3(a), RG1 p.268) and `W_U` the `O(1)` remainder, holomorphic and bounded on `{|z(b)|<ε1}` by `a'N_b` (sum (1.36) over `Y∋b`). The margin `C^{-1}≥(2a+ϑ)1` is equivalent to `||C||≤(2a+ϑ)^{-1}`; PBG Theorem 3.15 (3.187) p.432 prints `|C^{(k)}(A',y,y')|≤B_0e^{-δ_0|y-y'|}` with `B_0,δ_0` independent of step/background/torus. Since `V_U(z)=O(|z|^3)` on `{|z|<ε1}`, shrinking `ε1` makes the quadratic bound hold with arbitrarily small `a`; choosing the free fixed constants so `2a+ϑ≤B_0^{-1}c_d^{-1}` yields the margin. **Status:** mathematically reconstructible from printed bounds; the exact display/constant order is Smith's re-packaging, not a verbatim printed inequality. Flag for specialist check of whether `B_0` is uniform over the chosen small `a`; no contradiction found.

### 2.5 (B3)(c), (d) and Bal85d (63)

- **`Z^{(k)}` and (63):** RG1 (1.4)-(1.5) p.261: `Z^{(j)}(U_k)=∫ dB δ(Q̃B)exp[−½⟨B,Δ^{(j)}(U_k)B⟩]` (structure; OCR brackets partly lost) with quadratic form (1.5) involving `H_{1,j}`, `Δ_1`, `C̃^{(2)}`, `G^{(2)}`. RG2 p.21 explicitly identifies the random-walk expansion of `log Z^{(k)}(U_{k+1})` with **Bal85d (CMP 102) (63)**: `QUOTE` "For this expression we construct the representation (1.1.7) using the generalized random walk expansion for `Z^{(k)}(U_{k+1})`. The expansion was constructed in [16], see the formula (63) there, and the discussion after it." `QUOTE` (RG2 p.21): localized bound holds "with an absolute constant instead of `E_0`. We define `½E_0` as equal to this constant".
  `QUOTE` (Bal85d p.272, actual PDF text): around (63), `½log det(C^*A_kC)^{-1}` is written as a contour integral + resolvent series, then: "The last sum above can be analyzed now in many ways, for example we may use the formula (3.156) [5] for the operator `A_k` and expand it into generalized random walks. This gives an expansion for the sum above into gauge invariant, localized expressions, with proper exponential decay properties." The contour/resolvent identity is standard; the local walk expansion of `G_3(x)` is PBG (3.183)-(3.185), printed. The 3D→4D use is Balaban's own in RG2 p.21, not Smith's extrapolation. **No gap.**
- **`β` normalization:** RG1 (1.20) p.264: `Π^{(j+1),ab}_{μν}(g_j,x,x') = (∂²/∂B^a_μ(x)∂B^b_ν(x'))E^{(j+1)}(g_j,U_{j+1}(e^{iB}))|_{B=0}`; by global invariance `=δ^{ab}Π_{j+1,μν}(g_j,x-x')`. p.264 says the limit `T→ℤ^d` exists by (1.7). RG1 (1.22): `β_{j+1}(g_j) = (∂²/∂p_μ∂p_ν Π_{j+1,μν})(g_j,0) = Σ_x Π_{j+1,μν}(g_j,x)x_μx_ν` for `μ≠ν` (OCR of (1.21)/(1.22) partly garbled; the second-moment formula is corroborated by elvin page-image note 109-18 and by Smith (B3)(d)). Decay `(5.10)` pp.292-293: `|Π_{μν}(x-y)|≤C_5e^{-δ_1|x-y|}` with `δ_1=½min(δ_0,κM^{-1})`; independence of couplings verified. Decomposition/cancellation (5.37)-(5.43) pp.297-298, `(5.42)` p.298. **No gap.** Print misprint in (1.3) (`E^{(j+k)}` for `E^{(j+1)}`, corrected at (1.6)) does not affect Smith's use.
- **`log Z` uniform constant:** the exact printed statement in RG2 p.21 fixes `½E_0` to the absolute constant from [16] (63); this is stronger than merely "Balaban says absolute" and resolves the prior flag.

### 2.6 Bal85a (15) and Bal85c (3.116)-(3.117)

- **Bal85a (CMP 98) p.19 (15):** `QUOTE` from page-image transcriptions (elvin check item 5; tripleoptics translation; our OCR confirms the equation's location and context):
  `Ū_c = exp[ i Σ_{x∈B(c_-)} L^{-d} (1/i) log( U(Γ_{c,x}) U(c)^{-1} ) ] U(c)`.
  p.19: "taking `U=e^{iA}` with `A` small and expanding the logarithm … we get the expression (14) as a linear term." p.24: "this definition is local in the sense that `\bar U^k_c⊂Ω^{(k)}` depends only on the bond variables `U_b` for `b⊂B^k(c_-)∪B^k(c_+)`." Prop. 3, p.36-37, (122)-(125): `Q(V_0,A)=-(1/i)log(\bar U^1)_c` analytic, linear term `Q(V_0)A` supported on `x∈B(c_-)` plus block-local terms. **Status:** verified; the "support of `Q`" assertion follows by differentiating (15)/(124)-(125). No gap.
- **Bal85c (3.116)-(3.117), PBG pp.418-419:** `QUOTE`/structure: (3.116) expands `A^η(U'^u U)` to second order in `A,λ`; (3.117) gives
  `⟨Dλ,J⟩=0, or D^*J=0`, and the gauge-variation identity
  `⟨A-Dλ,Δ(A-Dλ)⟩ = ⟨A,ΔA⟩ − 2 Re⟨…,[A(b_-),A(b_+)]+i[A(b),R_bλ(b_+)]⟩` (commutator terms; OCR partly garbled).
  **Proof of `HD=0` at zero-current critical points (`PROVED`):** from (3.117), `⟨D_Uλ,J(U)⟩=0` for every site field `λ` and every background `U`. At a critical point `U` with `J(U)=0`, differentiate along `U(t)=e^{iηtA}U` at `t=0`: the variation of `D_Uλ` stays bounded and multiplies `J(U)=0`; the derivative of `J` is the Hessian `H(U)A` (by (3.12)). Hence `⟨D_Uλ,H(U)A⟩=0` for all `λ,A`; `H` is symmetric, so `H(U)D_U=0`. **Caveat:** at a constrained critical point with nonzero multiplier `J≠0`, the first term is nonzero and `HD=0` need not hold. Smith's actual use is at the constant-curvature family where the multiplier vanishes (Lemma 4.20 Step 1, current TeX l.1712), so the application is valid; change "at stationary backgrounds" to "at critical backgrounds with zero current."

### 2.7 Bal87 (2.2)-(2.11) and Bal85d (63)

- **RG1 pp.265-268:** (2.2) defines the critical point of `V↦G(V)+A(U_k(V))` on `{V:M(V)=W}`; (2.3) relates it to `U_{k+1}(W)`; uniqueness/existence is VAR Theorem 1/nesting (reconstructed in §2.1). (2.4) `M(V^)M(V)^{-1}=exp iQ(B')`; (2.5) gauge-fixing expression = quadratic part `G_2(B')` + cubic `G_3(B')`; (2.6)-(2.8) action expansion using `⟨A_1,J⟩=0` (VAR Eq. (171)); (2.9) `χ_k=Π_z({|B'(b)|<ε1})`; (2.10) integral after `B'=g_k C B` with Gaussian factor; (2.11) terms of order 0 in `g_k`, and statement that quadratic form defines `Z^{(k)}`. Verified; no gap.
- **Bal85d (63):** see §2.5; verified.

### 2.8 Remark 4.7 and `β_B>0` / UV transfer

**Printed text checks (`QUOTE`):**
- CRE Theorem 1 p.262 assumes the coupling sequence satisfies `(I.0.33)` (the two-sided bound of RG1 (0.31)).
- CRE p.246: two possible choices of `ε0`; the second uses the upper bound from `(0.33)` (`γ_0^{-2}=γ^{-2}+β\log ε^{-1}`); "The first choice is simpler … we assume here that `ε0` is given by the first formula." **This is p.246** (our full text; the earlier p.248 note is a pagination/OCR error). Full-text count: `"0.33"` occurs exactly twice in CRE (p.246 and Theorem 1); `"0.31"` zero times.
- CRE p.255 (2.6): after the two comparison inequalities, `QUOTE`: "where `n>m`, and `β_0>0` can be chosen arbitrarily small, if `g` is sufficiently small. The inequalities follow from the renormalization group equations (0.20) [I], and from the properties of the `β`-functions." (The displayed left sides are OCR-garbled; the sentence and β0 positivity are clear.)
- CRE pp.255-256: (2.7)-(2.9) for `ε_j,δ_j,R_j` follow from (2.6). CRE p.263: (2.44)-(2.46), with `(2.46)` summing `Σ_{j≤n}g_j^{κ_0}≤…g_n^{κ_0-6}` for `κ_0≥7`.
- LF2 Theorem 1 p.355: conditional on all `g_k∈]0,γ]`; sentence: "The proof of Theorem 2 … has not been published yet, so we have Theorem 1 with the assumption." LF2 p.389: `QUOTE`: "(for example, take `β0 = 1/7`, then this means that …)"; `"0.31"` only in LF2's introduction restating the hypothesis.

**Why this supports Smith Remark 4.7 (`PROVED-CONDITIONAL` reading).** Prop 4.30's band (Theorem 4.8(ii)) gives for `m<n`:
`u_m−u_n ≤ D'(n−m)`, `u_m−u_n ≥ −2E`, and `u_k≥γ^{-2}`.
Hence `g_n²/g_m²=u_m/u_n ≤ 1+D'g_n²(n−m)`; with `D'γ²≤(1+β_B)²−1` this gives `g_n≤(1+β_B)(n−m)^{1/2}g_m`. Similarly `g_m²/g_n²≤(1−2Eγ²)^{-1}`; with `2Eγ²≤1−(1+β_B)^{-2}` this gives `g_m≤(1+β_B)g_n`. These are exactly the two comparisons `(2.6)` with `β_0=β_B≤1/7` for every `m<n`, independent of `(0.31)`. The power-sum estimate gives `(2.46)` for `κ_*>6`; the upper half of `(0.31)` and window lower half follow from the band. Thus the properties CRE/LF1/LF2 actually use are consequences of Smith's §4 bounds; the literal two-sided bound (CRE's (0.33)/(I.0.33), RG1's (0.31)) is not used in the CRE proof outside the theorem statement and the non-adopted p.246 option. **Residual:** this is a text-level/reading verification, not a line-by-line audit of every estimate in CRE/LF1/LF2; and Smith's (B4) statement lacks `0<β_B` (and B6 already uses `β_0` in (1.89)), while Lean `B4C`/`RGIn` only carry `0≤β_B`/extra hypothesis. Add `0<β_B≤1/7` with citations to CRE p.255 and LF2 p.389; Prop 4.30 then needs no extra formal input.

---

## 3. Exact missing gaps / minimal patch list

1. **`PBG (3.132)` / literal (B2) (`RED FLAG` if left literal).** Printed without proof at PBG p.422; Sussman's note supplies a reconstruction (`CLAIMED`). Either (a) cite that reconstruction as an appendix, or (b) **preferred**: weaken Smith (B2) to positivity/bounded inverses/kernel decay of `G',G,(C')^{-1}` (printed) plus the O1-derived kernel decay of `C,C'` and inverses; delete the unprinted "`C^{-1}` random-walk expansion" clause. Then (3.132) is not used anywhere in §4.5.
2. **(B1) locator:** add `\cite{Bal85v}` (CMP 102, 277-309) and cite its Theorem 1 & §G; `Bal85b` is not the source of uniqueness/minimality/analyticity.
3. **(B2) citation range:** narrow "Theorems 3.1-3.12" to the Theorems actually used (3.1-3.4, 3.9-3.11; 3.12 with the explicit Δ-Laplacian exception). State that no `ΔG` bound is used.
4. **(B3)(b) packaging:** restate `V_U,W_U` and `C^{-1}≥(2a+ϑ)1` as a derived input from RG1 (2.12)-(2.14), RG2 Lemmas 1-2/(2.18)-(2.24), and PBG Theorem 3.15; check/record the choice order of `a,ε1` vs the covariance bound `B_0`.
5. **`HD=0` wording:** qualify "at critical backgrounds with zero current" (constant-curvature family); do not state it for general constrained stationary points.
6. **`β_B>0` formal statement:** add `0<β_B≤1/7` (CRE p.255; LF2 p.389) to Smith Theorem 4.1(B4), to the definition of `β_0` used in (B6)/(1.89), and to Lean `B4C`/`RGIn`. Keep Remark 4.7 explicitly as a reading with its locators; record p.246 (not 248).
7. **OCR/print caveat:** equations above were verified in publisher-PDF OCR, with critical formulas cross-checked against page-image transcriptions where OCR was garbled; no human print-copy/page-image audit of every symbol was performed. If a formalization claim needs literal print fidelity, spot-check the garbled formulas `(15)`, `(3.117)`, `(3.132)`, `(1.21)-(1.22)`, `(2.6)` against page images.

---

## 4. Effect on "Smith existence half is a human proof" and on L10

- **What is now supported at human-proof-conditional level.** Conditional on the published Balaban (B1)-(B3) as verified above (and standard finite-dimensional/complex analysis), Smith's §4.5 one-loop chain and the containment obligation Theorem 4.8(i)-(iv) are human-checkable; adding the Remark 4.7 reading and `β_B>0`, the UV-stability transfer Theorem 4.8(v) (equivalently Balaban LF2 Theorem 1 at the level of UV stability) is also `PROVED-CONDITIONAL`. The earlier "print-check missing" caveat for Bal85a(15), Bal85c(3.116)-(3.117), Bal87(2.2)-(2.11), Bal85d(63), (B1), (B3)(a),(c),(d), Remark 4.7 and `β_B>0` is discharged at primary-text/OCR level. `(B3)(b)` is reconstructible from printed bounds; `(3.132)` is bypassed.
- **What is still not a human proof.** (i) Literal (B2)/(3.132) remains printed-but-unproved unless patched/bypassed; (ii) report did not re-audit every line of Lemma 4.22; (iii) Smith's **full existence half Theorem 1.1** additionally consumes `(B5)/(B6)` readings, `(I1)`, `(I2)`, and §§5-11, none audited here; (iv) Lean remains incomplete/unrebuilt and is not a certificate for §4.5; (v) the paper is unrefereed. So the correct statement is: **Smith's RG/§4 + UV-stability segment is a conditional human proof on printed Balaban inputs; the full Smith existence half is not yet a human proof.**
- **L10.** Literal L10 (second-order coupling-flow computation, two-loop-tuned initial coupling, containment *by the derived flow*, uniform in spacing/step) remains **`OPEN`**: Smith computes no two-loop coefficient (Prop 4.15 is `O(g²(1+\log(1/g))^{20}) = O(u^{-1}\log^{20}u)`), uses exact shooting from terminal `u_N=h` and IVT (no prescribed two-loop initial formula, no invariant-region derivative), and Balaban's Thm 2 proof is unpublished. What is conditionally supplied is the **containment obligation** needed by LF2, not literal L10. Even a complete containment/UV-stability theorem leaves the mass-gap seed `E`, `(I1)`, `(I2)` and §§5-11 untouched.

---

## 5. Evidence files and limits

- Fetched primary text extracts in this directory: `jina_avg.txt` (CMP 98), `pbg.txt` + `reg.txt` (CMP 99), `uv3b.pdf`/`uv3.txt` + `var.pdf`/`var.txt` (CMP 102), `rg1.txt` (CMP 109), `rg2.txt` (CMP 116), `cre.txt` (CMP 119), `lfr1.txt` + `lfr2.txt` (CMP 122).
- `balaban_input_checks.py` → `balaban_input_checks.log`: pure-stdlib text-presence/locator checks (all listed checks true after whitespace normalisation; `0.33` exactly 2 occurrences in CRE; LF2 `0.31` exactly 1; `(2.46)` present).
- Secondary notes used for formula transcription/cross-check only: `[internal archive]` (page-image checks item 5 for (15); item 8 for PBG Thm 3.1/3.12); `[internal archive]` (reconstruction of (3.132)).
- **Limits:** no human page-image/print-copy verification; publisher OCR mangles some displayed equations; we did not line-audit every proof step inside Balaban's long papers or Smith §§5-11; no Lean build; no independent numerical check beyond the companion locator script. No citation or proof was fabricated; no shared file was edited.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
