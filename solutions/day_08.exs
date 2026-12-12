defmodule AdventOfCode.Day08 do
  def solve do
    test_solve()

    input = parse_file()

    {part_one(input), part_two(input)}
  end

  defp part_one(_input) do
  end

  defp part_two(_input) do
  end

  defp parse_file(test_input \\ false) do
    file = if test_input, do: "input/day_08_test.txt", else: "input/day_08.txt"

    file
    |> File.read!()
    |> String.split("\n", trim: true)
  end

  defp test_solve() do
    input = parse_file(true)
    solved = {part_one(input), part_two(input)}

    case solved do
      {14, nil} -> true
    end
  end
end

IO.inspect(AdventOfCode.Day08.solve())
