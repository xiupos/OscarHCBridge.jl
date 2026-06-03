@testset "oscar_to_hc_system" begin
    @testset "variable names" begin
        R, (x, y) = polynomial_ring(QQ, [:x, :y])
        sys = oscar_to_hc_system([x^2 - 1, y - 1])
        var_names = string.(HC.variables(sys))
        @test "x" in var_names
        @test "y" in var_names
    end

    @testset "system dimensions" begin
        R, (x, y) = polynomial_ring(QQ, [:x, :y])
        sys = oscar_to_hc_system([x^2 - 1, y - 1])
        @test length(HC.variables(sys)) == 2
        @test length(HC.expressions(sys)) == 2
    end

    @testset "QQ coefficients" begin
        R, (x,) = polynomial_ring(QQ, [:x])
        # (1//2)*x - 1//3
        f = (QQ(1, 2)) * x - QQ(1, 3)
        sys = oscar_to_hc_system([f])
        # evaluate at x=2//3: (1/2)*(2/3) - 1/3 = 1/3 - 1/3 = 0
        val = HC.evaluate(sys, [2//3])
        @test abs(val[1]) < 1e-12
    end

    @testset "ZZ coefficients" begin
        R, (x,) = polynomial_ring(ZZ, [:x])
        f = 3x^2 - 12
        sys = oscar_to_hc_system([f])
        # evaluate at x=2: 3*4 - 12 = 0
        val = HC.evaluate(sys, [2.0])
        @test abs(val[1]) < 1e-12
    end

    @testset "unsupported coefficient ring" begin
        R, (x,) = polynomial_ring(GF(5), [:x])
        @test_throws ArgumentError oscar_to_hc_system([x^2 - 1])
    end

    @testset "single variable" begin
        R, (t,) = polynomial_ring(QQ, [:t])
        sys = oscar_to_hc_system([t^3 - 1])
        @test length(HC.variables(sys)) == 1
        @test length(HC.expressions(sys)) == 1
    end
end
