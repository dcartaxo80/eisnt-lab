# Laboratório UC01490 — Executar técnicas de hacking ético (EISNT)

Os alvos vulneráveis do curso, para correres na tua Kali. Clonas uma vez,
e depois cada sessão é um comando.

## Instalação (uma vez)

```
git clone https://github.com/dcartaxo80/eisnt-lab.git
cd eisnt-lab
./setup-lab.sh
```

Se o Docker tiver sido instalado agora, **termina sessão e volta a entrar**
antes de continuar.

## Utilização

```
lab start web      # alvos web (DVWA, Juice Shop) — sessões 3 e 4
lab start api      # crAPI — sessão 5
lab start mobile   # MobSF — sessão 6
lab stop           # pára tudo
lab status         # o que está no ar e os endereços dos alvos
lab check          # valida e dá a flag de ativação
lab update         # atualiza tudo — CORRE ANTES DE CADA SESSÃO
```

## Regras

- Corre `lab update` na véspera de cada sessão (com boa rede).
- Só um módulo de cada vez. O `lab start` pára os outros sozinho.
- Os alvos são deliberadamente vulneráveis: **nunca** os exponhas à Internet
  nem os uses fora deste laboratório.
- Sem máquina para aguentar um módulo? Usa a Kali central no Guacamole.

## Alvos do módulo web

| Alvo | Endereço |
| --- | --- |
| vetra-web (DVWA) | http://172.30.0.10 |
| vetra-shop (Juice Shop) | http://172.30.0.20:3000 |
| vetra-files | http://172.30.0.30 |
