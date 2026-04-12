# Nomenclatura e Padrões de Código - Tuner App

Este documento estabelece as regras de nomenclatura e estrutura para o projeto `tuner_app`. O objetivo é garantir que o código seja auto-descritivo, fácil de conectar e que novas adições sigam os padrões já estabelecidos.

## 📏 Regra de Ouro
**Priorize o reuso sobre a criação.** Sempre utilize as nomenclaturas e termos já existentes no projeto antes de considerar criar um novo termo. Criar novas nomenclaturas apenas se for estritamente necessário.

## 🏗️ Estrutura de Pastas (Clean Architecture)

O projeto é dividido em 4 camadas principais:

1.  **`lib/core/`**: Utilitários globais, constantes, helpers e componentes que não pertencem a uma feature específica.
2.  **`lib/domain/`**: A "verdade" do negócio. Contém entidades puras, interfaces de repositórios e casos de uso (usecases).
3.  **`lib/data/`**: Implementações concretas. Contém modelos (para serialização), drivers de dados (datasources) e serviços externos.
4.  **`lib/presentation/`**: Tudo relacionado à UI e estado da tela. Contém páginas, widgets e controladores GetX.

## 🏷️ Padrões de Sufixo de Arquivos

Para facilitar a identificação imediata da função de um arquivo, utilize sempre os seguintes sufixos:

| Tipo de Arquivo | Sufixo | Exemplo |
| :--- | :--- | :--- |
| **Página de UI** | `_page.dart` | `tuner_page.dart` |
| **Controlador de Estado** | `_controller.dart` | `tuner_controller.dart` |
| **Serviço de Hardware/Externo** | `_service.dart` | `audio_service.dart` |
| **Interface de Repositório** | `_repository.dart` | `user_repository.dart` |
| **Implementação de Repositório** | `_repository_impl.dart` | `user_repository_impl.dart` |
| **Fonte de Dados** | `_datasource.dart` | `user_remote_datasource.dart` |
| **Modelo de Dados (JSON)** | `_model.dart` | `user_model.dart` |
| **Widget Customizado** | Descritivo | `tuner_gauge.dart` |

## ✍️ Regras de Nomenclatura de Código

### Classes e Tipos
Utilize **PascalCase** (ex: `TunerController`, `AudioService`). Os nomes das classes devem corresponder exatamente ao nome do arquivo (sem o sublinhado).

### Variáveis e Métodos
Utilize **camelCase** (ex: `currentFrequency`, `startRecording`).
-   **Métodos**: Devem começar com um verbo (ex: `get`, `fetch`, `update`, `handle`).
-   **Bouleanos**: Devem ser prefixados com `is`, `has` ou `should` (ex: `isRecording`, `hasPermission`).

### Casos de Uso (Usecases)
Devem ser nomeados com o verbo da ação (ex: `get_users.dart`, `detect_pitch.dart`).

## 🔗 Conectividade e Entendimento
Ao criar novas classes ou métodos, pergunte-se:
1.  "Existe algo no projeto que já faz algo similar?"
2.  "Posso estender ou reutilizar a nomenclatura existente para que o próximo dev entenda a relação instantaneamente?"

Seguindo estas diretrizes, o `tuner_app` permanecerá coeso, profissional e fácil de manter.
