# report - X3 Red-Team: rank-dependent `(CB1)` spectral thresholds, basis dependence of `(CF)_SN` absolute norms, and exact cubical spin-network checks

**Slot:** report (Campaign C08, X3 Adversarial/Red-Team 3) · **Wave:** report · **Date:** 2026-12-23
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`; `QUOTE`/`ERRATUM` are audit tags. Actual 4D SU(2) Wilson `(CF)_SN`, `(UCA*)`, `(CB0)/(CB1)`, `E` and the mass gap remain `OPEN`; nothing below is a 4D Wilson theorem.

---

## 0. Verdict at a glance

1. **New sharp theorem (`PROVED`, exact algebra + certified rational intervals): complete rank-dependent spectral ceiling for the `(CB1)`/one-box pair `(X_T, ψ_T)`.** For a positive trace-class transfer operator with simple top eigenvalue and at most `m` nonzero normalized subleading modes (`rank ≤ m+1`), writing `s=Σp_i`, `q=Σp_i²`, `X_T=log(1+s)`, `ψ_T=2log(1+s)−log(1+q)`, one has the sharp bound
   `X_T ≤ c  ⇒  ψ_T ≤ F_m(e^c−1) := 2c − log(1+(e^c−1)²/m)`, attained by `p_1=…=p_m=(e^c−1)/m`.
   At `c=1/8192`, `F_m(e^c−1)>1/4097` for **every** finite `m≥1` (rank-2 is the *least* violating case; violation grows with rank and approaches `2c=1/4096`). Hence **no finite rank bound repairs `X_T≤1/8192 ⇒ ψ_T≤1/4097`**: `p=(e^{1/8192}−1)/m` gives explicit rank-`(m+1)` witnesses for every `m`. The sharp rank-dependent threshold is `c_m = log y_m`, `y_m=(√(K m(m+1−K))−K)/(m−K)`, `K=e^{1/4097}`; `c_m` decreases strictly from `c_1=1.2204796621382701e−4` to `c_∞=1/8194=1.2204051745179400e−4`, all in `(1/8194, 1/8192)`. The only rank-free repairs are: use `ψ_T` directly, strengthen `X_T` to `X_T≤1/8194` (sharp for unbounded rank), or keep rank `≤d` and use `c_d`. (`PROVED`; certified gap `>4.4687e−8` at `m=1`; strengthens report/110 and corrects the impression that rank 2 is an isolated pathology.)
2. **`(CF)_SN` absolute-value spin-network norm is basis-dependent (`COUNTEREXAMPLE` to its basis-free reading; strengthened hypothesis).** For the exact 4-valent SU(2) Weingarten seam tensor `T_{abcd}^{efgh}`, two exact spin-network expansions give different absolute coefficient sums:
   - spin-channel basis `T=P_0⊗P_0+(1/3)P_1⊗P_1`: coefficients `(1,1/3)`, absolute sum `4/3`;
   - strand-pairing basis `T=(1/3)t_1+(1/3)t_2−(1/6)t_3−(1/6)t_4`: coefficients `(+1/3,+1/3,−1/6,−1/6)`, absolute sum `1`.
   Same tensor, ratio `4/3`; recoupling `6j` signs rotate the bases (quoted exact negative `6j`s). Therefore any `(CF)_SN` "sum absolute values of spin-network coefficients" definition must fix a single orthonormal edge basis/recoupling tree, or use a basis-independent norm. This does not refute a fixed-basis `(CF)_SN`; it exposes a missing clause in the common specification.
3. **Composite KP-budget boundary counterexample (`COUNTEREXAMPLE` to `θ_0+θ_W≤a/4 ⇒ combined norm≤a/4`).** At `a=1`, two single-site local weights `u=v=9/200` have `‖u‖_{KP,1}=‖v‖_{KP,1}=9e/200`, sum `9e/100<1/4` (`e<25/9`), but the product-rule combined weight `u+v+uv=3681/40000` has norm `(3681/40000)e>1/4` (`e>10000/3681`). The conversion/product budget must be `θ_0+θ_W+θ_0θ_W≤η≤a/4` (or an explicit quadratic slack), not merely `θ_0+θ_W≤a/4`.
4. **Exact cubical spin-network amplitudes and a factorization counterexample (`PROVED` finite exact).** Single cube `1/16`; two face-sharing cubes (`2×1×1` box) `1/256`; three-cube edge-touching chain (2 seam links) `1/4096`; four-cube edge-touching ring (24 faces, 4 degree-4 links) `1/65536`; four cubes forming a `2×2×1` block (16 faces, box boundary) `1/16384`. All are positive (consistent with the degree-2 oriented positivity theorem and all tested lattice-embeddable all-fundamental positivity), but `1/16384 ≠ 16^{−4}=1/65536`: the tempting extrapolation "cubical 3-chain amplitude `=16^{−#cubes}`" is **false**; factorization theorems must be restricted to seam-tree/no-face-sharing classes. Global sign `I(A)≥0` on all lattice-embeddable connected supports remains `OPEN`.
5. **Minor rounding erratum (`ERRATUM` arithmetic).** report/110 print the rank-2 turning point as `1.2204796621e−4`; the certified value is `1.2204796621382701e−4` (ratio to `1/8192`: `0.9998169388…`). All threshold conclusions are unchanged; public text should use `1.220479662138e−4` (or `c_1` from the exact formula).

---

## 1. Rank-dependent `(CB1)` spectral threshold theorem

### 1.1 Definitions and statement

Let `T≥0` be a positive trace-class transfer operator on a separable Hilbert space with simple top eigenvalue `λ_1>0`; put `p_i=(λ_i/λ_1)^τ` (`i≥2`, `τ>0` integer/real time extent), `s=Σ_{i≥2}p_i`, `q=Σ_{i≥2}p_i²`. The two one-box/terminal-landing quantities are
\[
X_T:=\log\frac{\operatorname{Tr}T^\tau}{\lambda_1^\tau}=\log(1+s),\qquad
\psi_T:=2\log\frac{\operatorname{Tr}T^\tau}{\lambda_1^\tau}-\log\frac{\operatorname{Tr}T^{2\tau}}{\lambda_1^{2\tau}}
=2\log(1+s)-\log(1+q).
\]
(When `T` is normalized to `λ_1=1` this is report §1.4 / report §0 item 3.)

> **Theorem 1 (rank-dependent sharp envelope; `PROVED`).** Fix an integer `m≥1` and suppose `T` has at most `m` nonzero `p_i` (`rank T≤m+1` in the subleading sector). Put `F_m(s):=2log(1+s)−log(1+s²/m)`.
> 1. For every `0<s<1`, `q≥s²/m` (Cauchy-Schwarz), with equality iff `p_1=…=p_m=s/m`; hence `ψ_T≤F_m(s)`.
> 2. `F_m'(s)=2(m−s)/((1+s)(m+s²))>0` for `0<s<m`. Therefore for `X_T≤c` (`s≤δ_c:=e^c−1<1≤m`),
>    \[
>    \psi_T\le F_m(\delta_c)=2c-\log\!\left(1+\frac{\delta_c^2}{m}\right),
>    \qquad\text{attained by }p_1=\cdots=p_m=\delta_c/m.
>    \]
> 3. `F_m(δ)` is strictly increasing in `m` with `F_m(δ)↑2c` as `m→∞`; `F_m(δ)≥F_1(δ)=2c−log(1+δ²)`.
> 4. The sharp threshold for `X_T≤c ⇒ ψ_T≤1/4097` at rank `≤m+1` is the unique `c_m>0` solving `F_m(e^{c_m}−1)=1/4097`; in closed form with `K=e^{1/4097}`,
>    \[
>    e^{c_m}=y_m=\frac{\sqrt{K\,m(m+1-K)}-K}{m-K}\quad(m\ne K),
>    \]
>    which satisfies `(m−K)y_m^2+2Ky_m−K(m+1)=0`. The sequence `c_m` is strictly decreasing with `inf_m c_m = (1/2)\log K=1/8194`.
> **Proof.** (1) Cauchy-Schwarz on `m` coordinates. (2) Differentiate: `2/(1+s)−(2s/m)/(1+s²/m)=2(m−s)/((1+s)(m+s²))>0`. (3) `1+δ²/m` decreases in `m`, so `−log` increases; limit `2c`. (4) Monotonicity of `F_m` gives uniqueness; the quadratic follows from `y^2=K(1+(y−1)²/m)`; monotonicity in `m` gives strict decrease and the limit `y_m→√K`. ∎

### 1.2 Exact consequences at `X_T≤1/8192` and certified constants

- **Every finite rank violates `ψ_T≤1/4097` at `X_T=1/8192`.** Rational interval arithmetic (`checks.py` §A) gives
  `F_1(e^{1/8192}−1)−1/4097 > 4.46871162e−8 > 50311169/1125899856515072 > 0` (`PROVED`), and for all `m≥1`, `F_m≥F_1`; explicit positive spectra `diag(1,p,…,p)` (`m` equal subleading eigenvalues `p=(e^{1/8192}−1)/m`) satisfy `X_T=1/8192` exactly and `ψ_T=F_m(e^{1/8192}−1)>1/4097` (strictly increasing to `1/4096`; gap `1/4096−1/4097=1/16781312`). Thus **rank is not a repair parameter**; rank 2 is the mildest violation, not a special pathology. This extends report's rank-2 witness to all finite ranks and shows the `X≤1/8192` vs `ψ≤1/4097` mismatch is structural.
- **Sharp rank-dependent thresholds `c_m`** (certified rational brackets in `checks.py`; 18-digit Decimal values):
  | `m` (=rank−1) | `1` | `2` | `3` | `4` | `5` | `10` | `100` | `∞` |
  |---|---:|---:|---:|---:|---:|---:|---:|---:|
  | `c_m` (×10⁻⁴) | `1.2204796621382701` | `1.2204424160549580` | `1.2204300017041929` | `1.2204237947182272` | `1.2204200705872584` | `1.2204126224616900` | `1.2204059193041334` | `1.2204051745179400` |
  All lie strictly in `(1/8194, 1/8192)`, strictly decreasing; `c_1` solves `F_1(δ)=1/4097` and is the exact turning point for `ψ≤1/4097 ⇒ X≤c_1`.
- **Sharp rank-free repairs (`PROVED`).** (i) `X_T≤1/8194 ⇒ ψ_T≤1/4097` for all spectra (since `ψ_T≤2X_T` and `2/8194=1/4097`); this is sharp because `sup_{rank}ψ_T=2X_T` is approached as the number of equal modes grows. (ii) `ψ_T≤1/4097 ⇒ X_T≤c_1=1.2204796621382701e−4` (from `ψ_T≥F_1(s)`, equality at rank 2). (iii) More generally `X_T≤c ⇒ ψ_T≤2c` for all ranks, and the lower envelope `ψ_T≥g(X_T):=2X_T−log(1+(e^{X_T}−1)²)` is sharp at rank 2.
- **Consumer reading for `(CB1)`.** `(CB0)/(CB1)` terminal-landing budgets use `X_T≤1/8192` (trace) and `ψ_T≤1/4097` (free-energy comparison/cumulant). The rank theorem proves these cannot be interchanged at *any* finite rank; any claimed `(CB1)` closure must either bound `ψ_T` directly, sharpen the trace threshold to `X_T≤1/8194`, or state an explicit transfer rank `d` and use `c_d` (with `c_d→1/8194` as `d→∞`). Actual 4D Wilson `(CB0)/(CB1)` remains `OPEN`.

---

## 2. `(CF)_SN` absolute-value norm: exact basis dependence

The exact 4-valent SU(2) seam tensor is
`T_{abcd}^{efgh}=\int_{SU(2)} U_{ab}U_{cd}\bar U_{ef}\bar U_{gh}\,dU`. By the `SU(2)` Weingarten identity (`PROVED`, verified on all 256 index tuples in `checks.py` §B),
\[
T_{abcd}^{efgh}=\frac{1}{3}\big(\delta_{ae}\delta_{bf}\delta_{cg}\delta_{dh}+\delta_{ag}\delta_{bh}\delta_{ce}\delta_{df}\big)-\frac{1}{6}\big(\delta_{ae}\delta_{bh}\delta_{cg}\delta_{df}+\delta_{ag}\delta_{bf}\delta_{ce}\delta_{dh}\big),
\]
and also, with `P_0` the rank-1 singlet projector on `V_{1/2}⊗V_{1/2}` and `P_1=I−P_0` (`PROVED`, exact `Fraction` on all 256 tuples),
\[
T = P_0(a,c;e,g)P_0(b,d;f,h)+\frac{1}{3}P_1(a,c;e,g)P_1(b,d;f,h).
\]
Both are exact spin-network expansions of the same tensor, but their coefficient absolute sums differ:
- spin-channel/projector expansion: `|1|+|1/3|=4/3` (two basis elements, all positive);
- strand-pairing expansion: `|1/3|+|1/3|+|−1/6|+|−1/6|=1` (four basis elements, two negative).
Ratio `=4/3` (`PROVED` exact).

**Consequence (`COUNTEREXAMPLE` to a basis-free reading; repaired hypothesis).** Any `(CF)_SN` definition phrased as "expand the connected spin-network cumulant in the exact spin-network basis and sum absolute coefficients with `e^{a|P|}`" is not invariant under the choice of recoupling basis: the same local tensor has absolute coefficient norm `4/3` or `1` in two standard exact bases, and admissible `6j` rotations (sign-indefinite; e.g. exact `{1/2 1/2 1;1/2 3/2 1}={1/2 1/2 1;1 1 1/2}=−1/3`, `{1,1,1;1,2,2}=−1/√20`, quoted exact) mix them. **Strengthened hypothesis:** fix once and for all either (i) an orthonormal edge invariant-projector basis with a fixed recoupling tree (e.g. all edge projectors in a fixed channel basis and fixed parenthesization), or (ii) a basis-independent norm (projective/injective tensor norm, or the configuration-level `L∞`/activity norm). Without this clause `(CF)_SN(θ_c)` is not a well-defined number. This does not refute a fixed-basis `(CF)_SN`; `(CF)_SN+(RS)⇒(UCA*)⇒E` remains conditional on standard KP and `OPEN` for actual Wilson.

---

## 3. Composite KP-budget boundary counterexample

The product rule for local weights is `u^{tot}_X=u_X+v_X+u_Xv_X` (LANDING_SPEC_CORRECTED Lemma 2.0′). The triangle-only budget `θ_0+θ_W≤a/4` is not preserved by this composition. Exact single-site example (`a=1`, one polymer `|P|=1`): take `u=v=9/200` (rational). Then
- `‖u‖_{KP,1}=‖v‖_{KP,1}=9e/200`;
- `θ_0+θ_W=9e/100<1/4` (since `e<25/9=2.777…`; verified with rational `e` upper bound);
- `u+v+uv=18/200+81/40000=3681/40000`, so `‖u^{tot}‖_{KP,1}=(3681/40000)e>1/4` (since `e>10000/3681=2.71665…`; verified with rational `e` lower bound `2.7182…`).
Thus `θ_0+θ_W≤a/4` can cross `a/4` after one product composition (numerically `0.244645` vs `0.250150`). **Repair:** require `θ_0+θ_W+θ_0θ_W≤η≤a/4` (equivalently shrink the per-factor budget to `B` with `2B+B²≤a/4`), or treat the `θθ` term explicitly; then the combined activity lies in the same KP ball (`PROVED` elementary). `COUNTEREXAMPLE` is to the sharp boundary bookkeeping, not to the KP convergence itself (the combined norm here is still `<a`).

---

## 4. Exact cubical spin-network amplitudes and factorization failure

`checks.py` §D evaluates all-fundamental (`k=1`) character integrals exactly over `SU(2)` via the exact `sl2` invariant-projector evaluator (report `spin_integral_v185.py`, read-only internal dependency; exact `Fraction`):

| support (XOR of unit 3-cube boundaries) | faces | link degrees | exact `Amp` |
|---|---:|---|---:|
| single cube | 6 | `{2:12}` | `1/16` |
| two cubes sharing a face (`2×1×1` box) | 10 | `{2:20}` | `1/256` |
| three-cube edge-touching chain | 18 | `{2:32, 4:2}` | `1/4096` |
| four-cube edge-touching ring | 24 | `{2:40, 4:4}` | `1/65536` |
| four cubes forming `2×2×1` block (box boundary) | 16 | `{2:32}` | `1/16384` |

All amplitudes are positive, consistent with the degree-2 positivity theorem `Amp=2^{V−E}>0` (`PROVED` for oriented embedded degree-2 surfaces; report) and with all checked lattice-embeddable fundamental amplitudes to date. However, the `2×2×1` box has `1/16384 ≠ 16^{−4}=1/65536`: **the naive extrapolation "a cubical 3-chain made of `k` unit cubes has amplitude `16^{−k}`" is false** (`COUNTEREXAMPLE` exact). The seam-tree/chains where cubes meet only along links or single faces (`k=1,2,3,4` in the first four rows) happen to give `16^{−k}`, but face-sharing clusters fail; any factorization theorem must specify the seam-tree/no-face-sharing class. Global sign `I(A)≥0` for all lattice-embeddable connected supports remains `OPEN` (no negative lattice-embeddable amplitude found here; abstract `−1/8` support is non-lattice, `QUOTE` earlier working reports/110).

---

## 5. Red-team audit / inherited-claim verdicts

- **Wrapping constant:** universal `32 C n_0^4 e^{−c a n_0}`; `17` only under `e^{−c a n_0}≤1/16` (agrees with report/109; `QUOTE`).
- **`X_T≤1/8192 ⇒ ψ_T≤1/4096`** is valid (`ψ≤2X`), but `≤1/4097` fails at every finite rank and in the unbounded-rank limit (`PROVED` Theorem 1); use `X≤1/8194` or direct `ψ` bound. report/110 rank-2 witness confirmed and extended.
- **`(UCA*)⇒E`**: `PROVED-CONDITIONAL` on standard KP; literal `(UCA)` fails by exact `D=16 n_0^4 log(1+u)=2.5472847>2/137` (`QUOTE` report/104/109/110/111; not re-run here).
- **`(CF)_SN` basis clause:** missing in current composite specifications; add fixed orthonormal basis or basis-independent norm (§2). `(CF)_SN+(RS)⇒(UCA*)` stays conditional, not vacuous once fixed.
- **`θ_0+θ_W≤a/4` boundary:** add quadratic `θ_0θ_W` term (§3).
- **Cubical factorization:** `16^{−#cubes}` fails for `2×2×1` box (§4); cannot be used as an all-chain identity.
- **Actual 4D Wilson** `(CF)_SN`, `(UCA*)`, `(CB0)/(CB1)`, `(UPT)`, `E`, mass gap: `OPEN`.

## 6. Bridges to C07 / C16 / C17

- **C07 (non-KP polymer positivity):** any positive local loop/polymer majorant of the spin-network gas must specify the fixed projector basis (§2); absolute-value spin-network cumulants are basis-dependent and cannot be quoted as one canonical norm. Degree-2 oriented positivity and all finite cubical checks support local positivity but not global `I(A)≥0`.
- **C16 (`O4c`/`(CB1)` reference chain):** the terminal `(CB1)` free-energy comparison budget is `≤1/4097`; Theorem 1 shows `X_T≤1/8192` cannot stand in for that budget at any finite rank, so the reference/residual bookkeeping must carry `ψ_T` directly or sharpen to `X_T≤1/8194` (or state a rank `d` and use `c_d`). Composition of residuals across RG steps must use the quadratic budget of §3.
- **C17 (L10/`(SI+)` transient control):** no direct input; the rank-unbounded `2c` ceiling shows any statement that relies on "a finite number of transfer modes" needs an explicit rank `d` and threshold `c_d`; without a rank bound the sharp threshold is `1/8194`, with margin `1/16781312` above `1/4097`.

## 7. Reproducibility

```
cd the working archive
python3 checks.py > checks.log   # 68 PASS / 0 FAIL, ~6s, pure stdlib
```
- `checks.py` §A: rational `exp`/`log1p` interval bounds, certified `c_m` brackets (`m=1,2,3,4,5,10,100`), closed-form `y_m` residual at 80-digit Decimal, rank-`m+1` witnesses, exact gap certificate `>4.46871162e−8>50311169/1125899856515072`.
- §B: exact 256-tuple seam-tensor identities and basis norm sums `4/3` vs `1`.
- §C: exact rational `e` bounds certifying `9e/100<1/4<(3681/40000)e`.
- §D: exact cubical spin-network amplitudes (single cube, boxes, chains, 4-cube ring, `2×2×1` box).

**Labels:** Theorem 1, certified threshold brackets, seam-tensor identities, and cubical amplitudes = `PROVED` (finite/exact algebra and rational certificates). Basis-dependence of absolute `(CF)_SN` norm, product-budget crossing at `a/4`, and failure of `16^{−#cubes}` = `COUNTEREXAMPLE` to the stated formulations/extrapolations. Inherited conditional chains = `PROVED-CONDITIONAL` on standard KP. Actual Wilson targets = `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
