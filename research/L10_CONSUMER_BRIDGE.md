# report - B2 Bridge/Consumer 2: Sharp heterogeneity hierarchy, moving-coboundary equivalence, explicit constants, and acyclic L10 consumer contract

**Slot:** report (Campaign C17: Literal L10, `(E1)`, `(SI+)`, transient control, minimal local lemma, CFN; role B2 Bridge/Consumer 2).
**Reproduce:** `python3 checks.py > checks.log`.

---

## 0. Delivered results (one screen)

1. **Exact moving-coboundary equivalence for CFN (Theorem 1, proved).** Fix the sign convention `beta_{k+1} := u_k - u_{k+1} = A + c_k(delta_k)/u_k + r_k`. A bounded moving coordinate `v_k = u_k + a_k(delta_k)/u_k` (bounded `a_k`) gives the fixed-`B` centered-feedback normal form `v_{k+1} = v_k - A - B/v_k + e_k`, `|e_k| <= C_v v_k^{-2}(1+log v_k)^M`, **iff** `(a_k)` is a bounded moving coboundary `a_{k+1}(delta_{k+1}) - a_k(delta_k) = c_k(delta_k) - B + theta_k(delta_k)` with `|theta_k| <= C_theta u_k^{-1}(1+log u_k)^M`. The explicit constant is sharpened from the inherited `4[6A(|B|+C_c+C_a)+2|B|C_a+2^M(C_r+4C_theta)]` to
   ```
   C_v = (16/9)[ 2^M(C_r+2 C_theta) + 3A(|B|+C_c+C_a) + (4/3)|B|C_a ]
   ```
   for `U_* >= max(3A, 4C_a, 1)` and the explicit step margin below; `B` is unique. Exact residual identity verified over `Q` on four signed rational tuples.

2. **Weighted-summability containment/pinning lemma with explicit constant (Theorem 2, proved).** For the scalar heterogeneity model `u_{k+1} = u_k - A - (B+eps_k)/u_k` (`0 <= eps_k <= C_eps`), tuned against the unperturbed orbit ending at `h`, with `S_N = sum_{k<N} eps_k/u_k <= M`, define `P := exp(B/(U_* h) + B/A^2)`. If `h >= U_* + P M`, then the perturbed orbit never exits `[U_*, infinity)` and satisfies the two-sided normal-form window
   ```
   h - P M <= u_N <= h     for every N >= 0.
   ```
   The proof is self-contained: for `d_k := u_k^0 - u_k`, exact recursion `d_{k+1} = d_k(1+B/(u_k u_k^0)) + eps_k/u_k`, `d_0=0`; along a tube `sum_k B/(u_k u_k^0) <= B/(U_* h) + B/A^2` by telescoping `1/(m(m+1))`; hence `d_N <= P S_N <= P M`; induction on the first exit gives no exit. At `L=3, U_*=5, h=50`, `P=1.468013597`; at `L=13`, `P=1.179302013`.

3. **Sharp log-log separation hierarchy (Theorem 3, proved; model-class counterexamples).** Put `eps_k^(alpha) = (1+log(k+e))^{-alpha}`:
   - `alpha >= 1`: `S_N` is uniformly bounded; Theorem 2 gives containment and pinning. At `alpha=2`, explicit `M = 2+2/A` suffices (split at `m=N/2`).
   - `0 < alpha < 1`: along any tube, `S_N >= (log(N/2+e))^{-alpha} * (1/(2A)) log(1 + A N/(h+2A)) -> infinity`; the elementary identity `u_N <= h - S_N` forces exit below `U_*` for all large `N`. In particular `alpha=1/2` has `eps_k -> 0` pointwise yet containment fails.
   - `alpha=2`: weighted `S_N` is bounded (containment holds) but the unweighted partial sum `sum_{k<N} eps_k ~ N/(log N)^2` diverges; at `delta=0` a bounded moving coboundary with any `B'` would force bounded partial sums of `(B-B')N + sum eps_k + sum theta_k`, impossible since `sum theta_k = O((log N)^{M+1})`. Thus **bounded weighted summability is strictly weaker than a bounded moving coboundary**.
   - **Alternating heterogeneity** `eps_k=(-1)^k eta`: `a_k=0` (even), `a_k=eta` (odd) is an exact bounded moving coboundary with mean `B`; fixed-`B` CFN and containment hold, while literal physical-coordinate pointwise `(E1)` with fixed `B` fails for every fixed `M`. Thus moving-coboundary CFN does not imply pointwise `(E1)`.
   These examples reconcile the apparent conflict between report/268 (weighted summability), report (bounded moving coboundary), and report/271/273 (tube-uniform `O(1/u_k)` asymptotic homogeneity).

4. **Canonical consumer-ready C17 package (Theorems C17-T1/T2/T3 and `L_min^C17`).** All clauses, explicit constants, and the exact dependency DAG are fixed below. The contract DAG has **37 nodes, 35 edges**, is acyclic, has all 12 required ancestry paths, and has no path from any C17 conclusion to `SHOOT`, `UV_TRANSFER`, `VOLUME_P0`, `MASS_GAP_SEED_E`, `OPEN31_DILATION`, or `OPEN33_OPE` (machine-checked in `checks.py` S6).

5. **Red-team audit and inherited-constant checks.** Exact identities: `8 beta_0=11/3`, `32 beta_1=17/3`, `c_*/c_G^2=51/121`, `B_L/A_L=17/(11 pi^2)`. Numerical roots reproduce T1 `30.032242` (`L=3`) / `29.793447` (`L=13`), T3 `332.3305`/`420.3760`, T5 `70.895591`, T4 `28.8989`/`67.4307`, tube-pinch `log10 U_crit=29.83707`, extensive `V_max=158.258623`, and the corrected report barrier `h_min=1467` (`S_lo(1466)=0.25007386>1/4`, `S_hi(1467)=0.24997155<1/4`). Errata noted in §7: report's sign convention in (3.1) is non-load-bearing but opposite to its own `(NF1')`; report's `C_v` is safe but not sharp; the report barrier `h_min=417` remains superseded by `1467`; the report vs report/273 `(SI+)` weakenings live at different levels (`weighted sum` vs `unweighted coboundary` vs `pointwise`). Actual 4D SU(2) Wilson inputs remain open; no toy or conditional result is presented as a Wilson proof.

---

## 1. Pinned dictionary and canonical C17 theorem package

Constants (exact rational identities and numerical values; `u_k = 1/g_k^2 = beta_W = 4x`, odd block factor `L >= 13` in Smith, `L=3` illustrative):
```
c_G = 11/(3 pi^2),  c_* = 17/(3 pi^4),  gamma_2 = c_*/c_G^2 = 51/121,
A_L = c_G log L,    B_L = c_* log L,    B_L/A_L = 17/(11 pi^2).
A_L(3)=0.408146557323525, B_L(3)=0.063910560808055;
A_L(13)=0.952906917895741, B_L(13)=0.149213105997897.
```
Named readings (upstream; not discharged here): Smith `(B1)-(B3)(d)`, `(B5')`, `(F1-lin)`, `(CH2)`, `(LOC2*)` readings `(W),(H),(A),(TL)`, `(O4a)`, `(O4b+)`, and uniform-in-`R` `(O4c)` plus `E`-norm embedding over `R_*^G + B_r`; `(F2)` is unused. Domain correction: `delta_0 := R_0 - R_*^G in B_r` (pure Wilson `R_0=0` is admissible once `r > ||R_*^G||_*`). Increments `beta^B` are Smith's infinite-volume increments; finite-torus moments `beta^{(T)}` are not substituted.

**Heterogeneity clauses (precise levels).**
- `(H0) (SI+)`: `G_k ≡ G`, `b_k ≡ b` (with Smith Thm 4.24 this locks `b=A_L`), `L_k ≡ L`, and `c_{2,k}(R) ≡ c_2(R) = B_* + l_0(R) + Q_0(R,R)` on the tube; `B_eff := c_2(R_*^G)`.
- `(H1) (SI+)_asym`: `G_k=G+O(u_k^{-1}(1+log u_k)^M)`, `L_k=L+O(u_k^{-1}(1+log u_k)^M)`, `b_k ≡ A_L`, and `sup_{R in R_*^G+B_r}|c_{2,k}(R)-c_2(R)| <= C_0 u_k^{-1}(1+log u_k)^M`.
- `(H2) bounded moving coboundary`: `a_{k+1}(delta_{k+1})-a_k(delta_k)=c_k(delta_k)-B+theta_k(delta_k)`, `sup_k(|a_k|+Lip a_k)<=C_a<infty`, `|theta_k|<=C_theta u_k^{-1}(1+log u_k)^M`, with `c_k(delta):=c_{2,k}(R_*^G+delta)-B_eff+B` (so `B` is the moving coefficient).
- `(H3) weighted summability`: `c_{2,k}(R)=c_2(R)+eps_k` (`B=B_eff`) with deterministic `eps_k` (or along orbit `c_k(delta_k)-B`) satisfying `sup_N |sum_{k<N} eps_k/u_k| <= M`; signed weighted boundedness follows by Abel summation from bounded partial sums of `eps_k`, or from `|eps_k|=O(1/u_k)`.
- `(H4) pointwise decay`: `eps_k -> 0` (insufficient alone).
- `(H5) fixed-step tube-uniform defect in u`: `|c_{2,k}(R)-c_2(R)| <= C' u_k^{-1}(1+log u_k)^M` (the exact threshold for fixed-step `(NF1')`; note report's `O(1/u_k)` is the `M=0` case; report/273 show pointwise-at-origin convergence is insufficient).

**Theorem C17-Core (conditional closure; complete proof chain audited).** Assume the named readings and `(H0)`, `(H1)`, or `(H2)`. Then there exist `r>0`, `U_*`, `rho<1`, `C_r`, `C_psi`, bounded `l,Q`, and a single `B_eff=c_2(R_*^G)` such that for every admitted history with `u_k>=U_*`:
```
(NF1') beta^B_{k+1} = A_L + [B_eff + l(delta_k) + Q(delta_k,delta_k)]/u_k + r_k,
       |r_k| <= C_r u_k^{-2}(1+log u_k)^32;
(NF2)  delta_{k+1} = L delta_k + Psi_k(delta_k), Lip(L)<=rho<1, ||Psi_k||_* <= C_psi/u_k;
(NF3)  rho r + C_psi/U_* <= r;
(NF4)  (|B_eff|+||l||r+||Q||r^2)/U_* + C_r U_*^{-2}(1+log U_*)^32 <= A_L/2.
```
- `(H0)/(H1)` give the stationary cohomology `a(delta)=-sum_{n>=0}[c_2(R_*^G+L^n delta)-B_eff]` with sharp bounds `|a| <= ||l||r/(1-rho)+||Q||r^2/(1-rho^2)`, `Lip(a) <= ||l||/(1-rho)+2||Q||r/(1-rho^2)`; under `(H1)` absorb `C_0 u_k^{-1}(1+log u_k)^M /u_k` into `C_r' = C_r + C_0` (for `M=32`), and `Delta L_k, Delta G_k` into `C_psi`.
- `(H2)` gives fixed-`B` CFN in `v_k = u_k + a_k(delta_k)/u_k` with `|e_k| <= C_v v_k^{-2}(1+log v_k)^M` (Theorem 1), hence with `B=B_eff` the same tube conclusions and `B_eff` unique. Largest harmless weakening for coarse containment/pinning is `(H3)` (Theorem 2/barrier); exact `(H0)` is needed for fixed-`B` pointwise `(E1)` in physical `u`.

**T1/T2/T3 stratification.** Define `R_k^G = R_*^G + L^k delta_0` (pure Wilson `R_0=0`: `R_k^G=R_*^G-L^k R_*^G`) and `Phi_B` the Fatou coordinate of `u -> u-A-B/u`.
- **T1 (forward containment, `B_eff <= B_L`):** with two-loop-tuned initial `v_0 = Phi_{B_L}^{-1}(Phi_{B_L}(h)+N)`, `u_j>=U_*` for `0<=j<=N` and `u_N >= h - C_h^dagger`, uniformly in `N`.
- **T2 (two-sided normal-form window, `B_eff = B_L`):** in `v`, `|v_N-h| <= 2 A_L Delta(h)`, hence `|u_N-h| <= 2 A_L Delta(h) + C_a/h`; constants independent of `N,k,torus,history` for fixed `L,S`.
- **T3 (literal pointwise `(E1)` in physical `u`):** `beta^B_{k+1}=A_L+B_L/u_k+r_k` with `|r_k|<=C_* u_k^{-2}(1+log u_k)^M` for all admitted histories holds with fixed `B` iff `c_{2,k}(R_k^G) = B` for all `k`; sufficient: centered `delta_0=0` or vanishing Gaussian-orbit feedback. The saturated model `R_{k+1}=R_k/2+1`, `R_0=0`, `c_2(R)=B_0+R`, `B_0=B_L-2` satisfies `(H0)` exactly and has `B_eff=B_L` yet `c_{2,k}=B_L-2^{1-k}` (`B_L-2,B_L-1,B_L-1/2,...`), so T3 fails for every fixed `B`; `inf_B sup_{k>=0}|c_{2,k}-B|=1` (including the `k->infinity` limit `|B_eff-B|`; verified on grid), `sum_{k<N}|c_{2,k}-B_L|=4(1-2^{-N})<4`, so the averaged bound is `<=4/h` (not `2/h`). Centering `R_0=2` restores T3.

**Minimal local lemma `L_min^C17`.** On a localized Banach tail chart `(E,||.||_*)`, ball `B_r`, reference `R_*`, fix `A_L>0`:
- **(L1) One-step expansion with lock:** `beta^B_{k+1}=A_L+c_k(R_k)/u_k+r_k`, `c_k(R_*+delta)=c_k(R_*)+l_k(delta)+Q_k(delta,delta)`, `|r_k|<=C_r u_k^{-2}(1+log u_k)^M`, `b_k ≡ A_L`; uniformly over admitted steps/histories/tori.
- **(L2) Contracting tail with `O(1/u)` generation:** `delta_{k+1}=F_k(delta_k)+Psi_k(delta_k)`, `F_k(0)=0`, `Lip(F_k)<=rho<1` in a fixed norm (not spectral radius), `sup_{B_r}||Psi_k||_*<=C_psi/u_k`, `delta_0 in B_r`, `rho r + C_psi/U_* <= r`.
- **(L3) Heterogeneity level:** `(H0)` or `(H1)` or `(H2)` for CFN/T1/T2; `(H3)` suffices for coarse T1/T2 containment/pinning; `(T)` transient constancy `c_2(R_k^G)≡B` (or centering) is additionally required for T3.
- **(L4) Coefficient matching:** `B` (or `B_eff`) `<= B_L` for T1, `= B_L` for T2; independent of (L1)-(L3).
Sufficiency: Theorems 1-2 + C17-Core + `L10_LITERAL` Lemma 3.3/Theorem 3.5. Clause independence: drop (L1) order -> Smith `O(u^{-1}(1+0.5 log u)^20)` ratio `10^{65.6}` at `u=10^{100},M=32`; drop (L2) fixed-norm contraction -> `q_t>=1` and Jordan `lambda I+N_M` tails; drop (L3)/(H0) -> `theta_k=0/1/2` and `N_k` models with `B_eff=3/10,4/5` or pointwise-at-origin `1/4,1/2`; drop bounded primitive / H3 strictness -> Theorem 3 `alpha=2` vs `alpha=1` and block-drift; drop (L4) -> free-`B_eff` Gaussian family; drop (T) -> saturated transient model.

---

## 2. Theorem 1 - moving-coboundary equivalence (proof)

**Setting.** `beta_{k+1}=A+c_k(delta_k)/u_k+r_k`, `u_{k+1}=u_k-beta_{k+1}`, `delta_{k+1}=F_k(delta_k)+Psi_k(delta_k)`; `|c_k|<=C_c`, `Lip(F_k)<=rho<1`. Assume bounded moving coboundary `(a_k,theta_k)` with `|a_k|<=C_a`, `Lip(a_k)<=L_a`, `|theta_k|<=C_theta u_k^{-1}(1+log u_k)^M`, coefficient `B`, and `|r_k|<=C_r u_k^{-2}(1+log u_k)^M`.

**Conditions.** `U_* >= max(3A,4C_a,1)` and step margin
```
A - C_c/U_* - C_r U_*^{-2}(1+log U_*)^M >= A/2
```
(so `beta_{k+1} in [A/2,3A/2]` and `u_{k+1}>=u_k/2`; `v_k := u_k+a_k/u_k in [3u_k/4,5u_k/4]`).

**Exact identity.** Write `a_k:=a_k(delta_k)`, `c_k:=c_k(delta_k)`, `theta_k:=theta_k(delta_k)`, `v_k:=u_k+a_k/u_k`. Using `a_{k+1}=a_k+c_k-B+theta_k` and `u_{k+1}=u_k-A-c_k/u_k-r_k`:
```
v_{k+1}-v_k = -A - c_k/u_k - r_k + (a_k+c_k-B+theta_k)/u_{k+1} - a_k/u_k.
```
Hence
```
e_k := v_{k+1}-v_k+A+B/v_k
     = -r_k + theta_k/u_{k+1} + (c_k+a_k-B) beta_{k+1}/(u_k u_{k+1})
       - B a_k/(u_k^2 v_k).                         (2.1)
```
Exact check over `Q` on four signed rational tuples (`checks.py` S1) confirms (2.1); the opposite sign of `r_k` differs by exactly `2 r_k`, flagging the report convention typo (non-load-bearing for bounds).

**Bound.** On the tube: `1/u_k - 1/u_{k+1}=beta_{k+1}/(u_k u_{k+1}) <= (3A/2)/(u_k*(u_k/2)) = 3A/u_k^2`; `|theta_k|/u_{k+1} <= 2C_theta u_k^{-2}(1+log u_k)^M`; `|B a_k/(u_k^2 v_k)| <= (4/3)|B|C_a/u_k^3 <= (4/3)|B|C_a/u_k^2`; `|c_k+a_k-B| <= C_c+C_a+|B|`. Thus
```
|e_k| <= [ (C_r+2C_theta)(1+log u_k)^M + 3A(|B|+C_c+C_a) + (4/3)|B|C_a ] / u_k^2.
```
Since `u_k <= (4/3)v_k`, `u_k^{-2} <= (16/9)v_k^{-2}`, and `1+log u_k <= 2(1+log v_k)` for `v_k>=1`, so `(1+log u_k)^M <= 2^M(1+log v_k)^M`. This gives `|e_k|<=C_v v_k^{-2}(1+log v_k)^M` with the constant in §0. The inherited report constant uses `u_{k+1}>=u_k/4` and `u_k<=4v_k`, hence is valid but larger; at `A=2/5,B=1/16,C_c=1/16+1/10,C_a=1/10,M=0`, `C_v=478/675=0.70815 < 317/100=3.17`.

**Converse and uniqueness.** If `v_k=u_k+b_k(delta_k)/u_k` with bounded `b_k` satisfies fixed-`B` CFN with error `O(u_k^{-2}(1+log u_k)^M)`, subtracting the fixed-map equation shows
```
b_{k+1}(delta_{k+1})-b_k(delta_k) = c_k(delta_k)-B + theta_k(delta_k),
|theta_k| <= C' u_k^{-1}(1+log u_k)^M,
```
so `(b_k)` is a bounded moving coboundary. If `(a_k,B)` and `(a'_k,B')` are two, then at `delta=0` (`F_k(0)=0, Psi_k(0)=0`) the bounded sequence `alpha_k:=a_k(0)-a'_k(0)` obeys `alpha_{k+1}-alpha_k = B'-B + O(u_k^{-1}(1+log u_k)^M)`; summing `N` terms gives `2C_a >= |N(B'-B)| - C'' log N`, forcing `B'=B`. ∎

---

## 3. Theorem 2 - weighted-summability containment/pinning (proof)

**Lemma 2.1 (exact `d` recursion).** Let `u_{k+1}^0 = u_k^0-A-B/u_k^0` (unperturbed), `u_{k+1}=u_k-A-(B+eps_k)/u_k` (perturbed), same `u_0^0=u_0`, `eps_k>=0`. Set `d_k:=u_k^0-u_k`. Then `d_0=0`, `d_k>=0`, and
```
d_{k+1} = (u_k^0-A-B/u_k^0) - (u_k-A-(B+eps_k)/u_k)
        = d_k(1 + B/(u_k u_k^0)) + eps_k/u_k.       (3.1)
```
*Proof:* direct algebra (verified exact over `Q`, `checks.py` S2). Nonnegativity follows by induction from `d_0=0`. ∎

**Lemma 3.2 (coefficient bound).** Suppose the perturbed orbit stays `>= U_*` for `0<=k<=N-1` and the unperturbed orbit ends at `u_N^0=h` with `u_k^0>=h+A(N-k)`. Then for `k<=N-1`, `u_k>=U_*+A(N-1-k)` (forward decrement `>=A`), and with `m=N-1-k`:
```
B/(u_k u_k^0) <= B/[(U_*+A m)(h+A(m+1))] <= B/[A^2 m(m+1)]  (m>=1),
sum_{k=0}^{N-1} B/(u_k u_k^0) <= B/(U_* h) + (B/A^2) sum_{m>=1} 1/(m(m+1))
                                  = B/(U_* h) + B/A^2 =: log P.
```
*Proof:* `u_k^0>=h+A(N-k)=h+A(m+1)`, `u_k>=U_*+A m`; `1/(m(m+1))=1/m-1/(m+1)` telescopes to `1`. ∎

**Theorem 4.2 (window).** In the setting of Lemmas 2.1-3.2, if `S_N := sum_{k<N} eps_k/u_k <= M` for all `N`, `P:=exp(B/(U_* h)+B/A^2)`, and `h >= U_* + P M`, then the perturbed orbit satisfies `u_N >= U_*` for all `N` and `h-P M <= u_N <= h` for all `N`.
*Proof.* Suppose `u_j>=U_*` for `0<=j<=N-1`. Lemma 3.2 gives `prod_{k<N}(1+B/(u_k u_k^0)) <= P`. Unrolling (3.1): `d_N = sum_{k<N} (eps_k/u_k) prod_{j=k+1}^{N-1}(1+B/(u_j u_j^0)) <= P S_N <= P M`. Since `u_N^0=h`, `u_N=h-d_N>=h-P M>=U_*`; `d_N>=0` gives `u_N<=h`. By induction on `N` (base `u_0^0` tuned and `u_0>=U_*`), the first exit cannot occur: if `N` were the first index with `u_N<U_*`, the previous inequalities apply with `u_j>=U_*` for `j<N` and yield `u_N>=U_*`, a contradiction. ∎

Thus for any nonnegative heterogeneity with uniformly bounded weighted sum, the tuned orbit is pinned in the two-sided window of width `P M`. For sign-changing `eps_k` (e.g. `(-1)^k`), the exact Fatou identity of report Prop. 3.1 replaces (3.1): `Phi_B(v_N)=Phi_B(v_0)-N-(1/A)S_N+O_h(1)`, giving the same containment/pinning with enlarged `O_h(M)` window; we reuse that audited identity only in the sign-changing paragraph, while §3 uses the self-contained Theorem 4.2 for `eps_k>=0`.

---

## 4. Theorem 3 - sharp log-log hierarchy and separations (proof)

Let `eps_k^(alpha)=(1+log(k+e))^{-alpha}` and tune the unperturbed orbit to terminal `h`; assume `h>=max(B/A,U_*)`.

**(a) `alpha>=1`: weighted sum bounded, containment/pinning.** Suppose the perturbed orbit stays `>=U_*` through `N-1`. Split `S_N = sum_{m=0}^{N-1} eps_{N-1-m}/(u_{N-1-m})` using `u_k>=U_*+A m` (`m=N-1-k`).
- `m=0`: `<=1/U_*<=1`.
- `m>=N/2`: `u_k>=A N/2`, `eps<=1`, at most `N/2` terms -> `<=1/A`.
- `1<=m<N/2`: then `k=N-1-m>=N/2-1`; for `N>=4`, `eps_k <= (log(N/4+e))^{-alpha}` (enlarging factor `2^alpha`) and `sum_{m=1}^{N/2} 1/(U_*+A m) <= (1/A) log(1+A N/(2U_*)) <= (1/A)(1+log N)` for `N>=2`, `U_*>=A`. For `alpha>=1`, `(1+log N)/(log(N/4+e))^{alpha}` is bounded; for `alpha=2` it is `<=1` for all `N>=16` (checked; smaller `N` absorbed). Hence `S_N <= M_alpha` with an explicit constant (for `alpha=2`, conservative `M_2=2+2/A` after finite-`N` absorption). Theorem 4.2 with `M=M_2` and `h>=U_*+P M_2` gives containment and `h-PM_2<=u_N<=h` for all `N`. In particular at `alpha=2`, `h-P S_N<=u_N<=h` holds orbitwise with the *actual* `S_N`; in the `L=3,h=50,N=2000` check, `S_N=0.148341`, `P S_N=0.217766`, `u_N=49.851329`.

**(b) `0<alpha<1`: exit.** Assume the perturbed orbit stays in `[U_*,infinity)` through `N`. By `d_N>=0`, `u_k<=u_k^0`; backward from `h`, `u_k^0=h+sum_{j=k}^{N-1}(A+B/u_j^0) <= h+2A(N-k)` provided `h>=B/A` (so `B/u_j^0<=B/h<=A`). Thus for `k in [N/2,N-1]`, `1/u_k >= 1/(h+2A(N-k))` and `eps_k >= (1+log(N+e))^{-alpha}`. Hence
```
S_N >= (1+log(N+e))^{-alpha} sum_{m=1}^{N/2} 1/(h+2A m)
    >= (1+log(N+e))^{-alpha} (1/(2A)) log(1 + A N/(h+2A))
    = c_alpha (log N)^{1-alpha}(1+o(1)) -> infinity.
```
On the other hand, summing the two recursions from the same `u_0` (or (3.1) with `d_N>=S_N`) gives `u_N = h - d_N <= h - S_N`. For `S_N>h-U_*` this contradicts `u_N>=U_*`; hence exit occurs for all sufficiently large `N`. At `alpha=1/2`, the lower-bound formula already gives `5.315` at `N=10^12`; finite-`N` growth in checks: `S_N=2.193, 3.118, 3.964` at `N=10^3,4*10^3,1.6*10^4`.

**(c) `alpha=2`: weighted bounded but no bounded moving coboundary.** At `delta=0` (`delta_0=0`; `c_k(0)=B+eps_k`), a bounded moving coboundary with coefficient `B'` and sequence `alpha_k:=a_k(0)` requires
```
alpha_N-alpha_0 = N(B-B') + sum_{k<N} eps_k + sum_{k<N} theta_k,
|theta_k| <= C_theta u_k^{-1}(1+log u_k)^M.
```
On a tube, `u_k>=U_*+A(N-1-k)`, so `sum_{k<N}1/u_k <= C log N` and `|sum theta_k| <= C'(log N)^{M+1}`. Meanwhile `sum_{k<N} eps_k >= c N/(log N)^2` for all large `N` (since `log(k+e) <= log(N+e)`). If `B' != B`, the linear term `N(B-B')` dominates; if `B'=B`, `N/(log N)^2` dominates `(log N)^{M+1}`. Since `alpha_k` is bounded, impossible. Thus no bounded moving coboundary exists for any `B'`, although `S_N` is bounded by `M_2` and Theorem 4.2 gives containment/pinning. (Unweighted partial sums grow: `34.27` at `N=10^3` to `161.81` at `N=10^4`, ratio `4.72`; asymptotically `N/(log N)^2` vs `log N` at `N=10^8`: `2.947e5` vs `18.42`.)

**(d) Alternating: moving coboundary succeeds, pointwise `(E1)` fails.** Let `eps_k=(-1)^k eta`, `c_k(0)=B+eps_k`. Then `a_k(0)=0` for even `k`, `a_k(0)=eta` for odd `k` satisfies `a_{k+1}-a_k=c_k-B` exactly with `|a_k|<=eta`; with `a_k` independent of `delta`, `(H2)` holds with `theta=0`, `B` fixed, so Theorem 1 gives CFN in `v`. Weighted sum is bounded by summation by parts (`|sum_{k<N}(-1)^k eta/u_k|<=2 eta/U_*`; orbit check max `0.00321474` over 2000 steps). Yet for every fixed `B` and every fixed `M`, at each step `|c_{k+1}-B|u_k/(1+log u_k)^M = eta u_k/(1+log u_k)^M -> infinity` along exact shooting (`log10=23.35` at `u=10^100`, `M=32`, `eta=0.1`), so literal pointwise `(E1)` fails. This proves `(H2)` / moving CFN does not imply `(E1)` or `(H0)`.

**Summary implication diagram (strict levels):**
```
(H0) exact (SI+)  =>  (H1) tube-uniform O(u^{-1}log^M)  =>  (H2) bounded moving coboundary
      =>  (H3) weighted summability  =>  containment/pinning (T1/T2 via barrier)
(H4) pointwise decay does NOT imply (H3)   [alpha=1/2]
(H3) does NOT imply (H2)                    [alpha=2: weighted bounded, unweighted diverges]
(H2) does NOT imply (H0)/pointwise (E1)     [alternating eps_k=(-1)^k]
(H0) with B_eff=B_L does NOT imply T3       [saturated transient c_{2,k}=B_L-2^{1-k}]
```

---

## 5. Consumer chains, explicit contracts, and dependency DAG

The consumer contract DAG (restricted to C17 interfaces; 37 nodes, 35 edges) is generated and checked in `checks.py` S6. Topological order exists; all 12 required ancestry paths are present; no forbidden path exists.

**Consumer-ready contracts (what each consumer may assume; all conditional on named readings):**

| Consumer / opening | May consume from C17 | Exact content / constants | Must NOT assume |
|---|---|---|---|
| Opening 28 (O4c/LOC2) | Upstream only: C17 consumes `(O4c)/(LOC2*)`; no reverse edge | `OPEN28_O4C -> L1_ORL`; `(O4c)` uniform-in-`R`, `(LOC2*)` readings `(W),(H),(A),(TL)` | No C17 result proves or refines O4c/LOC2 |
| Opening 29 (`c_2^inf=B_L`, attractor) | `AVG_COBOUND` side node; `OPEN29_ATTRACTOR -> L3_COEFF` | If `L_min^C17` holds, `|sum_{k<N}(c_2(R_k)-B_eff)/u_k| <= C_avg/U_*` with `C_avg=3C_a+(2/A_L)Lip(a)C_psi` (report §5, audited); averaged history control only | No pointwise `B_eff` value; no proof `B_eff<=B_L`; no identity `B_eff=B_L` |
| Opening 30 (this campaign) | `L_min^C17`, CFN, T1/T2/T3 | Theorem C17-Core; T1 `B_eff<=B_L`; T2 `B_eff=B_L` in `v`; T3 iff `c_2(R_k^G)≡B` | T3 from T2 alone; `(SI)` alone; pointwise-at-origin `O(1/u)` weakening |
| Opening 31 (dilation defect, `p=0`) | None; independent root `VOLUME_P0` | No edge in either direction | No L10 estimate bounds `p=0` volume residual or `(CB0)/(CB1)` |
| Opening 32 (weighted `(I1')_varpi`) | `AVG_COBOUND -> OPEN32_WEIGHTED_SUBTARGET` only | Weighted tower-sum sub-target for weights `w_k=O(1)` with explicit boundary `C_avg/U_*` | No proof of `(I1')`, density floor, `d_C<=5` subtraction, or channel power |
| Opening 33 (OPE/Ward) | None | Orthogonal roots `(I1),(I2)`, F3; no C17 edge | No OPE/Ward reconstruction input from L10/CFN |
| Opening 34 (UV-OS / Balaban print locks) | Named readings only; `SHOOT`, `UV_TRANSFER` independent | Smith exact shooting and UV transfer consume no L10 input; C17 consumes print readings conditionally | No discharge of `(B1)-(B3),(B5'),(F1-lin),(CH2),(LOC2*)`, `(A1)-(A3)`, or print verification |
| Opening 39 / Lean / statement fidelity | `OPEN39_FORMAL_STATEMENT` consumes `L_min^C17`, CFN, T1/T2/T3 | Formalize separate predicates `T1_CONTAIN`, `T2_WINDOW`, `T3_E1`, `AVG_COBOUND`, `L_min^C17`; tag all as conditional on named open inputs; do not collapse `T1/T2/T3` | No `PROVED` label for actual-Wilson targets; no frozen WP0 closure claim |
| `MASS_GAP_SEED_E`, `VOLUME_P0` | Independent roots; no path from any C17 node | - | No shortcut through L10/CFN/averaged bound |

**No-circularity certificate:** `checks.py` S6 builds the 37-node/35-edge graph, computes Kahn topological order, verifies absence of every path from C17 conclusions (`T1_CONTAIN,T2_WINDOW,T3_E1,CFN_COND,AVG_COBOUND`) to `SHOOT,UV_TRANSFER,VOLUME_P0,MASS_GAP_SEED_E,OPEN31_DILATION,OPEN33_OPE,OPEN28_O4C,OPEN29_ATTRACTOR`, verifies independent roots have no incoming C17 edge, and verifies every conditional node has an open-root ancestor. No circularity or toy-to-Wilson dependency exists.

**Public wording recommendation.** State the conditional closure as: “Under the named Smith/Balaban readings and one heterogeneity clause ((H0) exact, (H1) tube-uniform `O(u_k^{-1}(1+log u_k)^M)`, or (H2) bounded moving coboundary) with coefficient match (L4), C17 gives T1/T2 (and T3 only with the transient clause); weighted summability (H3) is sufficient for containment/pinning but not fixed-coordinate CFN; literal pointwise `(E1)` requires `c_2(R_k^G)≡B`.” Do not state `(E1)` without the transient clause, and do not cite report (3.1) without the sign correction.

---

## 6. Reproducible computation (`checks.py`, 40 PASS / 0 FAIL)

`python3 checks.py > checks.log` (pure stdlib: `fractions`, `math`; deterministic; reads no files). Sections and key certified outputs:

- **S0 constants (5 checks):** exact `8*beta_0=11/3`, `32*beta_1=17/3`, `c_*/c_G^2=51/121`; `B_L/A_L=17/(11 pi^2)` for `L=3,13`; `A_L(3)=0.408146557324`, `B_L(3)=0.0639105608081`, `A_L(13)=0.952906917896`, `B_L(13)=0.149213105998`.
- **S1 moving-coboundary identity/constant (5):** exact identity (2.1) on four signed rational tuples; exact 8-step alternating orbit `max|e|v^2=0.0403325 <= C_v=478/675`; 200-step float sanity `0.00408414 <= 0.323289`; `C_v` strictly smaller than inherited; sign convention check.
- **S2 `d`-recursion/containment (6):** exact recursion (3.1); `sum_{m=1..200}1/(m(m+1))=200/201<1`; `P=1.468013597` (`L=3,U_*=5,h=50`), `1.179302013` (`L=13`); tuned `h=50,N=2000`: `alpha=2` `u_N=49.851329076`, `S_N=0.148341`, `P S_N=0.217766`, `P M_0=10.1` with `M_0=2+2/A`; `alpha=1` `u_N=49.124561704`, `S_N=0.873561`; `alpha=1/2` `S_N` increases `2.193,3.118,3.964` at `N=10^3,4*10^3,1.6*10^4`.
- **S3 separation (6):** `alpha=1/2` lower-bound formula gives `5.315` at `N=10^12`; `alpha=2` unweighted sum `34.2731 -> 161.8090` (`1e3 -> 1e4`), `N/(log N)^2=2.947e5` vs `log N=18.42` at `N=1e8`; alternating weighted sum max `0.00321474 < 0.01` over 2000 steps.
- **S4 transient/alternating (5):** exact partial sum `sum_{k<25}|c_k-B_eff|=4-4*2^{-25}<4`; grid minimax `>=1`; fixed-step residual `log10=23.35` at `u=1e100,M=32`; exact coboundary `a(lambda delta)-a(delta)=delta` for `a=-2 delta, lambda=1/2`; exact alternating coboundary both parities.
- **S5 thresholds/errata (7):** T1 `30.032242`/`29.793447`; T3 `420.3760`/`332.3305`; T5 `70.895591`; T4 `28.8989`/`67.4307`; tube-pinch `log10 U_crit=29.83707`; `V_max=158.258623`; report barrier `h_min=1467` (`S_lo(1466)=0.25007386>1/4`, `S_hi(1467)=0.24997155<1/4`).
- **S6 DAG (6):** 37 nodes, 35 edges, acyclic, 12 required paths, no forbidden paths, independent roots, open-root ancestry, label gate.

All checks are exact rational/arithmetic or finite float/Decimal-root calculations in explicitly stated model classes; they do not constitute 4D Wilson evidence.

---

## 7. Red-team audit / errata ledger

1. **report (3.1) sign convention (erratum, non-load-bearing).** §3.2 substitutes `u_{k+1}-u_k=-A_L-c(δ_k)/u_k+r_k` while `(NF1')` defines `β_{k+1}=A_L+c/u_k+r_k`, i.e. `u_{k+1}-u_k=-A_L-c/u_k-r_k`. The exact identity with the standard convention has `-r_k` and `+θ_k/u_{k+1}` (our 2.1); the printed `+r_k` differs by `2r_k`. Since all uses are absolute bounds `|r_k|≤C_r...`, no constant or theorem changes; downstream exact-identity citations should use (2.1).
2. **report `C_v` (safe, not sharp).** Their `u_{k+1}>=u_k/4` / `u_k<=4v_k` bounds are safe but lose factors; our `C_v` is smaller by `>4x` at the normalized test (`478/675 < 317/100`), and exact 8-step + float 200-step checks verify it.
3. **report vs report/271/273 conflict adjudicated.** report's sharp `alpha>=1/<1` threshold concerns **weighted** sums `S_N=sum eps_k/u_k` (containment/pinning). report/268 moving coboundaries concern **unweighted** partial sums (fixed-`B` CFN). report/273's `O(1/u_k)` tube-uniform closeness is a fixed-step absorption into `C_r` (not a bounded moving coboundary with vanishing `theta`; it uses `a_k≡a` and `theta_k=e_k`). report/273's pointwise-at-origin counterexamples show tube uniformity is required. Theorem 3 separates all levels strictly (`alpha=2` weighted bounded but no moving coboundary; `alpha=1/2` pointwise decay but no containment; alternating moving coboundary but no pointwise `(E1)`).
4. **report barrier erratum confirmed.** report's `h_min=417` / `S(h)` values are invalid (missing `1/e` in tail integral); corrected `h_min=1467` for `L=13,M=2,C_F=1` (`S_lo(1466)>1/4`, `S_hi(1467)<1/4`); report T2 table unaffected.
5. **Transient minimax convention.** `inf_B sup_{k>=0}|c_{2,k}-B|=1` for `c_{2,k}=B_L-2^{1-k}` requires including the limit `|B_eff-B|` (`k->infinity`); finite prefix `k<=2` alone gives `1/2`. Our check includes the limit; report uses the correct `k>=0` supremum.
6. **Inherited public-copy errata remain open for integrator.** `research/L10_E1.md` still lacks `(SI+)`, paired-data clause, and uniform-in-`R` `(O4c)`/embedding; `research/report.md` stale `62 PASS`/missing `N_b<=g^{-1/8}` cap; wrong ratio `17/(22 pi^2)` in `L10_REGION.md`/`ANALYTIC_RG_REMAINDER.md`; `OPEN_PROBLEMS.md` item 11 lacks `(SI+)`/transient/T1-T2-T3 qualification; report prose `2^{-k}`, `2/h`, `U_*~10^{40}` superseded by `2^{1-k}`, `4/h`, `10^{30.03}`. No the public repository file was edited by this slot.

---

## 8. Limits and credits

- **Actual 4D SU(2) Wilson status:** all actual-Wilson clauses (`(H0)/(H1)/(H2)/(H3)` for Wilson, `(L1)`, `(L2)`, `(L4)` `B_eff<=B_L/=B_L`, transient constancy for T3, named Smith/Balaban readings, `(O4c)/(LOC2*)`, `(I1)/(I2)`, `SHOOT`, `UV_TRANSFER`, `E`, `p=0`, mass gap) remain open. The scalar/local-Gaussian/block-map models and DAG nodes are model-class/abstract results, not 4D Wilson theorems or counterexamples.
- **Numerical thresholds** T1-T6, `U_crit`, `V_max`, orbits are proof-envelope/root values with normalized constants, not dynamical Wilson bounds; only finite exact rational identities are certified exactly.
- **External credits (data only, no new external input closes C17):** an external public claim October 4D Yang-Mills Lean package (`yang-mills-group/YM`, commit `319ecd5274241200b27bb5b143a59133fd670ea6`, Apache-2.0; existence only, no uniqueness/mass gap, no two-loop `B_eff`); Shoal `shoal/yang-mills-mass-gap` issues #8/#11; Alpöge-Sussman (no licence; cite only); Smith Zenodo `24094979` (CC-BY-4.0; conditional Hypothesis 10.16); Balaban 1982/1984-88; `arhancanli/yang-mills-mass-gap` (no licence; cite only; WIP, mass gap not proved); da Silva Jr Zenodo `25508176` (MIT); Goldstein-Guevara 3D abelian Higgs (`marikgoldstein/qed3-mass-gap`, Apache-2.0; Hexagon 2611.00321v2/2611.00369v2, CC-BY-4.0); Francescato 3D SU(2) (Hexagon 2612.00919v3/2612.03348v2, CC-BY-4.0); Piazza-Shen, Shen, Nissim, Misumi, Grover, Piazza-Shen arXiv credits; `hairer/humanise-yang-mills` (CC-BY-4.0); `scottnarmstrong/balaban-lean`/`yang-mills-informalization`, `bharathsrivats/fisher-lorentz-formalization`, `ColinBundschu/mass-gap`, `AIdevsmartdata/yang-mills-lean-statement` (Apache-2.0); rStation papers (AI-generated, no explicit licence, cite only); Yi Yu Zenodo `25530047` (no licence, cite only). No unlicensed material was copied. report external survey integrated with its verified statuses; none closes C17.

---

## 9. Verdict summary

| Claim | Label |
|---|---|
| Theorem 1 moving-coboundary equivalence, exact identity (2.1), sharpened `C_v`, uniqueness of `B` | PROVED (abstract model class) |
| Theorem 2 `d`-recursion, `P=exp(B/(U_*h)+B/A^2)`, two-sided window `[h-PM,h]` | PROVED (scalar model class; sign-changing extension via audited Fatou identity) |
| Theorem 3 sharp `alpha>=1` vs `0<alpha<1` threshold; `alpha=2` weighted-bounded/no-moving-coboundary; `alpha=1/2` pointwise/exit; alternating moving coboundary/no-pointwise | PROVED (model classes); `alpha=2/1/1/2` computations NUMERICAL |
| C17-Core, T1/T2/T3, `L_min^C17` for actual Wilson | PROVED-CONDITIONAL on named open readings and `(H0)/(H1)/(H2)/(H3)`; actual Wilson OPEN |
| Saturated `B_eff=B_L` transient `c_{2,k}=B_L-2^{1-k}`, T3 failure, `4/h`, minimax 1 | PROVED / COUNTEREXAMPLE (exact block-map model class) |
| `(SI)` alone, pointwise-at-origin `O(1/u)` fallback, `[h` without transient, T2=>T3 | COUNTEREXAMPLE (local Gaussian/block-map model classes) |
| Constants, roots, thresholds T1-T6, `U_crit`, `V_max`, barrier `h_min=1467`, DAG certificate | PROVED exact algebra / NUMERICAL roots / PROVED graph |
| Consumer contract DAG 37 nodes 35 edges, acyclic, no circularity, independent roots | PROVED (machine-checked) |
| Unconditional literal L10, `(E1)`, `(L10-NF)`, `B_eff<=B_L/=B_L`, `(SI+)` for actual 4D SU(2) Wilson, mass gap | OPEN |

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
