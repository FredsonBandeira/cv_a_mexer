# CV A MEXER

Um aplicativo Flutter para gerenciamento de missões e territórios, desenvolvido para facilitar o acompanhamento e organização de atividades em diferentes áreas geográficas.

## 📋 Funcionalidades

- **Autenticação**: Tela de login segura para acesso ao aplicativo
- **Dashboard Principal**: Visão geral das missões e estatísticas
- **Gerenciamento de Missões**: Lista e acompanhamento de missões ativas
- **Mapa Interativo**: Visualização de territórios e locais de missão
- **Perfil do Usuário**: Gerenciamento de informações pessoais
- **Detalhes de Território**: Informações detalhadas sobre áreas específicas
- **Navegação Intuitiva**: Interface amigável com navegação por abas

## 🛠️ Tecnologias Utilizadas

- **Flutter**: Framework principal para desenvolvimento multiplataforma
- **Dart**: Linguagem de programação
- **Google Fonts**: Para tipografia personalizada
- **Material Design**: Design system do Google para interfaces consistentes

## 🚀 Como Executar

### Pré-requisitos

- Flutter SDK instalado (versão 3.11.1 ou superior)
- Dart SDK
- Android Studio ou VS Code com extensões Flutter/Dart

### Instalação

1. Clone o repositório:
```bash
git clone https://github.com/FredsonBandeira/cv_a_mexer.git
cd cv_a_mexer
```

2. Instale as dependências:
```bash
flutter pub get
```

3. Execute o aplicativo:
```bash
flutter run
```

### Build para Produção

Para Android:
```bash
flutter build apk --release
```

Para iOS:
```bash
flutter build ios --release
```

## 📁 Estrutura do Projeto

```
lib/
├── config/
│   └── theme.dart          # Configurações de tema e estilo
├── data/
│   └── mock_data.dart      # Dados de exemplo para desenvolvimento
├── model/
│   └── user_model.dart     # Modelos de dados do usuário
├── screens/
│   ├── login_screen.dart   # Tela de autenticação
│   ├── home_screen.dart    # Dashboard principal
│   ├── missions_screen.dart # Lista de missões
│   ├── map_screen.dart     # Mapa interativo
│   ├── profile_screen.dart # Perfil do usuário
│   ├── territory_detail_screen.dart # Detalhes do território
│   └── main_navigation.dart # Navegação principal
├── utils/
│   └── app_colors.dart     # Definições de cores
└── widgets/
    ├── custom_button.dart  # Botão personalizado
    ├── mission_card.dart   # Card de missão
    ├── progress_bar.dart   # Barra de progresso
    ├── social_button.dart  # Botão social
    └── stat_card.dart      # Card de estatísticas
```

## 🧪 Testes

Execute os testes com:
```bash
flutter test
```

## 📱 Plataformas Suportadas

- Android (API 21+)
- iOS (9.0+)
- Web (Chrome, Firefox, Safari)
- Desktop (Windows, macOS, Linux)

## 🤝 Contribuição

1. Fork o projeto
2. Crie uma branch para sua feature (`git checkout -b feature/AmazingFeature`)
3. Commit suas mudanças (`git commit -m 'Add some AmazingFeature'`)
4. Push para a branch (`git push origin feature/AmazingFeature`)
5. Abra um Pull Request

## 📄 Licença

Este projeto está sob a licença MIT. Veja o arquivo `LICENSE` para mais detalhes.

## 📞 Contato

Fredson Bandeira - [GitHub](https://github.com/FredsonBandeira)

---

Desenvolvido com ❤️ usando Flutter
