function solution = solve_linear_system(A, b)
% SOLVE_LINEAR_SYSTEM Solves a linear system of equations Ax = b
% 
% Inputs:
%   A - coefficient matrix (n x n)
%   b - right-hand side vector (n x 1)
%
% Output:
%   solution - solution vector x (n x 1) such that Ax = b
%
% Example:
%   A = [2 1; 1 -3];
%   b = [5; 6];
%   x = solve_linear_system(A, b);

    % Check if the inputs are valid
    [m, n] = size(A);
    if m ~= n
        error('Matrix A must be square');
    end
    
    if length(b) ~= m
        error('Dimensions of A and b are incompatible');
    end
    
    % Check if matrix A is singular
    if rcond(A) < eps
        warning('Matrix A is singular or nearly singular');
        solution = A \ b;  % Use MATLAB's backslash operator which handles singular matrices
    else
        % Solve the linear system using MATLAB's backslash operator
        solution = A \ b;
    end
end