using Test
include("solve.jl")

@testset "day03" begin
    f = "example.txt"
    @test solve(f, 1) == 91
    @test solve(f, 2) == 196
end
