O `sed '1,/Início/!d'` inclui a linha com `Início` porque o range vai **até** ela (inclusive).

Para excluir a linha do delimitador:

```bash
# exclui a linha que contém "Início"
sed '1,/Início/!d' ui.log | grep -v 'Início'

# ou só com sed
sed '1,/Início/{/Início/d}' ui.log | tail

# ou usando linha anterior ao padrão
sed '/Início/,$d' ui.log | tail
```

O mais limpo é o último — `/Início/,$d` deleta da linha com `Início` até o fim, que é o inverso do que você quer, então combina com o primeiro `sed`:

```bash
# tudo antes de Início (exclusive)
sed '/Início/,$d' ui.log

# tudo depois de Início (exclusive)
sed '1,/Início/d' ui.log
```

O `1,/Início/d` deleta do início até a linha com `Início` — o que sobra é tudo depois dela, sem incluí-la:

```bash
$ sed '1,/Início/d' ui.log
[25,1386][159,1494]            TextView             Telefone
[159,1386][293,1494]           TextView             Mensagens
[293,1386][427,1494]           TextView             Contatos
[427,1386][561,1494]           TextView             Navegador
[561,1386][695,1494]           TextView             Câmera
```


da linha 1 até /Inicio  imprimir 

* excluindo Inicio
* incluindo


```bash
# excluindo a linha com Início
sed -n '1,/Início/{/Início/!p}' ui.log

# incluindo a linha com Início
sed -n '1,/Início/p' ui.log
```
