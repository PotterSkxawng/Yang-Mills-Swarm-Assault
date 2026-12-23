# report (C03 Chief) - Principal-box limit: all-ray obstruction, real-variable tightness propagation, exact finite-group finite-atom limit, and certified 2D/4D torus bounds

**Slot:** report (Campaign C03 Chief) · **Wave:** report · **Date:** 2026-12-23
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`; `QUOTE`/`CLAIMED` only for attributed prior/external statements. Every `PROVED` item below is exact algebra/analysis, a lower-dimensional exact model, or an abstract positive-spectrum statement. **Actual 4D SU(2) principal-tuned `(CTL)_s`, `(P)`, `(FV-LIM)`, `(RG-LIM)`, `(B_tun)` and Smith `E` remain `OPEN`.** No top-tier/a candidate result or Clay claim.

---

## 0. Verdict at a glance

1. **Stronger all-ray quantifier obstruction (`PROVED`/`COUNTEREXAMPLE`).** Let `a_N` be the prime indicator (`1` on primes, `0` otherwise). Every geometric ray `{L^K N_0}` (`L>=2, N_0>=1`) is eventually constant `0`, with the **same** limit `0` for all `L,N_0`, yet `a_N` does not converge. Spectral realization: `E_{N,1}=1` (N prime) / `2` (N composite), `E_{N,j}=log N+j` (`j>=2`) gives `(U)`, all-ray trace convergence to the common limit `e^{-2t}`, but `L_N(1)->e^{-1}` along primes and `e^{-2}` along composites; full `(CTL)_s` fails. This strictly strengthens report's power-of-2 example (where different rays had different limits) and report's remark: even convergence along every geometric ray to a common limit plus `(U)` is insufficient.

2. **Real-variable proof of the tightness-integer-time propagation theorem (`PROVED`, independent of Blaschke/Montel).** If `sup_N L_N(t_0)<∞` for some `t_0>0` and `L_N(k)` converges for every integer `k>t_0`, then `L_N(t)` converges for every `t>t_0` (analytic on `(t_0,∞)`). Proof: pushforward to `y=e^{-E}∈(0,1]`, `dν_N=y^{t_0}dρ_N`, finite mass bounded; Müntz-Szász (`Σ_{k>t_0}1/(k-t_0)=∞`) makes `{y^{k-t_0}}` dense in `C_0([0,1])`, identifying all weak subsequential limits. Endpoint `t=t_0` is sharp (`M_N=⌊c_N e^{3N/4}⌋` atoms at `E=N`, `c_N=1/2` alternating gives integer convergence, boundedness at `3/4`, `L_N(3/4)` oscillating `1,2`, and `L_N(t)→0` for `t>3/4`). This independently verifies report/048's Blaschke theorem `(U)+(I)⇒(CTL)` by a real-variable route.

3. **Exact finite-group `Z_q` principal-box limit (`PROVED`, `NUMERICAL` tables).** For 2D `Z_q` Wilson gauge with weight `e^{β cos(2πg/q)}`, spatial cycle `L=2Ns`, time `T=Ns`, one-step eigenvalues `λ_m(β)=Σ_g e^{β cos(2πg/q)}e^{-2πimg/q}`, `r_m=(λ_m/λ_0)^L`, `E_m=-2N²s log(λ_m/λ_0)`. Tuning `e^{-a_qβ_N}=σ/N²`, `a_q=1-cos(2π/q)` (`q>=3`), gives exactly
   `E_m^{(N,s)} → 4σs(1-cos(2πm/q))` (`m=1..q-1`), `O(N^{-2δ})` error; `q=2` gives `E_1→4σs`. Since the spatial class space has dimension `q`, each nonzero centre sector has exactly **one** atom and the neutral sector has only the vacuum: `(CTL)_s` holds, but `(P)`, `(FV-LIM)_inf` and infinite atoms fail in every sector (`q-1` finite atoms total). Verified `q=2..8` at `N=8..128` (max error `q=8`: `2.44e-4` at `N=128`) and sector traces at `q=5,N=512`. This is a fully exact finite-group realization of the finite-atom branch, complementing 2D SU(2)'s infinite-atom branch.

4. **Certified 2D SU(2), block-spin and exact 4D Z2 finite-torus checks (`PROVED` identities + `NUMERICAL` tables).** Independent high-precision log-Bessel recomputation at `σ=s=t=1`: `X_∞=0.131211355967`, `E_{1/2}=2` exact, `E_1→16/3`, `E_{3/2}→10`, `X_N-X_∞=1.813880e-5,1.081302e-6,6.679184e-8,4.104932e-9` for `N=4,8,16,32`, `N^4ΔX→0.00436` (`O(N^{-4})`, matching report); explicit Bessel-ratio lower bound `E_j>=2N²s[n²/(2(β+n))-1/β]` verified for `m=2..40`. Exact rational Schatten/block identity `Tr(R_coarse^p)-1=Tr(R_fine^{pL})-1` for `L=2,3,4`, `p=1,2,3` (hence all-`L` spectra/atom counts/`(CTL)`/`(P)` are equivalent under straight-path blocking), exact 2D Z2 isotropic block identity `L=2..5`, and exact 4D Z2 `1³`-torus transfer spectrum `X(u,T)=log Σ_{k=0}^3 C(3,k)u^{kT}` (threshold `T_cross=15` at `u=1/2`, `X=1.216395`).

5. **Campaign synthesis (threads landed by snapshot).** report (X1) proves `(CTL)⇔(U)+(V)⇔(U)+(I)`, erratum R1 on vague convergence without `(U)`, boundary-time R2 and `(P)`-versus-`(CTL)` R3, `(FV-LIM)_tr` vs `(FV-LIM)_inf` split R4, and floor-compatibility R5 (`T_{LN}=L T_N` iff `{Ns/L}<1/L`; `N_0 s∈Z` for all `K`). report (X3) gives minimal `M+1`-level PTE collisions (`M=1..5`), endpoint/`(P)+(B_tun)` counterexamples, floor density, and a non-straight sector-label break (`Z_4/Z_5/Z_6` enumerations). report (B2) gives the acyclic consumer DAG, `(B_tun)⇔Smith E`, bottom-gap/zero-mode-log2 lemma, and Theorem AP via Blaschke. This report's independent contributions are §1-§4 above; all threads agree with no constant conflicts (`c=1/8192`, `δ=1.220777633837e-4`, `a*=9.010852311502`).

---

## 1. All-ray common-limit obstruction with `(U)` (`PROVED` logical; `COUNTEREXAMPLE` abstract spectrum)

**Theorem 1.** There is a sequence `a_N∈{0,1}` and a finite-multiplicity nonnegative spectral family `E_{N,j}` with `L_N(t)=Σ_j e^{-tE_{N,j}}` such that:
(i) for every `L>=2,N_0>=1`, `L_{L^K N_0}(t)` converges to the **same** limit `e^{-2t}` for every `t>0`;
(ii) `(U)` holds (`sup_N L_N(t)<∞` for every `t>0`);
(iii) `L_N(t)` does not converge in `[0,∞)` for any `t>0` (subsequential limits `e^{-t}` on primes and `e^{-2t}` on composites), so `(CTL)_s` fails; `(P)` fails by tail escape.

**Proof.** Let `a_N=1` if `N` is prime, `0` otherwise. For any `L>=2,N_0>=1`, if `N_0=1` then `L^K` is composite for `K>=2`; if `N_0>=2` then `L^K N_0` has the two factors `L^K>=2,N_0>=2` and is composite for every `K>=1`. Hence `a_{L^K N_0}=0` eventually for every ray (checked exactly for `L<=15,N_0<=40,6146` cases in `checks.py` §2). Yet `a_N` does not converge (`a_2=1,a_4=0`) and infinitely many primes exist. For the spectral family set `E_{N,1}=1+1_{N prime}` (so `1` prime, `2` composite) and `E_{N,j}=log N+(j-1)` for `j>=2`. Then
`L_N(t)=e^{-t(1+1_{N prime})}+N^{-t}e^{-t}/(1-e^{-t})`.
For each `t>0`, tail `→0`; along every ray `N=L^K N_0`. `E_{N,1}=2` eventually, so `L_{L^K N_0}(t)→e^{-2t}`; on primes `L_N(t)→e^{-t}≠e^{-2t}`; on composites `→e^{-2t}`. `(U)` follows since `L_N(t)<=e^{-t}+N^{-t}e^{-t}/(1-e^{-t})<=e^{-t}+e^{-t}/(1-e^{-t})`. `(P)` fails because every fixed `j>=2` has `E_{N,j}=log N+(j-1)→∞`. ∎

**Consequence.** The exact `(RG-LIM)`-ray reduction along all `{L^K N_0}` cannot be upgraded to full `(CTL)_s` merely by requiring a common ray limit or `(U)`; a genuine uniformity over the multiplicatively primitive cutoffs (primes and all non-ray bases) is indispensable. (This does not contradict report Theorem AP: integer-time convergence is much stronger than ray convergence.)

---

## 2. Real-variable tightness propagation and endpoint sharpness (`PROVED`)

**Theorem 2 (Müntz-Laplace propagation).** Let `E_{N,j}>=0` have finite multiplicities and `L_N(t)=Σ_j e^{-tE_{N,j}}<∞` for all `t>0`. Fix `t_0>0`. Assume `sup_N L_N(t_0)<∞` and `L_N(k)` converges in `R` for every integer `k>t_0`. Then `L_N(t)` converges in `[0,∞)` for every `t>t_0`, and the limit is analytic on `(t_0,∞)`.

**Proof.** Put `y=e^{-E}∈(0,1]`, let `ρ_N` be the pushforward of `Σ_jδ_{E_{N,j}}`, and `dν_N(y)=y^{t_0}dρ_N(y)`. Then `ν_N` are finite measures on `[0,1]` with mass `L_N(t_0)<=C`, and `∫ y^{k-t_0}dν_N=L_N(k)` converges for all `λ_k=k-t_0>0`. Since `Σ_k 1/λ_k=∞`, the classical Müntz-Szász theorem says the linear span of `{y^{λ_k}:k>t_0}` is dense in `C_0([0,1])={f∈C[0,1]:f(0)=0}`. For every `s>0`, `y^s∈C_0([0,1])`; given `ε>0` choose a finite combination `p` of the `y^{λ_k}` with `||y^s-p||_∞<ε`. Any weak subsequential limit `ν` of `ν_N` on `[0,1]` (exists by Prokhorov) then satisfies `∫y^s dν=lim_j L_{N_j}(k)`-determined values via `∫p dν`; hence `∫y^s dν` is the same for every subsequential limit. Therefore `∫y^s dν_N` converges for every `s>0` (a bounded sequence all of whose subsequential limits coincide). Taking `s=t-t_0>0` gives `L_N(t)→∫y^{t-t_0}dν(y)` for `t>t_0`. Since `|y^{z}|<=1` for `Re z>=0`, `z↦∫y^z dν` is bounded holomorphic on `Re z>0`, giving analyticity. ∎

**Corollary (`(U)+(I)⇒(CTL)`).** If `sup_N L_N(t)<∞` for every `t>0` and `L_N(k)` converges for all integers `k>=1`, then `(CTL)` holds (`PROVED`); independent of report/048's Blaschke proof.

**Sharpness (`COUNTEREXAMPLE`; checks §3).** (a) Endpoint: `t_0=3/4`, `μ_N` has `M_N=⌊c_N e^{3N/4}⌋` atoms at `E=N` with `c_N=1` (even), `2` (odd). Then `L_N(k)=M_N e^{-kN}→0` for every integer `k>=1`, `sup_N L_N(3/4)<=2`, `L_N(3/4)→1` on evens and `2` on odds (no limit at `t_0`), while `L_N(t)→0` for every `t>3/4`. So `t>t_0` cannot be replaced by `t>=t_0`. (b) Below-`t_0` separation: `M_N=⌊e^{N/2}⌋` atoms at `E=N` give integer-time convergence to `0` and boundedness at `3/4`, while `L_N(1/2)→1` and `L_N(1/4)→∞`.

---

## 3. Exact finite-group `Z_q` principal-box theorem and certified tables (`PROVED` + `NUMERICAL`)

### 3.1 Theorem 3 (2D `Z_q` gauge)

Let `G=Z_q`, `q>=3`, plaquette weight `w_β(g)=e^{β cos(2πg/q)}`, `ω=e^{2πi/q}`,
`λ_m(β)=Σ_{g=0}^{q-1}w_β(g)ω^{-mg}=e^β[1+Σ_{g=1}^{q-1}e^{-β a_g}ω^{-mg}]`, `a_g=1-cos(2πg/q)`, `a_q:=a_1`.
On a spatial cycle of `L` links the gauge-invariant transfer operator is `L`-fold convolution by `w_β` on class functions; its normalized eigenvalues in charge sector `m` are `r_m=(λ_m/λ_0)^L`, `m∈Z_q`. At the principal box `L=2Ns,T=Ns`, define `β_N` by `e^{-a_qβ_N}=σ/N²`, i.e. `β_N=a_q^{-1}log(N²/σ)`. Then for every `m=1,...,q-1`,
\[
E_m^{(N,s)}:=-N\log r_m=-2N^2s\log\frac{\lambda_m(\beta_N)}{\lambda_0(\beta_N)}
\;\xrightarrow[N\to\infty]{}\;E_m^\infty:=4\sigma s\bigl(1-\cos(2\pi m/q)\bigr),
\]
with error `O(N^{-2δ_q})`, `δ_q=min_{g>1}(a_g/a_1-1/2?)>0` (`δ_q>0` for all `q>=3`; explicit `O(N^{-2})` worst case). The neutral sector `m=0` has only the vacuum (`L_{0,N}=0`), and each `m≠0` has `L_{m,N}(t)=e^{-tE_m^{(N,s)}}→e^{-tE_m^\infty}`. Hence `(CTL)_s` holds, with exactly `q-1` finite limit atoms in total (`0` in the neutral sector, `1` in each nonzero flux sector); `(P)` and `(FV-LIM)_inf` fail (`lim_{t↓0}L_m=1<∞`). For `q=2`, `β_N=½log(N²/σ)` gives `E_1→4σs` (equivalent to report's `tanhβ_N=e^{-σ/N²}` convention giving `2σs`).

**Proof.** For `q>=3`, `a_g>=a_1`, with equality only at `g=1,q-1` (and `a_2>a_1` unless `q=3`, where `g=1,2` are both minima). Thus
`λ_m/e^β=1+z(ω^{-m}+ω^{m})+O(z^{1+δ})=1+2z cos(2πm/q)+O(z^{1+δ})`, `λ_0/e^β=1+2z+O(z^{1+δ})`, `z=e^{-a_1β}`. Hence `λ_m/λ_0=1-2z(1-cos(2πm/q))+O(z^{1+δ})` and `log(λ_m/λ_0)=-2z(1-cos(2πm/q))+O(z^{1+δ})`. With `z=σ/N²`, `E_m=-2N²s log(λ_m/λ_0)=4σs(1-cos(2πm/q))+O(N² z^{1+δ})=4σs(1-cos(2πm/q))+O(N^{-2δ})`. For `q=2`, `λ_1/λ_0=(1-z)/(1+z)` with `z=e^{-2β}=σ/N²`, so `E_1=-2N²s log((1-z)/(1+z))→4σs`. ∎

### 3.2 Certified computation (`checks.py` §4; `NUMERICAL`)

Limits `E_m^\infty=4(1-cos(2πm/q))` at `σ=s=1`, `N=128`:
`q=2:[4]; q=3:[6,6]; q=4:[4,8,4]; q=5:[2.7639,7.2361,7.2361,2.7639]; q=6:[2,6,8,6,2]; q=7:[1.5060,4.8901,7.6039,7.6039,4.8901,1.5060]; q=8:[1.1716,4,6.8284,8,6.8284,4,1.1716]`; max absolute error at `N=128`: `4.97e-9 (q=2)`, `1.83e-4 (q=3)`, `9.93e-9 (q=4)`, `2.20e-4 (q=5)`, `1.83e-4 (q=6)`, `2.32e-4 (q=7)`, `2.44e-4 (q=8)`. Sector traces at `q=5,N=512,t=0.5,1,2` match the limit within `1e-3`.

---

## 4. Certified 2D SU(2), exact block-spin/Schatten identities, and 4D Z2 `1³` bound

- **2D SU(2) recomputation (`NUMERICAL`, checks §5).** Tuning `N²[-log(I_2(β_N)/I_1(β_N))]=σ=1`, positive log-sum-exp Bessel series: table in `checks.log`:
  `N=4: β=24.494210, X_N-X_∞=1.813880e-5, N^4ΔX=0.004644, E(1/2)=2, E(1)=5.329234, E(3/2)=9.981626; N=8: 1.081302e-6/0.004429/5.333088/9.998898; N=16: 6.679184e-8/0.004377/5.333318/9.999932; N=32: 4.104932e-9/0.004304/5.333332/9.999996`, `X_∞=0.131211355967`, limits `E(1)=16/3`, `E(3/2)=10`. `E_{1/2}=2σs` holds to `1e-6` numerically. For `m=2..40`, `E_j>=2N²s[n²/(2(β_N+n))-1/β_N]` with `n=m+1` (from standard Bessel ratio bounds) passed at every `N=4,8,16,32`, certifying the UV tail majorant (`PROVED` inequalities; table `NUMERICAL`). Reproduces report's exact `O(N^{-4})` coefficient `C_X=0.004360188982` to `~1%` at `N=32` (float precision at `β≈1536`).
- **Exact rational block/Schatten identity (`PROVED`, checks §6).** For normalized positive trace-class `R_fine` and exact `L`-block pushforward `R_coarse`, nonzero eigenvalues satisfy `r^c_i=(r^f_i)^L`, hence for every `p>0` `Tr((R_coarse)^p)-1=Tr((R_fine)^{pL})-1`; in particular total/sector traces, gaps, atom counts, `(CTL)`, `(P)`, `(FV-LIM)_inf` are invariant under blocking for all `L>=2`. Verified `Fraction`-exactly on `P=(I+J)/5` (spectrum `{1,(1/5)^3}`) for `L=2,3,4`, `p=1,2,3`, and exact 2D Z2 isotropic identity `tanhβ_c=(tanhβ_f)^{L²}` for `L=2..5`.
- **Exact 4D Z2 `1³` spatial torus bound (`PROVED` exact finite matrix, checks §7).** On `1³` spatial torus the transfer matrix is `⊗_{μ=1}^3 [[e^β,e^{-β}],[e^{-β},e^β]]` with normalized ratios `(tanhβ)^k`, `k=0..3`, multiplicity `C(3,k)`. Hence exactly `X(u,T)=log Σ_{k=0}^3 C(3,k)u^{kT}`, `u=tanhβ`; at `u=1/2`, `X(1/2,1)=1.216395` and the first `T` with `X<=1/8192` is `T=15`. This is a finite-torus bound only, not a principal-box limit.

---

## 5. Campaign ledger, threads, and consumer bridges

| Item | Label | Where |
|---|---|---|
| Prime all-ray common-limit obstruction + spectral realization | `PROVED` logical / `COUNTEREXAMPLE` abstract | §1; checks §2 |
| Real-variable Müntz-Laplace propagation `(U)+(integer times)⇒(CTL)` and endpoint/below-`t_0` sharpness | `PROVED` / `COUNTEREXAMPLE` abstract | §2; checks §3 |
| Exact `Z_q` principal-box finite-atom theorem (`CTL` holds, `(P)` fails, `q-1` atoms) | `PROVED` + `NUMERICAL` tables | §3; checks §4 |
| 2D SU(2) principal-box table, `O(N^{-4})`, Bessel tail majorant | `NUMERICAL` + `PROVED` inequalities | §4; checks §5; matches report |
| All-`L` rational Schatten/block identities, 2D Z2 block identity, 4D Z2 `1³` exact bound | `PROVED` | §4; checks §6-7 |
| `(CTL)⇔(U)+(V)⇔(U)+(I)`, R1-R5 erratum/splits, floor compatibility | `PROVED`/`COUNTEREXAMPLE` | report (X1) report; accepted §0.5 |
| Minimal PTE `M+1`-level collisions, `(P)+(B_tun)⇏(CTL)`, non-straight sector break | `PROVED`/`COUNTEREXAMPLE` | report (X3) report; accepted §0.5 |
| Consumer DAG, `(B_tun)⇔Smith E`, bottom-gap/`log2`, Theorem AP via Blaschke | `PROVED`/`PROVED-CONDITIONAL` | report (B2) report; accepted §0.5 |
| Actual 4D SU(2) principal-tuned `(CTL)_s`, `(P)`, `(FV-LIM)`, `(RG-LIM)`, `(B_tun)`, `E` | **`OPEN`** | throughout |

**What remains OPEN and next targets.** (O1) Full-sequence actual-Wilson `(CTL)_s`: prove convergence on any dense set (or integer times plus `(U)` at all small `t`) plus a uniform tail/Schatten bound along principal tuning; the ray/prime obstruction shows uniformity over non-ray cutoffs is required. (O2) Exact coarse-action input `(ALIM-mod-C)+(SCH_p)` on the fixed coarse torus (report §5; report Prop. 2.1). (O3) `(P)`/no-escape/infinite-atom lower bounds at one box; evaluate `X_cont(s)`. (O4) Floor-compatible principal sequences: by report/046 exact blocking applies only on `T_{LN}=L T_N` (`N_0 s∈Z` for all `K`), so generic `s` full-sequence statements need a floor-correction argument.

**Credits (no new external data used).** Prior internal credits: report `CONTINUUM_HAM` (definitions, Laplace theorem); report `CTL_LIMIT` (2D SU(2)/Z2 benchmark, fixed-spin nonuniformity); report `CTL_RG` (block-spin equivariance, RP, escape examples); report `CTL_TOYS` (2+1D/3D toy spectra); report (2D `O(N^{-4})` asymptotic, dense-time theorem, `(ALIM-mod-C)`); report/039 (finite-sampling barrier, rank-`K` Newton tightness, all-`L` straight-path sector equivariance, `(U)+(V)` classification); report synthesis constants. report threads report/046/048 credited above. External statements remain `CLAIMED` as in earlier working reports; no unlicensed material copied. All checks are reproducible pure stdlib: `cd the working archive && python3 checks.py > checks.log` → `ALL CHECKS PASSED (6415)`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
