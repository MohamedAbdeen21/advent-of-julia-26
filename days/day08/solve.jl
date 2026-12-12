using Advent

function step(input::AbstractString, n::Int)::String
    string = input[n:(n + n - 1)]
    return input * reverse(string)
end

function solve(file::String, part::Int)::String
    lines = readlines(joinpath(@__DIR__, file))
    lines = map(line -> split(line)[end], lines)
    password, pos, len = lines[1], parse(Int, lines[2]), parse(Int, lines[3])

    n = 1
    while length(password) < (pos + len)
        password = step(password, n)
        n += 1
    end

    password = password[pos:(pos + len - 1)]


    return password
end

if abspath(PROGRAM_FILE) == @__FILE__
    f = "input.txt"
    println(solve(f, 1))
    # println(solve(f, 2))
end
