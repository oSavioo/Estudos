/*Exercício 3 — Expressão Vetorial
Implemente a expressão: a[i] = x[i]^2 + y[i]^2 + z[i]^2 para vetores de tamanho 1.000.000.
Faça a versão sequencial.*/

#include <iostream>
#include <vector>

int main() {

    const int N = 1000000;

    // Vetores de entrada e saída
    std::vector<double> x(N), y(N), z(N), a(N);

    // Inicialização
    for (int i = 0; i < N; ++i) {
        x[i] = 0.001 * i;
        y[i] = 0.002 * i;
        z[i] = 0.003 * i;
    }

    // Calculando...
    for (int i = 0; i < N; ++i) {
        a[i] = x[i]*x[i] + y[i]*y[i] + z[i]*z[i];
    }

    // Saída rápida para conferir os 5 primeiros
    for (int i = 0; i < 5; ++i) {
        std::cout << "a[" << i << "] = " << a[i] << "\n";
    }

    return 0;
}