using Advent

function solve(file::String, part::Int)::Int
    lines = readlines(joinpath(@__DIR__, file))

    if part == 2
        lines = [join(lines)]
    end

    total_instructions = 0
    foreach(line -> total_instructions += findfirst(n -> does_n_work(n, line), 1:length(line)), lines)

    return total_instructions
end

# Previously used for part 1 and was fast enough to produce a result.
# set `target = Regex("^" * replace(line, '?' => '.'))`
function brute_force(n::Int, target::Regex, prefix::String = "")
    if n == 0
        return startswith(prefix^10, target)
    end

    return any(
        c -> brute_force(n - 1, target, prefix * c),
        ["r", "o", "y", "g", "b", "v"]
    )
end

function does_n_work(n::Int, line::String)
    slots = fill('.', n)
    for (i, char) in enumerate(line)
        char == '?' && continue

        # This damn 1-indexing
        index = (i % n) + 1
        if slots[index] != '.' && slots[index] != char
            # different letters share the same slot, can't be the pattern
            return false
        else
            slots[index] = char
        end
    end

    return true
end

if abspath(PROGRAM_FILE) == @__FILE__
    f = "input.txt"
    println(solve(f, 1))
    println(solve(f, 2))
end
