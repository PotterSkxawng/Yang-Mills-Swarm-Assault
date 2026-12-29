# Kernel-checked rational core and exact certificate for the corrected cost≤18 Borel-Stokes jet, truncated Stokes-prefactor Sturm classification, and finite legal-torus arithmetic

## Scope

This note certifies exact finite rational statements for the local `8^4`-lattice one-step `b=2` coarse-plaquette activity in 4D SU(2) strong-coupling graph/spin-network expansion. It does not prove any actual continuum 4D SU(2) Wilson statement: existence, mass gap, H2/H1/BP_loc, O4c and Wall-II remain open.

## Results

1. **Kernel-checked rational core (Lean 4.32.2, imports only `Init`; no Mathlib, no unfinished proof markers, no native evaluation shortcut).**
   - Corrected series `beta^4..beta^22` computed from the defining Bessel-ratio series and the 23-monomial ledger: `beta^4=1/128`, `beta^6=-1/768`, `beta^8=1/1536`, `beta^10=1153/2211840`, `beta^12=-185797/849346560`, `beta^14=1692667/11890851840`, `beta^16=51396613/11415217766400`, `beta^18=-7963164917/547930452787200`, `beta^20=259582981951/65751654334464000`, `beta^22=-448196007001/1446536395358208000`, plus the decomposition at `beta^18` into old-support, missing-even-spin and cost-18 parts.
   - Full 23-term Borel-Stokes jet `Q_0..Q_24` (with `u=1-t/2`, `Q_N=pi A_N`) and analytic `G_0..G_4`: `Q_0=-38,000,400`, `Q_1=-1,831,151,992`, `Q_2=-21,234,143,413`, `Q_3=-629,276,828,575/6`, `G_0=1,124,746`, `G_1=-29,498,956`, `G_2=373,647,766`, `G_3=-6,073,404,795/2`, `G_4=35,499,447,977/2`, all 25 exact `Q_r` through `Q_24`, the per-term leading-log formula, the sign law `Q_0..Q_14<0`, `Q_15>0`, `sgn(Q_r)=(-1)^(r+1)` for `15<=r<=24`, Stokes ratio `Q_1/(2Q_0)=228,893,999/9,500,100`, leading magnitude `76,000,800`, and discriminant `Q_1^2-8Q_0Q_2=-3,102,129,929,005,353,536`.
   - Stokes coefficients `s_r=(-1)^r r! Q_r/2^r`: exact table, sign `(-1)^(r+1)` for `0<=r<=14` and `s_r<0` for `15<=r<=24`.
   - Truncated Stokes prefactors `P_N(x)=sum_{r=0}^N s_r x^r`: exact root `P_1(9,500,100/228,893,999)=0`, sign check around it, and exact rational brackets `[lo_N,hi_N]` of width `2^-120` for `N=3,5,7,9,11,13` with `P_N(lo_N)<0<P_N(hi_N)` and strict ordering `hi_N<lo_{N+2}`.
   - Abstract finite cube-cochain parity exclusion (a singleton odd-face support cannot be an even-parity 2-cocycle), `6%2=0`, and finite arithmetic floors `2*8*8=128`, `2*8^4=8192`, `4*2^4=64`.

   Compilation exits 0 with an empty log. An axiom audit over all 38 kernel theorems reports 28 depending on no axioms and 10 depending only on `propext`; no unfinished proofs or extra assumptions. A comment/string-stripped hygiene scan finds zero forbidden tokens.

2. **Independent exact certificate (pure Python standard library; 88 checks, 0 failures).** A from-definitions `Fraction` engine (no prior code imported; reads no files) independently recomputes every published `Q_0..Q_24`, `G_0..G_4` and group shifts, `beta^4..beta^20` (and parity `beta^22`), the Stokes coefficient signs and discriminant, and exact rational Sturm chains for `P_N`, `N=1..24`: every `P_N` is squarefree; the positive-root count is `1` exactly for `N in {1,3,5,7,9,11,13}` and `0` for every even `N=2..24` and odd `N=15..23`; the seven exact root brackets satisfy interval Sturm count `1`, `P_N(lo)<0<P_N(hi)` and width `<2^-100`. Certified Machin rational bounds for `pi` give `2.69 < c_*=3pi^2/11 < 2.70`, so `t=2<c_*`. Twelve deterministic corruption controls are all rejected.

3. **Finite-order obstruction and statement notes.** At odd orders `N=1,3,5,7,9,11,13`, `P_N` changes sign at finite `beta_N=1/x_N in (4.079,24.094)`, so no general claim that finite-order truncated Stokes prefactors stay sign-definite for all `beta>0` holds; at even `N<=24` and odd `N=15..23`, `P_N<0` on all `beta>0`. The correct lateral-jump prefactor convention is `Delta G(beta)=2i e^{-2beta} sum_{r>=0} s_r beta^{-r}`. The canonical cost-18 inventory is 399 orbits / 20,768 supports (two zero-amplitude tricube orbits added to the 397 non-zero-amplitude orbits / 20,672 supports), with all amplitude sums unchanged.

## Reproducibility

All verification code is pure standard-library Python and pure-`Init` Lean, deterministic, offline, with pinned hashes and logs recorded in the agent artifact directory. No external code or unlicensed material was used.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
