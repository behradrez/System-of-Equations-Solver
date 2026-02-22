function testmyLU()
    % Test compares the decomposed L/U and the resulting P matrices against
    % the randomly generated A matrix. If the resulting L/U can be used to
    % recreate P * A, then the test passes and the code is correct.
    A = generate_variables();
    
    [L,U,P] = myLU(A);

    if L * U ~= P * A
        disp("L/U Decomposition Incorrect :(");
    else
        disp("L/U Decomposition Correct!!");
    end

end

function [A] = generate_variables()
    % Generate random matrix, which will be split into L/U components,
    % whose product will be the A matrix in question. 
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

