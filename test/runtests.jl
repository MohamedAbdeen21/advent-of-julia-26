using Test, Advent

# Runs every dayXX/test.jl; new days are picked up automatically.
@testset "Advent of Julia" begin
    for day in sort(filter(d -> occursin(r"^day\d+$", d), readdir(pkgdir(Advent))))
        include(joinpath(pkgdir(Advent), day, "test.jl"))
    end
end
