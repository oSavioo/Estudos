/*Exercício 3 — Expressão Vetorial
Implemente a expressão: a[i] = x[i]^2 + y[i]^2 + z[i]^2 para vetores de tamanho 1.000.000.
Mostre o tempo total de execução em cada versão.
*/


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

    //Versão sequencial
    double inicio_seq = omp_get_wtime(); // tempo inicial

    for (int i = 0; i < N; ++i) {
        a[i] = x[i]*x[i] + y[i]*y[i] + z[i]*z[i];
    }

    double fim_seq = omp_get_wtime(); // tempo final
    double tempo_seq = fim_seq - inicio_seq;

    std::cout << "Tempo sequencial: " << tempo_seq << " segundos\n";

    //Versão paralela
    double inicio_par = omp_get_wtime();

    #pragma omp parallel for schedule(static)
    for (int i = 0; i < N; ++i) {
        a[i] = x[i]*x[i] + y[i]*y[i] + z[i]*z[i];
    }

    double fim_par = omp_get_wtime();
    double tempo_par = fim_par - inicio_par;

    std::cout << "Tempo paralelo:   " << tempo_par << " segundos\n";

    //Mostra os 5 primeiros elementos
    for (int i = 0; i < 5; ++i) {
        std::cout << "a[" << i << "] = " << a[i] << "\n";
    }

    return 0;
}