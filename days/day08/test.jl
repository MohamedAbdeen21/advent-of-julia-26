using Test
include("solve.jl")

@testset "day08" begin
    f = "example.txt"
    @test solve(f, 1) == "dceacbed"
    # @test solve(f, 2) == 0
end
