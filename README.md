<div align="center">

# ⚡ Sistemas Digitais — Laboratórios em VHDL

**DCA0212.1 · Circuitos Digitais · UFRN / DCA**

Projetos desenvolvidos em **VHDL** no **Quartus II**, simulados por formas de onda e sintetizados no kit FPGA **Cyclone II (EP2C35F672C6)**.

![VHDL](https://img.shields.io/badge/linguagem-VHDL-8A2BE2?style=for-the-badge)
![Quartus II](https://img.shields.io/badge/IDE-Quartus%20II-0071C5?style=for-the-badge&logo=intel&logoColor=white)
![FPGA](https://img.shields.io/badge/FPGA-Cyclone%20II-00A3E0?style=for-the-badge)
![Labs](https://img.shields.io/badge/laborat%C3%B3rios-5-success?style=for-the-badge)

</div>

---

## 📚 Sumário

| Lab | Tema | Projetos | Conceitos |
|:---:|------|----------|-----------|
| **01** | [Circuito lógico](#-laboratório-01--circuito-lógico) | `circuito` | Portas lógicas, descrição estrutural |
| **02** | [Multiplexadores e decodificador](#-laboratório-02--multiplexadores-e-decodificador) | `mux_2x1`, `decodificador_7segmentos` | Circuitos combinacionais, estilo comportamental × portas |
| **03** | [Circuitos sequenciais](#-laboratório-03--circuitos-sequenciais-marca-passo) | `marcapasso_comp`, `marcapasso_portas` | Máquinas de estados (FSM), registrador de estado |
| **04** | [Calculadora](#-laboratório-04--calculadora-somadorsubtrator) | `calculadora` | Somador ripple-carry, complemento de 2, registrador com carga |
| **05** | [Unidade lógico-aritmética](#-laboratório-05--unidade-lógico-aritmética-alu) | `alu` (`calc_alu`) | ALU, extensor AL (`abext`/`cinext`), calculadora multifuncional |

---

## 🗂️ Estrutura do repositório

```text
Sistemas-Digitais/
└── Laboratorios-Circuitos-Digitais/
    ├── Lab_01/
    │   └── circuito/                    # Circuito lógico com portas AND/OR
    ├── Lab_02/
    │   ├── mux_2x1/                     # MUX 2x1, 2x1 de 4 bits e 4x1
    │   └── decodificador_7segmentos/    # Decodificador BCD → 7 segmentos
    ├── Lab_03/
    │   ├── marcapasso_comp/             # Marca-passo (FSM comportamental)
    │   └── marcapasso_portas/           # Marca-passo (registrador + lógica)
    ├── Lab_04/
    │   └── calculadora/                 # Calculadora soma/subtração de 6 bits
    └── Lab_05/
        └── alu/                         # Calculadora multifuncional com ALU
```

---

## 🔌 Laboratório 01 — Circuito lógico

📁 [`Lab_01/circuito`](Laboratorios-Circuitos-Digitais/Lab_01/circuito)

Circuito combinacional descrito de forma **estrutural**, a partir de componentes de portas lógicas.

| Arquivo | Descrição |
|---------|-----------|
| `Circuito.vhd` | Entidade principal (top-level) |
| `PortaAnd.vhd`, `PortaAnd2.vhd` | Portas AND |
| `PortaOr3.vhd`, `PortaOr4.vhd` | Portas OR de 3 e 4 entradas |
| `Waveform.vwf` | Simulação |

---

## 🔀 Laboratório 02 — Multiplexadores e decodificador

### Multiplexadores
📁 [`Lab_02/mux_2x1`](Laboratorios-Circuitos-Digitais/Lab_02/mux_2x1)

| Arquivo | Descrição |
|---------|-----------|
| `mux_2x1_portas.vhd` | MUX 2x1 por portas lógicas |
| `mux_2x1_comportamental.vhd` | MUX 2x1 comportamental |
| `mux_2x1_4bits.vhd` | MUX 2x1 com barramento de 4 bits |
| `mux_4x1_comportamental.vhd` | MUX 4x1 comportamental |

### Decodificador de 7 segmentos
📁 [`Lab_02/decodificador_7segmentos`](Laboratorios-Circuitos-Digitais/Lab_02/decodificador_7segmentos)

| Arquivo | Descrição |
|---------|-----------|
| `decodificador_7segmentos_portas.vhd` | Versão por equações booleanas |
| `decodificador_7segmentos_comportamental.vhd` | Versão comportamental |

---

## 💓 Laboratório 03 — Circuitos sequenciais (marca-passo)

Bloco de controle de um **marca-passo** básico, projetado com o processo de 5 passos para máquinas de estados.

| Projeto | Abordagem |
|---------|-----------|
| 📁 [`marcapasso_comp`](Laboratorios-Circuitos-Digitais/Lab_03/marcapasso_comp) | FSM descrita de forma **comportamental** |
| 📁 [`marcapasso_portas`](Laboratorios-Circuitos-Digitais/Lab_03/marcapasso_portas) | **Registrador de estado** (`reg2.vhd`) + **lógica combinacional** (`combinacional_marcapasso.vhd`) |

---

## ➕ Laboratório 04 — Calculadora (somador/subtrator)

📁 [`Lab_04/calculadora`](Laboratorios-Circuitos-Digitais/Lab_04/calculadora)

Calculadora de **6 bits** que soma ou subtrai dois números (em complemento de 2) vindos de chaves DIP e exibe o resultado em LEDs. A entrada `f` escolhe a operação e o botão `e` (“igual”) carrega o resultado no registrador.

```text
 A ──┐                       ┌──────────────┐
     ├─► somador_subtrator ─►│ registrador  ├─► LEDs
 B ──┘          ▲            │   6 bits     │
                f            └──▲───────▲───┘
                                e      clk
```

| `f` | Operação |
|:---:|----------|
| 0 | `S = A + B` |
| 1 | `S = A − B` (A + B̅ + 1) |

| Arquivo | Descrição |
|---------|-----------|
| `calculadora.vhd` | **Top-level**: somador/subtrator + registrador |
| `somador_subtrator.vhd` | Inverte B via MUX e usa `sub` como carry-in |
| `mux2x1_6bits.vhd` | MUX 2x1 de 6 bits por portas lógicas |
| `somador_6bits.vhd` | Somador ripple-carry com 6 somadores completos |
| `somador_completo.vhd` | Somador completo (full adder) |
| `registrador_6bits.vhd` | Registrador com carga paralela (`ld`) |
| `Waveform_calculadora.vwf` | Simulação |

---

## 🧮 Laboratório 05 — Unidade lógico-aritmética (ALU)

📁 [`Lab_05/alu`](Laboratorios-Circuitos-Digitais/Lab_05/alu)

**Calculadora multifuncional de 6 bits** baseada em uma ALU composta por um **extensor AL** e um **somador**. As chaves `x`, `y`, `z` selecionam uma de oito operações. O extensor é feito apenas com **lógica combinacional** (sem multiplexadores): cada bit passa por um `abext` e o carry de entrada vem do `cinext`.

```text
          ┌──────────── ALU ─────────────┐
 A ──┐    │  ┌──────────┐ IA ┌─────────┐ │   ┌─────────────┐
     ├───►│  │ Extensor ├───►│ Somador ├─┼─► │ Registrador ├─► LEDs
 B ──┘    │  │    AL    ├───►│ 6 bits  │ │   │   6 bits    │
x,y,z ───►│  │abext×6 + ├IB─►│         │ │   └──▲──────▲───┘
          │  │  cinext  ├cin►│         │ │      e     clk
          │  └──────────┘    └─────────┘ │
          └──────────────────────────────┘
```

| x | y | z | Operação | IA | IB | cin |
|:-:|:-:|:-:|----------|:--:|:--:|:---:|
| 0 | 0 | 0 | `S = A + B` | A | B | 0 |
| 0 | 0 | 1 | `S = A − B` | A | B̅ | 1 |
| 0 | 1 | 0 | `S = A + 1` | A | 0 | 1 |
| 0 | 1 | 1 | `S = A` | A | 0 | 0 |
| 1 | 0 | 0 | `S = A AND B` | A·B | 0 | 0 |
| 1 | 0 | 1 | `S = A OR B` | A+B | 0 | 0 |
| 1 | 1 | 0 | `S = A XOR B` | A⊕B | 0 | 0 |
| 1 | 1 | 1 | `S = NOT A` | A̅ | 0 | 0 |

**Equações:**

```text
cin = x'·(y ⊕ z)
ib  = x'·y'·(z ⊕ b)
ia  = x'·a + x·y'·a·b + x·y'·z·a + x·z·a'·b + x·y·z·a' + x·y·a'·b + x·y·z'·a·b'
```

| Arquivo | Descrição |
|---------|-----------|
| `calc_alu.vhd` | **Top-level**: ALU + registrador de saída |
| `alu.vhd` | ALU = extensor AL + somador de 6 bits |
| `extensor.vhd` | Extensor AL: 6 × `abext` + `cinext` |
| `abext.vhd` | Lógica combinacional de `ia`/`ib` por bit |
| `cinext.vhd` | Lógica combinacional do carry de entrada |
| `somador_6bits.vhd`, `somador_completo.vhd` | Somador ripple-carry |
| `registrador_6bits.vhd` | Registrador com carga paralela (`ld`) |
| `Waveform_op1.vwf` | Simulação |

---

## 🛠️ Como abrir e simular no Quartus II

1. Clone o repositório:
   ```bash
   git clone https://github.com/Douglas-Amon/Sistemas-Digitais.git
   ```
2. No Quartus II, vá em **File → Open Project** e abra o arquivo `.qpf` da pasta do projeto.
3. Confira o dispositivo (**Cyclone II – EP2C35F672C6**) e a entidade top-level em **Assignments → Settings**.
4. Compile com **Processing → Start Compilation** (`Ctrl + L`).
5. Para simular, abra o arquivo `.vwf` do projeto e execute a simulação funcional.

> [!NOTE]
> Os arquivos gerados pela compilação e simulação (`db/`, `incremental_db/`, `output_files/`, `simulation/`, `*.bak`, `*.qws`…) são ignorados pelo [`.gitignore`](.gitignore). Apenas os projetos, códigos-fonte VHDL e formas de onda são versionados.

---

<div align="center">

Feito por **[Douglas Amon](https://github.com/Douglas-Amon)** , **[Anajulia Soares](https://github.com/anajuliafreitas132)**· UFRN

</div>
