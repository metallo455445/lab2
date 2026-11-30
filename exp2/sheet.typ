= Serie 

== Resistenze scelte

#table(
  columns: (auto, 1fr, 1fr, 1fr),
  align: horizon,
  table.header([],[$hat(R)$],[$delta_(S I S)$], [$delta_(S T A)$]),
  [1],[],[],[], 
  [2],[],[],[],
  [3],[],[],[],
  [4],[],[],[],
  [5],[],[],[],
  [6],[],[],[],
  [7],[],[],[],
  [8],[],[],[],
)

== Errore SISTEMATICO

$
  delta_(e q)^(S I S) = delta R_i ^ (S I S) + delta R_j ^ (S I S)
$

#table(
  columns: (1fr, 1fr, 1fr, 1fr, 1fr),
  align: horizon,
  table.header([Coppia $(i,j)$], [$hat(R_(e q)) = R_i + R_j$], [$delta R_i ^ (S I S)$], [$delta R_j ^ (S I S)$], [$delta_(e q)^(S I S)$]),
  [$ ( #h(1em) , #h(1em) ) $],[],[],[],[],
  [$ ( #h(1em) , #h(1em) ) $],[],[],[],[],
  [$ ( #h(1em) , #h(1em) ) $],[],[],[],[],
  [$ ( #h(1em) , #h(1em) ) $],[],[],[],[],
  [$ ( #h(1em) , #h(1em) ) $],[],[],[],[],
  [$ ( #h(1em) , #h(1em) ) $],[],[],[],[],
  [$ ( #h(1em) , #h(1em) ) $],[],[],[],[],
)

== Errore STATISTICO

$
  delta_(e q)^(S T A) = sqrt((delta R_i ^ (S T A))^2 + (delta R_j ^ (S T A))^2 )
$

#table(
  columns: (1fr, 1fr, 1fr, 1fr, 1fr),
  align: horizon,
  table.header([Coppia $(i,j)$], [$hat(R_(e q)) = R_i + R_j$], [$delta R_i ^ (S T A)$], [$delta R_j ^ (S T A)$], [$delta_(e q)^(S T A)$]),
  [$ ( #h(1em) , #h(1em) ) $],[],[],[],[],
  [$ ( #h(1em) , #h(1em) ) $],[],[],[],[],
  [$ ( #h(1em) , #h(1em) ) $],[],[],[],[],
  [$ ( #h(1em) , #h(1em) ) $],[],[],[],[],
  [$ ( #h(1em) , #h(1em) ) $],[],[],[],[],
  [$ ( #h(1em) , #h(1em) ) $],[],[],[],[],
  [$ ( #h(1em) , #h(1em) ) $],[],[],[],[],
)
\
= Parallelo

== Resistenze scelte

#table(
  columns: (auto, 1fr, 1fr, 1fr),
  align: horizon,
  table.header([],[$hat(R)$],[$delta_(S I S)$], [$delta_(S T A)$]),
  [1],[],[],[], 
  [2],[],[],[],
  [3],[],[],[],
  [4],[],[],[],
  [5],[],[],[],
  [6],[],[],[],
  [7],[],[],[],
  [8],[],[],[],
)

== Errore SISTEMATICO

$
  delta_(e q)^(S I S) = |R_j/(R_i+R_j)|^2 delta R_i ^ (S I S) + |R_i/(R_i+R_j)|^2 delta R_j ^ (S I S)
$

#table(
  columns: (1fr, 1fr, 1fr, 1fr, 1fr),
  align: horizon,
  table.header([Coppia $(i,j)$], [$hat(R_(e q)) = (R_i R_j)/(R_i + R_j)$], [$delta R_i ^ (S I S)$], [$delta R_j ^ (S I S)$], [$delta_(e q)^(S I S)$]),
  [$ ( #h(1em) , #h(1em) ) $],[],[],[],[],
  [$ ( #h(1em) , #h(1em) ) $],[],[],[],[],
  [$ ( #h(1em) , #h(1em) ) $],[],[],[],[],
  [$ ( #h(1em) , #h(1em) ) $],[],[],[],[],
  [$ ( #h(1em) , #h(1em) ) $],[],[],[],[],
  [$ ( #h(1em) , #h(1em) ) $],[],[],[],[],
  [$ ( #h(1em) , #h(1em) ) $],[],[],[],[],
)

== Errore STATISTICO

$
  delta_(e q)^(S T A) = sqrt(((R_j/(R_i+R_j))^2 delta R_i ^ (S T A))^2 + ((R_i/(R_i+R_j))^2 delta R_j ^ (S T A))^2 )
$

#table(
  columns: (1fr, 1fr, 1fr, 1fr, 1fr),
  align: horizon,
  table.header([Coppia $(i,j)$], [$hat(R_(e q)) = (R_i R_j)/(R_i + R_j)$], [$delta R_i ^ (S T A)$], [$delta R_j ^ (S T A)$], [$delta_(e q)^(S T A)$]),
  [$ ( #h(1em) , #h(1em) ) $],[],[],[],[],
  [$ ( #h(1em) , #h(1em) ) $],[],[],[],[],
  [$ ( #h(1em) , #h(1em) ) $],[],[],[],[],
  [$ ( #h(1em) , #h(1em) ) $],[],[],[],[],
  [$ ( #h(1em) , #h(1em) ) $],[],[],[],[],
  [$ ( #h(1em) , #h(1em) ) $],[],[],[],[],
  [$ ( #h(1em) , #h(1em) ) $],[],[],[],[],
)