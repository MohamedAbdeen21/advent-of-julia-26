module Advent

export read_as_list, read_as_grid, read_as_grids, find_positions

# `T` is left unannotated on purpose: StaticLint (the LSP linter) flags
# `parse(T, ...)` as IncorrectCallArgs whenever T is typed as `::Type`/`::Type{T}`.
function read_as_list(filepath::String, T)
    return [parse(T, strip(line)) for line in eachline(filepath)]
end

function read_as_grid(filepath::String)
    return [split(line, "") for line in eachline(filepath)]
end


function read_as_grids(filepath::String)
    blocks = split(strip(read(filepath, String)), r"\n\s*\n")
    return [[String.(split(line, "")) for line in split(block, '\n')] for block in blocks]
end

function find_positions(grid::Vector{Vector{String}}, char::String)::Vector{Tuple{Int, Int}}
    return [(i, j) for (i, row) in enumerate(grid) for (j, cell) in enumerate(row) if cell == char]
end


end
