# Integrator card

- **Exact claims / labels:**
  1. **PROVED (exact finite combinatorics):** For a block `B` of `n^4` sites in the 4D torus `Z_L^4` (`L>=3`, `1<=n<=L-1`), the set `U_B` of links with at least one endpoint in `B` has size `|U_B| = 4 n^3 (n+1)`, and the set of plaquettes containing at least one link of `U_B` (equivalently, at least one vertex in `B`) has size `N_P(B) = 6 n^2 (n+1)^2`. For a general rectangular box `n_0 x n_1 x n_2 x n_3`, `|U_B| = sum_mu (n_mu+1) prod_{nu!=mu} n_nu` and `N_P = sum_{mu<nu} (n_mu+1)(n_nu+1) prod_{kappa!=mu,nu} n_kappa`. Both formulas are proved by coordinate counting and verified by exhaustive enumeration on `Z_L^4` (`L=3..6`, all equal boxes; all 81 rectangular boxes on `Z_4^4`; 8 sampled boxes on `Z_5^4`).
  2. **PROVED (finite-volume conditional density, sharpened constant + erratum to the seed's Theorem 2):** For the finite-volume 4D SU(2) Wilson measure and every boundary configuration, every block configuration satisfies `exp(-beta N_P) <= rho_B(U_B) <= exp(beta N_P)`. Consequently `rho_B(U_B) >= exp(-6 beta n^2 (n+1)^2) >= exp(-24 beta n^4)`. The seed's displayed chain `N_P <= 24(n+1)^4 <= 384 n^4` is valid but loose; its claim that the counting bound is sharp at `n'=1` is **ERRATUM**: the exact value is `N_P(1)=24`, not `384` (factor 16), and the corrected bound `N_P <= 24 n^4` is sharp only at `n'=1`. The density exponent improves from `768 beta n^4` to `beta N_P = 6 beta n^2(n+1)^2`; the improvement factor is `768 n^4 / N_P = 128 n^2/(n+1)^2 in [32,128)` (`32` at `n=1`), decomposed into the counting factor (`16` at `n=1`) and a Jensen factor `2` for `Z_B >= exp(-beta N_P)` replacing the trivial `Z_B >= exp(-2 beta N_P)`.
  3. **PROVED (finite-volume obstruction persists, corrected constant):** Along dyadic scales with block linear size `n' ~ 1/a`, the floor is at least `exp(-24 beta n'^4) = exp(-O(beta a^{-4}))`; hence `log(1/floor)/log(1/a) -> infinity`, i.e. `kappa=infinity`. Bounded-action positivity alone still cannot supply a finite-`kappa` density floor; only the numerical constant is improved (`768 -> 24`, exact band `6 n^2(n+1)^2`).
  4. **OPEN (actual 4D SU(2) Wilson):** the actual RG density/operator-representative floor, `(I1)`/weighted `(I1')_varpi`, extended OPE, exact coincident subtraction, `(I2)`, Ward/F3, scalar or frame reconstruction, and the mass gap remain open. No actual-Wilson analytic input is proved or refuted here.
- **Scope:** finite-volume 4D SU(2) Wilson lattice measure with product Haar on the block links, exact finite combinatorics, and exact finite-volume inequalities. No continuum/Wilson-floor, OPE, Ward, reconstruction, or mass-gap claim is made.
- **Constants:** `|U_B|=4n^3(n+1)`; `N_P=6n^2(n+1)^2`; `N_P(1)=24`; `N_P<=24n^4` with equality iff `n=1`; `E[S_B]=beta N_P`; `Z_B>=exp(-beta N_P)`; `exp(-beta N_P)<=rho_B<=exp(beta N_P)`; `rho_B>=exp(-6 beta n^2(n+1)^2)>=exp(-24 beta n^4)`; exponent improvement `128 n^2/(n+1)^2` (`32` at `n=1`, `<128` all `n`).
- **Files:** `REPORT.md`, `checks.py` (pure Python 3 stdlib, deterministic, no file reads), `checks.log` (`TOTAL PASS=5579 FAIL=0`).
- **One-line public summary:** Exact enumeration gives `N_P=6n^2(n+1)^2` plaquettes touching an `n^4` block in 4D SU(2) Wilson, sharpening the finite-volume conditional-density floor from `exp(-768 beta n^4)` to `exp(-6 beta n^2(n+1)^2) >= exp(-24 beta n^4)` and correcting the `n'=1` sharpness claim, while the `kappa=infinity` obstruction and the open actual-Wilson floor remain.
- **Opening exploited:** the seed weighted-density report's Theorem 2 finite-volume Wilson block density floor (`rho_B >= exp(-768 beta n'^4)` with counting bound `N_P <= 24(n'+1)^4 <= 384 n'^4`, asserted sharp at `n'=1`) and its check B1-B3 equality `24*2^4=384`; exact enumeration of links/plaquettes touching the block plus the Haar-mean/Jensen bound on the block partition function.
- **Ledger item moved:** C14-L6 (exact finite-volume density test / constant sharpened with certified erratum) and C14-L1 (finite-volume density-floor obstruction sharpened; actual-Wilson floor remains `OPEN`). Proposed ledger change: C14-L6 from `OPEN` to `PROVED finite-volume exact count + corrected constant` (still no Wilson floor); C14-L1 unchanged `OPEN` for actual Wilson, with corrected `kappa=infinity` obstruction constant.

---

## 1. Opening exploited, result, and ledger status change

The seed's finite-volume Wilson density theorem (Theorem 2 of the weighted conditional-expectation norms report) proves for a block of `n'^4` sites in 4D SU(2) Wilson:

```
N_P(B) <= 6 * 4 (n'+1)^4 = 24(n'+1)^4 <= 384 n'^4,
rho_B(U_B) = e^{-S_B}/Z_B in [e^{-2 beta N_P}, e^{2 beta N_P}],
rho_B(U_B) >= exp(-768 beta n'^4).
```

It also states that the counting bound is "sharp at `n'=1`", and its checks assert `24 * 2^4 = 384`. Direct inspection of the touching sets shows both inequalities are very loose: a single site is incident to 8 links and lies in 24 plaquettes (4 corners per pair of directions times 6 direction-pairs), not 64 links and 384 plaquettes. Exact counting on the torus gives `|U_B|=4n^3(n+1)` and `N_P=6n^2(n+1)^2`, so at `n=1`, `|U_B|=8` and `N_P=24`.

In addition, the seed's lower bound `Z_B >= e^{-2 beta N_P}` uses only `S_B <= 2 beta N_P`. The exact Haar mean is `E[S_B] = beta N_P` for every boundary configuration (every touching plaquette has a free Haar link and Wilson term mean `1`), so Jensen gives the strictly better `Z_B >= e^{-beta N_P}`. Combining exact counting with Jensen yields

```
exp(-beta N_P) <= rho_B(U_B) <= exp(beta N_P),
rho_B(U_B) >= exp(-6 beta n^2 (n+1)^2) >= exp(-24 beta n^4).
```

The old bound `exp(-768 beta n^4)` is valid but non-sharp; the corrected constant is `24` in the crude form and `6 n^2(n+1)^2` exactly. At `n=1` the exponent improves by a factor `768/24=32` (16 from counting, 2 from Jensen); for general `n` the factor is `768 n^4/N_P = 128 n^2/(n+1)^2`, ranging from `32` at `n=1` to `128` asymptotically.

The `kappa=infinity` obstruction of the seed is unaffected in direction and improved in constant: with block linear size `n' ~ 1/a`, `log(1/rho) >= 24 beta n'^4 = c beta a^{-4}`, so no power of `a` bounds the inverse density floor and bounded-action positivity alone still cannot yield a finite-`kappa` density floor. The actual Wilson RG density floor remains `OPEN`. Ledger status change: C14-L6 finite-volume density test is sharpened and certified with an explicit erratum to the seed constant and sharpness note; C14-L1 actual-Wilson floor remains `OPEN` with the corrected finite-volume obstruction.

---

## 2. Theorem 1 (exact block counts, PROVED)

Let `L>=3`, and work on the periodic lattice `Z_L^4` with vertices `v in Z_L^4`. Let `e_mu` be the unit vector in direction `mu in {0,1,2,3}`. A positively oriented link is `(v,mu)`, from `v` to `v+e_mu`; there are `4L^4` links. A plaquette is specified by a base vertex `v` and a pair `mu<nu`: its four links are `(v,mu)`, `(v+e_mu,nu)`, `(v+e_nu,mu)`, `(v,nu)`; there are `6L^4` distinct plaquettes.

Let `B = product_{mu=0}^3 {0,1,...,n_mu-1}` with `1<=n_mu<=L-1` (proper box; no wrap degeneracy), and `B_n = {0,...,n-1}^4`.

**Lemma 1 (links touching `B`).** `U_B = {(v,mu): v in B or v+e_mu in B}`. For a fixed direction `mu`, the condition depends only on `v_mu`, which must lie in `{-1,0,...,n_mu-1}` mod `L` (`n_mu+1` distinct residues since `n_mu+1<=L`), while every other coordinate `v_nu` must lie in `{0,...,n_nu-1}` (`n_nu` values). Hence

```
|U_B| = sum_mu (n_mu+1) prod_{nu != mu} n_nu,
|U_{B_n}| = 4 n^3 (n+1).
```

**Lemma 2 (plaquettes touching `U_B`).** A plaquette meets `U_B` iff one of its four vertices lies in `B` (each link in `U_B` has an endpoint in `B`; conversely a vertex in `B` belongs to two plaquette links in `U_B`). For a fixed pair `mu<nu`, the base coordinates `(v_mu,v_nu)` give a plaquette intersecting `B` iff both lie in `{-1,0,...,n_mu-1}` and `{-1,0,...,n_nu-1}` respectively (`(n_mu+1)(n_nu+1)` choices), because `{v,v+1}` intersects `{0,...,n-1}` in 1D iff `v in {-1,...,n-1}`; the other two coordinates must lie in their box ranges (`n_kappa` choices each). Therefore

```
N_P(B) = sum_{mu<nu} (n_mu+1)(n_nu+1) prod_{kappa != mu,nu} n_kappa,
N_P(B_n) = 6 n^2 (n+1)^2.
```

For the full torus `n=L` the formulas do not apply (all `4L^4` links and `6L^4` plaquettes); for the proper box `n<=L-1` they are exact. The degenerate `L=2` double-cover convention is excluded from the enumeration statement; the actual Wilson continuum/torus regime has `L` large.

**Exhaustive verification (`checks.py` §A-B).** Enumerating vertices, positive links and plaquettes directly on `Z_L^4` for `L=3,4,5,6` and all `n=1,...,L-1` confirms Lemma 1 and Lemma 2 for every equal box; linkwise and vertexwise plaquette-touch tests agree. All 81 rectangular boxes on `Z_4^4` and 8 sampled boxes on `Z_5^4` also match the general formulas. `checks.log` lines labeled `A1`, `A2`, `B1`, `B2`, `B4`, `B5` record the exact matches.

**Corollary 2.1 (corrected inequalities).** For all integers `n>=1`:

```
N_P(B_n) = 6 n^2 (n+1)^2 <= 24 n^4,
with equality iff n=1;
N_P(B_n) <= 24 (n+1)^4 <= 384 n^4 (the seed chain; equality only in its last step at n=1).
```

At `n=1`, `N_P=24`, while `24(n+1)^4=384`; thus the seed's first counting bound is loose by a factor `16` at `n'=1` and by a factor `4` asymptotically (`6n^4` vs `24n^4`). The corrected last inequality `N_P<=24 n^4` is sharp at `n'=1`. The exact `n=1` link count is `|U_B|=8` (the seed's bound `4(n'+1)^4=64` is loose by `8`). This is an erratum to the seed's sharpness/constant statements, not to its qualitative `kappa=infinity` conclusion.

---

## 3. Theorem 2 (sharpened finite-volume density, PROVED)

Keep the setup of the seed: `T_N^4` a finite 4D torus with lattice spacing `1`, `SU(2)` link variables, Wilson action `S(U)=beta sum_p (1 - (1/2) Tr U_p) = beta sum_p s_p`, `beta>=0`; `B` a block of `n^4` sites (or rectangular box); `U_B` the links with at least one endpoint in `B`; condition on the boundary (all links outside `U_B`). Let `S_B(U_B)=beta sum_{p touching U_B} s_p`, `Z_B=int exp(-S_B(U_B')) dU_B'` with normalized product Haar measure on `U_B`, and `rho_B(U_B)=exp(-S_B(U_B))/Z_B`.

**Step 1 (pointwise range).** For `SU(2)`, `Tr U_p in [-2,2]`, so `0<=s_p<=2`. If `N_P=N_P(B)` is the number of plaquettes touching `U_B`,

```
0 <= S_B(U_B) <= 2 beta N_P.
```

**Step 2 (exact Haar mean).** For every plaquette `p` touching `U_B`, at least one link `U` of `p` lies in `U_B` and is integrated over Haar against a fixed boundary; `Tr(A U B)` is linear in `U` and `int_{SU(2)} Tr(A U B) dU=0` for any fixed `A,B` (Haar matrix entries have zero mean). Hence `E_{Haar}[s_p] = 1 - (1/2)*0 = 1` for each touching plaquette, regardless of the boundary configuration. By linearity,

```
E_{Haar}[S_B] = beta N_P.
```

**Step 3 (Jensen lower bound on the partition function).** Since `x -> exp(-x)` is convex and Haar measure has total mass `1`,

```
Z_B = E[e^{-S_B}] >= exp(-E[S_B]) = exp(-beta N_P).
```

Also `S_B>=0` gives `Z_B<=1`.

**Step 4 (two-sided density).** Applying `0<=S_B<=2 beta N_P` and `e^{-beta N_P}<=Z_B<=1` to `rho_B=e^{-S_B}/Z_B`:

- Lower bound: `S_B<=2 beta N_P` and `Z_B>=e^{-beta N_P}` give `rho_B >= e^{-2 beta N_P}/e^{-beta N_P} = e^{-beta N_P}`.
- Upper bound: `S_B>=0` (so `e^{-S_B}<=1`) and `Z_B>=e^{-beta N_P}` give `rho_B <= e^{beta N_P}`.

Therefore, for every boundary configuration and every `U_B`,

```
exp(-beta N_P(B)) <= rho_B(U_B) <= exp(beta N_P(B)).
```

**Step 5 (constants).** Substituting `N_P=6n^2(n+1)^2`,

```
rho_B(U_B) >= exp(-6 beta n^2 (n+1)^2) >= exp(-24 beta n^4).
```

The last bound uses `(n+1)^2 <= 4n^2` for `n>=1`, with equality only at `n=1`; it is sharp at `n'=1` in the exponent sense because `N_P(B_1)=24`. More generally, for a rectangular box use the formula of Lemma 2.

**Comparison with the seed.** The seed used `S_B<=2 beta N_P` and the trivial bounds `e^{-2 beta N_P}<=Z_B<=1`, obtaining `rho_B in [e^{-2 beta N_P},e^{2 beta N_P}]`, then `N_P<=384 n^4`, hence `rho_B>=exp(-768 beta n^4)`. Our improvements are:

| item | seed | this report |
|---|---|---|
| `|U_B|` (box `n^4`) | `<=4(n+1)^4` (`64` at `n=1`) | exact `4n^3(n+1)` (`8` at `n=1`) |
| `N_P` (box `n^4`) | `<=24(n+1)^4<=384n^4` (`384` at `n=1`) | exact `6n^2(n+1)^2` (`24` at `n=1`); `<=24n^4` |
| `Z_B` lower bound | `exp(-2 beta N_P)` | `exp(-beta N_P)` (Jensen, exact mean) |
| density band | `[e^{-2 beta N_P}, e^{2 beta N_P}]` | `[e^{-beta N_P}, e^{beta N_P}]` |
| density floor | `exp(-768 beta n^4)` | `exp(-6 beta n^2(n+1)^2) >= exp(-24 beta n^4)` |
| exponent improvement | 1 | `768n^4/N_P = 128n^2/(n+1)^2 in [32,128)` |

The old inequalities remain valid; the erratum is that the seed overstates its constant and is not sharp at `n'=1` in its counting bound (`384` vs exact `24`). The exact count and Jensen bound are certified in `checks.py` §§A-F (`checks.log`, **5579 PASS / 0 FAIL**): §C verifies `N_P<=24n^4` with equality iff `n=1` and the ratio formula for `n=1..500`; §D verifies the exponent bookkeeping `2N_P - N_P = N_P`; §F reproduces the seed's displayed chain and the strict improvement against its exponent.

---

## 4. Persistence of the `kappa=infinity` obstruction (PROVED finite volume)

Let `a=L^{-N}` and choose a block of linear size `n' = 1/a = L^N` (or the integer floor; for `L>=2` this is an integer). Then `N_P = 6 n'^2(n'+1)^2 >= 6 n'^4` and Theorem 2 gives, for all `beta>=0`,

```
-log rho_B >= beta N_P >= 6 beta n'^4 = 6 beta a^{-4}.
```

Equivalently `rho_B >= exp(-24 beta n'^4)=exp(-24 beta a^{-4})`. Hence the guaranteed density floor is an inverse-quartic exponential in the lattice scale `a`, and

```
log(1/floor)/log(1/a) >= 24 beta L^{4N}/(N log L) -> infinity as N->infinity
```

(`beta>0`, `L>=2`). Thus `kappa_eff = infinity`, not a finite power: the seed's conclusion that bounded-action Gibbs positivity alone cannot supply a finite-`kappa` density floor survives with the improved coefficient `24` (exact `N_P=6n^2(n+1)^2`; previously `768`). Equivalently, in the dyadic channel sum the first scale carries `a^{-1} exp(c beta a^{-4})` inverse-floor loss, which diverges faster than any power of `a^{-1}` for every finite subtraction order. The actual Wilson RG density/operator-representative floor, and hence the `(I1)`-type input, remains `OPEN`; the theorem only obstructs deriving it from bounded action/positivity alone.

---

## 5. Reproducibility and checks

Run from the repository root (pure Python 3 stdlib, deterministic, no file reads, no third-party imports):

```
python3 -u checks.py > checks.log 2>&1
```

`checks.py` sections and results (`checks.log`: **TOTAL PASS=5579 FAIL=0**):

- **§A** Exhaustive enumeration of `Z_L^4` (`L=3..6`) for all equal boxes `1<=n<=L-1`: total link/plaquette counts `4L^4`/`6L^4`, link-touch equals vertex-touch, exact formulas `|U_B|=4n^3(n+1)` and `N_P=6n^2(n+1)^2`, comparisons with the seed bounds, exact `N_P(1)=24`, `|U_B(1)|=8`.
- **§B** General rectangular box formulas on all 81 boxes of `Z_4^4` and 8 sampled boxes of `Z_5^4`, exact matches for `|U_B|` and `N_P`.
- **§C** Exact inequalities for `n=1..500`: `N_P=6n^2(n+1)^2<=24n^4` with equality iff `n=1`, old chain valid, improvement ratio `768n^4/N_P=128n^2/(n+1)^2 in [32,128)`, and `32` at `n=1`.
- **§D** Jensen exponent bookkeeping `2N_P - N_P = N_P` and strict improvement over the trivial bound; two-sided band width `2 beta N_P`.
- **§E** Exact dyadic exponent lattice `24 L^{4N}` strictly increasing and super-polynomial, growth ratio `L^4`; numerical log-`kappa_eff` samples (labelled numeric, not used in proof).
- **§F** Reproduction of the seed's displayed chain (`24*2^4=384`, `24(n+1)^4<=384n^4`) and strict improvement `new exact exponent < old exponent` on the `n,beta` grid; ratio checks `F9`.

No Lean compilation, no numerical approximation, and no third-party code is used. All proof steps are elementary; the exhaustive enumerations are finite certificates for the closed-form count.

---

## 6. Credits and final labels

**Credits:** prior weighted conditional-expectation norms / Wilson density-floor seed report (Theorem 2, §2 and checks B1-B5) supplied the finite-volume block-density formulation and the `exp(-768 beta n'^4)` statement being sharpened; its `N_P` counting argument is corrected here. No external unlicensed material was copied; no the public repository edit.

**Final exact labels:**

- **PROVED (finite combinatorics):** `|U_B|=4n^3(n+1)` and `N_P=6n^2(n+1)^2` for `n^4` blocks (`L>=3`, `1<=n<=L-1`); general rectangular-box formulas; exhaustive enumeration agreement on all tested tori/boxes.
- **PROVED (finite-volume density):** `E[S_B]=beta N_P`; `Z_B>=exp(-beta N_P)`; `exp(-beta N_P)<=rho_B<=exp(beta N_P)`; `rho_B>=exp(-6 beta n^2(n+1)^2)>=exp(-24 beta n^4)`; corrected inequalities `N_P<=24n^4` (equality iff `n=1`).
- **ERRATUM to seed:** `N_P<=24(n'+1)^4<=384n'^4` is not sharp at `n'=1`; exact `N_P(1)=24` vs `384` (factor 16), density constant improved from `768` to `24` (factor 32 at `n'=1`; exponent ratio `128n^2/(n+1)^2 in [32,128)`).
- **PROVED (finite-volume obstruction):** along dyadic scales `n'~1/a`, `rho_B>=exp(-24 beta n'^4)=exp(-O(beta a^{-4}))`, so `kappa=infinity`; bounded-action positivity alone cannot give a finite-`kappa` density floor.
- **OPEN (actual 4D SU(2) Wilson):** actual RG density/operator-representative floor, `(I1)`/weighted floor, extended OPE and exact coincident subtraction, `(I2)`, Ward/F3, scalar/frame reconstruction, mass gap, Clay problem. No actual-Wilson theorem is claimed.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
