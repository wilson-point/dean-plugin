# Dean plugin

The package that lists [Dean](https://withdean.ai) in AI assistants' plugin directories. Dean itself is a hosted MCP server at `https://api.withdean.ai/mcp`; this repository holds only what a directory needs to list it.

It is the source of two plugins: the ChatGPT plugin in `dean/` and the Claude plugin in `claude/`.

## ChatGPT plugin

- `dean/plugin.json`: the plugin's identity, its ChatGPT listing, and the review test cases.
- `dean/mcp.json`: the MCP server's address and OAuth endpoints.
- `dean/assets/`: the icon.
- `scripts/check`: checks the package against ChatGPT's rules.

Files and folders whose names start with a dot are left out of the ChatGPT ZIP.

### Build the ChatGPT ZIP

Needs [`just`](https://just.systems), `jq` and `zip`.

```sh
just zip
```

This checks the package and writes `dist/dean-<version>.zip`. Upload it at <https://platform.openai.com/plugins> with **Upload new or existing plugin**.

`just check` runs the checks alone. A "problem" stops the build. A "before review" item can wait until the draft is submitted for review.

### Changing the listing

Edit `dean/plugin.json`, raise `version`, run `just zip`, and upload the new ZIP. A change to the listing or the test cases starts a new review. A change to the server's tools does not need a new ZIP.

Reviewer sign-in details are entered in the dashboard and never belong in this repository.

## Claude plugin

- `claude/.claude-plugin/plugin.json`: the plugin's identity and its listing links.
- `claude/.mcp.json`: the MCP server's address. Claude discovers the OAuth endpoints from the server.
- `claude/skills/prepare-taxes/SKILL.md`: tells Claude when to turn to Dean and how to work with it.
- `claude/README.md`: the page the directory shows for the plugin.
- `claude/assets/logo.png`: a copy of `dean/assets/logo.png`. Keep the two the same.
- `.claude-plugin/marketplace.json`: lists the Claude plugin so Claude Code can install it straight from this repository. The directory submission does not use it.

`just claude-check` runs the checks of Claude's plugin directory that can run locally. It needs Claude Code 2.1.305 or later.

To try the plugin, run `claude --plugin-dir ./claude`, or zip the `claude` folder and upload it in Claude with **Add**, then **Upload plugin**.

### Submit the Claude plugin

Submit at <https://claude.ai/directory/manage> with **Submit new**, then **Plugin bundle**. An Owner submits for a Team or Enterprise organization.

1. **Source**: this repository, plugin path `claude`, and the branch or tag to track. The portal reads what is committed and pushed.
2. **Listing details**: filled from `plugin.json` and `claude/README.md`.
3. **Data handling** and **Compliance**: answered in the portal. They are not kept here.

Dean's connector listing is a separate submission and stays in place: the plugin's `.mcp.json` points to the same server. To change the plugin, edit it, raise `version` in `claude/.claude-plugin/plugin.json`, and push.

## License

This repository is under the [MIT License](LICENSE). The Dean name and logo are trademarks of Headless Labs and are not licensed under it.
