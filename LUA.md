Porque no Alpine Linux a biblioteca padrão C é a **musl libc**, não a glibc.

Quando você instala apenas:

```sh
apk add gcc
```

você ganha o compilador, mas faltam os arquivos de desenvolvimento da libc:

```c
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
```

Esses headers vêm do pacote:

```sh
apk add musl-dev
```

---

Por exemplo, este programa:

```c
#include <stdio.h>

int main(void)
{
    printf("Olá\n");
    return 0;
}
```

sem `musl-dev` normalmente falha com erros do tipo:

```text
stdio.h: No such file or directory
```

---

No Alpine, o conjunto mínimo para desenvolver em C é:

```sh
apk add gcc musl-dev
```

ou mais completo:

```sh
apk add build-base
```

O `build-base` instala algo equivalente a:

```text
gcc
g++
make
musl-dev
binutils
libstdc++
```

---

Para o seu caso, como você programa em:

* C
* C++
* Lua
* Boost (eventualmente)

eu faria:

```sh
sudo apk add build-base
```

em vez de:

```sh
sudo apk add gcc musl-dev make
```

porque o `build-base` já traz tudo junto.

Você pode verificar a diferença:

```sh
apk info build-base
```

---

Uma curiosidade: no Ubuntu/Debian o equivalente costuma ser:

```sh
apt install build-essential
```

e no Alpine:

```sh
apk add build-base
```

Eles cumprem praticamente o mesmo papel: fornecer um ambiente completo para compilação C/C++.

