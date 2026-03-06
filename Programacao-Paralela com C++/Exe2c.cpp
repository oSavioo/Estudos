/* Exercício 2 — Paralelizando um for simples
Refaça o loop com #pragma omp parallel for reduction(+:soma)*/


#include <iostream>
#include <omp.h>

int main() {
    const int N = 100; 
    int v[N]; 

    #pragma omp parallel for
    for (int i = 0; i < N; i++) {
        v[i] = 1;
    }

    int soma = 0;  // Variável para armazenar o resultado final

    // Soma em paralelo com redução
    #pragma omp parallel for reduction(+:soma)
    for (int i = 0; i < N; i++) {
        soma += v[i];  // Cada thread soma sua parte
    }

    std::cout << "Soma total dos elementos (paralela): " << soma << std::endl;

    return 0;
}