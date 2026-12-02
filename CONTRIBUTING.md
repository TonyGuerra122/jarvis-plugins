# Como publicar um plugin

## 1. Crie o repositório do plugin

Um projeto .NET que referencia o `PluginLibrary` do Jarvis e implementa `IJarvisCommand` (construtor sem
parâmetros). O nome da DLL precisa ser o id do plugin: `<id>.dll`, com o id em `^[a-z0-9_]{1,64}$`.

## 2. Gere o pacote e o Release

1. Publique o plugin e crie um zip com `<id>.dll` **na raiz** (mais as dependências próprias, se houver).
2. Crie um Release no repositório do plugin (tag `v1.0.0`) e anexe o zip como `<id>.zip`.
3. Calcule o hash:
   ```powershell
   (Get-FileHash .\<id>.zip -Algorithm SHA256).Hash
   ```

## 3. Abra o PR aqui

Crie `plugins/<id>/manifest.json` com:

- `repo`: `dono/nome` do repositório do plugin
- `url`: link do zip no Release **desse mesmo repositório**
- `sha256`: o hash do passo anterior
- `sdkVersion`: a versão do SDK usada (hoje `1`)

O CI valida o schema, baixa o zip, confere o hash e o conteúdo. Depois um mantenedor revisa o código da tag.

## Regras

- Um plugin por PR.
- Atualizar = novo PR trocando `version`, `url` e `sha256`. Nunca republique um zip sob a mesma URL com outro conteúdo.
- O `id` e o `repo` não mudam depois de aceitos.
- Ações que alteram o sistema, apagam ou enviam dados devem ter `RequiresConfirmation = true`.
- Nada de baixar ou executar código externo em tempo de execução.
