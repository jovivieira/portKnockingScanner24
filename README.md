# Port Knocking Scanner (`/24`)

Script em Bash desenvolvido durante os estudos e exercícios práticos das aulas da **DESEC Security** para automação de sequência de pacotes `SYN` (`hping3`) em uma sub-rede `/24`, validação de respostas `SYN-ACK` (`flags=SA`) na porta final configurada e consulta HTTP via `nc` (`netcat`).

> **Aviso de Contexto e Uso:** Este script foi criado exclusivamente para fins educacionais e de laboratório no contexto das aulas da DESEC. Utilize apenas em ambientes de teste, laboratórios autorizados ou redes nas quais você tenha permissão explícita.

## Funcionalidades

* Varredura sequencial de portas em uma faixa `/24` (`<IP_da_rede>.1` até `<IP_da_rede>.254`).
* Envio de pacotes `SYN` com `hping3` na ordem informada nos argumentos.
* Barra de progresso no terminal com percentual, contagem de hosts e IP atual.
* Verificação da resposta `flags=SA` na porta final (`open_port`) e envio de requisição `GET` com `Connection: close` via `nc`.

## Pré-requisitos

* Sistema Linux (ex.: Kali Linux) com privilégios adequados para envio de pacotes raw com `hping3` (geralmente `sudo` ou `root`).
* `hping3` e `nc` (`netcat`) instalados no sistema.

## Como usar

chmod +x attackSimRedeInteira.sh
sudo ./attackSimRedeInteira.sh <IP_da_rede> <Porta1> <Porta2> [PortaFinal]

### Exemplo

sudo ./attackSimRedeInteira.sh 192.168.0 80 8080 1337

Ao executar, o script solicitará qual porta deve ser validada ao final da sequência (`open_port`). Certifique-se de que essa porta seja a última passada nos argumentos e na mesma ordem esperada pelo alvo.

## Notas de desenvolvimento

* Script feito em Bash para prática de automação de rede, manipulação de arrays, loops aninhados e formatação de saída no terminal.
* Recomenda-se manter versões ligadas a cenários específicos de laboratório em repositório privado caso não queira expor detalhes de exercícios.
