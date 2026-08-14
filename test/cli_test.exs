defmodule CliTest do
  use ExUnit.Case
  doctest Issues
   
  import Issues.Cli, [only: [parse_args: 1]]

  test "Test if the parser handles the help argument correctly" do
    assert parse_args(["-h", "anything"]) == :help
    assert parse_args(["--help", "anything"]) == :help
  end

  test "Test the case of three arguments given" do
    assert parse_args(["mariosky", "proyect", "99"]) == {"mariosky", "proyect", 99} 
    assert parse_args(["mariosky", "proyect"]) == {"mariosky", "proyect", 4} 
  end
end
