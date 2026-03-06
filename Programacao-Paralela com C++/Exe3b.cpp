/*Exercício 3 — Expressão Vetorial
Implemente a expressão: a[i] = x[i]^2 + y[i]^2 + z[i]^2 para vetores de tamanho 1.000.000.
Paralelize com #pragma omp parallel for schedule(static).
*/


#include <iostream>
#include <vector>
#include <omp.h>

int main() {
    const int N = 1000000;
    std::vector<double> x(N), y(N), z(N), a(N);

    // Inicializa os vetores com alguns valores
    for (int i = 0; i < N; ++i) {
        x[i] = 0.001 * i;
        y[i] = 0.002 * i;
        z[i] = 0.003 * i;
    }

    // Região paralela: cada thread calcula uma parte do vetor
    #pragma omp parallel for schedule(static)
    for (int i = 0; i < N; ++i) {
        a[i] = x[i]*x[i] + y[i]*y[i] + z[i]*z[i];
    }

    // Mostra os 5 primeiros elementos
    for (int i = 0; i < 5; ++i) {
        std::cout << "a[" << i << "] = " << a[i] << "\n";
    }

    return 0;
}