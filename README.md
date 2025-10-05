# Testes Automatizados - ServeRest API

## Descrição
Testes automatizados para validar as funcionalidades da API ServeRest usando Robot Framework, baseados na collection do Postman.

## Estrutura do Projeto

```
robot_tests/
├── data/                    # Arquivos JSON de dados de teste
│   ├── carrinhos/          # Dados para testes de carrinhos
│   ├── login/              # Dados para testes de login
│   ├── produtos/           # Dados para testes de produtos
│   └── usuario/            # Dados para testes de usuários
├── resources/              # Keywords reutilizáveis
│   ├── carrinho_keywords.robot
│   ├── common.robot        # Funções comuns
│   ├── login_keywords.robot
│   ├── produto_keywords.robot
│   └── usuario_keywords.robot
├── test_suites/            # Suítes de teste
│   ├── login_tests.robot
│   ├── produto_tests.robot
│   └── usuario_tests.robot
└── variables/              # Variáveis globais
    └── env_variables.robot
```

## Casos de Teste Implementados

### Produtos e Carrinhos
- **TC01** - Criar produto válido
- **TC02** - Criar produto duplicado
- **TC03** - Criar produto sem token
- **TC05** - Consultar produto existente
- **TC09** - Excluir produto válido
- **TC11** - Criar carrinho válido
- **TC12** - Criar carrinho com produto duplicado
- **TC13** - Criar carrinho sem token

### Login e Usuários
- Testes de login com diferentes cenários
- Testes de criação e validação de usuários

## Como Executar

```bash
# Executar todos os testes
robot test_suites/

# Executar suíte específica
robot test_suites/produto_tests.robot

# Executar teste específico
robot -t "TC01*" test_suites/produto_tests.robot

# Executar em sequência (recomendado)
robot test_suites/usuario_tests.robot
robot test_suites/login_tests.robot
robot test_suites/produto_tests.robot
```

## Pré-requisitos

1. Executar primeiro os testes de usuário para criar usuários necessários
2. Executar testes de login para validar autenticação
3. Executar testes de produtos que dependem de usuários administradores

## Dependências

- Robot Framework
- RequestsLibrary
- JSONLibrary
- API ServeRest disponível em https://serverest.dev

## Observações

- Os testes de produtos requerem usuário administrador
- Alguns testes têm dependências entre si
- Baseado na collection "ServeRest Copy.postman_collection"