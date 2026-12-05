test1 = "rgbrgbrgbr"
test2 = "?rv"
test3 = "o??v???y"
test4 = "??bg?v??"
test5 = "??b?????"
test6 = "???"

# read in the input file input.txt
input = readlines("day4/input.txt")

# Use test1 as textinput
textinput = test1
# get the length of the textinput   
textlength = length(textinput)
# convert the textinput to a vector of characters
textvector = collect(textinput)
# identify all characters that are not "?" and store their indices in a vector
non_question_indices = findall(x -> x != '?', textvector)

# check if a repeating period for a given textinput is valid, starting with 1 and going up until a period is valid
# ignore the "?" characters when checking for a valid period

function is_valid_period(textinput, textlength)
    textvector = collect(textinput)
    for period in 1:(textlength)
        known = filter(!=('?'), textvector[period:textlength:end])
        if length(unique(known)) > 1
            return false
        end
    end
    return true 
end

is_valid_period(test1, length(test1))
is_valid_period(test2, length(test2))
is_valid_period(test3, length(test3))
is_valid_period(test4, length(test4))
is_valid_period(test5, length(test5))
is_valid_period(test6, length(test6))

# function to find the smallest valid instructions for a textinput
function smallest_valid_instructions(textinput)
    # Implementation for finding smallest valid instructions
    v = collect(textinput)
    for k in 1:length(textinput)
        if is_valid_period(textinput, k)
            return k
        end
    end
end

smallest_valid_instructions(test1)
smallest_valid_instructions(test2)
smallest_valid_instructions(test3)
smallest_valid_instructions(test4)
smallest_valid_instructions(test5)
smallest_valid_instructions(test6)

# take input and for each line, find the smallest valid instructions and save them to a list
# then sum the list and print the result
results = []
for line in input
    push!(results, smallest_valid_instructions(line))
end
total = sum(results)    


# take in a multiline file, remove all whitespace and newlines, and return a vector of strings
#= function process_multiline_string(multiline_string)
    # remove all whitespace and newlines
    cleaned_string = replace(multiline_string, r"\s+" => "")
    # split the cleaned string into a vector of strings
    return split(cleaned_string, "\n")  
end =#

# take in a vector of strings, concatenate them, remove all whitespace and newlines, and return a single string
function process_multiline_vector(multiline_vector)
    return replace(join(multiline_vector), r"\s+" => "")
end

# read in the input file input1.txt and process it into a single string
input1 = readlines("day4/input1.txt")
cleanedstring = process_multiline_vector(input1)
println(cleanedstring)
println(smallest_valid_instructions(cleanedstring))
println(smallest_valid_instructions(process_multiline_vector(input1)))
println(smallest_valid_instructions(process_multiline_vector(input)))