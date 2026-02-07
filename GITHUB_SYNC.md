# Sincronização Automática com GitHub

## Visão Geral

Este projeto está configurado para sincronizar automaticamente com o GitHub após cada checkpoint salvo.

## Como Funciona

1. **Você faz alterações** no projeto local
2. **Clica em "Salvar Checkpoint"** no Manus
3. **Automaticamente** o código é enviado para GitHub
4. **GitHub fica sempre atualizado** com as últimas mudanças

## Configuração

- **Repositório GitHub:** https://github.com/vanzer80/material-request-system
- **Branch:** main
- **Remote:** github
- **Status:** ✅ Ativo

## Arquivos de Configuração

- `.github-sync-config.json` - Configuração de sincronização
- `scripts/sync-github.sh` - Script de sincronização

## Monitorando a Sincronização

Para verificar se a sincronização funcionou:

```bash
# Ver histórico de commits
git log --oneline -10

# Ver remotes configurados
git remote -v

# Fazer push manual (se necessário)
git push github main
```

## Troubleshooting

### Sincronização não funcionou?

1. Verifique se o remote está configurado:
   ```bash
   git remote -v
   ```

2. Teste o push manualmente:
   ```bash
   git push github main
   ```

3. Verifique as permissões do GitHub:
   - Acesse https://github.com/vanzer80/material-request-system
   - Verifique se você tem permissão de push

## Próximas Alterações

Todas as próximas alterações que você fizer serão automaticamente sincronizadas com GitHub quando você salvar um checkpoint! 🚀
