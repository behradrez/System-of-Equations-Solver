function testMySolve()
    matrix_size = 6;
    randomA = randi(10000, matrix_size);
    randomX = randi(10000, [matrix_size,1]);

    b = randomA * randomX;

    x = mySolve(randomA, b);

    error_tolerance = 1e-9;
    ok = all(abs(x - randomX) < error_tolerance);
    if ~ok
        disp("MySolve incorrect");
        disp("Calculated X:");
        disp(x);
        disp("Actual X:");
        disp(randomX);
    else
        disp("MySolve correct!");
    end
end