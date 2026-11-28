# Módulo API — crAPI (sessão 5)

O crAPI é multi-contentor e pesado (~4 GB). Vem da OWASP e tem o seu próprio
compose. Antes da sessão 5, vendoriza-o aqui:

```
curl -o modules/api/docker-compose.yml \
  https://raw.githubusercontent.com/OWASP/crAPI/main/deploy/docker/docker-compose.yml
```

Depois fixa as imagens por digest (ver docs/PREPARACAO.md) e testa:

```
lab start api
```

Acede em http://localhost:8888 (emails de registo/reset em http://localhost:8025).

Nota de RAM: o `lab start api` pára automaticamente o módulo web primeiro.
Quem não aguentar localmente usa a Kali central no Guacamole.
