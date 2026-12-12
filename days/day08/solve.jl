using Advent

function breakdown(input, running_sum, pos, len)
    hi = pos + len - 1
    hi <= length(input) && return input[pos:hi]

    n = searchsortedfirst(running_sum, hi) - 1
    prev = running_sum[n]

    if pos <= prev
        return breakdown(input, running_sum, pos, prev - pos + 1) *
            breakdown(input, running_sum, prev + 1, hi - prev)
    end

    src = 2n - (hi - prev)
    return reverse(breakdown(input, running_sum, src, len))
end

function solve(file::String, part::Int)::String
    lines = readlines(joinpath(@__DIR__, file))
    lines = map(line -> split(line)[end], lines)

    password, pos, len = lines[1], parse(Int, lines[2]), parse(Int, lines[3])

    if part == 2
        pos += 100000000000000
    end

    running_sum = [length(password)]
    while running_sum[end] < pos + len - 1
        push!(running_sum, running_sum[end] + length(running_sum))
    end

    return breakdown(password, running_sum, pos, len)
end

if abspath(PROGRAM_FILE) == @__FILE__
    f = "input.txt"
    println(solve(f, 1))
    println(solve(f, 2))
end
