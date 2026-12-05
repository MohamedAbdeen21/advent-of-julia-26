using Test
include("solve.jl")

@testset "day05" begin
    f = "example.txt"
    @test solve(f, 1) == 4268
    @test solve(f, 2) == 35332647
end
