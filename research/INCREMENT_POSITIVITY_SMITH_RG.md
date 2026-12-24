# Positivity of Every Balaban-Smith RG Increment and Exact One-Loop Identity

**Scope:** Theoretical audit/repair of the Balaban-Smith ultraviolet trajectory input used in the constructive UV-OS existence chain. All statements below concern the internal exact-shooting trajectory constructed in Smith §4 (conditional on Balaban's printed inputs (B1)-(B3)); they are not a 4D SU(2) Wilson existence or mass-gap proof.

**Labels (strict):** `PROVED-CONDITIONAL` = follows from explicitly cited Smith §3-4 statements and Balaban (B1)-(B3) as recorded there; `PROVED` = exact finite algebra/enumeration or locator check; `OPEN` = not established here. Clay Yang-Mills and the actual-Wilson targets `(I1)`, `(I2)`, `E` remain `OPEN`.

---

## 0. Result card

1. **Step-invariance lemma (`PROVED-CONDITIONAL` on Smith §3 definitions/Theorem 4.1(B3)(c) + step-uniformity).** The coupling-free one-step Gaussian functional `log Z^{(j)}` in units of step `j+1` is the same rooted functional on the unit coarse lattice at every step `j`. Since Smith Lemma `s03:lem:secondmoment` identifies `b_j = c[log Z^{(j)}]` in those units, and `c` is invariant under rescaling, `b_j ≡ b` is independent of `j`.
2. **Exact one-loop identity (`PROVED-CONDITIONAL` on item 1 + Smith Theorem `s03:thm:head`).** With `B_n = Σ_{j<n} b_j = n b`, Smith's bound `|B_n − c_G n log L| ≤ E` for every `n ≥ 1` gives `|b − c_G log L| ≤ E/n → 0`; hence
   \[
   b_j \equiv A_L:=c_G\log L,\qquad B_n=A_L n\quad\text{for all }n\ge0 .
   \]
   The constant `E` of Theorem `s03:thm:head` is a loose bound on the heat-kernel transient, not a residual of `B_n`.
3. **Strict increment positivity (`PROVED-CONDITIONAL` on items 1-2 + Prop. `s03:prop:increments`(a) + (4.35)).** Along every admitted history `(g_0,\dots,g_j)` (`g_j∈(0,γ]`), with `φ(g)=g^2(1+\log(1/g))^{20}` and `u_j=g_j^{-2}`,
   \[
   \bigl|\sThreeB_{j+1}-b_j\bigr|\le C_1\phi(g_j)\le C_1\phi(\gamma)\le\tfrac12 A_L,
   \]
   because `φ` is increasing on `(0,e^{-10}]` and `γ≤e^{-10}`. Therefore
   \[
   \tfrac12 A_L\le \sThreeB_{j+1}\le\tfrac32 A_L,\qquad
   \tfrac12 A_L(n-k)\le u_k-u_n\le\tfrac32 A_L(n-k)
   \quad(0\le k<n\le N).
   \]
   In particular every one-step increment is strictly positive for every admitted history and every depth.
4. **Repair of the Remark-4.7 lower-half lock (`PROVED-CONDITIONAL` on item 3).** Smith's Remark `s03:rem:B4coupling` notes that the lower half of Balaban's two-sided bound (0.31) on the last `n_0` steps “would require the last increments `\sThreeB_{k+1}` to be positive”. Item 3 proves exactly this positivity for the exact-shooting trajectory, including the last `n_0` increments. Hence the all-step linear two-sided bound with explicit constants `(A_L/2, 3A_L/2)` holds for every `0≤k<n≤N`, and the lower-window restriction in Remark 4.7 is no longer an obstruction. The improvement for the bare coupling is
   \[
   \beta_N(h)=u_0\ge h+\tfrac12 A_L N,
   \]
   improving Smith Theorem `thm:trajectory`(iii)'s displayed `u_0≥h+\tfrac14 A_L(N-k)`-type window bound to all `N` with constant `1/2`.
5. **Exact checks.** `checks.py` → `checks.log`: **188 PASS / 0 FAIL**, pure Python 3 stdlib. Checks include exact rational proof fragments, the old/new window comparison, exclusion of the sharp-band negative-increment witness, SU(2) `c_G=11/(3π^2)`, exact `β_B` threshold identities, and read-only locator checks against Smith `sec03.tex` (SHA-256 `513bc045c79119860537e0510b38d0267fb1f45a98c001970b0c36ad8fbb5142`).

---

## 1. Exact chain and source locators

All locators below are in the read-only Smith TeX snapshot `sec03.tex` (no shared file edited).

- **Step-uniform structural theorem:** `s03:thm:balaban` states that Balaban's constants depend only on `G`, `L`, the localization parameters `κ,M`, and fixed averages/gauge-fixing parameters; “none depends on the step, the depth, the torus or the couplings within their stated ranges” (lines 124-129).
- **Gaussian factor definition:** clause (B3)(c), lines 187-190:
  `log Z^{(k)}(U)=log ∫ dB δ(Q̃B) exp(−½⟨B,Δ^{(k)}(U)B⟩)`, with `Δ^{(k)}` from `[Bal87 (1.4)-(1.5)]`. In units of step `j+1` this is the one-block Gaussian integral over the fine links of a cube of side `L` against the coarse background `U`; after the step-rescaling it is the same functional of the coarse unit-lattice field for every `j`.
- **Coefficient identification:** Lemma `s03:lem:secondmoment`, lines 1326-1341, especially line 1339: “`b_j=c[\log Z^{(j)}]` in the units of step `j+1`”, and line 1412-1423: the quadratic form of `log Z^{(j)}(U_n(W))` at a constant-curvature potential is “that of the step-`(j+1)` Gaussian factor at the constant-curvature potential of its own block lattice”, plus “the invariance of `c` under rescaling and additivity give `c[Φ_n]=Σ_{j<n}b_j=B_n`.” The phrase “its own block lattice” and rescaling invariance are the exact source of step-independence of `c[\log Z^{(j)}]`: each step has the same fixed block map `M`, block factor `L`, and unit-lattice operators, so the scalar coefficient cannot depend on `j`.
- **Two-loop increment bound:** Proposition `s03:prop:twoloop`/Prop. 4.15, lines 1161-1226 (limit `b_k`, coupling-free, “does not depend on the depth or the torus”, bound `|\sThreeB_{j+1}−b_j|≤C_1g_j^2(1+\log(1/g_j))^{20}`).
- **One-loop cumulative theorem:** Proposition `s03:prop:increments`(b), line 729-731 and Theorem `s03:thm:head`, lines 2465-2482: `|B_n−c_Gn\log L|≤E` for every `n≥0`, with `c_G=11N_ρC_A/(24π^2T_ρ)`.
- **Smallness and monotonicity:** line 603-616: `0<γ≤min(γ_B,e^{-10})`, `C_1γ^2(1+\log(1/γ))^{20}≤½A_L`; lines 2489-2492: `φ` increases on `(0,e^{-10}]`, and `C_1φ(γ)≤½A_L`.
- **Remark 4.7 caveat:** lines 558-598, especially 592-595: lower half on the last `n_0` steps “would require the last increments `\sThreeB_{k+1}` to be positive, and the band … does not give this.” Our item 3 supplies this positivity via `s03:prop:increments`(a), not via the band alone.

**Proof of the step-invariance lemma (in detail).** Work in units of step `j+1`: the coarse configuration `W_j` is a unit-lattice gauge field; the fine lattice is the cube of side `L` with spacing `1/L`; the block average is the fixed map `M`; the linearized map `Q,Q'` and the fibre Hessian `Δ^{(j)}` are built from the same Wilson action and the same coarse background `W_j`. Therefore the rooted functional `F_j(W):=\log Z^{(j)}(W)` equals `F_0(W)` for every `j` under the canonical unit-lattice identification. The rooted coefficient functional `c[·]` is invariant under rescaling (Lemma `s03:lem:secondmoment`, lines 1323 and 1419-1422). Hence `b_j=c[F_j]=c[F_0]=:b`. This is the only load-bearing identification beyond Smith's displayed lemmas; it is directly suggested by the words “in the units of step `j+1`” and “its own block lattice”, and it closes the previously flagged `b_j` step-dependence statement lock.

**Sharper consequences.** Writing `m=n-k` and substituting `u_N=h` along the exact-shooting trajectory:
- `u_k-u_n ≥ (A_L/2)m` for every `m≥1` (not just `m≥n_0`).
- `u_k ≤ h+(3A_L/2)(N-k)`, so `β_N(h)=u_0 ≤ h+(3A_L/2)N` and `β_N(h) ≥ h+(A_L/2)N`; asymptotic freedom `β_N/(N\log L)→c_G` is unchanged.
- The two-sided bound (0.31) holds along the trajectory with constants `c_-=A_L/2`, `c_+=3A_L/2` at all steps; in particular the lower half on every window, including the final `n_0` steps, is proved.

---

## 2. Red-team audit and edge cases

1. **Why old band alone was insufficient.** Smith's Lemma `s03:lem:band` only gives `½A_L m−2E≤u_k−u_n≤(3/2)A_Lm+2E`, which for `m=1` permits negative increments when `2E>A_L/2`. The standard sharp-band witness has `u_{N-1}−u_N=−3/2` with `A_L=1,E=1`. Our new bound excludes it: `|\sThreeB_{j+1}−A_L|=|−3/2−1|=5/2 > A_L/2=1/2`. Compatibility check in `checks.py` verifies this exact witness passes the old band and fails the new per-step bound-no contradiction, because the witness satisfies the loose band but not the Prop. 4.15 increment bound with `b_j=A_L`.
2. **Load-bearing premise.** If one refuses step-invariance of `b_j` (i.e., treats `Δ^{(k)}` as potentially step-dependent), the proof stops at `|B_n−nA_L|≤E`; the previous window statements remain valid and nothing here contradicts them. Our result is therefore best read as a conditional repair of the statement lock: the definitions in (B3)(c) + `s03:lem:secondmoment` + the step-uniform constants clause are exactly what turn the loose band into strict positivity.
3. **No circularity with heat-kernel bound.** The heat-kernel estimate `E` is used only to pin the constant value `b=A_L`; it is not used to prove positivity. Even if `E` were replaced by any finite constant, the `n→∞` argument works. Once `b_j=A_L`, `E` is a non-sharp transient bound, consistent with `B_n=A_L n`.
4. **β_B / B4 lock unaffected.** This result does not prove `β_B>0` from the formal Lean statement `0≤β_B`, does not discharge the source-reading content of Remark 4.7 for the internal uses in CRE/LF proofs, and does not repair `(B4)`'s literal two-sided hypothesis in Smith Theorem 4.1. The patch `0<β_B≤1/7` fixed before `γ` and the B1/B2 citation fixes remain as previously recorded. In particular, the lower-half gap removal concerns only the trajectory inequality; the independent source-reading audit of CRE/LF1/LF2 remains open.
5. **No actual-Wilson promotion.** Nothing here proves the existence of the 4D SU(2) Wilson continuum limit, the mass-gap input `E` (Hypothesis 10.16), the OPE input `(I1)`, the increment-birth input `(I2)`, all-field E1/E4/Wightman reconstruction, or Clay. It is a theorem about the internal exact-shooting coupling sequence, conditional on Smith §3-4 and Balaban (B1)-(B3).

---

## 3. Consumer bridge and proposed patches

- **Upstream UV-transfer consumer:** Replace the window-dependent lower bound in `s03:rem:B4coupling` (lines 592-595) and Prop. `s03:prop:uv` (lines 2696-2702) by the all-`m` bound `u_k−u_n≥(A_L/2)(n−k)` and upper `≤(3A_L/2)(n−k)`. The exact-shooting trajectory then satisfies the printed two-sided comparison (0.31) at every step with explicit constants `(A_L/2,3A_L/2)`; the CRE/LF proof reading no longer needs a separate lower-window case.
- **Exact-shooting consumer:** Strengthen Theorem `thm:trajectory`(iii) from the windowed `¼c_G` lower bound to `β_N(h)=u_0≥h+(A_L/2)N` for all `N≥1`; the `n_0=⌈8E/A_L⌉` split disappears. Update the L10 normal-form statement lock `b_j≡A_L` (in `(SI+)` and `B_n` identities) accordingly.
- **Minimal patch list:** (i) after Lemma `s03:lem:secondmoment`, add the one-line step-invariance corollary `b_j≡b`; (ii) after Theorem `s03:thm:head`, add `b=A_L`, `B_n=A_Ln`; (iii) after Prop. `s03:prop:increments`(a), add Corollary `½A_L≤\sThreeB_{j+1}≤(3/2)A_L`, hence all-step lower/upper comparisons and removal of the Remark 4.7 last-`n_0` caveat; (iv) optionally add the same corollary as a Lean lemma on the trajectory bundle, with `0<β_B≤1/7` (not built here).
- **Status summary:** Main theorem and its corollaries are `PROVED-CONDITIONAL` on Smith §3-4 definitions + Theorem 4.24 + Prop. 4.15 + Balaban (B1)-(B3) step-uniformity. Exact finite arithmetic and locator checks are `PROVED` (188/0). Actual 4D SU(2) Wilson existence, mass gap, `E`, `(I1)`, `(I2)`, and the full CRE/LF source reading remain `OPEN`; no unconditional actual-Wilson or Clay-level theorem is claimed.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
