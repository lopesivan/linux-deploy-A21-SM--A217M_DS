Perfeito. Então o teclado do seu LineageOS está deslocado em relação ao que eu estimei.

Se:

```bash
adb shell input tap 360 1050
```

pressiona o **8**,

então provavelmente a grade está mais ou menos assim:

```text
1 = ~180,750
2 = ~360,750
3 = ~540,750

4 = ~180,900
5 = ~360,900
6 = ~540,900

7 = ~180,1050
8 = ~360,1050
9 = ~540,1050

0 = ~360,1200
```

Para descobrir exatamente, faça este teste:

```bash
adb shell input tap 180 750
```

e veja qual número aparece.

Depois:

```bash
adb shell input tap 360 750
adb shell input tap 540 750
```

Anote os números.

Faça o mesmo para:

```bash
adb shell input tap 180 900
adb shell input tap 360 900
adb shell input tap 540 900
```

e teremos um mapa completo do teclado.

Uma forma ainda mais rápida é usar:

```bash
adb shell getevent -lt
```

e tocar manualmente em alguns números. Mas como seu touch está instável, o método dos `input tap` é mais confiável.

Se o objetivo é digitar o PIN **2244**, precisamos primeiro identificar onde estão o **2** e o **4** nesse teclado específico. Me diga quais números correspondem a:

```text
(180,750)
(360,750)
(540,750)
(180,900)
(360,900)
(540,900)
```

e eu monto a sequência correta.

