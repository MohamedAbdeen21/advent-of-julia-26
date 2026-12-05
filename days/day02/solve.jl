using Advent

function solve(file::String, part::Int)::Int
    colors = Dict("r" => 1, "o" => 2, "y" => 3, "g" => 4, "b" => 5, "v" => 6)

    dirs = split(strip(readline(joinpath(@__DIR__, file))), "")

    if part == 2
        colors["r"] = 7
        sort!(dirs, by = x -> colors[x], rev = true)
    end

    n = length(colors)
    cur = "r"
    steps = 0

    for d in dirs
        if colors[d] > colors[cur]
            steps += colors[d] - colors[cur]
        else
            steps += n - (colors[cur] - colors[d])
        end
        cur = d
    end

    return steps
end

if abspath(PROGRAM_FILE) == @__FILE__
    f = "input.txt"
    println(solve(f, 1))
    println(solve(f, 2))
end
