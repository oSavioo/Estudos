/*Exercício 4 — Medindo tempo por thread
Adapte o código do exercício anterior para:
Medir e exibir o tempo gasto por cada thread*/


#include <iostream>
#include <vector>
#include <omp.h>

int main() {
    const int N = 1000000;
    std::vector<double> x(N), y(N), z(N), a(N);

    //Inicializando os vetores
    for (int i = 0; i < N; ++i) {
        x[i] = 0.001 * i;
        y[i] = 0.002 * i;
        z[i] = 0.003 * i;
    }

    //Marca o tempo total de execução
    double inicio_total = omp_get_wtime();

    //Região paralela, com cada thread mede seu próprio tempo
    #pragma omp parallel
    {
        int id = omp_get_thread_num(); //ID da thread
        double inicio = omp_get_wtime();

        //Cada thread executa parte do for
        #pragma omp for schedule(static)
        for (int i = 0; i < N; ++i) {
            a[i] = x[i]*x[i] + y[i]*y[i] + z[i]*z[i];
        }

        double fim = omp_get_wtime();
        double tempo_thread = fim - inicio;

        //Imprimindo o tempo individual de cada thread
        #pragma omp critical
        {
            std::cout << "Thread " << id << " demorou "
                      << tempo_thread << " segundos." << std::endl;
        }
    }

    double fim_total = omp_get_wtime();
    std::cout << "\nTempo total do programa: "
              << (fim_total - inicio_total) << " segundos." << std::endl;

    return 0;
}