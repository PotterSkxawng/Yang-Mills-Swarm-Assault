# Exact Extension of the Stokes-Prefactor Sign Classification to Order 36 and the P_14 Reduction

## Integrator card

- **Exact claims / labels:**
  1. `PROVED` (exact rational algebra; independent from-definitions recomputation): a fresh pure-stdlib exact `Fraction` Borel-log-jet engine reproduces all 25 published corrected connected-odd cost<=18 coefficients `Q_0..Q_24` exactly and extends the jet to `Q_25..Q_36`, all nonzero. With `s_r=(-1)^r r! Q_r/2^r` and `P_N(x)=sum_{r=0}^N s_r x^r`, `x=1/beta`, exact arithmetic gives `sgn(Q_r)=(-1)^(r+1)` and `s_r<0` for all `15<=r<=36`; for each of the 23 monomials the row contribution to `Q_r` has sign `(-1)^(r+1)` for all `27<=r<=36` (last wrong-sign row order is 25).
  2. `PROVED` (exact Sturm certificate and high-order negativity): `P_14` is squarefree with exact rational Sturm positive-root count `0` and `P_14(0)<0`, hence `P_14(x)<0` for every `x>0`. Since `P_N=P_14+sum_{r=15}^N s_r x^r` and every `s_r<0` for `15<=r<=36`, it follows unconditionally that `P_N(x)<0` for every `x>0` and every `N=15,16,...,36`; exact positive-root count is `0` for all these truncations. No `r>=15` with `s_r>0` exists through 36.
  3. `PROVED-CONDITIONAL` (all-order reduction): if `s_r<0` for all `r>=15`, then `P_N(x)<0` for every `x>0` and every `N>=15`. The finite part `P_14<0` is unconditional; the sole missing hypothesis is the all-`r>=15` scalar sign lemma.
  4. `COUNTEREXAMPLE` (inherited sharp boundary, reproduced): `P_13` has exactly one positive root (Sturm count 1), `P_13(1)>0`, while `P_14(1)<0`; finite-order Stokes truncations at odd `N=1,3,5,7,9,11,13` do not preserve the sign of `C_log<0` for all `beta>0`, while all `N=15..36` do.
  5. `PROVED` scope: exact finite rational Borel algebra for the one-step `b=2` coarse-plaquette activity on the finite `8^4` lattice, conditional only on the published 23-monomial cost<=18 amplitude ledger. Not an actual 4D SU(2) Wilson theorem; actual-Wilson existence, mass gap, `(H2)`, `O4c`, Wall-II, all-order resummation/Stokes cancellation above `t=2`, and the all-`r` sign remain `OPEN`.
- **Constants:** `Q_0=-38,000,400`; `Q_15=9,970,039,537,496,693,347,219/9,673,340,092,416,000>0`; new `Q_25=578340386328636510905464443878283450457/218898028105706503564532121600000`; `Q_36=-18496970129716389823615753581354182135680722396263904047877953/5738749882276979730161992175720542175642202931200000000`; `P_14` Sturm count `0`; `P_13` Sturm count `1`.
- **One-line summary:** An independent exact recomputation extends the corrected cost<=18 Borel jet through `u^36 log u` and proves, by an exact `P_14` Sturm certificate plus exact coefficient signs, that every truncated Stokes prefactor `P_N` stays negative for all `beta>0` and every `N=15..36`, reducing all-order negativity to the single sign hypothesis `s_r<0` for all `r>=15`.

## Method and result

Using `z=1/beta`, `u=1-t/2`, `B E(t)=sum_r (Q_r/pi) u^r log u + analytic`, `S_nu(z)=sum_k b_k^(nu) z^k`, `b_k^(nu)=(nu+1/2)_k(1/2-nu)_k/(k! 2^k)`, `Q_N(S_nu)=(-1)^(nu+1)(nu+1/2)_N(1/2-nu)_N/(N!)^2`, `rho_{n/2}=(n+1)S_{n+1}/S_1`, and `Q_N^{fg}=(1/N!) sum_{n+m=N} (-1)^m 2^m n! (Q_n^f a_m^g+Q_n^g a_m^f)`, the check script recomputes `Q_0..Q_36` exactly from the 23-monomial ledger. All 25 published values `Q_0..Q_24` match; the exact new values `Q_25..Q_36` are recorded in the check log.

For `s_r=(-1)^r r! Q_r/2^r`, the exact signs are `sgn(Q_r)=(-1)^(r+1)` and `s_r<0` for `15<=r<=36`; all 23 individual monomial rows have sign `(-1)^(r+1)` for `27<=r<=36`. The rational Sturm chain of `P_14` has zero positive roots and `P_14(0)=s_0=-38,000,400<0`, so `P_14<0` on `(0,infinity)`. Adding strictly negative tail terms gives `P_N<0` on `(0,infinity)` for every `N=15..36`; conditionally it gives the same for all `N>=15` under the single sign lemma `s_r<0` for all `r>=15`.

## Reproducibility

Pure Python 3 standard library (`fractions`, `math`, `sys`), exact `Fraction`/integer arithmetic, deterministic, no files read, no network. Corruption controls (sign-flipped `Q_25`, tampered `P_14(0)`, dropped cost-18 monomial, reversed multiplication order) are included and behave as expected. The 23-monomial amplitude ledger is inherited from published seed enumeration.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
