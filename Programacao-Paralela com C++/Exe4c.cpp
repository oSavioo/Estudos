/*Exercício 4 — Medindo tempo por thread
Adapte o código do exercício anterior para:
Mostrar quantas threads foram utilizadas no cálculo.*/

#include <iostream>
#include <vector>
#include <omp.h>

int main() {
    const int N = 1000000;
    std::vector<double> x(N), y(N), z(N), a(N);

    //Inicializa os vetores
    for (int i = 0; i < N; ++i) {
        x[i] = 0.001 * i;
        y[i] = 0.002 * i;
        z[i] = 0.003 * i;
    }

    double inicio_total = omp_get_wtime();

    int total_threads = 0; //Variável para guardar o número de threads

    //Região paralela — cada thread mede seu tempo
    #pragma omp parallel
    {
        int id = omp_get_thread_num(); // ID da thread
        double inicio = omp_get_wtime();

        //Captura o número total de threads (feito apenas uma vez)
        #pragma omp single
        {
            total_threads = omp_get_num_threads();
        }

        //Cada thread processa uma parte do vetor
        #pragma omp for schedule(static)
        for (int i = 0; i < N; ++i) {
            a[i] = x[i]*x[i] + y[i]*y[i] + z[i]*z[i];
        }

        double fim = omp_get_wtime();

        //Mostra o tempo gasto por cada thread
        #pragma omp critical
        {
            std::cout << "Thread " << id << " demorou "
                      << (fim - inicio) << " segundos." << std::endl;
        }
    }

    double fim_total = omp_get_wtime();

        std::cout << "\nTotal de threads utilizadas: " << total_threads << std::endl;
        std::cout << "Tempo total do programa: " << (fim_total - inicio_total) << " segundos." << std::endl;

    return 0;
}