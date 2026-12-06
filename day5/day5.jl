testinput = "[9] [*9] [/2] [1->9] [oct] [bksp]"
inputstring =  readline("day5/input.txt")


#define a function that reads a string that begins and ends with square brackets, and the contents define a Button
function read_button(s::String) 
    # check that the string begins and ends with square brackets
    if !startswith(s, "[") || !endswith(s, "]")
        error("String must begin and end with square brackets")
    end
    # remove the square brackets
    s = s[2:end-1]
    # # split the string on spaces
    # parts = split(s, " ")
    # # check that there is at least one part
    # if length(parts) == 0
    #     error("String must contain at least one part")
    # end
    # # the first part is the button label
    # label = parts[1]
    # # the remaining parts are the button properties
    # properties = parts[2:end]
    # return (label, properties)
    return s
end

# take an input string and return the list of buttons defined by the string
function list_buttons(s::String)
    # split the string on spaces
    parts = split(s, " ")
    #print(parts)
    # check that there is at least one part
    if length(parts) == 0
        error("String must contain at least one part")
    end
    # read each part as a button
    buttons = []
    for part in parts
        buttontext = part[2:end-1]
        #print(buttontext)
        push!(buttons, buttontext)
    end
    return buttons
end

#buttonlist = list_buttons(testinput)
buttonlist = list_buttons(inputstring)

# actions are cases that depend on what the button text is
# case 1 butteontext is a number e.g. A. Then result is that A is appended to what is already there. If what was there is a 0, replace the zero with A
# case 2 buttontext is '*' followed by a number example A.  Multiply the current number by the button number A
# case 3 buttontext is '/' followed by a number, example A.  Take the current number and m divide by A and round down
# case 4  buttontext is a number, followed by '->', followed by a number, example A->B.  Replace all instances of A with B 
# case 5 buttontext is 'oct'   Change current number to its octal representation.
# case 6 buttontext is 'bksp' remove the rightmost digit of the displayed number 
# First determine which case the buttontext is
# if the buttontext is a single digit, case 1
# if the buttontext starts with '*', case 2
# if the buttontext starts with '/', case 3
# if the buttontext starts with a digit, then continues, case 4
# if the buttontext is 'oct', case 5
# if the buttontext is 'bksp', case 6

function press_button(current::Int, buttontext::AbstractString)
    if all(isdigit, buttontext)
        # Case 1: append number A (replace 0 if current is 0)
        return current == 0 ? parse(Int, buttontext) : parse(Int, string(current) * buttontext)
    elseif startswith(buttontext, "*")
        # Case 2: multiply current by A
        return current * parse(Int, buttontext[2:end])
    elseif startswith(buttontext, "/")
        # Case 3: divide current by A and round down
        return fld(current, parse(Int, buttontext[2:end]))
    elseif contains(buttontext, "->")
        # Case 4: replace all instances of A with B
        a, b = split(buttontext, "->")
        return parse(Int, replace(string(current), a => b))
    elseif buttontext == "oct"
        # Case 5: convert current number to its octal representation
        return parse(Int, string(current, base=8))
    elseif buttontext == "bksp"
        # Case 6: remove rightmost digit (single digit becomes 0)
        return div(current, 10)
    else
        error("Unknown button text: $buttontext")
    end
end

#= a = 0
for button in buttonlist
    global a = press_button(a, button)
    print(a)
    print('\n')
end =#

# using buttonlist, create a list of all combinations of up to three buttons. The first button must be a digit (case 1) or case 4. buttons can be used more than once
first_buttons = filter(b -> all(isdigit, b) || contains(b, "->"), buttonlist)
combos0 = [String[]]
combos1 = [[b1] for b1 in first_buttons]
combos2 = [[b1, b2] for b1 in first_buttons for b2 in buttonlist]
combos3 = [[b1, b2, b3] for b1 in first_buttons for b2 in buttonlist for b3 in buttonlist]
combos = vcat(combos0, combos1, combos2, combos3)

# create a list of the values of each combination of button presses in combos
values = Int[]
for combo in combos
    val = 0
    for button in combo
        val = press_button(val, button)
    end
    push!(values, val)
end
# identify the unique values
#print(values)
unique_values = sort(unique(values))
print(unique_values)
# sum the unique values
println("Sum of unique reachable values: ", sum(unique_values))




