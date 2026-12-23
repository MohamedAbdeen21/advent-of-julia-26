using Test
include("solve.jl")

@testset "day10" begin
    f = "example.txt"
    @test solve(f, 1) == 48384
    @test solve(f, 2) == 11424
end
