# Closed all-degree-2 support-growth theorem and repair of the degree-2 multi-sheet tail bound

**Scope.** Fixed-coupling 4D SU(2) strong-coupling sheet/polymer combinatorics in `Z^4` and exact rational Bessel arithmetic at `beta = 539/1000` (with informational values at `0.556` and `0.55615`). The result repairs the embedded all-degree-2 sector of the strong-coupling multi-sheet polymer tail. It does not close the full strong-coupling profile certificate (the seam/mixed-sheet all-order tail and finite-shell completeness remain open), does not change the conditional fixed-coupling lattice-gap box at `beta = 0.55615`, and proves nothing about actual 4D SU(2) Wilson weak coupling, mass gap, crossover `2.2`, continuum or Clay.

## Result

### Theorem 1 (closed all-degree-2 support growth; proved for all `n`)

Let `ell_0` be a fixed lattice link of `Z^4`. For `n >= 1`, let `N_n` be the number of connected **closed all-degree-2** plaquette supports of size `n` through `ell_0`, meaning finite sets `F` of `n` unit plaquettes such that:
- `F` is connected (any two plaquettes joined by a chain of plaquettes sharing a lattice link);
- every lattice link is contained in either `0` or exactly `2` plaquettes of `F`;
- at least one plaquette of `F` contains `ell_0`.

Then
```
N_n <= 6 * 5^{n-1}      for every n >= 1.
```

**Proof (injective canonical boundary-link completion).** For a plaquette set `S`, call a link a *boundary link* of `S` if it is contained in exactly one plaquette of `S`. Let `F` be a connected closed all-degree-2 support of size `n` through `ell_0`.

1. *Root.* Exactly two plaquettes of `F` contain `ell_0`; let `p_1` be the lexicographically least of them and `S_1 = {p_1}`. Across all `F` there are at most 6 choices for `p_1` (a link lies in exactly 6 plaquettes of `Z^4`: 3 perpendicular axes times 2 sides).
2. *Completion step.* Suppose `S_t = {p_1,...,p_t}` is a proper subset of `F`. By connectedness of `F`, some plaquette of `F \ S_t` shares a link with `S_t`; that shared link lies in exactly one plaquette of `S_t`, so `S_t` has a boundary link. Let `e_t` be the lexicographically least boundary link of `S_t`. Since `e_t` is contained in a plaquette of `S_t ⊆ F`, it is contained in exactly two plaquettes of `F`; one lies in `S_t`, and the other is a plaquette `p_{t+1} ∈ F \ S_t`. Set `S_{t+1} = S_t ∪ {p_{t+1}}`.
3. *Termination.* Every step adds a distinct element of `F`, so the process cannot run past `n` steps. It cannot stop at a proper subset `S_t ⊊ F`, because a set with no boundary link has all link incidences `0` or `2` inside itself, hence shares no link with `F \ S_t`, contradicting connectedness of `F`. Thus `F` produces a sequence `(p_1,...,p_n)` with set of entries `F`.
4. *Count.* The sequence determines `F` as a set, so the map is injective. Given `S_t`, the link `e_t` is determined and lies in 6 plaquettes of `Z^4`; one is the already present incident plaquette in `S_t`, leaving at most 5 choices for `p_{t+1}`. The number of sequences is therefore at most `6 * 5^{n-1}`. ∎

The all-degree-2 condition is used exactly where the boundary link of the current subset needs a unique second final plaquette. The bound is valid for every `n`, not only finite orders.

### Exact small-`n` census and the unrestricted counterexample

An independent pure-stdlib exhaustive canonical boundary-link DFS through size `6` (`21,604` states, `22,340` branches) gives:
- `N_1 = N_2 = N_3 = N_4 = N_5 = 0`;
- `N_6 = 12` (the twelve unit 3-cube boundaries through the fixed link);
- all `12` supports map to `12` distinct canonical sequences of length `6` (`12 <= 6*5^5 = 18750`).

For unrestricted connected plaquette supports the count `6*5^{n-1}` is false already at `n = 2`: a fixed root plaquette has `4` links, each link lies in `6` plaquettes, hence `4*5 = 20` second plaquettes per root; through the fixed link the number of unordered connected pairs is `6*20 - C(6,2) = 120 - 15 = 105 > 30`. Thus the earlier refutation of the unrestricted statement stands, while Theorem 1 supplies the valid bound for the closed all-degree-2 class actually used by the degree-2 sector.

### Repair of the degree-2 weighted-tail majorant `B_deg2`

In the all-degree-2 sector every link weight forces a common sheet number `k` on all plaquettes of a connected support, and for a support with `n` plaquettes the summed activity is at most
`4 * h_k^n`, where `h_k = rho(k) * (2^k/(k+1))^2` and `rho(k) = (k+1) (I_{k+1}/I_1) (2k-1)!!/(k! 2^k)`.
Using Theorem 1 in place of the false unrestricted count, the per-link embedded degree-2 multi-sheet activity is bounded by
```
B_deg2(beta) <= (24/5) * sum_{k>=2} (5 h_k)^6 / (1 - 5 h_k),      provided 5 h_k < 1,
```
because `4 * sum_{n>=6} 6*5^{n-1} h^n = (24/5) (5h)^6/(1 - 5h)`.

Exact `Fraction` Bessel enclosures (28 Taylor terms; positive-term lower bounds and geometric upper bounds) with a rigorous `k >= 25` tail certify at `beta = 539/1000`:
- `sum_{k=2}^{24} h_k <= 0.028462241012315`;
- `5 * sum h_k <= 0.142311205061575 < 1`;
- `B_deg2 <= 1.5388121061415750e-5` (`< 154/10^7 = 1.54e-5`; `< (4.29354e-4)/27`, ratio `27.9017` to the quoted `0.539` certificate margin `4.29354e-4`);
- tail `k >= 25` contribution `<= 2.808e-148`.

Informational exact bounds: `B_deg2(0.556) <= 2.2374363045e-5`, `B_deg2(0.55615) <= 2.2447251381e-5`. These are per-link embedded-tail majorants; they are not subtracted directly from the `R_n11`-corrected `0.55615` margin `1.00931e-6`. The load-bearing use of `B_deg2` is the `0.539/1000` certificate.

## What remains open

- The full `0.539-0.5402` parity-profile certificate still needs the degree-aware weighted seam/mixed-sheet all-order tail and finite-shell completeness.
- The conditional fixed-coupling lattice-gap certificate at `beta = 0.55615` (total `0.014998990690`, margin `1.00931e-6`, `T_0 = 11608`, lattice gap `>= 5.8356204651e-5`) remains conditional on its named finite-shell inputs and the weighted multi-sheet tail lemma; this report does not alter it.
- Actual 4D SU(2) Wilson weak-coupling/existence, mass gap, crossover `2.2`, continuum and Clay remain open.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
