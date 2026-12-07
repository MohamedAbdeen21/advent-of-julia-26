using Test
include("solve.jl")

@testset "day06" begin
    f = "example.txt"
    @test solve(f, 1) == 6
    # @test solve(f, 2) == 0
end
