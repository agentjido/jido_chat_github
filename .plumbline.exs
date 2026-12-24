# `mix test.contracts` runs the Jido Chat Adapter Test Kit contract suite.
# Keep it a required check so the 10 adapter contract tests cannot disappear.
[
  :jido,
  {:test_suite,
   contracts: [
     file: "test/jido/chat/github/adapter_test.exs",
     min: 10
   ]}
]
