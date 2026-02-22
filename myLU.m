function [L, U, P] = myLU(A)
    P = eye(size(A));
    N = size(A,1);

    for diag_index = 1:1:size(A,1)
        % Find max pivot for element on current diag_index, swap and record
        % swap operation on permutation matrix
        row_to_swap = getRowWithMaxPivot(A, diag_index, diag_index);
        if diag_index ~= row_to_swap
            P([diag_index, row_to_swap],:) = P([row_to_swap, diag_index],:);
            A([diag_index, row_to_swap],:) = A([row_to_swap, diag_index],:);
        end

        pivot = A(diag_index, diag_index);
        % Divide all items directly below pivot by pivot
        for row_below = (diag_index+1):1:N
            A(row_below, diag_index) = A(row_below, diag_index) / pivot;
            % For all values in columns to the right, subtract by pivot
            % row's column element * current row's pivot column element
            for rightColumn = (diag_index+1):1:N
                A(row_below, rightColumn) = A(row_below, rightColumn) - (A(row_below, diag_index) * A(diag_index, rightColumn));
            end
        end
    end
    
    U = zeros(N);
    L = eye(size(A));
    for row = 1:1:N
        for column = row:1:N
            U(row, column) = A(row, column);
        end
    end
    L = L + A - U;
    

end

% Function to determine the largest pivot given a matrix, a column index,
% and the row index indicating the highest row that should be checked. This
% will get called after every elimination operation prior to choosing the
% next pivot
function [row_index] = getRowWithMaxPivot(matrix,column_index, min_row)
    num_rows = size(matrix,1);
    max_val = matrix(min_row, column_index);
    row_index = min_row;
    for row = min_row:1:num_rows
        if matrix(row, column_index) > max_val
            max_val = matrix(row, column_index);
            row_index = row;
        end
    end
end

