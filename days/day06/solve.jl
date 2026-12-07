using Advent

mutable struct Node
    num::Int
    neighbours::Set{Node}
end

function Node(num::Int)::Node
    return Node(num, Set())
end

function set_neighbours(node::Node, neighbour::Node)
    push!(node.neighbours, neighbour)
    push!(neighbour.neighbours, node)
    return nothing
end

function is_corner(node::Node)
    return length(node.neighbours) == 2
end

function bfs(src::Node, target::Node)::Int
    queue = [(src, 0)]
    seen = Set([src])

    while !isempty(queue)
        node, d = popfirst!(queue)
        node === target && return d
        for n in node.neighbours
            n in seen && continue
            push!(seen, n)
            push!(queue, (n, d + 1))
        end
    end

    return -1
end

const Grid = Vector{Vector{Int}}

function solve(file::String, part::Int)::Int
    lines = readlines(joinpath(@__DIR__, file))

    nodes = Dict()

    for line in lines
        src, rest = split(line, "-")
        src = parse(Int, src)

        if !haskey(nodes, src)
            nodes[src] = Node(src)
        end

        for neighbour in parse.(Int, split(rest, ","))
            if !haskey(nodes, neighbour)
                nodes[neighbour] = Node(neighbour)
            end

            set_neighbours(nodes[src], nodes[neighbour])
        end
    end

    corners = [n for n in values(nodes) if is_corner(n)]

    # part 1: center is equal distacne from all corners
    for node in values(nodes)
        if allequal(bfs(node, corner) for corner in corners)
            return node.num
        end
    end

    return -1
end

if abspath(PROGRAM_FILE) == @__FILE__
    f = "input.txt"
    println(solve(f, 1))
    # println(solve(f, 2))
end
