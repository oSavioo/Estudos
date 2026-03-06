/*Exercício 1b — “Hello World” Paralelo
Cada thread deve imprimir uma mensagem indicando seu número (omp_get_thread_num()) e o total de threads (omp_get_num_threads()).*/

#include <iostream>
#include <omp.h>  
int main() {
    
    
    #pragma omp parallel
    {
        int id = omp_get_thread_num();      // Número da thread atual
        int total = omp_get_num_threads();  // Total de threads na região paralela

        std::cout << "Hello World da thread " << id
                  << " de " << total << std::endl;
    }
    return 0;
}