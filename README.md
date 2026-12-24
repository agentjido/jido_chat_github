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

`jido_chat_github` adapts GitHub issue comments to the current Jido Chat V3
Signal and adapter contracts.

## V3 status

This package targets Jido Chat V3, which is not on Hex yet. In dev and test,
`mix.exs` pins Jido Chat `release/v3` by commit. Set `JIDO_CHAT_PATH` to use a
local Jido Chat checkout instead. The published package requires
`jido_chat ~> 3.0.0-dev`, so it installs only once Jido Chat V3 is released.
The Jido Chat V1 adapter was released as `v1.0.0`.

## Client and operations

Create an immutable client. Store the token in `credentials`. Store adapter
settings, such as a test API base URL, in `config`.

```elixir
client = Jido.Chat.Client.new!(Jido.Chat.GitHub.Adapter,
  id: "support-github",
  credentials: %{token: System.fetch_env!("GITHUB_TOKEN")}
)

{:ok, result} =
  Jido.Chat.send_text(client, "agentjido/jido_chat#123", "Hello from Jido")

comment_id = result.data["result"]["id"]
```

A GitHub Room ID has the form `owner/repository#issue_number`. Other forms,
such as a repository path with an extra `/`, fail before any request.

For tests, pass `transport: MyFakeTransport` to `Jido.Chat.Client.new!/2`. The
module implements the six callbacks of `Jido.Chat.GitHub.Transport`.

The current native operations are:

- `send_message`
- `edit_message`
- `delete_message`
- `fetch_message`
- `fetch_messages`
- `get_user`

Send, edit and delete use `Jido.Chat.send_text/4`, `Jido.Chat.edit_message/5`
and `Jido.Chat.delete_message/4`. Fetch a message, a page of messages or a
user by building the request Signal and calling `Jido.Chat.execute/2`.

```elixir
request =
  Jido.Chat.Signal.Policy.new!(Jido.Chat.Signal.FetchMessages, %{
    "client_id" => client.id,
    "request_id" => "github-fetch-1",
    "room_id" => "agentjido/jido_chat#123",
    "limit" => 30,
    "cursor" => "1"
  })

{:ok, completed} = Jido.Chat.execute(client, request)
page = completed.data["result"]
```

`limit` accepts 1 to 100 and defaults to 30. `cursor` is the GitHub page
number as a string and defaults to `"1"`. A full page returns the next
cursor; a shorter page returns `"complete" => true`.

All other core operations are explicitly unsupported. Unsupported operations,
invalid Room IDs and invalid page options stop before provider I/O, and their
failure Signals report `"outcome" => "not_attempted"`.

## Inbound delivery

Verify the GitHub webhook signature on the raw request body before
normalization. Then decode the JSON and pass the map, with string keys, or a
list of such maps to the client. A binary body is rejected as an invalid
delivery.

```elixir
{:ok, delivery} = Jido.Chat.normalize(client, verified_webhook_payload)
signals = delivery.signals
```

The adapter normalizes created and edited issue comments. A payload without an
`action` counts as created. Any other item, such as a deleted comment, becomes
a `NormalizationFailed` Signal in the successful delivery, so check each
Signal's type. A comment without an `id` fails the whole delivery. The host decides how
to send the resulting Signals to its Jido Chat plugin or Runtime. Jido Chat
core owns managed Rooms, provider declarations, bridges, storage, and the
application Signal Bus. This package starts no managed process tree.

## Private data boundary

The adapter passes the token to the transport as a distinct private argument.
It does not add the token to generic transport options or Signal data. The
default Req transport also accepts private adapter config, such as `base_url`,
through the client config list.

## Checks

Run `mix test` and `mix quality`. Live tests stay tagged `:live` and excluded
by default. They run only when `RUN_LIVE_GITHUB_TESTS` and the required GitHub
environment values are set.

See `docs/v3-upgrade-validation.md` for current local evidence.
