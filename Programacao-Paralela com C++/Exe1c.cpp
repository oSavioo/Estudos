/*Exercício 1c - "Hello World" Paralelo
Cada thread imprime seu número e o total de threads (4 no total).*/

#include <iostream>
#include <omp.h>

int main() {
    omp_set_num_threads(4); // Define 4 threads
    #pragma omp parallel
    {
        int id = omp_get_thread_num();     // Número da thread
        int total = omp_get_num_threads(); // Total de threads

        // Região crítica: só uma thread irá imprimir por vez
        #pragma omp critical
        {
            std::cout << "Hello World da thread " << id
                      << " de " << total << std::endl;
        }
    }
    return 0;
}
