# Concrete remaining attacks on O4c/LOC2, c2_infinity = B_L, and B_eff

**Public scout summary (report).** This note maps the newest renormalization-chain reports and the external research handoff to five concrete, credit-exact attacks. It proves no new Yang-Mills theorem: actual 4D SU(2) Wilson `(O4c)/(LOC2*)`, `c₂∞=B_L`, history independence, pinned Balaban `B_eff` and `B_eff=B_L` remain `OPEN`. All finite, local, model-class and abstract results below are labelled as such.

## Top five attacks

### 1. C11-L7 orphan - exact non-Wilson separator theorem (2D Ising low-T, 2D Z₂ flat)
- **Credit:** the report scope bridge (`SCOPE-TESTBED`: 2D Ising low-temperature scaling is gapped with exponential clustering yet `D^{(2)}_∞∈[1.9197,2.0813]→3log2>2/137`; the 2D Z₂ flat gauge fixed point is gapped/topological with `D^{(2)}_∞→∞=3log2`); the report ledger audit records C11-L7 as the one item with **no primary non-governance claimant**.
- **Target:** prove the exact 2D Ising low-T and 2D Z₂ flat separator theorems, including exact `D∞=3log2>2/137` and the spectral gap, turning the seed remark into a proved non-Wilson separator theorem.
- **First check:** exact 2D Ising torus partition functions via Pfaffian/Kac-Ward for small even tori; extract the exact free-energy cancellation and `3log2` limit with certified rational/algebraic brackets; separately compute the Z₂ flat transfer spectrum.
- **Close/refute:** `PROVED`/`COUNTEREXAMPLE` in the stated 2D class; actual-Wilson C11-L7 stays `OPEN`.

### 2. Pinned Balaban block determinant sequence `B_1` (not the local 1-/2-plaquette model)
- **Credit:** the pinned-Balaban attack map (`b_k=c_{2,k}(R_*^G)`, `B_1=lim N^{-1}Σ b_k`, compare with `B_L` on the smallest certified block/tube `2×4^3` or exact finite Gaussian matrix, credits to earlier report/earlier report/earlier report/earlier report); the exact residual logic (`B_eff=B_L` iff the single scalar `(M): c₂⁰+L(V∞)+Q(V∞,V∞)=B_L`); the exact determinant-tail object resolution on the local SU(2) plaquette/ladder (right-trivialized `H₂(V)` gives `L_G=-6155/12288, Q_G=361/2048`; ordinary-coordinate Hessian gives `L_G=-4015/9216, Q_G=625/4608`; exact two-plaquette ladder values `L_G^(2)=-526394487606440275/15040469158768204722`, `Q_G^(2)=-1719934005744627665/360971259810436913328`); the multi-field determinant identity including the indispensable `E[V_3O_1]` channel.
- **Target:** compute exact rational/interval determinant and covariance-jet values on the smallest pinned Balaban block/tube, enclosing `b_k` and `B_1`, and compare with the certified `B_L(13)` bracket; separately compute `c₂⁰` and the determinant feedback on the same block.
- **First check:** reproduce the right-tangent single-plaquette and ladder controls; resolve the linear-coefficient mismatch between the pinned one-plaquette computations (`Ldet_xy=-366019/6291456` vs `L_det=-653/6144`, same `Q_det=967/9216`), locking the Wick channel and coordinate object; then evaluate the pinned block determinant.
- **Close/refute:** certified enclosure of `B_1` vs `B_L` or proof that a finite-rank/affine reduction fails; finite-block result remains finite-model, actual-Wilson `OPEN`.

### 3. Scale-section block-size transport (`B_eff(s)=b−3γs`, not `b−2γs`)
- **Credit:** the report residual/scale-section report: for a slope-one analytic section `u_s=h_s(x)=x+c₁(s)/x+O(x⁻²)`, `B_ind(s,t)=bt+c₁(s)−c₁(s+t)`; for `c₁(s)=γs²`, `B_eff(s)=B_ind(s,s)/s=b−3γs` (prior `b−2γs` dropped `−γt²`), values `2,1/2,−1` at `b=2,γ=1/2`; for `b=159/100,γ=1/5` the residual vs `c_*` is positive at `L=3` and negative at `L=13`. Section-compatible semigroups give `B_eff(L)=βlogL`, reducing matching to `β=c_*`; exact block-size composability alone does not fix the sign.
- **Target:** prove or refute exact composability/section compatibility of the actual Smith/Balaban two-loop block map; test whether one-scale tuning at `L=3` can be transported to `L=13`.
- **First check:** exact Laurent conjugation/composition on the truncated two-loop flow at rational parameters, reproducing the `L=3`/`L=13` sign flip; inspect the printed Smith source/companion ledger for any exact semigroup composition link between `L=3` and `L=13` (note `c_{2,k}` is not printed in `sec03.tex`).
- **Close/refute:** theorem or exact obstruction in the formal block-map class; actual-Wilson `M₀,R_G,c₂⁰,L,Q` stay `OPEN`.

### 4. External Lean scaffold reuse for the O4c tree-sum / old-birth uniformity layer
- **Credit:** external handoff audit of Scott Armstrong's `balaban-lean` (`493e9eb9`, Apache-2.0, 3,715 Lean files/1,087,586 lines; formalizes Balaban 1995-99 O(N) spin-model RG, not 4D gauge; exactly two `by sorry` frozen roots; 28 files reused unchanged in the 3D abelian-Higgs project `qed3-mass-gap`); the report sharp-rate/tree-sum reports (factor-union lower bound, exact `S₄(δ₀/n)^n` tree sum, Cauchy-min, old-birth geometric sum).
- **Target:** audit whether `Balaban/Gaussian/Schur.lean`, `Green/BallSums.lean`, `Green/BlockDistance.lean`, `Frozen/Model/Torus.lean` supply reusable formal lemmas for the O4c tree-sum or old-birth uniformity bounds; port a self-contained Lean lemma if reusable, otherwise deliver an exact O(N)-vs-gauge mismatch report.
- **First check:** pinned read-only inspection of those files and theorem statements at `493e9eb9`; map to the report factor-union/tree-sum lemmas; record Apache-2.0 credit and the two `by sorry` roots.
- **Close/refute:** machine-checked reusable lemma or exact mismatch verdict; actual-Wilson C11-L1 stays `OPEN`.

### 5. Canonical reconciliation of the 37-, 51-, and 57-node consumer DAGs
- **Credit:** the three report consumer/bridge graphs (37-node three-gate DAG; 51-node principal-box/interface DAG; 57-node validated consumer graph with all 21 actual-Wilson roots `OPEN`, including `O4c/c2_infinity/B_eff`, and no C16/C17 edge to E/`(I1)/(I2)`/OPE/Ward/OS/mass gap); the report sharp torus rate `κ<min(κ₀,δ₀/4)` and kernel rate ceiling `δ₀`; the corrected single scalar residual `(M0)`/`(M<=)`; the report chief ruling retiring older fixed `κ_V` values as “sharp” (conservative fallbacks only).
- **Target:** merge into one canonical typed DAG: replace stale `κ_V=min(κ₀/2,δ₀/16)` and `min(κ₀/2,3δ₀/16)` by the rate-ceiling theorem `∀η<min(κ₀,δ₀/4)`, replace “iff `(R1)∧(R3)`” by scalar `(M0)`/`(M<=)`, add scale-section provenance, and re-run acyclicity/forbidden-edge checks.
- **First check:** pure-stdlib Kahn topological sort plus reachability/forbidden-path audit over the merged node/edge tables, asserting stale rate strings are absent and every cross-domain edge carries a nonempty missing hypothesis.
- **Close/refute:** one canonical validated graph; `PROVED` graph/algebra; actual-Wilson E/H2/mass gap remain `OPEN`; no C11→E path may appear.

## Key corrections to carry forward
- `B_eff=B_L` is a **single scalar cancellation** `(c₂⁰−B_L)+L(V∞)+Q(V∞,V∞)=0`, not “`(R1)` and `(R3)`”; both clauses can fail while equality holds (exact compensation witnesses).
- Fixed `κ_V` values in older reports are superseded by the admissible rate ceiling `min(κ₀,δ₀/4)` (not asserted as attained); pure-exponential kernel rate every `δ<δ₀`.
- Determinant-tail values depend on the fluctuation-coordinate Hessian object (right-trivialized vs ordinary coordinate); the pinned one-plaquette `L_det` discrepancy between two report computations remains to be locked.
- `c_{2,k}` is **not printed** in Smith's `sec03.tex`; autonomy yields only a conditional one-loop lock `b_k≡A_L`, not actual-Wilson `(SI+)`.
- External map: no external artifact in the handoff supplies actual-Wilson `(O4c)`, `(LOC2*)`, `(M₀,R_G)`, or `B_eff≤/=B_L`. Reusable items are exact-rational certificate/checker architecture (Yi Yu Zenodo 25530047, SU(3), cite-only), Lean RG templates (`balaban-lean`, O(N), Apache-2.0), and red-team guards (SO(3)/adjoint box `(S)` counterexample and GF(2) `log 8` sector count; SU(3) nonabelian Griffiths disproof).

## Scope
All actual 4D SU(2) Wilson C11-L1..L8 targets remain `OPEN`/`PROVED-CONDITIONAL` exactly as recorded in the earlier working reports C11 ledgers. Finite/local/model/abstract results are never evidence for an actual-Wilson theorem.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
