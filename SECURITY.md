# Segurança

Plugins são código .NET que roda com as permissões do usuário no Jarvis. Por isso todo plugin é revisado antes de
entrar e o hash do pacote fica fixado neste repositório.

## Reportar um plugin malicioso ou vulnerável

Abra um aviso privado em **Security → Report a vulnerability** neste repositório (não use issues públicas).

## O que acontece com um plugin removido

Apagar o manifesto impede novas instalações e atualizações. Quem já instalou continua com a cópia local até
remover o plugin de `EnabledPlugins`. Para plugins perigosos, avise os usuários pelo README e pelo Release do Jarvis.
