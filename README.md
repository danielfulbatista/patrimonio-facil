# Patrimônio Fácil

Sistema web acadêmico para cadastro de equipamentos e gerenciamento de
empréstimos e devoluções.

## Sobre o projeto

O Patrimônio Fácil foi desenvolvido para facilitar o controle de bens e
equipamentos, permitindo registrar itens, acompanhar sua disponibilidade
e manter o histórico de empréstimos e devoluções.

## Tecnologias utilizadas

-   PHP 8+
-   MySQL ou MariaDB
-   PDO para conexão e operações com o banco de dados
-   HTML
-   CSS
-   Bootstrap 5
-   JavaScript

## Requisitos

-   XAMPP com Apache, PHP 8 ou superior e MySQL/MariaDB.
-   Navegador atualizado.
-   Conexão com a internet para carregar os recursos do Bootstrap
    disponibilizados por CDN.

## Instalação e execução local

1.  Copie a pasta do projeto para `C:/xampp/htdocs/` com o nome
    `patrimonio-facil`.
2.  Abra o XAMPP Control Panel e inicie os serviços Apache e MySQL.
3.  Acesse `http://localhost/phpmyadmin`.
4.  Abra a opção **Importar** e selecione o arquivo SQL disponibilizado
    na pasta `database`.
5.  Execute a importação para criar as tabelas necessárias.
6.  Confira as configurações de conexão em `config/database.php`. No
    XAMPP, a configuração padrão costuma utilizar o usuário `root` e
    senha vazia. Altere esses dados caso seu ambiente utilize outra
    configuração.
7.  Acesse `http://localhost/patrimonio-facil/` no navegador.

## Funcionalidades

-   Cadastro e consulta de equipamentos.
-   Edição e exclusão de equipamentos, respeitando o histórico de
    empréstimos.
-   Registro de empréstimos com responsável e datas.
-   Registro de devoluções.
-   Atualização da disponibilidade do equipamento conforme o empréstimo
    e a devolução.
-   Busca e indicadores para acompanhamento dos registros.

## Estrutura do projeto

``` text
patrimonio-facil/
├── assets/          # Arquivos de estilo e JavaScript
├── config/          # Configuração da conexão com o banco de dados
├── database/        # Arquivos relacionados ao banco de dados
├── emprestimos/     # Operações de empréstimos e devoluções
├── equipamentos/    # Operações de cadastro e consulta de equipamentos
├── includes/        # Componentes compartilhados
├── index.php        # Página inicial
└── README.md        # Documentação do projeto
```

## Roteiro básico de testes

1.  Acesse a área de equipamentos e cadastre um novo item.
2.  Registre um empréstimo para um equipamento disponível.
3.  Confira se a situação do equipamento passa para **Emprestado**.
4.  Registre a devolução.
5.  Confira se a situação volta para **Disponível**.
6.  Teste também a busca, a edição e os indicadores disponíveis.

## Observações

Este projeto tem finalidade acadêmica e foi preparado para execução em
ambiente local. A versão atual não possui autenticação de usuários nem
controle de permissões.

Para utilização em ambiente de produção, seriam necessárias medidas
adicionais de segurança, como autenticação, autorização, proteção contra
CSRF, registro de logs e política de backups.

------------------------------------------------------------------------

**Projeto acadêmico: Patrimônio Fácil.**
