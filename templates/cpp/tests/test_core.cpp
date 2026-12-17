#include <catch2/catch_approx.hpp>
#include <catch2/catch_test_macros.hpp>
#include <vector>

#include "core.hpp"

TEST_CASE("mean of values") {
    std::vector<double> xs{1.0, 2.0, 3.0};
    REQUIRE(mean(xs) == Catch::Approx(2.0));
}

TEST_CASE("mean of empty is zero") {
    REQUIRE(mean({}) == 0.0);
}
