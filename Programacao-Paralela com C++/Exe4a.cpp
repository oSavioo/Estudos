/*Exercício 4 — Medindo tempo por thread
Adapte o código do exercício anterior para:
Medir e exibir o tempo total de execução.*/

#include <iostream>
#include <vector>
#include <omp.h>

int main() {
    const int N = 1000000;
    std::vector<double> x(N), y(N), z(N), a(N);

    // Inicializa os vetores
    for (int i = 0; i < N; ++i) {
        x[i] = 0.001 * i;
        y[i] = 0.002 * i;
        z[i] = 0.003 * i;
    }

    // Marca o tempo inicial
    double inicio = omp_get_wtime();

    // Região paralela — cálculo da expressão vetorial
    #pragma omp parallel for schedule(static)
    for (int i = 0; i < N; ++i) {
        a[i] = x[i]*x[i] + y[i]*y[i] + z[i]*z[i];
    }

    // Marca o tempo final
    double fim = omp_get_wtime();

    // Mostra o tempo total de execução
    std::cout << "Tempo total de execução: " << (fim - inicio) << " segundos" << std::endl;

    return 0;
}