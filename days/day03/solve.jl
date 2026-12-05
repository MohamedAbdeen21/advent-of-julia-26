using Advent

function solve(file::String, part::Int)::Int
    grid = read_as_grid(joinpath(@__DIR__, file))

    squares = Set()
    trees = Set((i, j) for (i, row) in enumerate(grid) for (j, cell) in enumerate(row) if cell == "#")

    for (x, y) in trees
        for (i, j) in trees
            if (part == 1 && x != i) || (x, y) == (i, j)
                continue
            end

            d_x, d_y = -(j - y), i - x

            if (x + d_x, y + d_y) in trees && (i + d_x, j + d_y) in trees
                push!(squares, sort([(i, j), (x, y), (i + d_x, j + d_y), (x + d_x, y + d_y)]))
            end
        end
    end

    return length(squares)
end

function trees_in_row(grid, i, j)::Vector{Tuple{Int, Int}}
    results = []
    for (k, cell) in enumerate(grid[i][(j + 1):end])
        if cell == "#"
            push!(results, (i, k + j))
        end
    end
    return results
end

if abspath(PROGRAM_FILE) == @__FILE__
    f = "input.txt"
    println(solve(f, 1))
    println(solve(f, 2))
end
