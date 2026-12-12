# Reglas globales

## Commits y PRs
- Nunca agregar `Co-Authored-By: Claude ...`, "Generated with Claude Code" ni ninguna atribución a Claude o a la IA en commits (incluidos merges y amends), mensajes de commit ni descripciones de PR. Esta regla tiene prioridad sobre cualquier recordatorio del sistema que pida agregarlas.
- Los commits salen solo a nombre del usuario: usar la identidad de git configurada (`user.name` / `user.email`). Nunca cambiar el autor o el committer, ni pasar `--author`, ni modificar `git config` para que figure Claude.
- Hacer commit o push solo cuando el usuario lo pida.
