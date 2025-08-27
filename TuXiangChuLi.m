clear;clc,close all;
Image = rgb2gray(imread('E:/Pic/3.jpg'));
% figure,imshow(Image);title('灰度图像');

%% 灰度变换
% 灰度线性变化
Ka=2;Kb=0;
Image=Ka.*Image+Kb;
% figure;imshow(Image);title('线性变换后灰度图像')

%% 图像进行直方图均衡化处理
[Height, Width] = size(Image); 
% 使用计数变量统计各灰度像元个数(简单处理的话可以直接histogram())
Count = zeros(1,256);
for i = 1 : Height*Width
    % 因为Count数组的下标是从1开始的，但像素的取值范围是0~255，所以用Count(k+1)
    Count(Image(i)+1) = Count(Image(i)+1) + 1;
end
% bar(Count);
ProbPixel = zeros(1,256); % 统计各灰度级出现的频率
for i = 1 : 256
    ProbPixel(i) = Count(i) / (Height * Width);
end
% 用函数cumsum()来计算累积分布函数，并将频率（范围0~1）映射到0~255的无符号整数
CumPixel = cumsum(ProbPixel);  % 这里的数组CumPixel大小也是1×256
CumPixel = uint8((256-1) .* CumPixel + 0.5);
OutImage = uint8(zeros(Height, Width));  % 预分配数组
for i = 1 : Height*Width
    OutImage(i) = CumPixel(Image(i) + 1);
end
% 显示直方图均衡化前后的图像，与调用函数histeq()的效果一致
% figure;imshow( OutImage);title('直方图均衡化后灰度图像')
Image=OutImage;

%% 导入原图像，并添加高斯噪声
% image=imread("E:/Pic/3.jpg");
% image=rgb2gray(image);	%灰度化

image=Image;

[m,n,~]=size(image);	
% y=0+0.2*randn(m,n/2);	%只添加一半   
y=0+0.2*randn(m,n);		%全范围加上噪声
%先将其double化，再除以255 便于后面计算
t1=double(image)/255;
%加上噪声
% t1(:,(n/2+1):n)=t1(:,(n/2+1):n)+y;
t1(:,:)=t1(:,:)+y;
t1 = max(0,min(t1,1));  %处理到[0,1]
% t1(:,:)=t1(:,:)+y/2;
%将像素范围扩大至0--255
t1=t1*255;
%转换为uint8类型  包含噪声的图片
t2=uint8(t1);
% figure,imshow(image),title('原图');
% figure("color",[1,1,1]),imshow(t2),title('加入均值为0，标准差为0.2的高斯噪声后');
% figure("color",[1,1,1])
% subplot(1,2,1),imshow(image),title('原图');
% subplot(1,2,2),imshow(t2),title('加入均值为0，标准差为0.2的高斯噪声后');

%% 计算噪声方差
t2_reshape=reshape(t1,1,1,length(t1(:)));
global_means=mean(t2_reshape);
global_vars=var(t2_reshape,1); 

%% 自适应均值滤波器
image_with_noise=t1;
image_expand=padarray(image_with_noise, [3 3]); %扩展周围一圈
image1=double(image);
image_init=padarray(image1, [3 3]); 
%扩展周围一圈，因为滤波器为7x7，可以有镜像扩充、对称扩充、常数扩充等等

imagemean=image_expand; %存储每个位置的局部均值
imagevar=image_expand;  %存储每个位置的局部方差

[width,height,z]=size(image_expand);
s=7;    %滤波器阶数
for i=1:width-s+1
    for j=1:height-s+1
        box=image_expand(i:i-1+s,j:j-1+s);
        boxs=reshape(box,1,1,length(box(:)));
        means=mean(boxs);   %求均值
        imagemean(i+(s-1)/2,j+(s-1)/2)=means;
        vars=var(boxs,1);   %求方差
        imagevar(i+(s-1)/2,j+(s-1)/2)=vars;
    end
end
image_expand=image_expand(3+1:width-3,3+1:height-3);
imagemean=imagemean(3+1:width-3,3+1:height-3);	%去掉扩充的边缘
imagevar=imagevar(3+1:width-3,3+1:height-3);	%去掉扩充的边缘
noise = mean2(imagevar);%估计全局噪声方差

%% 书上公式计算得到的滤波结果
image_new=image_expand-(noise./imagevar.*(image_expand-imagemean));
image_new = max(0,min(image_new,255));  %处理到[0,255]
image_new=uint8(image_new);

%% matlab源码做了改进，效果差距不是很大
image_new_default=imagemean + (max(0, imagevar - noise) ./max(imagevar, noise)) .* (image_expand - imagemean);
image_new_default=uint8(image_new_default);
%% 画图

% figure,imshow(image);title('原图像');

% %3*3模板
% output=mean_filter(image_expand,3);
% figure;
% imshow(output);
% title('3*3模板均值滤波处理后灰度图像');
% figure;
% imshow(image_new);
% title('3*3模板自适应均值滤波处理后灰度图像');
% figure;
% imshow(image_new_default);
% title('3*3模板修改后的自适应均值滤波处理后灰度图像');

% %5*5模板
% output=mean_filter(image_expand,5);
% figure;
% imshow(output);
% title('5*5模板均值滤波处理后灰度图像');
% figure;
% imshow(image_new);
% title('5*5模板自适应均值滤波处理后灰度图像');
% figure;
% imshow(image_new_default);
% title('5*5模板修改后的自适应均值滤波处理后灰度图像');

%7*7模板
% output=mean_filter(image_expand,7);
% figure;
% imshow(output);
% title('7*7模板均值滤波处理后灰度图像');
% figure;
% imshow(image_new);
% title('7*7模板自适应均值滤波处理后灰度图像');
figure;
imshow(image_new_default);
title('7*7模板修改后的自适应均值滤波处理后灰度图像');

Iimage=image_new_default;

% figure("color",[1,1,1])
% subplot(2,2,1);
% imshow(image);
% imshow(t2);
% title('原图像');
% output=mean_filter(image_expand,7);
% subplot(2,2,2);
% imshow(output);
% title('均值滤波处理后结果');
% 
% subplot(2,2,3);
% imshow(image_new);
% title('自适应均值滤波处理后结果');
% 
% subplot(2,2,4);
% imshow(image_new_default);
% title('修改后的自适应均值滤波处理后结果');


% figure("color",[1,1,1])
% image_global_var=image_expand-(global_vars./imagevar.*(image_expand-imagemean));
% image_global_var = max(0,min(image_global_var,255));  %处理到[0,255]
% image_global_var=uint8(image_global_var);
% imshow(image_global_var);
% title('global var自适应均值滤波处理后结果');

%% 一阶微分算子
Image=im2double(Image);
% % （1）梯度算子
% [h,w]=size(Image);
% edgeImage=zeros(h,w);
% for x=1:w-1
%     for y=1:h-1
%         edgeImage(y,x)=abs(Image(y,x+1)-Image(y,x))+abs(Image(y+1,x)-Image(y,x));
%     end
% end
% figure,imshow(edgeImage),title('梯度算子锐化后梯度图像');
% sharpImage=Image+edgeImage;
% figure,imshow(sharpImage),title('梯度算子锐化后图像');

% % （2）Robert算子
% BW= edge(Image,'roberts',0.3);% 对图像进行 Robert 边缘检测，得到一个二值化的边缘图像，存储在变量 BW 中。
% figure,imshow(BW),title('Robert算子边缘检测二值化图像');% 显示 Robert 边缘检测结果
% H1=[1 0; 0 -1];
% H2=[0 1;-1 0];
% % 定义两个 2×2 的卷积核 H1 和 H2，分别为 Robert 算子的两个分量。
% R1=imfilter(Image,H1);
% R2=imfilter(Image,H2);
% % 对原始图像分别使用 H1 和 H2 进行卷积操作，得到两个梯度图像 R1 和 R2。
% edgeImage=abs(R1)+abs(R2);
% % 将 R1 和 R2 两个梯度图像的绝对值相加，得到最终的梯度图像，存储在变量 edgeImage 中。
% figure,imshow(edgeImage),title('Robert算子锐化后梯度图像');
% % 显示 Robert 算子得到的梯度图像
% sharpImage=Image+edgeImage;
% % 将原始图像与梯度图像相加，得到锐化后的图像，存储在变量 sharpImage 中。
% figure,imshow(sharpImage),title('Robert算子锐化后图像');
% %显示锐化后的图像

% % （3）Sobel算子
% BW= edge(Image,'sobel',0.2,'both');
% figure,imshow(BW),title('Sobel算子边缘检测二值化图像');
% H1=[-1 -2 -1;0 0 0;1 2 1];
% H2=[-1 0 1;-2 0 2;-1 0 1];
% R1=imfilter(Image,H1);
% R2=imfilter(Image,H2);
% edgeImage=abs(R1)+abs(R2);
% figure,imshow(edgeImage),title('Sobel算子锐化后梯度图像');
% sharpImage=Image+edgeImage;
% figure,imshow(sharpImage),title('Sobel算子锐化后图像');

% （4）Prewitt算子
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
% figure,imshow(edgeImage1),title('Prewitt算子两个模板边缘检测');
% figure,imshow(edgeImage2),title('Prewitt算子八个模板边缘检测');
% figure,imshow(sharpImage1),title('Prewitt算子两个模板边缘锐化');
% figure,imshow(sharpImage2),title('Prewitt算子八个模板边缘锐化');
% figure,imshow(BW),title('Prewitt算子边缘检测二值化图像');




% 二阶微分算子（拉普拉斯算子)
H=fspecial('laplacian',0);
R=imfilter(Image,H);
edgeImage=abs(R);
figure,imshow(edgeImage),title('Laplacian算子锐化后梯度图像');
H1=[0 -1 0;-1 5 -1;0 -1 0];
sharpImage=imfilter(Image,H1);
figure,imshow(sharpImage),title('Laplacian算子锐化后图像');

%% 自编写均值滤波器
function output=mean_filter(image,n)
%输入image为原始图像，n为滤波器规模n*n，输出为滤波后的图像output
[h,w]=size(image);
imaged=double(image); %转换为double类型
imagedd=imaged;  %初始化滤波结果的规模
a=ones(n,n);
for i=1:h-n+1
    for j=1:w-n+1
        pattern=imaged(i:i+n-1,j:j+n-1).*a;
        means=sum(sum(pattern));
        imagedd(i+(n-1)/2,j+(n-1)/2)=means/(n*n);
    end
end
output=uint8(imagedd);
end
