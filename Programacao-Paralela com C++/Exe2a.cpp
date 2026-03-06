/*Exercício 2a — Paralelizando um for simples
Crie um vetor v de tamanho 100 e inicialize todos os elementos com o valor 1.
*/

#include <iostream>  
#include <omp.h>    

int main() {
    const int N = 100;  // Tamanho do vetor
    int v[N]; // Declara o vetor

    // Região paralela com for dividido entre as threads
    #pragma omp parallel for
    for (int i = 0; i < N; i++) {
        v[i] = 1;  // Cada vai receber o valor 1
    }

    // Mostra os 10 primeiros valores só pra conferir
    for (int i = 0; i < 10; i++) {
        std::cout << v[i] << " ";
    }

    return 0;
}