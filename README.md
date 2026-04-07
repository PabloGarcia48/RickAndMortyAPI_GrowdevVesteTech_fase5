# 👽 Rick and Morty Explorer (Flutter)

Aplicativo Flutter para explorar personagens da API pública de Rick and Morty, com visualização em **grid** e **lista**, busca por nome/espécie/ID e tela de detalhes com imagem destacada.

---

Veja abaixo vídeo de demonstração:

<p align="center">
  <img src="assets/demoRickMorty.gif" alt="Demo App" width="300"/>
</p>

---

## 📱 Sobre o Projeto

Este projeto foi adaptado para consumir a API oficial de Rick and Morty:

- Listagem paginada de personagens
- Busca por nome, espécie ou identificador
- Alternância entre visualização em grid e lista
- Cards com cor dinâmica baseada na imagem do personagem
- Tela de detalhes com imagem em destaque
- Informações como status, espécie, gênero, origem, última localização conhecida e quantidade de episódios

O aplicativo foi desenvolvido como exercício para:

- Consumir API REST com Flutter
- Trabalhar estado reativo com MobX
- Reaproveitar componentes entre diferentes modos de visualização
- Melhorar experiência visual com tema escuro e cores dinâmicas
- Organizar models, services, pages e stores

---

## 🛠️ Tecnologias Utilizadas

- Flutter
- Dart
- MobX
- flutter_mobx
- Dio
- cached_network_image
- image_palette_extractor

---

## 📐 Funcionalidades Implementadas

🔎 Busca
- Campo de pesquisa por nome, espécie ou ID
- Filtro aplicado em tempo real

🧍 Personagens
- Consumo da API `https://rickandmortyapi.com/api`
- Paginação infinita na tela principal
- Cards em grid com cor dominante da imagem
- Cards em lista com layout horizontal

🖼️ Tela de Detalhes
- Hero animation entre lista/grid e detalhes
- SliverAppBar com imagem ocupando toda a largura
- Exibição de status, espécie e gênero em chips
- Exibição de origem, última localização conhecida e quantidade de episódios

🎨 Interface
- Tema escuro
- Contraste automático do texto conforme a cor do card
- Alternância entre visualização em grade e lista

---

## 🏗️ Arquitetura

O projeto está organizado em camadas simples e bem separadas:

📦 Models
- `Character`
- `CharacterResponse`
- `CharacterDetails`

🌐 Services
- `RickMortyApiService`: responsável pelas chamadas HTTP com Dio

🧠 Stores
- `HomeStore`: paginação, busca e atualização de cor dos cards
- `DetailStore`: carregamento dos detalhes do personagem

🎨 UI
- `HomePage`: busca, alternância de layout e listagem
- `DetailPage`: exibição detalhada do personagem
- Widgets separados para card em grid e card em lista

---

## 📚 Aprendizados

Durante o desenvolvimento deste projeto, foram praticados:

- Consumo de API REST com Dio
- Modelagem de dados a partir de JSON
- Gerenciamento de estado com MobX
- Paginação e filtro local
- Criação de layouts alternativos para os mesmos dados
- Uso de cores dinâmicas com base em imagem
- Navegação com animação usando Hero

---

## 🚀 Como Executar o Projeto

1. Verifique se o Flutter está instalado:
   ```bash
   flutter --version
   ```

2. Clone o repositório:
   ```bash
   git clone https://github.com/PabloGarcia48/RickAndMortyAPI_GrowdevVesteTech_fase5
   ```

3. Acesse a pasta do projeto:
   ```bash
   cd RickAndMortyAPI_GrowdevVesteTech_fase5
   ```

4. Instale as dependências:
   ```bash
   flutter pub get
   ```

5. Execute o aplicativo:
   ```bash
   flutter run
   ```

---

## 🔗 API Utilizada

- Rick and Morty API: `https://rickandmortyapi.com/api`

---

## 📄 Licença

Este projeto foi desenvolvido para fins educacionais e de estudo com Flutter.
