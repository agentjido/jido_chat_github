# `mix test.contracts` runs the Jido Chat Adapter Test Kit contract suite.
# Keep it a required check so the 10 adapter contract tests cannot disappear.
# The named requirements guard the token and pre-I/O failure boundaries.
[
  :jido,
  {:test_suite,
   contracts: [
     file: "test/jido/chat/github/adapter_test.exs",
     min: 10
   ]},
  {:behavior,
   requirements: [
     "token stays out of transport options",
     "invalid input is not attempted",
     "missing token is not attempted"
   ]}
]
