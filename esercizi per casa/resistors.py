from decimal import Decimal
import numpy as np

def calcola_risoluzione(numero_str: str) -> float:
    numero_pulito = numero_str.replace(',', '.').strip()
    dec = Decimal(numero_pulito)
    return 10 ** dec.as_tuple().exponent

# 1. Scelta del fondoscala
print("Inserisci il fondoscala selezionato per la Resistenza (es: 200, 2000, 2e6):")
fs_input = input("> ")
fondoscala = float(fs_input.replace(',', '.'))

# 2. Inserimento del valore letto
print("Inserisci il valore misurato (es: 1.23, 12.3, 123):")
misura_str = input("> ")
R = float(misura_str.replace(',', '.'))

# 3. Determinazione parametri da manuale in base al fondoscala
if fondoscala <= 200:
    err_perc = 0.8
    digit = 3
elif fondoscala <= 2e+6:
    err_perc = 0.8
    digit = 1
else:
    err_perc = 1.0
    digit = 2

# 4. Calcolo degli errori R
R_stat = round((R * err_perc) / 100, 2)                           
risoluzione = calcola_risoluzione(misura_str)           
R_sis = round(risoluzione * digit, 2)                             

print(f"\n--- Analisi Incertezza per R = {R} ohm ---")
print(f"Fondoscala utilizzato: {fondoscala}")
print(f"Risoluzione display:   {risoluzione}")
print(f"Errore lettura (stat): {R_stat:.2f} ohm")
print(f"Errore digit (sis):    {R_sis:.2f} ohm\n")


print("## Misura di I ##")
print("(1): misura con il digitale, (0): misura con l'analogico")
scelta_strumento = input("> ").strip()

if scelta_strumento == "1":
    print("Inserisci il fondoscala selezionato (in microampere):")
    fs_input = input("> ")
    fondoscala = float(fs_input.replace(',', '.'))

    print("Inserisci il valore misurato (in microampere):")
    misura_str = input("> ")
    A = float(misura_str.replace(',', '.'))

    if fondoscala == 20 or fondoscala == 2e7:
        err_perc = 2
        digit = 5
    elif fondoscala < 2e4:
        err_perc = 0.5
        digit = 1
    elif fondoscala <= 2e6:
        err_perc = 1.2
        digit = 1

    A_stat = round((A * err_perc) / 100, 2)                 
    risoluzione = calcola_risoluzione(misura_str)           
    A_sis = round(risoluzione * digit, 2)

    print(f"Fondoscala utilizzato: {fondoscala}")
    print(f"Risoluzione display:   {risoluzione}")
    print(f"Errore lettura (stat): {A_stat:.2f} micro A")
    print(f"Errore digit (sis):    {A_sis:.2f} micro A\n")

elif scelta_strumento == "0":
    print("Valore centrale in microampere:")
    A = float(input("> ").replace(',', '.'))
    print("Errore sis (microampere):")
    A_sis = float(input("> ").replace(',', '.'))
    print("Errore stat (microampere):")
    A_stat = float(input("> ").replace(',', '.'))

else:
    print("SCEMO DEVI METTERE TRA 0 e 1")
    exit()

# Calcolo V (Ohm * microAmpere = microVolt)
central_v = R * A

# Convertiamo in Volt moltiplicando per 1e-6
central_v_volt = central_v * 1e-6

# Somma lineare (pessimistica) in Volt
simple_error_V_volt = (A * (R_sis + R_stat) + R * (A_sis + A_stat)) * 1e-6

# Somma in quadratura per lo statistico + lineare per il sistematico (GUM) in Volt
not_simple_error_V_volt = (np.sqrt((A * R_stat)**2 + (R * A_stat)**2) + (A * R_sis) + (R * A_sis)) * 1e-6

print(f"--- Risultati per V = R * I ---")
print(f"V_centrale = {central_v_volt:.6f} V  ({central_v:.2f} microV)")
print(f"Errore semplice (lineare) = {simple_error_V_volt:.6f} V")
print(f"Errore combinato (quadratura) = {not_simple_error_V_volt:.6f} V")