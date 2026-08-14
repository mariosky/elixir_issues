defmodule Issues.GithubIssues do
  def fetch(user, project) do
    :hackney.get("https://api.github.com/repos/#{user}/#{project}/issues")
    |> handle_response
  end
 
  def handle_response({:ok, 200, _, body}) do
     {:ok, body}  
  end
end
