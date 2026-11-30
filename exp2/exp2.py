import numpy as np
from matplotlib import pyplot as plt
from scipy.optimize import curve_fit

## ESEGUIRE IL CODICE NELLA STESSA CARTELLA DEL FILE DATA ##

## formato data.txt
## <lettura_resistenza> <errore_resistenza> <fondo_scala_resistenza> <lettura_corrente> <errore_corrente> <fondo_scala_corrente>
## le unità di misura devono essere Ohm e Ampere

# file location & import
data_location = 'data.txt'
data = np.loadtxt(data_location)

lettura_resistenze = data[:, 0]
errore_resistenze  = data[:, 1]
fondo_resistenza   = data[:, 2]
lettura_corrente   = data[:, 3]
errore_corrente    = data[:, 4]
fondo_corrente     = data[:, 5]

# models e derivate
def model1(Res, V):
    return V / Res

def model2(Res, Vt, Rt):
    return Vt / (Rt + Res)

def DEV_model1(Res, V):
    return -V / (Res**2)

def DEV_model2(Res, Vt, Rt):
    return -Vt / ((Rt + Res)**2)

## Calcolo asse x dei punti per il modello 3 ##
Ra = 200 * 1e-3 / fondo_corrente
RRa = lettura_resistenze + Ra

## Errori efficaci ##

# Modello 1
popt, pcov = curve_fit(model1, lettura_resistenze, lettura_corrente, sigma=errore_corrente, absolute_sigma=False)

for i in range(5):
    err_eff1 = errore_corrente + (np.abs(DEV_model1(lettura_resistenze, *popt)) * errore_resistenze)
    popt, pcov = curve_fit(model1, lettura_resistenze, lettura_corrente, sigma=err_eff1, absolute_sigma=False)

# Modello 2
popt, pcov = curve_fit(model2, lettura_resistenze, lettura_corrente, sigma=errore_corrente, absolute_sigma=False)

for i in range(5):
    err_eff2 = errore_corrente + (np.abs(DEV_model2(lettura_resistenze, *popt)) * errore_resistenze)
    popt, pcov = curve_fit(model2, lettura_resistenze, lettura_corrente, sigma=err_eff2, absolute_sigma=False)

# Modello 3 
popt, pcov = curve_fit(model2, RRa, lettura_corrente, sigma=errore_corrente, absolute_sigma=False)

for i in range(5):
    err_eff3 = errore_corrente + (np.abs(DEV_model2(RRa, *popt)) * errore_resistenze)
    popt, pcov = curve_fit(model2, RRa, lettura_corrente, sigma=err_eff3, absolute_sigma=False)


## FIT ##

# Modello 1: OHM
popt1, pcov1 = curve_fit(model1, lettura_resistenze, lettura_corrente, sigma=err_eff1, absolute_sigma=False)

# Modello 2
popt2, pcov2 = curve_fit(model2, lettura_resistenze, lettura_corrente, sigma=err_eff2, absolute_sigma=False)

# Modello 3
popt3, pcov3 = curve_fit(model2, RRa, lettura_corrente, sigma=err_eff3, absolute_sigma=False)

## Rappresentazione e K2 ##

# Asse x 
x   = np.logspace(np.log10(np.min(lettura_resistenze)), np.log10(np.max(lettura_resistenze)), 100)
xRa = np.logspace(np.log10(np.min(RRa)), np.log10(np.max(RRa)), 100)


## MODELLO 1 ##
residui1 = (lettura_corrente - model1(lettura_resistenze, *popt1)) / err_eff1
K1 = np.sum(residui1**2) / (len(lettura_corrente) - len(popt1))

fig1, (ax1,ax2) = plt.subplots(2, 1, sharex=True, height_ratios=[3,1])
fig1.suptitle("Modello legge Ohm")

# Su
ax1.loglog()
ax1.set_xlim(np.min(lettura_resistenze) * 0.8, np.max(lettura_resistenze) * 1.2)
ax1.grid(True, which="both", linestyle='--', alpha=0.7)
ax1.errorbar(lettura_resistenze, lettura_corrente, yerr=errore_corrente, xerr=errore_resistenze, fmt='o')
ax1.plot(x, model1(x, *popt1))

# Giù
ax2.set_xscale('log')
ax2.grid(True, which="both", linestyle='--', alpha=0.7)
ax2.axhline(0, color='black', linestyle='dashed')
ax2.errorbar(lettura_resistenze, residui1, yerr=1, fmt='o')

print(f"--- Modello 1 ---")
print(f"chi2/dof = {K1}")
print(f"Parametri Ottimizzati: {popt1}")
print(f"Matrice di cov: {pcov1}\n")


## MODELLO 2 ##
residui2 = (lettura_corrente - model2(lettura_resistenze, *popt2)) / err_eff2
K2 = np.sum(residui2**2) / (len(lettura_corrente) - len(popt2))

fig2, (ax3,ax4) = plt.subplots(2, 1, sharex=True, height_ratios=[3,1])
fig2.suptitle("Modello con Rt")

# Su
ax3.loglog()
ax3.set_xlim(np.min(lettura_resistenze) * 0.8, np.max(lettura_resistenze) * 1.2)
ax3.grid(True, which="both", linestyle='--', alpha=0.7)
ax3.errorbar(lettura_resistenze, lettura_corrente, yerr=errore_corrente, xerr=errore_resistenze, fmt='o')
ax3.plot(x, model2(x, *popt2))

# Giù
ax4.set_xscale('log')
ax4.grid(True, which="both", linestyle='--', alpha=0.7)
ax4.axhline(0, color='black', linestyle='dashed')
ax4.errorbar(lettura_resistenze, residui2, yerr=1, fmt='o')

print(f"--- Modello 2 ---")
print(f"chi2/dof = {K2}")
print(f"Parametri Ottimizzati: {popt2}")
print(f"Matrice di cov: {pcov2}\n")


# ## MODELLO 3 ##

residui3 = (lettura_corrente - model2(RRa, *popt3)) / err_eff3
K3 = np.sum(residui3**2) / (len(lettura_corrente) - len(popt3))

fig3, (ax5,ax6) = plt.subplots(2, 1, sharex=True, height_ratios=[3,1])
fig3.suptitle("Modello con Rt e Ra")

# Su
ax5.loglog()
ax5.set_xlim(np.min(RRa) * 0.8, np.max(RRa) * 1.2)
ax5.grid(True, which="both", linestyle='--', alpha=0.7)
ax5.errorbar(lettura_resistenze, lettura_corrente, yerr=errore_corrente, xerr=errore_resistenze, fmt='o')
ax5.plot(xRa, model2(xRa, *popt3))

# Giù
ax6.set_xscale('log')
ax6.grid(True, which="both", linestyle='--', alpha=0.7)
ax6.axhline(0, color='black', linestyle='dashed')
ax6.errorbar(lettura_resistenze, residui3, yerr=1, fmt='o')

print(f"--- Modello 3 ---")
print(f"chi2/dof = {K3}")
print(f"Parametri Ottimizzati: {popt3}")
print(f"Matrice di cov: {pcov3}")

plt.show()