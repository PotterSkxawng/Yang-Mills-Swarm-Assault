# C19 Campaign Synthesis: dimension-6 B4 channel structure, first-order OPE adjudication, and certified weighted (I1)/Ward/reconstruction chain

**Campaign C19 (the current campaign) - final campaign report.** Workdir for new computations: `the working archive`. No public repository files edited; no auxiliary workers; pure Python 3 standard library.

**Labels (strict):** `PROVED` = complete finite/exact proof or exact rational/character computation checked in the cited script; `PROVED-CONDITIONAL` = proved from explicitly named open inputs; `COUNTEREXAMPLE` = explicit finite/abstract/kinematic model or algebraic refutation (never an actual 4D Wilson counterexample unless stated); `ERRATUM`; `OPEN`.

---

## 0. Bottom line

1. **Actual 4D SU(2) Wilson status is unchanged: `OPEN`.** No actual-Wilson `(I1)`, weighted `(I1')_\varpi` density floor, `(H-OPE-ext)` residual-frame OPE with coincident subtraction, `(I2)`, `E`/Hypothesis 10.16, Ward/F3 or scalar reconstruction for Wilson, or mass gap is proved or refuted here. All exact theorems below are finite representation theory, finite probability/linear algebra, or conditional implications with named open leaves.
2. **New representation results (`PROVED`, exact 384-element B4 character algebra and exact integer/rational witnesses).**
   - `Hom_{B4}(Sym^m R^4 \otimes R^4, \Lambda^2 R^4) = (0,1,0,3,0,8,0)` for `m=0..6`; `\Lambda^2 R^4` is irreducible (`<chi,chi>=1`).
   - The weight-6 scalar dictionary contains the nonzero O(4)/B4-invariant word `C_6 = tr_{su(2)}(F_{\mu\nu}F_{\nu\rho}F_{\rho\mu})` (`C_6=6` on an explicit constant curvature).
   - The weight-6 dictionary also contains an explicit 6-dimensional copy of `\Lambda^2 R^4`: for `O_{\mu\nu}=\sum_{\rho,\sigma}\langle F_{\mu\rho},D_\nu D_\sigma F_{\rho\sigma}\rangle`, its antisymmetric part `A_{\mu\nu}=O_{\mu\nu}-O_{\nu\mu}` is nonzero on an explicit polynomial su(2) connection (`A` anti-vector `(40,-399,-251,-61,106,124)` with the witness printed in `checks.log`). Since `\Lambda^2 R^4` is B4-irreducible, `A` is injective and `V_6` contains a `\Lambda^2 R^4` tensor word. This is a **latent dictionary word**, not by itself a residual-frame channel (see item 3).
3. **Adjudication of the order-zero B4 selection rule (`PROVED` selection; `ERRATUM` to the claimed `\sigma=0,\kappa<2` upgrade).**
   - The order-zero (`m=0`) residual-frame channel space is indeed `Hom_{B4}(R^4\otimes V_4,V_6)=0` and `Hom_{B4}(R^4\otimes V_4,V_5)=53`; this confirms a prior report's selection rule and the vanishing of the order-zero `d_C=6` channel.
   - However, the full Smith Ward source/FT1 representation keeps Taylor orders `m=0,1,2` in the test field `\chi`, with parity `w\equiv m+1 \pmod 2`. At first order `m=1` (unique parity-allowed weight `w=6` term, carrying `L^{j+1-N}`), the source-frame representation is `Sym^1(R^4)\otimes R^4\otimes V_4 = R^4\otimes R^4\otimes V_4`, and
     `Hom_{B4}(Sym^1 R^4\otimes R^4\otimes V_4, V_{6,big}) = 1373 \ne 0`
     (with multiplicities `1373, 6841, 19142` at `m=1,3,5`; all even `m` vanish). The ambient `V_{6,big}` (dim 780) surjects onto `V_6`, so vanishing would have to hold on `V_{6,big}`; it does not.
   - Consequently B4 symmetry does **not** exclude a `d_C=6` channel at first Taylor order. The exact raw factor of the `m=1,w=6,d_C=6` term is `a^{-1}L(1-a)/(L-1)`, identical for every `L\ge2,N\ge1` to the `m=0,w=7,d_C=6` factor. Thus the B4-compatible post-subtraction worst exponent remains **`\sigma=1`** and the weight-loss threshold remains **`\kappa<1`**. A prior report's `\sigma=0` / `\kappa<2` conclusions are valid only for the order-zero residual alone, not for the full Ward source/`(I2)` chain, unless an additional dynamical vanishing of the `m=1,d=6` channel is proved separately. No such vanishing is currently proved; `(I2)` remains `OPEN`.
4. **Campaign-level exact chain and constants are certified.**
   - Exact channel power `\sigma(w,d;\kappa)=\max(7-w,7-d+\kappa)=7-\min(w,d-\kappa)`; critical log at `d=w+\kappa`; subtraction frontier with sparse physical dimensions `\{0,4,5,6,\dots\}`; minimal subtraction `\{0,4,5\}` (`\{4,5\}` under connectedness killing `d_C=0`); unremoved `d_C=4,5` give `\sigma=3,2`; first-order `w=6,d=4` is an independent critical term `\sigma=2`.
   - With exact `d_C\le5` subtraction and either `m=0` alone or `m=0,1,2`, the worst remaining channel is `d_C=6` at `\sigma=1` (unless a dynamical cancellation removes both `m=0,w=7,d=6` by B4 and `m=1,w=6,d=6` dynamically), giving raw `O(a^{-1}(\log)^Q)` and `(IB_\eta)` for every `\eta\in(0,1)` (endpoint `\eta=1-\kappa` only if net log power `Q\le0`). Weight floor `w_j\ge c s_j^\kappa(\log)^K` survives iff `\kappa<1` under the true `\sigma=1` chain.
   - Consumer chain: `(H-I1-ext)+(H-OPE-ext)` [both `OPEN`] `\Rightarrow (IB_\eta)\Rightarrow (FT1)\Rightarrow (FT)\Rightarrow` stress tensor/Ward `\Rightarrow F3` [no `E` needed]; with `E` [OPEN]: `F4` gap + clustering `(AN)` + annulus + spin-form `\Rightarrow` scalar `E1` on `D_0`, tests `\mathcal S_{n,\ne}` `\Rightarrow` scalar Wightman reconstruction on `H_0`. Nonscalar/frame `E1` additionally needs two-frame `(SD)`, Ward on one-frame+scalar lists, and `(AN)` on those lists (`OPEN`); sharp-time fields/spatial-coincidence contacts remain `OPEN`.
5. **No breakthrough actual-Wilson theorem; Clay remains `OPEN`.** Exact labels appear once more at the end.

---

## 1. New Theorem A - B4 representations at weight 6 and an explicit `\Lambda^2 R^4` tensor word

**Setup.** `B_4` is the 384-element signed permutation group on `R^4`. `L^2=\Lambda^2R^4` (`\dim6`), `V_4=\operatorname{Sym}^2(L^2)\cong\operatorname{Sym}^2(\mathbb R^6)` (`\dim21`), `V_5=L^2\otimes L_3` (`\dim120`), where `L_3=(R^4\otimes L^2)/\Lambda^3R^4` (`\dim20`). For SU(2), invariant tensors in the adjoint are generated by the metric `\delta` and the alternating cubic `\epsilon` (cross product), so weight-6 invariants are generated by bilinears in weights `(2,4),(3,3)` and the cubic curvature sector `\Lambda^3(L^2)` (`\dim20`). An ambient space before Bianchi/Ricci quotients is
`V_{6,big}=\Lambda^3(L^2)\oplus [L^2\otimes(\operatorname{Sym}^2R^4\otimes L^2)]\oplus (L_3\otimes L_3)`, `\dim 20+360+400=780`; every weight-6 gauge-invariant polynomial is a B4-equivariant image of `V_{6,big}`.

**Proposition A1 (`PROVED`, exact character sum over 384 matrices).**
1. `\dim V_4=21`, `\dim V_5=120`, `\dim V_{6,big}=780`, `\dim\Lambda^3(L^2)=20`.
2. `(\chi_{L^2},\chi_{L^2})=1` (`L^2` irreducible); `\operatorname{Hom}_{B_4}(1,V_4)=1`, `\operatorname{Hom}_{B_4}(1,V_5)=0`.
3. For `m=0,\dots,6`:
   `\operatorname{Hom}_{B_4}(\operatorname{Sym}^mR^4\otimes R^4,V_4)=(0,3,0,12,0,31,0)`,
   `\operatorname{Hom}_{B_4}(\operatorname{Sym}^mR^4\otimes R^4,L^2)=(0,1,0,3,0,8,0)`
   (parity extinction at even `m`; `w=6` even couples at odd `m=1,3,5`).
4. `\operatorname{Hom}_{B_4}(\Lambda^2R^4,\Lambda^3(L^2))=0`, `\operatorname{Hom}_{B_4}(1,\Lambda^3(L^2))=1`.

**Proposition A2 (`PROVED`, explicit scalar dim-6 word).** On the integer curvature
`F_{01}=(1,0,0), F_{12}=(0,1,0), F_{02}=(0,0,-1)` (all other planes zero; adjoint su(2)),
`C_6(F)=\sum_{\mu\nu\rho}\langle F_{\mu\nu}\times F_{\nu\rho},F_{\rho\mu}\rangle=6\ne0`.
`C_6` is invariant under all 384 signed permutations, under the rational rotation `(3/5,4/5)` and under the reflection `\mathrm{diag}(1,1,1,-1)`; it is central-even and lies in the trivial B4 isotypic part of `V_6`. Hence the dictionary contains a genuine scalar local polynomial of dimension 6.

**Theorem A3 (`PROVED`, explicit `\Lambda^2R^4` tensor word in `V_6`).** Define
`O_{\mu\nu}(A)=\sum_{\rho,\sigma}\langle F_{\mu\rho},D_\nu D_\sigma F_{\rho\sigma}\rangle`,
`A_{\mu\nu}=O_{\mu\nu}-O_{\nu\mu}`. This is a gauge-invariant local polynomial of weighted degree `2+2+2=6` with two open tensor slots; the slot assignment is B4-equivariant, so `A` is a B4-equivariant linear map `\Lambda^2R^4\to V_6`. Since `\Lambda^2R^4` is irreducible, its image is either `0` or a 6-dimensional copy of `\Lambda^2R^4` inside `V_6`. It is nonzero: for the explicit linear su(2) connection
`A_\mu(x)=\sum_{i=1}^4 M_{\mu i}x_i`, with the integer matrix `M` printed in `checks.log` (witness trial 0), the exact integer cross/dot computation gives
`(A_{01},A_{02},A_{03},A_{12},A_{13},A_{23})=(40,-399,-251,-61,106,124)\ne0`.
Therefore `V_6` contains a 6-dimensional `\Lambda^2R^4` tensor-word channel.

**Corollary A4 (`PROVED` finite rep).** `\dim\operatorname{Hom}_{B_4}(R^4\otimes V_4,\Lambda^2R^4)=0`, consistent with the order-zero residual-frame selection rule; the `\Lambda^2` word is a latent dictionary word and does not by itself couple to the order-zero residual times frame. Its existence shows that the order-zero vanishing in a prior report is a selection rule on the particular source representation `R^4\otimes V_4`, not absence of dimension-6 words in the dictionary.

---

## 2. Adjudication of the `d_C=6` selection rule and the first-order Taylor channel

**Two distinct statements must be separated.**

1. **Order-zero residual selection (`PROVED`, confirms a prior report).** For the order-zero residual index `R^4` and frame `V_4`, exact character summation gives
   `\operatorname{Hom}_{B_4}(R^4\otimes V_4,V_6)=0`, `\operatorname{Hom}_{B_4}(R^4\otimes V_4,V_5)=53`, `\operatorname{Hom}_{B_4}(R^4\otimes V_4,V_4)=0`, `\operatorname{Hom}_{B_4}(R^4\otimes V_4,V_0)=0`; the vanishing holds on the 780-dimensional ambient `V_{6,big}` (hence on every quotient), and the six-parameter trace-class cancellation `65520+384+384-384-384-65520=0` is reproduced in `checks.log`.
2. **Full Ward source first-order term (`PROVED`; refutes the claimed `\sigma=0,\kappa<2` propagation absent extra dynamics).** Smith's `s07:lem:parity-ward` and FT1 representation keep `m=0,1,2` Taylor orders in `\chi`; at `m=1` the parity-allowed weight is `w=6` with extra factor `L^{j+1-N}`. The channel map for this term has source-frame representation `\operatorname{Sym}^1R^4\otimes R^4\otimes V_4`, and
   `\operatorname{Hom}_{B_4}(\operatorname{Sym}^mR^4\otimes R^4\otimes V_4,V_{6,big}) = (0,1373,0,6841,0,19142,0)` for `m=0,\dots,6`.
   The `m=1` multiplicity is nonzero (`1373`), so B4 symmetry allows a `d_C=6` channel in the first-order weight-6 term. Its exact raw factor is, for every `L\ge2,N\ge1`,
   `R_{m=1}(w=6,d=6)=a^{-1}L\sum_{j=0}^{N-1}s_j^1 = a^{-1}L(1-a)/(L-1)`,
   which equals the `m=0,w=7,d=6` factor `\sum_j s_j^{-1}` exactly (checked with exact `Fraction` arithmetic for `L=3,5,7`, `N=1,2,3,5` in `checks.log` D1 and all `(L,N)` in a prior report's 4,200 identities). The `m=2` order is harmless (`\le L^2/(L-1)`, raw `\sigma\le0`).

**Consequence.** Even after exact `d_C\le5` subtraction, the first-order weight-6 term supplies raw `O(a^{-1})`, so `\sigma=1<2` (not `0`) and weight-floor survival requires `\kappa<1` (not `<2`). A prior report's `\sigma=0,\kappa<2` consumer claims are `ERRATUM`/overclaims for the full Ward-source/`(I2)` chain; they are correct only for the order-zero residual component by itself. If a future proof establishes dynamical vanishing of the `m=1,d=6` channel coefficient (or exact subtraction through `d_C=6` at first order), then `\sigma` drops to `0` and the tolerance widens to `\kappa<2`; that vanishing is not proved and is not a consequence of B4 characters.

---

## 3. Full C19 campaign synthesis and errata ledger

**Thread outputs integrated (read-only):**
- **a prior report (Proof P1):** fixed-truncation `D`-dependent constants do not imply a `D`-uniform residual pairing bound; explicit kinematic channel family `c_d=L^d` gives raw `\ge L^{7(D-7)}` at truncation `D` (`\sigma=3` at `D=a^{-3}+7`). Repaired input is a **uniform** extended hypothesis `(H-I1-unif)+(H-OPE-tail)`. Complete `m=0,1,2` Taylor-order table; `m=0,w=7,d=6` and `m=1,w=6,d=6` raw factors identical; tail constant `\sum_{d\ge8}s_j^{d-7}\le L/(L-1)s_j`, summed `\le L(1-a)/(L-1)^2\le2(1-a)`.
- **prior reports (P3/E3):** exact degree-5 quotient `Q=V_5/DF` (`\dim V_5=120`, `\dim DF=84`, `\dim Q=36`), `\operatorname{Hom}_{B_4}(R^4,Q)=0`, isomorphism `\operatorname{Hom}(R^4,DF)\to\operatorname{Hom}(R^4,V_5)` (dim 3); `\operatorname{Hom}(\operatorname{Sym}^mR^4\otimes R^4,Q)` nonzero at even `m=2,4,6` (`4,18,48`), confirming Smith's order-zero integration-by-parts lemma and isolating the exact quotient to subtract beyond order zero. Finite-volume bare-link density bound `e^{-1536\beta n'^4}` gives `\kappa_{\rm eff}\ge(768/5)n'^4/(n'-1)` (diverges super-polynomially, unusable for `\kappa<1`; qualifies a prior report).
- **a prior report (E1):** distributional finite-part theorem in `R^4` for OPE homogeneity `\lambda=d_C-11`: poles at `d_C=7-2k\in\{7,5,3,1,\dots\}`; among Smith physical channels only `d_C=5` (`k=1`, `\Delta\delta` contact residue `2\pi^2a_1`) and `d_C=7` (`k=0`, `\delta` residue `2\pi^2a_0`). `d_C=0,4,6` are non-poles with unique finite parts; `d_C=5` has both leading `s^{-2}` and contact ambiguity, so exact subtraction must kill the whole channel.
- **a prior report (E2):** damped channel exponent `\sigma(w,d;\kappa,\theta)=\max(7-w-\theta,7-d+\kappa-\theta)` with channel damping `a^\theta`; dictionary-aware subtraction with sparse dimensions `\{0\}\cup\{d\ge4\}`; damped endpoint window `(0,1+\theta-\kappa]` iff net log `Q\le0`, else `(0,1+\theta-\kappa)`; all-channel aggregate bound; 18-node/23-edge dependency DAG.
- **a prior report (E4):** order-zero `B_4` selection rule; its `\sigma=0,\kappa<2` propagation is corrected in §2 by the `m=1` weight-6 channel.
- **a prior report (X2):** independent replication 20,249/0; sparse-channel bottleneck correction: for cutoff `m<4` the surviving physical channel is `d=4`, not `d=m+1`; exact minimal cutoff `m_{\min}(\kappa)=\lfloor4+\kappa\rfloor+1`; endpoint net-log form `Q=P-K`; notes stale `225/8` log report is not reproducible against current files.
- **a prior report (X3):** complete finite-space weighted norm theorem `C_{p,q}(w)` for all `1\le p,q\le\infty`; floor feasibility phase transition is input `q` vs output `p` (for `q\ge p` or `p\le q` finite, no atom-mass penalty; for `q<p<\infty`, floor `\le C_0^p p_{\min}^{p/q-1}`; `p=\infty` needs `p_{\min}^{1/q}`); corrects the older blanket `L^p` reading. Two-parameter subtraction-error exponent `\sigma(w,d;\alpha,\beta)=\max(7-w-\alpha,7-d-\alpha-\beta)`; imperfect subtraction thresholds.
- **a prior report (Bridge B1):** sharp `L^p` constants `C_p(w)=\max_A w(A)/\nu(A)^{1/p}`, centered `C_p^0(w)`; tower floor `C_*=\max(1,\max_{j,A}f_j(A)/[\nu(A)CP_{j,N}(A)])`; general floor-loss criterion `\kappa_*=\limsup\log g/\log(1/s)<1`; free-QFT counterexamples (massless scalar no gap; massive+Maxwell scalar sector gap but full gap 0; `\kappa_*=1` with log fails).
- **a prior report (F2):** independent C19 verification package (`verify_c19.py`, 0 failures) and new correction to the prior report absolute-budget theorem: literal universal `E[w_N]\le V^N(1)` is false (`X\equiv1,w\equiv1` counterexample); corrected minimax value `U_2(1)=(101-14\sqrt7)/108\in(9/16,19/32)`, `U_N(1)\le V^N(1)\le4/(N+4)`, iterates `3/4,39/64,8463/16384`; minor errata a prior report `w\ge8,d=6` factor bounded by `a^{-1}L/(L-1)` not `a^{-1}/(L-1)`, a prior report `\sum_{n=0}^4 81^n=43,584,805`.
- **a prior report (Scout S1):** exact frame contact space `\operatorname{Hom}_{B_4}(\Lambda^2,\operatorname{End}(V_{19}))` dimension `10=3+5+1+1`; canonical derivative contact `dD` orbit dimension 3 leaves a 7-dimensional noncanonical contact gap; scalar-sector F3 constrains none of it, so frame E1 cannot follow from B4 covariance plus scalar F3 alone. External literature survey: no external artifact discharges Smith's `(I1)/(I2)/E`, F3/scalar E1, or mass gap (credits unchanged from a prior report: the external public package Apache-2.0 package existence-only; Alpöge-Sussman cite-only; Shoal; Smith Zenodo; lower-dimensional comparators).
- **prior reports:** not all had reports at the campaign cut; their files are read-only and no claim depends on an unreported slot.

**Campaign conflict resolutions / errata ledger.**
- `E-C19-1` (`ERRATUM`, our §2): A prior report's `\sigma=0,\kappa<2` holds only for the order-zero residual; the `m=1,w=6` Taylor term has nonzero B4 channel maps into `V_{6,big}` (1373) and identical raw factor to `m=0,w=7`; correct full-source margin is `\sigma=1`, `\kappa<1` absent an extra dynamical vanishing. All other a prior report order-zero selection values (`m_0=0,m_4=0,m_5=53,m_6=0`) confirmed.
- `E-C19-2` (a prior report): A prior report universal absolute-budget bound needs the minimax qualifier; corrected `U_N` theorem confirmed.
- `E-C19-3` (a prior report): A prior report unqualified endpoint `\eta\in(0,1-\kappa]` is false when net log `Q>0`; endpoint closed iff `Q\le0`.
- `E-C19-4` (prior reports): minor a prior report factor `L/(L-1)` correction, a prior report off-by-one, stale a prior report log note withdrawn.
- **No conflict** between our Theorem A3 (`\Lambda^2` word exists in `V_6`) and a prior report's order-zero selection `\operatorname{Hom}(R^4\otimes V_4,V_6)=0`: both are exact; `\operatorname{Hom}(R^4\otimes V_4,\Lambda^2)=0` explains compatibility.

---

## 4. Certified full conditional chain with exact constants

```
(H-I1-ext)  pointwise Smith (I1) for extended dictionary (W_7=a^{-7}R_nu, partners, frames) [OPEN]
(H-OPE-ext) residual-frame OPE remainder + coefficient singularity, UNIFORM in truncation [OPEN]
            (fixed-D version alone insufficient: A prior report kinematic family)
exact coincident subtraction of d_C<=5 (physical {0,4,5}; {4,5} under connectedness) [OPEN]
floor w_j >= c s_j^kappa (log(1/s_j))^K with kappa < 1 [OPEN for Wilson; literal varpi fails: c_eff>=7A_0/4, kappa=0]
   => raw sigma = 1+kappa < 2, (IB_eta) for every eta in (0, min(1,1-kappa))
      [endpoint eta=1-kappa iff net log Q=P-K <= 0]
   => (FT1), (FT) [Smith s07:prop:FT]
   => stress tensor + scalar-sector Ward identity => F3 [s07:thm:ward; NO E needed]
E = Hypothesis 10.16 [OPEN] => F4 scalar gap => clustering (AN) => annulus + F3
   => twisted identity => spin-form => scalar E1 on D_0, tests S_{n,!=}
   => scalar-sector Wightman reconstruction on H_0 (fields D_0) [s10, PROVED-CONDITIONAL on E + (I2-chain) + standing Smith inputs]
nonscalar/frame E1: additionally needs two-frame (SD), Ward on one-frame+scalar lists, (AN) there [OPEN]
sharp-time fields / spatial-coincidence contacts: OPEN (S_2 distributional no-go from a prior report)
```

**Exact constants/checks:** `\sigma(w,d;\kappa)=\max(7-w,7-d+\kappa)`; sparse-channel cutoff `m_{\min}(\kappa)=\lfloor4+\kappa\rfloor+1`; unremoved `d=0,4,5` give `\sigma=7,3,2`; `m=0,w=7,d=6` and `m=1,w=6,d=6` raw `a^{-1}L(1-a)/(L-1)\le2a^{-1}`; `m=2,w=7,d=6` raw `L^2(1-a)/(L-1)`; `m=2,w=7,d=5` raw `L^2N`; weight-loss threshold `\kappa<1` (under true `\sigma=1`); any finite `c_eff` floor `\exp[-c_eff(\log(1/s))^{p_0}]` has `\kappa_*=0` (harmless power-wise); gathering all `d_C\ge6` assumes uniform tail hypothesis `(H-OPE-tail)`.

---

## 5. Reproducibility and new checks

- `checks.py` → `checks.log`: **98 PASS / 0 FAIL**, pure Python 3 stdlib, deterministic, exact `Fraction` and integer arithmetic. It certifies:
  - §A: 384-element B4 characters, dimensions, hom tables `(0,3,0,12,0,31,0)`, `(0,1,0,3,0,8,0)`, order-zero selection `Hom(R^4\otimes V_4,V_{6,big})=0`, `Hom(R^4\otimes V_4,V_5)=53`, and Taylor-order `m=0..6` `Hom(\operatorname{Sym}^mR^4\otimes R^4\otimes V_4,V_{6,big})=(0,1373,0,6841,0,19142,0)`.
  - §B: explicit `C_6=6` nonzero; invariance under all 384 B4 matrices and rational rotation/reflection.
  - §C: explicit linear su(2) connection witness `M` and nonzero `A_{\mu\nu}` anti-vector `(40,-399,-251,-61,106,124)`.
  - §D: exact channel raw-factor identities including `raw(m=0,w=7,d=6)=raw(m=1,w=6,d=6)` and all `m=2`/critical formulas over `L=3,5,7`, `N=1,2,3,5` (60 exact identities).
  - §E: finite-state atom-mass WPD, strict supermartingale, floor profile and tower loss.
- Upstream C19 scripts/logs from prior reports were read, not modified; their independent totals are recorded in §3. `verify_c19.py` (independent package) reports 0 failures.

---

## 6. Final exact labels

- **PROVED (finite/abstract/exact):** B4 character/hom tables and `\Lambda^2` occurrence in `V_6`; order-zero selection `d_C=0,4,6` vanish, `d_C=5` multiplicity 53; first-order `m=1` weight-6 channel allowed (`Hom=1373`) and raw-factor equality; channel power `\sigma(w,d;\kappa)`, sparse subtraction frontier, endpoint log conditions, weight-loss threshold `\kappa<1`; sharp `L^p`/`L^q` conditional-expectation constants, atom-mass admissibility/supermartingale/tower floor criteria; distributional finite-part poles at `d_C=5,7`; frame contact-space dimension 10 / 7-dimensional noncanonical gap; corrected minimax absolute-budget theorem.
- **PROVED-CONDITIONAL on named open inputs:** `(H-I1-ext)+(H-OPE-ext)` (+ uniform truncation version) + exact `d_C\le5` subtraction + floor `\kappa<1` (or `\kappa=0` under `(I1)`) `\Rightarrow (IB_\eta)\Rightarrow (FT1)\Rightarrow` Ward/stress `\Rightarrow F3`; adding `E` gives scalar `E1` and scalar Wightman reconstruction on `H_0`.
- **COUNTEREXAMPLE / ERRATUM (not actual Wilson):** A prior report `\sigma=0,\kappa<2` overclaim for the full first-order Ward source; a prior report literal absolute-budget universal bound; a prior report endpoint qualification; minor prior reports constants; fixed-truncation `(H-OPE-ext)` non-uniform kinematic family; `d_C\le5` omission breaks `\sigma<2`; free-QFT/`\kappa_*=1` counterexamples.
- **OPEN:** actual 4D SU(2) Wilson `(I1)`/`(I1')_\varpi` density/operator-representative floor, `(H-OPE-ext)` uniform residual-frame OPE with exact coincident subtraction, `(I2)`, `E`/Hyp. 10.16, Ward/F3/scalar `E1`/Wightman reconstruction for Wilson, nonscalar frame `E1` extra inputs, sharp-time fields, mass gap; Clay problem.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
