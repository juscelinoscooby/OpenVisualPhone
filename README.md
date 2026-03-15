# Open VisualPhone 🚀

**Open VisualPhone** é uma interface gráfica poderosa e compacta para o [scrcpy](https://github.com/Genymobile/scrcpy), desenvolvida em Flutter para Windows. Ela permite espelhar e controlar dispositivos Android com ultra-baixa latência e ferramentas adicionais integradas.

![Open VisualPhone Icon](assets/logo.png)

## ✨ Funcionalidades

- **USB ELITE**: Espelhamento via cabo com latência mínima otimizada para jogos.
- **WIFI GAMER**: Conexão sem fio via IP com persistência de dados.
- **Instalador de APK**: Selecione e instale APKs do seu PC diretamente no celular.
- **Gestor de Arquivos**: Atalho para navegar no armazenamento interno do dispositivo.
- **Design Gamer**: Interface escura (Neon Green/Navy Blue) moderna e compacta.
- **Auto-Configuração**: Detecta automaticamente o último IP conectado.

## 🛠️ Pré-requisitos

Para funcionar, o **Open VisualPhone** precisa dos seguintes binários no mesmo diretório ou no PATH:
- `scrcpy.exe`
- `adb.exe`
- DLLs necessárias do scrcpy (SDL2.dll, avcodec, etc).

## 🚀 Como usar

1. Baixe a última [Release](https://github.com/juscelinoscooby/OpenVisualPhone/releases).
2. Extraia o conteúdo em uma pasta.
3. Ative a **Depuração USB** no seu celular Android.
4. Execute o `open_visualphone.exe`.

## 📂 Estrutura do Projeto

- `lib/`: Código fonte em Flutter/Dart.
- `assets/`: Ícones e imagens da marca.
- `bin/`: (Opcional) Binários do ADB e Scrcpy.

## 🤝 Contribuições

Sinta-se à vontade para abrir issues ou enviar pull requests. O foco deste projeto é ser uma ferramenta aberta e eficiente para a comunidade gamer mobile.

---
*Desenvolvido com Flutter para uma experiência premium.*
