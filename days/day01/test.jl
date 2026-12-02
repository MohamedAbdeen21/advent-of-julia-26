using Test
include("solve.jl")

@testset "day01" begin
    f = "example.txt"
    @test solve(f, 1) == 186276
    @test solve(f, 2) == 193050
end
