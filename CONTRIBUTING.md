# Contribuindo · ARA 4084 Guide

Obrigado por contribuir com o **Guide**.

## Princípios

- Mantenha a experiência **local-first**: sem conta, sem rastreamento e sem envio de dados pessoais.
- Preserve os três idiomas: inglês, português e espanhol.
- Mantenha **Crystal** como linguagem principal do núcleo em `src/ara4084.cr`.
- Atualize `README.md`, `README.pt-BR.md` e `README.es.md` juntos quando mudar comportamento ou instruções.
- Ajuste ou adicione especificações em `spec/` para mudanças no núcleo.
- Não inclua dados pessoais, segredos nem arquivos gerados.
- Use mensagens de commit detalhadas, explicando o que mudou e por quê.

## Testes

```sh
crystal spec
crystal run src/demo.cr
node tests/run.mjs
```
