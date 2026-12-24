# Jido Chat GitHub

> [!IMPORTANT]
> **The standalone GitHub adapter is planned for deprecation.** The planned destination is the [Jido Chat v3 source](https://github.com/agentjido/jido_chat/tree/release/v3).
>
> Continue to use the standalone adapter until Jido Chat provides the GitHub operations you need.

[![Hex.pm](https://img.shields.io/hexpm/v/jido_chat_github.svg)](https://hex.pm/packages/jido_chat_github)
[![Hex Docs](https://img.shields.io/badge/hex-docs-lightgreen.svg)](https://hexdocs.pm/jido_chat_github/)
[![CI](https://github.com/agentjido/jido_chat_github/actions/workflows/ci.yml/badge.svg)](https://github.com/agentjido/jido_chat_github/actions/workflows/ci.yml)
[![License](https://img.shields.io/hexpm/l/jido_chat_github.svg)](https://github.com/agentjido/jido_chat_github/blob/main/LICENSE)
[![Website](https://img.shields.io/badge/website-jido.run-0f172a.svg)](https://jido.run)
[![Ecosystem](https://img.shields.io/badge/ecosystem-jido.run-0ea5e9.svg)](https://jido.run/ecosystem)
[![Discord](https://img.shields.io/badge/discord-join-5865F2.svg?logo=discord&logoColor=white)](https://jido.run/discord)

`jido_chat_github` adapts GitHub Issues and issue comments to the `Jido.Chat.Adapter` contract.

## Installation

```elixir
def deps do
  [
    {:jido_chat_github, "~> 0.1"}
  ]
end
```

## Feature surface

- Repositories map to channel-level rooms as `owner/repo`.
- Issues map to threads as `owner/repo#issue_number`.
- Issue comments map to thread messages.
- `post_channel_message/3` creates an issue.
- `send_message/3`, `post_message/3`, `edit_message/4`, and `delete_message/3` manage issue comments.
- `fetch_channel_messages/2` and `list_threads/2` list repository issues, excluding pull requests.
- `fetch_thread/2`, `open_thread/3`, `fetch_message/3`, and `fetch_messages/2` read issue and comment history.
- `get_user/2` returns normalized GitHub user details.
- `fetch_subject/2` returns normalized issue or pull-request context.
- `get_thread_participants/2` returns the issue author, assignees, and commenters without duplicates.
- `add_reaction/4` and `remove_reaction/4` support GitHub issue and issue-comment reactions.
- Webhooks verify `X-Hub-Signature-256` and parse `issues`, `issue_comment`, and `reaction` events.

GitHub Issues has no read-receipt operation. The adapter reports `mark_as_read` as unsupported.

GitHub does not accept arbitrary binary uploads through the Issues comments API. Media support is implemented with GitHub Markdown links: remote image URLs render as images, and remote file/audio/video URLs render as links. Local file paths and in-memory uploads should be uploaded elsewhere first, then sent as public or GitHub-accessible URLs.

GitHub comment IDs are unique within a repository, not an issue. Before `edit_message/4`, `delete_message/3`, or a comment reaction changes a comment, the adapter fetches it and returns `{:error, :comment_not_in_room}` if it belongs to a different issue than the Room ID. `fetch_message/3` applies the same check to the comment it reads. Pass `verify_room: false` to skip the extra request when the caller already knows the comment's issue.

Replies are represented as quoted Markdown context because GitHub issue comments do not have native nested replies. Pass `reply_to_id`, `reply_to_text`, and optionally `reply_author` when sending a comment.

## Live testing

Create or choose a disposable issue, then set:

```bash
RUN_LIVE_GITHUB_TESTS=true
GITHUB_TOKEN=github_pat_or_app_installation_token
GITHUB_TEST_ISSUE=owner/repo#123
GITHUB_WEBHOOK_SECRET=shared-webhook-secret
```

The token needs `Issues: write` on the target repository. If testing against pull request comments through the shared Issues comments API, also grant `Pull requests: write`.

Run:

```bash
mix test --include live
```

## Webhook setup

Configure a GitHub App webhook, organization webhook, or repository webhook:

- Payload URL: your runtime route for GitHub, for example `/api/webhooks/github`
- Content type: `application/json`
- Secret: `GITHUB_WEBHOOK_SECRET`
- Events: `Issues`, `Issue comments`, `Reactions`

The adapter treats `owner/repo#issue_number` as the external room id for issue-thread events.

## Local Documentation

Run `mix docs` to generate HTML and Markdown documentation in `doc/`, including Markdown pages and `llms.txt`.
