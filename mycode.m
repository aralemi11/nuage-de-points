data = readtable('nuage_de_points.txt', 'Delimiter', '\t', 'ReadVariableNames', true, 'TextType','string');

%% remplacement des vergules par des points
for i = 1:3
    strCol = string(data{:,i});
    strCol = strrep(strCol, ',', '.');
    data{:,i} = str2double(strCol);
end

%% lecture du data
x = double(data.X);
y = double(data.Y);
z = double(data.Z);

%% la solution 
k = [ x y ones(size(x))];
sol = k\z;
a=sol(1);
b=sol(2);
c=sol(3);
fprintf('Le plan des moindres carrés est : z = %.2f*x + %.2f*y + %.2f\n', a, b, c)

%% le plot 

figure;
scatter3(x, y, z, 50, 'filled');
hold on;
[xg,yg] = meshgrid(linspace(min(x), max(x), 10), linspace(min(y), max(y), 10)); %grid pour avoir un surface smooth
zg = a*xg + b*yg + c;
surf(xg, yg, zg, 'EdgeColor', 'none');