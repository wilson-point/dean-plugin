# Dean plugin

The package that lists [Dean](https://withdean.ai) in AI assistants' plugin directories. Dean itself is a hosted MCP server at `https://api.withdean.ai/mcp`; this repository holds only what a directory needs to list it.

Today it is the source of the ChatGPT plugin.

## Layout

- `dean/plugin.json`: the plugin's identity, its ChatGPT listing, and the review test cases.
- `dean/mcp.json`: the MCP server's address and OAuth endpoints.
- `dean/assets/`: the icon.
- `scripts/check`: checks the package against ChatGPT's rules.

Files and folders whose names start with a dot are left out of the ChatGPT ZIP, so another assistant's files (such as `.claude-plugin/`) can sit beside these.

## Build the ChatGPT ZIP

Needs [`just`](https://just.systems), `jq` and `zip`.

```sh
just zip
```

This checks the package and writes `dist/dean-<version>.zip`. Upload it at <https://platform.openai.com/plugins> with **Upload new or existing plugin**.

`just check` runs the checks alone. A "problem" stops the build. A "before review" item can wait until the draft is submitted for review.

## Changing the listing

Edit `dean/plugin.json`, raise `version`, run `just zip`, and upload the new ZIP. A change to the listing or the test cases starts a new review. A change to the server's tools does not need a new ZIP.

Reviewer sign-in details are entered in the dashboard and never belong in this repository.
