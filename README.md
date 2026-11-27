# NeuroSteps

Aplicativo Flutter da disciplina de Desenvolvimento Mobile do Centro Universitário Tiradentes (UNIT). A Jornada de Descoberta ajuda familiares e cuidadores a observar interesses, necessidades e preferências da criança e a reunir os registros em um mapa por categorias.

**Equipe** — Luis Fernando Ferreira dos Santos, Lucas Winicios de Oliveira Cruz, Maria Eduarda de Santana e Pedro Henri Borges  
**Professor** — Petros Barreto

## Executar

Use Flutter 3.50.1 com Dart 3.14, Android SDK com Java 17 para Android ou Xcode para iOS. O app usa recursos nativos e destina-se a Android e iOS. Para testar câmera, microfone e biometria, use um aparelho compatível.

```sh
flutter doctor
flutter pub get
flutter run
```

```sh
flutter test
flutter analyze --no-fatal-infos --no-fatal-warnings
```

## Demonstração acadêmica

1. Em **Boas-vindas**, crie uma conta com e-mail e senha fictícios e complete o cadastro do responsável e da criança.
2. Na Jornada, abra **Comunicação**, leia o conteúdo e inicie a missão **Reconheça uma forma de pedir**.
3. Registre uma observação fictícia. Use câmera, galeria ou microfone para anexar uma mídia, se disponível.
4. Abra **Descobertas**, selecione a categoria **Comunicação** e consulte o registro.
5. Ative o modo avião, encerre e reabra o app e localize o mesmo registro e anexo.
6. Em **Perfil → Privacidade e segurança**, confira a opção de bloqueio por credencial do aparelho e a exclusão dos registros.

Para encerrar o acesso, abra **Perfil → Sair do perfil**. Na tela de Boas-vindas, toque em **Entrar** e use o mesmo e-mail e senha. Repita em modo avião. Há uma conta local por aparelho nesta versão. A criação e o login funcionam offline. Perfis de versões anteriores podem cadastrar uma conta mantendo os registros existentes. Com o bloqueio ativado, o app pede a credencial do aparelho ao reabrir uma sessão ativa. Após sair do perfil, use apenas e-mail e senha para entrar novamente. A conta local não oferece recuperação de senha por e-mail.

## Escopo e validação

| Item | Situação |
| --- | --- |
| Jornada e mapa | Sete etapas navegáveis, missões de observação e consulta por categoria. |
| Armazenamento | Perfil, texto e anexos ficam no armazenamento local do app. O fluxo central usa arquivos e assets locais. |
| Mídia | Foto e vídeo pela câmera ou galeria, áudio pelo microfone. Áudio e vídeo abrem no visualizador do aparelho. |
| Proteção | Bloqueio opcional na abertura do app pela credencial do aparelho. |
| Notificações | Agendamento fora desta versão. |
| Testes | Abertura do cadastro, acesso à missão, rejeição de registro vazio e restauração e exclusão de registros e anexos. A integração dos recursos nativos precisa de teste em aparelho. |

Na apresentação e no artigo, registre a validação automatizada e a validação em aparelho conforme a execução de cada uma. Os conteúdos da Jornada são roteiros de observação do cotidiano. Use perfis e mídias fictícios na demonstração acadêmica.

[Abrir a Central do Projeto](https://neurosteps-central-do-projeto.luisscopo.chatgpt.site)
