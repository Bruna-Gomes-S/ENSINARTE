## 🟢 Agenda Escolar - ENSINARTE
📝 Visão Geral do Projeto
Este repositório contém o desenvolvimento prático do Projeto Integrador V. O sistema foi concebido para modernizar a gestão de dados da ENSINARTE, substituindo processos manuais por uma Agenda Escolar Digital eficiente e segura.

O foco principal desta entrega é a organização da rotina acadêmica, permitindo o controle de acesso e o gerenciamento simplificado de alunos através de tecnologias modernas de desenvolvimento mobile.

## Sobre a ENSINARTE:

O desenvolvimento do aplicativo em parceria com a ENSINARTE – Centro Especializado em Aprendizagem, escola particular que atende majoritariamente crianças atípicas da comunidade local. O sistema foi planejado para organizar registros pedagógicos, administrativos e observações individuais, substituindo processos manuais que dificultavam o acompanhamento do aluno. O aplicativo utiliza CRUD completo, banco SQLite e metodologia XP (porém estou postando no git com o BG: HIVE), garantindo simplicidade, eficiência e entregas validadas diretamente pela direção da ENSINARTE.
Além disso, o projeto integra teoria e prática no contexto da Extensão Tecnológica, contribuindo positivamente para o ambiente escolar, promovendo organização administrativa e facilitando o acesso às informações essenciais.


## Problema Encontrado
A escola não possuía um sistema organizado para:

1.cadastro dos alunos

2.registro dos responsáveis

3.organização de turmas e horários

4.acompanhamento diário das observações

5.registro de pagamento

## Metodologia de Desenvolvimento (XP)

O projeto seguiu a metodologia Extreme Programming (XP), aplicando seus principais pilares: Planejamento Iterativo
As funcionalidades foram organizadas em pequenas entregas. A cada reunião com o parceiro, validávamos:
O que já atendia a necessidade,
O que precisava ser ajustado,
O que deveria ser adicionado ou removido.

## Testes e Validação
Cada operação CRUD foi testada individualmente:
Inserção,
Consulta,
Edição,
Exclusão,
Entregas Curtas,
Protótipo das telas.

## Requisitos Técnicos Atendidos

Aplicativo móvel (Android)
Banco de dados local (SQLite), (HIVE).
Operações CRUD completas
Interface adaptada ao público escolar
Navegação simples entre telas
Modelagem do Banco de Dados

O banco de dados é composto por:
Tabela alunos
Tabela usuarios
Tabela professores
Tabela turmas
Tabela observacoes

<img width="939" height="523" alt="image" src="https://github.com/user-attachments/assets/b1a6f515-49de-425a-91a6-bf0f0fe585d3" />



## 🛠️ Especificações Técnicas

A aplicação foi construída utilizando o ecossistema Flutter, priorizando desempenho e persistência de dados offline:

Framework: Flutter (Google) para interface multiplataforma.

Linguagem: Dart.

Banco de Dados: Mysql Hive (NoSQL).

Gerenciamento de Estado: Utilização de StatefulWidgets para controle dinâmico de dados.

## 🚀 Funcionalidades Implementadas

Módulo de Autenticação: Tela de login vinculada ao banco de dados para garantir que apenas usuários autorizados acessem o sistema da escola.

Gestão de Estudantes (CRUD): Capacidade de cadastrar novos alunos, listar os registros existentes e excluir dados obsoletos diretamente no banco de dados local.

Persistência de Dados: Integração completa com o Hive, garantindo que as informações não sejam perdidas ao fechar o aplicativo.

Interface Institucional: Design personalizado com a identidade visual do projeto, utilizando tons de verde que remetem à marca ENSINARTE.

## 📂 Organização do Código

lib/Bancodedados.dart: Camada de persistência. Contém a inicialização do Hive, abertura de boxes e funções de validação de login e manipulação de alunos

lib/main.dart: Camada de visão e controle. Define as rotas de navegação, a lógica de interface (UI) e a interação do usuário com os formulários. Contém a inicialização do Hive, abertura de boxes e funções de validação de login e manipulação de alunos.

## Resultado

Resultados e Benefícios para a
Escola

• Melhora na organização interna
• Registro diário centralizado;

• Redução de papel e anotações avulsas
• Facilidade na consulta de informações;

• Maior eficiência para a equipe
• Acompanhamento mais detalhado das crianças.

## Imagens do aplicativo final:
<img width="961" height="535" alt="image" src="https://github.com/user-attachments/assets/3b3af1f3-8baa-4acc-9162-d12a191ba04b" />

<img width="950" height="534" alt="image" src="https://github.com/user-attachments/assets/b97ae37c-d85b-43ca-a0f9-50ce8eb0da69" />

<img width="960" height="529" alt="image" src="https://github.com/user-attachments/assets/32b0edf1-ae4b-4b0b-92c9-0aded31f5296" />

<img width="933" height="532" alt="image" src="https://github.com/user-attachments/assets/7951f220-528f-40fb-9cc0-d6a751e0c3af" />
