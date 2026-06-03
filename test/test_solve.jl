@testset "hc_solve" begin
    @testset "zero-dimensional system via ideal" begin
        R, (x, y) = polynomial_ring(QQ, [:x, :y])
        I = ideal(R, [x^2 - 1, y - 1])
        result = hc_solve(I; show_progress=false)
        sols = HC.solutions(result)
        @test length(sols) == 2
        real_parts = sort([real(s[1]) for s in sols])
        @test real_parts ≈ [-1.0, 1.0] atol=1e-8
        for s in sols
            @test real(s[2]) ≈ 1.0 atol=1e-8
        end
    end

    @testset "zero-dimensional system via vector" begin
        R, (x, y) = polynomial_ring(QQ, [:x, :y])
        result = hc_solve([x^2 - 1, y - 1]; show_progress=false)
        sols = HC.solutions(result)
        @test length(sols) == 2
    end

    @testset "complex solutions" begin
        R, (x,) = polynomial_ring(QQ, [:x])
        # x^2 + 1 = 0 has two complex roots: ±i
        result = hc_solve([x^2 + 1]; show_progress=false)
        sols = HC.solutions(result)
        @test length(sols) == 2
        imag_parts = sort(imag.(getindex.(sols, 1)))
        @test imag_parts ≈ [-1.0, 1.0] atol=1e-8
    end

    @testset "kwargs forwarded" begin
        R, (x, y) = polynomial_ring(QQ, [:x, :y])
        I = ideal(R, [x^2 - 1, y - 1])
        result = hc_solve(I; show_progress=false)
        @test HC.nsolutions(result) == 2
    end
end

@testset "hc_nid" begin
    @testset "nid via ideal" begin
        R, (x, y) = polynomial_ring(QQ, [:x, :y])
        I = ideal(R, [x^2 + y^2 - 1])
        nid = hc_nid(I; show_progress=false)
        @test nid isa HC.NumericalIrreducibleDecomposition
    end

    @testset "nid via vector" begin
        R, (x, y) = polynomial_ring(QQ, [:x, :y])
        nid = hc_nid([x^2 + y^2 - 1]; show_progress=false)
        @test nid isa HC.NumericalIrreducibleDecomposition
    end
end
