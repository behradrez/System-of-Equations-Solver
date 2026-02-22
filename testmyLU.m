function testmyLU()
    A = generate_variables();
    
    [L,U,P] = myLU(A);

    if L * U ~= P * A
        disp("L/U Decomposition Incorrect :(");
    else
        disp("L/U Decomposition Correct!!");
    end

end

function [A] = generate_variables()
    matrix_size = 1000;
    max_random_number = 10000;
    comb = randi(max_random_number, matrix_size);
    U = triu(comb);
    L = tril(comb);
    
    for diag = 1:1:matrix_size
        L(diag, diag) = 1;
    end;

    A = L * U;
end

