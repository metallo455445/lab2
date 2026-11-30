import numpy as np
from scipy.optimize import curve_fit
from matplotlib import pyplot as plt
from scipy.stats import kstest
from scipy import stats
from numpy.fft import rfft, rfftfreq

# data = np.loadtxt('data.txt')
# tempo = data[:,0]
# V = data[:,1]

V = np.random.randn(1000000)

def mod_gaussiana(x, A, m, s):
    return A * np.exp(- ((x-m)**2)/(2 * s**2))

bons = 120

fig, (ax1, ax2) = plt.subplots(2, 1, figsize=(8, 6), gridspec_kw={'height_ratios': [3, 1]}, sharex=True)

counts, binni, pippo = ax1.hist(V, bins=bons, edgecolor='black', alpha=0.7, label='Dati')

support = (binni[:-1] + binni[1:]) / 2

#valori iniziali
guess_A = np.max(counts)     
guess_m = np.mean(V)         
guess_s = np.std(V)          

popt, pcov = curve_fit(mod_gaussiana, support, counts, p0=[guess_A, guess_m, guess_s])

A_fit, m_fit, s_fit = popt
print(f"Parametri del Fit:")
print(f"Ampiezza (A): {A_fit:.2f}")
print(f"Media (m):    {m_fit:.4f}")
print(f"Dev. Std (s): {s_fit:.4f}")

#asse x curva
x_plot = np.linspace(min(support), max(support), 1000)
#plot curva
y_fit = mod_gaussiana(x_plot, *popt)

#residui 
mask = counts > 0
residui = np.zeros_like(counts, dtype=float)
residui[mask] = (counts[mask] - mod_gaussiana(support[mask], *popt)) / np.sqrt(counts[mask])

K2 = np.sum(residui**2) / (len(counts) - len(popt))
print(f"K2 ridotto: {K2}")

#nerdata (Kolmogorov-Smirnov)
print(kstest(V, stats.norm.cdf))

#fourier sui residui
N = len(residui)

#distanza tra due bin: 1 Digit
dx = binni[1] - binni[0]

X = rfft(residui)
freq = rfftfreq(N, d=dx)

ax1.plot(x_plot, y_fit, color='red', linewidth=2.5)
ax1.set_ylabel("Occorrenze")
ax1.grid(True, alpha=0.3)

ax2.errorbar(support[mask], residui[mask], yerr=1, fmt='ko', markersize=4)
ax2.axhline(0, color='red', linestyle='--', linewidth=1.5) # Linea di zero di riferimento
ax2.set_xlabel("Vdig [digit]")
ax2.set_ylabel("Residui\nNorm.")
ax2.grid(True, alpha=0.3)

plt.tight_layout()

#rappresentazione dei residui

plt.figure()
plt.stem(freq, np.abs(X), markerfmt='.')
plt.xlabel('Frequenza (1 / Vdig)')
plt.ylabel('Ampiezza |X(freq)|')
plt.grid(True, alpha=0.3)

plt.show()