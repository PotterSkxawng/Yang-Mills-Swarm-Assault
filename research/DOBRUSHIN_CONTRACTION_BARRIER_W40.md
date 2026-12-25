# Dobrushin-contraction resampling-Poincaré barrier and sharp binary-pair boundary

## Integrator card

- **Exact claims / labels**
  1. **Dobrushin-Glauber barrier (`PROVED`, imported theorem with independent finite-product audit; Wu 2006 / Lean formalization).** On a finite product space `Ω=∏_{i∈I} Ξ_i` with strictly positive probability law `μ`, let `P_i f=E_μ[f|X_{-i}]`, `E_1(f)=Σ_i E_μ Var_μ(f|X_{-i})`, and `λ_1(μ)=inf_{f nonconstant} E_1(f)/Var_μ(f)`. Define the Dobrushin influence matrix `C_{ij}=sup_{x,x' differing only in coordinate j} TV(P_i(.|x_{-i}),P_i(.|x'_{-i}))` (`C_{ii}=0`), its Perron root `rsp(C)`, and the row-sum majorant `γ_row=max_i Σ_j C_{ij}`. Then for every real `f`,
     `E_1(f) ≥ (1-rsp(C)) Var_μ(f)`, hence `λ_1(μ) ≥ 1-rsp(C) ≥ 1-γ_row`.
     In particular, a uniform Dobrushin-contraction family `rsp(C_k)≤γ<1` admits no fine/fibre-type witness with `E_1/Var→0`. This closes the explicitly open "local conditional bound plus Dobrushin/mixing contraction" barrier item for the finite-product class.
  2. **Sharpness family (`PROVED`, exact rational certificates).** For the exchangeable binary pair `μ_A,B(00)=μ_A,B(11)=A/(2(A+B))`, `μ_A,B(01)=μ_A,B(10)=B/(2(A+B))`, with `g=|A-B|/(A+B)`, one has `C=[[0,g],[g,0]]`, `rsp(C)=g`, and exact equality `λ_1(μ_A,B)=1-g`, attained by the bounded witness `f=x_1+x_2` (`E_1(f)/Var(f)=1-g`). Thus the factor `1-rsp(C)` is sharp for every `g∈[0,1]`; `g=0` is product (`λ_1=1`), `g→1` approaches the parity boundary `λ_1=0`, and `B=0` gives exact parity `E_1(x_1)=0<Var(x_1)=1`.
  3. **Separation from local conditional-density bounds (`PROVED` / `COUNTEREXAMPLE`, model class).** The Curie-Weiss law `μ_{N,β}(x)∝exp(β(Σx_i)^2/(2N))` on `{±1}^N` has every one-site conditional density in `[1−tanhβ,1+tanhβ]` independent of `N` (the earlier counterexample), yet its Dobrushin row coefficient satisfies `γ_N≤(N−1)β/N<β` and `γ_N→β` as `N→∞`. Hence for fixed `β<1` it lies in the barrier class with `λ_1≥1−β>0`; for fixed `β>1` it leaves the class (`γ_N>1` for all large `N`) precisely where its resampling constant degenerates. Local conditional-density boundedness alone does not control `γ`; adding Dobrushin contraction restores a dimension-free barrier.
  4. **Full-support boundary and strict examples (`PROVED`, exact checks).** Tilted parity on `{±1}^3`, `p_ε(x)∝1+ε x_1x_2x_3`, has `γ_row=2ε`; at `ε=1/4` (`γ=1/2<1`, full support, non-Gaussian) the barrier gives `λ_1≥1/2`; at `ε=1/2`, `γ=1` (boundary of uniqueness) although full support and `λ_1>0` remain. Exact rational PSD certificates also pass for asymmetric positive laws and exchangeable Curie-Weiss-type weights on `N=2,3,4`.
- **Scope:** finite product probability spaces with strictly positive law (finite-state spin/Gibbs models, binary and general finite fibers); in the torus language this covers product coordinate blocks, in particular singleton/block resampling `E_1=Σ_i E Var(f|X_{-i})`. It is **not** a theorem about continuous-spin or actual 4D SU(2) Wilson measures; actual Wilson `(GC*_1)`, `(CD-poly-W)`, `(CD-subexp-subseq-W)`, `(SVG-W)` remain `OPEN`. Singular-support boundary (parity) is checked separately by direct enumeration, not by the strictly-positive theorem.
- **Constants:** `C_{ij}` TV influence; `rsp(C)≤γ_row=max_i Σ_j C_{ij}` (Gershgorin/Perron-Frobenius); binary pair `g=|A-B|/(A+B)`, `λ_1=1−g`, witness `f=x_1+x_2`; product `λ_1=1`; parity `g=1, λ_1=0`; tilted parity `γ=2ε`; Curie-Weiss `γ_N→β`.
- **Files:** `REPORT.md`, `checks.py`, `checks.log` (pure Python 3 stdlib, exact `fractions.Fraction`, deterministic; **52 PASS / 0 FAIL**, exit 0).
- **One-line public summary:** A finite-product Dobrushin-contraction condition gives the dimension-free non-Gaussian barrier `E_1(f)≥(1−rsp(C))Var(f)≥(1−γ_row)Var(f)`, sharp on an exact exchangeable binary-pair family with `λ_1=1−g`, and separates this barrier from local conditional-density boundedness (Curie-Weiss leaves the class at `β>1`); actual 4D SU(2) Wilson remains open.
- **Opening exploited:** the local-conditional-density vs resampling-Poincaré separation (Curie-Weiss and smooth rotor counterexamples) and its explicitly open item asking for a dimension-free barrier under an added mixing/Dobrushin contraction condition; the exact operator identity `E_n(f)=n^{-4}Σ_x E Var(f|F_{V_x^c})`; and the bounded-density all-chaos barrier (whose joint-density hypothesis is replaced here by a local contraction condition).
- **Ledger item moved:** C16-L3 non-Gaussian/resampling-Poincaré barrier class: the local-conditional + Dobrushin frontier moves from `OPEN` to `PROVED` for finite-product spaces with explicit constant `1−rsp(C)` and sharp equality family; actual-Wilson status unchanged `OPEN`.

---

## 1. Result in context

Earlier work established three corners of the resampling-Poincaré landscape for `E_1^μ(f)=Σ_i E_μ Var_μ(f|X_{-i})` on product spaces:

1. product `μ`: `E_1(f)≥Var(f)` (`λ_1=1`);
2. bounded-spectrum Gaussian fields: `E_1(f)≥(m/M)Var(f)` for all `f`;
3. joint bounded-density tilts `0<a≤dμ/dν≤b`: `E_1^μ(f)≥(a/b)Var_μ(f)`;
4. local one-site conditional densities bounded in an `N`-independent interval are **not** sufficient: Curie-Weiss (discrete) and the smooth mean-field rotor have bounded one-site conditional ratios yet `λ_1→0`.

The remaining natural question was whether adding an explicit contraction/mixing hypothesis on the one-site conditional kernels yields a dimension-free all-observable barrier. Here the answer is affirmative in the finite-product Dobrushin uniqueness class, with the sharp constant `1−rsp(C)`.

**Theorem 1 (Wu's Dobrushin-Poincaré inequality; imported and audited).** Let `I` be finite, `Ω=∏_{i∈I} Ξ_i` a finite product space, and `μ` a strictly positive probability law on `Ω`. For `i∈I`, let `P_i` be the single-site heat-bath kernel/conditional expectation onto `σ(X_{-i})`, and define

    C_{ij} = sup { TV(P_i(·|x_{-i}), P_i(·|x'_{-i})) : x_{-i}, x'_{-i} differ only at coordinate j },   i≠j,  C_{ii}=0,

    E_1^μ(f) = Σ_{i∈I} E_μ Var_μ(f | X_{-i}) = Σ_{i∈I} ⟨f, (I-P_i) f⟩_{L²(μ)}.

Then for every `f:Ω→R`,

    (1 - rsp(C)) Var_μ(f) ≤ E_1^μ(f),        hence        λ_1(μ):=inf_{f nonconstant} E_1^μ(f)/Var_μ(f) ≥ 1 - rsp(C) ≥ 1 - γ_row.

*Attribution.* This is Theorem 2.1 of Liming Wu, "Poincaré and transportation inequalities for Gibbs measures under the Dobrushin uniqueness condition", arXiv:math/0611635, Annals of Probability 34(5) (2006), 1960-1989, `https://arxiv.org/abs/math/0611635`, DOI `10.1214/009117906000000368`. The same inequality has an independent Lean formalization in `google-deepmind/formal-papers`, file `PaperLib/Probability/StatisticalMechanics/DobrushinPoincare.lean`, theorem `wu_dobrushin_poincare` (plus the random-scan form `one_sub_perronRoot_div_card_le_one_sub_secondEigenvalue_heatBathScan` and the sharp binary witnesses `dobrushin_poincare_uniformBoolPairDist_sharp`, `dobrushin_poincare_coupledBoolPairDist_sharp`), retrieved from the repository's `main` branch; cite-only, no code copied. That file cites M. C. H. Choi, arXiv:2609.15023 (2026), CC BY 4.0, as its source.

*Finite-product audit of the statement.* In this setting `E_1(f)=Σ_i (||f||²−||P_i f||²)` because each `P_i` is an orthogonal projection in `L²(μ)`, and `λ_1(μ)=|I|(1−||P̄||_{L²_0})` where `P̄=|I|^{-1}Σ_i P_i` is the random-scan heat-bath operator. Equivalently, `|I|(1−λ_2(Q_scan))=λ_1(μ)`; multiplying the random-scan estimate `(1−rsp(C))/|I|≤1−λ_2(Q_scan)` by `|I|` gives Theorem 1. The row-sum corollary uses `rsp(C)≤||C||_∞=γ_row` for nonnegative matrices (Perron-Frobenius/Gershgorin). In our exact checks we verify the quadratic-form certificate `Q−(1−γ_row)Cov ⪰ 0` on finite spaces directly, independently of any spectral calculation.

*Interpretation for the campaign target.* If a sequence of finite-product models has `rsp(C_k)≤γ<1` uniformly, then `λ_1(μ_k)≥1−γ>0`; no bounded gauge-invariant (or any) observable can have `E_1/Var→0`. Any witness sequence must therefore have `rsp(C_k)→1` at least; the bound is an explicit necessary diagnostic for non-Gaussian resampling failures. This is the local-contraction analogue of the Gaussian (`m/M`) and bounded-density (`a/b`) barriers, and it covers non-Gaussian, nonlinear, higher-chaos, and fibre-type observables because the proof is on all of `L²(μ)`.

---

## 2. Sharpness: exact exchangeable binary-pair family

Let `Ω={±1}²`, and for `A>B≥0` set

    μ(+,+)=μ(−,−)=A/(2(A+B)),     μ(+,−)=μ(−,+)=B/(2(A+B)),     g=(A−B)/(A+B)∈[0,1).

Equivalently, given `X_2=x_2`, `X_1` is `+x_2` with probability `(1+g)/2` and `−x_2` with probability `(1−g)/2`. Hence the single-site kernels satisfy

    P_1(X_1=x_1|X_2=x_2) = P_2(X_2=x_2|X_1=x_1) = (1+g x_1 x_2)/2.

Changing the other coordinate flips the conditional probability by `g`, so `C_{12}=C_{21}=g` and `rsp(C)=g` exactly.

Take the bounded observable `f(x)=x_1+x_2`. On the one hand,

    E_μ[X_1|X_2=x_2]=g x_2  ⇒  Var_μ(X_1)=1,  E_μ[Var_μ(X_1|X_2)]=1−g²,
    E_1(f)=E Var(f|X_2)+E Var(f|X_1)=2(1−g²),
    Var_μ(f)=2+2E[X_1X_2]=2+2g=2(1+g),
    E_1(f)/Var_μ(f) = (1−g²)/(1+g) = 1−g.

On the other hand, Theorem 1 gives `λ_1(μ)≥1−rsp(C)=1−g`. Therefore

    λ_1(μ_{A,B}) = 1 − g = 1 − |A−B|/(A+B).

Boundary cases: `A=B` (`g=0`) is uniform product on `{±1}²`, `λ_1=1` (attained by linear `x_1`); `B=0` (`g=1`) is uniform even parity, `E_1(x_1)=0` and `Var(x_1)=1`, so `λ_1=0` and the bound `1−rsp(C)=0` is still exact. Thus the constant `1−rsp(C)` cannot be improved for any `g∈[0,1]`. Notice that the witness is nonlinear (`x_1+x_2` is linear in the pair model, but the exact pair equality is what calibrates the constant; the bound itself applies to all nonlinear `f`).

Exact rational certificates in `checks.py` cover `A:B=1:1, 3:1, 9:1, 99:1, 999:1` (`g=0,1/2,4/5,49/50,499/500`), verifying `γ=g`, `Q−(1−g)Cov⪰0` by exact congruence elimination, and `f=x_1+x_2` equality; the parity boundary `B=0` is checked directly (`E_1(x_1)=0`, `Var=1`).

---

## 3. Separation from local conditional-density bounds (Curie-Weiss)

Recall the discrete Curie-Weiss law on `{±1}^N`:

    μ_{N,β}(x) ∝ exp(β S(x)^2/(2N)),    S(x)=Σ_{i=1}^N x_i.

Its one-site conditional density with respect to uniform satisfies

    P_{N,β}(X_i=x_i|X_{-i}=x_{-i}) = (1 + x_i tanh(β S_{-i}/N))/2 ∈ [(1−tanhβ)/2, (1+tanhβ)/2],

so the conditional **density ratio** relative to uniform is in `[1−tanhβ,1+tanhβ]`, independent of `N` and `x_{-i}`. Nevertheless its Dobrushin influence entries are

    C_{ij} = max_{s} (1/2)|tanh(β(s+2)/N)−tanh(β s/N)|  ≤ (1/2)(2β/N)=β/N   (i≠j),

using `|tanh'|≤1`. Hence

    γ_N = max_i Σ_{j≠i} C_{ij} ≤ (N−1)β/N < β.

Moreover the bound is asymptotically sharp: take `s=0` when `N` is odd (or `s=1` when `N` is even) and use `tanh(2β/N)≈2β/N`; then `C_{ij}≈β/N` and `γ_N→β` as `N→∞`. Consequently:

- if `β<1`, then for every `N` (indeed `γ_N≤β<1`), Theorem 1 gives `λ_1(μ_{N,β})≥1−β>0` (a uniform positive all-observable lower bound that is consistent with the paramagnetic phase);
- if `β>1`, then `γ_N→β>1`, so for all sufficiently large `N` the Curie-Weiss law lies **outside** the Dobrushin uniqueness class, precisely where the known magnetization witness gives `λ_1≤E_1(S)/Var(S)=O(1/N)→0`. No contradiction with the local conditional-density counterexample is possible;
- `β=1` is the boundary `γ_N→1`.

Thus the Dobrushin contraction condition is a genuine global control missing from one-site conditional-density boundedness: the conditional-density interval `[1−tanhβ,1+tanhβ]` is fixed as `N→∞` even at `β>1`, but the row-sum influence grows to `β>1`. Equivalently, bounded local conditional densities do not imply `rsp(C)<1`; when they do, the barrier holds.

---

## 4. Additional exact tests and boundary examples

- **Product baselines (`N=2,3,4`):** `γ=0`, `Cov−(1−0)Cov=Cov` PSD, `Q−Cov` PSD (strict on interactions), `λ_1=1` attained by linear functions. Product `Q` is not equal to `Cov` on nonlinear functions: for `f=1_{X=00}` on `N=2`, `E_1=1/4>Var=3/16`; the general product bound is `E_1=Σ_A |A| ||f_A||²≥Σ_A ||f_A||²=Var`.
- **Tilted parity on `{±1}³`:** `p_ε(x)∝1+ε x_1x_2x_3` (`0<ε<1`) is full support. For `i≠j`, flipping `x_j` flips `x_1x_2x_3`, so `C_{ij}=ε` and `γ_row=(N−1)ε=2ε`. At `ε=1/4`: `γ=1/2`, strict Dobrushin contraction, exact `Q−(1/2)Cov⪰0` certificate, hence `λ_1≥1/2`. At `ε=1/2`: `γ=1`; the row-sum bound is vacuous, yet `Q` itself is PSD and the actual `λ_1>0` (finite strictly positive law); this shows `γ_row=1` is a boundary of the theorem's hypothesis, not of positivity.
- **Curie-Weiss-type rational weight table:** for exchangeable `N=2,3,4` laws with rational weights depending on `|S|` (ratio `R` between `|S|=N` and the remaining spin sum), exact `γ_row` and PSD certificates pass: `N=2,R=3: γ=1/2`; `N=2,R=9: γ=4/5`; `N=3,R=4: γ=3/5`; `N=3,R=9: γ=4/5`; `N=4,R=3: γ=3/4`; `N=4,R=5: γ=1` (boundary vacuous).
- **Asymmetric non-symmetric positive law on `{0,1}³`:** weights `(1,2,3,5,7,11,13,17)` give `γ_row=3/20`, exact `Q−(1−γ_row)Cov⪰0` certificate (strictly positive pivots), demonstrating the theorem beyond permutation-symmetric/exchangeable examples and beyond `rsp=γ_row` equality trivially assumed by symmetry.

All assertions above were checked with exact `Fraction` arithmetic in `checks.py`; no floating point enters any certificate.

---

## 5. Checks, corruption controls, reproducibility

`checks.py` (pure Python 3 stdlib, deterministic, no external imports beyond `fractions`, `itertools`, `sys`, `os`, `math`) builds the exact probability weights, the single-site conditional probabilities, the influence matrix `C`, the quadratic forms `Q` (for `E_1`) and `Cov` (for `Var`) on the full finite space, and tests positive semidefiniteness of `Q−(1−γ_row)Cov` by exact symmetric congruence elimination (rational pivots). It also evaluates exact witnesses and runs corruption controls.

Sections in `checks.log` (52 PASS / 0 FAIL, exit 0):

1. product baselines `N=2,3,4` (`γ=0`, PSD, linear witness ratio `1`, interaction strictness);
2. sharp exchangeable binary-pair family `A:B=1:1,3:1,9:1,99:1,999:1` (`γ=g`, PSD, witness ratio `1−g`, equality form zero);
3. parity boundary (`γ=1`, `E_1(x_1)=0`, `Var=1`);
4. tilted parity `N=3, ε=1/4,1/2` (`γ=2ε`, PSD, strict/boundary distinction);
5. exchangeable rational-weight `N=2,3,4` table and asymmetric positive `N=3` law (PSD certificates, row-sum bound);
6. corruption controls: shrinking `γ` by `1/10` on the `g=49/50` pair must fail PSD (negative pivot); claiming `λ_1≥11/10` on product must fail; using `f=x_1` instead of `x_1+x_2` on the pair (ratio `1−g^2≠1−g`) is detected;
7. constant-conversion audit `λ_1=N(1−λ_2(Q_scan))≥1−rsp(C)≥1−γ_row`.

Run from the report directory: `python3 checks.py` (writes `checks.log`, exit 0 expected). For the finite checks, the exact rational PSD certificates are self-contained proof of the inequality `Q−(1−γ_row)Cov⪰0` for the tested laws, independent of the imported theorem; the imported theorem supplies the general statement for arbitrary positive finite-product laws.

---

## 6. Scope, non-claims, and ledger change

**What changed for the ledger item.** C16-L3 asked for bounded-density/resampling-Poincaré barriers all chaos and smooth non-Gaussian/covariance counterexamples. The previously open local-conditional-density + mixing/Dobrushin frontier is now settled for finite-product probability spaces by the explicit all-observable barrier `E_1(f)≥(1−rsp(C))Var(f)≥(1−γ_row)Var(f)`, with exact sharpness family `λ_1=1−g`. The barrier applies to all nonlinear, oscillatory, block/fibre, and higher-chaos observables. The Curie-Weiss/rotor counterexamples remain valid for conditional-density-only hypotheses, and the Curie-Weiss computation shows they exit the Dobrushin class exactly at `β>1` (asymptotically `γ_N→β`).

**What is not claimed.** This is a finite-product model-class theorem (and imported external theorem), not a theorem about continuous-group lattice gauge theory or actual 4D SU(2) Wilson. Actual Wilson one-site heat-bath conditionals are not known to satisfy a uniform Dobrushin contraction `rsp(C_k)≤γ<1` along the UV wing; at weak coupling local conditionals concentrate and Dobrushin row sums can exceed 1, so the barrier does not close `(GC*_1)`, `(CD-poly-W)`, `(CD-subexp-subseq-W)`, or `(SVG-W)`. It does isolate a sharp necessary condition for any future finite-product non-Gaussian witness: `rsp(C_k)→1`; and it gives a clean separator between local conditional-density bounds and genuine contraction.

**Explicit final labels.** Wu's Dobrushin-Poincaré inequality as stated for finite-product positive laws: `PROVED` (imported source theorem / independent Lean formalization; statement matches via the exact identity `λ_1=N(1−λ_2(Q_scan))`). Exact exchangeable-pair sharpness `λ_1=1−g`, parity boundary, product baseline identities, tilted-parity `γ=2ε`, Curie-Weiss `γ_N≤(N−1)β/N` and `γ_N→β`, and all rational PSD certificates: `PROVED` / exact finite arithmetic. Local-conditional-density-only sufficiency: `COUNTEREXAMPLE` (Curie-Weiss/rotor, inherited model class). Actual 4D SU(2) Wilson `(GC*_1)/(CD-poly-W)/(CD-subexp-subseq-W)/(SVG-W)`, mass gap, and Clay problem: `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
