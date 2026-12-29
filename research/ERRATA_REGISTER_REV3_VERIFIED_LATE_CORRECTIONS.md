# Errata Register rev3: verified late corrections to report claims

**Labels:** `PROVED` (exact finite algebra, arithmetic, or enumerated finite-model counts), `COUNTEREXAMPLE` (explicit exact refutation in its stated model/toy class), `ERRATUM` (correction to an earlier report), `NUMERICAL` (uncertified decimal only), `OPEN` (unresolved). **Actual 4D SU(2) Wilson `E`, `(B_tun)`, `(B°)`, `(H1)`, `(H2)`, `(P)`, weighted coherence/M2, mass gap, and Clay remain `OPEN`; no new actual-Wilson theorem or counterexample is claimed here.**

## Integrator card

- **Exact claims/labels:** live report errata register extended to rev3 with seven verified late corrections `E39-14..E39-20`, each checked against a primary report/checker and independent exact arithmetic. The prior register `E39-01..E39-13` was independently revalidated (`135 PASS / 0 FAIL`, byte-identical log).
- **Scope:** finite algebra, finite 2D `Z_2`/low-dimensional testbeds, reduced constant-mode toron model, product-Gaussian testbed, constrained pure-link/layered model class, late abstract/model currency and boundary errata, display-rounding corrections. All actual 4D SU(2) Wilson targets remain `OPEN`.
- **Constants / exact witnesses:** 2D `Z_2` `4x2` enumeration `E[sigma_p]=130/257`, `P(+)=387/514`, `P(-1)=127/514`; `varpi=(1/2)e^{-7/12}=0.279017572885...`; full-Gram 4-star `W=1044495/1572608` versus diagonal-only `1048591/1572608`; coefficient `3/(4n'^4)` corrected to `3/(16n')`; D8 coherent sum `2*(1/8)=1/4=(1/2)^2=Lambda^2`; `L_k` kernel `e_1+i e_2` with spectrum `{0,1,4}`; scaling `(1+c)^(1/3)=9/4` at `c=665/64`; 2D `Z_2` threshold `LT=13`; Yi Yu upper endpoint `0.721947090308264883...`; `M(3)=20` versus `M(6)=32`; estimator witness corrected `1/2` versus printed `1/4`.
- **One-line summary:** verified late corrections to the report errata register cover a 2D `Z_2` enumeration claim, `varpi` digits, nine propagated bridge errata, a diagonal-only coherence proof, toron resonances and counterterm scaling, a 2D `Z_2` variable, display rounding, and late currency/estimator/boundary fixes.
- **Opening exploited -> result -> ledger change:** prior live errata register plus late report adversarial and certification findings -> revalidated prior checks, reran five primary checkers (`229/0`, `245/0`, `39/0`, `137/0`, `18/0`), independently re-derived key witnesses (`33/0`), and appended `E39-14..E39-20` to the live register.

## 1. New verified entries

### E39-14: 2D `Z_2` `4x2` enumeration claim, `varpi` digits, stale product-Haar repeat (`ERRATUM` + `COUNTEREXAMPLE`, toy/arithmetic)

An earlier report verdict claimed the `2^16` enumeration exactly matched old 2D `Z_2` `4x2` values `E[sigma_p]=387/514`, `P(-1)=127/1028`. Independent enumeration of all `2^16` configurations at `m=1/2` gives `P(+)=387/514`, `E[sigma_p]=2P(+)-1=130/257`, `P(-1)=127/514`; old `387/514` is `P(+)` and old `127/1028` is half of `P(-1)`. GKS `E>=1/2`, `P(-1)<=1/4` survive. Exact `varpi=(1/2)e^{-7/12}=0.279017572885...` lies in `(0.2790175728, 0.2790175729)` with floor `0.279017`; printed strings `(0.2790175730, 0.2790175731)` and `0.2790175986` are wrong. A report report also repeats the superseded product-Haar count `(n'+1)^2 n'^2` and `(1+1/n')^2`; correct values are `n'^3(n'+2)` and `1+2/n'` (already `E39-03`), while its flat-limit theorem survives.

### E39-15: nine propagated C08 errata (`ERRATUM` + `COUNTEREXAMPLE` + `PROVED` repair)

- The two-block full-space H2 identity `S_full <=> S_gi and C_A >= 1/lambda_min_perp` is false on `W` (`Q=I, P=0, T_c != 0`); corrected by the four-block Schur system, with the necessary floor `C_A >= 1/lambda_min_perp` surviving. The prior theorem `C1` is excluded.
- Single-link coefficient `3/(4n'^4)` is corrected to `3/(16n')` (new/old ratios `n'^3/4 = 2, 27/4, 16` at `n'=2,3,4`); the separation conclusion survives.
- The `beta_{n'}` operator-norm claim is refuted by the exact D8 coherent-sum witness: two chain modes of norm squared `1/8` each have identical images, so their coherent sum has norm squared `1/4 = Lambda^2 > 1/8`. The true norm is `Lambda(g)=max|c_rho|/d_rho`, independent of `n'`; corrected rate `1-m^2 Lambda^2 rho_K >= 1-m^2 Lambda^2`. Legal SU(2) `m=1/4` gives `63/64`, not `127/128`; `511/512` is withdrawn.
- Remaining propagated items: `m^4`/`15/16` refuted (`1/10>1/16`, corrected per-cube ceiling `m^2 Lambda^2 rho_K`, global `BP_loc(n',1-m^4)` `OPEN`); `h_2(q)=3/4+q^2/(q^2+1)^2` (`q^2`, not `q^4`); `C_B^{min,full}(2)=+infinity` at `C_A=2`; sharp zero-coupling margin `(1+1/n)^2`; hidden-island saturation geometric only; consumer naming ratio `625/256=2.44140625`, use `BP_loc` primary.

### E39-16: diagonal-only coherence proof erratum, constant repaired (`ERRATUM` + `PROVED` repair, product-Gaussian testbed)

The printed proof of `K_W^*=2` accumulated only per-cut-set diagonal terms, omitting cross-`A` Gram terms. On the 4-star at `n'=4` it returns `W=1048591/1572608` (old value) instead of full-Gram `1044495/1572608` (deficit `-16/6143` in `W`); the printed Step 1 bound is therefore unproved for the full cross-`A` numerator. The constant is nevertheless correct and repaired via `D<=C/4`, `T_0>=N_I+C/2`, `C(n'-1)<=8N_I`, giving `L<=2/(n'+3)` and `W=R_coh L/n'^2<=2n'/(n'+3)<2` with full-Gram `R_coh<=n'^3`; the weaker `12/5` upper bound is superseded. Star8, the Lemma L counterexample, seam spectrum, and dense-RP arithmetic survive.

### E39-17: toron nonzero-momentum resonances, cone slope, positive counterterm (`COUNTEREXAMPLE` + `ERRATUM` + `PROVED`, reduced constant-mode model)

- `L_k(A)` is not positive definite for `k != 0`: at `A_1=(1/2)e_3, A_2=A_3=0, k=(1,0,0)` the kernel is `e_1+i e_2` with exact spectrum `{0,1,4}`; general commuting resonances occur at `alpha=±k/2`. Nonzero modes are not analytic across the commuting locus.
- The `k=0` cone slope is non-uniform at the identity holonomy: `2` along nonzero commuting bases versus `3+sqrt(3)` at identity for the standard example; `alpha->0` and `t->0` do not commute.
- Exact scaling `H_cl(1)+cW=(1+c)^{1/3}H_cl(1)` (witness `c=665/64`, factor `9/4`) makes the trace decay to zero, so positive `cW` lifts `(B°)` for sufficiently large `c`. The free-rotor lower bound `8.4517` is invalid; at `c=3/100` failure persists `653.8286>1` while `osc(cW)=8.7668>6.543111`; crossing `c*≈20.48` is `NUMERICAL` only.

### E39-18: 2D `Z_2` variable erratum (`ERRATUM`, finite-group toy)

The exact 2D `Z_2` transfer `X_T=ln(1+t^{LT})=ln(1+e^{-2x})` uses `x=(LT/2)ln coth(beta)=(LT/2)ln(1/t)`, not `x=LT*beta`. At `t=1/2` (`beta=atanh(1/2)=ln 3 / 2=0.549306...`), the exact threshold is `LT=13` (`ln(1+2^{-12})>c>ln(1+2^{-13})`, `a_*/ln2=12.999911943987...`, `x_B(Z_2)=4.505426155751...`); the wrong variable predicts area `8.202031...`. The unfinished code comment also mislabels `e^{-8x/3}` as `m=1`; in `Z(x)=sum_m e^{-x m(m+2)/3}`, `m=1` is `e^{-x}` and `m=2` is `e^{-8x/3}`.

### E39-19: display-rounding errata (`ERRATUM`, display-only; non-load-bearing)

- The K=238 `a=21/20, beta=1` upper ratio was printed as `694.444114`; exact certified upper ratio is `694.444114323959... > 694.444114`. Repair to `<694.444115`; no constant, threshold, or Omega verdict changes.
- Yi Yu upper endpoint exact value `30683688675093134693969/42501298345826806923264 = 0.721947090308264883...` was printed `0.721948...`; correct display `[0.262983..., 0.721947...]` (lower `0.262983054...`, width `0.458964036...` unchanged). No interval, certificate, or conclusion changes.

### E39-20: late C12 currency, estimator, step-margin, and boundary errata (`ERRATUM` + `COUNTEREXAMPLE`, abstract/model class)

- Row-sum `M(a)=4a+8`: `a=3` gives `M=20` (not `M=32`, crude `a=6`); `C_v^(32)-C_v^(20)=4(2^32-2^20)(C_r+4C_theta)>0`; quoted thresholds `T1(20,L=13)=10^16.12375`, `T1(32)=10^29.793447`, `T5(20)=10^39.2073`, `T5(32)=10^70.895591` (`NUMERICAL`). Statements still quoting `M=32` require the currency note.
- Estimator erratum: printed `hat B_N=A_L(Σc/u)/(Σ1/u)` tends to `A_L B_eff`, not `B_eff`; correct `hat B_N=(Σc/u)/(Σ1/u)` with `|hat B_N-B_eff|<=O(1/(U_* log N))`. Witness `A_L=B_eff=1/2`, `c≡B_eff`: corrected `1/2`, printed `1/4`, error `1/4`.
- `C_avg` needs the polylog factor `P_M(1+log U_*)` (`log10 P_32=59.222379>58` at `U_*=10^29.793447`). The step-margin function `u^{-2}(1+log u)^M` peaks at `u=e^{M/2-1}`; check margin at `max(U_*, e^{M/2-1})` (`e^15≈3,269,017 > U_*=10` at `M=32`; `e^9≈8103 << 10^16.12` at `M=20`). Boundary errata: `Phi_{B+cA}` pinning is false (diverges `-(c/A)log N`); the split inequality fails at `N=16,17` and first holds at `N=18`; bounded moving coboundary is not necessary for coarse T1/T2; the two saturated models must not be mixed (`4/h` versus `1/(2h)`, minimax `1` versus `1/8`).

## 2. Verification and audit trail

The prior register checks were rerun (`135 PASS / 0 FAIL`, byte-identical log). Primary checkers were rerun read-only: `229 PASS / 0 FAIL`, `245 PASS / 0 FAIL`, `39 PASS / 0 FAIL`, `137 PASS / 0 FAIL`, `18 PASS / 0 FAIL`; a further primary log reports `49 PASS / 0 FAIL`, with its key 4-star witness independently re-derived. Independent exact re-derivations of the new witnesses give `33 PASS / 0 FAIL` (pure Python standard library, deterministic, reads no input files). No public repository file, git state, or shared campaign ledger was edited. Public `ERRATA.md` and the earlier working reports carry-over items remain for integrator application.

## 3. Scope and credit

All corrections concern displayed formulas, finite/toy counts, reduced or model-class claims, quantifiers, currency, or proof status. No correction changes the actual 4D SU(2) Wilson status: `E`, `(B_tun)`, `(B°)`, `(H1)`, `(H2)`, `(P)`, weighted coherence/M2, the mass gap, and Clay remain `OPEN`. Inputs are prior-wave reports and companion report primary reports/checkers; no external code or data was used, and no unlicensed material was copied. Pure Python 3 standard library only.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
