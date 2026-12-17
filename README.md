# ai-skills

Skills for GitHub Copilot CLI, in `skills/`.

## Usage

```sh
./install.sh
source ~/.zshrc
copiskills
```

`install.sh` adds a `copiskills` alias to `~/.zshrc`. It starts `copilot` with every skill in `skills/` loaded, and passes any arguments through to `copilot`. Run it again after moving the repo, once you have removed the old alias.
