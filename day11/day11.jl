inputtext = readlines("day11/input.txt")

#= 
    read in each line of inputtext, splits it into two expressions (if more than 5 elements).
    If there is a second expression that has an if clause, evalute the second expression, then the first expression. 
    If no second expression, evaluate the first expression  

=#

function run_program(lines::AbstractVector{<:AbstractString}, initial_acc::Int=2026)
    acc = initial_acc
    for line in lines
        #print(line)
        isempty(strip(line)) && continue
        groupedterms = split(line, " "; limit = 6)

        # Evaluate optional "if ..." clause first
        if length(groupedterms) > 5
            cond_parts = split(groupedterms[6])  # ["if", "acc", "<"|">", "Y"]
            #print(cond_parts)
            op = cond_parts[3]
            val = parse(Int, cond_parts[4])
            cond_met = op == "<" ? (acc < val) : (acc > val)
            cond_met || continue

        end

        # Evaluate first expression: "acc = acc + X" or "acc = X - acc"
        if groupedterms[4] == "+"
            acc = acc + parse(Int, groupedterms[5])
        elseif groupedterms[4] == "-"
            acc = parse(Int, groupedterms[3]) - acc
        else
            error("Unknown instruction: $line")
        end
        #print(acc)
        #print("\n")
    end
    return acc
end

println("Final acc: ", run_program(inputtext, 2026))
