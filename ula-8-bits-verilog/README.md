# ULA de 8 bits em Verilog

Projeto acadêmico de uma Unidade Lógica Aritmética (ULA) com operandos de 8 bits, desenvolvido em Verilog.

## Operações previstas

- Lógicas: AND, NAND, OR, NOR e XOR.
- Aritméticas: soma, subtração, multiplicação e divisão.
- Comparações: maior ou igual (GE), menor ou igual (LE) e igualdade (EQ).

## Organização

- `codigo/`: módulos Verilog e bancada de testes.
- `resultados/`: pasta destinada às imagens das formas de onda e ao arquivo VCD.

## Arquivos Verilog

- `ula.v`: módulo principal e seleção da operação.
- `somador_sub.v`: módulo de soma e subtração.
- `multiplicador.v`: módulo multiplicador.
- `divisor.v`: módulo divisor.
- `comparador.v`: módulo comparador.
- `testbench_ULA.v`: bancada de testes.

## Como executar

Com Icarus Verilog instalado, entre na pasta `codigo/` e execute:

```bash
iverilog -g2012 -o tb_ula testbench_ULA.v
vvp tb_ula
```

A simulação gera `tb_ULA.vcd` no diretório de execução. Para visualizar as formas de onda, use GTKWave:

```bash
gtkwave tb_ULA.vcd
```

## Resultados

A pasta `resultados/` é destinada ao arquivo VCD e às capturas das simulações do somador/subtrator, multiplicador, divisor e comparador. Esses arquivos podem ser adicionados pelo upload de arquivos do GitHub.

## Observação

Os arquivos Verilog foram mantidos sem alterações em relação aos arquivos fornecidos. A bancada registra os estímulos presentes no arquivo; a relação de operações previstas no projeto não significa, por si só, que todas já tenham sido exercitadas pelo testbench.