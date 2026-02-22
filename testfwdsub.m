function [L, x, b] = generate_variables()
    % Size of matrix, X and B vectors
    matrix_len = 1000;

    % Generate X vector
    temp = magic(matrix_len);
    x = temp(1:matrix_len,1);
    
    % Generate lower triangular matrix
    L = magic(matrix_len);
    for row = 1:1:matrix_len
        for col = matrix_len:-1:(row+1)
            L(row,col) = 0;
        end
    end

    % Get resulting B vector
    b = L * x;
end


function perform_tests()
    [L,x,b] = generate_variables();
    new_x = myfwdsub(L,b);
    % If returned elements are not the same length, not identical
    if length(new_x) ~= length(x)
        disp("Backsub results not the same length!");
        return;
    else
        % Element-wise comparison
        for index = 1:1:length(new_x)
            if new_x(index) ~= x(index)
                disp("Different values on index: " + index);
                return;
            end
        end
    end
    disp("Forward Sub Test -- " + length(new_x) + " Rows identical -- Test Passed!");
end


perform_tests();
