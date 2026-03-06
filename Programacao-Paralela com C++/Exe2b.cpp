/*Exercício 2 — Paralelizando um for simples
Escreva um loop sequencial que soma todos os elementos.*/

#include <iostream>
#include <omp.h>

int main() {
    const int N = 100;  // Tamanho do vetor
    int v[N];      

    // Inicia o vetor com valor 1 em cada posição
    #pragma omp parallel for
    for (int i = 0; i < N; i++) {
        v[i] = 1;
    }

    int soma = 0;  // Criando a variavel para guardar a soma 

    // Loop sequencial para somar os elementos do vetor
    for (int i = 0; i < N; i++) {
        soma += v[i];  // Soma cada valor
    }
    std::cout << "Soma total dos elementos: " << soma << std::endl;
    return 0;
}