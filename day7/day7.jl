input1 = readlines("day7/input.txt")

# list all of the elements in input1 .  Elements are the first word in a line before the first space
elementlist = [String(first(split(line))) for line in input1 if !isempty(strip(line))]
# for each element, have a property location which is initialized as unknown.  There is also property x and y initialized as not a number.  If a location in x, y is known, fill in  x, y.
mutable struct Location
    location::String
    x::Float64
    y::Float64
end

elements = Dict(el => Location("unknown", NaN, NaN) for el in elementlist)

for line in input1
    parts = split(line)
    isempty(parts) && continue
    name = String(parts[1])
    if length(parts) >= 4 && parts[3] == "at"
        x_str, y_str = split(parts[4], ',')
        elements[name].location = "known"
        elements[name].x = parse(Float64, x_str)
        elements[name].y = parse(Float64, y_str)
    end
end

# Find line with "SHOVEL". Identify what other elements are mentioned in that line. List as ordered pair ("SHOVEL", element)
# Read each line in input1  Identify what other elements are mentioned in that line. List as an ordered pair (element, antecedent)
antecedent_pairs = Tuple{String, String}[]
for line in input1
    parts = split(line)
    isempty(parts) && continue
    el = String(parts[1])
    for w in parts[2:end]
        if all(isuppercase, w)
            push!(antecedent_pairs, (el, String(w)))
        end
    end
end
# function halfway takes two elements and averages their x and y locations if both are known
function halfway(a::Location, b::Location)
    if a.location == "known" && b.location == "known"
        return Location("known", (a.x + b.x) / 2, (a.y + b.y) / 2)
    else
        return Location("unknown", NaN, NaN)
    end
end
halfway(a::AbstractString, b::AbstractString, elements=elements) = halfway(elements[a], elements[b])

# Start with element "SHOVEL".  If Location "unknown", identify antecedents
# then take those antecedents.  If either have location "unknown" identify thier antecedents Repeat until all antecedents have location known
# If all antecedents are known, find location of element. Two casses
# 1. input line indicates "element is" deltax, deltay from antecedent. element.x = antecedent.x + deltax and element.y = antecedent.y + deltay
# 2. input line indicates element is between antecedent1 and antecedent2.  Then element is halfway(antecedent1, antecedent2)
lines_by_element = Dict(String(first(split(line))) => line for line in input1 if !isempty(strip(line)))

function find_location!(name::AbstractString, elements, lines_by_element)
    loc = elements[name]
    if loc.location == "known"
        return loc
    end

    parts = split(lines_by_element[name])
    if length(parts) >= 5 && parts[4] == "from"
        # Case 1: "<element> is <dx>,<dy> from <antecedent>"
        ant = find_location!(String(parts[5]), elements, lines_by_element)
 dx_str, dy_str = split(parts[3], ',')
        loc.x = ant.x + parse(Float64, dx_str)
        loc.y = ant.y + parse(Float64, dy_str)
        loc.location = "known"
    elseif length(parts) >= 6 && parts[3] == "between"
        # Case 2: "<element> is between <antecedent1> and <antecedent2>"
        ant1 = find_location!(String(parts[4]), elements, lines_by_element)
        ant2 = find_location!(String(parts[6]), elements, lines_by_element)
        mid = halfway(ant1, ant2)
        loc.x = mid.x
        loc.y = mid.y
        loc.location = "known"
    else
        error("Unrecognized instruction for $name: $(lines_by_element[name])")
    end

    return loc
end

shovel_loc = find_location!("SHOVEL", elements, lines_by_element)
println("SHOVEL is at $(Int(shovel_loc.x)),$(Int(shovel_loc.y))")

#HF_loc = find_location!("HF", elements, lines_by_element)
#println("HF is at $(Int(HF_loc.x)),$(Int(HF_loc.y))")

#HF_loc = find_location!("HF", elements, lines_by_element)
#println("X is at $(Int(x_loc.x)),$(Int(x_loc.y))")
#X_loc = find_location!("X", elements, lines_by_element)
#println("X is at $(Int(x_loc.x)),$(Int(x_loc.y))")