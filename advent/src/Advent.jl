module Advent

export read_as_list, read_as_grid

# `T` is left unannotated on purpose: StaticLint (the LSP linter) flags
# `parse(T, ...)` as IncorrectCallArgs whenever T is typed as `::Type`/`::Type{T}`.
function read_as_list(filepath::String, T)
    return [parse(T, strip(line)) for line in eachline(filepath)]
end

function read_as_grid(filepath::String)
    return [split(line, "") for line in eachline(filepath)]
end

end
