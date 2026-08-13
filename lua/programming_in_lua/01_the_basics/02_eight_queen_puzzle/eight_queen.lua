BOARD_SIZE = 8

is_exhaustive = arg[1] == "true"
uses_permutation = arg[2] == "true"

-- columns[row] = column where the queen in that row sits
function print_solution(columns)
  for i = 1, BOARD_SIZE do   -- for each row
    for j = 1, BOARD_SIZE do -- for each column
      io.write(columns[i] == j and "X" or "-", " ")
    end
    io.write("\n")
  end
  io.write("\n")
end

-- Is it safe to place a queen at (row, col), given queens already
-- placed in rows 1..row-1?
calls_to_is_place_ok = 0
function is_place_ok(columns, row, col)
  calls_to_is_place_ok = calls_to_is_place_ok + 1
  for i = 1, row - 1 do -- for each queen already placed
    if
      (columns[i] == col)              -- same column?
      or (columns[i] - i == col - row) -- same diagonal /?
      or (columns[i] + i == col + row) -- same diagonal \?
    then
      return false -- place can be attacked
    end
  end
  return true -- no attacks; place is OK
end

-- Try to place queens in rows `row`..BOARD_SIZE, given rows
-- 1..row-1 are already filled in `columns`
function add_queen(columns, row)
  if row > BOARD_SIZE then
    print_solution(columns)
    return true
  else
    for col = 1, BOARD_SIZE do
      if is_place_ok(columns, row, col) then
        columns[row] = col
        local found_solution = add_queen(columns, row + 1)
        if found_solution and not is_exhaustive then
          return true
        end
      end
    end
  end
  return false
end

-- eagerly generate all possible permutations
function is_valid(columns)
  for row = 1, BOARD_SIZE do
    if not is_place_ok(columns, row, columns[row]) then
      return false
    end
  end
  return true
end

function permute(columns, from)
  if from > BOARD_SIZE then
    if is_valid(columns) then
      print_solution(columns)
      return true
    end
    return false
  else
    for i = from, BOARD_SIZE do
      columns[from], columns[i] = columns[i], columns[from]
      local found_solution = permute(columns, from + 1)
      columns[from], columns[i] = columns[i], columns[from] -- undo swap
      if found_solution and not is_exhaustive then
        return true
      end
    end
  end
  return false
end

if uses_permutation then
  print("Permutation solution \n")
  local columns = {}
  for i = 1, BOARD_SIZE do columns[i] = i end
  permute(columns, 1)
  print("Calls to is_place_ok", calls_to_is_place_ok)
else
  print("Backtracking solution \n")
  add_queen({}, 1)
  print("Calls to is_place_ok", calls_to_is_place_ok)
end