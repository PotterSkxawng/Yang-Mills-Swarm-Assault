# Quadratic-singlet inheritance for Gaussian SDPI ratios and the straight-path Maxwell weak-coupling obstruction

## Integrator card

| Field | Content |
|---|---|
| Exact claims / labels | `PROVED` Gaussian lemma: for any centred Gaussian linear observable `phi` of unit variance (one colour component) and the colour-singlet quadratic `Q = sum_a (phi_a^2 - 1)`, the SDPI vertical and coarse-cube forms satisfy `A(Q) = 6(1-c^2)`, `E'(Q) = 6 n'^{-4} sum_x (1-p_x^2)` and hence `A(Q)/E'(Q) >= (1/2) A(phi)/E'(phi)` for every Gaussian projection pair (`c = ||Pi h||^2`, `p_x = ||P'_x h||^2`). `PROVED` exact arithmetic: massless straight-path 4D lattice-Maxwell low-momentum coefficients `B_high=29/96`, `V_low/k^2=29/24`, and the quadratic-singlet coefficient `29/48` (half the first-chaos coefficient). `PROVED` asymptotic corollary (using the published first-chaos `L^2` asymptotic): `alpha_{2,sing}(L) >= [29/(48 pi^2 C_n)] L^2 + o(L^2)` at fixed `n`, `L->infinity`; `NUMERICAL` at `n=2`: coefficient `0.3949655`, and at `L=8` the bound is at least `23.5930` from the quoted first-chaos value `47.1861`. `COUNTEREXAMPLE`/failing lemma for the inherited weak-coupling Gaussian input `(G0)`: the straight-path massless free-Maxwell core has no `L`-uniform `C_A^0` even on the **gauge-invariant colour-singlet quadratic-chaos sector** (previously the no-go was only on non-singlet linearised field strength). `OPEN`: actual compact 4D SU(2) Wilson `(M1)-(M4)` (no actual-Wilson proof or refutation is claimed). |
| Scope | Exact Gaussian conditional-variance identities, exact rational arithmetic for the Maxwell low-momentum coefficient, and a scope-locked failing lemma for the **linearised Gaussian free-Maxwell baseline** used as `(G0)` in the weak-coupling route. Not a proof or counterexample for actual 4D compact SU(2) Wilson `(M1)-(M4)`, not a continuum mass-gap claim, and no toy-to-Wilson promotion. |
| Constants | `B_high = (1/16)(3 + 3/2 + 1/3) = 29/96`; `V_low/k^2 = 4 B_high = 29/24`; quadratic coefficient `= (29/24)/2 = 29/48`; quoted `C_2 = 0.1549879153` gives numerical `29/(48 pi^2 C_2) = 0.3949655150...`; quoted `C_A^{first}(K_L;L=8)=47.18606535` gives `alpha_{2,sing} >= 23.593032675`. `A(Q)=6(1-c^2)`, `E'(Q)=6 n'^{-4} sum_x(1-p_x^2)`. |
| Files | `REPORT.md` (this report), `checks.py` (pure Python 3 standard library, deterministic, no file reads), `checks.log` (`SUMMARY PASS=23 FAIL=0`). |
| One-line public summary | A Gaussian quadratic-singlet inheritance lemma shows the straight-path free-Maxwell `L^2` SDPI obstruction survives in the first gauge-invariant colour-singlet chaos sector; actual compact 4D SU(2) Wilson inputs remain open. |
| Opening exploited | earlier report closed the conditional Cor. 102 chain leaving actual-Wilson `(M1)-(M4)` open; earlier report `SDPI_WEAK_UPPER.md` §3-§4 isolated the unproved weak-coupling Gaussian input `(G0)` and noted that first-chaos gauge-invariant field-strength tables in the straight-path Maxwell model are still `non-singlet` proxies because actual compact SU(2) gauge-invariant observables start at quadratic chaos; earlier report/MAXWELL_ALIAS_TWOLOOP proved the exact first-chaos `C_A^{min}(K_L)=29 L^2/(24 pi^2 C_n)+o(L^2)` and `B_high=29/96`; earlier report/earlier report isolated the weak-coupling vs strong-coupling gap. |
| Result / ledger item moved | Campaign C07 item L1: the actual-Wilson leaf remains `OPEN`, but the named weak-coupling Gaussian baseline leaf `(G0)` in earlier report §4.3 is moved from `OPEN/premise` to **`REFUTED` (COUNTEREXAMPLE) for massless straight-path free Maxwell, including its gauge-invariant colour-singlet quadratic-chaos sector**, by a new exact Gaussian inheritance lemma and the exact coefficient `29/48`. The inherited block algebra and constants feeding L1 are rechecked intact (`checks.py` S0); no claim of actual-Wilson progress is made. |

---

## 1. Verdict at a glance

1. **The weak-coupling Gaussian obstruction is not a non-singlet artefact.** The earlier free-Maxwell `L^2` no-go on the straight-path block map lived in linear first chaos `phi_a = <h, A^a>` (a colour adjoint, not a gauge-invariant compact-SU(2) observable). We prove that for any unit linear mode `h` and its colour-singlet quadratic chaos representative `Q_h = sum_{a=1}^3 (phi_a^2 - 1)`, the SDPI ratio obeys `A(Q_h)/E'(Q_h) >= (1/2) A(phi_h)/E'(phi_h)`. Thus the first genuine gauge-invariant singlet level inherits at least half of the first-chaos vertical/coarse-cube ratio.
2. **Exact straight-path Maxwell consequence (`PROVED` asymptotic + `NUMERICAL` evaluation).** Combining the lemma with the published exact low-momentum block calculation gives, at fixed coarse cube size `n >= 2` and `L -> infinity`,
   `alpha_{2,sing}(L) >= 29/(48 pi^2 C_n) * L^2 + o(L^2)`,
   where `C_n = lim_{q->0} q_{n'}(q e_4)_{11}/q^2 > 0` is the fine local-cube Green coefficient. At `n=2`, `29/(48 pi^2 C_2) = 0.3949655...`, and at `L=8` the quoted first-chaos value `47.1861` implies `alpha_{2,sing} >= 23.5930`. Therefore no `L`-uniform `C_A^0` can hold for straight-path massless free Maxwell on all legal tori, even after restricting to colour-singlet quadratic observables.
3. **Exact lemma proof is elementary and independent of 4D geometry.** For a centred Gaussian projection `P` on the one-particle space with `p = ||P h||^2`, writing `phi = chi + eta` with independent centred Gaussians of variances `p` and `1-p`, the conditional expectation of `Q = phi^2 - 1` is `chi^2 - p`, and its conditional variance has exact expectation `2(1-p^2)`. Summing over `6 = 3 colours x 2` gives the displayed form identities. The ratio inequality follows from `1-c^2 >= 1-c` and `1-p^2 <= 2(1-p)`.
4. **Inherited C07-L1 algebra is intact.** `checks.py` S0 rechecks the scalar extremizer (`alpha=1, beta0=11/10, kappa=1/10, beta=11/9, delta^2=11/90`, Gram frontier `77/60`), the strict general-block Schur example `beta=2<8/3`, and the `C_A^0=1` obstruction `n/(n+1)>1-1/n` for `n=2..200`. No inherited constant used by earlier report/earlier report is altered.
5. **No actual-Wilson overclaim.** The result is a statement about the **linearised massless free-Maxwell Gaussian core** (`g_s^2=0` / tree level) with the straight-path block map. Actual compact 4D SU(2) Wilson `(M1)-(M4)`, the all-tori `(H1)`, and the A' side conditions remain `OPEN`; the non-Gaussian compact measure, intermediate non-Wilson laws, and the tuned weak-coupling trajectory are not controlled here. The correct reading is: any weak-coupling proof that tries to use a free massless straight-path Maxwell Gaussian `(G0)` baseline uniform in `L` is obstructed already in the singlet quadratic sector, so a genuinely non-Gaussian/compact/gapped or cube-average input is mandatory.

---

## 2. Gaussian SDPI setup and the quadratic-singlet lemma

### 2.1 SDPI forms in Gaussian Fock space (`QUOTE`/`PROVED`)

On a finite torus, let `mu` be a centred gauge-invariant Gaussian measure (massless or massive free Maxwell) on a real one-particle Hilbert space `H_1`; conditional expectations onto coarse variables and outside-cube algebras are second quantisations `Gamma(Pi)`, `Gamma(P'_x)` of orthogonal projections `Pi`, `P'_x` on `H_1` (earlier report §3.1; earlier report §1.2). For a mean-zero `f`:

`A(f) = mu(Var(f | coarse)) = ||(I - Gamma(Pi)) f||^2`,
`E'(f) = n'^{-4} sum_x mu(Var(f | outside cube x)) = n'^{-4} sum_x ||(I - Gamma(P'_x)) f||^2`.

For a unit vector `h in H_1`, let `phi = <h, A>` be a centred Gaussian linear functional of unit variance. Its coarse projection has variance `c := ||Pi h||^2`; each outside-cube projection has variance `p_x := ||P'_x h||^2`.

### 2.2 Lemma (quadratic-singlet inheritance; `PROVED`)

Let `Q = phi^2 - 1` (one real colour component). Then:

1. `E[Q] = 0`, `E[Q^2] = 2`.
2. For any orthogonal projection `P` on `H_1` with norm parameter `p = ||P h||^2`,
   `E[ Var(Q | Gamma(P)) ] = 2(1 - p^2)`.
3. Consequently, for `Q_h = sum_{a=1}^3 (phi_a^2 - 1)` (three independent colour components),
   `A(Q_h) = 6(1 - c^2)`, `E'(Q_h) = 6 n'^{-4} sum_x (1 - p_x^2)`,
   and whenever `E'(phi) > 0`, `E'(Q_h) > 0`:
   `A(Q_h)/E'(Q_h) >= (1/2) A(phi)/E'(phi)`.

**Proof.** Write `phi = chi + eta`, where `chi = E[phi | sigma(P)]` has variance `p` and `eta` is independent centred Gaussian with variance `1-p`. Then `E[Q | sigma(P)] = E[phi^2 - 1 | sigma(P)] = chi^2 + (1-p) - 1 = chi^2 - p`. Hence
`Q - E[Q | sigma(P)] = (chi+eta)^2 - 1 - (chi^2 - p) = 2 chi eta + (eta^2 - (1-p))`.
Since `chi` and `eta` are independent, `E[chi eta (eta^2-(1-p))]=0`, so the mean conditional variance is
`E[4 chi^2 eta^2 + (eta^2-(1-p))^2] = 4 p(1-p) + 2(1-p)^2 = 2(1-p)(2p+1-p) = 2(1-p^2)`.
For the coarse projection `c`, this gives `A(Q_h)=3*2(1-c^2)` (the form `A` is expectation of conditional variance over coefficients; sum over colours). For each fine cube projection `P'_x`, the same formula gives `E'(Q_h) = 3*2 n'^{-4} sum_x(1-p_x^2)`. For the linear `phi`, `A(phi)=1-c` and `E'(phi)=n'^{-4} sum_x(1-p_x)`.

Now `1-c^2=(1-c)(1+c) >= 1-c` because `0<=c<=1`, so `A(Q_h) >= 6(1-c) = 6 A(phi)`. And `1-p_x^2=(1-p_x)(1+p_x) <= 2(1-p_x)` because `0<=p_x<=1`, so `E'(Q_h) <= 12 n'^{-4} sum_x(1-p_x) = 12 E'(phi)`. Dividing:
`A(Q_h)/E'(Q_h) >= [6 A(phi)]/[12 E'(phi)] = (1/2) A(phi)/E'(phi)`. ∎

For the colour-singlet reading: in the adjoint representation of `SU(2)`, `sum_{a=1}^3 phi_a^2` is the invariant quadratic form `-Tr(phi^2)`; `Q_h` is the normal-ordered gauge-invariant quadratic singlet built from one mode. The factor 3 cancels in every ratio. At the linearised free-Maxwell level every colour component is independent and the linear gauge-invariant field strength `F=dA` supplies `phi_a`; thus `Q_h` lies in the actual gauge-invariant quadratic-chaos subspace (the first level where compact SU(2) has singlets).

---

## 3. Straight-path massless Maxwell corollary and exact constants

### 3.1 Quoted exact first-chaos inputs (`PROVED` in earlier report/MAXWELL_ALIAS_TWOLOOP)

For the straight-path block map (`b=2`, `n'=2n`, `M=2L`, fine torus `Lambda_M^4`, coarse `Lambda_L^4`) at fixed `n >= 2` and lowest axial coarse momentum `K_L=(0,0,0,2 pi/L)`, put `k=K_L/2=(0,0,0,pi/L)`. The high-alias coarse covariance is exactly

`B_high = (1/16) sum_{w=1}^3 binom(3,w) * 4/(4w) = (1/16)(3 + 3/2 + 1/3) = 29/96`

and the low-mode projection defect and fine form are

`V_low = 4 k^2 B_high I_3 + O(k^3) = (29/24) k^2 I_3 + O(k^3)`,
`Phi_low = C_n k^4 I_3 + O(k^5)`, `C_n = lim_{q->0} q_{n'}(q e_4)_{11}/q^2 > 0`.

Hence the first-chaos Rayleigh coefficient obeys

`alpha_1(K_L;L) >= (29/24)/(C_n k^2) + O(k^{-1}) = [29/(24 pi^2 C_n)] L^2 + o(L^2)`.

`checks.py` S2 re-derives the exact rational constants `B_high=29/96`, `V_low/k^2=29/24`.

### 3.2 Quadratic-singlet corollary (`PROVED` asymptotic; `NUMERICAL` values)

Choose `h = h_L` to be the low-axial mode attaining the above first-chaos quotient. Applying Lemma 2.2 to `Q_{h_L}` gives

`alpha_{2,sing}(L) := sup_{Q in gauge-invariant quadratic chaos} A(Q)/E'(Q) >= A(Q_{h_L})/E'(Q_{h_L}) >= (1/2) A(phi_{h_L})/E'(phi_{h_L})`
`>= [29/(48 pi^2 C_n)] L^2 + o(L^2)`.

The exact coefficient is `29/48`; at `n=2` with the quoted numerical `C_2 = 0.1549879153` it is `0.394965515...`, and with the quoted `L=8` first-chaos value `47.18606535` the quadratic-singlet lower bound is `23.593032675`. Both numerical displays are `NUMERICAL` (the underlying `C_2` and `L=8` numbers are double-precision values from earlier report/earlier report, not interval-certified here); the exact rational coefficients `29/96`, `29/24`, `29/48` and the structural inequality are `PROVED`.

**Consequence (`COUNTEREXAMPLE`/failing lemma for the Gaussian baseline `(G0)`).** For every fixed `n >= 2` and every proposed constant `C_A^0 < infinity`, there are arbitrary large even legal tori `L >= 2n+4` on which `alpha_{2,sing}(L) > C_A^0`. Thus the all-tori `L`-uniform bound `(M3)` `alpha <= C_A^0` fails on the linearised straight-path massless free-Maxwell Gaussian core even after restriction to colour-singlet quadratic observables. In particular, the open weak-coupling input `(G0)` of earlier report §4.3 cannot be supplied by any `L`-uniform massless straight-path free-Maxwell Gaussian estimate in the first gauge-invariant singlet sector; a non-Gaussian compact/gapped input (or a different coarse map such as cube-average) is required.

---

## 4. Inherited C07-L1 audit and scope lock

`checks.py` S0-S2 re-verifies:

- scalar extremizer `A=9/100, C=1/10, D=10/9, Bc=99/1000`: `S=81/1000`, `alpha=1`, `beta0=11/10`, `kappa=1/10`, `beta=11/9`, `delta^2=11/90`, Gram frontier at `u=3` equal to the sharp closure `77/60`;
- strict general-block Schur example `beta=2 < 8/3 = beta0/(1-kappa)`;
- inherited `C_A^0=1` obstruction `n/(n+1) > 1-1/n` for `n=2..200`;
- the exact Gaussian conditional-variance identity `E Var(Q | P) = 2(1-p^2)` at rational `p = 0, 1/10, 1/4, 9/25, 1/2, 3/4, 9/10, 1` from direct bivariate normal moments, the ratio inequality on exact rational projection data, an explicit rational orthogonal-projection example in `Q^4` (`c=9/25, p1=1, p2=16/25`, linear ratio `32/9=3.5556`, quadratic ratio `> half`), and the elementary inequalities `1-c^2>=1-c`, `1-p^2<=2(1-p)`;
- exact Maxwell arithmetic `B_high=29/96`, `V_low/k^2=29/24`, `quadratic coefficient=29/48`, plus the two NUMERICAL evaluations above and the inherited Cor. 166 range arithmetic at `k=12`.

**What remains open (no overclaim).** For actual compact 4D SU(2) Wilson measures the all-`f` bounds `(M1)` `beta0<=1+K0/n`, `(M2)` `kappa<=K1/n` (or `/n^2`), `(M3)` `alpha<=1+a` (or `1+a-m`), and `(M4)` uniformity on intermediate non-Wilson laws are not proved or refuted here. The free-Maxwell no-go is a tree-level statement about a massless Gaussian core; it does not assert that compact Wilson `alpha` is unbounded, because compactness/gauge dynamics/mass generation and non-Wilson intermediate laws are outside the Gaussian model. Actual-Wilson C07-L1 therefore stays `OPEN`; the precise new fact is that the `(G0)` free-Maxwell straight-path route is already refuted on the first gauge-invariant singlet sector, closing one shortcut named in earlier report.

---

## 5. Files, reproducibility, credit

- `checks.py` - pure Python 3 standard library, deterministic, reads no files; run `python3 checks.py`; `checks.log` records **23 PASS / 0 FAIL**.
- Sections: S0 inherited block algebra/constants; S1 exact Gaussian moments and quadratic-singlet lemma; S2 Maxwell coefficient arithmetic and quoted numerical evaluations.
- External/internal credit: earlier report/MAXWELL_ALIAS_TWOLOOP exact alias-block asymptotic and `B_high=29/96`; earlier report `SDPI_WEAK_UPPER.md` `(G0)` gap and all-chaos Gaussian dictionary; earlier report `SDPI_H2.md` exact Riesz/conditional-variance setup; earlier report/earlier report/earlier report inherited block constants and hostile audit; report campaign ledger/directives. No external code or unlicensed material copied; all checks original pure-stdlib work.
- Labels: `PROVED` for exact Gaussian identities, rational inequalities and exact coefficient arithmetic; `NUMERICAL` for quoted double-precision `C_2`/`C_A` evaluations; `COUNTEREXAMPLE`/failing lemma for the straight-path massless free-Maxwell Gaussian `(G0)` weak-coupling baseline in the singlet quadratic sector; `OPEN` for actual 4D compact SU(2) Wilson `(M1)-(M4)`, `(H1)` all tori, A' and continuum mass gap.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
