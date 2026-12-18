# 💰 Simulador de Investimentos — XP Investimentos (AC1 Flutter 2º tri)

Aplicativo **Flutter** desenvolvido como AC1 da disciplina de Flutter (2º trimestre). O app simula um investimento com juros compostos e aportes mensais, informa se a meta financeira foi atingida e classifica o perfil do investidor.

## ✨ Funcionalidades

- **Campos de entrada** (com widgets customizados `Texto`):
  - Valor Inicial
  - Aporte Mensal
  - Taxa de Juros (%)
  - Quantidade de Meses
  - Meta Financeira
- **Botão Calcular**: valida os campos e exibe o resultado na própria tela.
- **Botão Limpar Dados**: abre um diálogo de confirmação com as ações *Cancelar*, *Limpar tudo* e *Carregar exemplo* (valores de exemplo: R$ 1.000,00 inicial, R$ 500,00/mês, 1,2% ao mês, 24 meses, meta de R$ 30.000,00).
- Feedback ao usuário com `SnackBar`.

### Regras de cálculo

```text
montante        = valor inicial × (1 + taxa) ^ meses
total investido = valor inicial + (aporte mensal × meses)
lucro           = montante − total investido
```

- **Meta financeira:** exibe `Meta alcançada` se o montante for maior ou igual à meta; caso contrário, mostra quanto falta para atingi-la.
- **Perfil financeiro** (pela taxa de juros):
  - Conservador — taxa menor que 0,5%
  - Moderado — taxa entre 0,5% e 1,5%
  - Agressivo — taxa maior que 1,5%

## 🛠️ Tecnologias

- [Flutter](https://flutter.dev/) / [Dart](https://dart.dev/) (SDK `^3.8.1`)
- `dart:math` para a potência dos juros compostos
- Material Design
- `cupertino_icons` e `flutter_lints`

## 📁 Estrutura

```text
lib/
├── main.dart                       # Tela principal, regras de cálculo e validações
└── widgets/
    ├── custom_button.dart          # Botão customizado (botao)
    └── custom_textfield.dart       # Campo de texto numérico customizado (texto)
test/
└── widget_test.dart                # Teste padrão gerado pelo flutter create
android/ ios/ web/ windows/ linux/ macos/   # Projetos gerados pelo flutter create
pubspec.yaml                        # Configuração do projeto e dependências
```

## ▶️ Como executar

Pré-requisitos: Flutter instalado e configurado (`flutter doctor`).

```bash
flutter pub get
flutter run
```

Para rodar os testes:

```bash
flutter test
```

## 📝 Observações

- Projeto acadêmico originalmente criado com `flutter create` (pacote `flutter_ac1_2tri`).
- Artefatos de build e configurações locais de IDE (`build/`, `.dart_tool/`, `.idea/`) não são versionados.
- O nome "XP Investimentos" é usado apenas como referência visual para fins de estudo, sem vínculo com a empresa.
- O código-fonte foi mantido como entregue na atividade.
