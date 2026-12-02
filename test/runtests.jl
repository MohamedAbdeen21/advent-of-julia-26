# Run from the repo root:  julia --project test/runtests.jl
using Test

const DAYS = joinpath(@__DIR__, "..", "days")

# Runs every days/dayXX/test.jl; new days are picked up automatically.
@testset "Advent of Julia" begin
    for day in sort(filter(d -> occursin(r"^day\d+$", d), readdir(DAYS)))
        include(joinpath(DAYS, day, "test.jl"))
    end
end
