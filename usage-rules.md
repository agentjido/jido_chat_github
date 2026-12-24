# LLM Usage Rules for Jido Chat GitHub

`jido_chat_github` adapts GitHub Issues and issue comments to `Jido.Chat.Adapter`.

## Clients and Rooms

- Treat each GitHub issue as the canonical thread. A Room ID has the form
  `owner/repository#issue_number`.
- Keep GitHub App or PAT auth in `Client.credentials`. Do not put it in Signal
  data or generic transport options.
- Put adapter settings, such as a test `base_url`, in `Client.config`.
- Only `send_message`, `edit_message`, `delete_message`, `fetch_message`,
  `fetch_messages` and `get_user` are native. Other operations fail with code
  `unsupported` and outcome `not_attempted` before any provider call.
- Pre-I/O rejections from the adapter use `{:error, {:not_attempted, reason}}`
  so core reports them as not attempted.

## Inbound webhooks

- Keep webhook verification strict; never accept unsigned live webhooks.
  The adapter does not check signatures, so verify them on the raw body, then
  pass the decoded map with string keys to `Jido.Chat.normalize/2`.
- Keep managed Room, bridge, storage, and provider runtime ownership in Jido
  Chat core.

## Tests

- Inject a module that implements `Jido.Chat.GitHub.Transport` with the
  `transport:` option of `Jido.Chat.Client.new!/2` for unit tests.
- Live tests must stay opt-in with `RUN_LIVE_GITHUB_TESTS`.
