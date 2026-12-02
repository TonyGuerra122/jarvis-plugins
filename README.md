# Registro de plugins do J.A.R.V.I.S

Registro central de plugins do [Jarvis Assistant](https://github.com/TonyGuerra122/JarvisAssistant), no estilo do winget-pkgs.
Este repositório guarda **apenas manifestos**. O código de cada plugin vive no repositório do próprio autor, e o
zip é baixado do Release dele. O SHA-256 do zip fica fixado aqui, então qualquer mudança no pacote passa por PR.

## Usar um plugin

No `%APPDATA%\JarvisAssistant\config.json`:

```json
{
  "MarketplaceRepo": "TonyGuerra122/jarvis-plugins",
  "EnabledPlugins": ["standard"]
}
```

Ao iniciar, o Jarvis lê `plugins/<id>/manifest.json`, baixa o zip, confere o hash e instala. Só entram plugins que
você listou em `EnabledPlugins`.

## Publicar um plugin

Veja o [CONTRIBUTING.md](CONTRIBUTING.md).

## Plugins

| Id | Descrição |
|----|-----------|
| _(nenhum ainda)_ | |
