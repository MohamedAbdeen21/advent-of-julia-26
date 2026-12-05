using Advent

function appendA(a::Char)::Function
    return input -> input == "0" ? string(a) : input * a
end

function mulA(a::Char)::Function
    a = parse(Int, a)
    return input -> string(parse(Int, input) * a)
end

function divA(a::Char)::Function
    a = parse(Int, a)
    return input -> string(parse(Int, input) ÷ a)
end

function replaceAB(a::Char, b::Char)::Function
    return input -> string(parse(Int, replace(input, a => b)))
end

oct(input) = string(parse(Int, input), base = 8)

bksp(input) = length(input) == 1 ? "0" : input[1:(end - 1)]

function make_operation(instruction::AbstractString)::Function
    # trim the [ ]
    operation = instruction[2:(end - 1)]
    symbol = operation[1]
    return if symbol == '*'
        mulA(operation[2])
    elseif symbol == '/'
        divA(operation[2])
    elseif operation == "oct"
        oct
    elseif operation == "bksp"
        bksp
    elseif length(operation) == 4 && operation[2] == '-'
        replaceAB(operation[1], operation[4])
    elseif isnumeric(symbol)
        appendA(symbol)
    else
        error("Unknown op: $instruction")
    end
end

function recurse!(stop::Function, depth::Int, result::String, seen::Set{String}, operations)
    stop(depth, result) && return
    push!(seen, result)

    return foreach(op -> recurse!(stop, depth + 1, op(result), seen, operations), operations)
end

function solve(file::String, part::Int)::Int
    lines = split(readline(joinpath(@__DIR__, file)), " ")
    seen = Set{String}()

    operations = make_operation.(lines)

    stop = part == 1 ?
        (depth, _) -> depth > 3 :
        (_, result) -> length(result) > 4 || result in seen

    recurse!(stop, 0, "0", seen, operations)

    return sum(parse.(Int, seen))
end

if abspath(PROGRAM_FILE) == @__FILE__
    f = "input.txt"
    println(solve(f, 1))
    println(solve(f, 2))
end
