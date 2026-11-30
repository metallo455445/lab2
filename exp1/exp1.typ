#import "@preview/zap:0.6.0"
#set math.equation(numbering: "(1)")

#zap.circuit({
    import zap: *

    cell("V0", (0, -5), (0, 0), label:$V_0$)

    resistor("Ra", (0,0), (5,0), variant:"ieee", i:$i_1$, label:$R_a$)

    resistor("R", (5,0), (5,-5), variant:"ieee", i:$i_3$, label:$R$)

    resistor("Rv", (7.5,0), (7.5,-5), variant:"ieee", i:$i_2$, label:$R_v$)
    wire((5,0),(7.5,0))
    wire((0,-5),(7.5,-5))

    node("A", (5,0), label:"A")

    node("B", (5,-5), label: (content: "B", anchor:"south"))
})

Analizzo le maglie segunedo il senso orario

$
  cases(
    V_0 - V_a - R i_1 + R i_2 = 0,
    -R_v -R i_2 + R i_1 = 0
  )
$
Dove: $V_a$ è la caduta di tensione massima generata dal amperometro

Risolviamo il sistema
$
V_0 + R i_A = V_a + R_v i_2 + R i_2 \
=> R_v i_2 = V_0 - V_a => R i_1 = V_0 - V_a (1 + R/R_v)
$\
Troviamo quindi che

$
cases(
  i_2 = (V_0-V_a)/R_v,
  i_1 = (V_0 - V_a)/R dot (1+ R/R_v)
)
$

Di conseguenza la tensione su AB indicata con $V_(a b)$ risulta essere pari a 

$
  V_(a b) = R(i_1 - i_2) = R(V_0 - V_a)(1/R (1 + R/R_v) dot -1/R_v)\
  =R(V_0 - V_a)(1/R + 1/R_v - 1/R_v)\
  =V_0 - V_a
$ <eq_1>

risultato prevevedibile datoche la circuitazione in una maglia è costante.\

Posso vedere il circuito come un partitore di tensione

#zap.circuit({
    import zap: *

    cell("V0", (0, -5), (0, 0), label:$V_0$)

    resistor("Ra", (0,0), (5,0), variant:"ieee", i:$i_1$, label:$R_a$)

    resistor("R_eq", (5,0), (5,-5), variant:"ieee", i:$i_1$, label:$R_(e q)$)

    wire((0,-5),(5,-5))

    node("A", (5,0), label:"A")

    node("B", (5,-5), label: (content: "B", anchor:"south"))
})

Dove $R_(e q) = (R R_v)/(R + R_v)$

Essendo un partitore di tensione
$
  V_(a b) = V_0 dot R_(e q) / (R_a R_(e q))
$

Questo mi permette di mettere in relazione $V_(a b)$ con $R_v$ e $R_a$
$
  V_(a b) = V_0 ((R R_v)/ (R + R_v) dot 1/(R_a+(R R_v)/ (R + R_v))) 
$<eq.V_a.R_a>

Infine posso vedere pare del circuito come un partitore di corrente

#zap.circuit({
    import zap: *

    resistor("R", (0,0), (0,-5), variant:"ieee", label:"R", i:$i_3$)

    resistor("R_v", (2.5,0), (2.5, -5), variant:"ieee", label:"R_v", i:$i_2$)

    wire((0,0),(2.5,0))

    wire((0,-5),(2.5, -5))
    
    wire((1.25,1.5),(1.25,0))

    wire((1.25,-5),(1.25,-6.5))
})

dal quale ricavo che
$
  i_3 = R_v/(R+R_v) dot i_1
$

ma sapendo che $i_3 = V_(a b) / R$ trovo la relazione tra la tensione su AB e la resistenza del multimeetro $v$
$
  V_(a b)/(R i_1) = R_v / (R+R_v) \
  => R_v = (R V_(a b))/(R i_1 - V_(a b))
$

= Valori sperimentali
*Notazione*\
Indichiamo d'ora in poi con $a'$ indico le misure dirette attraverso gli strumenti di misura, per il momento non teniamo conto dell'errore (verrò obliterato dopo questa affermazione)

Dall'esperienza pratica ricavo i seguneti valori:\

- $(V_0 plus.minus delta_T)'$ tensione del generatore a circuito aperto (scegliamo quale misura tra l'analogico ed il digitale è più precisa)
- $(V_(a b) plus.minus delta_V )'$ tensione misurata sui punti AB [indicata con $V_j$ nella scheda]
- $(i_1 plus.minus delta_i)'$ corrente misurata dal multimetro [indicata con $I_j$ nella scheda]
- $(R plus.minus delta_R)'$ resistenza misurata dal multimetro [indicata con $R_j$ nella scheda]

Mediante queste 3 misure siamo in grado di stimare le resistenze interne dei multimetri: $R_v$ e $R_a$

== Valori centrali
$
  hat(R_v) = (hat(R)' hat(V_(a b))')/(hat(R)' hat(i_1)' - hat(V_(a b))')
$

dalla @eq.V_a.R_a

$
  hat(R_a) = (hat(R)' hat(R_v))/(hat(R)' + hat(R_v)) dot ((hat(V_0)')/(hat(V_(a b))') -1)
$

== Propagazione degli errori



== Errori

$delta_i$, $delta_T$, $delta_V$ e $delta_R$ presentano, data la natura degli strumenti impiegati una doppia natura: statistica e sistematica. Indichiamo con $delta_a^(S T)$ la parte statistica e con $delta_a^(S I)$ la parte sistematica. Ci chiediamo se valga la pena, nellapropagazione degli errori, separare queste due parti sommare in quadratura le componenti statistiche e normalemte le componenti sistematiche oppure sommare il tutto senza distinguere basandosi sulla natura. Beh per determinarlo servono dati sperimentali, occupiamoci prima di imbandire il tavolo delle equazioni.

=== Somma semplice

$
  delta(R_j i_j) = i delta_R + R delta_i
$

=== Somma complicata
$
  delta(R_j i_j)^(S T)=sqrt((i delta_R^(S T))^2 + (R delta_i^(S T))^2)\
  delta(R_j i_j)^(S I)=i delta_R^(S I) + R delta_i^(S I)\
  delta(R_j i_j) = delta(R_j i_j)^(S I) + delta(R_j i_j)^(S T)
$
*NOTA* non sono riuscito ad inserire i pedici j alle R e i nelle equazioni :(

= Seconda parte

#zap.circuit({
    import zap: *

    cell("V1", (0, -5), (0, 0), label:$V_1$)

    resistor("Ra", (0,0), (5,0), variant:"ieee", label:$R_a$)

    resistor("Rb", (5,0), (5,-5), variant:"ieee", label:$R_b$)

    resistor("Rv", (5,0), (10,0), variant:"ieee", label:$R_c$)

    cell("V2", (10,-5), (10,0), label:$V_2$)

    wire((0,-5),(10,-5))

    node("A", (5,0), label:"A")

    node("B", (5,-5), label: (content: "B", anchor:"south"))
})

Si può semplificare la parte sinistra del circuito attraverso un partitre di tensione. In quetso modo posso vedere il circuito come riportato giù.
$V_1 ' = R_b/(R_a + R_b) dot V_1$

#zap.circuit({
    import zap: *
    cell("v1", (5,-5), (5,0), variant:"ieee", label:$V_1 '$)

    resistor("Rc", (5,0), (10,0), variant:"ieee", label:$R_c$, i:$i_1$)

    cell("V2", (10,-5), (10,0), label:$V_2$)
    
    wire((5,-5),(10,-5))

    node("A", (5,0), label:"A")

    node("B", (5,-5), label: (content: "B", anchor:"south"))
})

A questo punto è molto più semplice da analizzare dato che si tratta di una sola maglia
$
  V_1 ' = R_c i_1 + V_2
$

*OSServazione* l'unico parametro variabile in questa formula è la $i_1$ che di conseguenza sarà più grande o più piccola in base alla scelta della $R_c$. Si suggeriva tra le richieste di non usare valori di $R_c$ troppo diversi da $R_a$ e $R_b$ per evitare che $i_1$ sia troppo grande diventando un rischio per la sicurezza.\
Il verso di $i_1$, inoltre, dipende da chi tra $V_1 '$ e $V_2$ è più grande (nella figura si è assunto $V_1 '> V_2$) 

*NB* mi rendo conto solo ora che ho sempre scritto $V_1 '$ quando avrei potutto scrivere $V_(a b)$, sono la stessa cosa...

Quindi quello che mi aspetto cambiando $R_c$ è che cambi semplicemnte $i_1$

*NOTE* manca la propagazione degli errori di Rv e Ra

Nel momento in cui si inserice l'amperometro devo considerare il modello studiato prima

#zap.circuit({
    import zap: *
    cell("v1", (5,-5), (5,0), variant:"ieee", label:$V_1 '$)

    resistor("Rc", (5,0), (10,0), variant:"ieee", label:$R_c$, i:$i_1$)

    cell("V2", (10,-5), (10,0), label:$V_2$)
    
    resistor("V_A",(5,-5),(10,-5), label:$V_a$, variant:"ieee")

    node("A", (5,0), label:"A")

    node("B", (5,-5), label: (content: "B", anchor:"south"))
})

Dal quale ricavo 
$
  i_1 = (V_1 ' - V_2)/(R_a - R_c)
$

Casi interessanti si ottengono se si inverte $V_2$ e se si riesce a fare in modo da avere $V_2 > V_1$ *attenzione* in questo caso è abbastanza d'obbligo il multimetro digitale in quanto riesce a gestire un cambio di polarità al contrario del multimetro analogico.
Considerazioni pratiche: fare i conti e vedere se la tensione su $R_a$ è minore o maggiore rispetto a quella su $R_b$ (Fare i calcoli basandosi da quanto detto sulla sheda riguardo i valori delle resistenza del blocco)