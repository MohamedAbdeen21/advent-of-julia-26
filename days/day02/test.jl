using Test
include("solve.jl")

@testset "day02" begin
    f = "example.txt"
    @test solve(f, 1) == 30
    @test solve(f, 2) == 31
end
