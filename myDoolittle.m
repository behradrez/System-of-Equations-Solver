function [L,U] = doolittle(A)
    L = eye(size(A));
    U = zeros(size(A));
    
    [r,c] = size(A);

    for index = 1:1:r
       
        % pivot on index row of L, do every column of U
        pivot = L(index,:);
        for col = index:1:c
            upper_col = U(:,col);

            U(index, col) = A(index, col) - (pivot * upper_col);
        end
        
        % pivot on index column of U, do every row of L
        pivot = U(:, index);

        for row = index+1:1:r
            lower_row = L(row, :);
            L(row, index) = (A(row, index) - (lower_row * pivot)) / pivot(index);
        end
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


[A] = generate_variables();

[L,U] = doolittle(A);

if L*U ~= A
    disp("Reconstruction failed!");
else
    disp("Reconstruction successful!");
end

