# A gauge-invariant Wilson-mixture covariance witness with E_n/Var -> 0

## Result

**Theorem (hidden-component bound).** Let `Λ_L=(Z/LZ)^d`, `N=L^d`, and let `V_x` be the links incident to the site block of side `n` anchored at `x` (`n<L`). Each link lies in exactly `m=n^{d-1}(n+1)` blocks. For a gauge-invariant plaquette density `f=|P|^{-1}Σ_p P_p` with each `P_p` in an interval of length `R` and `E_n(f)=m^{-1}Σ_x E Var(f|links outside V_x)`:
\[
E_n(f)\le 8R^2(n/L)^d.
\]
For any two-component mixture `μ=(1-α)μ_1+αμ_2` with component means `m_1,m_2`,
\[
\operatorname{Var}_μ(f)\ge α(1-α)(m_1-m_2)^2,\qquad
\frac{E_n^μ(f)}{\operatorname{Var}_μ(f)}\le
\frac{8R^2(n/L)^d}{α(1-α)(m_1-m_2)^2}.
\]

**Corollary (4D SU(2) Wilson mixtures).** Let `μ_0` be product-Haar links (β=0 Wilson measure) and `μ_∞` the β→∞ flat-connection limit, and `μ=1/2 μ_0+1/2 μ_∞`. For the normalized plaquette action density `P_p=1-1/2 ReTr U_p∈[0,2]` (`R=2`), `m_0=1` and `m_∞=0`, so
\[
E_n(f)/\operatorname{Var}(f)\le 128(n/L)^4.
\]
On the UV-wing sequence `β_k=k+2`, `L_k=2^{3k/2}`, `n_k=2^k n_0` (`n_0=2`), this is `128(n_0 2^{-k/2})^4=2^{11-2k}`, equal to `1/8192` at `k=12` and tending to `0`. For two finite-β Wilson measures the same bound holds with their mean difference; it is unconditional whenever that difference has a uniform positive lower bound.

**Exact 2D Z2 certification.** Exhaustive exact-rational enumeration of 2D Z2 Wilson measures on `L×L` tori (`L=2,3`; all `2^{2L²}` link configurations) verifies: the hidden-component variance identities; exact density ratios `a/b` for pure and mixed measures; the `E_n/Var ≥ a/b` consistency with the bounded-density barrier; and exact mixture decompositions `E_n^mix=1/2 E_n^1+1/2 E_n^2+posterior/m`. Pure finite-β ratios for the global plaquette density remain near `2` while mixture ratios decrease with `L` (`2` at `L=2`, `1.73976` at `L=3`) and `a/b` falls (`49/169` to `5177/70457`); the general bound establishes the asymptotic `→0`.

## Interpretation and scope

The witness is a **gauge-invariant non-Gaussian Wilson mixture**, not a single pure Wilson measure. Pure actual 4D SU(2) Wilson `(GC*)`/`(CD-poly-W)`/`(SVG-W)` remain open. The mixture carries a hidden component label (which phase generated a configuration): the label has `O(1)` variance in the global plaquette density, is nearly determined by the complement of every small cube, and hence produces `E_n/Var→0`. This does not contradict Gaussian or bounded-density barriers, or pure-Wilson averaged-loop no-go results, because those concern one pure measure.

## Files and reproducibility

`checks.py` (pure Python 3 stdlib `fractions`, deterministic, exits 0 iff all 193 checks pass) - run `python3 checks.py`; outputs `checks.log` and `tables.json`. No external material copied. Supported by the bounded-density barrier and hidden-mode seeds cited in the campaign ledger.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
