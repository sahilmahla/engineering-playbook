# Templates

Reusable starting layouts for projects in `~/Developer/projects/`.

| Template | Use when |
|---|---|
| `project-template/` | Full applications, web apps, API + frontend repos, or projects with database/infra/CI |
| `service-template/` | Focused single-service Go or Python microservice, worker, or CLI tool |

## Scaffold a new project

Use the helper script:

```bash
~/Developer/shared/scripts/new-project.sh my-app --template project
# or
~/Developer/shared/scripts/new-project.sh my-cli --template service
```

Add `--with-github-private` only when you are ready to create a private GitHub repository immediately.

## Important notes

- Templates are starting points. Delete directories you do not need (for example, a small Go CLI does not need `database/` or `infrastructure/`).
- Replace all `{{PROJECT_NAME}}` placeholders (the script does this automatically).
- Keep the project's `AGENTS.md` updated with real build, test, and run commands.
- Never commit `.env`, private keys, or `*.tfstate` files.
