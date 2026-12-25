# Exact finite-group and multi-box phase boundary at 1027/1028

## Integrator card

- **Exact claims / labels.** (1) **PROVED** (exact rational arithmetic): for every finite group `G` of order `n` and every conjugation-invariant flat layer `S ⊂ Hom(Z^4,G)` with `M_S=|S|`, `E` holds iff `M_S ≤ floor(n e^{2/2055}) = n+floor(n/q)`, where `q=1/(e^{2/2055}-1)` and `1027<q<1028`. (2) **PROVED** (all finite groups, all orders): every `G` has an invariant layer of size `|G|` with `D=0` (hence `E` holds); for every `G` with `|G|≤1027`, every layer with `M_S≥|G|+1` fails `E`; at order `1028`, every finite group `G` of order `1028` admits an invariant layer of size `1029=|G|+1`, which satisfies `E`. Thus `1028` is the exact minimal group order at which a single-extra-tuple layer can hold `E`, and it does so for **all** groups of order `1028`, not only cyclic ones. (3) **PROVED + CERTIFIED** (exact orbit enumeration): explicit order-1027 layers `M=1027` (hold) and `M=1028` (fail) for `C_1027` and `C_79 ⋊ C_13`; explicit order-1028 layers `M=1029` (hold) and `M=1030` (fail) for the unique centerless group `C_257 ⋊ C_4`; fixed-central-tuple construction gives `M=1029` for every order-1028 group with nontrivial centre (checked on `C_1028`, `D_1028`, `Dic_257`). (4) **PROVED** (multi-box invariance): in the restricted-flat class the defect `D(S)=15 log(M_S/|G|)` is independent of the box side, so requiring `E` on any finite list of `m≥1` boxes (same layer, or sidewise layers `S_i` with `max_i M_i`) has the identical single threshold `floor(|G|e^{2/2055})`; the `1027/1028` boundary does not shift for any `m`.
- **Scope.** Restricted-flat finitely-valued pure-link layer class only (`Z_r(S)>0` flat layer laws, `D=15 log(M_S/|G|)`). **No actual 4D SU(2) Wilson `(R_p)`, log-defect bound, `(UPT)`, `(R_0)`, `(CB0)/(CB1)`, `E`, or mass gap is proved; every actual-Wilson target remains `OPEN`.** These flat laws are not finite-β Wilson Gibbs measures.
- **Constants.** `c=2/2055`; `e^c-1 ∈ (9.7370975757469374e-4, 9.7370975757470101e-4)`; `q=1/(e^c-1) ∈ (1027.000081103000, 1027.000081103007)`; `floor(1027 e^c)=1027`; `floor(1028 e^c)=1029`; `D(1027)=15 log(1028/1027) > 2/137` with certified margin `> 1.1522947792217307e-9`; `D(1028)=15 log(1029/1028) < 2/137` with certified slack `> 1.4192858542338760e-5`; `15 log(1030/1028) > 2/137`; staircase breakpoints `ceil(kq)=(1028,2055,3082,4109,5136)` for `k=1..5`; `1027=13·79`, `1028=4·257`; order-1027 layer decompositions `1027=1+6·13+12·79`, `1028=1+79·13`; order-1028 layers `1029=1+257·4`, `1030=1+257+193·4`.
- **Files.** `checks.py` (pure Python 3 stdlib, exact `Fraction`, deterministic, no file reads); `checks.log` (**72 PASS / 0 FAIL**, including corruption and negative controls); this report.
- **One-line public summary.** Exact all-finite-group flat-layer phase boundary: `1028` is the minimal group order where a conjugation-invariant layer of size `|G|+1` can pass `E`, it does so for every group of order `1028`, and the multi-box threshold is identical to the one-box threshold.
- **Opening exploited -> result -> ledger change.** Opening: the unclaimed exact finite-group/multi-box phase-boundary lane beyond cyclic `C_1027/C_1028` (earlier report Attack 1; earlier report cyclic boundary; earlier report flat-layer defect; earlier report staircase and two nonabelian order-1027/1028 examples). Result: universal criterion and all-group 1027/1028 theorem with certified explicit orbit layers, plus multi-box invariance. Ledger change: **C15-L6** subjective, restricted-flat class: single-order cyclic verdict sharpened to the exact all-finite-group order boundary with proof and certified orbit enumeration; actual-Wilson content remains `OPEN`.
- **Ledger item moved.** C15-L6 - Multi-box sharp thresholds and phase boundaries (`1027/1028`, `C_1028`).

## 1. Setup and universal criterion

Work in the restricted-flat pure-link class of earlier report/earlier report: `G` is a finite group of order `n`, `ℋ=Hom(Z^4,G)` is the set of commuting 4-tuples with `G` acting by simultaneous conjugation, and `S⊂ℋ` is a nonempty conjugation-invariant union of `G`-orbits with `M_S=|S|`. The associated flat-layer law has exact defect

```
D(S) = 16 log Z(S) - log Z(2S) = 15 log(M_S / n).
```

This follows from `|Flat_S(L)|=n^{L^4-1}M_S`, giving `Z_S(L)=M_S n^{-3L^4-1}` and `16(-3L^4-1)-(-3(2L)^4-1)=-15`.

**Theorem 1 (universal criterion; PROVED).** For every finite group `G` and every conjugation-invariant layer `S`,

```
E holds  ⇔  D(S) ≤ 2/137  ⇔  M_S ≤ floor(n e^{2/2055}) = n + floor(n/q),
q := 1/(e^{2/2055}-1).
```

**Proof.** `D(S)≤2/137 ⇔ log(M_S/n)≤2/2055 ⇔ M_S/n≤e^{2/2055}`. Since `M_S` is an integer, this is equivalent to `M_S≤floor(n e^{2/2055})`. Writing `e^{2/2055}=1+1/q` gives `floor(n e^{2/2055})=n+floor(n/q)`. Exact rational Taylor bounds in `checks.py` S0 prove `1027<q<1028`, `floor(1027e^c)=1027`, `floor(1028e^c)=1029` and the exact rational margins `D(1027)>2/137>D(1028)`; S1 certifies the staircase `floor(n e^c)` for `2≤n≤5135` and `ceil(kq)=(1028,2055,3082,4109,5136)`, `k=1..5`. ∎

*Constant clarification.* The ratio threshold is `e^{2/2055}-1 ≈ 9.7371×10^{-4}`. The quantity `e^{1/2055}-1 ≈ 4.8674×10^{-4}` is its square-root slack (`30 log(1+η)=2/137`), not the ratio slack `M_S/n-1`; the boundary calculations here use `e^{2/2055}`.

## 2. All-finite-group order boundary 1027/1028

**Theorem 2 (universal size-`n` holding layer; PROVED).** For every finite group `G`, the set

```
S_0(G) = { (g,1,1,1) : g∈G } ⊂ Hom(Z^4,G)
```

is conjugation-invariant and has size `|G|`; hence `D(S_0)=15 log(|G|/|G|)=0<2/137` and `E` holds.

**Theorem 3 (exact order boundary; PROVED).**

1. If `|G|≤1027`, every conjugation-invariant layer with `M_S≥|G|+1` fails `E` (since `|G| e^{2/2055}<|G|+1`). In particular `|G|+1` can never satisfy `E` below order `1028`.
2. Every finite group `G` of order `1028` admits a conjugation-invariant layer `S` of size `1029=|G|+1`, and it satisfies `E` (`D=15 log(1029/1028)<2/137`). The first possible failure at order `1028` is `M=1030` (`15 log(1030/1028)>2/137`).
3. The boundary is sharp: cyclic `C_1027` with `M=1028` fails with certified margin `>1.1522947792217307×10^{-9}`, and `C_1028` with `M=1029` holds with certified slack `>1.4192858542338760×10^{-5}` (and `C_1028`, `M=1030` fails).

**Proof of (2): classification of groups of order 1028.** Since `1028=4·257`, Sylow's theorem gives `n_257 ≡ 1 (mod 257)` and `n_257 | 4`, hence `n_257=1`. Thus `P=C_257 ◁ G` and `G=P ⋊ H` with `|H|=4`, so `H=C_4` or `V_4`. Let `φ:H→Aut(C_257)≅C_256` be the action.
- If `ker φ≠1`, choose `z∈ker φ\{1}`. Since `H` is abelian, `z` commutes with `H` and acts trivially on `P`, so `z∈Z(G)`. Then `S_0(G) ∪ {(z,z,1,1)}` is conjugation-invariant: `(z,z,1,1)∉S_0(G)` because `z≠1`, and it is fixed by conjugation. Its size is `1028+1=1029`.
- If `ker φ=1`, then `H` embeds in the cyclic group `C_256`; hence `H=C_4` and `φ` is faithful. Since `Aut(C_257)` is cyclic, the image of order `4` is unique, so `G` is the unique Frobenius group `C_257 ⋊ C_4` (action `r=241` of order `4` modulo `257`, `r^2=-1`). On the normal subgroup `P^2` embedded as `(x,y,1,1)`, conjugation scales `(x,y)` by `r^b` (`b∈C_4`); every nonzero `(x,y)` has a free orbit of size `4`. There are `(257^2-1)/4=16512≥257` such orbits. Taking any `257` of these size-4 orbits together with the identity tuple gives a conjugation-invariant set of size `1+257·4=1029`.

In the remaining case `G` abelian (`C_1028`), `Hom(Z^4,G)` has `1028^4` singleton orbits, so a layer of size `1029` exists immediately. This exhausts all groups of order `1028`. ∎

**Proof of sharp order 1027 realizations.** Groups of order `1027=13·79`: `n_79≡1 (mod79)`, `n_79|13`, so `C_79◁G`; modulo isomorphism `G=C_1027` or `G=C_79 ⋊ C_13` (unique faithful action, `r=64` of order `13` mod `79`). `C_1027` has trivial conjugation on `C_1027^4`, so any size `1028` subset is invariant and fails, while size `1027` holds. For `G=C_79 ⋊ C_13`, `S_0(G)` has size `1+6·13+12·79=1027` (hold); in `P^2` there are `(79^2-1)/13=480` free size-13 orbits, and `79` of them plus the identity give size `1+79·13=1028` (fail). `checks.py` S3-S4 construct the group laws, verify associativity/inverses on deterministic samples, enumerate the exact orbit counts `480` and `16512`, verify actual conjugation orbit sizes `13,79,4,257`, and build the literal unions of sizes `1027,1028,1029,1030`. S5 verifies the fixed-central-tuple layer for sample centre-nonzero groups `D_1028` (order `1028`, centre `r^{257}`) and `Dic_257` (order `1028`, centre `a^{257}`); the kernel argument supplies every other centre-nonzero group of order `1028`. ∎

## 3. Multi-box invariance

**Theorem 4 (multi-box sharp threshold; PROVED).** Fix a finite group `G` and a finite nonempty list of boxes (side lengths) `L_1,…,L_m` (`m≥1` arbitrary). For any conjugation-invariant flat layer `S`, the defect at each box is

```
D_{L_i}(S) = 16 log Z_S(L_i) - log Z_S(2L_i) = 15 log(M_S/|G|),
```

independent of `i` and of `L_i`. Hence `E` holds simultaneously on all `m` boxes iff `M_S≤floor(|G|e^{2/2055})`; there is no multi-box shift of `1027/1028`. If distinct layers `S_1,…,S_m` are assigned to the boxes, simultaneous `E` is equivalent to `max_i M_{S_i}≤floor(|G|e^{2/2055})`, again the same uncoupled integer threshold. This is the exact reason the restricted-flat phase boundary is insensitive to the number of test boxes even though the Wilson definition of `E` involves four tori. ∎

## 4. Checks, negative controls, and scope

`checks.py` is deterministic, pure Python 3 stdlib, exact `Fraction` arithmetic, no file reads; `checks.log` reports **SUMMARY: PASS=72 FAIL=0**. Sections: S0 exact rational exponential/log bounds and margins; S1 staircase and breakpoints; S2 rational `HOLD/FAIL` decisions and negative controls; S3 `C_79⋊C_13` explicit layers `1027` hold / `1028` fail; S4 `C_257⋊C_4` explicit layers `1029` hold / `1030` fail; S5 centre-nonzero groups `D_1028`, `Dic_257` fixed-tuple construction; S6 all-group arithmetic and multi-box side cancellation; S7 corruption suite (changed exponent, flipped inequality, wrong layer size, swapped `q` bounds) all rejected. S2.5 and S7.5 show a mutated exponent `2/2048` or `1/2055` moves the boundary and is detected; S7.1-S7.4 mutate signs and layer sizes and are rejected.

**Actual-Wilson status.** Unchanged `OPEN`: actual 4D SU(2) Wilson `(R_p)` (`p<4`), log-defect bounds (`b>1`), `(UPT)`, `(R_0)`, `(CB0)/(CB1)/(UCA)`, `E`, and mass gap. All results here are exact finite-group layers or their multi-box algebra; the flat-support obstruction (earlier report Prop. 3.4) separates these measures from finite-β Wilson Gibbs measures. No top-tier/a candidate result/Clay claim is made. Credit: earlier report (cyclic 1027/1028 boundary), earlier report (flat-layer defect and orbit formula), earlier report (staircase and nonabelian examples), earlier report (unclaimed lane identification), earlier report/earlier report (rational-bound templates). No external files fetched or copied.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
