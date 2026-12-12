using Test
include("solve.jl")

@testset "day07" begin
    f = "example.txt"
    @test solve(f, 1) == (10185, 13797)
    # @test solve(f, 2) == (10185,13797)
end
