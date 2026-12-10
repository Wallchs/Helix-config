#!/usr/bin/env bash

# 1. Verifica se o usuário passou pelo menos um argumento
if [ -z "$1" ]; then
    echo "Erro: Nenhum arquivo .cpp foi informado."
    echo "Uso: ./run.sh meu_programa.cpp"
    exit 1
fi

# 2. Verifica se o arquivo informado realmente existe
if [ ! -f "$1" ]; then
    echo "Erro: O arquivo '$1' não foi encontrado."
    exit 1
fi

# 3. Extrai o nome base (remove o caminho e a extensão .cpp)
ARQUIVO_SRC="$1"
NOME_BASE=$(basename "$ARQUIVO_SRC" .cpp)

# 4. Compila e executa se o build for bem-sucedido
echo "Compilando $ARQUIVO_SRC..."
if g++ -std=c++23 "$ARQUIVO_SRC" -o "$NOME_BASE" -lfmt; then
    echo "----------------------------------------"
    ./"$NOME_BASE"
else
    echo "Erro na compilação!"
    exit 1
fi
