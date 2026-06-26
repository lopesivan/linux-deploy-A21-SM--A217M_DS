```{bash}
make ui-info  | tee ui.log
./processa-taps.sh  < ui.log
```


## Abrir Youtube:

```{bash}
make ui-info  | tee ui.log
./processa-taps.sh < ui.log

sed -n '1,/Início/{/Início/!p}' ui.log| ./processa-taps.sh

make ui-info  | tee ui.log
sed -n '1,/Início/{/Início/!p}' ui.log| ./processa-taps.sh
```


## abrindo Configuracoes de desenvolvimento e fechando

```{bash}
$ make developer-settings
Starting: Intent { act=android.settings.APPLICATION_DEVELOPMENT_SETTINGS }

$ make back
adb shell input keyevent KEYCODE_BACK

$ make nav-recents
adb shell input keyevent KEYCODE_APP_SWITCH

$ make kill-app
sleep 1
adb shell input swipe 360 900 360 100 300
```



