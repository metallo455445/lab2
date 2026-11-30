$
  mat(R_1, 0, 0, R_2, 0,   | V_1;
      0, 0, - R_3, R_2, -R_4,| 0;
      0, 0, R_3, 0, 0, | V_2;
      -1, 0, 0, 1, 1, | 0;
      0, 1, -1, 0, 1, | 0)
      ->
      mat(
        -1, 0, 0, 1, 1, | 0;
        R_1, 0, 0, R_2, 0,   | V_1;
        0, 1, -1, 0, 1, | 0;
        0, 0, R_3, 0, 0, | V_2;
        0, 0, - R_3, R_2, -R_4,| 0;
      )
      ->
      mat(
        -1, 0, 0, 1, 1, | 0;
        0, 1, -1, 0, 1, | 0;
        0, 0, 0, R_2+R_1, R_1,   | V_1;
        0, 0, R_3, 0, 0, | V_2;
        0, 0, - R_3, R_2, -R_4,| 0;
      )
      \
      ->
      mat(
        -1, 0, 0, 1, 1, | 0;
        0, 1, -1, 0, 1, | 0;
        0, 0, 0, R_2+R_1, R_1,   | V_1;
        0, 0, 0, 0, R_3, | V_2;
        0, 0, 0, R_2, -R_4-R_3,| 0;
      )
      ->
      mat(
        -1, 0, 0, 1, 1, | 0;
        0, 1, -1, 0, 1, | 0;
        0, 0, 0, R_2, -R_4-R_3,| 0;
        0, 0, 0, R_2+R_1, R_1,   | V_1;
        0, 0, 0, 0, R_3, | V_2;
      )\
      ->mat(
        -1, 0, 0, 1, 1, | 0;
        0, 1, -1, 0, 1, | 0;
        0, 0, 0, R_2, -R_4-R_3,| 0;
        0, 0, 0, 0, R_1-((R_2+R_1)(-R_4-R_3))/R_2,   | V_1;
        0, 0, 0, 0, R_3, | V_2;
      )
      ->mat(
        -1, 0, 0, 1, 1, | 0;
        0, 1, -1, 0, 1, | 0;
        0, 0, 0, R_2, -R_4-R_3,| 0;
        0, 0, 0, 0, A,   | V_1;
        0, 0, 0, 0, R_3, | V_2;
      )
$

$
  mat(
    R_1, 0,0,0,0,0,0,0,0,R_2;
    0,0,0,0,0,0,0,0, R_3, R_2;
    0,0,0,0, R_7, 0,0, R_5, 0,0;
    0,0,0,0,0,0, R_4, 0, R_3, 0;
    0,0,0,0,0, R_6, 0, R_5, 0,0;
    1,0,0,1,0,0,0,0,0,-1;
    -1,0,0,0,0,0,1,0,-1,1;
    0,-1,-1,0,0,0,0,1,1,0;
    0,0,0,0,1,1,0,-1,0,0;
    0,0,1,0,0,-1,-1,0,0,0;
  )
$

$
  mat(
    R_1,  0, 0, 0,   0,   0,   0, V_1,   0, R_2;
      0,  0, 0, 0,   0,   0,   0, V_2, R_3, R_2;
      0,  0, 0, 0, R_7,   0,   0, V_2,   0,   0;
      0,  0, 0, 0,   0,   0, R_4, V_3, R_3,   0;
      0,  0, 0, 0,   0, R_6,   0, V_3,   0,   0;
      1,  0, 0, 1,   0,   0,   0,   0,   0,  -1;
     -1,  0, 0, 0,   0,   0,   1,   0,  -1,   1;
      0, -1,-1, 0,   0,   0,   0,   1,   1,   0;
      0,  0, 0, 0,   1,   1,   0,  -1,   0,   0;
      0,  0, 1, 0,   0,  -1,  -1,   0,   0,   0;
  )
$

$
  T/4 approx sqrt(l/(2g)) integral_0^(theta_0)dif theta 1/(sqrt(1-theta^2/2 + theta^4 /24 -1 + theta_0^2 / 2 - theta_0^4 / 24))\

    T/4 approx sqrt(l/(2g)) integral_0^(theta_0)dif theta 1/(sqrt(1/2 (theta_0^2 - theta^2) + 1/24 (theta^4 - theta_0^4)))\

    T/4 approx sqrt(l/(g)) integral_0^(theta_0)dif theta 1/(sqrt(1+1/12 dot (theta^4 - theta_0^4)/(theta_0^2 - theta^2)))dot 1/(sqrt(theta_0^2 - theta^2))\
  
    T/4 approx sqrt(l/(g)) integral_0^(theta_0)dif theta (1+1/2 ((theta_0^2+theta^2)/(12))) 1/(sqrt(theta_0^2 - theta^2))
$
Ora ho due soluzioni, quella per +1 è il pedolo al primo ordine, ora calcolo il secondo ordine

$
  T/4 approx sqrt(l/(g)) 1/24 integral_0^theta_0 (theta_0^2 + theta^2)/(sqrt(theta_0^2 - theta^2)) dif theta\

  T/4 approx sqrt(l/(g)) 1/24 integral_0^theta_0 (1+(theta/theta_0)^2)/(sqrt(1 - (theta/theta_0)^2)) (dif theta)/theta_0
$

Sostituendo $x=theta/theta_0 -> dif x = theta_0 dif theta$

$
  T/4 approx sqrt(l/g) (theta_0^2)/24 integral_0^1 (1+x^2)/(sqrt(1-x^2)) dif x\
$

Sostituendo $sin(alpha) = sqrt(1-x^2)$

$
  T/4 approx sqrt(l/g) (theta_0^2)/24 integral_0^pi (1+cos^2(alpha))/sin(alpha) dot sin(alpha) dif alpha
$

$
  T approx sqrt(l/g) pi/4 theta_0^2
$
Che unendo con il risultato not trovato prima
$
  T approx sqrt(l/g) 2pi + sqrt(l/g) pi/4 theta_0^2
$