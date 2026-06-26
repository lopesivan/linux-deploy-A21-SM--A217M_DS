```{bash}
me explica essas saidas


$ make ui-dump
UI hierchary dumped to: /sdcard/ui.xml
/sdcard/ui.xml: 1 file pulled, 0 skipped. 1.6 MB/s (7615 bytes in 0.005s)
bounds="[0,0][720,1600]"
bounds="[0,1229][720,1600]"
bounds="[0,1362][720,1404]"
bounds="[0,1404][720,1600]"
bounds="[0,68][720,1381]"
bounds="[0,68][720,1516]"
bounds="[15,1404][153,1515]"
bounds="[15,1404][705,1515]"
bounds="[153,1404][291,1515]"
bounds="[15,87][705,1362]"
bounds="[291,1404][429,1515]"
bounds="[341,1372][379,1393]"
bounds="[429,1404][567,1515]"
bounds="[567,1404][705,1515]"



[0,0][720,1600]        → tela inteira
[0,68][720,1516]       → área de conteúdo principal
[0,68][720,1381]       → área de conteúdo sem barra inferior

# barra de navegação inferior
[0,1404][720,1600]     → barra inteira
[15,1404][153,1515]    → botão 1 (esquerda)  → tap em (84, 1459)
[153,1404][291,1515]   → botão 2             → tap em (222, 1459)
[291,1404][429,1515]   → botão 3 (home?)     → tap em (360, 1459)
[429,1404][567,1515]   → botão 4             → tap em (498, 1459)
[567,1404][705,1515]   → botão 5 (direita)   → tap em (636, 1459)

# barra de status/notificação
[0,1229][720,1600]     → painel inferior
[0,1362][720,1404]     → barra fina
[341,1372][379,1393]   → elemento pequeno (ponto/indicador)
[15,1404][705,1515]    → área de botões completa


============================

$ make ui-dump2
UI hierchary dumped to: /sdcard/ui.xml
/sdcard/ui.xml: 1 file pulled, 0 skipped. 2.9 MB/s (7615 bytes in 0.002s)
bounds=[0,0][720,1600]  centro=(360,800)
bounds=[0,1229][720,1600]  centro=(360,1414)
bounds=[0,1362][720,1404]  centro=(360,1383)
bounds=[0,1404][720,1600]  centro=(360,1502)
bounds=[0,68][720,1381]  centro=(360,724)
bounds=[0,68][720,1516]  centro=(360,792)
bounds=[15,1404][153,1515]  centro=(84,1459)
bounds=[15,1404][705,1515]  centro=(360,1459)
bounds=[153,1404][291,1515]  centro=(222,1459)
bounds=[15,87][705,1362]  centro=(360,724)
bounds=[291,1404][429,1515]  centro=(360,1459)
bounds=[341,1372][379,1393]  centro=(360,1382)
bounds=[429,1404][567,1515]  centro=(498,1459)
bounds=[567,1404][705,1515]  centro=(636,1459)



# barra de navegação (y: 1404~1515)
[15,1404][153,1515]   centro=(84,1459)    → botão ESQUERDA (voltar?)
[153,1404][291,1515]  centro=(222,1459)   → botão 2
[291,1404][429,1515]  centro=(360,1459)   → botão CENTRO (home?)
[429,1404][567,1515]  centro=(498,1459)   → botão 4
[567,1404][705,1515]  centro=(636,1459)   → botão DIREITA

# indicador de página/swipe
[341,1372][379,1393]  centro=(360,1382)   → ponto indicador

# área principal
[15,87][705,1362]     centro=(360,724)    → conteúdo da tela
```




O formato é `[x1,y1][x2,y2]` — canto superior esquerdo e
canto inferior direito de cada elemento.

Para tocar no centro de um elemento o tap vai em:

```
x = (x1 + x2) / 2
y = (y1 + y2) / 2
```

Analisando sua tela (720x1600):

```
[0,0][720,1600]        → tela inteira
[0,68][720,1516]       → área de conteúdo principal
[0,68][720,1381]       → área de conteúdo sem barra inferior

# barra de navegação inferior
[0,1404][720,1600]     → barra inteira
[15,1404][153,1515]    → botão 1 (esquerda)  → tap em (84, 1459)
[153,1404][291,1515]   → botão 2             → tap em (222, 1459)
[291,1404][429,1515]   → botão 3 (home?)     → tap em (360, 1459)
[429,1404][567,1515]   → botão 4             → tap em (498, 1459)
[567,1404][705,1515]   → botão 5 (direita)   → tap em (636, 1459)

# barra de status/notificação
[0,1229][720,1600]     → painel inferior
[0,1362][720,1404]     → barra fina
[341,1372][379,1393]   → elemento pequeno (ponto/indicador)
[15,1404][705,1515]    → área de botões completa
```

Para ver o XML completo com os nomes dos elementos:

```bash
cat /tmp/ui.xml | python3 -m json.tool 2>/dev/null || \
    cat /tmp/ui.xml | xmllint --format - 2>/dev/null || \
    cat /tmp/ui.xml
```

E um target melhorado que mostra bounds com centro calculado:

```makefile
ui-dump: ## dump dos elementos com coordenadas e centro
	@$(ADB) shell uiautomator dump /sdcard/ui.xml
	@$(ADB) pull /sdcard/ui.xml /tmp/ui.xml
	@grep -o 'bounds="[^"]*"' /tmp/ui.xml | sort -u | \
		awk -F'[][,]' '{ \
			x1=$$2; y1=$$3; x2=$$5; y2=$$6; \
			cx=int((x1+x2)/2); cy=int((y1+y2)/2); \
			printf "bounds=[%s,%s][%s,%s]  centro=(%s,%s)\n", x1,y1,x2,y2,cx,cy \
		}'
```

Output:

```
bounds=[0,0][720,1600]        centro=(360,800)
bounds=[15,1404][153,1515]    centro=(84,1459)
bounds=[291,1404][429,1515]   centro=(360,1459)
...
```


Agora dá para mapear os botões de navegação com precisão. Comparando com a tela 720x1600:

```
# barra de navegação (y: 1404~1515)
[15,1404][153,1515]   centro=(84,1459)    → botão ESQUERDA (voltar?)
[153,1404][291,1515]  centro=(222,1459)   → botão 2
[291,1404][429,1515]  centro=(360,1459)   → botão CENTRO (home?)
[429,1404][567,1515]  centro=(498,1459)   → botão 4
[567,1404][705,1515]  centro=(636,1459)   → botão DIREITA

# indicador de página/swipe
[341,1372][379,1393]  centro=(360,1382)   → ponto indicador

# área principal
[15,87][705,1362]     centro=(360,724)    → conteúdo da tela
```

Para confirmar o que é cada botão:

```bash
# toca em cada botão e vê o que acontece
make coords   # liga pointer_location e abre scrcpy
```

Ou testa direto:

```makefile
# testa botões de navegação
nav-left: ## botão navegação esquerdo
	$(TAP) 84 1459

nav-center: ## botão navegação centro (home)
	$(TAP) 360 1459

nav-right: ## botão navegação direito
	$(TAP) 636 1459

nav-2: ## botão navegação 2
	$(TAP) 222 1459

nav-4: ## botão navegação 4
	$(TAP) 498 1459
```

Roda cada um e vê o que aparece na tela — assim confirma
o mapeamento real dos botões.


# vê o atributo completo no XML
cat /tmp/ui.xml | grep -o '[^<]*341,1372[^>]*>'
# ou
cat /tmp/ui.xml | python3 -c "
import sys, re
xml = sys.stdin.read()
matches = re.findall(r'<[^>]*341,1372[^>]*>', xml)
for m in matches: print(m)
"

Olhando as coordenadas:

```
[341,1372][379,1393]  → largura: 38px, altura: 21px
```

É um elemento **muito pequeno** — 38x21 pixels — localizado entre a área de conteúdo e a barra de navegação:

```
y=1362  ← fim do conteúdo principal
y=1372  ← começo desse elemento
y=1393  ← fim desse elemento
y=1404  ← começo da barra de navegação
```

Fica exatamente nessa faixa entre o conteúdo e a barra de botões. Pode ser:

- **ponto de paginação** — indica em qual página/aba você está (bolinhas)
- **handle de swipe** — a barrinha que você arrasta para cima para ir para home (gesture navigation)
- **indicador de scroll** — mostra posição na lista

Para confirmar o que é exatamente:

```bash
# vê o atributo completo no XML
cat /tmp/ui.xml | grep -o '[^<]*341,1372[^>]*>'
# ou
cat /tmp/ui.xml | python3 -c "
import sys, re
xml = sys.stdin.read()
matches = re.findall(r'<[^>]*341,1372[^>]*>', xml)
for m in matches: print(m)
"
```

O XML vai mostrar o `class` e `resource-id` do elemento —
aí fica claro o que é.



Sim! Qualquer elemento com coordenadas dá para fazer swipe. O `adb shell input swipe` aceita qualquer ponto da tela:

```bash
# swipe de baixo para cima (desbloqueia/vai para home no gesture mode)
adb shell input swipe 360 1382 360 800 300
#                     x1  y1   x2  y2  duração(ms)
```

No seu caso esse elemento em `y=1382` é provavelmente o **handle de gesture navigation** — a barrinha que você arrasta para cima para:

- ir para **home** (swipe curto)
- abrir **recents** (swipe longo e segura)

No Makefile:

```makefile
gesture-home: ## swipe para home via gesture
	$(ADB) shell input swipe 360 1382 360 800 200

gesture-recent: ## swipe longo para abrir recents
	$(ADB) shell input swipe 360 1382 360 900 600

gesture-back: ## swipe da borda esquerda para voltar
	$(ADB) shell input swipe 0 800 300 800 150
```

Testa o `gesture-home` e vê se vai para a tela inicial.

Muito mais elementos agora — parece que você está numa tela com grade de ícones ou teclado. Veja o padrão:

```
# grade regular de elementos (5 colunas x 8 linhas aprox)
# colunas: 14, 152, 291, 429, 567
# linhas:  291, 501, 711, 921, 1131, 1341, 1551

[14,291][152,501]    centro=(83,396)   → col1 lin1
[152,291][291,501]   centro=(221,396)  → col2 lin1
[291,291][429,501]   centro=(360,396)  → col3 lin1
[429,291][567,501]   centro=(498,396)  → col4 lin1
[567,291][706,501]   centro=(636,396)  → col5 lin1

[14,501][152,711]    centro=(83,606)   → col1 lin2
[152,501][291,711]   centro=(221,606)  → col2 lin2
...
```

Para ver o que é cada célula:

```bash
# mostra class e resource-id de cada elemento
cat /tmp/ui.xml | python3 -c "
import sys, re, xml.etree.ElementTree as ET
tree = ET.parse('/tmp/ui.xml')
for node in tree.iter():
    bounds = node.get('bounds','')
    text   = node.get('text','')
    cls    = node.get('class','').split('.')[-1]
    desc   = node.get('content-desc','')
    if bounds and (text or desc):
        print(f'{bounds:30s} {cls:20s} {text or desc}')
"
```

Roda isso e me mostra o output — vai revelar o nome de cada ícone/botão da grade.

