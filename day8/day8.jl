inputtext = readlines("day8/input1.txt")
addedlength = 0
#inputtext = readlines("day8/input.txt")
#addedlength = 100000000000000
# read inputtext into a dictionary of key:value pairs
inputvalues = Dict{String, String}()
for line in inputtext
    isempty(strip(line)) && continue
    k, v = split(line, ':', limit=2)
    inputvalues[strip(k)] = strip(v)
end

inputchars = collect(inputvalues["Seed"])
startchar = parse(Int, inputvalues["Password start"]) + 
passwordlength = parse(Int, inputvalues["Password length"])
passwordend = startchar + passwordlength

startlength = length(inputchars)
currentlength = length(inputchars)
i = 0
while currentlength < passwordend
    global i = i + 1
    j=i+i-1
    # Read inputchars from index j to i (inclusive), and append this range to inputchars
    append!(inputchars, inputchars[j:-1:i])
    global currentlength = length(inputchars)
end

password = inputchars[startchar:passwordend-1]
print(password)
