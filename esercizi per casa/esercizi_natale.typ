#import "@preview/zap:0.6.0"
#set math.equation(numbering: "(1)")

= Esercizio 1

#zap.circuit({
    import zap: *

    cell("V1", (0, -5), (0, 0), label:$V_1$)

    resistor("R1", (0,0), (5,0), variant:"ieee", i:"i1", label:$R_1$)

    resistor("R2", (5,0), (0,-5), variant:"ieee", i:"i2", label:$R_2$)

    resistor("R", (5,0), (5,-5), variant:"ieee", i:$i_3$, label:$R_3$)

    cell("V2", (7.5,0), (7.5,-5), i:$i_4$, label:$V_2$)

    resistor("R4", (5, -5), (7.5,-5), variant:"ieee", label:$R_4$)

    wire((5,0),(7.5,0))
    wire((0,-5),(5,-5))

    //node("A", (5,0), label:"A")

    //node("B", (5,-5), label: (content: "B", anchor:"south"))
})

Guardado il geneatore $V_1$ in serie con la resistenza $R_1$ noto che posso vederli come un generatore di Thevenin reale, che posso poi convertire in un generatore no Norton reale.

#zap.circuit({
    import zap: *

    isource("I1", (0, -5), (0, 0), label:$I_1$, i:$i_n$)

    resistor("Re", (2.5,0), (2.5,-5), variant:"ieee", i:$i_1'$, label:$R_1$)

    resistor("R2", (5,0), (5,-5), variant:"ieee", i:$i_2$, label:$R_2$)

    resistor("R", (7.5,0), (7.5,-5), variant:"ieee", i:$i_3$, label:$R_3$)

    cell("V2", (10,0), (10,-5), i:$i_4$, label:$V_2$)

    resistor("R4", (7.5, -5), (10,-5), variant:"ieee", label:$R_4$)

    wire((0,0),(10,0))
    wire((0,-5),(7.5,-5))

    //node("A", (5,0), label:"A")

    //node("B", (5,-5), label: (content: "B", anchor:"south"))
})


Facendo il parallelo tra $R_1$ e $R_2$ definisco $R_(1 2) = (R_1 R_2)/(R_1 + R_2)$ e quindi possiamo riscrivere il circuito nella sua forma più semplificata.

#zap.circuit({
    import zap: *

    isource("I1", (0, -5), (0, 0), label:$I_1$, i:$i_n$)

    resistor("Re", (2.5,0), (2.5,-5), variant:"ieee", i:$i_1$, label:$R_(1 2)$)

    resistor("R", (5,0), (5,-5), variant:"ieee", i:$i_3$, label:$R_3$)

    cell("V2", (7.5,0), (7.5,-5), i:$i_2$, label:$V_2$)

    resistor("R4", (5, -5), (7.5,-5), variant:"ieee", label:$R_4$)

    wire((0,0),(7.5,0))
    wire((0,-5),(5,-5))

    //node("A", (5,0), label:"A")

    //node("B", (5,-5), label: (content: "B", anchor:"south"))
})

A queso punto le equazioni delle maglie e dei oi formano il sistema:

$
  cases(
    i_n = 1_1 + i_2 +i_3,
    V_2 = R_4 i_2 - i_3 R_3,
    i_1 R_(1 2) = i_3 R_3
  )
$ <sys_1>

dove: $i_n = V_1 / R_1$. 
$
  => V_1 / R_1 = V_2 / R_4 + R_3 / R_4 i_3 + i_3 + R_3 / R_(1 2) i_3 \
  => V_1 / R_1 - V_2 / R_4 = i_3 (R_3 / R_4 + 1 + (R_3 (R_1 + R_2))/(R_1 R_2)) \
  => (R_4 V_1 - V_2 R_1)/(R_1 R_4) = i_3 ((R_1 R_2 R_3 + R_1 R_2 R_4 + R_3 R_4 (R_1 + R_ 2))/(R_1 R_2 R_4))
$

E così si ottiene $i_3 = (R_2(R_4 V_1 - R_1 V_2))/(R_1 R_2 R_3 + R_1 R_2 R_4 + R_3 R_4 (R_1 + R_2))$ e sostituendo i valori: $i_3 = 0.00316$ A

= Esercizio 2

Come mostrato, il circuito si può semplificare nella seguente forma

#zap.circuit({
    import zap: *

    isource("I1", (0, -5), (0, 0), label:$I_1$, i:$i_n$)

    resistor("Re", (2.5,0), (2.5,-5), variant:"ieee", i:$i_1$, label:$R_(1 2)$)

    resistor("R", (5,0), (5,-5), variant:"ieee", i:$i_3$, label:$R_3$)

    cell("V2", (7.5,0), (7.5,-5), i:$i_2$, label:$V_2$)

    resistor("R4", (5, -5), (7.5,-5), variant:"ieee", label:$R_4$)

    wire((0,0),(7.5,0))
    wire((0,-5),(5,-5))

    node("A", (7.5,0), label:"B")

    node("B", (5,-5), label: (content: "A", anchor:"south"))
})

La $V_(t h)$ è per definiione la d.d.p. tra i capi AB ovvero $V_(t h) = V_2 - R_4 i_2$. $i_2$ si trova facilmente dal sistema @sys_1:
$i_2 = (V_2 + R_3 i_3)/(R_4)$\
$=> V_(t h) = V_2 - V_2 - R_3 i_3 = -R_3 i_3$
che nella forma estesa:
$V_(t h) = - (R_3R_2(R_4 V_1 - R_1 V_2))/(R_1 R_2 R_3 + R_1 R_2 R_4 + R_3 R_4 (R_1 + R_2))$ sostituendo i valori $V_(t h) = -2.151$V

Per la il calcolo della resistenza di Thevenenin si shortano i generatori di d.d.p. e si aprono i generatori di corrente, il circuito allora risulta essere:

#zap.circuit({
    import zap: *

    //isource("I1", (0, -5), (0, 0), label:$I_1$, i:$i_n$)

    resistor("Re", (2.5,0), (2.5,-5), variant:"ieee", label:$R_(1 2)$)

    resistor("R", (5,0), (5,-5), variant:"ieee", label:$R_3$)

    //cell("V2", (7.5,0), (7.5,-5), i:$i_2$, label:$R_v$)

    resistor("R4", (5, -5), (7.5,-5), variant:"ieee", label:$R_4$)

    wire((2.5,0),(7.5,0))
    wire((2.5,-5),(5,-5))
    wire((7.5, 0),(7.5,-5))

    node("A", (7.5,0), label:"B")

    node("B", (5,-5), label: (content: "A", anchor:"south"))
})

dalla quale si vede subito che $R_(A B)$ è il parallelo tra $R_(1 2)$, $R_3$ e $R_4$. Quindi $R_(t h) = (R_1R_2R_3R_4)/(R_2R_3R_4 + R_1 R_3R_4+ R_1R_2R_4 + R_1R_2R_3)$ e sostituendo i valori: $R_(t h) = 177.1 Omega$

= Esercizio 3

Dall' esercizio precedente si è mostrato come il circuto di partanza è equivalente a 

#align(center, grid(
  columns: 3,
  column-gutter: 1cm,
  align: horizon,

  // Thévenin
  zap.circuit({
    import zap: *

    cell("Vth", (0,-2.5), (0,0), label: $V_(t h)$)
    resistor("Rth", (0,-2.5), (2,-2.5), variant: "ieee", label: $R_(t h)$)
    wire((0,0), (2,0))

    node("A", (2,-2.5), label: "A")
    node("B", (2,0), label: "B")
  }),

  // freccia di equivalenza
  $ <==> $,

  // Norton
  zap.circuit({
    import zap: *

    isource("IN", (0,-2.5), (0,0), label: $I_N$, i:$i_N$)
    resistor("RN", (2,0), (2,-2.5), variant: "ieee", label: $R_N$)
    wire((0,0), (2,0))
    wire((0,-2.5), (2,-2.5))

    node("A", (2,-2.5), label: (content: "A", anchor: "south"))
    node("B", (2,0), label: "B")
  }),
))

Possiamo riconvertire questo generatore di Thevenin reale in un generatore di Norton reale

$
  cases(
    I_N = V_(t h) / R_(t h),
    R_N = R_(t h)
  )
$
$
  I_N = (R_3R_2(R_4 V_1 - R_1 V_2)(R_2R_3R_4 + R_1 R_3R_4+ R_1R_2R_4 + R_1R_2R_3))/((R_1 R_2 R_3 + R_1 R_2 R_4 + R_3 R_4 (R_1 + R_2))R_1R_4)\
  R_N = (R_1R_2R_3R_4)/(R_2R_3R_4 + R_1 R_3R_4+ R_1R_2R_4 + R_1R_2R_3)
$
Numericamente: $I_N = 12.15$ mA, $R_N = 177.1 Omega$

= Esercizio 4

#zap.circuit({
    import zap: *

    isource("I1", (0, -5), (0, 0), label:$I_1$)

    resistor("R1", (0,0), (5,0), variant:"ieee", i:"i1", label:$R_1$)

    resistor("R2", (5,0), (0,-5), variant:"ieee", i:"i2", label:$R_2$)

    resistor("R", (5,0), (5,-5), variant:"ieee", i:$i_3$, label:$R_3$)

    cell("V2", (7.5,0), (7.5,-5), i:$i_4$, label:$V_2$)

    resistor("R4", (5, -5), (7.5,-5), variant:"ieee", label:$R_4$)

    wire((5,0),(7.5,0))
    wire((0,-5),(5,-5))

    //node("A", (5,0), label:"A")

    //node("B", (5,-5), label: (content: "B", anchor:"south"))
})

Una delle variabili $i$ è nota ora (al contrario dell'Esercizio 1)ovvero $i_1$. In questo caso mi conviene risolvere il sistema di tre equazioni:

$
  cases(
    V_2 = -R_3 i_3 + R_4 i_4,
    R_3 i_3 = R_2 i_2,
    i_1 = i_2 + i_3 + i_4
  )
$
$
  => i_1 = R_3/R_2 i_3 + i_3 + V_2/R_4 + R_3/R_4 i_3\
  => i_1 - V_2/R_4 = i_3((R_4R_3+R_2R_4+R_3R_2)/(R_2R_4))
$

$
  => i_3 = (R_2R_4)/(R_4R_3+R_2R_4+R_3R_2) dot (i_1 - V_2/R_4)
$
Numericamente: $i_3 = -1.124$ mA il segno meno mi fa' capire che il circuito è in realtà

#zap.circuit({
    import zap: *

    isource("I1", (0, -5), (0, 0), label:$I_1$)

    resistor("R1", (0,0), (5,0), variant:"ieee", i:"i1", label:$R_1$)

    resistor("R2", (5,0), (0,-5), variant:"ieee", i:"i2", label:$R_2$)

    resistor("R", (5,-5), (5,0), variant:"ieee", i:$i_3$, label:$R_3$)

    cell("V2", (7.5,0), (7.5,-5), i:$i_4$, label:$V_2$)

    resistor("R4", (5, -5), (7.5,-5), variant:"ieee", label:$R_4$)

    wire((5,0),(7.5,0))
    wire((0,-5),(5,-5))

    //node("A", (5,0), label:"A")

    //node("B", (5,-5), label: (content: "B", anchor:"south"))
})

= Esercizio 5

#zap.circuit({
    import zap: *

    acvsource("V1", (0, -5), (0, 0), label:$V_1$)

    resistor("R1", (0,0), (5,0), variant:"ieee", label:$R_1$)

    capacitor("C", (5,0), (0,-5), variant:"ieee", label:$C$)

    resistor("R3", (5,0), (5,-5), variant:"ieee", label:$R_3$)

    cell("V2", (7.5,0), (7.5,-5), label:$V_2$)

    resistor("R4", (5, -5), (7.5,-5), variant:"ieee", label:$R_4$)

    wire((5,0),(7.5,0))
    wire((0,-5),(5,-5))

    //node("A", (5,0), label:"A")

    //node("B", (5,-5), label: (content: "B", anchor:"south"))
})

Per analizzare il circuito che ha sia una parte in continua che una parte in alaternata (posso permettermi di dire alternata date le richieste del problema) applico il principio di sovrapposizione.

== Parte continua($V_2$)

Shorto il generatore $V_1$ e considero il ramo del condensatore come aperto, arrivamo al seguente circuito.

#zap.circuit({
    import zap: *

    //acvsource("V1", (0, -5), (0, 0), label:$V_1$)

    resistor("R1", (0,-5), (0,0), variant:"ieee", i:$i_1$, label:$R_1$)

    //capacitor("C", (5,0), (0,-5), variant:"ieee", label:$C$)

    resistor("R3", (2.5,-5), (2.5,0), variant:"ieee", i:$i_3$,label:$R_3$)

    cell("V2", (5,0), (5,-5), label:$V_2$)

    resistor("R4", (5, -5), (2.5,-5), variant:"ieee", i:$i_4$,label:$R_4$)

    wire((5,0),(0,0))
    wire((0,-5),(2.5,-5))

    //node("A", (5,0), label:"A")

    //node("B", (5,-5), label: (content: "B", anchor:"south"))
})

$R_1$ e $R_3$ formano un partitore di corrente: la orrente totale $I = V_2 / (R_4 + (R_1R_3)/(R_1+R_3))$ viene divisa tra $R_1$ e $R_3$ ottenendo quindi: $i_3^(D C) = V_2 / (R_4 + (R_1R_3)/(R_1+R_3)) dot R_1/(R_1+R_3)$

== Parte alternata($V_1$)

Shorto il ceneratore di d.d.p. $V_2$ e passo al dominio delle frequenze dove:
$
  R_1 arrow.r.long.bar Z_1 = R_1 \
  C   arrow.r.long.bar Z_2 = 1/(j omega C) \
  R_2 arrow.r.long.bar Z_2 = R_2 \
  R_3 arrow.r.long.bar Z_3 = R_3 \
$

#zap.circuit({
    import zap: *

    acvsource("V1", (0, -5), (0, 0), label:$V_1$)

    resistor("R1", (0,0), (5,0), label:$Z_1$, i:$i_1$)

    resistor("C", (5,0), (0,-5), label:$Z_2$, i:$i_2$)

    resistor("R3", (5,0), (5,-5), label:$Z_3$, i:$i_3$)

    //cell("V2", (7.5,0), (7.5,-5), label:$V_2$)

    resistor("R4", (7.5,0), (7.5,-5), label:$Z_4$, i:$i_4$)

    wire((5,0),(7.5,0))
    wire((0,-5),(7.5,-5))

    //node("A", (5,0), label:"A")

    //node("B", (5,-5), label: (content: "B", anchor:"south"))
})
Dove i versi delle correnti sono totalmente arbitrari. Troviamo quinndi le seguenti equazioni

$
  cases(
    V_1 = Z_1 i_1 + Z_2 i_2,
    Z_3 i_3 = Z_4 i_4,
    Z_3 i_3 = Z_2 i_2,
    i_1 = i_2 + i_3 + i_4 
  )
$
$ 
  =>V_1/Z_1 - Z_2/Z_1 i_2 = i_2 + i_3 + i_4 => V_1/Z_1 = i_2 (1 + Z_2/Z_1) + i_3 + i_4 \
  => V_1 / Z_1 = i_3 (Z_3/Z_2 + Z_3/Z_1 + 1) + i_4 => V_1/Z_1 = i_3 (Z_3/Z_2 + Z_3/Z_1 + Z_3/Z_4 + 1) 
$

Si ottiene quindi $i_3^(A C) = V_1 / (Z_1(Z_3/Z_2 + Z_3/Z_1 + Z_3/Z_4 + 1))$

La richiesta era trovare l'ampiezza e quindi il modulo di $i_3^(A C)$; il modulo di $V_1$ è proprio $A$ (dato del problema) mentre il modulo del denominatore è:

$
  |Z_1Z_3/Z_2 + Z_3 + (Z_3 Z_1)/Z_4 + Z_1| = |R_1 R_3 j omega C +R_3 + (R_3R_1)/R_4 + R_1| \
  = sqrt((R_1R_3 omega C)^2 + (R_3 + (R_1R_3)/R_4 + R_1)^2) 
$

Quindi l'ampiezza di $i_3^(A C)$ ovvero $|i_3^(A C)| = A/(sqrt((R_1R_3 omega C)^2 + (R_3 + (R_1R_3)/R_4 + R_1)^2) )$. Ora c'è da fare un'osservazione: se volessi trovare solo l'andamento nel tempo di $i_3$ dovrei sommare (anzi sottrarre dato che le correnti sono di segno opposto) $i_3^(D C) - i_3^(A C)$. Io però sono interessato alla sola ampiezza e $i_3^(D C)$ mi genera un offset, pertanto l'ampiezza di $i_3$ è uguale ll'ampiezza di $i_3^(A C)$ ovvero:
$
  |i_3| = A/(sqrt((R_1R_3 omega C)^2 + (R_3 + (R_1R_3)/R_4 + R_1)^2) )
$
Numericamente: $|i_3| = 3.57$ mA

= Esercizio 6 & 7

Passando nel dominio delle frequenze

#align(center, grid(
  columns: 3,
  column-gutter: 1cm,
  align: horizon,

  // Thévenin
  zap.circuit({
  import zap: *

  capacitor("Cac", (0,0),(2.5,0), label:$C_(a c)$)

  resistor("R", (2.5,0),(2.5,-2.5), variant:"ieee", label:$R_0$)

  capacitor("C0", (5,0),(5,-2.5), variant:"ieee", label:$C_0$)

  wire((2.50,0),(5,0))
  wire((0,-2.5),(5,-2.5))

  }),

  // freccia di equivalenza
  $ <==> $,

  // Norton
  zap.circuit({
  import zap: *

  resistor("Cac", (0,0),(2.5,0), label:$Z_(a c)$)

  resistor("R", (2.5,0),(2.5,-2.5), label:$Z_R$)

  resistor("C0", (5,0),(5,-2.5), label:$Z_C$)

  wire((2.50,0),(5,0))
  wire((0,-2.5),(5,-2.5))

  }),
))

L'impedenza totle di ingresso dell'oscilloscopio sarà: $Z_(i n) = Z_(a c) + (Z_R Z_C)/(Z_R +Z_C)$
$
  => Z_(i n) = 1/(j omega C_(a c))+ (R_0/(j omega C_0))/(R_0 + 1/(j omega C_0)) = 1/(j omega C_(a c)) + R_0/(j omega C_0) dot (j omega C_0)/(R_0 j omega C_0 +1)\
  => Z_(i n) = 1/(j omega C_(a c))+ (R_0)/(R_0 j omega C_0 + 1) = (R_0 j omega C_0 + 1 + R_0 j omega C_(a c))/(j omega C_(a c)(R_0 j omega C_0 + 1)) \
  => Z_(i n) = (1 + R_0 j omega (C_0 + C_(a c)))/(j omega C_(a c)(R_0 j omega C_0 + 1)) \
  => |Z_(i n)| = (sqrt(1 + [omega R_0(C_0 + C_(a c))]^2))/(C_(a c)omega sqrt(1+(R_0 omega C_0)^2))
$
I risultati numerici sono riportati nella seguente tabella, sia per l'esercizio 6 che per l'esercizio 7 (dove cambia semplicemente il valore di $R_0$)

#show table.cell.where(y: 0): set text(weight: "bold")

#figure(
  table(
    columns: 5,
    stroke: none,

    table.header[][$f_1$][$f_2$][$f_3$][$f_4$],
    [$R_0 = 1$M $Omega$], [$1.00$ M$Omega$], [$988$ k$Omega$], [$537$ k$Omega$],[$6.37$ k$Omega$],
    [$R_0 = 50$ $ Omega$], [$15.9$ k$Omega$], [$1.57$ k$Omega$], [$89.6  $ $Omega$], [$0.318 $ $ Omega$],
  ),
  caption: [Tabella dei risultati degli Esercizi 6 e 7 dove $f_1$, $f_2$, $f_3$ e $f_4$ sono rispettivamente: $0.10$ kHz, $1.0$ kHz, $10$ kHz e $1.0$ MHz ],
) 