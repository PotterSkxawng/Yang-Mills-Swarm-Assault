# Weighted (I1)/I2 chain: exact weight-6 B4 multiplicity correction and exact coincident subtraction of d_C <= 5

## Integrator card

- **Exact claims / labels.**
  1. `PROVED` (exact finite representation theory and exact arithmetic): the ambient weight-6 multiplicity `1373` is **not** the multiplicity in the actual gauge-invariant local-polynomial dictionary `V_6`. Exchange symmetry of the two weight-3 letters and the Bianchi quotient give a B4-equivariant surjection `V6bos -> V_6` (`dim V6bos = 590`) and the exact character identity `Hom_{B4}(R4 x R4 x V4, V6bos) = 1048`. Hence `1373` is an overcount by exactly `325` (due to `Sym^2 DF` multiplicity `380` versus unsymmetrized `DF x DF` multiplicity `705`).
  2. `PROVED` (explicit witness): `Hom_{B4}(R4 x R4 x V4, V_6)` is **nonzero**, `1 <= dim Hom_{B4}(R4 x R4 x V4, V_6) <= 1048`. The nonzero lower bound is the explicit degree-6 local polynomial `partial_1^2 <F_{01},F_{01}>`, which evaluates to `2` on the connection `A_0 = (x_1^2/2) e_3`, `A_i=0`, and is the image of a B4-equivariant derivative map `Sym^2 R4 (x) V4 -> V_6`. The exact value inside `[1,1048]` remains `OPEN`.
  3. `PROVED` (finite representation theory): order-zero selection `Hom_{B4}(R4 x V4, V_6)=0` remains valid (it already vanishes on the ambient `780`-dimensional overcount and therefore on every quotient), while `Hom_{B4}(R4 x V4,V_5)=53`.
  4. `PROVED` (exact algebra/kinematic): exact coincident subtraction of `d_C <= 5` means subtracting the full low channel space of dimension `142 = 1+21+120` (`141` under connectedness killing `d_C=0`); the unique inclusion-minimal correct subtraction set is `{0,4,5}` (or `{4,5}` connected). The degree-5 dictionary is `V_5` (`dim 120`), with total-derivative subspace `DF` (`dim 84`) and genuine quotient `Q = V_5/DF` (`dim 36`); `Hom_{B4}(Sym^2 R4 (x) R4, Q)=4` at Taylor order 2, so exact subtraction must include the `Q`-sector and cannot be reduced to total derivatives. After full `{0,4,5}` removal the worst remaining channel is `d_C=6` with `sigma=1` (exact raw `a^{-1} L(1-a)/(L-1) <= 2a^{-1}`); the `d_C=7` channel is critical `~ N = log(1/a)/log L`; all `d_C>=8` sum geometrically; the weight-floor tolerance is exactly `kappa < 1`. The original open Wilson hypotheses `(H-I1-ext)`, repaired `(H-OPE-ext)`, `(I2)`, `E` remain `OPEN`.
- **Scope:** finite `B_4` representation theory, exact local-polynomial character algebra, and exact kinematic channel algebra. No actual 4D SU(2) Wilson density floor, OPE remainder, `(I2)`, `E`, Ward/F3, Wightman reconstruction or mass gap is proved or refuted here.
- **Constants:** `dim V6old=780`, `dim V6bos=590`; `Hom(R4 x R4 x V4,V6old)=1373`, `Hom(R4 x R4 x V4,V6bos)=1048`; correction `705-380=325`; higher-order table old `(0,1373,0,6841,0,19142,0)` versus bosonic quotient bound `(0,1048,0,5202,0,14534,0)` for `m=0..6`; `Hom(R4 x V4,V5)=53`; `dim Q=36`; `Hom(Sym^2 R4 x R4,Q)=4`; low space `142/141`; `d_C=6` raw `a^{-1}L(1-a)/(L-1)`; `sigma=1`; `kappa<1`.
- **Files:** `REPORT.md`, `checks.py`, `checks.log` (pure Python 3 stdlib; **66 PASS / 0 FAIL**).
- **One-line public summary:** The weight-6 B4 multiplicity 1373 is an ambient overcount; the actual dictionary multiplicity lies in [1,1048] (exact bosonic/Bianchi quotient value 1048), and exact d_C<=5 subtraction requires the full 142-dimensional space including the 36-dimensional non-total-derivative quotient.
- **Opening exploited -> result -> ledger change:** exploited the ambient weight-6 B4 table `Hom(Sym^1 R4 x R4 x V4,V6big)=1373` and the degree-5 `V5/DF` quotient theorem; result: exact erratum `1373 -> <=1048` with nonvanishing lower bound, and a complete exact-subtraction statement including the `Q`-sector; the weight-6 selection/subtraction ledger item moves from an ambient-only value to a corrected two-sided multiplicity bound plus exact subtraction theorem; the channel-margin constants are updated (`1373 -> <=1048`, while `sigma=1` and `kappa<1` remain unchanged).

---

## 1. Setup and exact character algebra

Let `B_4` be the 384-element group of signed `4 x 4` permutation matrices acting on `R4`, with `L2 = Lambda^2 R4` (`dim 6`), `V4 = Sym^2(L2)` (`dim 21`), and `W = R4 (x) L2` (`dim 24`). Let `B = Lambda^3 R4 subset W` be the Bianchi submodule (`dim 4`), and `DF = W/B` (`dim 20`). Then:

- `V_5 = L2 (x) DF` (`dim 120`);
- `V_6` (actual dictionary, i.e. functions on connections with all antisymmetry, Bianchi, Ricci and commutation identities already taken into account) is a quotient of
  `V6bos = Lambda^3(L2) (+) [L2 (x) Sym^2(R4) (x) L2] (+) Sym^2(DF)`,
  of dimension `20 + 6*10*6 + 20*21/2 = 20 + 360 + 210 = 590`.

Every weight-6 gauge-invariant local polynomial is in the image of `V6bos`: a single weight-6 letter has vanishing invariant linear form; three weight-2 curvature letters contract through the unique alternating cubic invariant `Lambda^3(L2)`; a weight-2 and a weight-4 letter give `<F, D_(rho D_sigma) F>` in `L2 (x) Sym^2(R4) (x) L2` because the antisymmetric second covariant derivative is `[D_rho,D_sigma]F = [F_{rho sigma},F]`, already in `Lambda^3(L2)`; two weight-3 letters `D F` are identical bosonic factors and span `Sym^2(DF)`.

For any `B4`-module `M`, `chi_M(g)=tr_M(g)` and `dim Hom_{B4}(M,N) = (1/384) sum_{g in B4} chi_M(g) chi_N(g)`. The characters used (all evaluated exactly in `checks.py` from `p_k(g)=tr(g^k)`) are:
`chi_{L2}=(p_1^2-p_2)/2`, `chi_{V4}=(chi_{L2}^2+chi_{L2}(g^2))/2`, `chi_{DF}=p_1 chi_{L2}-chi_{Lambda^3 R4}`, `chi_{Sym^2 DF}=(chi_{DF}^2+chi_{DF}(g^2))/2`, `chi_{C3}=chi_{Lambda^3(L2)}`, `chi_{T2}=chi_{L2} chi_{Sym^2 R4} chi_{L2}`, `chi_{W}=p_1 chi_{L2}`, `chi_{Sym^2 W}=(chi_W^2+chi_W(g^2))/2`, `chi_{V5}=chi_{L2} chi_{DF}`, and `chi_Q=chi_{V5}-p_1 chi_{V4}`.

## 2. Theorem 1 (weight-6 ambient overcount and exact quotient bound)

**Theorem.** Let `S_m = Sym^m(R4) (x) R4 (x) V4`. Then:

1. `dim Hom_{B4}(S_1, V6old) = 1373` for the unsymmetrized ambient space `V6old = Lambda^3(L2) (+) T2 (+) (DF (x) DF)` (`dim 780`), but
   `dim Hom_{B4}(S_1, V6bos) = 1048` for the bosonic-Bianchi quotient `V6bos = Lambda^3(L2) (+) T2 (+) Sym^2(DF)` (`dim 590`).
2. Consequently `dim Hom_{B4}(S_1, V_6) <= 1048`; the number `1373` is not the actual dictionary multiplicity and exceeds the correct ambient bound by `325`.
3. For `m=0,...,6`, the old ambient row is `(0,1373,0,6841,0,19142,0)` and the bosonic quotient bound is `(0,1048,0,5202,0,14534,0)`.
4. `Hom_{B4}(R4 (x) V4,V_6)=0` and `Hom_{B4}(R4 (x) V4,V5)=53`; `Hom_{B4}(Sym^m R4 (x) R4,V4)=(0,3,0,12,0,31,0)`, `Hom_{B4}(Sym^m R4 (x) R4,V5)=(3,0,26,0,89,0,212)`, and `Hom_{B4}(Sym^m R4 (x) R4,Q)=(0,0,4,0,18,0,48)` for `m=0..6` (`dim Q=36`).

**Proof.** For `m=1` the character sum splits by sectors: `Hom(S_1,Lambda^3(L2))=36`, `Hom(S_1,T2)=632`, `Hom(S_1,Sym^2 DF)=380`, while the unsymmetrized `Hom(S_1,DF (x) DF)=705`. Thus `36+632+380=1048` and `36+632+705=1373`, with difference `705-380=325` exactly equal to the exchange-symmetry correction. Since `V6bos` surjects onto `V_6` and `B_4` is finite (semisimple), `Hom(S_1,-)` is right-exact and `Hom(S_1,V_6)` is a quotient of `Hom(S_1,V6bos)`, giving the upper bound `1048`. The order-zero vanishing follows because `S_0 = R4 (x) V4` has zero Hom into `V6old`, hence into every quotient. All inner products are exact integers verified against the full 384-element group. `q.e.d.`

**Erratum to the inherited constant.** Statements that use `1373` as the multiplicity of the actual dictionary first-order `d_C=6` channel must replace it by the two-sided bound `1 <= m_1 <= 1048` (or by `<=1048` for the upper-bound-only arguments). In particular the ambient value `1373` is not a lower bound for the actual dictionary.

## 3. Theorem 2 (nonvanishing of the first-order channel in the actual dictionary)

**Theorem.** `dim Hom_{B4}(S_1,V_6) >= 1`.

**Proof (explicit witness).** Let `A_0(x) = (x_1^2/2) e_3`, `A_i=0` for `i=1,2,3`, a smooth su(2) connection on `R4` (commuting color direction `e_3`, `|e_3|=1`). Then `F_{01}(x) = partial_0 A_1 - partial_1 A_0 + A_0 x A_1 = -x_1 e_3`, and all other `F_{mu nu}=0`. The weight-4 frame element `P=<F_{01},F_{01}>` evaluates to `x_1^2`. Its second total derivative `partial_1^2 P` is the weight-6 local polynomial `2` in `V_6`; it is the image of the `B_4`-equivariant map
`Sym^2 R4 (x) V4 -> V_6`, `(e_alpha e_beta (x) P) |-> partial_alpha partial_beta P`
(for `alpha=beta=1`, `P=F_{01}^2`), and is nonzero at the origin, hence nonzero in the actual dictionary `V_6` (not in the kernel of evaluation on connections). Therefore `Hom_{B4}(S_1,V_6)` contains a nonzero element. `q.e.d.`

**Consequence.** The first-order weight-6 `d_C=6` channel is still allowed by `B_4` in the actual dictionary (not merely in an ambient overcount); hence the post-`d_C<=5`-subtraction worst exponent remains `sigma=1` and the weight-loss threshold remains `kappa<1`. The earlier refutation of the `sigma=0, kappa<2` upgrade for the full Ward source stands.

## 4. Theorem 3 (exact coincident subtraction of `d_C <= 5`)

**Theorem (exact kinematic/algebraic statement).**
1. The low-grade gauge-invariant dictionary has dimensions `V_0=R` (`1`), `V_1=V_2=V_3=0`, `V_4` (`21`), `V_5` (`120`); allowed physical channel dimensions are `{0,4,5,6,7,...}`.
2. "Exact coincident subtraction of `d_C <= 5`" is subtraction of the full `142`-dimensional low space `{0} U {4} U {5}` (`141` if connectedness kills `d_C=0`). Among downward-closed subsets of allowed dimensions, the unique inclusion-minimal subset with post-subtraction `sigma_worst<2` at `(w,kappa,theta)=(7,0,0)` is `{0,4,5}` (connected: `{4,5}`).
3. The degree-5 subtraction cannot be reduced to total derivatives: `V_5` (`dim 120`) contains the total-derivative subspace `DF` (`dim 84`, isomorphic to `R4 (x) V4`) with quotient `Q=V_5/DF` (`dim 36`). At Taylor order `m=2`, `Hom_{B4}(Sym^2 R4 (x) R4,Q)` has dimension `4` and is parity-allowed, while `Hom(Sym^2 R4 (x) R4,V4)=0`; an unsubtracted `Q`-channel leaves `d_C=5` and gives `sigma=max(0,2+kappa)>=2` (no `sigma<2` margin) at `w=7`.
4. If all `{0,4,5}` channels (including the `Q`-sector) are subtracted exactly, the worst remaining channel is `d_C=6` (`m=0,w=7` and `m=1,w=6` raw factors equal `a^{-1} L(1-a)/(L-1) <= 2a^{-1}`, hence `sigma=1`); the `d_C=7` channel is critical with raw factor `N=log(1/a)/log L`; `d_C>=8` sums are geometric bounded by `1/(L-1)`. The `(IB_eta)` window is `eta in (0,1)` (endpoint `eta=1` iff net log power `Q_log<=0`), and a weight floor `w_j >= c s_j^kappa` survives iff `kappa<1`.
5. If an unremoved `d_C<=5` channel is left with a cap-1 weight (`0<=w_j<=1`), its loss factor `e_j=1/w_j>=1` makes the weighted sum `>=1` while the required `a^{p-2+delta}` target tends to zero for every `p=7-d>=2`, `delta>0`; hence exact subtraction is unavoidable and no cap-1 profile rescues it.

**Label.** The finite algebraic statements 1-4 are `PROVED` (exact character/rational arithmetic in `checks.py`); the cap-1 impossibility is `PROVED` as an abstract profile lemma; the implication to the Ward/F3/reconstruction chain is `PROVED-CONDITIONAL` on the named open Wilson inputs `(H-I1-ext)`, repaired `(H-OPE-ext)` (including the `Q`-sector subtraction), `(I2)`, `E`. Actual 4D SU(2) Wilson hypotheses remain `OPEN`.

## 5. Obstruction and open leaf

The exact multiplicity in the actual dictionary `V_6` is not determined here; only `1 <= m_1 <= 1048` is proved. The obstruction to computing it is the weight-6 relation module `K_6 = ker(V6bos -> V_6)` (all differentiated Bianchi/Ricci/commutation identities among the 590 generators; `V6bos` is only a quotient bound). Resolving `K_6` as a `B_4`-module and computing `Hom_{B4}(S_1,V6bos/K_6)` exactly is the remaining finite computation; it cannot increase the multiplicity above `1048`, and Theorem 2 shows it cannot drop to zero. Thus the channel-survival conclusion `sigma=1`, `kappa<1` is robust, while the numerical constant `1373` is not.

## 6. Reproducibility

Run `python3 checks.py` in this directory. `checks.py` is pure Python 3 standard library, deterministic, reads no files, and logs **66 PASS / 0 FAIL** (`checks.log`), certifying: all 384 signed permutation matrices and character definitions; dimensions `V4=21`, `V5=120`, `V6old=780`, `V6bos=590`, `Q=36`; the old ambient Hom row `(0,1373,0,6841,0,19142,0)`; the bosonic quotient bound `(0,1048,0,5202,0,14534,0)` and sector split `(36,632,380,705)`; `Hom(R4 x V4,V6)=0`, `Hom(R4 x V4,V5)=53`; the `V4,V5,Q` Smith-family rows including the `m=2` `Q`-value `4`; the subtraction lattice `{0,4,5}` (dim `142/141`); and all exact channel/raw-factor, `kappa<1` and cap-1 checks. Exploratory scripts `chars.py` and `explore.py` are retained in the same directory for audit; they are not required for the certified checks.

**Final labels.** `PROVED`: Theorems 1-2 (exact finite representation theory and explicit nonzero witness), Theorem 3(1-4) finite algebra, cap-1 profile impossibility. `COUNTEREXAMPLE/ERRATUM` (not actual Wilson): `1373` as the actual weight-6 dictionary multiplicity (ambient overcount; corrected to `<=1048`). `PROVED-CONDITIONAL`: the Ward/F3/reconstruction chain from named open Wilson inputs with `{0,4,5}` subtraction. `OPEN`: exact actual multiplicity in `[1,1048]`; actual 4D SU(2) Wilson `(I1)`, rebuilt `(H-OPE-ext)`, `(I2)`, `E`, mass gap, Clay problem.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
