# Sharp DS1/DS2 band, improved UV-transfer constants, and the exact `E < 3A_L/8` short-window threshold

**Date:** 2026-12-24

**Summary.** Keeping the actual two-loop allowance `eta = C_1 phi(gamma)` instead of its worst-case bound `A_L/2` sharpens the UV-transfer constants to `A_L + 2E` and `(2E - A_L)_+`, exposes inherited sharpness witnesses as inadmissible for the actual two-loop hypothesis, and shows that the `R47` short-window gap is exactly the parameter regime `E >= 3A_L/8`.

**Scope.** Exact band/trajectory algebra under the hypotheses of the deposited Smith TeX snapshot (`sec03.tex`, DOI 10.5281/zenodo.24094979, CC-BY-4.0), plus conditional proof-chain bookkeeping. No unconditional actual 4D SU(2) Wilson existence, continuum limit or mass gap is claimed. The numerical relation between `E` and `A_L` in the actual Wilson construction is not asserted; actual Wilson existence/UV-OS/mass gap remain open.

**Reproducibility.** `checks.py` (pure Python 3 standard library, exact `Fraction`, deterministic, no file reads or network) logs **120 PASS / 0 FAIL**.

## 1. Setting

For `0 < gamma <= min(gamma_B, e^{-10})`, `4E gamma^2 <= 1`, `C_1 gamma^2 (1+log(1/gamma))^{20} <= (1/2) A_L` and the finitely many upper bounds `gamma <= gamma_*`, put `phi(g)=g^2(1+log(1/g))^{20}`, `h_1=gamma^{-2}+2E`, `g_j^2=u_j^{-1}` and `eta := C_1 phi(gamma) <= A_L/2`. Since `phi'(g)=2g(1+log(1/g))^{19}(log(1/g)-9)>0` on `(0,e^{-10})`, `phi` is strictly increasing there. The two analytic inputs are:

- **(DS1)** `|B_{j+1}-b_j| <= C_1 phi(g_j)`;
- **(DS2)** `|B_n - n A_L| <= E` for all `n>=0`, `B_n = sum_{j<n} b_j`.

An admitted history through `N` has `u_j >= gamma^{-2}`, hence `g_j <= gamma`, so `|eps_j| := |B_{j+1}-b_j| <= C_1 phi(g_j) <= eta`, strictly when `g_j < gamma`. For `0 <= k < n <= N` and `t=n-k`,
`u_k - u_n = B_n - B_k + sum_{j=k}^{n-1} eps_j`, with `B_n-B_k in [A_L t - 2E, A_L t + 2E]` and `|sum eps_j| <= eta t`.

## 2. Sharp DS1/DS2 band

**Theorem 1.** Every admitted history through `N` satisfies, for all `0 <= k < n <= N`, `t=n-k`,
`(A_L - eta)t - 2E <= u_k - u_n <= (A_L + eta)t + 2E`.

The bounds dominate the inherited `A_L t/2 - 2E <= u_k-u_n <= 3A_L t/2 + 2E` because `eta <= A_L/2`. The constants `A_L t` and `2E` are sharp already for zero-error histories (`eps_j=0`): taking `B_n=nA_L+E`, `B_k=kA_L-E` (with `k>=1`, linear interpolation inside the strip) attains `u_k-u_n=A_L t+2E`; taking `B_k=kA_L+E`, `B_n=nA_L-E` attains `A_L t-2E`.

## 3. Errata to inherited sharpness witnesses

The inherited trajectory-sharp sharpness witnesses (`A_L=2, E=2, beta=1/7, gamma^2=1/20, h=24, u=(28,28,21,24), b=(0,6,-2), eps=(0,1,-1)`, and the second-comparison witness `A_L=2,E=2,gamma^2=1/10,u=(15,11,14),eps=(0,-1)`) are admissible only for the **relaxed** class `|eps_j| <= A_L/2`, not for (DS1):

- `eps_1 = A_L/2` occurs at `u_1=28 > 20 = gamma^{-2}`, i.e. `g_1 < gamma`; strict monotonicity of `phi` gives `C_1 phi(g_1) < C_1 phi(gamma) <= A_L/2 = eps_1`. The same violation holds at step 2 and for the second witness (`u_1=11>10=gamma^{-2}`).
- The base witness `gamma^2=1/20` also violates `gamma <= e^{-10}`. The scaled variant (`A_L=E=10^11`, `gamma=10^{-6}`, `h=1.2e12`, `u=(1.4e12,1.4e12,1.05e12,1.2e12)`) satisfies the `gamma` bound and still has `eps_1=5e10=A_L/2` at `u_1>gamma^{-2}`; the monotonicity needed is certified rationally by `e^{18}<3^{18}=387420489<10^{12} <= gamma^{-2} < u_1`, so `phi(g_1)<phi(gamma)`.
- The band-class witness `(31,51/2,29)` (`A_L=1,E=2,gamma=1/5`) has `u_0-u_1=11/2 > A_L+2E=5` and violates even the improved band with `eta=0`.
- Minor erratum: for `b=(0,6,-2)`, `B=(0,0,6,4)` has deviations `(0,-2,+2,-2)` from `nA_L=(0,2,4,6)`, not `(-2,-2,-2)`.

These witnesses remain valid in the abstract band class defined by the coarse band alone, but not for actual (DS1) histories.

## 4. Improved all-prefix UV-transfer theorem

Let `h >= h_1` and let an admitted history end at `u_N=h`. Put `rho_eta=(2E-A_L+eta)_+`, `D_eta=A_L+eta+2E`, and `rho_*=(2E-A_L)_+`, `D_*=A_L+2E`.

**Theorem 2.** (i) For all `0<=k<=N`, `u_k >= h - rho_eta`. (ii) If `eta<=A_L` and `D_eta <= R1(beta)(h-rho_eta)`, where `R1(beta)=beta(2+beta)`, then for all `0<=m<n<=N`, `t=n-m`,
`g_n <= (1 + D_eta t/(h-rho_eta))^{1/2} g_m <= (1+beta) sqrt(t) g_m` and `g_m <= (1+beta) g_n`.

*Proof.* From Theorem 1, `u_m-u_n <= D_eta t` for `t>=1`, and `u_m,u_n >= h-rho_eta`; hence `g_n^2/g_m^2 = u_m/u_n <= 1+R1(beta)t <= (1+R1(beta))t = (1+beta)^2 t`. Also `u_n-u_m <= 2E <= D_eta`, so `g_m^2/g_n^2 = u_n/u_m <= 1+D_eta/(h-rho_eta) <= 1+R1(beta) = (1+beta)^2`. ∎

Since `eta<=A_L/2`, `D_eta<=D'=3A_L/2+2E` and `rho_eta<=rho=(2E-A_L/2)_+`, so this criterion is implied by the inherited `D' <= R1(beta)(h-rho)` and can be strictly weaker. At `A_L=E=10^11`, `gamma=10^{-6}`, `h=1.2e12`, `beta=1/7` the inherited condition fails (`D'/(h-rho)=1/3 > 15/49`) while `D_eta/(h-rho_eta)<=15/49` holds for every `eta <= 9A_L/32=2.8125e10` (at `eta=10^{10}`: `31/109 <= 15/49`). Since `C_1 phi(gamma) -> 0` as `gamma -> 0`, the inherited assertion that failure of `D' <= R1(h-rho)` yields a (DS1) counterexample is false in general.

**Theorem 3 (sharp optimal threshold).**
- If `D_* < R1(beta)(h-rho_*)`, choose an allowed `gamma` with `eta=C_1 phi(gamma)` small enough that `D_eta <= R1(beta)(h-rho_eta)`; then both comparisons hold for every admitted history.
- If `D_* > R1(beta)(h-rho_*)`, then for every allowed `gamma` there is an admitted zero-error history (`eps=0`, hence satisfying (DS1) for every `C_1`) satisfying DS2 with terminal `u_N=h` for which the first comparison fails. For `2E>A_L` take `N=3`, `u_3=h`, `u_2=h+A_L-2E`, `u_1=h+2A_L`, `u_0=h+3A_L-E`, with `B=(0,A_L-E,2A_L+E,3A_L-E)`; then `h=h_1` gives `u_2=gamma^{-2}+A_L`, all window sums lie in `[A_L t-2E,A_L t+2E]`, and `u_1/u_2 = 1+D_*/(h-rho_*) > (1+beta)^2`. For `2E<=A_L` take `N=2`, `u=(h+2A_L+E, h+A_L+2E, h)`, `B=(0,A_L-E,2A_L+E)`. At equality a small positive two-loop error `eps_1<=C_1 phi(g_1)` makes the failure strict.
- Certified instances: `(A_L,E,gamma,h,beta)=(10^11,2e11,10^{-6},1.4e12,1/7)` gives `D_*/(h-rho_*)=5/11>15/49` and `u=(1.5e12,1.6e12,1.1e12,1.4e12)`, `B=(0,-1e11,4e11,1e11)` with `u_1/u_2=16/11>64/49`; `(2e11,1e11,10^{-6},1.2e12,1/7)` gives `D_*/h=1/3>15/49` and `u=(1.7e12,1.6e12,1.2e12)`, `B=(0,1e11,5e11)` with `u_1/h=4/3>64/49`.

Power sums improve correspondingly: for `nu>2`, `sum_{j<=n} g_j^nu <= g_n^nu + 2^{nu/2+1}/((A_L-eta)(nu-2)) g_n^{nu-2}`, and the lower-window threshold `m >= 2E/(3A_L/4-eta)` tends to `ceil(8E/(3A_L))`.

## 5. Exact short-window threshold and R47 dichotomy

**Theorem 4.**
1. **`E < 3A_L/8`.** Choose an allowed `gamma` with `eta <= 3A_L/4-2E` (and `eta<=A_L/2`). Then for every admitted history ending at `h` and every `m=N-k>=1`,
   `u_k-h >= (A_L-eta)m-2E >= (3A_L/4)m-2E >= A_L m/4`,
   `u_k-h <= (A_L+eta)m+2E <= (A_L+eta+2E)m`.
   Thus both halves of the literal two-sided bound (0.31) hold at every step (upper constant `(A_L+eta+2E)/log L`, lower constant `A_L/4=(c_G/4)log L`). Balaban's printed Theorem 1 with hypothesis (0.31) applies directly; the R47 reading is not needed.
2. **`E > 3A_L/8`.** For every allowed `gamma`, the zero-error history `u=(h+2A_L-E, h+A_L-2E, h)` with `h=h_1`, `B=(0,A_L+E,2A_L-E)` satisfies DS1/DS2, the sharp band with `eta=0`, admissibility and terminal `u_2=h`, yet `u_1-h=A_L-2E<A_L/4`. The literal lower half of (0.31) fails at the last step inside the DS1/DS2 class.
3. **`E = 3A_L/8`.** Adding `eps_1=-c` with `0<c<=C_1 phi(g_1)` preserves DS1/admissibility and gives strict failure `u_1-h=A_L/4-c<A_L/4`. Hence the exact condition for the literal lower half on all windows is the strict inequality `E < 3A_L/8`.
4. Certified instances: `(A_L,E)=(10^11,4e10)` gives `u=(1.24e12,1.1e12,1.08e12)`, `B=(0,1.4e11,1.6e11)` with `u_1-h=2e10<A_L/4=2.5e10`; `(A_L,E,eta)=(2,1/2,1/4)` gives `(A_L-eta)m-2E=1.75m-1>=0.5m=A_L m/4` for all `m>=1`, while the coarse band gives only `0` at `m=1` (the inherited `2E-A_L/4=1/2` shortfall is an artifact of the `|eps|<=A_L/2` relaxation).

**Chain consequence.** Keeping the other inherited source premises explicit, the existence-core frontier is `{printed Balaban package, Smith §4.5, Smith §5-11, the named (B5)/(B6) readings}` when `E<3A_L/8` (R47 removed), and still contains `R47` (or a replacement terminal-window inequality) when `E>=3A_L/8`, where the literal lower bound is certified false in the DS1/DS2 class. This concerns the conditional proof chain only; actual 4D SU(2) Wilson existence and mass gap remain open.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
