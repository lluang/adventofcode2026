inputtext = readlines("day9/input.txt")
# convert inputtext to a matrix of characters
grid = [inputtext[r][c] for r in eachindex(inputtext), c in eachindex(inputtext[1])]
inboundgrid = Matrix{Union{Int, Missing}}(missing, size(grid))
# For every # or known trace in grid, inboundgrid is missing (NA); for every ., set to 0
for idx in eachindex(grid)
    if grid[idx] == '.'
        inboundgrid[idx] = 0
    end
end

# Map a sorted pair of directions (:up, :down, :left, :right) to the trace character
const DIRS_TO_TILE = Dict(
    (:down, :up)    => '|',
    (:left, :right) => '-',
    (:down, :right) => 'F',
    (:down, :left)  => '7',
    (:right, :up)   => 'L',
    (:left, :up)    => 'J',
)

# For a '.' cell at (r, c), find which directions MUST connect (required) and which CAN connect (possible)
function cell_connections(grid::AbstractMatrix{Char}, r::Int, c::Int)
    nrows, ncols = size(grid)
    required = Symbol[]
    possible = Symbol[]

    # up
    if r > 1
        ch = grid[r - 1, c]
        if ch in ('|', 'F', '7')
            push!(required, :up)
            push!(possible, :up)
        elseif ch == '.'
            push!(possible, :up)
        end
    end
    # down
    if r < nrows
        ch = grid[r + 1, c]
        if ch in ('|', 'L', 'J')
            push!(required, :down)
            push!(possible, :down)
        elseif ch == '.'
            push!(possible, :down)
        end
    end
    # left
    if c > 1
        ch = grid[r, c - 1]
        if ch in ('-', 'F', 'L')
            push!(required, :left)
            push!(possible, :left)
        elseif ch == '.'
            push!(possible, :left)
        end
    end
    # right
    if c < ncols
        ch = grid[r, c + 1]
        if ch in ('-', '7', 'J')
            push!(required, :right)
            push!(possible, :right)
        elseif ch == '.'
            push!(possible, :right)
        end
    end

    return required, possible
end

# Repeat passes through the grid until no '.' is replaced
let changed = true
    while changed
        changed = false
        for r in 1:size(grid, 1), c in 1:size(grid, 2)
            grid[r, c] == '.' || continue
            required, possible = cell_connections(grid, r, c)
            inboundgrid[r, c] = length(required)

            dirs = if length(required) == 2
                required
            elseif length(possible) == 2
                possible
            else
                nothing
            end

            if dirs !== nothing
                grid[r, c] = DIRS_TO_TILE[Tuple(sort(dirs))]
                inboundgrid[r, c] = missing
                changed = true
            end
        end
    end
end


# scoring the trace
# find row, column position of a tile
# multiplier is 1000*(columm - 1) + (row-1) + 1
# base value is 
# | takes 2
# - takes 3
# F takes 5
# 7 takes 7
# L takes 11
# J takes 13

# Take in a vector of strings, score the matrix as a sum of the base value times its position multiplier for each element of each string in the vector of strings
const BASE_VALUES = Dict(
    '|' => 2,
    '-' => 3,
    'F' => 5,
    '7' => 7,
    'L' => 11,
    'J' => 13,
)

function score_board(lines::AbstractVector{<:AbstractString})
    total = 0
    for (row, line) in enumerate(lines)
        for (col, ch) in enumerate(line)
            base = get(BASE_VALUES, ch, 0)
            multiplier = 1000 * (col - 1) + (row - 1) + 1
            total += base * multiplier
        end
    end
    return total
end

function score_board(grid::AbstractMatrix{Char})
    total = 0
    for r in 1:size(grid, 1), c in 1:size(grid, 2)
        base = get(BASE_VALUES, grid[r, c], 0)
        multiplier = 1000 * (c - 1) + (r - 1) + 1
        total += base * multiplier
    end
    return total
end

println("Score: ", score_board(grid))
