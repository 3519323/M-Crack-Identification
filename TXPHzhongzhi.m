clc,clear,close all;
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

%% 导入原图像，并添加椒盐噪声
% image=imread("1.jpg");
% image=rgb2gray(image);	%灰度化

gray=Image;

%% 加入噪声
gray_noise=imnoise(gray,'salt & pepper',0.2);
%% 中值滤波
N=7;
M1 = medfilt2(gray_noise,[N,N]);
%% 自适应中值滤波
f1 = adaptive_median_filter(gray_noise,N);
%%

% figure,imshow(gray_noise),title("gray with noise");
% figure,imshow(M1),title("3*3模板中值滤波处理后灰度图像");
% figure,imshow(f1),title("3*3模板自适应中值滤波处理后灰度图像");

figure,imshow(M1),title("5*5模板中值滤波处理后灰度图像");
figure,imshow(f1),title("5*5模板自适应中值滤波处理后灰度图像");

% figure,imshow(M1),title("7*7模板中值滤波处理后灰度图像");
% figure,imshow(f1),title("7*7模板自适应中值滤波处理后灰度图像");

% figure,imshow(M1),title("9*9模板中值滤波处理后灰度图像");
% figure,imshow(f1),title("9*9模板自适应中值滤波处理后灰度图像");
% 
% figure,imshow(M1),title("11*11模板中值滤波处理后灰度图像");
% figure,imshow(f1),title("11*11模板自适应中值滤波处理后灰度图像");

% figure("color",[1,1,1]);
% subplot(131)
% imshow(gray_noise)
% title("gray with noise")
% subplot(132)
% imshow(M1)
% title("中值滤波处理后灰度图像")
% subplot(133)
% imshow(f1)
% title("自适应中值滤波处理后灰度图像")
Image=f1;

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

%%
% 二阶微分算子（拉普拉斯算子)
H=fspecial('laplacian',0);
R=imfilter(Image,H);
edgeImage=abs(R);
figure,imshow(edgeImage),title('Laplacian算子锐化后梯度图像');
H1=[0 -1 0;-1 5 -1;0 -1 0];
sharpImage=imfilter(Image,H1);
figure,imshow(sharpImage),title('Laplacian算子锐化后图像');
%%
function f = adaptive_median_filter (g, Smax) 
%% 判断邻域是否合理
if (Smax <= 1) || (Smax/2 == round(Smax/2)) || (Smax ~= round(Smax)) 
    error ('SMAX must be an odd integer > 1.') 
end
%% 
f = g; 
f(:) = 0;
%% 标记是否已处理过
alreadyProcessed = false (size(g)); 
%% 开始自适应滤波 
for k = 3:2:Smax 
    zmin = ordfilt2(g, 1, ones(k, k),'symmetric');
    zmax = ordfilt2(g, k * k, ones(k, k), 'symmetric'); 
    zmed = medfilt2(g, [k k], 'symmetric'); 
%% 判断是否进入进程B    
    processUsingLevelB  = (zmed > zmin) & (zmax > zmed) & ~alreadyProcessed;
%% 若g不是脉冲，保留原值
    zB = (g > zmin) & (zmax > g); 
    outputZxy = processUsingLevelB & zB; 
%% 若是脉冲，用Zmed替换
    outputZmed = processUsingLevelB & ~zB; 
    f (outputZxy) = g(outputZxy); 
    f (outputZmed) = zmed(outputZmed);
%% 已处理记录
    alreadyProcessed = alreadyProcessed | processUsingLevelB; 
%% 是否退出
    if all (alreadyProcessed (:)) 
        break; 
    end 
end
%% 大于窗口尺寸后，Zxy替换成Zmed输出
f (~alreadyProcessed) = zmed (~alreadyProcessed);
end


