# R11 Bessel recurrence and intermediate-law invariants: rigidity, counterexamples, finite truncations, and blocking

**Role:** independent referee / replication report
**Scope:** single-plaquette SU(2) class laws, Wilson character-ratio curve `W_n=0`, finite-truncation non-Wilson solutions, and the action of blocking on `W_n`.
**Status of target:** Wilson-curve rigidity is **PROVED** in the absolutely continuous (single-plaquette density) setting with nonvanishing positive character ratios; it is **FALSE** for arbitrary positive central measures (explicit two-atom **COUNTEREXAMPLE**); finite truncations admit explicit **PROVED** positive non-Wilson solutions. All statements below are single-plaquette algebraic/measure statements, not 4D continuum or mass-gap claims.

---

## 0. Verdict card

| # | Claim | Label | Evidence |
|---:|---|---|---|
| 1 | SU(2) Wilson single-plaquette ratios `r_n=I_{n+1}(β)/I_1(β)` satisfy `W_n(r)=0` for all `n>=1`, where `W_n=(n+1)r_n(r_n-r_{n+2})-(n+2)r_{n+1}(r_{n-1}-r_{n+1})` | `PROVED` | Bessel recurrence; exact rational series through `β^24` for `n=1..7` (`checks.py` §1: 14 PASS) |
| 2 | **Rigidity theorem:** if `W_n(r)=0` for all `n>=1`, `r_0=1`, `r_n>0` for all `n`, and `r_n -> 0` (in particular any positive single-plaquette `L^1` density with all ratios nonzero and positive), then `r_n=I_{n+1}(β)/I_1(β)` for a unique `β>0` | `PROVED` | §1; Bessel recurrence + unique decaying solution of the second-order recurrence (`K` solution excluded by decay) |
| 3 | Unrestricted rigidity `W_n=0` for all `n` implies Wilson is false for arbitrary positive central probability measures | `COUNTEREXAMPLE` | Explicit `mu_s=((1+s)/2)delta_I+((1-s)/2)delta_{-I}`, `s in [-1,1]`: `r_n=1` (even), `s` (odd), `W_n=0` for all `n`, not Wilson for `s<1` (`checks.py` §2) |
| 4 | Classification of central probability measures with `r_n != 0` for all `n>=1`: either Wilson at some `β != 0` (positive density; `β>0` if `r_n>0`) or one of the singular two-atom measures `mu_s` (`s != 0`) | `PROVED` | §1.2; uses `|r_n|<=1` for probability measures, factorial growth of the `K_{n+1}` solution, and the explicit `c=0` family |
| 5 | For every finite truncation there are non-Wilson positive solutions: exact rational `r` with `r_0=1`, `r_n>0` for `n<=7`, and `W_n=0` exactly for all `n>=1` (first negative ratio at `n=8`); positive polynomials `q_4,q_5,q_6` of degree `4,5,6` satisfy `W_1,...,W_{M-2}=0` exactly and are non-Wilson | `PROVED` | §2; exact `Fraction` recurrence and exact Bernstein positivity (`checks.py` §3) |
| 6 | Blocking does **not** preserve the Wilson locus: for the exact 2D character-RG first rung `r^{(1)}_n=r_n^4`, `W_n(r^{(1)})` has leading term `c_n^8 (n+1)(3n^2+9n+7)/(n+2)^3 * β^{8n} > 0` for every `n>=1` (`c_n=1/(2^n(n+1)!)`) | `PROVED` | §3.1; exact for `n=1,2,3` through `β^{24}` and general leading-order algebra |
| 7 | For the exact 4D one-step blocked SU(2) law, `W_1^{gen} = (2)r_1^c(r_1^c-r_3^c)-3r_2^c(1-r_2^c)` starts `19/884736 β^8 - 7/884736 β^10 + 1183/212336640 β^12 + O(β^14)`; leading `β^8` coefficient agrees with 2D rung-1 | `PROVED` formal series (given prior landing-RG coarse marginal series); `β^14` convention-dependent | §3.2; original and corrected `E[χ_1]` series agree through `β^12`, differ at `β^14` |
| 8 | Along the 2D character-RG tower `r_n^{(j)}=r_n(β_0)^{4^j}`, `W_1,W_2,W_3 > 0` at every tested finite rung (`β_0 in {0.5,1,2,5}`, `j=1..4`) and decay to 0 as the law approaches Haar | `NUMERICAL` finite grid; `PROVED` positivity at leading germ and decay since `r_n^{(j)} -> 0` | §3.3 |
| 9 | Exact 4D multi-step blocked tower action on `W_n`, and a general all-`f` intermediate-law `(H2)` conclusion | `OPEN` | no exact multi-rung 4D coarse law available; no mass-gap input claimed |

**Bottom line:** `W_n=0` for all `n` is a sharp Wilson characteristic inside positive single-plaquette `L^1` densities with nonvanishing character coefficients, but it is not a rigidity theorem for arbitrary positive measures or for finite truncations; blocking maps Wilson laws immediately into the open chamber `W_n>0` near `β=0` with a universal positive leading coefficient. No 4D SU(2) Yang-Mills mass-gap, `(H1)`, `(H2)`, or continuum statement is proved here.

---

## 1. Definitions, rigidity theorem, and unrestricted counterexample

### 1.1 Character conventions

Use normalized SU(2) characters `χ_n(cos θ)=sin((n+1)θ)/sin θ` (`χ_0=1`, `χ_n(I)=n+1`), orthogonal under Haar: `∫χ_mχ_n dU=δ_mn`. A central probability density has expansion
`q(U)=Σ_{n>=0} d_n r_n χ_n(U)`, `d_n=n+1`, `r_0=1`.
For a probability measure `μ`, the moments are `m_n=E_μ[χ_n]=∫χ_n dμ`; if `μ` has density `q` then `m_n=d_n r_n` and `r_n=m_n/(n+1)`. Always `|m_n|<=n+1`, hence `|r_n|<=1`. If `q in L^1(Haar)` then `m_n -> 0` (Riemann-Lebesgue), so `r_n -> 0`.

For SU(2) Wilson `w_β(U)=e^{β cos θ}=Σ d_n c_n χ_n`, `c_n=2I_{n+1}(β)/β`, normalized density `q_β=w_β/c_0` has
`r_n^W(β)=I_{n+1}(β)/I_1(β)`, `β>0`, `r_0=1`.
The Bessel recurrence `I_ν-1-I_ν+1=(2ν/β)I_ν` gives `r_{n-1}-r_{n+1}=(2(n+1)/β)r_n`. Eliminating `β` gives `W_n(r^W)=0` for all `n>=1`.

### 1.2 Rigidity proof (`PROVED`)

Let `r_0=1`, `r_n != 0` for all `n>=1`, and `W_n(r)=0` for every `n>=1`. Define `q_n=(r_{n-1}-r_{n+1})/r_n`. Then
`W_n = r_n r_{n+1}[(n+1)q_{n+1}-(n+2)q_n]`.
Thus `W_n=0` for all `n` is equivalent to `q_n/(n+1)=c` for one constant `c`:
`r_{n-1}-r_{n+1}=c(n+1)r_n` for all `n>=1`. (2.1)

- If `c=0`, then `r_{n+1}=r_{n-1}`, so `r_{2k}=r_0=1` for all `k`; this contradicts `r_n -> 0`. (For arbitrary probability measures this gives the `c=0` family below.)
- If `c != 0`, put `β=2/c in R\{0}`. The two independent solutions of (2.1) are `I_{n+1}(β)` and `(-1)^n K_{n+1}(|β|)` (the Bessel `K` solution grows like `n! (2/|β|)^n`). Every solution is `r_n=A I_{n+1}(β)+B(-1)^n K_{n+1}(|β|)`. `r_n -> 0` (or even `|r_n|<=1`) forces `B=0`. Then `r_0=1` gives `r_n=I_{n+1}(β)/I_1(β)` for a unique `β != 0`.
- If additionally `r_n>0` for all `n`, then `β>0` (for `β<0` the ratio alternates sign). This proves the rigidity theorem in §0 row 2. For `β<0`, `I_{n+1}(β)/I_1(β)` is the sign-alternating Wilson law with density proportional to `e^{-|β|cosθ}`; this is the decaying-density solution with `c<0` and is excluded only by the positivity convention `r_n>0`.

**Zero-ratio boundary cases.** If `r_1=0`, then `W_1=0` gives `r_2=0` or `r_2=1`; the latter forces `|m_2|=3` (support at `{±I}`) and is impossible for an `L^1` density, while `r_1=r_2=0` and `W_n=0` inductively force `r_n=0` for all `n>=1` (Haar, `β=0`). For a first zero at some `k>=2` with `r_n != 0` for `n<k`, the recurrence stops at the zero; whether a nonzero `L^1` density can satisfy all `W_n=0` with an isolated zero at `k>=2` is left **`OPEN`** (not needed for the physical Wilson/positive-coefficient case).

### 1.3 Counterexample to unrestricted rigidity (`COUNTEREXAMPLE`)

For `s in [-1,1]` let
`μ_s = ((1+s)/2) δ_I + ((1-s)/2) δ_{-I}`
on `SU(2)`. This is a positive probability measure (two central point masses; singular with respect to Haar). Since `χ_n(I)=n+1` and `χ_n(-I)=(-1)^n(n+1)`,
`m_n=(n+1)[1 (n even), s (n odd)]`, so `r_n=m_n/(n+1)=1` for even `n` and `r_n=s` for odd `n`. This is exactly the `c=0` recurrence `r_{n+1}=r_{n-1}`, hence `W_n(μ_s)=0` for all `n>=1` exactly (`checks.py` §2 verifies `n=1..10` for `s=1/2`). For every `s<1` it is not a Wilson law: every finite-`β` Wilson law has `r_2=I_3(β)/I_1(β)<1`, whereas `r_2=1`. (`s=1` is δ_I, the `β=+∞` formal limit of Wilson, not a finite-β Wilson law; `s=0` has `r_odd=0`, outside the nonzero classification.)

**Why decay matters:** μ_s has `|r_n|` bounded but not tending to 0, so it evades the `c=0` contradiction in §1.2. Boundedness alone, and positivity alone, do not give rigidity; absolute continuity (Riemann-Lebesgue decay of character coefficients) is the missing hypothesis.

### 1.4 Classification of positive solutions with no zero coefficients (`PROVED`)

Let `μ` be any central probability measure on SU(2) with `r_n != 0` for all `n>=1` and `W_n(r)=0` for all `n>=1`.
- If `c=0`: `r_even=1`, `r_odd=s`; `|r_n|<=1` gives `|s|<=1`, and the unique representing measure is `μ_s` above.
- If `c != 0`: the general solution is `A I_{n+1}(β)+B(-1)^n K_{n+1}(|β|)`. `|r_n|<=1<=n+1` kills the factorial-growth `K` term, so `B=0`, `r_0=1` gives Wilson ratios `I_{n+1}(β)/I_1(β)` with `β=2/c != 0` (positive density; `β>0` when `r_n>0`, `β<0` shifted density when signs alternate).
Thus among positive measures with no zero character ratios, `W_n=0` all `n` gives precisely the Wilson density family (one parameter `β != 0`) together with the singular one-parameter family `μ_s`.

---

## 2. Finite-truncation non-Wilson solutions (`PROVED`)

Fix `β=2` (so `c=1`) and choose the rational initial value `r_1=43312743/10^8` instead of the Wilson value `r_1^W(2)=I_3(2)/I_1(2)=0.433127426722...` (difference `3.28e-9`). Define the exact rational recurrence
`r_{n+1}=r_{n-1}-(n+1)r_n`, `n>=1`.
By construction `r_{n-1}-r_{n+1}=(n+1)r_n`, so `W_n(r)=0` **exactly** for every `n>=1` (`checks.py` §3 verifies `n=1..13` in `Fraction` arithmetic). Because `r_1 != r_1^W(2)`, this is the `B != 0` (K-component) solution, not Wilson; numerically its `K` term eventually dominates:
`r_0..r_7 = 1, 0.43312743, 0.13374514, 0.03189201, 0.00617710, 0.00100651, 0.00013804, 4.023e-5`,
and `r_8=-1.838e-4 < 0`. This illustrates both:
(a) a full non-Wilson sequence solving all `W_n=0` exactly, positive for `n<=7` but eventually losing positivity;
(b) for every finite `N` one can choose `r_1` closer to the Wilson value so positivity holds for the first `N` ratios (the K-component has a finite positivity window growing as `r_1 -> r_1^W`), so no finite set of `W_n` equations can characterize Wilson without a global positivity/decay condition.

**Positive finite-degree polynomials.** Let `q_M(θ)=Σ_{n=0}^M (n+1) r_n χ_n(cos θ)` with the rational `r` above. Its moments reproduce `r_0..r_M`. Exact Bernstein-basis certification on `[-1,1]` (`y=(cosθ+1)/2`) proves `q_M(θ)>0` on all of `[-1,1]` for `M=4,5,6` (minimum Bernstein coefficients `0.03464, 0.07912, 0.08588 > 0`). Hence each `q_M` is a strictly positive finite-degree single-plaquette class polynomial with exact rational coefficients, satisfies `W_1=...=W_{M-2}=0` exactly (`W_{M-1},W_M` are not imposed and fail at the truncation boundary), and is not Wilson (finite character degree; the infinite Wilson density has `r_n>0` for every `n`). This gives explicit finite-truncation non-Wilson solutions.

**K-component closed form.** For `β>0`, `r_n=[I_{n+1}(β)+λ(-1)^n K_{n+1}(β)]/[I_1(β)+λ K_1(β)]` solves `W_n=0` for all `n` for every `λ` (dividing the two basis solutions); `λ=0` is Wilson, `λ != 0` has a K-component and fails positivity for sufficiently large `n`. Numerical check at `β=1` gives residual `max|W_n|` from `1.2e-7` (`λ=10^-2`) down to `1e-16` (`λ=10^-6`), with first nonpositive ratio at index 3-5 (`checks.py` §3; Simpson-computed `K_0,K_1`). This is a numerical check of the exact algebraic identity, not a proof of a finite-`β` bound.

---

## 3. Blocking action on `W_n`

### 3.1 Exact 2D character-RG first rung (`PROVED` leading order; `PROVED` finite series)

For the positive 4-fold convolution law `r_n^{(1)}=r_n^4` (exact 2D planar SU(2) character RG), direct exact expansion gives, with `c_n=1/(2^n(n+1)!)` the leading coefficient of `r_n^W`,
`W_n(r^4) = c_n^8 (n+1)(3n^2+9n+7)/(n+2)^3 * β^{8n} + O(β^{8n+2})`, positive for every `n>=1`.
Independent exact checks (`checks.py` §1, §4; `Fraction`, through `β^24`):
- `n=1`: `W_1(r^4)=19/884736 β^8 - 7/884736 β^10 + 373/212336640 β^12 - 155/509607936 β^14 + ...` (general normalization);
  the shorthand `W_1^{sh}=r_1(r_1-r_3)-(3/2)r_2(1-r_2)=W_1/2` has exactly the coefficients `19/1769472, -7/1769472, 373/424673280, -155/1019215872, ...` reported previously.
- `n=2`: leading `37/2348273369088 β^16`; `n=3`: leading `61/57711166318706688000 β^24`; both match the formula exactly.
So one blocking step removes every Wilson identity `W_n=0` at once: `W_n` becomes strictly positive near `β=0` for all `n`, not negative and not zero. `W_1(r^4)>0` on the numerical grid `β in [0.05,20]` (`min=8.38e-16`, `max=6.18e-2`); only the germ and the finite grid are checked, not a proof for all real `β`.

### 3.2 Exact 4D one-step blocked SU(2) law (`PROVED` formal series)

Using the exact one-step 4D coarse marginals `E[χ_n]` (`r_n^c=E[χ_n]/(n+1)`) from the prior landing-RG computation, with exact `Fraction` series substitution:
- `E[χ_1]` original landing-RG series: `β^4/128 - β^6/768 + β^8/1536 + 11β^10/4423680 - 3277β^12/849346560 + O(β^14)`;
- `E[χ_1]` corrected area-10/12 variant: `β^4/128 - β^6/768 + β^8/1536 + 509β^10/1105920 - 165277β^12/849346560 + 1515833β^14/11890851840 + ...`;
- `E[χ_2]=β^8/110592 - β^10/442368 + 77β^12/212336640 + O(β^14)`;
- `E[χ_3]=β^12/339738624 + O(β^14)`.
Then `r_1^c=E[χ_1]/2`, `r_2^c=E[χ_2]/3`, `r_3^c=E[χ_3]/4`, and
`W_1^{gen}=2 r_1^c(r_1^c-r_3^c)-3r_2^c(1-r_2^c)`
gives, for **both** `E[χ_1]` versions through `β^12`,
`W_1^{gen}(β) = 19/884736 β^8 - 7/884736 β^10 + 1183/212336640 β^12 + O(β^14)`.
The `β^14` coefficient is `-469/566231040` with the original `E[χ_1]` series and `389/141557760` with the corrected series; it depends on the area-10/12 coarse-series correction. The robust content is: the exact 4D one-step blocked law leaves `W_n=0` already at `β^8`, with the same universal positive leading coefficient `19/884736` as the 2D rung-1; leading `r_1^c,r_2^c,r_3^c` equal the leading `r_n^4` coefficients (`1/256, 1/331776, 1/1358954496` at `β^4,β^8,β^12`).

### 3.3 Tower behavior (`NUMERICAL` finite grid; `PROVED` simple asymptotics)

For `r_n^{(j)}=r_n(β_0)^{4^j}` (`β_0 in {0.5,1,2,5}`, `j=1..4`), `W_1,W_2,W_3>0` at every tested finite rung (`checks.py` §4); e.g. at `β_0=2, j=1`: `W_1=1.52e-3, W_2=1.62e-7, W_3=1.95e-12`; at `j=4` they decay to below double range (`~1e-186`). Since `r_n^{(j)} -> 0` for every fixed `n` as `j ->∞` (each `r_n(β_0) in (0,1)`), all `W_n^{(j)} -> 0`; the law approaches Haar, where the Wilson locus is met only trivially at `r=0`. Thus `W_n` is not a blocking invariant; it is a non-Wilson *detector* for the first blocked rung, not a conserved pinning quantity along the tower. `W_n` also does not distinguish SU(2) Wilson from U(1) Wilson (both satisfy a Bessel recurrence, with a different index shift for U(1)); prior separation of U(1) Villain/cyclic laws is by failing the recurrence, not by nonabelianity.

---

## 4. Replication, statement-fidelity audit, and errata

1. **Replicated exact content from prior reports.**
   - Bessel recurrence and `W_n=0` for Wilson: verified independently with `Fraction` exact series through `β^24`, `n=1..7` (`checks.py` §1).
   - `W_1(r^4)` in shorthand normalization matches the previously reported `19/1769472 β^8 - 7/1769472 β^10 + 373/424673280 β^12 - 155/1019215872 β^14 + ...`; general normalization is twice this (`19/884736,...`).
   - Leading `W_1` violation of the exact 4D one-step blocked law (`19/884736 β^8`) is independently reproduced and shown insensitive to the internal area-10/12 coarse-series correction through `β^12`.
   - Positive `q_M` finite-truncation non-Wilson solutions and the two-atom counterexample are new; they do not contradict any prior zero-test claim, but they pin down the hypotheses needed for rigidity.

2. **Erratum/normalization 1 (`W_1` factor 2).** The general formula `W_n=(n+1)r_n(r_n-r_{n+2})-(n+2)r_{n+1}(r_{n-1}-r_{n+1})` at `n=1` equals `2[r_1(r_1-r_3)-(3/2)r_2(1-r_2)]`. The shorter expression `W_1=r_1(r_1-r_3)-(3/2)r_2(1-r_2)` used in earlier reports is `W_1^{gen}/2`. Zero loci are identical, but quoted leading coefficients differ by a factor 2 (`19/1769472` shorthand vs `19/884736` general). Public text should state which normalization is meant; this report uses `W_n^{gen}` unless marked `sh`.

3. **Erratum/normalization 2 (character expectation vs coefficient ratio).** For a normalized class density `q=Σ d_n r_n χ_n` (`d_n=n+1`), `E[χ_n]=∫χ_n q dU=d_n r_n=(n+1)r_n`, not `r_n`. In particular the 2D rung-1 `r_n^{(1)}=r_n^4` has `E^{c}[χ_1]=2r_1^4` (and `E^c[χ_2]=3r_2^4`), while the coefficient ratio itself is `r_1^{(1)}=r_1^4`. Earlier text quoting `E^c[χ_1]=r_1^4=2.3428e-4` at `β=0.5` gives the coefficient ratio, not the expectation; the non-Wilson conclusion is unchanged. Likewise in the 4D one-step series `E[χ_n]` are expectations, and `r_n^c=E[χ_n]/(n+1)` was used here.

4. **Label/statement fidelity.** Earlier "Wilson-specific algebraic separation" is correct only as a single-plaquette *density* statement with positive nonvanishing ratios; unrestricted `W_n=0` over singular central measures is refuted by `μ_s` (§1.3). The invariant separates Wilson single-plaquette laws from U(1) Villain, cyclic heat-kernel, and blocked 2D/4D first-rung laws, but it does **not** separate SU(2) from U(1) Wilson and carries no direct 4D dynamical/mass-gap content. Do not cite `W_n` rigidity as an estimate for `(H1)`, `(H2)`, `P`, or `E`.

---

## 5. External comparators (statement fidelity)

External survey facts below are taken from the verified external-progress survey (snapshot 2026-12-23) and are `CLAIMED`/unrefereed unless a peer-reviewed venue is stated; no external source was replayed here, and none addresses the `W_n` invariant directly.

- **Francescato, 3D SU(2) Wilson all couplings** (Hexagon `2612.00919v3`, `2612.03348v2`, CC-BY-4.0, AI-generated, unrefereed; transfer-matrix gap, unique periodic limit in dyadic windows, area law for `0<β<=1.80`, conditioned on arithmetic/implementation certificates). This is 3D, not 4D; it concerns transfer/purity certificates of the blocked 3D law, not single-plaquette character-ratio rigidity. Our `W_n` test applies to a single-plaquette weight in any dimension and neither proves nor refutes Francescato's 3D claims.
- **Misumi** (arXiv:2612.00849, 2026-12-01): SU(2) Wilson on `R^2 x T^2` with unit 't Hooft flux, fixed compact `N`, weak coupling `g_0->0`; vacuum, clustering, area-law upper bound, gap `->ω_0`, glueball bound state. Not `R^4`; does not test `W_n` or intermediate-law `(H2)`. Its bare single-plaquette weight is Wilson, so our rigidity theorem is consistent with it but supplies no input.
- **Shen** (arXiv:2611.39042, 2026-11-28): anisotropic lattice Yang-Mills at semi-strong couplings; not crossover/weak-coupling 4D. Different plaquette orientations carry separate Wilson couplings; `W_n` is a single-plaquette class invariant and does not classify the anisotropic multi-coupling action.
- **Nissim** (arXiv:2510.22788, 2025-10-26): U(N) lattice Yang-Mills in the 't Hooft large-N regime, mass gap, unique infinite-volume limit. Different group/regime; no SU(2) `W_n` rigidity claim; no direct comparator result.
- **U(1) Villain/cyclic and 2D character-RG separations** (prior internal fixed-point checks) remain valid as algebraic separation of the single-plaquette recurrence from non-Wilson families; U(1) Wilson itself satisfies an analogous Bessel recurrence, so the invariant is not a nonabelian-mass-gap criterion.
- **No external theorem** in the verified survey closes 4D SU(2) Wilson `(H1)`, `(H2)`, `P`, or `E`, or proves a 4D mass gap; all such items remain `OPEN`.

Credit for external comparisons: Alberto Francescato, Hexagon `2612.00919v3` and `2612.03348v2` (CC-BY-4.0); T. Misumi, arXiv:2612.00849; H. Shen, arXiv:2611.39042; R. Nissim, arXiv:2510.22788. Prior internal sources reused only as data/comparators: landing-RG exact one-step coarse series (original and corrected area-10/12 versions), and the intermediate-law report; no external unlicensed material was copied.

---

## 6. Reproducibility and files

All checks are pure Python 3 stdlib (fractions, math) in this report's archive:

- `checks.py` - self-contained exact series, counterexample moments/Gram, rational recurrence/Bernstein positivity, blocking series and 2D tower checks; deterministic output `logs/checks.log`.
- `logs/checks.log` - latest run: **44 PASS, 0 FAIL**.
- `REPORT.md` - this report.

Run from the report directory: `python3 checks.py > logs/checks.log`.
Exact arithmetic (`Fraction`) is used for all series identities, rational finite-truncation solutions, Bernstein positivity certificates, and algebraic `W_n` checks. Floating-point (`NUMERICAL`, not interval-certified) is used for Bessel/K evaluations, the 2D tower sign table, and the `β`-grid positivity of `W_1(r^4)`.

---

## 7. Open items / blockers

1. **Isolated-zero density case (`OPEN`):** classify `L^1` densities with `W_n=0` all `n` and an isolated zero ratio `r_k=0` at first `k>=2`; not resolved here (the nonzero-ratio theorem and `r_1=0` case are proved).
2. **Global finite-`β` positivity of `W_1(r^4)` (`OPEN`):** proved as a germ and checked numerically on a grid; no all-`β>0` analytic proof.
3. **Exact 4D multi-step blocked tower action on `W_n` (`OPEN`):** one-step leading/`β^12` formal coefficients are computed; exact multi-rung 4D coarse laws are not available, and `W_n` is shown not to be preserved at the first step.
4. **No 4D dynamical input:** none of these single-plaquette algebraic facts changes the `OPEN` status of 4D SU(2) Wilson `(H1)`, `(H2)`, `P`, `E`, or the continuum mass gap.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
