function [U, x, b] = generate_variables()
    matrix_len = 1000;
    temp = magic(matrix_len);
    x = temp(1:matrix_len,1);
    U = magic(matrix_len);

    for row = 2:1:matrix_len
        for col = 1:1:(row-1)
            U(row,col) = 0;
        end
    end
    b = U * x;
end


function perform_tests()
    [U,x,b] = generate_variables();
    new_x = backsub(U,b);

    if length(new_x) ~= length(x)
        disp("Backsub results not the same length!");
        return;
    else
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
