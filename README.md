# 🎯 Consumo de API em Dart

Projeto desenvolvido em **Dart** para demonstrar como realizar o consumo de APIs REST, incluindo requisições HTTP, tratamento de respostas JSON e organização por camadas com o uso de modelos.

---

## 📋 Sobre o Projeto

Este projeto tem como objetivo apresentar, de forma prática, o processo de integração com APIs externas utilizando a linguagem Dart. São abordados conceitos como:

- Realização de requisições HTTP (`GET`, `POST`, etc.)
- Deserialização de dados JSON
- Organização do código com uso de **modelos (models)**
- Tratamento de erros e exceções de rede

---

## 🗂️ Estrutura do Projeto

```
Consumo-de-API-em-Dart-/
└── Consumo API/
    └── modelo/
        └── main.dart
```

---

## 🚀 Tecnologias Utilizadas

- [Dart](https://dart.dev/) — Linguagem principal do projeto
- Pacote `http` — Para realizar as requisições HTTP
- `dart:convert` — Para manipulação e parsing de JSON

---

## ⚙️ Pré-requisitos

Antes de começar, certifique-se de ter instalado em sua máquina:

- [Dart SDK](https://dart.dev/get-dart) (versão 2.12 ou superior recomendada)

Verifique a instalação com:

```bash
dart --version
```

---

## 📦 Como Executar

1. **Clone o repositório:**

```bash
git clone https://github.com/LucasSantiago1623/Consumo-de-API-em-Dart-.git
```

2. **Entre na pasta do projeto:**

```bash
cd "Consumo-de-API-em-Dart-/Consumo API/modelo"
```

3. **Instale as dependências** (se houver um `pubspec.yaml`):

```bash
dart pub get
```

4. **Execute o projeto:**

```bash
dart run main.dart
```

---

## 📡 Funcionalidades

- [x] Requisição HTTP a uma API pública
- [x] Parsing de resposta JSON
- [x] Mapeamento de dados para modelo (classe Dart)
- [x] Exibição dos dados no console

---

## 📚 Conceitos Abordados

| Conceito | Descrição |
|---|---|
| `http.get()` | Realiza requisições do tipo GET para uma URL |
| `jsonDecode()` | Converte a resposta JSON em Map Dart |
| **Model Class** | Classe responsável por mapear os dados da API |
| `async / await` | Programação assíncrona para lidar com chamadas de rede |

---

## 🤝 Contribuindo

Contribuições são bem-vindas! Sinta-se à vontade para abrir uma *issue* ou enviar um *pull request*.

1. Faça um fork do projeto
2. Crie uma branch com sua feature: `git checkout -b minha-feature`
3. Commit suas alterações: `git commit -m 'feat: minha nova feature'`
4. Push para a branch: `git push origin minha-feature`
5. Abra um Pull Request

---

## 👨‍💻 Autor

Feito por **Lucas Santiago**

[![GitHub](https://img.shields.io/badge/GitHub-LucasSantiago1623-181717?style=flat&logo=github)](https://github.com/LucasSantiago1623)

---

## 📄 Licença

Este projeto está sob a licença MIT. Consulte o arquivo [LICENSE](LICENSE) para mais detalhes.
