Os dois traços `--` são uma convenção Unix muito antiga que significa:

> **"fim das opções"**

Tudo que vier depois de `--` deve ser tratado como argumento literal, mesmo que comece com `-`.

Exemplo:

```bash
rm -- -arquivo.txt
```

Sem o `--`:

```bash
rm -arquivo.txt
```

o `rm` tentaria interpretar `-a`, `-r`, etc. como opções.

Com `--`, ele entende que `-arquivo.txt` é um nome de arquivo.

---

No Expect, o `send` também aceita opções:

```tcl
send -h
send -s
send -i spawn_id
```

Então:

```tcl
send "-teste\r"
```

pode ser interpretado como uma opção inválida.

Por isso costuma-se escrever:

```tcl
send -- "-teste\r"
```

O `--` diz ao comando `send`:

> "pare de analisar opções; o próximo argumento é o texto que quero enviar."

---

Exemplos:

```tcl
send "ls\r"
```

funciona.

```tcl
send -- "ls\r"
```

também funciona.

Mas:

```tcl
send "-abc\r"
```

pode falhar.

Enquanto:

```tcl
send -- "-abc\r"
```

envia literalmente:

```text
-abc
```

para o terminal.

---

No seu script:

```tcl
send -- "chroot /data/local/mnt /bin/ash\r"
```

e

```tcl
send "chroot /data/local/mnt /bin/ash\r"
```

são equivalentes, porque a string começa com `c`, não com `-`.

Muita gente usa sempre `send --` por hábito e segurança:

```tcl
send -- "$comando\r"
```

porque se um dia `$comando` começar com `-`, o script continua funcionando.

Portanto, o `--` **não tem relação nenhuma com o `^[[28;5R`** que você está vendo. Aquilo é uma sequência ANSI vazando do pseudo-terminal, não um problema do `send`.

