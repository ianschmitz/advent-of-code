defmodule AdventOfCode.Day15 do
  defp part_one({map, moves}) do
    starting_pos = find_starting_pos(map)

    solved_map =
      map
      |> with_timing(&move_robot(&1, moves, starting_pos))

    result =
      for y <- 0..(tuple_size(solved_map) - 1),
          row = elem(solved_map, y),
          x <- 0..(tuple_size(row) - 1),
          val = get_cell(solved_map, {x, y}),
          val == "O",
          do: x + y * 100

    result |> Enum.sum()
  end

  defp part_two({map, moves}) do
    starting_pos = find_starting_pos(map)

    map
    |> with_timing(&expand_map/1)
    |> print_map()
  end

  defp expand_map(map) do
    map
    |> Tuple.to_list()
    |> Enum.map(fn row ->
      row
      |> Tuple.to_list()
      |> Enum.flat_map(fn x ->
        case x do
          "#" -> ["#", "#"]
          "O" -> ["[", "]"]
          "." -> [".", "."]
          "@" -> ["@", "."]
        end
      end)
      |> List.to_tuple()
    end)
    |> List.to_tuple()
  end

  defp move_robot(map, [], _cur_pos), do: map

  defp move_robot(map, [move | rest_moves], {cur_x, cur_y} = cur_pos) do
    new_pos =
      case move do
        "^" ->
          {cur_x, cur_y - 1}

        ">" ->
          {cur_x + 1, cur_y}

        "v" ->
          {cur_x, cur_y + 1}

        "<" ->
          {cur_x - 1, cur_y}
      end

    case get_cell(map, new_pos) do
      # Move it and we're done
      "." ->
        map
        |> update_map_value(cur_pos, ".")
        |> update_map_value(new_pos, "@")
        # |> print_map()
        |> move_robot(rest_moves, new_pos)

      # Hit a small box, move box if possible
      "O" ->
        empty_pos =
          find_empty_pos(map, new_pos, move)

        case empty_pos do
          nil ->
            map
            # |> print_map()
            |> move_robot(rest_moves, cur_pos)

          _ ->
            map
            |> update_map_value(cur_pos, ".")
            |> update_map_value(new_pos, "@")
            |> update_map_value(empty_pos, "O")
            # |> print_map()
            |> move_robot(rest_moves, new_pos)
        end

      cell when cell in ["[", "]"] ->
        empty_pos =
          find_empty_pos(map, new_pos, move)

        map
        |> move_robot(rest_moves, cur_pos)

      # Hit a wall, do nothing and move on
      "#" ->
        map
        # |> print_map()
        |> move_robot(rest_moves, cur_pos)
    end
  end

  defp find_empty_pos(map, {x, y}, move) do
    max_y = tuple_size(map)
    # map is rectangular, just grab first row and check length
    max_x = map |> elem(0) |> tuple_size()

    # Try to find empty space in the same direction
    case move do
      "^" -> (y - 1)..0//-1 |> Enum.map(&{{x, &1}, get_cell(map, {x, &1})})
      "v" -> (y + 1)..(max_y - 1) |> Enum.map(&{{x, &1}, get_cell(map, {x, &1})})
      "<" -> (x - 1)..0//-1 |> Enum.map(&{{&1, y}, get_cell(map, {&1, y})})
      ">" -> (x + 1)..(max_x - 1) |> Enum.map(&{{&1, y}, get_cell(map, {&1, y})})
    end
    |> Enum.reduce_while(nil, fn {pos, val}, _acc ->
      case val do
        "#" -> {:halt, nil}
        "." -> {:halt, pos}
        _ -> {:cont, nil}
      end
    end)
  end

  defp print_map(map) do
    map
    |> Tuple.to_list()
    |> Enum.each(fn row ->
      IO.puts(Tuple.to_list(row) |> Enum.join(""))
    end)

    map
  end

  defp update_map_value(map, {x, y}, value) do
    updated_row = elem(map, y) |> put_elem(x, value)
    put_elem(map, y, updated_row)
  end

  defp find_starting_pos(map) do
    [{x, y}] =
      for y <- 0..(tuple_size(map) - 1),
          row = elem(map, y),
          x <- 0..(tuple_size(row) - 1),
          elem(row, x) == "@",
          do: {x, y}

    {x, y}
  end

  defp get_cell(map, {x, y}) do
    map |> elem(y) |> elem(x)
  end

  def solve do
    test_solve()

    IO.puts("Solving real data...")
    input = measure_execution_time(&parse_file/0)

    IO.inspect(
      {part_one(input), part_two(input)},
      label: "Real data answer"
    )
  end

  defp test_solve() do
    IO.puts("Solving test data...")
    input = true |> with_timing(&parse_file/1)

    solved = {part_one(input), part_two(input)}

    case solved do
      {10092, nil} -> true
    end

    IO.puts("Test data passed")
  end

  defp parse_file(test_input \\ false) do
    file = if test_input, do: "input/day_15_test.txt", else: "input/day_15.txt"

    [map_text, moves_text] =
      file
      |> File.read!()
      |> String.split("\n\n", trim: true)

    map =
      map_text
      |> String.split("\n", trim: true)
      |> Enum.map(&(String.graphemes(&1) |> List.to_tuple()))
      |> List.to_tuple()

    moves =
      moves_text
      |> String.graphemes()
      |> Enum.reject(&(&1 == "\n"))

    {map, moves}
  end

  defp with_timing(input, func) do
    measure_execution_time(func, [input])
  end

  require Logger

  def measure_execution_time(function, args \\ []) do
    {time_in_microseconds, result} =
      :timer.tc(function, args)

    time_in_milliseconds = time_in_microseconds / 1_000
    IO.puts("{#{Function.info(function)[:name]}} Execution time: #{time_in_milliseconds} ms")
    result
  end
end

AdventOfCode.Day15.solve()
