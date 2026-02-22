function testMySolve()
    
    % Initialize random matrix and known X. Multiply to obtain B vector as
    % input to mySolve. Test will compare final output with known X value.
    matrix_size = 1000;
    randomA = randi(10000, matrix_size);
    randomX = randi(10000, [matrix_size,1]);
    
    b = randomA * randomX;
    
    x = mySolve(randomA, b);
    % FP errors fell within a super small range of actual values, so we
    % test for equality via a tolerance now
    error_tolerance = 1e-5;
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