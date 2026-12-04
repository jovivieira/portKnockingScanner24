#!/bin/bash
if [ "$1" == "" ]
then
	printf "\e[34mFerramenta de PortKnocking - Rede Inteira\n"
	printf "Modo de uso: \e[31m$0 <IP da rede> <Porta1> <Porta2>\e[0m\n"
	printf "\e[34mAs portas devem estar na ordem\n"
	printf "Exemplo: \e[31m$0 192.168.0 80 8080\e[0m\n"
else
	printf "\e[34mFerramenta de PortKnocking - Rede Inteira\n"
	printf "Qual porta deseja ouvir apos bater nas portas?\e[0m\n"
	printf "\e[33m[+] OBS:\e[0m \e[34mLembre-se de bater nessa porta por ultimo nos argumentos.\e[0m\n"
	read open_port
	ip=$1
	shift
	ports=("$@")

	printf "\e[34m========================================================\e[0m\n\n"
	printf "\e[34m [+] Comecando Scan na rede \e[31m$ip/24 \e[34m...\e[0m\n\n"
	printf "\e[34m========================================================\e[0m\n\n"

	total=254
	largura=28

	for host in {1..254}; do

		pct=$(( host * 100 / total ))
                preenchido=$(( host * largura / total ))
                vazio=$(( largura - preenchido ))

                barra=$(printf "%${preenchido}s" "" | tr ' ' '#')
                espacos=$(printf "%${vazio}s" "")

                printf "\r\e[34m[%s%s] %3d%% (%d/%d) -> \e[31m%s.%d\e[0m\e[K" "$barra" "$espacos" "$pct" "$host" "$total" "$ip" "$host"

		for port in "${ports[@]}"; do
			resp=$(hping3 -S -p $port -c 1 $ip.$host 2>/dev/null | grep -F "flags=SA")

		done
		if [[ "$resp" == *"flags=SA"* ]] && [[ "$port" == "$open_port" ]]; then
                        printf "\e[31m[+] Host $ip.$host vulneravel!\e[0m\n"
			printf "GET / HTTP/1.1\r\nHost: %s.%i\r\nConnection: close\r\n\r\n" $ip $host | nc -w 3 "$ip.$host" "$open_port"
                fi
	done
	printf "\e[34m========================================================\e[0m\n\n"
	printf "\e[34m [+] Scan completo!\e[0m\n\n"
	printf "\e[34m========================================================\e[0m"
fi

