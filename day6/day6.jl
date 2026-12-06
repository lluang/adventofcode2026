# read in the input1.txt line by line
input1 = readlines("day6/input.txt")

#list all of the elements numbers that are in any line  Keep them as strings
elementlist = unique([String(el) for line in input1 for el in split(line, ['-', ','])])
# list all pairs of lights that are connected.  Connections are the first light in a line, then to each light identified after the '-' and separated by commas
connections = Tuple{String, String}[]
for line in input1
    first_light, rest = split(line, '-')
    for other_light in split(rest, ',')
        push!(connections, (String(first_light), String(other_light)))
    end
end
# for each element in elementlist, count how many connections it is in. order in a connection does not matter
connectionlist = Dict(el => 0 for el in elementlist)
for (a, b) in connections
    connectionlist[a] += 1
    connectionlist[b] += 1
end

# sort connectionlist by number of connections
sorted_connections = sort(collect(connectionlist), by = last)
print(sorted_connections)

# Define num_connections as the number of connection.  make degree2 be the unique connections that an elements connections have. Make num_connections2 be the count of an element degree2 connections
neighbors = Dict(el => Set{String}() for el in elementlist)
for (a, b) in connections
    push!(neighbors[a], b)
    push!(neighbors[b], a)
end

num_connections = Dict(el => length(neighbors[el]) for el in elementlist)

degree2 = Dict(
    el => setdiff(union((neighbors[n] for n in neighbors[el])...), [el])
    for el in elementlist
)
num_connections2 = Dict(el => length(degree2[el]) for el in elementlist)

# have level increment until there is a single note with the maximum size number of num_connections_by_level
# Increment level until there is a single node with the maximum num_connections_by_level

visited = Dict(el => Set([el]) for el in elementlist)
degrees = Dict{String, Set{String}}[]
num_connections_by_level = Dict{String, Int}[]

center_node = let level = 0, found = ""
    while true
        level += 1
        prev_degree = level == 1 ? visited : degrees[level - 1]
        next_degree = Dict{String, Set{String}}()
        for el in elementlist
            next_nodes = Set{String}()
            for n in prev_degree[el]
                union!(next_nodes, neighbors[n])
            end
            setdiff!(next_nodes, visited[el])
            union!(visited[el], next_nodes)
            next_degree[el] = next_nodes
        end
        push!(degrees, next_degree)
        counts = Dict(el => length(next_degree[el]) for el in elementlist)
        push!(num_connections_by_level, counts)

        max_count = maximum(values(counts))
        max_nodes = [el for (el, c) in counts if c == max_count]
        println("Level $level — max connections: $max_count ($(length(max_nodes)) node(s))")

        if length(max_nodes) == 1
            found = max_nodes[1]
            println("Center node found at level $level: ", found)
            break
        end
    end
    found
end



