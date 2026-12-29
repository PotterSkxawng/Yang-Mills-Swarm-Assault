# Exact Kill-Test Normal Form and Moving Principal-Box Class-Straddle for the 4D SU(2) Wilson Transfer Trace

## Summary

Consider the normalized positive transfer operator `R_{N,s}` of 4D SU(2) lattice Wilson gauge theory on the moving principal boxes `L_N=2T_N`, `T_N=floor(Ns)`, at inverse couplings `beta_N -> infinity` along an asymptotic-freedom tuning `ell(beta_N)=log N+C(h)+o(1)`. Let `1=r_0>=r_1>=...>=0` be its eigenvalues, `theta_N(s)=sum_{j>=1} r_j^{T_N}`, `X_N(s)=log Tr R_{N,s}^{T_N}=log(1+theta_N(s))`, and
```
c := 1/8192,      delta := e^c - 1,      a_* := log(1/delta).
```
The principal-box trace atom is `exists s>0 exists N0 forall N>=N0: X_N(s)<=c`. This note delivers the exact kill-test normal form for this atom, a new moving-box class-straddle theorem for the two-sided spectral class `mI<=K<=MI`, certified kill-boundary constants, and exact abstract separators showing the quantifier content of a violating sequence:

1. **Exact kill-test normal form.** For a fixed tuning `beta_N`, the closure branch is
   `exists s>0 exists N0 forall N>=N0: X_N(s)<=c` `<=>` `theta_N(s)<=delta` eventually `<=>` `q_{T,N}(s)-log M_eff,N(s)>=a_*` eventually. Its exact negation (the violating-sequence branch) is
   `forall s>0 forall N0 exists N>=N0: X_N(s)>c` `<=>` `theta_N(s)>delta` infinitely often at **every** slope `s>0`. A fixed-slope eventual ceiling at one slope does **not** kill the atom, and a violating sequence can exist with no fixed-slope eventual ceiling anywhere. Both strict separations are realised by explicit abstract normalized positive two-level transfer spectra (not actual Wilson operators).
2. **Moving principal-box class-straddle theorem (`PROVED`, finite-box operator algebra + lattice loop counting).** On every principal box `L=2T`, `T>=2` (`P=24T^3` links/plaquettes), the second-largest link-diagonal eigenvalue satisfies `d_1=d_0 r_1(beta)^4` with multiplicity at least `P=24T^3` (the `P` distinct unit-plaquette loop states). In the two-sided class `mI<=K<=MI` (`m=e^{-beta P}`, `M=e^{beta P}`):
   - the exact class infimum is attained at `K_*=mI+(M-m)P_0` and is `<c` on every principal box `T>=2`, every `beta>0`;
   - the explicit gauge-invariant operator `K'=mP_0+M(I-P_0)` belongs to the class, and whenever `r_1(beta)^4>e^{-2 beta P}` one has `lambda_max(T_{D,K'})=M d_1` and
     `X_T(K') >= log(mult(d_1)) >= log(24T^3) > c`.
   The condition holds for all `beta>=1, T>=2` (at `beta=1`, `r_1(1)^4=0.0033284851... > e^{-384}=1.7e-167`; `r_1` is increasing for `beta>=1`), hence at every moving principal box along any admissible tuning and every slope `s>0` eventually. Therefore
   `class inf < c < log(24 T_N^3) <= class sup`: any argument using only the two-sided class and the spectrum of `D` can prove neither `X<=c` nor `X>c` at the moving principal boxes. Both `K_*` and `K'` are spectral projections, not the actual multiplication `K=prod_p exp(beta cos theta_p)`.
3. **Certified kill-boundary constants (exact rational interval arithmetic, no floating point in assertions).** `c=1/8192`, `delta=e^c-1 in [1.2207776338377108e-4, 1.2207776338377108e-4]`; `r_1(1)=0.240193723870...`. At `L=1, beta=1`, the low-sector sum `Q_T=3r^T+6r^{2T}+5r^{3T}` is strictly decreasing and exceeds `delta` exactly for `T in {1,...,7}`: `Q_7=1.383862e-4=1.1336 delta>delta`, `Q_8=3.323718e-5=0.2723 delta<delta`. Thus the `K=mI` class witness (`X_T=log(1+Q_T)`) certifies `X_T>c` for `T=2,...,7` (and `T=1`) but fails for every `T>=8`; at the principal box `L=4,T=2,beta=1`, `K=mI` gives `X_2>=log(1+192 r_1^8)>c` (`192 r_1^8=2.127132e-3=17.42 delta`), while the uniform moving-box witness is `K'`, which gives `X_T>=log 3` at `L=1,beta=1` for all `T>=1` and `X_T>=log(24T^3)` at principal boxes `T>=2,beta>=1`.
4. **Corrected class constants.** With the corrected single-link trace weights `(n+1)^2`, at `beta=1`: `S_1=2.4048819255`, `S_2=1.2450006941`, `S_3=1.0559749992`, and `A_2=e^{-12}(S_2^3-1)=5.7127925046e-6=0.046796 delta`, `A_3=e^{-18}(S_3^3-1)=2.7033211024e-9=2.2144e-5 delta`, both far below `delta`. The earlier `(2n+1)^2` values `A_2=1.713115e-5`, `A_3=6.526208e-9` are rejected. A two-link principal-aspect `T=1` anchor at `beta=1/25` is recomputed as `12 r_1^2 e^{-48 beta}=1.759049006e-4=1.4409 delta>delta` (a fixed `T=1` box, outside the moving sequence).
5. **Kill-test verdict and exact failing lemma (`OPEN`).** Neither kill branch is met by existing results. The exact minimal missing actual-Wilson input is the uniform shell/edge bound
   `(FL_shell) exists s>0 exists N0 forall N>=N0: m_{1,N}(s)+s_N int_0^inf e^{-s_N u}G_N(s,u)du <= e^{-(q_{T,N}(s)-a_*)}`,
   equivalently the closure branch `exists s>0 exists N0 forall N>=N0: X_N(s)<=c`. Fixed-slice ceilings, the `T=1` principal-aspect box, and off-tuning weak-coupling passes do not decide the moving tuned atom, and the class witnesses `K_*`, `K'` are not actual Wilson multiplication operators.

## Scope and what is not claimed

- The finite-box operator algebra, loop-counting lemma, class-straddle theorem, and exact rational constant certificates are rigorous finite-dimensional statements. The two-level separators are abstract positive-transfer spectra and are explicitly labelled as such; they prove logical facts about quantifiers, not Yang-Mills physics.
- No actual 4D SU(2) Wilson moving-box proof or counterexample is claimed: the actual-Wilson trace atom `exists s>0 exists N0 forall N>=N0: X_N(s)<=c`, Smith `E`, continuum existence/UV-OS, uniqueness, mass gap, `(H2)`, `(H1)`, `BP_loc`, and the Clay problem remain **open**.
- All interval enclosures use exact rational arithmetic (positive Taylor/geometric-tail series for exponentials and Bessel functions). Corruption controls reject the withdrawn `(2n+1)^2` weights, false `Q_8>delta`, false `Q_7<delta`, the claim that the `e^{-2 beta P}` condition is vacuous, and stale class constants.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
