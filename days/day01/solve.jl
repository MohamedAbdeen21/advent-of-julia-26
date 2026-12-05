using Advent
using Test

function multiply_top_3(dict::Vector{Pair{Int, Int}})::Int
    total = 1

    for (k, _) in dict[1:3]
        total *= k
    end

    return total
end

function solve(file::String, part::Int)::Int
    numbers = read_as_list(joinpath(@__DIR__, file), Int)

    frequency = Dict{Int, Int}()

    for number in numbers
        frequency[number] = get(frequency, number, 0) + 1
    end

    sorted = sort(collect(frequency), by = x -> x.second, rev = (part == 1))

    return multiply_top_3(sorted)
end

if abspath(PROGRAM_FILE) == @__FILE__
    f = "input.txt"
    println(solve(f, 1))
    println(solve(f, 2))
end
