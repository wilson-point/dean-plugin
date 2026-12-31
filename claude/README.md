# Dean

[Dean](https://withdean.ai) is an AI tax agent that prepares your individual federal and state income tax returns. This plugin connects Dean to Claude, so you can do your taxes from a conversation.

Dean reads the documents you give it, works through the tax rules that apply to you, and looks for the deductions and credits you qualify for. While Dean works, Claude checks on its progress and brings you Dean's questions, which you answer in the chat.

When your return is ready, you review and sign it on Dean's website. Dean files it only after you sign, and you can ask for its status at any time.

## What is in the plugin

- **The Dean connector**: Dean's hosted MCP server at `https://api.withdean.ai/mcp`. You sign in to it once with OAuth.
- **The `prepare-taxes` skill**: tells Claude when to turn to Dean and how to work with it.

The plugin runs no code on your computer.

## Install

In Claude Code:

```
/plugin install dean-ai --marketplace wilson-point/dean-plugin
```

## How to use Dean

1. Install the plugin and connect Dean when Claude asks you to sign in.
2. Ask Claude to start your tax return with Dean.
3. Give Claude your tax documents, such as your W-2s and 1099s.
4. Answer Dean's questions in the chat.
5. Review, sign, and file on Dean's website.

Things to ask:

- "Start my tax return with Dean."
- "Where does my tax return stand?"
- "What does Dean still need from me?"

## Your data

Claude sends Dean what you say about your taxes and the documents you choose to upload. Dean's [privacy policy](https://withdean.ai/privacy) and [terms of service](https://withdean.ai/terms) cover how that information is used.

Dean is AI software. It prepares your return from the documents and answers you give it, and you are responsible for reviewing the return before you sign. Explanations in chat are general information, not tax advice.

## License

This plugin is under the [MIT License](https://github.com/wilson-point/dean-plugin/blob/main/LICENSE). The Dean name and logo are trademarks of Headless Labs and are not licensed under it.

## Support

Get help at <https://app.withdean.ai/help>.

Dean is built by Headless Labs, an applied AI lab in San Francisco.
