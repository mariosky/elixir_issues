
defmodule Issues.Cli do
  @default_count 4
  @moduledoc """
  Gestiona los parámetros de la línea de comandos para 
  disparar las funciones correspondientes.
  """
  def run(argv) do
    #parse_args(argv)
    argv
    |> parse_args()
    |> process()

  end
  
  def process(:help) do
    IO.puts """
      Usage: user <user> project <project> [count <count> | default #{@default_count}] 
    """
  end

  # def parse_args(argv) do
  #   parsed = OptionParser.parse(argv, switches: [help: :boolean], aliases: [h: :help])
  #
  #   case parsed do
  #     {[help: true],_, _} -> :help
  #     {_,[user, project, count], _} -> {user, project, String.to_integer(count)}
  #     {_,[user, project], _} -> {user, project, @default_count}
  #     _ -> :help 
  #   end
  # end

  def parse_args(argv) do
    OptionParser.parse(argv, switches: [help: :boolean], aliases: [h: :help])
    |>elem(1)
    |>extract_options
  end

  def extract_options([user, project, count]) do
     {user, project, String.to_integer(count)}
  end
  
  def extract_options([user, project]) do
     {user, project, @default_count}
  end

  def extract_options(_) do
    :help  
  end
end
