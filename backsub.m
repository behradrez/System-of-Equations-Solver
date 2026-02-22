function [x] = backsub(U,b)
   % Zero-Initialize values
   num_ops = length(b);
   x = zeros(num_ops, 1);
   
   % ------ Logic ------
   % In upper tri matrix, starting from the bottom up, for every row, take
   % all values on the right of the diagonal multiply by the x-value at the
   % corresponding index, and sum them up. Subtract b-value at
   % corresponding index by this total. 
   % Divide result by the diagonal value on the index. This gives the
   % value of X at the index.
   for index = num_ops:-1:1
        % Calculates the amount to subtract from b[index] before div
        sub = 0;
        for sub_indices = (index + 1):1:num_ops
            sub = sub + U(index, sub_indices) * x(sub_indices);
        end
        x(index) = (b(index) - sub) / U(index,index);
   end
end



