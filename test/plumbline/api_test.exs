defmodule Jido.Chat.GitHub.PlumblineAPITest do
  use Plumbline.APICase, async: true

  public_api Jido.Chat.GitHub do
    @deny :hidden
    @spec adapter() :: module()
    @spec event_definitions() :: [module()]
  end

  public_api Jido.Chat.GitHub.Adapter do
  end

  public_api Jido.Chat.GitHub.Transport do
    @deny :hidden

    @callback create_issue_comment(
                String.t(),
                String.t(),
                String.t(),
                integer(),
                String.t(),
                keyword()
              ) :: {:ok, map()} | {:error, term()}

    @callback update_issue_comment(
                String.t(),
                String.t(),
                String.t(),
                integer() | String.t(),
                String.t(),
                keyword()
              ) :: {:ok, map()} | {:error, term()}

    @callback delete_issue_comment(
                String.t(),
                String.t(),
                String.t(),
                integer() | String.t(),
                keyword()
              ) :: :ok | {:error, term()}

    @callback get_user(String.t(), String.t() | integer(), keyword()) ::
                {:ok, map()} | {:error, term()}

    @callback list_issue_comments(String.t(), String.t(), String.t(), integer(), keyword()) ::
                {:ok, [map()]} | {:error, term()}

    @callback get_issue_comment(
                String.t(),
                String.t(),
                String.t(),
                integer() | String.t(),
                keyword()
              ) :: {:ok, map()} | {:error, term()}
  end

  public_api Jido.Chat.GitHub.Transport.ReqClient do
  end

  internal(Jido.Chat.GitHub.Fields)
  internal(Jido.Chat.GitHub.Normalizer)
  internal(Jido.Chat.GitHub.Operations)
end
