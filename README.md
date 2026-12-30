# github-action-pandoc

A docker-based github action to use pandoc

```yaml
- uses: lgmorand/github-action-pandoc@v1
  with:
    args: "--standalone --output=readme.pdf README.md"
```

`args` is passed to Pandoc as is, without going through a shell: wildcards (`*.md`) and variables (`$GITHUB_REF_NAME`) are not expanded. Use double quotes for values containing spaces (`--metadata title="My title"`).
