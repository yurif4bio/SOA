# Entrar no dir. desktop do usuario
cd ~/Desktop

#cria arvore de dir. com ano/mes/dia de 2025
mkdir -p -v 2025/{01..12}/{01..31}

# Apaga os dias excedentes
rmdir -v 2025/{04,06,09,11}/31
rmdir -v 2025/02/{29..31}

echo "# ano de 2025" > 2025/index.md

for mes in {01..12}; do
    echo "# Mês de ${mes}" > "2025/${mes}/index.md"
done

for for mes in {01..12}; do
    for dia in {01..31}; do
        echo "#Dia ${dia} de ${mes} de 2025" > "2025/${mes}/dia/index.md"
    done
done

git init .
git add .
git commit -m 'Calendario de 2025'



