# Dean

File your federal and state taxes

Dean is an AI tax agent that prepares your individual federal and state income tax returns. Connect it to Claude and do your taxes from a conversation.

Dean reads the documents you give it, works through the tax rules that apply to you, and looks for the deductions and credits you qualify for. While Dean works, Claude checks on its progress and brings you Dean's questions, which you answer in the chat.

When your return is ready, you review and sign it on Dean's website. Dean files it only after you sign, and you can ask for its status at any time.

How to use Dean:

1. Ask Claude to start your tax return with Dean.
2. Tell Claude which tax documents to upload securely through Dean's website.
3. Answer Dean's questions in the chat.
4. Review, sign, and file on Dean's website.

Dean is built by Headless Labs, an applied AI lab in San Francisco. Dean is AI software. It prepares your return from the documents and answers you give it, and you are responsible for reviewing the return before you sign. Explanations in chat are general information, not tax advice.

## Install

In Claude Code:

```
/plugin install withdean --marketplace wilson-point/dean-plugin
```

The plugin connects Claude to Dean's hosted MCP server at `https://api.withdean.ai/mcp`, where you sign in once. It runs no code on your computer.

## Support

Get help at <https://app.withdean.ai/help>. Dean's [privacy policy](https://withdean.ai/privacy) and [terms of service](https://withdean.ai/terms) cover how your information is used.

## License

This plugin is under the [MIT License](https://github.com/wilson-point/dean-plugin/blob/main/LICENSE). The Dean name and logo are trademarks of Headless Labs and are not licensed under it.
