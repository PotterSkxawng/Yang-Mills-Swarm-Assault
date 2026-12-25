# Red-team audit of UV-transfer trajectory thresholds, T2 sharpness, and the seed-E handoff

**Date:** 2026-12-24

**Summary.** Adversarial audit of the live UV-transfer and trajectory-threshold claims finds a fixed-terminal-coupling quantifier gap in the optimized `D_*` threshold, shows that the `T2` threshold and `nu=2` slope witnesses use the relaxed allowance `|eps|<=A/2` and violate the actual two-loop DS1 bound, and confirms that the alternating-`b` T2 counterexample, the `R47` `E<3A/8` dichotomy, and the seed-`E` handoff reconciliation survive. Actual 4D SU(2) Wilson existence, UV-OS, continuum, mass gap and Clay remain open.

**Scope.** Exact band/DS1/DS2/trajectory algebra, exact rational witnesses, and conditional proof-chain bookkeeping under the deposited Smith TeX snapshot (`sec03.tex`, DOI 10.5281/zenodo.24094979, CC-BY-4.0) and prior internal seeds. No actual 4D SU(2) Wilson theorem is claimed.

## 1. Fixed-h quantifier gap in the optimized D_* threshold

Smith fixes `gamma` with `0<gamma<=min(gamma_B,e^{-10})`, `4E gamma^2<=1`, `C1 phi(gamma)<=A/2` and finitely many upper bounds `gamma<=gamma_*`, then takes `h>=h1=gamma^{-2}+2E`. For a history ending at fixed `h`, this forces `gamma>=gamma_min(h):=(h-2E)^{-1/2}`; the allowed `gamma` set is `[gamma_min(h),gamma_max]`, not downward closed to 0. Since `phi(g)=g^2(1+log(1/g))^{20}` is strictly increasing on `(0,e^{-10})`, `eta=C1 phi(gamma)` has a positive minimum at fixed `h`.

The claim that `D_*:=A+2E < R1(beta)(h-rho_*)` (with `rho_*=(2E-A)_+`) lets one choose `gamma` with `eta` small enough to satisfy `D_eta<=R1(beta)(h-rho_eta)` is therefore illegal at fixed `h`: taking `gamma<gamma_min(h)` gives `h<h1` and an empty class of admitted histories ending at `h` (vacuous), not a proof for the exact-shooting trajectory. The `D_*` criterion survives only as an `h->infinity` asymptotic or if `gamma` is fixed before taking `h` unbounded.

Exact counterinstance to the sufficient criterion at the scaled instance `A=E=10^11`, `h=1.2e12`, `beta=1/7`:
`gamma_min=1e-6`; `D_*/(h-rho_*)=(3e11)/(1.1e12)=3/11<=15/49`; but the permitted saturation `eta=A/2=5e10` gives `D_eta=3.5e11`, `rho_eta=1.5e11`, `h-rho_eta=1.05e12`, and `D_eta/(h-rho_eta)=1/3>15/49` (the exact equality is at `eta_*=9A/32`). Hence the statement that all admitted histories satisfy both comparisons "regardless of eta" is unsupported and contradicted by the paper's own sufficient criterion at permitted `eta`.

Surviving: the sharp DS1/DS2 band `(A-eta)t-2E <= u_k-u_n <= (A+eta)t+2E`; the criterion `D_eta<=R1(beta)(h-rho_eta)` for the actual `eta=C1 phi(gamma)`; the zero-error (`eps=0`) necessity witnesses at pair `(1,2)` when `D_*>R1(beta)(h-rho_*)`; and the exact R47 dichotomy `E<3A/8` (strict), where `gamma` is chosen small once before `h>=h1`. The `E>3A/8` zero-error witness `A=1e11,E=4e10,h=1.08e12`, `u=(1.24e12,1.1e12,1.08e12)`, `B=(0,1.4e11,1.6e11)`, `eps=0` is DS1/DS2/band-admissible and has `u_{N-1}-h=2e10<A/4=2.5e10`.

## 2. T2 and nu=2 sharpness versus the actual DS1 bound

The slope-`A/2` history `u_{N-j}=h+(A/2)j` with `b_j=A` has `eps_j=-A/2`. For every step `j<N`, `u_j>h>=h1>gamma^{-2}`, so `g_j<gamma`, hence `C1 phi(g_j)<C1 phi(gamma)<=A/2=|eps_j|`: the history violates the actual DS1 bound at every step. Scaled exact witness `A=1e10,E=1e9,gamma=1e-6,h=1.002e12`, `u=(h+A,h+A/2,h)`, `b=(A,A)`, `eps=(-A/2,-A/2)` satisfies DS2, band, relaxed T2 and all comparisons but fails strict DS1. The `nu=2` critical exponent survives (the actual DS1/DS2 `eps=0`, slope-`A` history diverges logarithmically); the exact slope `2/A` is a relaxed-class statement.

The T2 threshold witness `u=(h+3A/2,h)` at `E=0` (scaled `A=2.5e11,E=0,gamma=1e-6,h=1e12`) has `b_0=A` and `epsilon_0=+A/2`; since `u_0>gamma^{-2}`, `A/2>C1 phi(g_0)` and DS1 fails. Under actual DS1 the uniform upper increment is `A+eta` with `eta=C1 phi(gamma)<=A/2`, strictly below `3A/2` when `eta<A/2`. The `U1`/`U0` sharpness witness `u=(h+D',h)` at `A=E=1` uses first increment `D'=7/2`, exceeding the actual DS1/DS2 first-step maximum `A+E+A/2=5/2` (the `k=0` band constant is `E`, not `2E`). Band-class sharpness survives; actual-DS1 sharpness does not.

Surviving: the alternating-`b` T2 history `A=1e10,E=1e9,gamma=1e-6,h=1.002e12`, `b=(11A/10,9A/10)`, `eps=0`, `u=(h+2A,h+9A/10,h)` has `|B_n-nA|=E` for odd `n` and `0` for even `n`, satisfies actual DS1/DS2, has increments in `[A/2,3A/2]`, comparisons and `n0=1` tail, and refutes `T2=>STEP_INV`. Threshold formulas, piecewise `U0`, tail counts `mF=max(0,ceil(4E/A)-1)`, clamped extremal and scaled `n0=8` witness survive.

## 3. Seed-E handoff contract

An independent rerun and independent exact arithmetic confirm: `2/137=4/274`, `3/274+1/274=2/137`, sharp tolerance `(2/137-3/274)/17=1/4658`, `max_{|a|,|b|<=1}|16a-b|=17` with signed maximizers `(1,-1),(-1,1)`, overrun `3/274+17/274=10/137=5*(2/137)`, inversion norms `1/(16-2^p)`, two-box inflation `f_p=(17/15,17/7,17/3,17)`, effective rate `min(gamma,d/ln L)`, cutoff mismatch `K_true=7` versus raw `K=4` with failures at `N=4,5,6`, negative-shift counterexample `D=-1`, threshold `c=2/2055`, local-defect kernel `16*1-16=0` and `16*16=256`, and lower-bound repair `D_inf=-1/137`, `eps=3/137`. All remain abstract/conditional; actual Wilson `E` stays open.

## 4. Frontier bookkeeping erratum

The small-`E` check graph prints the frontier as `{BAL_print}` and omits the five roots named in the accompanying report: `{B5_reading,B6_reading,SMITH_4.5,SMITH_5-11,UV_FEAS}`. The expanded graph has six roots (with `BAL_print`) and excludes `R47` in the small-`E` regime. The prose frontier is correct; the printed check-graph frontier is over-compressed.

## 5. Reproduction

The companion checker uses pure Python 3 standard library with exact `Fraction` arithmetic, is deterministic, and reads no files or network; it logs **95 PASS / 0 FAIL**. It certifies the fixed-`h` arithmetic, inherited-witness erratum, DS1 counterexamples to the T2/`nu=2` witnesses, alternating-`b` survival, threshold/tail arithmetic, R47 boundary witness, expanded frontier, and handoff arithmetic. Credits: A. T. Smith (Zenodo 24094979, CC-BY-4.0) TeX snapshot; Balaban CMP papers via cited seeds; internal seed reports used as openings only.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
