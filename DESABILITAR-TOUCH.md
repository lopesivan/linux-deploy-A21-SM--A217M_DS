Sim, mas depende do Android, do kernel e se você tem root.

Como seu A21s está com LineageOS + Magisk, você tem algumas opções.

### 1. Desabilitar o dispositivo de toque (melhor solução)

Descubra o touchscreen:

```bash
adb shell su -c 'getevent -lp'
```

Procure algo como:

```text
add device 1: /dev/input/event2
  name: "sec_touchscreen"
```

Depois desabilite:

```bash
adb shell su -c 'chmod 000 /dev/input/event2'
```

ou

```bash
adb shell su -c 'echo 0 > /sys/class/input/input2/enabled'
```

(se existir esse arquivo)

Para reabilitar:

```bash
adb shell su -c 'chmod 660 /dev/input/event2'
```

ou

```bash
adb shell su -c 'echo 1 > /sys/class/input/input2/enabled'
```

---

### 2. Desabilitar todos os eventos de entrada

Alguns kernels possuem:

```bash
adb shell su -c 'cmd input disable'
```

ou

```bash
adb shell su -c 'settings put secure touch_disable_mode 1'
```

Mas isso não é padrão Android.

---

### 3. Remover temporariamente o touchscreen do InputManager

Descubra o ID:

```bash
adb shell dumpsys input
```

e depois:

```bash
adb shell su -c 'echo -n "event2" > /sys/bus/input/drivers/.../unbind'
```

Para reativar:

```bash
adb shell su -c 'echo -n "event2" > /sys/bus/input/drivers/.../bind'
```

Essa é a forma que mais se aproxima de "desconectar" o touchscreen.

---

### 4. Capturar o toque e descartar eventos

Se você quiser desenvolver algo, pode abrir:

```cpp
/dev/input/eventX
```

e consumir todos os eventos antes do Android recebê-los.

É como um "grab" exclusivo do dispositivo.

No Linux:

```bash
evtest --grab /dev/input/event2
```

Em Android, um programa C/C++ pode fazer:

```cpp
ioctl(fd, EVIOCGRAB, 1);
```

e o Android deixa de receber toques.

Para liberar:

```cpp
ioctl(fd, EVIOCGRAB, 0);
```

---

### 5. Solução prática para seu A21s

Primeiro descubra o touchscreen:

```bash
adb shell su -c 'getevent -lp | grep -B2 -A10 touchscreen'
```

Depois podemos fazer um script:

```make
touch-off:
	adb shell su -c '...'

touch-on:
	adb shell su -c '...'
```

que realmente desabilita e reabilita a tela de toque enquanto mantém:

* ADB funcionando
* SSH funcionando
* Botões físicos funcionando
* Tela ligada

Mostre a saída de:

```bash
adb shell su -c 'getevent -lp'
```

e eu monto os comandos exatos para o A21s.


Na maioria dos casos, **não**.

O comando:

```bash
adb shell input tap X Y
```

não gera um toque físico no `/dev/input/eventX` do touchscreen. Ele injeta eventos através do serviço de entrada do Android (`InputManager`).

O resultado depende de **como você desabilitou o toque**:

### Caso 1: desabilitou apenas o hardware touchscreen

Exemplo:

```bash
chmod 000 /dev/input/event2
```

ou

```bash
echo 0 > /sys/class/input/input2/enabled
```

Nesse caso:

✅ `adb shell input tap` continua funcionando.

Porque o Android ainda está aceitando eventos injetados por software.

---

### Caso 2: fez EVIOCGRAB no touchscreen

Exemplo em C++:

```cpp
ioctl(fd, EVIOCGRAB, 1);
```

Nesse caso:

✅ `adb shell input tap` continua funcionando.

Você bloqueou apenas o dispositivo físico.

---

### Caso 3: desabilitou o InputManager inteiro

Alguns hacks fazem algo parecido com:

```bash
service call input ...
```

ou modificam serviços do framework.

Nesse caso:

❌ `adb shell input tap` para de funcionar.

Porque o próprio mecanismo que recebe os eventos injetados foi desligado.

---

### Caso 4: removeu o touchscreen do sistema (unbind driver)

Normalmente:

✅ `adb shell input tap` continua funcionando.

O Android acha que não existe touchscreen físico, mas aceita eventos sintéticos.

---

### Um teste simples

No A21s:

```bash
adb shell input tap 500 500
```

Se isso acende um botão na tela, então o sistema aceita eventos injetados.

Depois desabilite apenas o hardware do touchscreen e repita:

```bash
adb shell input tap 500 500
```

Se continuar funcionando (o que é o mais provável), você terá exatamente o comportamento desejado:

* dedo não funciona ❌
* adb tap funciona ✅
* adb swipe funciona ✅
* scrcpy funciona ✅
* automação funciona ✅

Esse é exatamente o mecanismo usado em quiosques (kiosks), totens e sistemas de teste automatizado Android. O toque físico é bloqueado, mas a automação continua operando pela API de entrada do Android.


