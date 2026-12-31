---
name: prepare-taxes
description: Prepares and files a person's individual federal and state income tax returns with Dean, an AI tax agent. Use when the person asks to do, start, prepare or file their taxes, asks where their tax return or refund filing stands, wants to give Dean a tax document (a W-2, a 1099, a prior-year return, an IRS or state letter), or tells you something about their taxes while a return is in progress.
---

# Prepare taxes with Dean

Dean prepares the return. Your part is to carry messages between the person and Dean through the tools of the `dean` MCP server, which this plugin connects.

## Before the first call

The tools need the person to connect Dean once. If the `dean` server's tools are missing or a call says the person is not signed in, tell them to connect Dean (in Claude Code, `/mcp`, then `dean`; in Claude, the Dean connector on this plugin's page) and stop until they have.

## What to do

1. Call `get_status` first, every time. It says where the return stands and what Dean needs next.
2. Do what the server's instructions and the tool's `message` say, and nothing they do not say. They are the source of truth for each step: which questions to ask the person, which tool takes their answer, how long to wait before checking again, and what to say when the return is ready to sign or is filed.
3. Ask the person only what Dean asks. Do not add questions of your own, and do not answer for them.
4. Send Dean everything the person says about their taxes with `send_message`, in their own amounts, dates and names. Do not round, add up, or conclude anything.
5. Send a document with `upload_doc`, then the HTTP PUT that tool describes. Keep the file's bytes out of the conversation.

## What stays with the person

- The person reviews and signs the return on Dean's website. Give them the link Dean returns. Never say a return is signed, filed, accepted or approved unless `get_status` says so.
- When they ask what something means, explain it as general information, not tax advice, then ask Dean's open question again in Dean's words.
- Dean reaches only the return of the connected account. It moves no money and deletes nothing.
