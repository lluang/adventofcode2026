# read in input.txt
input = readlines("day3/input.txt")

# parse the input into a 2D array of integers.  0 for . and 1 for #
grid = [input[y][x] == '#' ? 1 : 0 for y in eachindex(input), x in eachindex(input[1])]

# make a list of all x, y coordinates of the grid where the value is 1
coords = [(x, y) for x in 1:size(grid, 2), y in 1:size(grid, 1) if grid[y, x] == 1]
# make a list of all rows with at least two coordinates
#rows_with_two_coords = [y for y in 1:size(grid, 1) if sum(grid[y, :]) >= 2]

#= # for each row with at least two coordinates, find all pairs of coordinates in that row and check if there is another row with the same pair of coordinates     
pairs_of_coords = []
for y in rows_with_two_coords
    coords_in_row = [(x, y) for x in 1:size(grid, 2) if grid[y, x] == 1]
    for i in 1:length(coords_in_row)
        for j in i+1:length(coords_in_row)
            push!(pairs_of_coords, (coords_in_row[i], coords_in_row[j]))
        end
    end
end =#

# define a function that takes two points in the same row (top edge of a square),
# then checks if the row `side` units below has trees at the same two x coordinates.
# Return the y coordinate of the matching row, or nothing if no square is formed.
function find_matching_row(point1, point2, grid)
    side = abs(point2[1] - point1[1])
    y = point1[2] + side
    if y <= size(grid, 1) && grid[y, point1[1]] == 1 && grid[y, point2[1]] == 1
        return y
    end
    return nothing
end

#= # for each pair of coordinates, check if a matching bottom row forms a square
for pair in pairs_of_coords
    point1 = pair[1]
    point2 = pair[2]
    matching_row = find_matching_row(point1, point2, grid)
    if matching_row !== nothing
        println("Square found with corners: ", point1, ", ", point2, ", (", point1[1], ", ", matching_row, "), (", point2[1], ", ", matching_row, ")")
    end
end =#

# define a function that takes a list of coordinates and returns the number of squares that can be formed by those coordinates
function count_squares(coords, grid)
    count = 0
    for i in 1:length(coords)
        for j in i+1:length(coords)
            point1 = coords[i]
            point2 = coords[j]
            # check if the two points are in the same row
            if point1[2] == point2[2]
                matching_row = find_matching_row(point1, point2, grid)
                if matching_row !== nothing
                    count += 1
                end
            end
        end
    end
    return count
end

# count the number of squares that can be formed by the coordinates in the grid
num_squares = count_squares(coords, grid)
println("Total squares: ", num_squares)
