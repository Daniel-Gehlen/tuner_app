# Acoustic Guitar Tuner

Uma aplicação Flutter profissional de afinador de violão acústico, construída com uma arquitetura limpa e estruturada, pronta para ser expandida para outras ferramentas musicais.

## 🚀 Funcionalidades

- **Detecção de Pitch de Alta Precisão**: Utiliza o algoritmo YIN para capturar a frequência fundamental da nota.
- **Relógio de Afinamento (Half-Clock Gauge)**: Interface dinâmica que mostra o desvio em cents.
- **Feedback Visual Instantâneo**: Verde quando afinado, vermelho quando desalinhado.
- **Arquitetura Limpa (Clean Architecture)**: Organizado em camadas (Domain, Data, Presentation) facilitando a manutenção e escala.
- **Gerenciamento de Estado com GetX**: UI reativa e controle de estado eficiente.

## 🏗️ Estrutura do Projeto

```
lib/
├── core/            # Utilitários globais, constantes e helpers
├── data/            # Implementações de serviços externos (Audio Capture)
├── domain/          # Entidades de negócio e lógica pura (Note Detection)
└── presentation/    # Widgets, Controllers e Pages (UI)
```

## 🛠️ Tecnologias Utilizadas

- **Flutter**: Framework UI
- **GetX**: Gerenciamento de estado e navegação
- **record**: Captura de áudio de baixo nível
- **pitch_detector_dart**: Algoritmo de detecção de frequência
- **permission_handler**: Gerenciamento de permissões de hardware

## 🏁 Como Rodar

1. Certifique-se de ter o Flutter instalado.
2. Clone este repositório.
3. Execute `flutter pub get` para instalar as dependências.
4. Rode o projeto com `flutter run`.

## 👨‍💻 Autor
Desenvolvido por Daniel Gehlen (danielgehlentech@gmail.com). Projeto de demonstração de práticas profissionais com Flutter.

## 📖 Documentação
Para manter a consistência do projeto, consulte o guia de [Nomenclatura e Padrões](NOMENCLATURE.md).

---
Desenvolvido com ❤️ para músicos.
