using Advent

const Coord = Tuple{Int, Int}
const Positions = Dict{String, Coord}

abstract type Rule end

struct Exact <: Rule
    name::String
    pos::Coord
end

struct Relative <: Rule
    name::String
    from::String
    offset::Coord
end

struct Between <: Rule
    name::String
    a::String
    b::String
end

parse_coord(s::AbstractString)::Coord = Tuple(parse.(Int, split(s, ',')))

function parse_rule(line::String)::Rule
    parts = split(line)
    name = String(parts[1])
    return if parts[3] == "at"
        Exact(name, parse_coord(parts[4]))
    elseif parts[3] == "between"
        Between(name, parts[4], parts[6])
    elseif parts[4] == "from"
        Relative(name, parts[5], parse_coord(parts[3]))
    else
        error("Unknown: $line")
    end
end

function resolve!(r::Exact, positions::Positions)::Bool
    positions[r.name] = r.pos
    return true
end

function resolve!(r::Relative, positions::Positions)::Bool
    haskey(positions, r.from) || return false
    x, y = positions[r.from]
    dx, dy = r.offset
    positions[r.name] = (x + dx, y + dy)
    return true
end

function resolve!(r::Between, positions::Positions)::Bool
    haskey(positions, r.a) && haskey(positions, r.b) || return false
    x1, y1 = positions[r.a]
    x2, y2 = positions[r.b]
    positions[r.name] = ((x1 + x2) ÷ 2, (y1 + y2) ÷ 2)
    return true
end

function solve(file::String, part::Int)::Coord
    pending = parse_rule.(readlines(joinpath(@__DIR__, file)))
    positions = Positions()

    # keep sweeping until a pass resolves nothing new
    while true
        n = length(pending)
        filter!(r -> !resolve!(r, positions), pending)
        length(pending) == n && break
    end

    return positions["SHOVEL"]
end

if abspath(PROGRAM_FILE) == @__FILE__
    f = "input.txt"
    println(solve(f, 1))
    # println(solve(f, 2))
end
