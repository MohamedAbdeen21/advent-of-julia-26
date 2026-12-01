module Advent

export read_as_list

function read_as_list(filepath::String, ::Type{T})::Vector{T} where T
    numbers = Vector{T}()

    open(filepath, "r") do f
        while !eof(f)
            push!(numbers, parse(T, strip(readline(f))))
        end
    end

    return numbers
end

end
