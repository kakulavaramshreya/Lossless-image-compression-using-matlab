clc;
clear all;
close all;

% Step 1: Read Original Image
img = imread('input.jpg');

% Step 2: Convert to Grayscale
grayImg = rgb2gray(img);

% Step 3: Show Original Image
figure;
subplot(1,2,1);
imshow(grayImg);
title('Original Image');

% Step 4: Lossless Compression - Save as PNG
imwrite(grayImg, 'compressed.png');
disp('Image Compressed Successfully');

% Step 5: Read Compressed Image
compressedImg = imread('compressed.png');

% Step 6: Show Compressed Image
subplot(1,2,2);
imshow(compressedImg);
title('Compressed Image - No Quality Loss');

% Step 7: Compare Sizes
originalInfo = dir('input.jpg');
compressedInfo = dir('compressed.png');
fprintf('Original Size: %.2f KB\n', originalInfo.bytes/1024);
fprintf('Compressed Size: %.2f KB\n', compressedInfo.bytes/1024);

% Step 8: Check 0% Loss
difference = sum(sum(double(grayImg) - double(compressedImg)));
if difference == 0
    disp('Result: 0% Quality Loss - Lossless Compression!');
end
