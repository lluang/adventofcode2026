input = collect(strip(read(joinpath(@__DIR__, "input.txt"), String)))
pattern = collect(strip("roygbv"))
testinput1 = collect(strip("roygbv"))
testinput2 = collect(strip("vbgyor"))
testinput3 = collect(strip("vvvvvv"))
testinput4 = collect(strip("vrvbvg"))
testinput5 = collect(strip("groovyyoyo"))
testinput6 = collect(strip("roygbvroygbvroygbv"))
testinput7 = collect(strip("rybryb"))
teststring = input

# distancefunction to calculate distance between two characters in the pattern
function distancefunction(char1, char2, pattern)
    # get position of char1 and char2 in pattern
    pos1 = findfirst(==(char1), pattern)
    pos2 = findfirst(==(char2), pattern)
    # calculate distance
    if pos2 > pos1
        return pos2 - pos1
    else
        return pos2 - pos1 + length(pattern)
    end
end

# for a sort function, for each character, find the character that has the furthest distance in the pattern and choose that
function farthestchar(char, pattern)
    local currentposition = findfirst(==(char), pattern)
    local distances = [distancefunction(char, c, pattern) for c in pattern]
    local maxdistance = maximum(distances)
    local furthestchar = pattern[findfirst(==(maxdistance), distances)]
    return furthestchar
end



# initialize total distance
totaldistance = 0
# Start at 'r' and get position then loop through the rest of the characters in the test string and get their positions and calculate distance  in 
# start with first character and get position
currentposition = 1
totaldistance += distancefunction('r', teststring[1], pattern)
# get first character and get position
nextposition = findfirst(==(teststring[1]), pattern)
# check if next position is greater than current position
# if nextposition > currentposition distance = nextposition - currentposition, otherwise distance = nextposition - currentposition + length(pattern)+length(pattern)
#if nextposition > currentposition
#    distance = nextposition - currentposition
#else
#    distance = nextposition - currentposition + length(pattern)
#end
#totaldistance += distance
for i in 1:length(teststring)-1
    local currentposition = findfirst(==(teststring[i]), pattern)
    local nextposition = findfirst(==(teststring[i+1]), pattern)
    local distance = distancefunction(teststring[i], teststring[i+1], pattern)
    #f nextposition > currentposition
    #   local distance = nextposition - currentposition
    #else
    #   local distance = nextposition - currentposition + length(pattern)
    #end
    global totaldistance += distance
end

print(totaldistance, "\n")

# take the input and sort it by the furthest next character in the pattern and then calculate the distance again

sortedinput = sort(teststring, by = x -> findfirst(==(x), pattern))

sortedinput3 = sort(teststring, by = x -> distancefunction('r', x, pattern), rev = true)

# initialize total distance
totaldistance2 = 0
# Start at 'r' and get position then loop through the rest of the characters in the test string and get their positions and calculate distance  in 
# start with first character and get position
currentposition = 1
# get first character and get position
nextposition = findfirst(==(sortedinput3[1]), pattern)
# check if next position is greater than current position
# if nextposition > currentposition distance = nextposition - currentposition, otherwise distance = nextposition - currentposition + length(pattern)+length(pattern)
if nextposition > currentposition
    distance = nextposition - currentposition
else
    distance = nextposition - currentposition + length(pattern)
end
totaldistance2 += distance
for i in 1:length(sortedinput3)-1
    local currentposition = findfirst(==(sortedinput3[i]), pattern)
    local nextposition = findfirst(==(sortedinput3[i+1]), pattern)
    if nextposition > currentposition
        local distance = nextposition - currentposition
    else
        local distance = nextposition - currentposition + length(pattern)
    end
    global totaldistance2 += distance
end

print(totaldistance, " ", totaldistance2)


# use the farthestchar function to sort the input string by the furthest next character in the pattern
sortedinput2 = sort(teststring, by = x -> findfirst(==(farthestchar(x, pattern)), pattern))
# use the farthestchar to identify what should be the next character for each character in the input string
for i in 1:length(teststring)
    local currentchar = teststring[i]
    local nextchar = farthestchar(currentchar, pattern)
    #print("Current char: ", currentchar, " Next char: ", nextchar, "\n")
end
