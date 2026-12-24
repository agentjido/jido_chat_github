# Jido Chat V3 validation: GitHub

Date: 2026-11-16 (America/Chicago).

## Scope

This package is validated against Jido Chat `release/v3`, pinned by commit in
`mix.exs` for dev and test. The core uses consolidated Jido V3. This is offline
integration evidence. It is not Hex publication or live provider evidence.

The adapter keeps these V3 boundaries:

- one stateless `Jido.Chat.Adapter` for GitHub REST operations;
- strict native or unsupported capability values;
- typed core request, result, and inbound Signals;
- direct normalization of verified webhook input;
- provider credentials in `Client.credentials`;
- adapter settings in `Client.config`;
- provider transport in `Client.transport`;
- managed Room and provider runtime in Jido Chat core.

## Current migration changes

- Resolve Jido Chat from a pinned `release/v3` commit in dev and test, from
  `JIDO_CHAT_PATH` when it is set, and from `~> 3.0.0-dev` on Hex in prod.
- Removed the stale Jido Chat lock entry and selected the consolidated Jido V3
  commit required by the local core.
- Retained the later `git_ops` lock update from `origin/main` without a
  cherry-pick commit.
- Replaced the removed credential-merging client helper with explicit
  credentials, config, and transport access.
- Moved the token to a distinct transport argument. Generic transport options
  contain adapter config but no token or credentials key.
- Added direct missing-token and credential-separation tests.
- Replaced stale binding, capability, source-pin, and separate-runtime-owner
  documentation with the current Jido Chat V3 contract.

## Offline evidence

Normal tests use a fixed transport and fixtures. They make no GitHub request.
Live tests keep the `:live` tag and remain excluded by default.

The current result is 15 offline tests passed and one live test excluded. The
Adapter Test Kit contract gate passes 10 tests. Built-in coverage is 96.13%.
Quality, HTML and Markdown documentation, production compile, unused
dependency, compile-graph, dependency-tree, retired-reference, diff, and
design-review checks pass. The compile graph has six files, no compile edges,
and no cycles. Production compilation reports dependency compiler warnings
only.

## Dependency boundary

```text
jido_chat_github
└── jido_chat (git: agentjido/jido_chat release/v3, pinned commit)
    └── jido (consolidated V3 source selected by Jido Chat)
```

The published package already declares `jido_chat ~> 3.0.0-dev`. Publication
must wait for that Jido Chat V3 release and repeat the same gates.

## Live evidence

No live or paid provider call ran. GitHub credentials, permissions, remote
REST delivery, webhook verification, and external service behavior are not
verified by this local unit.
