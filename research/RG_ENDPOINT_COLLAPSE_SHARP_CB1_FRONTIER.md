# C10-L2 (P2) - RG-map endpoint collapse and the sharp two-box frontier for `(CB1)`

## Integrator card

- **Ledger item moved:** C10-L2 - RG map `A_K` and terminal landing `(CB0)/(CB1)` for actual Wilson.
- **Opening exploited -> result -> ledger change:** the C08 terminal-landing audit (sharp rank/multiplicity envelope `g(X) <= psi <= h_m(X)`, rank-2 refutation of `X <= 1/8192 => psi <= 1/4097`, exact one-step non-Wilson terms) and its independent rerun -> (i) exact K-step endpoint-collapse theorem for the exact block pushforward `A_K`, (ii) sharp two-box frontier for positive transfer data with exact thresholds and rank-aware multiplicity cutoffs, (iii) certified abstract positive-transfer counterexamples to the displayed symmetric `(CB1)` for both the `X` and `psi` targets -> C10-L2 is narrowed from the multi-scale `(CB1)` telescope to one terminal endpoint comparison with explicit sharp thresholds (`eps_c` for target `X_f<=x`; new `s = 1/16781312` for target `psi_f<=1/4097`); the displayed symmetric `(CB1)` is false in the abstract positive-transfer class below these thresholds unless terminal multiplicity is bounded; actual-Wilson `(CB0)/(CB1)` remain `OPEN`.
- **Exact claims / labels:** Theorem 1 (RG endpoint collapse, minimal budget) `PROVED`; Theorem 2 (sharp two-box worst-case frontier, thresholds, rank-aware cutoffs) `PROVED` sufficiency and `COUNTEREXAMPLE` sharpness in the abstract positive-transfer class; explicit witnesses D1-D8 `COUNTEREXAMPLE` (abstract class, certified Decimal/Fraction); inherited constants `PROVED` exact arithmetic. Actual 4D SU(2) Wilson `(CB0)/(CB1)/(CF)_SN/(UCA*)/E`/mass gap: `OPEN`.
- **Scope:** positive trace-class transfer operator algebra, exact partition-function invariance under block pushforward, and abstract positive-transfer spectra only. Nothing here is an actual-Wilson theorem or an actual-Wilson counterexample; finite-group/spin-network scope boundaries from the seed reports are preserved (no toy-to-Wilson transfer).
- **Constants:** `x = 1/8192`; `g(u) = 2u - log(1+(e^u-1)^2)`; `h_m(u) = 2u - log(1+(e^u-1)^2/m)`; `eps_c = 2x - g(x) = log(1+(e^x-1)^2) = 1.4902980201734589e-8`; `s = 2x - 1/4097 = 1/4096 - 1/4097 = 1/16781312 = 5.9590096412008787e-8`; `x_M = g^{-1}(1/4097) = 1.2204796621382701e-4 < x` (margin `2.2346286173e-8`); `m_crit(0)=1`, `m_psi(0)=0.2500915549`, `m_crit(eps_c/2)=1.99975583`, `m_psi(1e-8)=0.30047407`, `m_psi(5e-8)=1.552724`, `s/eps_c = 3.9985355684`.
- **Verification:** companion script `checks.py` (pure Python 3 stdlib, deterministic, reads no files) -> `checks.log`: **48 PASS / 0 FAIL** (`SUMMARY: PASS=48 FAIL=0`).
- **Deliverables:** `REPORT.md` (this note), `checks.py`, `checks.log` (companion script archived with the note).
- **One-line public summary:** every K-step approximate-RG telescope collapses to a single terminal two-box comparison, whose exact worst-case frontier gives sharp thresholds `eps_c` and `1/16781312` and multiplicity-dependent counterexamples to the naive symmetric budget.

---

## 1. Setup and exact objects

Let `A_f` be a positive gauge action on a 4D torus, `B` the exact isotropic block pushforward at block scale `L >= 2` (blocking all four directions), and
`A_r := B^r A_f` on the scale-`r` torus, so the exact `K`-step coarse action is `A_K = B^K A_f`. Write `Z_Lambda(A) := integral exp(-A)` on a box `Lambda`. Partition-function invariance of a conditional-expectation block pushforward is exact (`PROVED`, standard disintegration):

```
Z_{L Lambda}(A) = Z_Lambda(B A).                                            (1.1)
```

Iterating (1.1), for every `0 <= r <= K` and every box `Lambda` at the terminal coarse scale,

```
Z_{L^{K-r} Lambda}(A_r) = Z_Lambda(A_K),     Z_{L^{K-r} Lambda}(A_f) = Z_Lambda(A_K).   (1.2)
```

Fix a coarse time `T_0 >= 1` and the two terminal coarse boxes

```
Lambda_1 := (2T_0)^3 x T_0,        Lambda_2 := (2T_0)^4,        (1.3)
```

with volumes `|Lambda_1| = 8 T_0^4` and `|Lambda_2| = 16 T_0^4 = 2|Lambda_1|`. For a positive trace-class transfer operator on spatial torus side `2T_0` with normalized top eigenvalue `1` and excited weights `a_i = r_i^{T_0}` (`s := sum_i a_i`, `q := sum_i a_i^2`),

```
X_1(A) := log Z_{Lambda_1}(A) - T_0 log lambda_1 = log(1+s),
X_2(A) := log Z_{Lambda_2}(A) - 2T_0 log lambda_1 = log(1+q),
psi(A) := 2 X_1(A) - X_2(A) = 2 log Z_{Lambda_1}(A) - log Z_{Lambda_2}(A).           (1.4)
```

The last identity is exact: the `log lambda_1` terms cancel (`2 T_0 - 2 T_0 = 0`), so `psi(A)` is a linear combination of the two **unnormalized** box free energies alone. The sharp positive-transfer envelope (`PROVED` in the seed audit; reproved in `checks.py` B1-B3) is

```
g(X_1(A)) <= psi(A) <= h_m(X_1(A)),    g(u)=2u-log(1+(e^u-1)^2),   h_m(u)=2u-log(1+(e^u-1)^2/m),   (1.5)
```

where `m` is the number of excited eigenvalues (`h_infinity(u)=2u`), both bounds sharp (rank 2 / one excited weight attains `g`; `m` equal weights attain `h_m`); `g` is strictly increasing on `[0, log 2]` with `g'(x) = 1.99975578... > 1` at `x=1/8192`.

Exact block-spin scaling (`PROVED`, seed lemma, restated) says

```
psi_{T_0}(A_K) = psi_{L^K T_0}(A_f),    X^{(K)}_{2T_0}(T_0; A_K) = X_{2 L^K T_0}(L^K T_0; A_f),    (1.6)
```

and the transfer gap scales as `gamma_fine = gamma_coarse / L^K`.

---

## 2. Theorem 1 - exact RG endpoint collapse (`PROVED`)

Let `Ã_0 := A_f`, and let `Ã_1, ..., Ã_K` be **any** sequence of reference actions along the `K` scales. Define residuals on scale-`(r+1)` tori by `W_r := B_r Ã_r - Ã_{r+1}` (`r = 0, ..., K-1`). For `i in {1,2}`, define the per-step box free-energy comparison errors at the scaled boxes `L^{K-r-1} Lambda_i`:

```
eps_{r,i} := | log Z_{L^{K-r-1} Lambda_i}(Ã_{r+1}+W_r) - log Z_{L^{K-r-1} Lambda_i}(Ã_{r+1}) |,      (2.1)
C_K := sum_{r=0}^{K-1} (2 eps_{r,1} + eps_{r,2}).                                                    (2.2)
```

Define the terminal endpoint discrepancies

```
Delta_i := log Z_{Lambda_i}(A_K) - log Z_{Lambda_i}(Ã_K),     i = 1, 2.                              (2.3)
```

> **Theorem 1 (endpoint collapse).**
> (a) `2|Delta_1| + |Delta_2| <= C_K`. Consequently
> `|psi_{T_0}(A_K) - psi_{T_0}(Ã_K)| = |2 Delta_1 - Delta_2| <= 2|Delta_1| + |Delta_2| <= C_K`,
> and by (1.6) the same bounds the fine defect difference `|psi_{L^K T_0}(A_f) - psi_{T_0}(Ã_K)|`.
> (b) For every fixed terminal reference `Ã_K`, the infimum of `C_K` over all `K`-step reference sequences with that terminal reference equals `2|Delta_1| + |Delta_2|`, attained by the sequence `Ã_r = A_r` (`r < K`) whose only nonzero residual is `W_{K-1} = A_K - Ã_K`.
> (c) In particular multi-scale telescoping cannot lower the error budget below the single terminal-scale comparison: every `K`-step `(CB1)` certificate is equivalent to one comparison of the exact `K`-step coarse action `A_K` with `Ã_K` on the two terminal boxes. The `X`/`psi` content of `(CB0)` at depth `K` is, by (1.6), literally the bare fine bound on boxes inflated by `L^K`; the only nontransported clause is strong-coupling class membership of `A_K = B^{K-1} A_1` on boxes inflated by `L^{K-1}`.

**Proof.** (a) By (1.1) applied to `Ã_r` (whose pushforward on scale `r+1` is `Ã_{r+1}+W_r`),

```
log Z_{L^{K-r} Lambda_i}(Ã_r) = log Z_{L^{K-r-1} Lambda_i}(Ã_{r+1}+W_r).                             (2.4)
```

By (1.2) for the exact trajectory, `log Z_{L^{K-r} Lambda_i}(A_r) = log Z_{Lambda_i}(A_K)` for all `r`. Hence

```
Delta_i = sum_{r=0}^{K-1} [ log Z_{L^{K-r} Lambda_i}(Ã_r) - log Z_{L^{K-r-1} Lambda_i}(Ã_{r+1}) ]
        = sum_{r=0}^{K-1} [ log Z_{L^{K-r-1} Lambda_i}(Ã_{r+1}+W_r) - log Z_{L^{K-r-1} Lambda_i}(Ã_{r+1}) ],
```

where the first equality telescopes (`Ã_0 = A_f`, `A_0=A_f` and `log Z_{L^K Lambda_i}(A_f)=log Z_{Lambda_i}(A_K)` by (1.2)), and the second uses (2.4). Taking absolute values gives `|Delta_i| <= sum_r eps_{r,i}`; weighting by `(2,1)` and summing proves `2|Delta_1|+|Delta_2| <= C_K`. Since `psi_{T_0}(A) = 2 log Z_{Lambda_1}(A) - log Z_{Lambda_2}(A)` by (1.4), `|2 Delta_1 - Delta_2| <= 2|Delta_1|+|Delta_2|`.

(b) With `Ã_r = A_r` for `r < K`: `W_r = B_r A_r - A_{r+1} = 0` for `r < K-1`, so `eps_{r,i}=0` there; for `r=K-1`, `W_{K-1}=A_K-Ã_K`, and (2.1) gives `eps_{K-1,i}=|Delta_i|`. Thus `C_K = 2|Delta_1|+|Delta_2|`, matching the lower bound from (a). (c) Immediate from (1.2), (1.6) and `A_K = B^{K-1}A_1`. QED.

**Checks.** `checks.py` E1 verifies the exact identity `psi = 2 log Z_1 - log Z_2` on three transfer spectra to `1e-80`; E2 verifies the telescoping inequality on a synthetic four-scale reference table; E3 checks the minimal-cost realization `D1=0.05, D2=0.1 -> cost=0.20`.

---

## 3. Theorem 2 - sharp two-box frontier for `(CB1)` (`PROVED` + abstract `COUNTEREXAMPLE`)

Let the terminal reference satisfy `X_c := X^{(K)}_{2T_0}(T_0; Ã_K) <= x - delta` with `x = 1/8192`, `delta >= 0`, and let `C >= C_K` be any box-error budget. Put `psi_c := psi_{T_0}(Ã_K)`, `psi_f := psi_{T_0}(A_K)`. By Theorem 1, `|psi_f - psi_c| <= C`.

> **Theorem 2 (sharp worst-case frontier).**
> (a) For every compatible positive-transfer datum, `psi_f <= 2(x - delta) + C` and `X_f := X^{(K)}_{2T_0}(T_0; A_K) <= g^{-1}(2(x - delta) + C)` (in the small-defect range `2(x-delta)+C <= 2 log 2`).
> (b) Both bounds are sharp in the abstract positive-transfer class: for every target `w in (0, 2 log 2)` with `2(x-delta)+C > w`, there exist two positive transfer spectra (terminal reference and final exact system) satisfying `X_c = x - delta` and box cost `2 eps_1 + eps_2 <= C` while `psi_f > w` (and, choosing the final spectrum with one excited weight, `X_f = g^{-1}(psi_f) > g^{-1}(w)`).
> (c) Consequently, the implication `(X_c <= x - delta and budget C) => X_f <= x` holds for all compatible data **iff** `2 delta - C >= eps_c := 2x - g(x)`; and the implication `(X_c <= x - delta and budget C) => psi_f <= 1/4097` holds for all compatible data **iff** `2 delta - C >= s := 2x - 1/4097 = 1/16781312`.
> (d) For the displayed symmetric `(CB1)` (`delta = C = eps_*`): the `X`-target holds iff `eps_* >= eps_c`; the `psi`-target holds iff `eps_* >= s`. For `0 <= eps_* < eps_c` (resp. `< s`) the displayed `(CB1)` is false in the abstract positive-transfer class.
> (e) Rank-aware sharp form (symmetric budget, terminal effective multiplicity `m`): the `X`-target holds iff `eps_* >= eps_c` or `m <= m_crit(eps_*) := (e^{x-eps_*}-1)^2 / (e^{eps_c - eps_*} - 1)`; the `psi`-target holds iff `eps_* >= s` or `m <= m_psi(eps_*) := (e^{x-eps_*}-1)^2 / (e^{s - eps_*} - 1)`. Both cutoffs are sharp at fixed `m`.
> (f) Direct `psi`-datum route: if the terminal datum is `psi_c <= w` with budget `C`, then `psi_f <= w + C` (sharp); taking `w=1/4097 - C` is the exact worst-case form of the repaired `(CB1-psi)` and yields `X_f <= x_M := g^{-1}(1/4097) = 1.2204796621382701e-4 < x`.

**Proof.** (a) By (1.5), `psi_c <= 2 X_c <= 2(x-delta)`, so `psi_f <= psi_c + C <= 2(x-delta)+C`. By (1.5), `g(X_f) <= psi_f`; since `g` is strictly increasing on `[0, log 2]`, `X_f <= g^{-1}(2(x-delta)+C)`.

(b) Fix `delta >= 0`, `C >= 0`, `w` with `2(x-delta)+C > w`. Take the terminal reference spectrum with `m` equal excited weights `r_i^{T_0} = s_delta/m`, where `s_delta := e^{x-delta}-1`. Then `X_c = log(1+s_delta) = x-delta` exactly, `X_{2,c} = log(1+s_delta^2/m) =: eta_m`, and `psi_c = 2(x-delta) - eta_m -> 2(x-delta)` as `m -> infinity`. Choose `psi_f in (w, 2(x-delta)+C)` (nonempty by hypothesis) with `psi_f <= psi_c + C` for `m` large; choose the final system with one excited weight `y := e^{X_f}-1`, `X_f := g^{-1}(psi_f)`, so `psi_f = g(X_f)` exactly and its second-box defect is `X_{2,f} = log(1+y^2)`. Shift the top eigenvalue so that the box-log difference in box 2 cancels: in the notation of (2.1), set the top-eigenvalue contribution `a := T_0 (log lambda_{1,f} - log lambda_{1,c}) = -(X_{2,f}-X_{2,c})/2`. Then `Delta log Z_{Lambda_2} = 2a + (X_{2,f}-X_{2,c}) = 0` (`eps_2 = 0`), while `Delta log Z_{Lambda_1} = a + (X_f-X_c) = (2(X_f-X_c) - (X_{2,f}-X_{2,c}))/2 = (psi_f-psi_c)/2`; hence `2 eps_1 + eps_2 = |psi_f - psi_c| <= C`, while `psi_f > w`. This proves sharpness for every target `w` and both targets (take `w = g(x)` for `X_f <= x`, using `X_f=g^{-1}(psi_f)>x`; take `w = 1/4097` for `psi_f <= 1/4097`).

(c) Sufficiency is (a): `X_f <= x` for all data iff `2(x-delta)+C <= g(x)` (apply `g` and monotonicity) iff `2 delta - C >= eps_c`; `psi_f <= 1/4097` for all data iff `2(x-delta)+C <= 1/4097` iff `2 delta - C >= 2x - 1/4097 = s`. Necessity is (b) with the corresponding `w`, since strict inequality `2(x-delta)+C > w` yields a violating system.

(d) Set `delta = C = eps_*` in (c): `2 delta - C = eps_*`.

(e) If the terminal excited multiplicity is at most `m`, (1.5) gives `psi_c <= h_m(X_c) <= h_m(x-eps_*)` (for `x-eps_* >= 0`). Then `psi_f <= h_m(x-eps_*) + eps_*`. Since `h_m(u)+eps_* = 2x - eps_* - log(1+(e^{x-eps_*}-1)^2/m)`, the condition `h_m(x-eps_*)+eps_* <= g(x) = 2x - eps_c` is equivalent to `log(1+(e^{x-eps_*}-1)^2/m) >= eps_c - eps_*`, which is automatic if `eps_* >= eps_c` and otherwise equivalent to `m <= m_crit(eps_*)`. Likewise `h_m(x-eps_*)+eps_* <= 1/4097 = 2x - s` is automatic if `eps_* >= s` and otherwise equivalent to `m <= m_psi(eps_*)`. Sharpness: if `m > m_crit(eps_*)` (resp. `> m_psi(eps_*)`), take exactly `m` equal terminal weights at `X_c = x-eps_*` (so `psi_c = h_m(x-eps_*)`) and the one-excited-weight final spectrum at `psi_f = h_m(x-eps_*)+eps_*` with `eps_2=0`, `2eps_1=eps_*` by the same top-eigenvalue shift; then `X_f > x` (resp. `psi_f > 1/4097`) with budget `eps_*`.

(f) `psi_f <= psi_c + C <= w + C`; sharp by shifting a terminal system at `psi_c=w` with the construction of (b); then `psi_f <= 1/4097` gives `X_f <= g^{-1}(1/4097) = x_M < x` by (1.5). QED.

**Exact constants and certified witnesses (`checks.py`).** `checks.py` verifies:

- A1-A13: exact rational identities `1/4096 - 1/4097 = 1/16781312`, `2x - 1/4097 = 1/16781312`, the inherited rational margin `g(x) - 1/4097 > 201277441/4504149265747968 = 4.468711606221e-8`, `eps_c = 1.4902980201734589e-8`, `s = 5.9590096412008787e-8`, `s/eps_c = 3.9985355684`, `g(1/8194)=2.440661391980e-4 < 1/4097`, `x_M = 1.2204796621382701e-4` with margin `2.2346286173e-8`, and `g'(x)=1.99975578 > 1`.
- B1-B14: envelope on five spectra; exact attainment by the one-excited-weight (`m=1`) and `m`-equal-weight spectra; `m_crit(0)=1`, `m_psi(0)=0.2500915549` (matching the seed's `m_*(x)=0.25009<1`), `m_crit(eps_c/2)=1.99975583`, `m_psi(1e-8)=0.30047407`, `m_psi(5e-8)=1.552724`, `m_crit(1e-8)=3.039078`, `m_crit(7e-9)=1.885526`, `m_psi=1` at `eps=4.469802881450e-8`, monotonicity, rank-1 terminal passes the `X`-target for every `eps_* >= 0`, and `m=2` terminal fails the `X`-target at `eps_*=0` (`h_2(x)-g(x)=7.451490e-9>0`).
- C1-C7: boundary tests `2(x-eps)+eps` against `g(x)` and `1/4097` at `eps=1.4e-8, 1.5e-8` and `eps=s +/- 1e-11`; general `2 delta - C` tests.
- D1-D9: explicit certified abstract counterexamples (Decimal 90 digits; error budget concentrated in box 1 with `eps_2=0`, `2 eps_1 = Delta psi <= eps_*`):

```
D1  X-target   eps=7e-9,  m=2:  X_c=1.220633125000e-4, X_f-x=+2.262000e-10, cost=7.000000e-9
D2  X-target   eps=1e-8,  m=4:  X_c=1.220603125000e-4, X_f-x=+5.889947e-10, cost=1.000000e-8
D3  X-target   eps=1e-8,  m=2:  passes (h_2(x-eps)+eps-g(x)=-2.5473e-9 < 0)
D4  psi-target eps=1e-8,  m=1:  X_c=1.220603125000e-4, psi_f-1/4097=+3.468956e-8, cost=1.000000e-8
D5  psi-target eps=5e-8,  m=2:  X_c=1.220203125000e-4, psi_f-1/4097=+2.144710e-9, cost=5.000000e-8
D6  psi-target eps=5e-8,  m=1:  passes (h_1(x-eps)+eps-1/4097=-5.3007e-9 < 0)
D7  X-target   eps=0,     m=2:  h_2(x)-g(x)=+7.451490e-9 > 0
D8  psi-target eps=0,     m=1:  g(x)-1/4097=+4.468712e-8 > 0
D9  box-error identity 2 eps_1 + eps_2 = |Delta psi| = eps to 2.2e-79
```

(The `F` block confirms `s/eps_c = 3.998536` and `s - eps_c = 4.468712e-8`.)

---

## 4. Consequence for `(CB0)` and `(CB1)` and ledger status change

1. **`(CB0)` (exact pushforward, `W_r = 0`).** Then `Ã_r = A_r` and `Delta_i = 0`, `C_K = 0`: exact scaling gives `psi_f = psi_c` and `X_f = X_c` with no budget loss. `(CB0)` is therefore a clean sufficient condition, conditional on its terminal strong-coupling class membership and `X_c <= 1/8192` (or `psi_c <= 1/4097`), both `OPEN` for actual 4D SU(2) Wilson. Theorem 1(c) additionally shows that stopping at depth `K` does not evade the scaled-box problem: the `X`/`psi` statement at depth `K` is the bare fine statement on boxes inflated by `L^K`, and the class clause is a class clause for `A_1` on boxes inflated by `L^{K-1}`.
2. **Displayed `(CB1)` (`X_c <= x - eps_*`, box budget `<= eps_*`).** As an implication in the abstract positive-transfer class it is **false** for every `0 <= eps_* < eps_c` for the `X` target and for every `0 <= eps_* < s = 1/16781312` for the `psi` target (Theorem 2(b,d), witnesses D1/D2/D4/D5/D7/D8). At `eps_* = 0` the zero-budget box-log equality still allows `X_f > x` (terminal multiplicity `m >= 2`: `h_2(x) - g(x) = 7.45e-9 > 0`) and `psi_f > 1/4097` (`m >= 1`: `g(x) - 1/4097 = 4.47e-8 > 0`), so exact box partition functions on the two boxes do not determine the subleading transfer spectrum or `lambda_1`.
3. **Repaired sharp forms.** Either (i) `(CB1-psi)`: terminal `psi_c <= 1/4097 - C` with budget `C < 1/4097` (exact worst-case condition by Theorem 2(f); gives `X_f <= x_M < x`); or (ii) `(CB1-X sharp)`: `X_c <= x - delta` with budget `C` and `2 delta - C >= eps_c` for target `X_f <= x`, or `2 delta - C >= 1/16781312` for target `psi_f <= 1/4097`; or (iii) keep the displayed symmetric budget and add the terminal multiplicity hypothesis `m <= m_crit(eps_*)` (X target) / `m <= m_psi(eps_*)` (psi target); or (iv) add an explicit `T_0 log lambda_1`/free-energy-density comparison error to the telescope and bound `X` directly. The symmetric price of the displayed `X`-only data is `eps_* >= 1/16781312` for the `psi` target, about `3.9985` times `eps_c`.
4. **Why this is an obstruction to the proof route, not to Wilson landing.** Actual 4D SU(2) Wilson `(CB0)/(CB1)` remain `OPEN`; the witnesses are abstract positive-transfer systems. The exact one-step coarse action of Wilson is also non-Wilson (exact `beta^8` `chi_2` mismatch `8/27` and connected bent-loop residual `3 beta^10 / 524288 - 7 beta^12 / 4194304 + ...`, inherited read-only from the seed reports), so any `(CB1)` reference must carry genuine multi-plaquette terms; Theorem 1 shows that all such multi-step bookkeeping still ends at the single endpoint pair `(Delta_1, Delta_2)` with the sharp frontier above.
5. **Ledger change.** C10-L2 moves from "open multi-step `(CB1)` budget bookkeeping" to the exact endpoint comparison `2|Delta_1| + |Delta_2| <= C_K`, with the sharp theorem and certified abstract counterexamples above; the remaining actual-Wilson task is isolated: prove terminal strong-coupling class membership plus `psi_c <= 1/4097 - C` (or the sharp `X`/rank condition), or exhibit an actual-Wilson terminal obstruction. No actual-Wilson proof is claimed.

---

## 5. Reproduction and label table

Reproduce from the report directory with Python 3 (stdlib only):

```
python3 checks.py > checks.log
```

`checks.py` reads no files and performs 48 deterministic checks (`SUMMARY: PASS=48 FAIL=0`); `checks.log` is the captured output.

| Claim | Label | Basis |
|---|---|---|
| Theorem 1: RG endpoint collapse, `2|Delta_1|+|Delta_2| <= C_K`, minimal cost equals endpoint | `PROVED` | §2; checks E1-E3 |
| Theorem 2(a,c,f): worst-case bounds, thresholds `2 delta - C >= eps_c` / `>= 1/16781312`, exact `(CB1-psi)` | `PROVED` | §3; checks A1-A13, C1-C7 |
| Theorem 2(b,d,e): sharpness; symmetric displayed `(CB1)` fails below thresholds; rank cutoffs `m_crit`, `m_psi` | `COUNTEREXAMPLE` (abstract positive-transfer class) + `PROVED` cutoff algebra | §3; checks B1-B14, D1-D9 |
| Exact constants `eps_c`, `s=1/16781312`, `x_M`, `m_*(x)` reproduction | `PROVED` exact Fraction/Decimal | checks A1-A13 |
| Actual 4D SU(2) Wilson `(CB0)/(CB1)/(CF)_SN/(UCA*)/E`/mass gap | `OPEN` | scope; no actual-Wilson input here |

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
