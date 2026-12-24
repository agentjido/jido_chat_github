# LLM Usage Rules for Jido Chat GitHub

`jido_chat_github` adapts GitHub Issues and issue comments to `Jido.Chat.Adapter`.

## Clients and Rooms

- Treat each GitHub issue as the canonical thread. A Room ID has the form
  `owner/repository#issue_number`.
- Keep GitHub App or PAT auth in `Client.credentials`. Do not put it in Signal
  data or generic transport options.
- Put adapter settings, such as a test `base_url`, in `Client.config`.
- Only `send_message`, `edit_message`, `delete_message`, `fetch_message`,
  `fetch_messages` and `get_user` are native. Other operations return
  `{:error, {:not_attempted, :unsupported}}` before any provider call.

## Inbound webhooks

- Keep webhook verification strict; never accept unsigned live webhooks.
  The adapter does not check signatures, so verify them before calling
  `Jido.Chat.normalize/2`.
- Keep managed Room, bridge, storage, and provider runtime ownership in Jido
  Chat core.

## Tests

- Inject a module that implements `Jido.Chat.GitHub.Transport` for unit tests.
- Live tests must stay opt-in with `RUN_LIVE_GITHUB_TESTS`.
