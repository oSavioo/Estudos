#Exe 1094 beecrowd adaptado 

def ler_int():
    while True:
        try:
            return int(input().strip())
        except ValueError:
            print("Digite um número inteiro.")

def main():
    n = ler_int()

    coelho = 0
    sapo = 0
    rato = 0

    for _ in range(n):
        while True:
            linha = input().strip().upper()
            partes = linha.split()

            if len(partes) != 2:
                print("Formato inválido. Use: <quantidade> <C|S|R>")
                continue

            qtd_str, tipo = partes

            if not qtd_str.isdigit():
                print("Quantidade inválida. Tem que ser número.")
                continue

            qtd = int(qtd_str)
            if not (1 <= qtd <= 15):
                print("Quantidade deve ser entre 1 e 15.")
                continue

            if tipo not in ("C", "S", "R"):
                print("Tipo inválido. Use C, S ou R.")
                continue

            if tipo == "C":
                coelho += qtd
            elif tipo == "S":
                sapo += qtd
            else:
                rato += qtd
            break

    total = coelho + sapo + rato

    print(f"Total: {total} cobaias")
    print(f"Total de coelhos: {coelho}")
    print(f"Total de ratos: {rato}")
    print(f"Total de sapos: {sapo}")
    print(f"Percentual de coelhos: {coelho/total:.2%}")
    print(f"Percentual de ratos: {rato/total:.2%}")
    print(f"Percentual de sapos: {sapo/total:.2%}")

if __name__ == "__main__":
    main()
