% 图像锐化
clc,clear,close all;
Image=im2double(rgb2gray(imread('E:/Pic/3.jpg')));
% BW1= edge(Image,'roberts',0.2,'thinning');
% figure(1),imshow(BW1),title('边缘检测二值化图像');
% BW2= edge(Image,"prewitt",0.2,"both","thinning");
% figure(2),imshow(BW2),title('边缘检测二值化图像');
% BW3= edge(Image,"sobel",0.22,"both","thinning");
% figure(3),imshow(BW3),title('边缘检测二值化图像');
% BW4= edge(Image,"log",0.013,2.2);
% figure(4),imshow(BW4),title('边缘检测二值化图像');
BW5= edge(Image,"canny",0.56);
figure(5),imshow(BW5),title('边缘检测二值化图像');
% BW6= edge(Image,"zerocross",0.014);
% figure(6),imshow(BW6),title('边缘检测二值化图像');
% BW7= edge(Image,"canny_old",0.62);
% figure(7),imshow(BW7),title('边缘检测二值化图像');
% a=0.62;
% BW8= edge(Image,"approxcanny",a);
% figure(8),imshow(BW8),title('边缘检测二值化图像');

%一阶微分算子
%（1）梯度算子
Image=im2double(rgb2gray(imread('E:/Pic/6.png')));
Image=im2double(rgb2gray(imread('E:/Pic/8.png')));
Image=im2double(rgb2gray(imread('E:/Pic/68.png')));
Image=im2double(rgb2gray(imread('E:/Pic/3.jpg')));
Image=im2double(rgb2gray(imread('E:/Pic/1.jpg')));
Image=im2double(rgb2gray(imread('E:/Pic/Fruit.png')));
Image=im2double(rgb2gray(imread('E:/Pic/11.29/荷花.png')));
figure(1),imshow(Image),title('原灰度图像');
[h,w]=size(Image);
edgeImage=zeros(h,w);
for x=1:w-1
    for y=1:h-1
        edgeImage(y,x)=abs(Image(y,x+1)-Image(y,x))+abs(Image(y+1,x)-Image(y,x));
    end
end
figure(2),imshow(edgeImage),title('梯度算子梯度图像');
sharpImage=Image+edgeImage;
figure(3),imshow(sharpImage),title('梯度算子锐化图像');
BW= edge(edgeImage);
figure(4),imshow(BW),title('梯度算子边缘检测二值化图像');
figure(5),imhist(Image);title('原图像灰度分布直方图');
figure(6),imhist(sharpImage),title('梯度算子锐化图像灰度分布直方图');
figure(7),imhist(edgeImage),title('梯度算子梯度图像灰度分布直方图');

% % （2）Robert算子
% Image=im2double(rgb2gray(imread('E:/Pic/3.jpg')));
% Image=im2double(rgb2gray(imread('E:/Pic/11.29/荷花.png')));
% 将名为 lotus.jpg 的彩色图像读入并转换为灰度图像，然后将其类型转换为double型，存储在变量 Image 中。
% 
% figure,imshow(Image),title('原图像');
% 显示原始图像
% 
% BW= edge(Image,'roberts',0.3);
% 对图像进行 Robert 边缘检测，得到一个二值化的边缘图像，存储在变量 BW 中。
% 
% figure,imshow(BW),title('边缘检测二值化图像');
% 显示 Robert 边缘检测结果
% 
% H1=[1 0; 0 -1];
% H2=[0 1;-1 0];
% 定义两个 2×2 的卷积核 H1 和 H2，分别为 Robert 算子的两个分量。
% 
% R1=imfilter(Image,H1);
% R2=imfilter(Image,H2);
% 对原始图像分别使用 H1 和 H2 进行卷积操作，得到两个梯度图像 R1 和 R2。
% 
% edgeImage=abs(R1)+abs(R2);
% 将 R1 和 R2 两个梯度图像的绝对值相加，得到最终的梯度图像，存储在变量 edgeImage 中。
% 
% figure,imshow(edgeImage),title('Robert算子梯度图像');
% 显示 Robert 算子得到的梯度图像
% 
% sharpImage=Image+edgeImage;
% 将原始图像与梯度图像相加，得到锐化后的图像，存储在变量 sharpImage 中。
% 
% figure,imshow(sharpImage),title('Robert算子锐化图像');
% 显示锐化后的图像

% % （3）Sobel算子
% Image=im2double(rgb2gray(imread('E:/Pic/3.jpg')));
% Image=im2double(rgb2gray(imread('E:/Pic/11.29/荷花.png')));
% figure,imshow(Image),title('原图像');
% BW= edge(Image,'sobel',0.2,'both');
% figure,imshow(BW),title('Sobel算子边缘检测二值化图像');
% H1=[-1 -2 -1;0 0 0;1 2 1];
% H2=[-1 0 1;-2 0 2;-1 0 1];
% R1=imfilter(Image,H1);
% R2=imfilter(Image,H2);
% edgeImage=abs(R1)+abs(R2);
% figure,imshow(edgeImage),title('Sobel算子梯度图像');
% sharpImage=Image+edgeImage;
% figure,imshow(sharpImage),title('Sobel算子锐化图像');

% % （4）Prewitt算子
% Image=im2double(rgb2gray(imread('E:/Pic/3.jpg')));
% Image=im2double(rgb2gray(imread('E:/Pic/11.29/荷花.png')));
% BW= edge(Image,'prewitt');
% H1=[-1 -1 -1;0 0 0;1 1 1];
% H2=[0 -1 -1;1 0 -1; 1 1 0];
% H3=[1 0 -1;1 0 -1;1 0 -1];
% H4=[1 1 0;1 0 -1;0 -1 -1];
% H5=[1 1 1;0 0 0;-1 -1 -1];
% H6=[0 1 1;-1 0 1;-1 -1 0];
% H7=[-1 0 1;-1 0 1;-1 0 1];
% H8=[-1 -1 0;-1 0 1;0 1 1];
% R1=imfilter(Image,H1);
% R2=imfilter(Image,H2);
% R3=imfilter(Image,H3);
% R4=imfilter(Image,H4);
% R5=imfilter(Image,H5);
% R6=imfilter(Image,H6);
% R7=imfilter(Image,H7);
% R8=imfilter(Image,H8);
% edgeImage1=abs(R1)+abs(R7);
% sharpImage1=edgeImage1+Image;
% f1=max(max(R1,R2),max(R3,R4));
% f2=max(max(R5,R6),max(R7,R8));
% edgeImage2=max(f1,f2);
% sharpImage2=edgeImage2+Image;
% figure(1),imshow(edgeImage1),title('Prewitt算子两个模板边缘检测');
% figure(2),imshow(edgeImage2),title('Prewitt算子八个模板边缘检测');
% figure(3),imshow(sharpImage1),title('Prewitt算子两个模板边缘锐化');
% figure(4),imshow(sharpImage2),title('Prewitt算子八个模板边缘锐化');
% figure(5),imshow(BW),title('Prewitt算子边缘检测二值化图像');




% % 二阶微分算子（拉普拉斯算子)
% Image=im2double(rgb2gray(imread('E:/Pic/3.jpg')));
% Image=im2double(rgb2gray(imread('E:/Pic/11.29/荷花.png')));
% figure,imshow(Image),title('原图像');
% H=fspecial('laplacian',0);
% R=imfilter(Image,H);
% edgeImage=abs(R);
% figure,imshow(edgeImage),title('Laplacian算子梯度图像');
% H1=[0 -1 0;-1 5 -1;0 -1 0];
% sharpImage=imfilter(Image,H1);
% figure,imshow(sharpImage),title('Laplacian算子锐化图像');

