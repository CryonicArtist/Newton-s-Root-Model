% AI used:
% Gemini
%
% Prompt:
% Write a MATLAB function that estimates the extrema (maximum or minimum)
% of the equation f(x) = ax^3 + bx^2 + cx + d using Newton's method. The
% function should take a, b, c, d, and an initial guess x0 as arguments. The
% code should also generate a visual representation of the approximation
% process, plotting the function, its derivative, and the successive
% approximations.
%
% Additional Prompts:
% - How can I make the 2nd graph more visually pleasing to read 
% - it doesnt feel like the model is finding the maximum of the graph.
%  When I say find the extremum, I want you to find the max y value of the equation
%
% Example commands to test/execute the code:
% For f(x) = x^3 - 6x^2 + 5x + 10 with an initial guess of 0.5:
% newton_extrema(1, -6, 5, 10, 0.5)
%
% For f(x) = -x^3 + 3x^2 + 2 with an initial guess of 2:
% newton_extrema(-1, 3, 0, 2, 2)
%
% For a function with extrema outside the previous range, e.g., f(x) = x^3 + 20x^2 + 10x - 5:
% newton_extrema(1, 20, 10, -5, -10)

function [extremum_x, extremum_y, iterations] = newton_extrema(a, b, c, d, x0)
    % newton_extrema: Estimates the extremum of f(x) = ax^3 + bx^2 + cx + d
    % by finding the root of its derivative using Newton's method.
    %
    % Input:
    %   a, b, c, d - Coefficients of the cubic function
    %   x0 - The initial guess for the extremum's x-coordinate
    %
    % Output:
    %   extremum_x - The estimated x-coordinate of the extremum
    %   extremum_y - The estimated y-coordinate of the extremum
    %   iterations - The number of iterations to reach the tolerance

    % Define the function, its first derivative, and its second derivative
    f = @(x) a*x.^3 + b*x.^2 + c*x + d;
    f_prime = @(x) 3*a*x.^2 + 2*b*x + c;
    f_double_prime = @(x) 6*a*x + 2*b;

    % Set parameters for the method
    tolerance = 1e-6;
    max_iterations = 100;
    x = x0;
    
    % Store the history for plotting
    x_history = [x];

    % Perform Newton's method on the derivative
    for i = 1:max_iterations
        % Check if the second derivative is too close to zero
        if abs(f_double_prime(x)) < 1e-10
            warning('Second derivative is too close to zero. Cannot proceed.');
            extremum_x = NaN;
            extremum_y = NaN;
            iterations = i;
            return;
        end
        
        % Newton's formula on the derivative: x_new = x_old - f_prime(x_old) / f_double_prime(x_old)
        x_new = x - f_prime(x) / f_double_prime(x);
        
        % Store new value for plotting
        x_history(end+1) = x_new;
        
        % Check for convergence
        if abs(x_new - x) < tolerance
            x = x_new;
            break;
        end
        
        x = x_new;
    end
    
    extremum_x = x;
    extremum_y = f(x);
    iterations = i;

    % Generate the visual representation
    % Define a fixed plotting range to show the full function
    plot_range = -20:0.01:20;
    
    figure;
    
    % Plot the original function
    subplot(2,1,1);
    plot(plot_range, f(plot_range), 'b', 'LineWidth', 2);
    hold on;
    grid on;
    title('Original Function: f(x) = ax^3 + bx^2 + cx + d');
    xlabel('x');
    ylabel('f(x)');
    
    % Plot the extremum point on the original function
    plot(extremum_x, extremum_y, 'ro', 'MarkerFaceColor', 'r', 'MarkerSize', 8);
    text(extremum_x, extremum_y + 0.5, ['Extremum: (', num2str(extremum_x, 3), ', ', num2str(extremum_y, 3), ')'], 'HorizontalAlignment', 'center');
    
    hold off;
    
    % Plot the derivative and the Newton's method process
    subplot(2,1,2);
    plot(plot_range, f_prime(plot_range), 'b', 'LineWidth', 2, 'DisplayName', 'f''(x)');
    hold on;
    grid on;
    plot(plot_range, zeros(size(plot_range)), 'k--', 'LineWidth', 1, 'DisplayName', 'y = 0');
    title('Derivative: f''(x) = 3ax^2 + 2bx + c (Newton''s Method)');
    xlabel('x');
    ylabel('f''(x)');
    
    % Set a colormap for the tangent lines
    cmap = colormap(hsv(iterations));
    
    % Plot the tangent lines and points for Newton's method
    for j = 1:length(x_history) - 1
        x1 = x_history(j);
        y1 = f_prime(x1);
        m = f_double_prime(x1);
        
        % Tangent line equation on the derivative
        x_tangent = min(x_history) - 2 : 0.01 : max(x_history) + 2;
        y_tangent = m*(x_tangent - x1) + y1;
        
        x2 = x_history(j+1);
        
        plot(x_tangent, y_tangent, '--', 'Color', cmap(j,:), 'LineWidth', 1, 'DisplayName', ['Tangent at x_{', num2str(j-1), '}']);
        plot(x1, y1, 'o', 'MarkerFaceColor', cmap(j,:), 'MarkerEdgeColor', cmap(j,:));
        
        % Plot the jump to the new x-value
        plot([x1, x1], [0, y1], 'k:');
        plot([x1, x2], [0, 0], 'k:');
        
        text(x1, -1, ['x_', num2str(j-1)], 'HorizontalAlignment', 'center', 'VerticalAlignment', 'top', 'FontSize', 12);
    end
    
    plot(extremum_x, f_prime(extremum_x), 'p', 'MarkerFaceColor', 'g', 'MarkerSize', 10, 'DisplayName', 'Estimated Root of f''');
    text(extremum_x, f_prime(extremum_x) + 0.5, 'Root of f'' ', 'HorizontalAlignment', 'center');
    
    legend('show');
    hold off;
    
    % Check if the extremum is a maximum or minimum based on the second derivative
    if f_double_prime(extremum_x) < 0
        extremum_type = 'maximum';
    else
        extremum_type = 'minimum';
    end

    fprintf('Estimated %s at x = %f\n', extremum_type, extremum_x);
    fprintf('Corresponding y value: %f\n', extremum_y);
    fprintf('Number of iterations: %d\n', iterations);
end
