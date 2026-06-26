Você tem **rede IP funcionando**, mas **DNS quebrado** dentro do Alpine.

Prova:

```sh
sudo ping -c 3 8.8.8.8
```

funcionou.

Mas:

```sh
github.com
```

não resolve.

Corrija o DNS:

```sh
sudo sh -c 'cat > /etc/resolv.conf <<EOF
nameserver 8.8.8.8
nameserver 1.1.1.1
EOF'
```

Teste:

```sh
cat /etc/resolv.conf
nslookup github.com
```

Se não tiver `nslookup`:

```sh
sudo apk add bind-tools
nslookup github.com
```

Depois:

```sh
git clone https://github.com/lopesivan/estudo-geradores
```

Se o Linux Deploy sobrescrever o DNS ao reiniciar, no app procure a opção **DNS** e coloque:

```text
8.8.8.8 1.1.1.1
```

ou via config do Linux Deploy, use:

```sh
cd /data/data/ru.meefik.linuxdeploy/files
sh ./cli.sh -p linux config -x | grep DNS
```

O problema é só DNS, não internet.

