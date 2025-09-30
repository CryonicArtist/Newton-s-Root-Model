% AI used:
% Gemini
%
% Prompt:
% Write a MATLAB function that can estimate the root of f(x) = x^2 - a
% using Newton's method. The function should take 'a' and the initial guess
% 'x0' as arguments. The code should also generate a visual representation
% of the approximation process, plotting the function, the tangent lines at
% each iteration, and the successive approximations.
%
% Example commands to test/execute the code:
% To find the square root of 25 (i.e., the root of x^2 - 25 = 0) with an initial guess of 1:
% newton_root(25, 1)
%
% To find the square root of 2 with an initial guess of 5:
% newton_root(2, 5)

function [root, iterations] = newton_root(a, x0)
    % newton_root: Estimates the root of f(x) = x^2 - a using Newton's method.
    %
    % Input:
    %   a - The value for which to find the square root (root of x^2-a)
    %   x0 - The initial guess for the root
    %
    % Output:
    %   root - The estimated root
    %   iterations - The number of iterations to reach the tolerance

    % Define the function and its derivative
    f = @(x) x.^2 - a;
    f_prime = @(x) 2*x;

    % Set parameters for the method
    tolerance = 1e-6;
    max_iterations = 100;
    x = x0;
    
    % Store the history for plotting
    x_history = [x];
    
    % Perform Newton's method
    for i = 1:max_iterations
        % Check if the derivative is too close to zero to prevent division by zero
        if abs(f_prime(x)) < 1e-10
            warning('Derivative is too close to zero. Cannot proceed.');
            root = NaN;
            iterations = i;
            return;
        end
        
        % Newton's formula: x_new = x_old - f(x_old) / f_prime(x_old)
        x_new = x - f(x) / f_prime(x);
        
        % Store new value for plotting
        x_history(end+1) = x_new;
        
        % Check for convergence
        if abs(x_new - x) < tolerance
            x = x_new;
            break;
        end
        
        x = x_new;
    end
    
    root = x;
    iterations = i;
    
    % Generate the visual representation
    x_range = min(x_history) - 2 : 0.01 : max(x_history) + 2;
    y_range = f(x_range);
    
    figure;
    plot(x_range, y_range, 'b', 'LineWidth', 2);
    hold on;
    grid on;
    xlabel('x');
    ylabel('f(x)');
    title(['Newton''s Method for f(x) = x^2 - ', num2str(a)]);
    
    % Plot the tangent lines and points
    for j = 1:length(x_history) - 1
        x1 = x_history(j);
        y1 = f(x1);
        m = f_prime(x1);
        
        % Tangent line equation: y = m(x-x1) + y1
        x_tangent = x_range;
        y_tangent = m*(x_tangent - x1) + y1;
        
        % Find where the tangent line intersects the x-axis
        x2 = x_history(j+1);
        
        plot(x_tangent, y_tangent, 'r--', 'LineWidth', 1);
        plot(x1, y1, 'ro', 'MarkerFaceColor', 'r');
        
        % Plot the jump to the new x-value
        plot([x1, x1], [0, y1], 'k:');
        plot([x1, x2], [0, 0], 'k:');
        
        text(x1, -1, ['x_', num2str(j-1)], 'HorizontalAlignment', 'center', 'VerticalAlignment', 'top');
    end
    
    plot(root, f(root), 'go', 'MarkerFaceColor', 'g', 'MarkerSize', 10);
    text(root, f(root) + 0.5, ['Root: ', num2str(root)], 'HorizontalAlignment', 'center');
    hold off;
    
    fprintf('Estimated root: %f\n', root);
    fprintf('Number of iterations: %d\n', iterations);
end