ExUnit.configure(exclude: [live: true])

# Plumbline requires Elixir 1.20. On older versions, skip the API contracts.
unless Code.ensure_loaded?(Plumbline.APICase) do
  defmodule Plumbline.APICase do
    @moduledoc false
    defmacro __using__(opts) do
      quote do
        use ExUnit.Case, unquote(opts)
        import Plumbline.APICase
        @moduletag skip: "Plumbline requires Elixir 1.20"
        test "public API contract", do: :ok
      end
    end

    defmacro public_api(_module, _contract), do: nil
    defmacro internal(_module), do: nil
  end
end

if Code.ensure_loaded?(Dotenvy) do
  cwd = File.cwd!()

  env_from_files =
    Dotenvy.source!([
      Path.absname(".env", cwd),
      Path.absname(".env.test", cwd)
    ])

  Enum.each(env_from_files, fn {key, value} ->
    if System.get_env(key) in [nil, ""] do
      System.put_env(key, value)
    end
  end)
end

ExUnit.start()
