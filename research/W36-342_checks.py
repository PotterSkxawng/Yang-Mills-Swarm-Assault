#!/usr/bin/env python3
"""earlier report exploit of earlier report KS_4D: pure-stdlib deterministic checks and tables.

Reads:
  tables/ks4d_inputs/out_*.json, truncation_shifts.csv, eig_111_A2.log
  logs/eig_n2_N6.log, eig_n3_N6.log, eig_n3_N5.log, eig_n4_N{5,6,7,8}.log, eig_n4_N8_hi.log
  logs/eig_113_A1.log
Writes derived CSVs into tables/ (a4_spectrum_summary.csv, truncation_shifts_A3_A4.csv,
twist_trace_table.csv, tau_star_table.csv, geometry_113_A1.csv).
NUMERICAL / TOY only; EXACT where a finite-dimensional identity is verified.
"""
import os, json, math, itertools, collections

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
INP = os.path.join(ROOT, 'tables', 'ks4d_inputs')
LOG = os.path.join(ROOT, 'logs')
OUT = os.path.join(ROOT, 'tables')
C = 1.0 / 8192.0
DELTA = math.exp(C) - 1.0
LOG1D = math.log(1.0 / DELTA)
RMIN = (1.0 - DELTA) / (1.0 + DELTA)
BUDGET = 8.0 * DELTA / (1.0 + DELTA)

ALLK = list(itertools.product([0, 1], repeat=3))

def sec_key(s):
    return tuple(int(x) for x in s.strip('()').split(','))

def load_json(name):
    d = json.load(open(os.path.join(INP, name)))
    res = {}
    for ts, dv in d['results'].items():
        res[float(ts)] = {sec_key(k): v for k, v in dv['sectors'].items()}
    return res

def parse_eig(path):
    by = collections.defaultdict(dict)
    for line in open(path):
        if not line.startswith('sec'):
            continue
        p = line.split()
        sec = (int(p[1]), int(p[2]), int(p[3]))
        t = float(p[7])
        im = p.index('maxres')
        by[t][sec] = [float(x) for x in p[8:im]]
    return by

def observables(S):
    e0 = S[(0, 0, 0)][0]
    gap = S[(0, 0, 0)][1] - e0
    w1 = [S[s][0] - e0 for s in [(1, 0, 0), (0, 1, 0), (0, 0, 1)]]
    w2 = [S[s][0] - e0 for s in [(1, 1, 0), (1, 0, 1), (0, 1, 1)]]
    w3 = S[(1, 1, 1)][0] - e0
    return e0, gap, w1, w2, w3

def weights_at(S, tau, shift=None):
    gmin = min(v[0] for v in S.values()) if shift is None else shift
    Z = {s: sum(math.exp(-tau * (e - gmin)) for e in v) for s, v in S.items()}
    Zt = sum(Z.values())
    p = {s: Z[s] / Zt for s in Z}
    r = {}
    for k in ALLK:
        r[k] = sum(((-1) ** sum(k[i] * e[i] for i in range(3))) * pe for e, pe in p.items())
    return dict(Z=Z, Zt=Zt, p=p, r=r, gmin=gmin, X=math.log(Zt))

def tau_star(S, lo=0.05, hi=1e9):
    def X(tau):
        gmin = min(v[0] for v in S.values())
        return math.log(sum(math.exp(-tau * (e - gmin)) for v in S.values() for e in v))
    while X(hi) > C:
        hi *= 10.0
    for _ in range(200):
        mid = 0.5 * (lo + hi)
        if X(mid) > C:
            lo = mid
        else:
            hi = mid
    return hi

print('earlier report checks: constants')
print('c=1/8192=%.12g delta=e^c-1=%.15g log(1/delta)=%.12f r_min=(1-delta)/(1+delta)=%.12f 8delta/(1+delta)=%.12e' % (C, DELTA, LOG1D, RMIN, BUDGET))
print()

J1 = load_json('out_111_A1.json')
J2 = load_json('out_111_A2.json')
J3 = load_json('out_111_A3.json')
J112 = load_json('out_112_A1.json')
E2 = parse_eig(os.path.join(LOG, 'eig_n2_N6.log'))
E3 = parse_eig(os.path.join(LOG, 'eig_n3_N6.log'))
E3N5 = parse_eig(os.path.join(LOG, 'eig_n3_N5.log'))
E4 = {n: parse_eig(os.path.join(LOG, 'eig_n4_N%d.log' % n)) for n in (5, 6, 7, 8)}
E4[8].update(parse_eig(os.path.join(LOG, 'eig_n4_N8_hi.log')))
E113 = parse_eig(os.path.join(LOG, 'eig_113_A1.log'))

print('1. EXACT A=1 linear spectrum on 1^3 (verified against out_111_A1.json)')
forms = {
    'E_g(000)': lambda t: -3.0 * t,
    'E_g(w1)': lambda t: 3.0 / 8.0 - 5.0 * t,
    'E_g(w2)': lambda t: 3.0 / 4.0 - (20.0 / 3.0) * t,
    'E_g(w3)': lambda t: 9.0 / 8.0 - 8.0 * t,
}
maxres = 0.0
for t, S in J1.items():
    vals = {'E_g(000)': S[(0, 0, 0)][0], 'E_g(w1)': S[(1, 0, 0)][0],
            'E_g(w2)': S[(1, 1, 0)][0], 'E_g(w3)': S[(1, 1, 1)][0]}
    for k, v in vals.items():
        maxres = max(maxres, abs(v - forms[k](t)))
print('max |E_num - E_formula| over 5 t values = %.3e' % maxres)
print('splittings: w1=3/8-2t, w2=3/4-(11/3)t, w3=9/8-5t; zero crossings t=3/16=%.6f, 9/44=%.6f, 9/40=%.6f' % (3/16, 9/44, 9/40))
print()

print('2. A=2 vs A=3 zero-flux identity and published truncation shifts')
for t in sorted(set(J2) & set(J3)):
    d = max(abs(a - b) for a, b in zip(J2[t][(0, 0, 0)], J3[t][(0, 0, 0)]))
    print('  t=%-4g zero-sector max|A2-A3| = %.2e  dim=28' % (t, d))
print('  A=2/A=3 neutral gap identical because zero-flux sector only contains even link labels n<=2 (j<=1).')
print()

print('3. New A=4 completion (adapted earlier report tensor-operator quadrature, KS H = diag(n(n+2)/8) - 4t K_ours)')
# validation
for name, E, J in [('A=2/N6', E2, J2), ('A=3/N6', E3, J3)]:
    ds = []
    for t in sorted(set(E) & set(J)):
        for s in [(0, 0, 0), (1, 0, 0), (0, 1, 0), (0, 0, 1)]:  # dims >= 14; small dim5/8 Lanczos loses exact multiplicity
            n = min(6, len(E[t][s]))
            ds.append(max(abs(E[t][s][i] - J[t][s][i]) for i in range(n)))
    print('  quadrature validation vs earlier report exact JSON (%s, sectors dim>=14, lowest6): maxdiff=%.2e' % (name, max(ds)))
print('  grid convergence at t=0.1,0.5,1,2 (E0 / neutral gap / split_w1):')
for t in [0.1, 0.5, 1.0, 2.0]:
    line = '  t=%-4g' % t
    for n in (5, 6, 7, 8):
        e0, gap, w1, w2, w3 = observables(E4[n][t])
        line += '  N%d[E0 %.7f gap %.7f w1 %.7f]' % (n, e0, gap, w1[0])
    print(line)
for a, b in [(5, 6), (6, 7), (7, 8)]:
    ds = []
    dg = []
    for t in E4[a]:
        for s in E4[a][t]:
            dg.append(abs(E4[a][t][s][0] - E4[b][t][s][0]))
            ds.append(max(abs(E4[a][t][s][i] - E4[b][t][s][i]) for i in range(len(E4[a][t][s]))))
    print('  max|N%d-N%d| all logged levels %.2e, ground levels %.2e' % (a, b, max(ds), max(dg)))
print('  N6=N7=N8 to <=1e-11; N5 is under-converged (cubic degeneracy spread ~1e-4 at t~0.8).')
print()
print('  A=4 final (N8) 1^3 spectra:')
print('  t       E0             neutral_gap   split_w1   split_w2   split_w3    spread_w1  ground_sector')
rows = []
for t in sorted(E4[8]):
    e0, gap, w1, w2, w3 = observables(E4[8][t])
    gs = min(E4[8][t], key=lambda s: E4[8][t][s][0])
    rows.append([t, e0, gap, w1[0], w2[0], w3, max(w1) - min(w1), gs])
    print('  %-6g %-14.9f %-12.9f %-10.7f %-10.7f %-10.7f %.1e   %s' % (t, e0, gap, w1[0], w2[0], w3, max(w1) - min(w1), gs))
with open(os.path.join(OUT, 'a4_spectrum_summary.csv'), 'w') as f:
    f.write('t,E0,neutral_gap,split_w1,split_w2,split_w3,spread_w1,ground_sector\n')
    for r in rows:
        f.write('%g,%.12g,%.12g,%.12g,%.12g,%.12g,%.3g,"%s"\n' % (r[0], r[1], r[2], r[3], r[4], r[5], r[6], r[7]))
print()
print('  A=3 -> A=4 truncation shifts:')
print('  t       dE0         d_neutral   d_w1        d_w2        d_w3')
shrows = []
for t in [0.1, 0.3, 0.5, 1.0, 2.0]:
    a0, ag, aw1, aw2, aw3 = observables(J3[t])
    b0, bg, bw1, bw2, bw3 = observables(E4[8][t])
    sh = [t, b0 - a0, bg - ag, bw1[0] - aw1[0], bw2[0] - aw2[0], bw3 - aw3]
    shrows.append(sh)
    print('  %-6g %-11.7f %-11.7f %-11.7f %-11.7f %-11.7f' % tuple(sh))
with open(os.path.join(OUT, 'truncation_shifts_A3_A4.csv'), 'w') as f:
    f.write('t,dE0,d_neutral_gap,d_split_w1,d_split_w2,d_split_w3\n')
    for r in shrows:
        f.write('%g,%.10f,%.10f,%.10f,%.10f,%.10f\n' % tuple(r))
# invariant weight-3 sector
d3 = max(abs(J3[t][(1, 1, 1)][0] - E4[8][t][(1, 1, 1)][0]) for t in [0.1, 0.3, 0.5, 1.0, 2.0])
print('  weight-3 (1,1,1) ground energy A=3 vs A=4 max|diff| = %.2e (sector unchanged: all links odd n<=3 only)' % d3)
print('  zero-flux A=4 block uses even n in {0,2,4} and is identical at A=5 (next even n=6 at A=6).')
print()

print('4. Exact twist/Fourier identities, flux-limited trace threshold, and (B^o) budget saturation')
# identity residuals over full-spectrum datasets at tau=1 and 10
max_res = collections.defaultdict(float)
for name, J in [('111_A1', J1), ('111_A2', J2), ('111_A3', J3), ('112_A1', J112)]:
    for t in sorted(J):
        for tau in [1.0, 10.0]:
            w = weights_at(J[t], tau)
            p, r = w['p'], w['r']
            p0 = p[(0, 0, 0)]
            sumd = sum(1.0 - r[k] for k in ALLK if k != (0, 0, 0))
            axial = [(1, 0, 0), (0, 1, 0), (0, 0, 1)]
            sumax = sum(1.0 - r[k] for k in axial)
            wsum = sum(sum(e) * pe for e, pe in p.items())
            max_res['sumd=8(1-p0)'] = max(max_res['sumd=8(1-p0)'], abs(sumd - 8.0 * (1.0 - p0)))
            max_res['sum_axial=2sum|e|p_e'] = max(max_res['sum_axial=2sum|e|p_e'], abs(sumax - 2.0 * wsum))
            max_res['parseval'] = max(max_res['parseval'], abs(sum(r[k] ** 2 for k in ALLK) / 8.0 - sum(pe ** 2 for pe in p.values())))
            q = (w['Zt'] - w['Z'][(0, 0, 0)]) / w['Z'][(0, 0, 0)]
            sumr = sum(r.values())
            if abs(p0) > 1e-3 and abs(sumr) > 1e-9:
                q2 = 8.0 / sumr - 1.0
                max_res['q=8/sum(r)-1'] = max(max_res['q=8/sum(r)-1'], abs(q - q2))
            max_res['X=logZ'] = max(max_res['X=logZ'], abs(w['X'] - math.log(w['Zt'])))
            max_res['Z=sum Z_e'] = max(max_res['Z=sum Z_e'], abs(w['Zt'] - sum(w['Z'].values())))
print('  max residuals over 4 JSON datasets, all t, tau=1,10:')
for k, v in sorted(max_res.items()):
    print('    %-26s %.2e' % (k, v))
print('  tau=1 twist-ratio diagnostic (p0, X, q, sumd, min r_k over nonzero k, #negative axial r):')
ttrows = []
for name, J, tlist in [('111_A2', J2, [0.1, 0.5, 1.0]), ('111_A3', J3, [0.1, 0.3, 0.5, 1.0, 2.0]), ('112_A1', J112, [0.5])]:
    for t in tlist:
        w = weights_at(J[t], 1.0)
        p, r = w['p'], w['r']
        sumd = sum(1.0 - r[k] for k in ALLK if k != (0, 0, 0))
        minr = min(r[k] for k in ALLK if k != (0, 0, 0))
        nneg = sum(1 for k in [(1, 0, 0), (0, 1, 0), (0, 0, 1)] if r[k] < 0)
        q = (w['Zt'] - w['Z'][(0, 0, 0)]) / w['Z'][(0, 0, 0)]
        print('    %-8s t=%-4g p0=%.5f X=%.4f q=%.4f sumd=%.5f minr=%+.5f neg_axial=%d' % (name, t, p[(0, 0, 0)], w['X'], q, sumd, minr, nneg))
        ttrows.append([name, t, p[(0, 0, 0)], w['X'], q, sumd, minr, nneg])
print('  trace-threshold time tau* (global-min vacuum subtraction; exact equivalence X<=c <=> Z<=1+delta):')
print('  dataset    t      tau*       tau_neu=log(1/d)/gap  tau*/tau_neu  neutral   minflux   minflux/gap  globalgap  ground')
taurows = []
for name, J, ts in [('111_A2', J2, [0.1, 0.3, 0.5, 1.0, 2.0]), ('111_A3', J3, [0.1, 0.3, 0.5, 1.0, 2.0]), ('112_A1', J112, [0.1, 0.3, 0.5, 1.0, 2.0])]:
    for t in ts:
        S = J[t]
        ts_ = tau_star(S)
        e0 = S[(0, 0, 0)][0]
        gap = S[(0, 0, 0)][1] - e0
        minsplit = min(S[s][0] - e0 for s in S if s != (0, 0, 0))
        levels = sorted(set(round(e, 10) for v in S.values() for e in v))
        gg = levels[1] - levels[0]
        tneu = LOG1D / gap
        gs = min(S, key=lambda s: S[s][0])
        print('  %-9s %-5g %-10.2f %-20.2f %-12.1f %-9.4f %-9.4f %-11.4g %-10.4g %s' % (name, t, ts_, tneu, ts_ / tneu, gap, minsplit, minsplit / gap, gg, gs))
        taurows.append([name, t, ts_, tneu, ts_ / tneu, gap, minsplit, minsplit / gap, gg, gs])
# saturation at A=3 t=0.5
S = J3[0.5]
ts_ = tau_star(S)
w = weights_at(S, ts_)
p, r = w['p'], w['r']
sumd = sum(1.0 - r[k] for k in ALLK if k != (0, 0, 0))
minr = min(r[k] for k in ALLK if k != (0, 0, 0))
e0, gap, w1, w2, w3 = observables(S)
print('  A=3 t=0.5 at tau*=%.2f: X=%.12g p0=%.9f minr=%.9f rmin=%.9f sumd=%.9e budget=%.9e ratio=%.7f' % (ts_, w['X'], p[(0, 0, 0)], minr, RMIN, sumd, BUDGET, sumd / BUDGET))
print('    flux-limited lower bound log(3/delta)/w1 = %.2f vs exact tau* = %.2f; neutral-only bound log(1/delta)/gap = %.2f; inflation factor %.1fx' % (math.log(3.0 / DELTA) / w1[0], ts_, LOG1D / gap, ts_ / (LOG1D / gap)))
# t=1 A=3 zero-flux not ground
S = J3[1.0]
ts_ = tau_star(S)
w = weights_at(S, ts_)
r, p = w['r'], w['p']
print('  A=3 t=1 at global-min tau*=%.2f: X=%.6g p0=%.3e r100=%.6f r010=%.6f r001=%.6f r111=%.6f (zero-flux is NOT the vacuum)' % (
    ts_, w['X'], p[(0, 0, 0)], r[(1, 0, 0)], r[(0, 1, 0)], r[(0, 0, 1)], r[(1, 1, 1)]))
print('    under zero-flux-normalized energies (E_000 subtracted) X = %.3e > c, so (B^o) fails trivially.' % (
    math.log(sum(math.exp(-ts_ * (e - S[(0, 0, 0)][0])) for v in S.values() for e in v))))
# two-time ZERO_FLUX_TRACE identity
print('  two-time Walsh/Parseval identity (1/8)sum_k T_k(tau)^2 - sum_e Z_e(2tau) = sum_e[Z_e(tau)^2 - Z_e(2tau)] >= 0:')
for t, tau in [(0.1, 1.0), (0.5, 1.0), (0.5, 50.0)]:
    S = J3[t]
    w = weights_at(S, tau)
    Z = w['Z']; gmin = w['gmin']
    T = {k: sum(((-1) ** sum(k[i] * e[i] for i in range(3))) * Z[e] for e in Z) for k in ALLK}
    lhs = sum(v * v for v in T.values()) / 8.0
    rhs1 = sum(v * v for v in Z.values())
    Z2 = {s: sum(math.exp(-2.0 * tau * (e - gmin)) for e in v) for s, v in S.items()}
    D = sum(Z[s] ** 2 - Z2[s] for s in Z)
    Dpos = 0.0
    for s, v in S.items():
        for i in range(len(v)):
            for j in range(i + 1, len(v)):
                Dpos += 2.0 * math.exp(-tau * ((v[i] - gmin) + (v[j] - gmin)))
    print('    A=3 t=%-4g tau=%-5g LHS=%.9g sumZe^2=%.9g diff=%.1e D=%.6g cross_term_sum=%.6g |diff|=%.1e' % (t, tau, lhs, rhs1, abs(lhs - rhs1), D, Dpos, abs(D - Dpos)))
with open(os.path.join(OUT, 'twist_trace_table.csv'), 'w') as f:
    f.write('dataset,t,p0_at_tau1,X_at_tau1,q_at_tau1,sumd_at_tau1,minr_at_tau1,neg_axial\n')
    for r in ttrows:
        f.write('%s,%g,%.8f,%.8f,%.8f,%.8f,%.8f,%d\n' % tuple(r))
with open(os.path.join(OUT, 'tau_star_table.csv'), 'w') as f:
    f.write('dataset,t,tau_star,tau_neutral,tau_star_over_tau_neutral,neutral_gap,min_flux_split,min_flux_over_neutral,global_gap,ground_sector\n')
    for r in taurows:
        f.write('%s,%g,%.6f,%.6f,%.4f,%.8f,%.8f,%.6g,%.6g,"%s"\n' % tuple(r))
print()
print('  A=4 (N8, 12 lowest levels/sector; at tau* excited-level tails <1e-12) trace thresholds:')
a4rows = []
for t in [0.1, 0.3, 0.5, 1.0, 2.0]:
    S = E4[8][t]
    ts_ = tau_star(S)
    e0, gap, w1, w2, w3 = observables(S)
    tneu = LOG1D / gap
    w = weights_at(S, ts_)
    p, r = w['p'], w['r']
    sumd = sum(1.0 - r[k] for k in ALLK if k != (0, 0, 0))
    minr = min(r[k] for k in ALLK if k != (0, 0, 0))
    gs = min(S, key=lambda s: S[s][0])
    print('    t=%-4g tau*=%-8.2f tau_neu=%-7.2f ratio=%-6.1f neutral=%.5f w1=%.5f gs=%s p0=%.7f minr=%.6f sumd/budget=%.5f' % (
        t, ts_, tneu, ts_ / tneu, gap, w1[0], gs, p[(0, 0, 0)], minr, sumd / BUDGET))
    a4rows.append([t, ts_, tneu, ts_ / tneu, gap, w1[0], p[(0, 0, 0)], minr, sumd / BUDGET])
with open(os.path.join(OUT, 'a4_tau_star.csv'), 'w') as f:
    f.write('t,tau_star,tau_neutral,ratio,neutral_gap,w1_split,p0_at_tau_star,minr_at_tau_star,sumd_over_budget\n')
    for r in a4rows:
        f.write('%g,%.6f,%.6f,%.4f,%.8f,%.8f,%.9f,%.9f,%.8f\n' % tuple(r))
print()

print('5. Geometry extension: 1x1x3 spatial torus, A=1 (j<=1/2), all 8 flux sectors (patched nv=3 fast builder)')
print('  t       E0            neutral_gap  w1_x      w1_y      w1_z      w2_xy     w2_xz     w3')
grows = []
for t in sorted(E113):
    S = E113[t]
    e0 = S[(0, 0, 0)][0]
    gap = S[(0, 0, 0)][1] - e0
    w1x = S[(1, 0, 0)][0] - e0
    w1y = S[(0, 1, 0)][0] - e0
    w1z = S[(0, 0, 1)][0] - e0
    w2xy = S[(1, 1, 0)][0] - e0
    w2xz = S[(1, 0, 1)][0] - e0
    w3 = S[(1, 1, 1)][0] - e0
    grows.append([t, e0, gap, w1x, w1y, w1z, w2xy, w2xz, w3])
    print('  %-6g %-13.8f %-12.8f %-9.6f %-9.6f %-9.6f %-9.6f %-9.6f %-9.6f' % tuple(grows[-1]))
with open(os.path.join(OUT, 'geometry_113_A1.csv'), 'w') as f:
    f.write('t,E0,neutral_gap,w1_x,w1_y,w1_z,w2_xy,w2_xz,w3\n')
    for r in grows:
        f.write('%g,%.10f,%.10f,%.10f,%.10f,%.10f,%.10f,%.10f,%.10f\n' % tuple(r))
print('  strong-coupling additivity / winding-length checks:')
for t in [0.001, 0.01, 0.05]:
    r = [x for x in grows if abs(x[0] - t) < 1e-12][0]
    _, e0, gap, w1x, w1y, w1z, w2xy, w2xz, w3 = r
    print('    t=%-5g w1_z/w1_x=%.4f  (w2_xy-2w1_x)=%+.2e  (w2_xz-w1_x-w1_z)=%+.2e  (w3-2w1_x-w1_z)=%+.2e  w2_xz/(w1_x+w1_z)=%.5f' % (
        t, w1z / w1x, w2xy - 2 * w1x, w2xz - w1x - w1z, w3 - 2 * w1x - w1z, w2xz / (w1x + w1z)))
r001 = [x for x in grows if abs(x[0] - 0.001) < 1e-12][0]
print('  t=0.001: w1_z=%.6f ~ 3*3/8=1.125 (z-winding loop length 3); w1_x=%.6f ~ 3/8 (length 1).' % (r001[5], r001[3]))
print('  A=1 1x1x3: xy flux splitting ~0.0018 at t=0.3 and slightly negative for t>=0.4, while z splitting stays >=0.42:')
for t in [0.2, 0.3, 0.4, 0.5, 1.0, 2.0]:
    r = [x for x in grows if abs(x[0] - t) < 1e-12][0]
    ratio = ('%.1f' % (r[5] / r[3])) if abs(r[3]) > 1e-9 else 'div'
    print('    t=%-4g w1_x=%.6f w1_z=%.6f w2_xy=%.6f w1_z/w1_x=%s' % (t, r[3], r[5], r[6], ratio))
print()

print('6. Small-t perturbation consistency from earlier report eig_111_A2.log')
lines = [l.split() for l in open(os.path.join(INP, 'eig_111_A2.log')) if l.startswith('sec')]
small = {}
for p in lines:
    sec = (int(p[1]), int(p[2]), int(p[3])); t = float(p[7])
    small[(sec, t)] = [float(p[8]), float(p[9])]
for t in [0.001, 0.01, 0.05]:
    e0 = small[((0, 0, 0), t)][0]
    ew1 = small[((1, 0, 0), t)][0]
    print('  t=%-5g E0=%+.10f  E0+3t=%+.3e  split_w1=%.8f  (A=1 linear %.8f, diff %+.2e)' % (
        t, e0, e0 + 3 * t, ew1 - e0, 0.375 - 2 * t, (ew1 - e0) - (0.375 - 2 * t)))
print()

print('Files written: a4_spectrum_summary.csv, truncation_shifts_A3_A4.csv, twist_trace_table.csv, tau_star_table.csv, a4_tau_star.csv, geometry_113_A1.csv')
