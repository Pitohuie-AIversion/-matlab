function testExampleNetwork
%TESTEXAMPLENETWORK Check output shape and probabilities without opening a GUI.
    for k = [2 10]
        if k == 10
            net = exampleNetwork();
        else
            net = exampleNetwork(k);
        end
        inputs = dlarray(zeros(28, 28, 1, 3, 'single'), 'SSCB');
        scores = extractdata(predict(net, inputs));
        assert(isequal(size(scores), [k 3]));
        assert(all(isfinite(scores(:))) && all(scores(:) >= 0));
        assert(all(abs(sum(scores, 1) - 1) < 1e-5));
    end
end
