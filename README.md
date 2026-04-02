# App de Controle de Leitura 📚

**Faculdade Senac Joinville** **Curso:** Análise e Desenvolvimento de Sistemas  
**Disciplina:** Desenvolvimento para Dispositivos Móveis  
**Aluno:** Lincoln Novais Mezzalira

---

## 📱 Descrição do Aplicativo
O **Leitura+** é um aplicativo mobile focado no controle de leituras pessoais. O objetivo principal do projeto é aplicar na prática os conceitos fundamentais do desenvolvimento em Flutter, simulando um fluxo completo de autenticação (Cadastro e Login sem backend real) e exibição de dados. O usuário pode criar uma conta, autenticar-se no sistema e visualizar de forma interativa a sua estante com os últimos 5 livros lidos.

## ⚙️ Funcionalidades Implementadas
* **Autenticação Simulada:** Cadastro de novo usuário e validação de credenciais na tela de login.
* **Validação de Formulários:** Verificação de campos vazios, formato de e-mail e tamanho mínimo de senha.
* **Navegação Segura:** Bloqueio do botão "voltar" na tela principal para impedir o retorno à tela de login após a autenticação.
* **Estante Virtual:** Listagem dinâmica dos últimos livros finalizados com design moderno e gradientes.
* **Modo Escuro (Dark Mode):** Alternância de tema global dinâmico com paleta de cores personalizada (Deep Orange).

## 🖥️ Descrição das Telas

### 1. Tela de Cadastro (`cadastro_screen.dart`)
* **Objetivo:** Permitir a criação de um novo perfil de leitor.
* **Campos:** Nome Completo, E-mail e Senha.
* **Comportamento:** Ao preencher corretamente os dados e clicar em "Cadastrar e Avançar", os dados são validados e o objeto do usuário é passado via argumento de rota para a tela de Login.

### 2. Tela de Login (`login_screen.dart`)
* **Objetivo:** Autenticar o usuário no aplicativo.
* **Campos:** E-mail e Senha.
* **Comportamento:** Se acessada após o cadastro, preenche o e-mail automaticamente. Valida se as credenciais inseridas batem com as cadastradas. Em caso de sucesso, exibe um simulador de carregamento e navega para a Home destruindo a pilha de navegação anterior.

### 3. Tela Home (`home_screen.dart`)
* **Objetivo:** Exibir o painel principal do leitor.
* **Elementos:** * Cartão de boas-vindas personalizado com o nome do usuário.
  * Lista (`ListView`) exibindo os 5 últimos livros lidos (incluindo títulos de tecnologia e mangás).
  * Botão de alternância para o Modo Noturno na `AppBar`.

## 🧠 Conceitos Utilizados
Durante o desenvolvimento, foram aplicados os seguintes conceitos do SDK Flutter e da linguagem Dart:
* **Linguagem Dart:** Orientação a objetos (criação de classes `Usuario` e `Livro`), manipulação de listas e funções assíncronas (`Future.delayed`).
* **Widgets Essenciais:** Construção de interfaces utilizando `Scaffold`, `Column`, `ListView.separated`, `Container` (com `BoxDecoration` e `LinearGradient`), `TextFormField`, entre outros.
* **Gerenciamento de Estado Básico:** Uso de `StatefulWidget` e `setState` para alternar o tema da aplicação dinamicamente (State Lifting).
* **Navegação e Rotas (Navigator):** * Configuração de rotas nomeadas (`onGenerateRoute`).
  * Uso de `Navigator.pushReplacementNamed()` para substituir telas.
  * Uso estratégico de `Navigator.pushNamedAndRemoveUntil()` para limpar a pilha de navegação após o login.
  * Passagem de dados entre rotas utilizando `settings.arguments`.
* **Segurança de Contexto:** Utilização do `if (!mounted) return;` para evitar erros de *async gap* ao usar o `BuildContext` após operações assíncronas.

## 🖼️ Screenshots (Demonstração)

*(Substitua os links abaixo pelas imagens reais salvas na pasta `assets` do seu projeto)*

| Cadastro | Login | Home (Modo Escuro) |
| :---: | :---: | :---: |
| <img src="./assets/cadUserScreen.png" width="220"> | <img src="./assets/loginUserScreen.png" width="220"> | <img src="./assets/homeScreen.png" width="220"> | <img src="./assets/homeScreenLight.png" width="220"> |

## 🚀 Instruções para executar o projeto localmente

1. **Clone este repositório:**
```bash
git clone git@github.com:function404/controle-de-leitura-flutter.git
```
2. **Entre na pasta do projeto:**
```bash
cd controle-de-leitura-flutter
```
3. **Instale as dependências:**
```bash
flutter pub get
```
4. **Execute o aplicativo:**
```bash
flutter run
```