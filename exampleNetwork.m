function net = exampleNetwork(numClasses)
%EXAMPLENETWORK Build a small classifier for 28-by-28 grayscale inputs.
%   net = exampleNetwork() returns an untrained ten-class network.
%   Use deepNetworkDesigner(net) to inspect or edit the network.
    if nargin == 0
        numClasses = 10;
    end
    validateattributes(numClasses, {'double'}, ...
        {'scalar', 'integer', 'finite', '>=', 2}, mfilename, 'numClasses');
    layers = [
        imageInputLayer([28 28 1], 'Normalization', 'none', 'Name', 'image')
        convolution2dLayer(3, 8, 'Padding', 'same', 'Name', 'features')
        reluLayer('Name', 'relu')
        globalAveragePooling2dLayer('Name', 'pool')
        fullyConnectedLayer(numClasses, 'Name', 'scores')
        softmaxLayer('Name', 'probabilities')
    ];
    net = dlnetwork(layers);
end
