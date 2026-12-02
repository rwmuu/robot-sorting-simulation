rng('shuffle'); % Ensures a fresh random layout every run

% 10x10 meter arena with outer walls
mapMatrix = zeros(10, 10);
mapMatrix([1, end], :) = 1;
mapMatrix(:, [1, end]) = 1;
map = binaryOccupancyMap(mapMatrix, 1);

% Starting robot pose: [x; y; theta]
initPose = [2; 2; 0];

% Generate 6 well-spaced random points (3 for blocks, 3 for circles)
minDist = 1.5;
pts = zeros(6, 2);
placed = 0;

while placed < 6
    cand = 2 + 6 * rand(1, 2); % Random [x, y] inside [2, 8]

    % Keep away from robot start [2, 2]
    if hypot(cand(1) - initPose(1), cand(2) - initPose(2)) < minDist
        continue;
    end

    % Keep away from all previously placed blocks/circles
    tooClose = false;
    for k = 1:placed
        if hypot(cand(1) - pts(k, 1), cand(2) - pts(k, 2)) < minDist
            tooClose = true;
            break;
        end
    end

    if ~tooClose
        placed = placed + 1;
        pts(placed, :) = cand;
    end
end

% Assign first 3 points to blocks, next 3 points to matching circles
% Colors: 1 = Red, 2 = Green, 3 = Blue
objects = [pts(1:3, :), (1:3)'];
zones   = [pts(4:6, :), (1:3)'];
