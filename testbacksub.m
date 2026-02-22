function [U, x, b] = generate_variables()
    % Generate a vector and matrix of size 1000
    matrix_len = 1000;
    temp = magic(matrix_len);
    x = temp(1:matrix_len,1);
    U = magic(matrix_len);

    % Convert matrix into upper triangular matrix by masking lower regions
    for row = 2:1:matrix_len
        for col = 1:1:(row-1)
            U(row,col) = 0;
        end
    end
    
    % Create known input to function 'b' using known 'U' and 'x'
    b = U * x;
end


function perform_tests()
    % From known 'x','b','U', use 'U' and 'b' to calculate 'x'
    [U,x,b] = generate_variables();
    new_x = backsub(U,b);
    
    % If the calculated 'x' is the same as the known 'x', then code is
    % correct
    if length(new_x) ~= length(x)
        disp("Backsub results not the same length!");
        return;
    else
        % Visit elements of x vector individually and compare
        for index = 1:1:length(new_x)
            if new_x(index) ~= x(index)
                disp("Different values on index: " + index);
                return;
            end

        end

    end
    disp("Backwards Sub Test -- " + length(new_x) + " Rows identical -- Test Passed!");
end


perform_tests();
