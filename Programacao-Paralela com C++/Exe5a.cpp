/*Escalonamento
Use novamente o cálculo de a[i] = x[i]^2 + y[i]^2 + z[i]^2, mas:
Execute com schedule(static) e schedule(dynamic, 1000).
*/

#include <iostream>
#include <vector>
#include <omp.h>
#include <cmath>

int main() {
    const int N = 10000000; // Tamanho dos vetores (10 milhões de elementos)

    // Criação dos vetores para armazenar os dados
    std::vector<double> x(N), y(N), z(N), a(N);

    // Inicialização dos vetores x, y, z com valores simples
    for (int i = 0; i < N; ++i) {
        x[i] = i * 0.5;
        y[i] = i * 0.3;
        z[i] = i * 0.2;
    }

    // SCHEDULE(STATIC)

    // Marca o tempo de início da execução
    double start_static = omp_get_wtime();

    // Paraleliza o loop com escalonamento estático
    // schedule(static): divide igualmente as iterações entre as threads no início da execução
    // Útil quando todas as iterações têm custo similar
    #pragma omp parallel for schedule(static)
    for (int i = 0; i < N; ++i) {
        // Cálculando...
        a[i] = x[i]*x[i] + y[i]*y[i] + z[i]*z[i];
    }

    // Marca o tempo de fim e calcula a duração
    double end_static = omp_get_wtime();
    std::cout << "Tempo com schedule(static): " << (end_static - start_static) << " segundos\n";

    // SCHEDULE(DYNAMIC, 1000)

    // Marca o tempo de início da execução
    double start_dynamic = omp_get_wtime();

    // Paraleliza o loop com escalonamento dinâmico
    // schedule(dynamic, 1000): as threads pegam blocos de 1000 iterações conforme forem ficando livres
    // Útil quando o custo das iterações pode variar ou há risco de desequilíbrio de carga entre threads
    
    #pragma omp parallel for schedule(dynamic, 1000)
    
    for (int i = 0; i < N; ++i) {
        // Cálculo: a[i] = x[i]^2 + y[i]^2 + z[i]^2
        a[i] = x[i]*x[i] + y[i]*y[i] + z[i]*z[i];
    }
    // Marca o tempo de fim e calcula a duração
    double end_dynamic = omp_get_wtime();
    std::cout << "Tempo com schedule(dynamic, 1000): " << (end_dynamic - start_dynamic) << " segundos\n";

    return 0;
}