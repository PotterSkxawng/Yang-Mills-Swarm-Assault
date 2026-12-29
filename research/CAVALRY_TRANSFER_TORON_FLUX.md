# Cavalry Transfer/Toron/Flux: exact kill decisions from the transfer, principal-box, toron and flux results

## Summary card

- **Claims and labels.**
  1. **D1 (`COUNTEREXAMPLE`, abstract strictly positive reflection-positive centre-graded transfer-sequence class; not actual 4D Wilson).** Define the rational cubic convolution kernel `K_A` on `K=Z_2^3` with Walsh eigenvalues `(1, a×3, b×3, c×1)`, `a=209/12600000`, `b=19/1260000`, `c=1/200000` (`3a+3b+c=1/10000=:δ_0`). For every integer `T>=1`, `K_A^{1/T}` is symmetric, row-stochastic and strictly entrywise positive. For spectator `s in {1/2, 10^{-6}}` put `R_N^s = K_A^{1/N} ⊗ diag(1, s^{1/N})` at physical time `T_N=N`. Then:
     - for every fixed integer `t>=1`, `Tr((R_N^s)^{t}) -> 16` as `N->∞` (the full fixed-time spectrum converges to `{1}` with multiplicity 16), for both spectators;
     - the physical-time twist ratios `r_k^{(s)}(N) = Tr(C_k (R_N^s)^N)/Tr((R_N^s)^N)` are independent of `s` and `N`, equal to the exact rationals `r_1=3149989/3150315`, `r_2=149996/150015`, `r_3=209998/210021`;
     - physical-time `X_N^s = log[(1+δ_0)(1+s)]` is constant: `X_N^- = log(10001010001/10000000000) = 0.00010099499983... < c=1/8192` (so the `s=10^{-6}` branch satisfies the tuned-box bound at scale 1 for all `N`), while `X_N^+ = log(30003/20000) = 0.4055651031... > c` (fails at every `N`).
     Hence full convergence of all fixed-time untwisted traces, even together with the complete physical-time twist-ratio table, does not determine `X_N` or the tuned-box bound at the principal box.
  2. **D2 (`PROVED`, finite-slice algebra + certified 80-digit Bessel bound; `(1,1,1)`, `β=1`).** The two-sided-class lower bound proves the actual-Wilson fixed-slice ceiling `X_1>23.0356c` at `T=1`, but at `T=2` its exact bound is at most `log(1+x_2)` with `x_2 <= e^{-12}(S_2^3-1) < 2.49021×10^{-6} = 0.02040c < c` (`S_2 = ∑_{n>=0}(n+1)(c_n/c_0)^2`, `c_n=2I_{n+1}(1)`), and the bound is non-increasing in `T>=2`. Therefore this mechanism certifies `X_T>c` only at `T=1`; it yields nothing for physical time `T_N=Ns>=2`.
  3. **D3 (`PROVED` composite inequality; reduced flat-chart holonomy-rotor model, `β_eff=1`, `x=1/4`).** Under `X<=c`, the flux-gap budget forces the bounded π-periodic effective-potential oscillation to satisfy `Ω >= L+log3-x > 9.8594` (`L=log(1/δ)`), while the full degree-4 K=420 `(a=21/20,β=1)` certified non-lifting allowance is `Ω < 6.547291` (`Ω_allow in (6.547290,6.547291)`). The forced value exceeds the allowance by more than `3.31`. Thus any reduced-model datum satisfying `X<=c` at `β_eff=1` lies strictly outside the certified min-max non-lifting regime; `E_harm=2|α|` has Weyl-alcove oscillation `2√3π≈10.882796 > 9.8594`, so it is compatible and not excluded.
  4. **D4 (line-locked verdict).** The claimed exact block-class supremum `log dim H_N` is refuted on the full block/PSD class `0<=K<=e^{3β}I`: `sup_K X_T=+∞` (18-state witness `log18>log15`; for any `m`, an `m`-state diagonal construction gives `log m`); the restricted class `K=P_NKP_N` retains `log dim H_N`. The block/PSD obstruction to certifying `X_T<=c` survives and is strengthened.
- **Scope.** D1 is an exact *abstract* positive centre-graded transfer-sequence class; no actual Wilson transfer matrix is claimed. D2 is actual-Wilson finite-slice algebra only at `β=1,(1,1,1)`, `T=1`; it is not a theorem about the moving principal box. D3 is the reduced holonomy-rotor model (conditional for Wilson on the open holonomy reduction). D4 is finite-dimensional exact algebra. **All actual 4D SU(2) Wilson `(B_tun)`, `(CTL)_s`, `(P)_s`, `(P_sec)`, `(RG-LIM)`, Smith `E`, mass gap and Clay remain `OPEN`.**
- **Constants.** `c=1/8192=1.220703125×10^{-4}`; `δ=exp(c)-1=1.220777633837710765×10^{-4}`; `δ_0=1/10000`; `a=209/12600000`, `b=19/1260000`, `c_eig=1/200000`; twist numerators `3149989/3150000`, `37499/37500`, `104999/105000`; `X^- =0.0001009949998333...`, `X^+=0.405565103108...`; allowance `Ω_allow(420,1) in (6.547290,6.547291)`; forced `Ω >= L+log3-1/4 > 9.8594`; `2√3π≈10.882796`; `2^34/63^8=6.9230179388×10^{-5}<c`.
- **One-line public summary.** Exact scope-locked kill decisions: a rational positive-root transfer sequence with identical fixed-time traces and twist ratios but opposite tuned-box truth, the `T=1`-only range of the `β=1` actual-Wilson two-sided ceiling, and the toron-flux oscillation incompatibility.
- **Files.** `REPORT.md`, `checks.py` (pure Python 3 stdlib, deterministic, no file reads), `checks.log` (`SUMMARY PASS=34 FAIL=0`, exit 0).

---

## 1. D1: principal-box spectator sequence with identical fixed-time traces and twist ratios, opposite tuned-box truth

### 1.1 The rational cubic kernel

Let `K=Z_2^3`, characters `χ_e(k)=(-1)^{e·k}`. For rational `1>α>β>γ>0` define the symmetric cubic convolution kernel `K(α,β,γ)` on `K` by its Walsh eigenvalues `λ_0=1`, `λ_e=α` for the three weight-1 `e`, `λ_e=β` for the three weight-2 `e`, `λ_e=γ` for `e=111`. Its entries depend only on the Hamming weight `|x+y|`:

```
κ_0=(1+3α+3β+γ)/8,   κ_1=(1+α-β-γ)/8,
κ_2=(1-α-β+γ)/8,     κ_3=(1-3α+3β-γ)/8.
```

Choose `δ_0=1/10000`, `c_eig=δ_0/20=1/200000`, `a=11(δ_0-c_eig)/63=209/12600000`, `b=10(δ_0-c_eig)/63=19/1260000`. Then `3a+3b+c_eig=δ_0`, `0<c_eig<b<a<1`, and for `K_A=K(a,b,c_eig)` all four `κ_r>0` and row sums equal 1, so `K_A` is symmetric, strictly positive, row-stochastic, simple Perron eigenvalue 1, and `Tr K_A=1+δ_0`.

### 1.2 Lemma (`PROVED`): `K_A^{1/T}` is strictly positive for every integer `T>=1`

Write `A=-log a=11.00687...`, `B=-log b=11.10218...`, `C=-log c_eig=12.20607...`, so `0<A<B<C`, `A>C-B`, and `B-A=log(11/10)<0.096`. Put `α_T=a^{1/T}=e^{-A/T}`, `β_T=b^{1/T}=e^{-B/T}`, `γ_T=c_eig^{1/T}=e^{-C/T}`. Since `K_A` has positive eigenvalues, `K_A^{1/T}` is the symmetric matrix with eigenvalues `1,α_T×3,β_T×3,γ_T`, and its entries are `κ_r(α_T,β_T,γ_T)`.

- `κ_0>0` trivially.
- `8κ_1=1+α_T-β_T-γ_T=(1-β_T)+(α_T-γ_T)>0` because `β_T<1` and `a>c_eig`.
- `8κ_2=1-α_T-β_T+γ_T=(1-α_T)-(β_T-γ_T)`. For `T>=1`,
  `1-α_T=∫_0^{A/T}e^{-u}du >= (A/T)e^{-A/T} > (A/T)e^{-B/T}` (as `A<B`), while
  `β_T-γ_T=∫_{B/T}^{C/T}e^{-u}du <= ((C-B)/T)e^{-B/T}`. Since `A>C-B`, `8κ_2>0`.
- `8κ_3=1-3α_T+3β_T-γ_T=(1-γ_T)-3(α_T-β_T)`. Here `1-γ_T>=1-c_eig>0.99999` and
  `α_T-β_T=∫_{A/T}^{B/T}e^{-u}du <= (B-A)/T <= log(11/10)<0.096`, so `8κ_3>0.99999-0.288>0`.

Hence every entry of `K_A^{1/T}` is strictly positive for all integer `T>=1`. The check suite cross-checks `T=1..500` at 80 digits and all exact rational identities.

### 1.3 The two spectator sequences

For `s in {s_+:=1/2, s_-:=10^{-6}}` define, for `N>=1`,
`R_N^s := K_A^{1/N} ⊗ diag(1, s^{1/N})` on the 16-dimensional real space `R^8 ⊗ R^2`. Each `R_N^s` is symmetric, strictly entrywise positive, row-stochastic with top eigenvalue 1, cubic-symmetric on the `Z_2^3` centre factor, and the spectator `diag(1,s^{1/N})` carries the trivial centre character. It is reflection-positive in the abstract positive centre-graded class. Take physical box `s_box=1`, so `T_N=N`.

**(i) Fixed-time traces.** For every fixed integer `t>=1`,
`Tr((R_N^s)^t) = Tr(K_A^{t/N}) Tr(diag(1,s^{1/N})^t) = (1+3a^{t/N}+3b^{t/N}+c_eig^{t/N})(1+s^{t/N}) -> 8·2 = 16` as `N->∞`, since `x^{t/N}=exp(t log x/N)->1` for each fixed `x>0`. Both spectators have the same limit 16; the full eigenvalue multiset converges to `{1}` with multiplicity 16.

**(ii) Physical-time twisted ratios.** Since the spectator has trivial centre character, `C_k⊗I` commutes and `Tr(C_k (R_N^s)^N)=Tr(C_k K_A) Tr(diag(1,s))=Tr(C_k K_A)(1+s)`, while `Tr((R_N^s)^N)=Tr(K_A)(1+s)=(1+δ_0)(1+s)`. Therefore for every `N` and both spectators,
`r_k^{(s)}(N) = Tr(C_k K_A)/(1+δ_0)`, independent of `s` and `N`, with exact rational values `r_1=3149989/3150315`, `r_2=149996/150015`, `r_3=209998/210021`.

**(iii) Physical-time `X`.** At `T_N=N`, `(R_N^s)^N=K_A⊗diag(1,s)`, so
`Z_N^s = Tr((R_N^s)^N) = (1+δ_0)(1+s)`, `z_N^s=s`, `X_N^s = log[(1+δ_0)(1+s)]`.
For `s_-=10^{-6}`: `(1+δ_0)(1+s_-)=10001010001/10000000000=1.0001010001 < 1+c=8193/8192`, hence `X_N^-<log(1+c)<c`; this branch satisfies the tuned-box bound at scale 1 for every `N` (in fact `X_N^-` is constant `<c`).
For `s_+=1/2`: `(1+δ_0)(1+s_+)=30003/20000=1.50015 > 3/2 > 10002/10000 > 1/(1-c) > exp(c)` (using `e^c(1-c)<1` for `0<c<1`), hence `X_N^+>c` for every `N`; this branch fails at every `N`.
Thus the two sequences have the same fixed-time untwisted trace limit 16 at every `t>=1` and identical physical-time twist ratios for all `N`, yet opposite tuned-box truth. This kills any bridge deriving physical-time `X_N` or the tuned-box bound from fixed-time untwisted trace convergence plus physical-time twist data, including in the principal-box `T_N=N` regime. It is an abstract positive-class counterexample, not a 4D Wilson counterexample.

---

## 2. D2: the `β=1` two-sided ceiling is strictly a `T=1` statement

For positive diagonal trace-class `D` with ordered eigenvalues `d_0>=d_1>=...>0`, `0<m<=M`, `mI<=K<=MI`, `T_D=D^{1/2}KD^{1/2}`, the two-sided bound is
`X_T = log(Tr T_D^T/λ_max(T_D)^T) >= log(1 + (m/M)^T ∑_{i>=1}(d_i/d_0)^T)`.
At the actual-Wilson `(1,1,1)` slice, `β=1`, `D` has eigenvalues `∏ c_{n_j}` (`c_n=2I_{n+1}(1)`), `d_0=c_0^3`, multiplicities `d(n)<=∏(n_i+1)`, and `m/M=e^{-6}`. Therefore, with
`x_T := e^{-6T}(∑_{i>=1}(d_i/d_0)^T) = e^{-6T}(Tr D^T/c_0^{3T}-1)`,
`X_T >= log(1+x_T)`, and for `T>=1`
`Tr D^T = ∑_n d(n) ∏ c_{n_i}^T <= [∑_{n>=0}(n+1)c_n^T]^3`,
so `x_T <= e^{-6T}(S_T^3-1)`, `S_T:=∑_{n>=0}(n+1)(c_n/c_0)^T`.

At `T=1`, this yields `X_1>23.0356c`. At `T=2`, the check suite evaluates 80-digit Bessel series with explicit tails (`kmax=120`, geometric tail majorant) and obtains `S_2<1.120096862`, hence
`x_2 <= e^{-12}(1.120096862^3-1) < 2.49021×10^{-6} = 0.02040c < c`.
Therefore `log(1+x_2) <= x_2 < 0.02040c<c`. Since `0<d_i/d_0<=c_1/c_0<0.2402<1` for all `i>=1` and `e^{-6T}` decreases, `x_T` is non-increasing in `T`, so `x_T<=x_2<c` for every `T>=2`. Hence the two-sided mechanism cannot certify `X_T>c` for any `T>=2`; it proves the fixed-slice ceiling only at `T=1`. The actual `(1,1,1)` transfer at `T>=2` is not decided here; the physical principal box has `T_N=Ns->∞` and remains open.

---

## 3. D3: toron-flux oscillation incompatibility at `β_eff=1`

In the reduced bounded π-periodic holonomy-rotor model at `x=1/(4β_eff)`:
- (flux min-max upper bound) `E_{w=1,0} <= x+Ω`;
- (conditional orbit-gap budget under `X<=c`) `E_{w=1,0} >= L+log3`, `L=log(1/δ)=9.010852311502157...`.
Hence `X<=c` forces `Ω >= L+log3-x`. At `β_eff=1` (`x=1/4`), `Ω > 9.85946460017`.
The full degree-4 K=420 Ritz certificate at `a=21/20`, `β=1` gives `B_420(1)/δ in (697.351845,697.351916)` and `Ω_allow(420,1) in (6.547290,6.547291)`; the min-max added-potential theorem `theta(H_cl+U)>=e^{-Ω}B_K` certifies failure of the reduced-model target for every bounded SO(3)-invariant `U` with `Ω<Ω_allow`. Since
`L+log3-1/4 > 9.8594 > 6.547291`, any `X<=c` datum forces `Ω` above the largest certified K=420 allowance by more than `3.31`; the certified min-max non-lifting regime is disjoint from `X<=c`. Since `E_harm=2|α|` has alcove oscillation `2√3π≈10.882796 > 9.8594`, it is not excluded by this inequality; escape is not closed by oscillation budgets. All statements are in the reduced model; actual-Wilson transfer remains open on the holonomy reduction.

---

## 4. D4 and the kill/retain register

| Area | Exact decision | Scope | Status |
|---|---|---|---|
| Transfer/truncation | Norm-only sharp ceiling; exact two-sided optimum `C(s,μ)<=Phi` sharp and attained by two-valued multiplication `K`; actual fixed slice `β=1,T=1`: `X_1>23.0356c` **only at T=1** (D2: `<=0.02040c` for all `T>=2`). | finite slice / two-sided class; actual Wilson only `T=1` fixed slice | `PROVED`/`COUNTEREXAMPLE` class; `(B_tun)` open |
| Block/PSD no-go | Claimed full-class supremum `log dim H_N` **retracted** (18-state `log18>log15`); full class sup `+∞`; restricted `K=P_NKP_N` retains `log dim H_N`; obstruction survives. | finite-dimensional admissible class | `COUNTEREXAMPLE`/erratum; no actual-Wilson effect |
| Principal-box limits | Unbounded-time propagation `(CTL)<=>(U)+convergence on any unbounded time set`; conull irrational floor-local discontinuity; naive spatial-link coarse operator refuted and fibre/OS route repaired; `(CTL)_s` still needs actual `(U)` plus unbounded convergence. | abstract positive spectra/fibre-OS | `PROVED`/`COUNTEREXAMPLE`/erratum; `(CTL)_s` open |
| Toron | K=420 `a=21/20` failure `β>=0.088182446` (`Ω=0`), allowance `Ω<6.547291`; `E_harm` oscillation `2√3π`; D3 forces `Ω>9.8594` under `X<=c`, disjoint from allowance. | reduced flat-chart/compact models | `PROVED` certified / composite; actual Wilson open |
| Flux/twist | All-time twisted ratios determine flux-sector gaps but are blind to trivial-centre spectators; same-full-spectrum cubic pairs at `X=c`; `β_eff=1` min-max obstruction; D1 lifts spectator blindness to a principal-box sequence with identical fixed-time traces and twist ratios, opposite tuned-box truth. | abstract positive centre-graded class | `PROVED`/`COUNTEREXAMPLE`; actual data open |

---

## 5. Reproducibility and labels

`python3 checks.py` (pure Python 3 stdlib, deterministic, reads no files) exits 0 with `SUMMARY PASS=34 FAIL=0`; log in `checks.log`. Exact `Fraction` arithmetic covers all rational identities/inequalities; 80-digit `Decimal` enclosures cover `exp/log/Bessel` constants with explicit tail bounds.

**Labels.** D1: `COUNTEREXAMPLE` (abstract strictly positive reflection-positive centre-graded transfer-sequence class; not actual Wilson). D2: `PROVED` (finite-slice algebra + certified 80-digit Bessel majorant; actual Wilson structure). D3: `PROVED` composite inequality in the reduced model (conditional for Wilson on holonomy reduction). D4: `COUNTEREXAMPLE`/erratum to a finite-dimensional class theorem. All actual 4D SU(2) Wilson principal-box limits, `(P)/(P_sec)`, Smith `E`, mass gap and Clay: `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
