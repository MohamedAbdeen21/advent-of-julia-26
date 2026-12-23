using Advent
using DataStructures

const Grid = Vector{Vector{String}}
const Coords = Tuple{Int, Int}

const dir = ((1, 0), (-1, 0), (0, 1), (0, -1))

function neighbours(grid::Grid, pos::Coords)::Vector{Coords}
    x, y = pos
    in_bounds((x, y)) = 1 <= x <= length(grid) && 1 <= y <= length(grid[1]) && grid[x][y] != "#"
    cands = [(x + dx, y + dy) for (dx, dy) in dir]
    return cands |> filter(in_bounds)
end

function bfs(grid::Grid, start::Tuple{Int, Int})::Int
    visited = Set([start])
    queue = [(start, 0)]

    while !isempty(queue)
        start, dist = popfirst!(queue)
        for n in neighbours(grid, start)
            n in visited && continue
            push!(visited, n)
            push!(queue, (n, dist + 1))
            x, y = n
            grid[x][y] == "S" && return dist + 1
        end
    end

    return 0
end


function broadcast_steps(grid::Grid)::Int
    distances = Dict{Coords, Int}()

    memo(pos) = get!(() -> bfs(grid, pos), distances, pos)
    most_steps(robots) = max([memo(robot) for robot in robots])

    move((dx, dy)) = ((x, y),) -> grid[x + dx][y + dy] == "#" ? (x, y) : (x + dx, y + dy)

    robots = find_positions(grid, "@")
    steps = Dict(robots => 0)
    queue = PriorityQueue(robots => most_steps(robots))

    while !isempty(queue)
        robots = dequeue!(queue)
        curr_shortest = steps[robots]
        most_steps(robots) == 0 && return curr_shortest

        for d in dir
            next = move(d).(robots)
            haskey(steps, next) && steps[next] <= curr_shortest + 1 && continue
            steps[next] = curr_shortest + 1
            queue[next] = steps[next] + most_steps(next)
        end
    end

    return -1
end

function solve(file::String, part::Int)::Int
    grids = read_as_grids(joinpath(@__DIR__, file))

    part == 2 && return prod(broadcast_steps, grids)

    total = 1
    for grid in grids
        robots = find_positions(grid, "@")
        total *= sum([bfs(grid, robot) for robot in robots])
    end

    return total
end

if abspath(PROGRAM_FILE) == @__FILE__
    f = "input.txt"
    println(solve(f, 1))
    println(solve(f, 2))
end
