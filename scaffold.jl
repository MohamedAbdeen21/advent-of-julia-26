# Scaffold a new Advent of Code day.
#
#   julia scaffold.jl <day> [--year YYYY] [--input-only]
#
# Creates days/dayXX/ with solve.jl, test.jl, example.txt and input.txt.
# Needs AOC_SESSION_TOKEN in .env (or in the environment): the value of the
# `session` cookie from adventofcode.com.

using Downloads, Dates

const ROOT = @__DIR__
const USER_AGENT = "advent-of-julia scaffold (Julia Downloads.jl)"

function load_token()
    haskey(ENV, "AOC_SESSION_TOKEN") && return ENV["AOC_SESSION_TOKEN"]
    envfile = joinpath(ROOT, ".env")
    if isfile(envfile)
        for line in eachline(envfile)
            m = match(r"^\s*AOC_SESSION_TOKEN\s*=\s*\"?([^\"\s]+)\"?", line)
            m === nothing || return m[1]
        end
    end
    error("AOC_SESSION_TOKEN not found in .env or environment")
end

function fetch(url, token)
    io = IOBuffer()
    try
        Downloads.download(url, io; headers = ["Cookie" => "session=$token", "User-Agent" => USER_AGENT])
    catch e
        e isa Downloads.RequestError || rethrow()
        error("Failed to fetch $url ($(e.response.status)). Is the puzzle unlocked and the token valid?")
    end
    return String(take!(io))
end

function unescape_html(s)
    s = replace(s, r"<[^>]+>" => "")   # drop <em> etc.
    return replace(s, "&lt;" => "<", "&gt;" => ">", "&quot;" => "\"", "&#39;" => "'", "&amp;" => "&")
end

# Best effort: the first <pre><code> block on the puzzle page is almost always the example.
function extract_example(html)
    m = match(r"<pre><code>(.*?)</code></pre>"s, html)
    return m === nothing ? nothing : unescape_html(m[1])
end

function write_new(path, content)
    return if isfile(path)
        println("  skip   $(relpath(path, ROOT)) (already exists)")
    else
        write(path, content)
        println("  create $(relpath(path, ROOT))")
    end
end

solve_template() = """
using Advent

function solve(file::String, part::Int)::Int
    lines = readlines(joinpath(@__DIR__, file))

    return 0
end

if abspath(PROGRAM_FILE) == @__FILE__
    f = "input.txt"
    println(solve(f, 1))
    println(solve(f, 2))
end
"""

test_template(dir) = """
using Test
include("solve.jl")

@testset "$dir" begin
    f = "example.txt"
    @test solve(f, 1) == 0
    @test solve(f, 2) == 0
end
"""

function main(args)
    day = nothing
    year = Dates.year(today())
    input_only = false

    i = 1
    while i <= length(args)
        a = args[i]
        if a == "--input-only"
            input_only = true
        elseif a == "--year"
            i += 1
            year = parse(Int, args[i])
        else
            day = parse(Int, a)
        end
        i += 1
    end
    day === nothing && error("usage: julia scaffold.jl <day> [--year YYYY] [--input-only]")

    token = load_token()
    dir = joinpath(ROOT, "days", "day" * lpad(day, 2, '0'))
    mkpath(dir)
    base = "https://adventofcode.com/$year/day/$day"

    println("Day $day ($year) → $(relpath(dir, ROOT))/")

    # input.txt is always (re)written, so --input-only can be rerun safely.
    write(joinpath(dir, "input.txt"), fetch("$base/input", token))
    println("  write  $(relpath(joinpath(dir, "input.txt"), ROOT))")
    input_only && return

    example = extract_example(fetch(base, token))
    if example === nothing
        println("  warn   no example found on the puzzle page; example.txt left empty")
        example = ""
    end
    write_new(joinpath(dir, "example.txt"), example)
    write_new(joinpath(dir, "solve.jl"), solve_template())
    return write_new(joinpath(dir, "test.jl"), test_template(basename(dir)))
end

main(ARGS)
