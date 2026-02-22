function [x] = myfwdsub(L,b)
    % Zero-Initialize x: same length as b vector
    matrix_length = length(b);
    x = zeros(matrix_length,1);

    % ------ Logic ------
    % In lower tri matrix, for every row, take all values on left of
    % diagonal, multiply by the x-value at the corresponding index, and sum
    % them up. Subtract b-value at corresponding index by this total.
    % Divide result by the diagonal value on the index. This gives the
    % value of X at the index.
    for index = 1:1:matrix_length
        sub = 0;
        for sub_index = 1:1:(index-1)
            sub = sub + L(index, sub_index) * x(sub_index);
        end
        x(index) = (b(index) - sub) / L(index,index);
    end
end