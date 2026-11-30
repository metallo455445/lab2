from matplotlib  import pyplot as plt
import numpy as np
from scipy.optimize import curve_fit

data_location = 'run_carica.txt'
data = np.loadtxt(data_location)

tempo = data[: , 0] # misura in microsecondi
inc_tempo = data [: , 1]
ddp = data [: , 2]
inc_ddp = data [: , 3]

def modello_carica(t,tau, A, B):
      return A*(1-np.exp(-t/tau)) + B

# #riconoscimento degli spike
# # essendo un decadimento conviene calcolare la differenza tra un numero e il suo successivo
# diff = [0]
# for i in range(len(ddp)-1):
#      differenza = ddp[i+1] - ddp[i]
#      diff.append(differenza)
# diff = np.array(diff)
# dati_buoni = np.abs(diff) < 50
# #sovrascrivo gli array ottenuti dalle colonne del file
# tempo = tempo[dati_buoni]
# inc_tempo = inc_tempo[dati_buoni]
# ddp = ddp[dati_buoni]
# inc_ddp = inc_ddp[dati_buoni]


#fit
p0_stimati = [3440, 3000, 0] # tau , A e B
popt , pcov = curve_fit(modello_carica, tempo , ddp , p0 = p0_stimati, sigma = inc_ddp , absolute_sigma = True ) # in questo caso il valore di differenza di potenziale ottenuta dalla digitalizzazione ha una prevalenza statistica

#residui e valore del K ridotto
residui = (ddp - modello_carica(tempo, *popt))/inc_ddp #li ho normalizzati con l'errore sulla y
k = np.sum((residui)**2) / (len(ddp) - len(popt))

print(f"dof:{(len(ddp) - len(popt))}")

#visualizzazione grafico
fig, (ax1,ax2) = plt.subplots(2,1, sharex=True, height_ratios=[3,1]) # 2 righe 1 colonna asse x condiviso e proporzione 3 a 1
fig.suptitle(r'modello scarica: $V_{dig} = A \cdot e^{-t/ \tau} + B$')

ax1.set_xlim(np.min(tempo)*0.7, np.max(tempo)*0.7)
ax1.grid(True, which="both", linestyle='--', alpha = 0.2)
ax1.errorbar(tempo, ddp, yerr=inc_ddp, xerr=inc_tempo, fmt='.')
ax1.plot(tempo, modello_carica(tempo, *popt)) #sto dicendo di plottare sulle x il tempo e sulle y il modello a cui applico alle x sempre il tempo e come parametri l'array ridato dal fit
ax1.set_xlabel(r't [$\mu$s]')
ax1.set_ylabel(r'ddp [digit]')

#visualizzazione grafico dei residui
ax2.grid(True, which="both", linestyle="--", alpha=0.2)
ax2.axhline(0, color='black', linestyle='dashed')
ax2.errorbar(tempo, residui, yerr=1, fmt='.')
ax2.set_ylabel(r'residui')
ax2.set_ylim(-3,3)

plt.show()

print(f"--- Modello 1 ---")
print(f"chi2/dof = {k}")
print(f"Parametri Ottimizzati: {popt}")
print(f"Matrice di cov: {pcov}\n")

#errore efficace oppure no?
if np.any(inc_ddp <= ((1/popt[0])*popt[1]*np.exp(-tempo/popt[0]))*inc_tempo):
     print(f'serve errore efficace')

     popt_i = popt
     for i in range(5):
        err_eff = np.sqrt(inc_ddp**2 + (((-1/popt_i[0]) * popt_i[1] * np.exp(-tempo/popt_i[0])) * inc_tempo)**2)
        popt1, pcov1 = curve_fit(modello_carica, tempo, ddp, p0 = p0_stimati, sigma=err_eff, absolute_sigma=True)
        popt_i = popt1

     #residui e valore del K ridotto
     residui = (ddp - modello_carica(tempo, *popt1))/err_eff
     k1 = np.sum((residui)**2) / (len(ddp) - len(popt1))


     #visualizzazione grafico
     fig, (ax1,ax2) = plt.subplots(2,1, sharex=True, height_ratios=[3,1]) # 2 righe 1 colonna asse x condiviso e proporzione 3 a 1
     fig.suptitle(r'modello scarica: $V_{dig} = A \cdot e^{-t/ \tau} + B$')


     ax1.set_xlim(np.min(tempo)*0.7, np.max(tempo)*0.7)
     ax1.grid(True, which="both", linestyle='--', alpha = 0.2)
     ax1.errorbar(tempo, ddp, yerr=inc_ddp, xerr=inc_tempo, fmt='.')
     ax1.plot(tempo, modello_carica(tempo, *popt1)) #sto dicendo di plottare sulle x il tempo e sulle y il modello a cui applico alle x sempre il tempo e come parametri l'array ridato dal fit
     ax1.set_xlabel(r't [$\mu$s]')
     ax1.set_ylabel(r'ddp [digit]')

     #visualizzazione grafico dei residui
     ax2.grid(True, which="both", linestyle="--", alpha=0.2)
     ax2.axhline(0, color='black', linestyle='dashed')
     ax2.errorbar(tempo, residui, yerr=1, fmt='.')
     ax2.set_ylabel(r'residui')
     ax2.set_ylim(-3,3)
     plt.show()
     print(f"--- Modello 1 errore eff ---")
     print(f"chi2/dof = {k1}")
     print(f"Parametri Ottimizzati: {popt1}")
     print(f"Matrice di cov: {pcov1}\n")


else:
      print(f'apposto cosi')

