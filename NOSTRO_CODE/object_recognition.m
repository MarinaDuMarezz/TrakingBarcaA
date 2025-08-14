clc
clear all
close all


nnet = alexnet; % Load the neural net
picture = imread("C:\Users\franb\Pictures\Screenshots\Screenshot 2025-08-02 100321.png");  % Replace with your image filename
figure(1);
image(picture);
picture = imresize(picture,[227,227]); % Resize the picture
label = classify(nnet, picture); % Classify the picture
title(upper(char(label))); % Show the label