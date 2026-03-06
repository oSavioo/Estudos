/*Exercício 1b — “Hello World” Paralelo
Crie uma região paralela com #pragma omp parallel.*/


#include <iostream>
#include <omp.h> // biblioteca para aplicar o paralelismo

int main() {
    // Cria uma região paralela
    #pragma omp parallel
    {
        // Cada thread imprime sua própria mensagem
        std::cout << "Hello World da thread " << omp_get_thread_num() << std::endl;
    }
    return 0;
}

