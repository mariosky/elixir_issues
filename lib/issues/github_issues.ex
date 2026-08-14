defmodule Issues.GithubIssues do
  def fetch(user, project) do
    :hackney.get("https://api.github.com/repos/#{user}/#{project}/issues")
    |> handle_response
  end
 
  def handle_response({_, status_code, _, body}) do
      status_code |> check_for_error(),
      body |> Json.decode!()
  end
end
