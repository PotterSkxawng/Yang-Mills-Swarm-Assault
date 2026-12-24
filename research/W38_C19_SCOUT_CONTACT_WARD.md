# the current campaign C19 Scout/Literature - Weighted (I1)/I2, OPE subtraction, Ward/F3, reconstruction

**Role:** Scout/Literature (S1), Campaign C19. **Date:** 2026-12-23.
**Deliverables:** this REPORT.md; `checks.py` (pure Python 3 stdlib, deterministic); `checks.log` (all asserted checks pass, 2,270 exact Fraction arithmetic checks plus exact 384-element B4 representation checks); `tables/b4_contact_audit.json`, `tables/channel_audit.csv`.
**Labels (strict):** `PROVED` = complete elementary/exact finite computation checked here or quoted with locator; `PROVED-CONDITIONAL` = proved from named unproved inputs; `PROOF SKETCH WITH GAPS`; `NUMERICAL`; `COUNTEREXAMPLE`; `OPEN`. No actual 4D SU(2)/SU(N) Wilson `(I1)`, `(I2)`, `E`, or mass-gap theorem is proved or refuted; Clay remains `OPEN`.

---

## 0. Verdict card

| Item | Result | Label |
|---|---|---|
| **New exact theorem (contact space on curvature frame)** | For `B4` (order 384) on `so(4)=Lambda^2 R^4` and the curvature frame `F=Sym^2(Lambda^2 R^4)=F0⊕A⊕W`, `dim F=21`, `dim F0=2`, `dim A=9`, `dim W=10`, `V19=A⊕W` (19): `dim Hom_{B4}(Lambda^2, End(V19)) = 10`, decomposing as `3` (End A) `+ 5` (End W) `+ 1` (A→W) `+ 1` (W→A). The canonical derivative contact `dD(X)` is in `End(A)⊕End(W)` with zero cross terms. The commutant of `D(B4)` on `V19` has dimension 5 (five pairwise inequivalent B4 irreps: 3, 6', 6'', 2, 2); its conjugation orbit `{G dD G^{-1}}` has dimension 3, leaving a **7-dimensional noncanonical contact gap**. Scalar-sector mean F3 constrains none of these 10 parameters (K kills F0 and cross F0↔V19 by exact B4 character vanishing). | `PROVED` (exact finite representation computation + standard SO(4) decomposition) |
| **Exact channel/subtraction constants** | Raw pairing `sigma(w,d,kappa)=max(7-w, 7-d+kappa)`, critical log at `d=w+kappa`; after subtracting `d<=m`, `max sigma=max(7-w,6-m+kappa)`, so `sigma<2` iff `w>=6` and `m>4+kappa`. At `kappa=0`: unique minimal downward-closed subtraction `{0,4,5}` (or `{4,5}` if connectedness kills the constant channel); unremoved `d=0,4,5` give `sigma=7,3,2`; `w=7` parity buys only the critical `d=6` logarithm; log trichotomy `P` (`d<w`), `P+1` (`d=w`), `0` (`d>w`). | `PROVED` algebra (exact Fraction checks) |
| **Weighted floor / density floor** | Atom-wise WPD classification `w<=C nu(A_j)`; maximal universal weight `w_*=nu(A_j)`, `C=1`; maximal tower weight `q_{j,N}=E[p_N|F_j]`; `p_j` is a strict supermartingale; `L^p` strict classification `C_p(w)^p=max_A w_A p_A^{1-p}` (no `p>1` shortcut: floor must decay as `p_min^{p-1}`; only `p=1` avoids the floor and loses pointwise control); best coarse-history weight `w_H^*=min_{A⊂Z}nu(A)`, strictly below literal `varpi(g_k)` with exponent `c_eff>=7A_0/4`, hence `kappa=0` (sub-polynomial cutoff loss). | `PROVED` finite/abstract; actual Wilson floor `OPEN`; `varpi` obstruction `PROVED-CONDITIONAL` on Smith's displayed large-field bound |
| **Ward/F3 → scalar E1 → reconstruction** | `F3` follows from Smith `thm:ward` using `(I2)` only (no `E`); scalar `E1` on `D0`, tests `S_{n,neq}`, uses `E` for `F4` + `(AN)` in annulus and `(I2)` for F3; scalar Wightman reconstruction (Thm 11.5) assumes `hyp:terminal` (rate `m>0`) and `F3`/`I2`, with `E0',E2,E3` proved in Smith, not extra open inputs. Nonscalar/frame E1 additionally assumes `(SD)` two-frame, Ward on one-frame+scalar lists, and `(AN)`. | `PROVED-CONDITIONAL` (open leaves `E`, `I2` chain); actual Wilson `OPEN` |
| **External literature** | No external artifact discharges Smith `(I1)`, `(H-I1-ext)`, `(H-OPE-ext)`, `(I2)`, `E`, `F3`, scalar E1, frame E1, or mass gap. Credits below. | `QUOTE`/`CLAIMED` only |

**Bottom line.** C19's algebraic and finite-abstract core is closed and now includes an exact contact-space obstruction for the frame-sector Ward gate: scalar-sector F3 leaves a 7-dimensional noncanonical contact space wholly unconstrained, so frame covariance cannot be inferred from `B4`-equivariance plus scalar F3 alone. The actual Wilson analytic bottlenecks remain exactly `(H-I1-ext)` (pointwise history-weighted `(I1)` / density-operator floor) and `(H-OPE-ext)` (extended `R_nu`-frame OPE with exact coincident subtraction of all `d_C<=5` channels), plus `E` for the scalar reconstruction.

---

## 1. New exact theorem: B4 contact space on the curvature frame

### 1.1 Certified representation facts (384 signed permutation matrices)

Let `B4` be the 384 signed coordinate permutations, `B4+` the 192 orientation-preserving ones. On `F=Sym^2(Lambda^2 R^4)` (dimension 21) with `F0=span{s,omega}` (dim 2), `A=iota(Sym^2_0 R^4)` (dim 9), `W=F0^perp∩A^perp` (dim 10), `V19=A⊕W` (dim 19), exact integer character averaging gives:

- `dim F=21`, `F0=1⊕1`, `A=3⊕6'`, `W=2⊕6''⊕2`; character norms `<F,F>=7`, `<F0,F0>=2`, `<A,A>=2`, `<W,W>=3`; `<A,W>=0`.
- `Hom_{B4}(Lambda^2,F)=0`, `Hom_{B4}(R^4,F)=0`, `Hom_{B4}(R^4,Lambda^2)=0`, `Hom_{B4}(Sym^2 R^4,F)=3`, `Hom_{B4}(A,W)=0`.
- `End_{B4}(A)=2`, `End_{B4}(W)=3`, `End_{B4}(V19)=5` (five pairwise inequivalent irreducibles).
- Fixed vectors: `dim F^{B4+}=2`, `F0^{B4+}=F0`, `V19^{B4+}=0`; `D(-1)=I_21`; for the 3-cycle `c`, `Tr_F D(c)=0`, `Tr_A D(c)=0`, `Tr_{V19} D(c)=-2`; `s` invariant and `omega` is the sign character `det` (`B4` character).
- These independently verify Smith's `s07:lem:hom` and `s08:frame-facts(a)-(d)`.

### 1.2 Theorem (contact-space dimension and canonical gap)

Let `K: so(4)=Lambda^2 R^4 → End(V19)` be `B4`-equivariant. Then:

1. The space `C := Hom_{B4}(Lambda^2, End(V19))` has dimension 10, with exact block decomposition
   `C = Hom_{B4}(Lambda^2,End A) ⊕ Hom_{B4}(Lambda^2,End W) ⊕ Hom_{B4}(Lambda^2,Hom(A,W)) ⊕ Hom_{B4}(Lambda^2,Hom(W,A))`,
   of dimensions `3 ⊕ 5 ⊕ 1 ⊕ 1`. (Every `B4`-equivariant `K:Lambda^2→End F` automatically annihilates `F0`, preserves `V19`, and has zero cross `F0`-`V19` blocks because the corresponding character Hom spaces vanish; `Hom_{B4}(Lambda^2,End F)=10`.)
2. The canonical derivative contact `dD(X)` (derivation of `Sym^2(Lambda^2)` induced by `ad_X` on `Lambda^2`) kills `F0`, preserves `A` and `W`, has zero cross `A`-`W` blocks, and is `B4`-equivariant (verified on generators for all six basis `J_ab`).
3. Let `G` range over the commutant `End_{B4}(V19)` (block scalars on the five irreducibles; dimension 5). The conjugacy orbit `{G dD(X) G^{-1}: X∈so(4)}` has dimension 3: `dD` acts nontrivially between `3` and `6'` in `A` (one ratio) and among the three `B4` irreducibles of `W` (two ratios). Equivalently, the kernel of `Z↦[Z,dD(·)]` on the `B4`-commutant is the `SO(4)`-commutant: scalars on `A` and scalars on `W` (dimension 2), using `V19|_{SO(4)}=(1,1)⊕[(2,0)⊕(0,2)]`.
4. Consequently the space of `B4`-equivariant contacts not reachable by a `B4`-commuting frame normalization has dimension `10-3=7`: `2` in `End(A)` (3-dim block vs 1-dim orbit), `3` in `End(W)` (5-dim block vs 2-dim orbit), and the two cross-block parameters `A→W` and `W→A`.
5. Scalar-sector mean F3 constrains none of these 10 parameters: on scalar fields `K=0` and `K` kills `F0`; nothing in the scalar-sector Ward identity sees `K|_{V19}`. Thus `K` being `B4`-equivariant plus scalar F3 does **not** force `K` to lie in the 3-dimensional conjugacy family; frame covariance requires 7 independent additional conditions (or the normalized-frame alternative `N≠0` with `N∈{0,W}` from Smith Thm 8.55/Thm 9.21(iii)).

**Proof/verification.** Character inner products are exact integer averages over all 384 elements (checks.py). The identify `A=iota(Sym^2_0 R^4)` uses oriented wedges; W is the rational orthogonal complement. `dD` preserves F0/A/W and is B4-equivariant; equivariance was verified for all six `J_ab` under generating signed permutations. Block dimensions follow from `End(A)=2, End(W)=3, Hom(A,W)=0, Hom(W,A)=0` and exact Hom multiplicities. ∎

**Remark (relation to Smith's Proposition 8.42 `s07:prop:block`).** Smith's printed four-parameter formula on `A=Sym^2_0` (`p,q,r,lambda`) accounts for exactly the `3+1` A-side parameters (`End(A)` and `A→W`). The `W`-side `5+1=6` parameters (End W and W→A) are not displayed there; together they give `4+6=10`. The canonical `dD` has `lambda=0` and preserves `W`.

**Red-team scope.** This theorem is about the representation structure of Smith's curvature frame dictionary, not an actual-Wilson statement. It does not prove that the actual Wilson contact `K` is noncanonical; it proves that scalar-sector F3 + B4-equivariance cannot decide the question and isolates the exact 7 conditions that frame covariance/Ward would require. It is compatible with Smith's conditional theorem: when the one-frame Ward identity and `(AN)` hold, equation `(s08:eq-twisted)` kills the 7-dimensional ambiguity by a separate dynamical input, not by symmetry alone.

---

## 2. State map for C19 (verified frontier)

| Topic | Strongest verified content | Label |
|---|---|---|
| Weighted `(I1')_varpi` admissibility | `C_WPD(w)=max_A max_{omega∈A} w(omega)/nu(A)`; admissible iff `w<=C nu(A_j)`; unique maximal atomic `w_*=nu(A_j)`, `C=1`; coarse-history `C=max_Z w_Z/min_{A⊂Z}nu(A)`; no positive coarse/history or uniform/power floor from averaged UVL+tower; non-atomic positive weight fails. | `PROVED` finite/abstract; actual Wilson `(I1)` `OPEN` |
| Sequential/tower | `E[p_{j+1}|F_j]=p_j CP_{j,j+1}<=p_j` strict supermartingale when splitting; maximal tower-controlled martingale `q_{j,N}=E[p_N|F_j]=nu(A)CP_{j,N}<=p_j`, `C=1`; normalized likelihood `C>=1/kappa_j` (`2^j` on balanced binary). | `PROVED` finite tower |
| `L^p` no-shortcut | `C_p(w)^p=max_A w_A p_A^{1-p}`; floor `f<=C^p p_min^{p-1}`; for every finite `p>1` floor decays under refinement; `p=1` loses pointwise control. | `PROVED` abstract |
| Literal `varpi` obstruction | `w_H^*=min_{A⊂Z}nu(A)<=nu(Z)<=C exp[-(7/4)A_0 t^{p0}]`; `c_eff>=7A_0/4`; literal `prod varpi(g_k)` cannot be a lower density floor; loss is `kappa=0` (`a^{-o(1)}`). | `PROVED-CONDITIONAL` on Smith `sec06` bounds |
| Channel power | `Raw=a^{w-7}Σ_{j=0}^{N-1}s_j^{d-w-kappa}`, `s_j=aL^j`, `a=L^{-N}`; exact closed forms; `sigma=max(7-w,7-d+kappa)`; critical log at `d=w+kappa`; log trichotomy `P/P+1/0`. | `PROVED` algebra (2,270 exact checks) |
| Minimal subtraction | Downward-closed `{d<=m}` gives worst `max(7-w,6-m+kappa)`; `sigma<2` iff `w>=6, m>4+kappa`. `kappa=0` unique minimal `{d<=5}={0,4,5}` (142 dims) or connected `{4,5}`; `d_C=4,5` load-bearing; parity `w=7` removes only critical `d_C=6` log; `d_C=6` even `Lambda^2 R^4` is not parity-excluded (`dim Lambda^2=6`, `chi(-I)=+6`); `B4` Homs: `V4` dim21, `V5` dim120, `DF` dim84, `(V5)^{B4}=0`, `Hom(R4,V5)=Hom(R4,DF)=3`. | `PROVED` algebra/rep; actual subtraction `OPEN` |
| Weight-loss / window | Correct floor `w_min>=c s_j^{+kappa}` -> `sigma=1+kappa`; survives iff `kappa<1`; `(IB_eta)` per-step window `(0,1-kappa]` if log power `P<=K`, `(0,1-kappa)` if `P>K`; `kappa=1` critical, `kappa>1` fails; exponential-in-cutoff floor fails; log loss harmless. | `PROVED` algebra / `PROVED-CONDITIONAL` on floor |
| `(H-I1-ext)` | Smith `(I1)` for extended dictionary incl. `W_7=a^{-7}R_nu`, renormalized representative, lower-mixing partners, frame fields; dictionary of `s06:thm:ope` does not contain `R_nu`. | `OPEN` |
| `(H-OPE-ext)` | Fixed finite dictionary/truncation independent of `a,N,volume`; cell-smeared coefficient bounds `|C|<~s_j^{d-11}(log)^P`; exact identification/coincident subtraction of all `d_C<=5` channels with uniform control of subtraction/lower-mixing maps; connectedness removal of `d_C=0` or its subtraction; bounded post-subtraction pairing `C_pi a^{-sigma}(log)^Q`, `sigma<2`. | `OPEN` (four formal repairs from the prior campaign red-team) |
| Ward/F3 | `thm:ward` under hypotheses of `thm:local-fields(ii)` + `(I2)` gives `T=xA+y delta D+z delta S`, Ward identity on scalar-sector probes, contact `K` with Smith's block form; `F3` (`s08:F3`) needs `(I2)` only, no `E`. | `PROVED-CONDITIONAL` on `(I2)` |
| Scalar E1 → Wightman | `E+F3` + `(AN)` -> twisted identity -> canonical contact `K=0=dD` on scalar sector -> `SO(4)` covariance -> scalar E1 on `D0`, tests `S_{n,neq}` -> Wightman reconstruction Thm 11.5 on `H0` (no sharp-time fields / spatial-coincidence extension). `E0',E2,E3` proved in Smith unconditionally; open leaves are `E` and `I2` chain. | `PROVED-CONDITIONAL`; actual `OPEN` |
| Nonscalar/frame E1 | Needs extra `(SD)` two-frame lists, Ward identity `(W_{K,Q})` on one-frame+scalar lists, `(AN)` on those lists; new contact-space theorem shows 7-dimensional contact ambiguity invisible to scalar F3. | `OPEN` with extra hypotheses |

**Resolved errata carried:** `d_C=0` omitted in early tables (minimal formal set `{0,4,5}`); floor sign `s_j^{+kappa}` not `s_j^{-kappa}`; `Q` for `d>w` lies in `(0,1/(L^{d-w}-1)]`, not `[1,...]`; endpoint `eta=1-kappa` closed iff log power `P<=K`; `w>=8` at `d_C=6` still `sigma=1` (not `7-w`); `kappa=1` at `d=6` has no extra critical `N`-log; a prior report `sigma_eff=7+kappa-min(d_C,w)` should be `7-min(d_C-kappa,w)`; `D(-1)=I`, `Tr_{V19}D(c)=-2`; prior reports logs unresolved in their own slots (not clean-promoted).

---

## 3. Top three concrete attacks for C19

1. **Determine the actual `R_nu`-frame contact `K` and decide the `d_C=6` channel (moves `sigma=1` or the frame Ward gate).**
   - Use the exact decomposition `C_dim=10 = 3(A)+5(W)+1(A→W)+1(W→A)` and 3-dim conjugacy orbit. Compute the actual Smith index contact `K` from `(FT2)`/lattice Ward words `W_{rho nu}Phi` (Smith `s07:prop:index`, `s07:prop:block`) projected onto `V19`; test the 7 linear conditions that put `K` in the canonical conjugacy family. If any condition fails, then the frame Ward identity with Smith's `K` cannot hold (or `N≠0`), giving an exact algebraic obstruction to nonscalar E1 from the scalar F3 hypothesis. If all hold, frame covariance still requires `(SD)` two-frame and `(AN)`.
   - In parallel, decide whether a nonzero dimension-6 channel occurs in the actual `R_nu×frame` OPE; `Lambda^2R^4` is even under `-I` and not parity-excluded, while `V5^{B4}=0` and `Hom(R4,V5)=Hom(R4,DF)=3` force the degree-5 order-zero coefficient into total derivatives. A nonzero `d_C=6` channel makes `sigma=1` sharp; vanishing or exact subtraction would drop `sigma` to `0` for `w>=7`.
2. **Produce or refute a density/operator-representative floor for `(I1')_varpi` with `kappa<1` (or log loss).**
   - Localize Smith `s06:rem:UVL` to a conditional lower-density estimate on the bad block-field receiving states: target `w(A)<=C nu(A)` with `w>=c s_j^kappa(log)^K`, `kappa<1`. Any proof must beat the atom-mass no-go (`w_* = nu(A)`) and cannot use averaged UVL+tower or any finite-`p>1` `L^p` relaxation (`f<=C^p p_min^{p-1}`), nor literal `varpi` (`c_eff>=7A_0/4`, `kappa=0`). Kill test: an explicit Wilson-admissible persistent spike defeating `kappa<1`, or a chart/ball lower-density lemma on bad histories driving `sigma=1+kappa<2` into Smith's `(IB_eta)`.
3. **Close the exact coincident-subtraction dictionary and scalar chain hypotheses.**
   - Specify fixed finite `D_ext`, fixed finite channel truncation `D`, cell-smeared coefficient bounds, uniform lower-mixing/subtraction control for dimension-7 `W_7` with dimension-4/5 partners, and connected `d_C=0` treatment. Then prove `sigma<2 -> (IB_eta)` for any `eta∈(0,1)` -> `(FT)` -> `thm:ward` -> F3 -> scalar E1 (with `E`) -> Thm 11.5. Do not promote external OPE/Ward/reconstruction (the external public package, Cohen, humanise free-field control, Alpoge-Sussman) to Smith's dictionary; they are separate constructions.

---

## 4. External literature snapshot (verified credits; no new downloads made here)

- **Official status:** Clay Yang-Mills page "Unsolved"; KITP statements 3 (Nov 9, 2026) and 4 (Nov 25, 2026); no new statement.
- **the external public October package**, `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; 9,477 Lean files): Lean Wightman QFT from Wilson lattice for every simple compact `G`; explicitly no unique infinite-volume limit and no mass gap. Its OPE/Ward/reconstruction live in its own dictionary and do not discharge Smith's `(I1)`, `(H-OPE-ext)`, `(I2)`, `E`, or `F3`; the external public Nov 15 informal note covers three November constructions.
- **Alpoge-Sussman**, `ethanwsussman/Yang--Mills-LLM-experiment` (no licence file; cite only, do not copy): SU(2), subsequential, one observable, OS axioms; no mass gap.
- **Shoal** `shoal/yang-mills-mass-gap` issues #8 and #11 closed (isolated rerun / full build of 12,589 modules, standard axioms; no mass gap); verification protocol/statement fidelity only.
- **Adjacent lower-dimensional / strong-coupling:** Goldstein-Guevara `marikgoldstein/qed3-mass-gap` (Apache-2.0) + Hexagon `2611.00321v2`/`2611.00369v2` (CC-BY-4.0), 3D abelian Higgs/scalar QED3, not pure 4D YM; Francescato 3D SU(2) Wilson Hexagon `2612.00919v3`/`2612.03348v2` (CC-BY-4.0, unrefereed); Misumi `2612.00849`; Shen `2611.39042`; Piazza-Shen `2610.35286`; Nissim `2510.22788`; Grover `2611.07400`; rStation 20 AI preprints (unrefereed, cite only); arhancanli/yang-mills-mass-gap (no licence, cite only; "mass gap NOT proved"); da Silva Jr Zenodo `25508176` (MIT; seed `D_ret<=0.058` open); Yi Yu Zenodo `25530047` (no licence, cite only; SU(3) plaquette at beta=6 fixed spacing); Cohen "One phase or many?" (CC-BY-4.0; inside the external public package hierarchy, no gap); `hairer/humanise-yang-mills` (CC-BY-4.0; free-field control); `scottnarmstrong/yang-mills-informalization` (Apache-2.0); `bharathsrivats/fisher-lorentz-formalization` (Apache-2.0); `ColinBundschu/mass-gap` (Apache-2.0). None supplies a 4D weak-coupling `(I1)/(I2)` input or gap theorem.
- **Smith source locators audited (sections 5, 6, 7, 8, 10):** labels `thm:short-distance`, `s06:thm:ope`, `s06:rem:UVL`, `s07:lem:parity-ward`, `s07:lem:flux-sub`, `s07:rem:IB`, `s07:thm:ward`, `s07:prop:index`, `s07:prop:block`, `s08:def-ward`, `s08:annulus`, `s08:F3`, `s08:frame-facts`, `s08:rigidity`, `s08:frame-cov`, `thm:euclidean`, `s10:os-axioms`, `s10:reconstruction-thm`.

---

## 5. Reproducibility and files

- Companion pure-stdlib Python 3 verifier (in the working slot, deterministic; reads Smith TeX locators read-only, writes only its own `tables/`): all asserted checks pass; includes 384-element B4 character/contact computation, 2,270 exact Fraction channel/subtraction checks, `dD` equivariance on generators, and source label checks.
- `tables/b4_contact_audit.json`: exact dimensions, character norms, contact block dimensions, commutant/orbit/gap dimensions.
- `tables/channel_audit.csv`: `sigma(w,d,kappa)` table.
- **Public candidate prepared for the release pipeline** (`--wave the current campaign --slot this report --theme principal`, destination `research/W38_C19_SCOUT_CONTACT_WARD.md`); public review/commit is owned by the integrator.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
