#import "@preview/codly:2.0.0" as codly
#show: codly.theme("github-light", accent: rgb("8250df"))

= Osservazioni 

1. Data la resistenza massima del Potenzionemtro, 470 k$Omega << 10 $M$ Omega$ possiamo considerare senza alcun problema il voltmetro come ideale.

2. Prima di collegare l'arduino al circuito mandare un'analisi (attraverso `studenti_lab2\arduini\ardu26.py`) e visualizzarla tramite il file `studenti_lab2\arduini\view.py`. Se è sana si può già salvare il file `studenti_lab2\dati_arduino\data.txt` per il *punto 9*.

3. Misurare la tensione tra il pin ROSSO ed il NERO: $V_(m a x) = V_(d i g i t)$ dalla quale si può immediatamente ricavare 
$
  xi = V_(m a x) / 4095
$ 
e dato che è una sola misura: 
$
  delta xi = (delta V_(m a x))/V_(m a x) xi 
$

oppure 

$
  delta xi = ((delta V_(m a x)) / V_(m a x) + (delta V_(d i g))/V_(d i g))xi
$

boh dovrebbero essere uguali...

4. Collegare tutto e inziare le analisi. Se ne possono fare anche 10 secondo me, salvare per ogniuna il file data per future analisi. Per ogni analisi scrivere media e deviazione std(come errore) nella colonna $V_(d i g)$. Compilare contemporaneamente anche la conlonna $V_V$ con i dati del multimetro.

5. Raccogliere tutti i valori ottenuto dalla tabella in *punto 5* in un file al quale il codice per il fit farà riferimeto. Possiamo formattare il file in questo modo: \
`<V_dig><Err_dig><V_v><ERR_v>`\
in questo modo per accedere ai dati bastano le seguenti righe

#codly.new(raw(
  "data = np.loadtxt('<percorso_file>')

V_digit       = data[:,0]
errore_digit  = data[:,1]
V_v           = data[:,2]
errore_v      = data[:,3]"
, lang: "py", block: true))

*absolute_sigma = False!!*

== Cosa ci aspettiamo

=== Fit con modello 1: $V_V = a + b V_(d i g)$

NON ci aspttiamo che $a$ sia compatibile con zero perché in generale avere una tensione di 0 è molto difficile (in più è scritto nella scheda tecnica di arduino DUE). Ci si aspetta però un $b$ compatibile con~$xi$

=== Fit con modello 2: $V_V = a' + b'V_(d i g) + c V_(d i g)^2$

Ci aspettiamo $c$ compatibile con zero e in generale un $k^2 / (d o f)$ minore rispetto al modello lineare che reputiamo migliore.

== Confronto tra i 2/3 modelli (punto 7)

è un casino ma se po fa'\

Quello che bisogna realizzare è un grafico che tenga conto della varianza della $f(x)$ in ogni $x$; questo si traduce in un grafico (nel caso di una singola funzione) composto da una curva centrale ($f(x)$ in se) e da due bande sopra e sotto il grafico della funzione (ogni banda a distanza $sigma(x)$ (dev. std di $f(x)$ in funzione di $x$)). Smanettando in giro ho scoperto che esiste un modo per computare questi grafici in maniera sana e si basa sulla seguente funzione:

$
  sigma_f^2 (x) = J^T M_f J
$

Dove $f = f(x, theta_1, ..., theta_n)$ è la funzione modello, $J = vec((partial f)/(partial theta_1), dots.v, (partial f)/(partial theta_n))$ è il vettore Jacobiano dei parametri e $M_f = mat(
  sigma_(theta_1)^2, dots, dots, sigma_(theta_1, theta_n);
  dots.v, sigma_(theta_2)^2, dots, dots.v;
  dots.v, dots, dots.down, dots.v;
  sigma_(theta_n, theta_1), dots, dots, sigma_(theta_n)^2
)$ è la matrice di covarianza di $f$.  

In codice la propagazione si raduce in\

#codly.new(raw(
  "def funzione_e_cov(x, p, cov):
    y = np.polyval(p, x)
    J = np.vander(x, len(p))
    var_y = np.sum((J @ cov) * J, axis=1)
    
    return y, np.sqrt(var_y)
  "
, lang: "py", block: true))

_Commenti_
1. La funzione prende come parametri: 
- $x$ che è semplicemnnte l'asse x che vogliamo graficare ($V_(d i g)$) (_linspace_ oppure _logspace_ ...)
- $p$ sono i parametri di best fit della funzione modello *presi in ordine crescente di grado*(Es se si ha $y = m x + q, hat(m)=2.3, hat(q)= 1 =>$ funzione_e_cov($x$, np.array([$2.3, 1$])))
- $c o v$: la matrice di covarianza sempre ricavata dal best_fit

2. np.polyval calcola y per un polinomio i cui coefficienti sono in p

3. np.vander calcola il vettore Jacobiano

4. si trova la varianza come da formula

6. la funzione restitiuisce:
- il vettore $y$ (grafico del modello) 
- la deviazione standard per ogni $y(x)$

La rappresentazione grafica poi siventa:

#codly.new(raw(
  "y1, sig1 = funzione_e_cov(x, p, cov)
plt.plot(x, y1, label='Linea Modello 1')
plt.fill_between(x, y1 - sig1, y1 + sig1, alpha=0.15, label='Banda Correlata M1')
  "
, lang: "py", block: true))