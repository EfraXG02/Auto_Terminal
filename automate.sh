#!/bin/bash

menu() {
	echo ""
	echo "=====MENU CRUD====="
	echo ""
	echo "1. Ver Ficheiros ou Diretorios"
	echo "2. Criar Ficheiro ou Diretorio"
	echo "3. Eliminar Ficheiros ou Diretorios"
	echo "4. Renomear um Ficheiro ou Diretorio"
	echo "5. Mover um Ficheiro ou Diretorio"
	echo "6. Copiar um Ficheiro ou Diretorio"
	echo "7. Sair"
}
sub-menu() {
echo ""
        echo "=====MENU====="
        echo ""
        echo "1. Navegar em Diretorios"
        echo "2. Editar conteudo do ficheiro"
        echo "3. Visualizar Conteudo"
	echo "4. Executar ficheiro"
	echo "5. Operacao CRUD"
        echo "6. Sair"
}


ver() {
	clear
	echo "=====VER FICHEIROS OU DIRETORIOS====="
	echo ""
	echo "1. Ver tudo do diretorio atual"
	echo "2. Buscar por nome do Ficheiro ou Diretorio"
	read -p "Selecione uma das opcoes acima... " op
	if [[ "$op" -eq 1 ]]; then
	echo "Aguarde..."
	sleep 2
	echo ""
	ls -hl
	elif [[ "$op" -eq 2 ]]; then
	read -p "Digite o nome do ficheiro ou diretorio: " nome
	if [[ -e "$nome" ]]; then
	if [[ -f "$nome" ]]; then
	echo "Ficheiro encontrado..."
	echo "Aguarde..."
	sleep 2
	ls "$nome"
	else
	echo "Diretorio encontrado..."
	echo ""
	echo "Conteudo do Diretorio:"
	ls -hl "$nome"
	fi
	else
	echo "FIcheiro ou Diretorio inxesistente..."
	echo "Opcao 2 para Criar Ficheiro ou Diretorio."
	date +"%H:%M:%S"
	return 1
	fi
	else
	echo "Opcao Invalida!"
	date +"%H:%M:%S"
	return 1
	fi
}
criar() {
	clear
	echo "=====CRIAR FICHEIRO OU DIRETORIO====="
	echo ""
	echo "1. Criar Ficheiro"
	echo "2. Criar Diretorio"
	read -p "Selecione uma das opcoes acima..." op
	if [[ "$op" -eq 1 ]]; then
	echo "Aguarde..."
	sleep 2
	echo ""
	echo "DICA: O ficheiro deve conter uma extensao. EX: nome.txt"
	read -p "Digite o nome do Ficheiro: " nome
	sleep 1
	echo "$nome"
	if [[ -e "$nome" ]]; then
	echo "Este ficheiro ja se encontra neste diretorio!"
	return 1
	else
	read -p "Deseja criar este ficheiro? [y/n] " op
	sleep 1
	if [[ "$op" == "y" || "$op" == "Y" ]]; then
	touch "$nome"
	echo "Ficheiro Criado com Sucesso!"
	ls "$nome"
	date +"%H:%M:%S"
	elif [[ "$op" == "n" || "$op" == "N" ]]; then
	echo "Operacao Interrompida..."
	date +"%H:%M:%S"
	else
	echo "Opcao Invalida!"
	return 1
	fi
	fi
	
	elif [[ "$op" -eq 2 ]]; then
	read -p "Digite o nome do Diretorio: " nome
	sleep 2
	echo "$nome"
	if [[ -e "$nome" ]]; then
	echo "Este Diretorio ja Existe!"
	return 1
	else
	read -p "Deseja criar este Diretorio? [y/n] " op
	sleep 1
	if [[ "$op" == "y" || "$op" == "Y" ]]; then
	mkdir "$nome"
	echo "Diretorio criado com Sucesso!"
	date +"%H:%M:%S"
	elif [[ "$op" == "n" || "$op" == "N" ]]; then
	echo "Operacao Interrompida..."
	date +"%H:%M:%S"
	else
	echo "Opcao Invalida!"
	return 1
	fi
	fi

	else
	echo "Opcao Invalida!..."
	date +"%H:%M:%S"
	return 1
	fi
}
eliminar() {
	clear
	echo "=====ELIMINAR FICHEIROS OU DIRETORIOS====="
	echo ""
	echo "ATENCAO: Antes de remover qualquer pasta ou diretorio verifique se o nome esta correto!"
	echo "Esta mexendo com o sistema onde ficheiros e pastas sao reais..."
	echo "O mal uso desta sessao pode resultar em consequencias inesperadas...."
	echo ""
	read -p "Digite o nome do Ficheiro ou Diretorio: " nome
	sleep 2
	if autentE "$nome" ; then
	if [[ -f "$nome" ]]; then

	ls -hl "$nome"
	read -p "Deseja eliminar este ficheiro? [y/n] " op
	sleep 1
	if [[ "$op" == "y" || "$op" == "Y" ]]; then
	rm -r "$nome"
	echo "Ficheiro Eliminado..."
	date +"%H:%M:%S"
	elif [[ "$op" == "n" || "$op" == "N" ]]; then
	echo "Cancelando..."
	date +"%H:%M:%S"
	else
	echo "Opcao Invalida!"
	return 1
	fi

	else
	ls -hl "$nome"
	sleep 1
	read -p "Deseja eliminar este diretorio? [y/n] " op
	if [[ "$op" == "y" || "$op" == "Y" ]]; then
	rm -r "$nome"
	echo "Diretorio Elimnado..."
	date +"%H:%M:%S"
	elif [[ "$op" == "n" || "$op" == "N" ]]; then
	echo "Cancelando..."
	date +"%H:%M:%S"
	else
	echo "Opcao Invalida!"
	return 1
	fi
	fi
	fi
}
renomear() {
	clear
	echo "=====RENOMEAR FICHEIRO OU DIRETORIO====="
	echo ""
	echo "DICA: Para ficheiros digite o nome do ficheiro junto de sua extensao. EX: nome.txt"
	read -p "Digite o nome do ficheiro ou diretorio: " nome
	sleep 2
	if autentE "$nome" ; then
	echo "Sucesso na Busca!"
	if [[ -f "$nome" ]]; then
	ls -hl "$nome"
	read -p "Deseja editar este Ficheiro? [y/n] " op
	sleep 1
	if [[ "$op" == "y" || "$op" == "Y" ]]; then
	echo "ATENCAO: Nao esqueca de adicionar a extensao do ficheiro!"
	read -p "Digite o novo nome do ficheiro: " nome2
	if autentY "$nome2" ; then
	mv "$nome" "$nome2"
	echo "Nome editado com Sucesso!"
	ls "$nome2"
	date +"%H:%M:%S"
	fi
	elif [[ "$op" == "n" || "$op" == "N" ]]; then
	echo "Operacao Cancelada..."
	date +"%H:%M:%S"
	else
	echo "Opcao Invalida!"
	return 1
	fi
	
	else
	ls -hl "$nome"
	read -p "Deseja editar este Diretorio? [y/n] " op
	sleep 1
	if [[ "$op" == "y" || "$op" == "Y" ]]; then
	read -p "Digite o novo nome do diretorio: " nome2
	if autentY "$nome2" ; then
	mv "$nome" "$nome2"
	echo "Nome editado com Sucesso!"
	date +"%H:%M:%S"
	fi
	elif [[ "$op" == "n" || "$op" == "N" ]]; then
	echo "Operacao Cancelada..."
	date +"%H:%M:%S"
	else
	echo "Opcao Invalida!"
	return 1
	fi
	fi
	fi
}
mover() {
	clear
	echo "=====MOVER FICHEIRO OU DIRETORIO====="
	echo ""
	echo "DICA: Para  mover ficheiros, digite o nome do ficheiro junto de sua extensao. EX: nome.txt"
	echo "DICA: E possivel mover um diretorio para dentro de um outro diretorio."
	read -p "Digite o nome do ficheiro ou diretorio: " nome
	sleep 2
	if autentE "$nome" ; then
	echo "Sucesso na Busca!"
	if [[ -f "$nome" ]]; then
	ls -hl "$nome"
	read -p "Deseja mover este Ficheiro? [y/n] " op
	sleep 1
	if [[ "$op" == "y" || "$op" == "Y" ]]; then
	read -p "Digite o nome do diretorio onde deseja mover: " nome2
	if autentE "$nome2" ; then
	if [[ -d "$nome2" ]]; then
	cd "$nome2"
	if autentY "$nome" ; then
	cd ..
	mv "$nome" "$nome2"
	echo "Diretorio Movido com Sucesso!"
	date +"%H:%M:%S"
	fi
	else
	echo "$nome2 nao e um diretorio!"
	return 1
	fi
	fi
	elif [[ "$op" == "n" || "$op" == "N" ]]; then
	echo "Operacao Cancelada..."
	date +"%H:%M:%S"
	else
	echo "Opcao Invalida!"
	return 1
	fi

	else
	ls -hl "$nome"
	read -p "Deseja mover este Diretorio? [y/n] " op
	sleep 1
	if [[ "$op" == "y" || "$op" == "Y" ]]; then
	read -p "Digite o nome do diretorio onde deseja mover: " nome2
	if autentE "$nome2" ; then
	if [[ -d "$nome2" ]]; then
	if [[ "$nome" == "$nome2" ]]; then
	echo "Impossivel executar esta Operacao!"
	echo "Esta movendo para o mesmo diretorio..."
	echo "$nome para $nome2"
	return 1
	else
	cd "$nome2"
	if autentY "$nome" ; then
	cd ..
	mv "$nome" "$nome2"
	echo "Diretorio Movido com Sucesso!"
	date +"%H:%M:%S"
	fi
	fi
	else
	echo "$nome2 nao e um Diretorio!"
	return 1
	fi
	fi
	elif [[ "$op" == "n" || "$op" == "N" ]]; then
	echo "Operacao Cancelada..."
	date +"%H:%M:%S"
	else
	echo "Opcao Invalida!"
	return 1
	fi
	fi
	fi	
}
copiar() {
	clear
	echo "=====COPIAR FICHEIRO OU DIRETORIO====="
	echo ""
	echo "DICA: Para  copiar ficheiros, digite o nome do ficheiro junto de sua extensao. EX: nome.txt"
	read -p "Digite o nome do ficheiro: " nome
	sleep 2
	if autentE "$nome" ; then
	echo "Sucesso na Busca!"
	if [[ -f "$nome" ]]; then
	ls -hl "$nome"
	read -p "Deseja Copiar este Ficheiro? [y/n] " op
	sleep 1
	if [[ "$op" == "y" || "$op" == "Y" ]]; then
	read -p "Digite o nome diretorio onde deseja copiar: " nome2
	if autentE "$nome2" ; then
	if [[ -d "$nome2" ]]; then
	cd "$nome2"
	if autentY "$nome"; then
	cd ..
	cp "$nome" "$nome2"
	echo "Ficheiro Copiado com Sucesso!"
	date +"%H:%M:%S"
	fi
	fi
	fi
	elif [[ "$op" == "n" || "$op" == "N" ]]; then
	echo "Operacao Cancelada..."
	date +"%H:%M:%S"
	else
	echo "Opcao Invalida!"
	return 1
	fi
	
	else
	ls -hl "$nome"
	read -p "Deseja Copiar este Diretorio? [y/n] " op
	sleep 1
	if [[ "$op" == "y" || "$op" == "Y" ]]; then
	read -p "Digite o nome diretorio onde deseja copiar: " nome2
	if autentE "$nome2" ; then
	if [[ -d "$nome2" ]]; then
	if [[ "$nome" == "$nome2" ]]; then
	echo "Impossivel executar esta Operacao!"
	echo "Esta movendo para o mesmo diretorio..."
	echo "$nome para $nome2"
	return 1
	else
	cd "$nome2"
	if autentY "$nome" ; then
	cd ..
	cp -r "$nome" "$nome2"
	echo "Ficheiro Copiado com Sucesso!"
	date +"%H:%M:%S"
	fi
	fi
	fi
	fi
	elif [[ "$op" == "n" || "$op" == "N" ]]; then
	echo "Operacao Cancelada..."
	date +"%H:%M:%S"
	else
	echo "Opcao Invalida!"
	return 1
	fi
	fi
	fi
}

autentE() {
	if [[ -e "$1" ]]; then
	if [[ -f "$1" ]]; then
	echo "Ficheiro Encontrado..."
	return 0
	else
	echo "Diretorio Encontrado..."
	return 0
	fi
	else
	echo "Ficheiro ou Pasta nao encontrado..."
	return 1
	fi
}
autentY() {
	if [[ -e "$1" ]]; then
	if [[ -f "$1" ]]; then
	echo "Este ficheiro ja se encontra neste diretorio!"
	return 1
	else
	echo "Este Diretorio ja Existe!"
	return 1
	fi
	else
	return 0
	fi
}

navegar() {
clear
echo "=====Navegar em Diretorios====="
echo ""
cd
ls
echo ""
echo "ATENCAO: Cada vez que entra desta operacao, o sistema retorna"
echo "para a pasta /home ou ~ do seu sistema"
echo "Dica: Para sair do diretorio basta digitar 0"
echo ""
read  -p "Selecione quais das pastas deseja navegar... " op
sleep 2
if [[ "$op" == "0" ]]; then
echo "Saindo do diretorio..."
cd ..
date +"%H:%M:%S"
echo ""
return 1
fi
if autentE "$op" ; then
if [[ -d "$op" ]]; then
echo ""
echo "Acesso Aceite - acedeu ao diretorio..."
sleep 1
cd "$op"
ls

while true; do
echo ""
echo "AVISO: Depois de acessar o diretorio, podera usar a opcao 4 para mais operacoes..."
echo ""
read -p "Deseja acessar alguma pasta... [y/n] " op
slee 1
if [[ "$op" == "y" || "$op" == "Y" ]]; then
read -p "Digite o diretorio onde deseja entrar: " op
if autentE "$op" ; then
if [[ -d "$op" ]]; then
echo "Acessando o diretorio..."
sleep 2
cd "$op"
ls
else
echo ""
echo "Nao e possivel acessar o ficheiro dentro desta operacao..."
echo "Por favor consulte o nosso Menu"
echo ""
return 1
fi
fi
elif [[ "$op" == "n" || "$op" == "N" ]]; then
echo ""
echo "Saindo..."
return 1
else
echo "Opcao Invalida!"
return 1
fi
done
else
echo ""
echo "Nao e possivel acessar o ficheiro nesta operacao..."
echo "Por favor, consulte o nosso Menu"
echo ""
fi
fi
}
editar() {
clear
echo "======Editar Ficheiros====="
echo ""
echo "ATENCAO: Digite o nome do ficheiro junto de sua extensao. Ex: nome.txt"
echo ""
ls
echo ""
read -p "Digite o nome do ficheiro: " nome
slee 2
if autentE "$nome" ; then
if [[ -f "$nome" ]]; then
read -p "Deseja acessar este ficheiro? [y/n] " op
sleep 1
if [[ "$op" == "y" || "$op" == "Y" ]]; then
echo "Acessando o ficheiro..."
sleep 2

while true; do
echo "Como quer executar o ficheiro?"
echo ""
echo "1. Nano(recomendado)"
echo "2. Micro"
echo "3. Vim"
echo "4. Sair"

read -p "Selecione uma das opcoes acima... " op
case $op in
1) echo "Abrindo nano editor..."
sleep 2
nano "$nome"
;;
2) echo "Abrindo o micro editor..."
sleep 2
micro "$nome"
;;
3) echo "Abrindo o vim editor..."
vim "$nome"
;;
4) echo "Saindo..."
sleep 1
break
;;
*) echo "Opcao Invalida!"
;;
esac
done

elif [[ "$op" == "n" || "$op" == "N" ]]; then
echo ""
echo "Saindo..."
return 1
else
echo "Opcao Invalida!"
return 1
fi

else
echo ""
echo "Nao e possivel acessar o diretorio..."
echo "Verifica o menu"
echo ""
return 1
fi
fi
}
visual() {
clear
echo "=====Visualizar Ficheiros====="
echo ""
ls
echo ""
read -p "Digite o nome do ficheiro: " nome
sleep 2
if autentE "$nome" ; then
echo "Carregando..."
sleep 2
clear
cat "$nome"
echo ""
echo "Ficheiro $nome"
fi
}
executar() {
clear
echo "=====Executar Ficheiros====="
echo ""
ls
echo ""
read -p "Digite o nome do ficheiro: " nome
if autentE "$nome" ; then
echo "Executando o Ficheiro..."
sleep 3
chmod +x "$nome"
echo "Permissoes aceites..."
sleep 2
./"$nome"
echo ""
echo "Execucao Encerrada..."
echo ""
fi
}




while true; do

sub-menu 

read -p "Selecione uma das opcoes acima... " op

case $op in
1) navegar ;;
2) editar ;;
3) visual ;;
4) executar ;;

5)
while true; do
menu
read -p "Selecione uma das opcoes acima... " op
case $op in
1) ver ;;
2) criar ;;
3) eliminar ;;
4) renomear ;;
5) mover ;;
6) copiar ;;
7) echo "Saindo..."
date +"%H:%M:%S"
break
;;
*) echo "Opcao Invalida!..."
;;
esac
done
;;

6) echo "Encerrando a Automacao..."
date +"%H:%M:%S"
break
;;
*) echo "Opcao Invalida!"
;;
esac
done
