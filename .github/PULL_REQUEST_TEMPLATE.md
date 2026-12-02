## Plugin

- Id:
- Versão:
- Repositório do plugin:
- Tag do código desta versão:

## Checklist do autor

- [ ] O PR altera só `plugins/<id>/manifest.json` de um plugin
- [ ] O zip está num Release do repositório do plugin e tem `<id>.dll` na raiz
- [ ] O `sha256` é do zip publicado
- [ ] Usei o SDK da versão atual (`sdkVersion`)
- [ ] `RequiresConfirmation` é `true` para qualquer ação que altere o sistema, apague ou envie algo

## O que o plugin acessa

Marque o que o código faz: rede, leitura/escrita de arquivos, processos, registro do Windows, PowerShell.

## Checklist de quem revisa

- [ ] Li o código da tag indicada (não só o README)
- [ ] O que o código faz bate com a descrição
- [ ] Nada de download/execução de código externo em tempo de execução
- [ ] A descrição do comando orienta bem o modelo sobre quando usá-lo
