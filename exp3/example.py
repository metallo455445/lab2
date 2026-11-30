import numpy as np
import matplotlib.pyplot as plt
from matplotlib.patches import Ellipse

# --- 1. CONFIGURAZIONE DEI MODELLI E DELLE COVARIANZE ---
# Modello 1: y = 2.0*x + 1.0
p1 = np.array([2.0, 1.0]) 
cov1 = np.array([[0.04, -0.015],   # Notare la covarianza negativa [-0.015]
                 [-0.015, 0.01]]) 

# Modello 2: y = 1.8*x + 1.5
p2 = np.array([1.8, 1.5])
cov2 = np.array([[0.03, 0.01],    # Notare la covarianza positiva [0.01]
                 [0.01, 0.02]]) 

x = np.linspace(0, 5, 100)

# Funzione per calcolare il modello e la propagazione dell'errore con covarianza
def predict_with_covariance(x, p, cov):
    y = p[0] * x + p[1]
    sigmas = []
    for xi in x:
        J = np.array([xi, 1.0]) # Jacobiano rispetto a [pendenza, intercetta]
        var_y = J.T @ cov @ J   # Formulazione matriciale della propagazione
        sigmas.append(np.sqrt(var_y))
    return y, np.array(sigmas)

y1, sig1 = predict_with_covariance(x, p1, cov1)
y2, sig2 = predict_with_covariance(x, p2, cov2)

# Funzione ausiliaria per calcolare la geometria dell'ellisse dalle matrici
def plot_error_ellipse(ax, p, cov, color, label):
    vals, vecs = np.linalg.eigh(cov)
    order = vals.argsort()[::-1]
    vals, vecs = vals[order], vecs[:,order]
    theta = np.degrees(np.arctan2(*vecs[:,0][::-1]))
    # Moltiplichiamo per sqrt(2.30) per avere il 68% di Confidenza in 2D
    w, h = 2 * np.sqrt(2.30 * vals)
    ell = Ellipse(xy=p, width=w, height=h, angle=theta,
                  edgecolor=color, facecolor='none', lw=2, label=label)
    ax.add_patch(ell)

# --- 2. GENERAZIONE DEL GRAFICO ---
fig, (ax1, ax2) = plt.subplots(1, 2, figsize=(14, 5))

# Grafico a Sinistra: Ellissi di Errore (Spazio Parametri)
plot_error_ellipse(ax1, p1, cov1, 'blue', 'Incertezza Parametri Modello 1')
plot_error_ellipse(ax1, p2, cov2, 'orange', 'Incertezza Parametri Modello 2')
ax1.scatter(p1[0], p1[1], color='blue', zorder=5)
ax1.scatter(p2[0], p2[1], color='orange', zorder=5)
ax1.set_xlabel('Pendenza (Slope)')
ax1.set_ylabel('Intercetta (Intercept)')
ax1.set_title('Spazio dei Parametri (Ellissi a 1-Sigma)')
ax1.grid(True)
ax1.legend()
ax1.set_xlim(1.2, 2.6); ax1.set_ylim(0.6, 2.0)

# Grafico a Destra: Bande di Incertezza Correlate (Spazio Dati)
ax2.plot(x, y1, color='blue', label='Linea Modello 1')
ax2.fill_between(x, y1 - sig1, y1 + sig1, color='blue', alpha=0.15, label='Banda Correlata M1')

ax2.plot(x, y2, color='orange', label='Linea Modello 2')
ax2.fill_between(x, y2 - sig2, y2 + sig2, color='orange', alpha=0.15, label='Banda Correlata M2')

ax2.set_xlabel('X')
ax2.set_ylabel('Y')
ax2.set_title('Spazio dei Dati (Bande Propagate con Covarianza)')
ax2.grid(True)
ax2.legend()

plt.tight_layout()
plt.show()
