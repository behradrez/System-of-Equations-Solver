function [x] = mySolve(A,b)
    % Perform L/U Decomposition
    [L, U, P] = myLU(A);
    % Forward sub with permutated b to get y (U*x)
    y = myfwdsub(L, P*b);
    % Backsub to get x from Ux=y
    x = backsub(U,y);
end


