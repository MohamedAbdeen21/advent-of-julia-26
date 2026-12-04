using Test
include("solve.jl")

@testset "day04" begin
    f = "example.txt"
    @test solve(f, 1) == 16
    @test solve(f, 2) == 29
end
