/*Escalonamento
Use novamente o cálculo de a[i] = x[i]^2 + y[i]^2 + z[i]^2, mas:
Compare os tempos em diferentes quantidades de threads (2, 4, 8).
*/

#include <iostream>
#include <vector>
#include <omp.h>
#include <cmath>

int main() {
    const int N = 10000000; // Tamanho dos vetores 

    // Criação dos vetores 
    std::vector<double> x(N), y(N), z(N), a(N);

    // Inicialização dos vetores x, y, z
    for (int i = 0; i < N; ++i) {
        x[i] = i * 0.5;
        y[i] = i * 0.3;
        z[i] = i * 0.2;
    }

    // TESTE COM DIFERENTES QUANTIDADES DE THREADS

    // Laço para testar com 2, 4 e 8 threads
    for (int num_threads : {2, 4, 8}) {
        // Define o número de threads que o OpenMP vai usar
        omp_set_num_threads(num_threads);

        // Marca o tempo de início da execução
        double start = omp_get_wtime();

        // Paraleliza o loop com escalonamento estático
        #pragma omp parallel for schedule(static)
        for (int i = 0; i < N; ++i) {
            // Calculando...
            a[i] = x[i]*x[i] + y[i]*y[i] + z[i]*z[i];
        }

        // Marca o tempo de fim e calcula a duração
        double end = omp_get_wtime();
        std::cout << "Tempo com " << num_threads << " threads: " << (end - start) << " segundos\n";
    }

    return 0;
}