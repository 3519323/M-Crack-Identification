clc,clear,close all;
Image = imread('E:/Pic/3.jpg');
if size(Image,3) == 3
        Image = rgb2gray(Image);
end
% figure,imshow(Image);title('灰度图像');
% set(gca,'xtick',[],'xticklabel',[],'ytick',[],'yticklabel',[],'xcolor', 'w', 'ycolor', 'w')

%% 灰度变换
% 灰度线性变化
Ka=2;Kb=0;
Image=Ka.*Image+Kb;
figure;imshow(Image);title('线性变换后灰度图像')
% set(gca,'xtick',[],'xticklabel',[],'ytick',[],'yticklabel',[],'xcolor', 'w', 'ycolor', 'w')

%% 图像直方图均衡化处理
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
figure;imshow( OutImage);title('直方图均衡化后灰度图像')
% set(gca,'xtick',[],'xticklabel',[],'ytick',[],'yticklabel',[],'xcolor', 'w', 'ycolor', 'w')
Image=OutImage;

%% 自适应中值滤波平滑处理
% 导入原图像，并添加椒盐噪声
gray_noise=imnoise(Image,'salt & pepper',0.02);
% 自适应中值滤波
N=5;
f1 = adaptive_median_filter(gray_noise,N);
% figure,imshow(f1),%title("5*5模板自适应中值滤波处理后灰度图像");
% set(gca,'xtick',[],'xticklabel',[],'ytick',[],'yticklabel',[],'xcolor', 'w', 'ycolor', 'w')% 关闭上下左右边框及刻度，坐标显示为白色，变相去除
% set(gca,"Position",[0,0,1,1]);
Image=f1;

%% 
% Image=im2double(Image);

% 二阶微分算子（拉普拉斯算子)
H=fspecial('laplacian',0);
R=imfilter(Image,H);
edgeImage=abs(R);
% figure,imshow(edgeImage),title('Laplacian算子锐化后梯度图像');
H1=[0 -1 0;-1 5 -1;0 -1 0];
sharpImage=imfilter(Image,H1);
figure,imshow(sharpImage),title('Laplacian算子锐化后图像');
% set(gca,'xtick',[],'xticklabel',[],'ytick',[],'yticklabel',[],'xcolor', 'w', 'ycolor', 'w')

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


