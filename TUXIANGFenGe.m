
% 阈值分割：全局阈值、自适应阈值、Otsu分割

clc,clear,close all;
Image = imread('E:/Pic/3.jpg');
% I8=imbinarize(rgb2gray(Image));
% figure,imshow(I8);

if size(Image,3) == 3
        Image = rgb2gray(Image);
end
Ka=2;Kb=0;
Image1=Ka.*Image+Kb;
Image2 = histeq(Image1);
Image3 = adaptive_median_filter(Image2,3);
H1=[0 -1 0;-1 5 -1;0 -1 0];
Image4=imfilter(Image3,H1);
% figure,imshow(Image);

%筛选填充处理
% Image5=~Image4;
% CC = bwconncomp(Image5, 4);
% S = regionprops(CC, 'Area');
% L = labelmatrix(CC);
% BW3 = ismember(L, find([S.Area] >= 20));
% figure,imshow(BW3);box off;%title('裂缝图')
% SE=strel("rectangle",[2,5]);
% BW1=imclose(BW3,SE);
% figure,imshow(BW1);box off;
% SE1=strel("rectangle",[3,2]);
% BW5=imclose(BW1,SE1);
% figure,imshow(BW5);box off;
% CC = bwconncomp(BW5, 4);
% S = regionprops(CC, 'Area');
% L = labelmatrix(CC);
% BW6 = ismember(L, find([S.Area] >= 50));
% figure,imshow(BW6);box off;%title('裂缝图')
% CC = bwconncomp(~BW6, 4);
% S = regionprops(CC, 'Area');
% L = labelmatrix(CC);
% BW7 = ismember(L, find([S.Area] >= 80));
% figure,imshow(~BW7);box off;%title('裂缝图')

% BW=imbinarize(Image2);
% % 开运算
% SE=strel("square",2);
% BW1=imopen(BW,SE);               
% figure,imshow(BW1);
% % 去裂缝外像素点群
% CC = bwconncomp(BW1, 8);
% S = regionprops(CC, 'Area');
% L = labelmatrix(CC);
% BW0 = ismember(L, find([S.Area] >= 1000));
% % g=bwareaopen(BW,5000,8);%；将小于2000像素的单元去掉
% figure,imshow(BW0);title('裂缝图')
% 
% 
% % SE=strel("disk",1);
% % % result1=imclose(BW,SE); 
% % % figure,imshow(result1);
% % result2=imopen(BW0,SE);               
% % figure,imshow(result2);
% result2=BW0;
% 
% BW2= ~result2;
% figure,imshow(BW2);title('裂缝图')
% CC = bwconncomp(BW2, 8);
% S = regionprops(CC, 'Area');
% L = labelmatrix(CC);
% BW3 = ismember(L, find([S.Area] >= 60));
% figure,imshow(BW3);title('裂缝图')

% %人工阈值选择法
% I=Image;
% [m,n]=size(I);
% Image_RGYZ=I;
% for i=1:m
%     for j=1:n
%         if(I(i,j)<100)
%             Image_RGYZ(i,j)=0;       
%         else
%             Image_RGYZ(i,j)=255;
%         end
%     end
% end
% figure;imshow(Image_RGYZ),title('人工阈值分割')
% CC = bwconncomp(Image_RGYZ, 8);
% S = regionprops(CC, 'Area');
% L = labelmatrix(CC);
% BW3 = ismember(L, find([S.Area] >= 20));
% figure,imshow(BW3);title('裂缝图')

% BW2 = ~BW3;
% figure,imshow(BW2);title('裂缝图')
% CC = bwconncomp(BW2, 4);
% S = regionprops(CC, 'Area');
% L = labelmatrix(CC);
% BW3 = ismember(L, find([S.Area] >= 100));
% figure,imshow(BW3);title('裂缝图')


%% 人工选择法、最大类间方差阈值分割法
%输出直方图
% figure;imhist(Image1);
%人工选定阈值进行分割，选择阈值为
% [width,height]=size(I);
% T1=100;
% for i=1:width
%     for j=1:height
%         if(I(i,j)<T1)
%             BW1(i,j)=0;
%         else 
%             BW1(i,j)=1;
%         end
%     end
% end
% figure;imshow(BW1),title('人工阈值进行分割');
% %自动选择阈值
% I=Image;
% T2=graythresh(I);
% BW2=~imbinarize(I,T2);%Otus阈值进行分割
% figure;imshow(BW2),box off;%title('Otus阈值进行分割');
% 
% BW=~imbinarize(I);
% B=~(BW2-BW)
% figure,imshow(B);

%%
% %人工阈值选择法
% I=Image4;
% [m,n]=size(I);
% Image_RGYZ=I;
% for i=1:m
%     for j=1:n
%         if(I(i,j)>50)
%             Image_RGYZ(i,j)=0;       
%         else
%             Image_RGYZ(i,j)=255;
%         end
%     end
% end
% figure;imshow(Image_RGYZ),box off;%title('人工阈值分割')

% %Ostu法阈值分割(灰度级数255)
% Image=Image;
% [m,n]=size(Image);
% % Image_Ostu=im2double
% 
% threshold = Maximum_between_class_variance(Image);
% % Image(Image<=threshold) = 0;
% % imshow(Image);
% 
% 
% for i=1:m
%     for j=1:n
%         if Image(i,j)<=threshold
%             Image(i,j)=255;
%         else
%             Image(i,j)=0;
%         end
%     end
% end
% figure,imshow(Image),box off;%title('Ostu法阈值分割');

% figure,imshow(Image),title('Ostu法阈值分割','fontsize',16);


%%

%Ostu法阈值分割
% I1=Image;
% I1=double(I1);
% figure,imshow(uint8(I1)),title('原图','fontsize',16);
% [m,n]=size(I1);
% Th=Otsu(I1);
% Th
% for i=1:m
%     for j=1:n
%         if I1(i,j)<=Th
%             I1(i,j)=255;
%         else
%             I1(i,j)=0;
%         end
%     end
% end
% figure,imshow(I1),box off;%title('Ostu法阈值分割','fontsize',16);


         



%%
% %多阈值分割
% 
% I1 = Image;
% I2=I1;
% I1=double(I1);
% figure,imshow(uint8(I1)),title('原图','fontsize',16);
% [m,n]=size(I1);
% I1=double(I1);
% Th=157;
% count=zeros(256,1);
% pcount=zeros(256,1);
% for i=1:m
%     for j=1:n
%         pixel=I1(i,j);
%         count(pixel+1)=count(pixel+1)+1; %计算每个灰度值的个数
%     end
% end
% dw=0;
% x=0;
% for i=1:m
%     for j=1:n
%         if(I1(i,j)<Th)
%             x=x+1;
%         end
%     end
% end
% 
% for i=0:Th
%     pcount(i+1)=count(i+1)/x;%计算每个灰度值在总矩阵中所占的比例，存放在pcount中
%     dw=dw+i*pcount(i+1);%计算出图像总体的灰度均值
% end
% Th1=0;%初始化阈值从0开始遍历
% Thbest=0;%初始化最佳阈值为0
% dfc=0;
% dfcmax=0;
% while(Th1>=0 && Th1<=Th)%while循环找出最佳阈值
%     dp1=0;
%     dw1=0;
%     for i=0:Th1
%         dp1=dp1+pcount(i+1);%计算出小于Th阈值的比例
%         dw1=dw1+i*pcount(i+1);%算出小于阈值Th部分的灰度均值
%     end
%     if dp1>0%如果小于Th阈值的比例不为0
%         dw1=dw1/dp1;
%     end
%     dp2=0;
%     dw2=0;
%     for i=Th1+1:Th
%         dp2=dp2+pcount(i+1);%计算出大于Th阈值的比例
%         dw2=dw2+i*pcount(i+1);%算出大于阈值Th部分的灰度均值
%     end
%      if dp2>0
%         dw2=dw2/dp2;
%      end
%     dfc=dp1*(dw1-dw)^2+dp2*(dw2-dw)^2;%计算类间方差
%     if dfc>=dfcmax %去类间方差的最大值作为最佳阈值
%     dfcmax=dfc;
%     Thbest=Th1;
%     end
%     Th1=Th1+1;
% end
% T1=Thbest;
% T1
% 
% Th=157;
% count1=zeros(256,1);
% pcount1=zeros(256,1);
% for i=1:m
%     for j=1:n
%         pixe2=I2(i,j);
%         count1(pixe2+1)=count1(pixe2+1)+1; %计算每个灰度值的个数
%     end
% end
% dw=0;
% x=0;
% for i=1:m
%     for j=1:n
%         if(I2(i,j)>Th)
%             x=x+1;
%         end
%     end
% end
% for i=Th:255
%     pcount1(i+1)=count1(i+1)/x;%计算每个灰度值在总矩阵中所占的比例，存放在pcount中
%     dw=dw+i*pcount1(i+1);%计算出图像总体的灰度均值
% end
% Th2=Th;%初始化阈值从0开始遍历
% Thbest=0;%初始化最佳阈值为0
% dfc=0;
% dfcmax=0;
% while(Th2>=Th && Th2<=255)%while循环找出最佳阈值
%     dp1=0;
%     dw1=0;
%     for i=Th:Th2
%         dp1=dp1+pcount1(i+1);%计算出小于Th阈值的比例
%         dw1=dw1+i*pcount1(i+1);%算出小于阈值Th部分的灰度均值
%     end
%     if dp1>0%如果小于Th阈值的比例不为0
%         dw1=dw1/dp1;
%     end
%     dp2=0;
%     dw2=0;
%     for i=Th2+1:255
%         dp2=dp2+pcount1(i+1);%计算出大于Th阈值的比例
%         dw2=dw2+i*pcount1(i+1);%算出大于阈值Th部分的灰度均值
%     end
%      if dp2>0
%         dw2=dw2/dp2;
%      end
%     dfc=dp1*(dw1-dw)^2+dp2*(dw2-dw)^2;%计算类间方差
%     if dfc>=dfcmax %去类间方差的最大值作为最佳阈值
%     dfcmax=dfc;
%     Thbest=Th2;
%     end
%     Th2=Th2+1;
% end
% T2=Thbest;
% T2
% I3=I2;
% for i=1:m
%     for j=1:n
%         if (I2(i,j)>=0 && I2(i,j)<T1)
%             I3(i,j)=255;
%         else if(I2(i,j)>=T1 && I2(i,j)<Th)
%             I3(i,j)=170;
%              else if(I2(i,j)>=Th && I2(i,j)<T2)
%             I3(i,j)=85;
%             else if(I2(i,j)>=T2 && I2(i,j)<255)
%             I3(i,j)=0;
%                 end
%                  end
%             end           
%         end
%     end
% end
% 
% figure;
% imshow(I3),box off;%title('Ostu多阈值分割','fontsize',16);
% % %人工阈值选择法
I=I3;
[m,n]=size(I);
Image_RGYZ=I;
for i=1:m
    for j=1:n
        if(I(i,j)<255)
            Image_RGYZ(i,j)=0;       
        else
            Image_RGYZ(i,j)=255;
        end
    end
end
figure;imshow(Image_RGYZ),box off;%title('人工阈值分割')

% 筛选填充处理
% CC = bwconncomp(Image_RGYZ, 8);
% S = regionprops(CC, 'Area');
% L = labelmatrix(CC);
% BW3 = ismember(L, find([S.Area] >= 56));
% figure,imshow(BW3);box off;%title('裂缝图')
% SE=strel("rectangle",[2,5]);
% BW1=imclose(BW3,SE);
% figure,imshow(BW1);box off;
% SE1=strel("rectangle",[3,2]);
% BW5=imclose(BW1,SE1);
% figure,imshow(BW5);box off;
% CC = bwconncomp(~BW5, 4);
% S = regionprops(CC, 'Area');
% L = labelmatrix(CC);
% BW6 = ismember(L, find([S.Area] >= 100));
% figure,imshow(~BW6);box off;%title('裂缝图')

% 迭代法
% I=im2double(Image3);
% T0=0.01;
% T1=(min(I(:))+max(I(:)))/2;%选取最大和最小像素的中间值作为T1
% r1=find(I>T1);
% r2=find(I<=T1);
% T2=(mean(I(r1))+mean(I(r2)))/2;%新的阈值T2
% while abs(T2-T1)<T0
%     T1=T2;
%     r1=find(I>T1);
%     r2=find(I<=T1);
%     T2=(mean(I(r1))+mean(I(r2)))/2;
% end
% Image_DieDai=imbinarize(I,T2);
% figure;imshow(Image_DieDai),box off;%title('迭代阈值');

% I=imread('coin.png');
% J=rgb2gray(I);
% I=double(J);
% hv=fspecial('prewitt');
% hh=hv.';
% gv=abs(imfilter(I,hv,'replicate'));
% gh=abs(imfilter(I,hh,'replicate'));
% g=sqrt(gv.^2+gh.^2);
% df=bwdist(I);
% L=watershed(df);
% em=L==0;
% im=imextendedmax(I,20);
% g2=imimposemin(g,im|em);
% L2=watershed(g2);
% wr2=L2==0;
% [m,n]=size(wr2);
% f=zeros(m,n);
% figure;
% subplot(231),imshow(J),title('原图像');
% subplot(232),imshow(uint8(df*8)),title('原图像的距离变换');
% subplot(233),imshow(em),title('标记外部约束');
% subplot(234),imshow(im),title('标记内部约束');
% subplot(235),imshow(g2),title('由标记内外约束重构的梯度图');
% subplot(236),imshow(wr2),title('分割结果');

%% 最大类间方差发阈值分割
function T=Otsu(I1)
[m,n]=size(I1);
I1=double(I1);
count=zeros(256,1);
pcount=zeros(256,1);
for i=1:m
    for j=1:n
        pixel=I1(i,j);
        count(pixel+1)=count(pixel+1)+1; %计算每个灰度值的个数
    end
end
dw=0;
for i=0:255
    pcount(i+1)=count(i+1)/(m*n);%计算每个灰度值在总矩阵中所占的比例，存放在pcount中
    dw=dw+i*pcount(i+1);%计算出图像总体的灰度均值
end
Th=0;%初始化阈值从0开始遍历
Thbest=0;%初始化最佳阈值为0
dfc=0;
dfcmax=0;
while(Th>=0 && Th<=255)%while循环找出最佳阈值
    dp1=0;
    dw1=0;
    for i=0:Th
        dp1=dp1+pcount(i+1);%计算出小于Th阈值的比例
        dw1=dw1+i*pcount(i+1);%算出小于阈值Th部分的灰度均值
    end
    if dp1>0%如果小于Th阈值的比例不为0
        dw1=dw1/dp1;
    end
    dp2=0;
    dw2=0;
    for i=Th+1:255
        dp2=dp2+pcount(i+1);%计算出大于Th阈值的比例
        dw2=dw2+i*pcount(i+1);%算出大于阈值Th部分的灰度均值
    end
     if dp2>0
        dw2=dw2/dp2;
     end
    dfc=dp1*(dw1-dw)^2+dp2*(dw2-dw)^2;%计算类间方差
    if dfc>=dfcmax %去类间方差的最大值作为最佳阈值
    dfcmax=dfc;
    Thbest=Th;
    end
    Th=Th+1;
end
T=Thbest;
end

%% 最大类间方差发阈值分割（Otus）
function[optimal_threshold] = Maximum_between_class_variance(img)
    [row, col] = size(img);
    count_pixel = row * col;
    maximum = -1;
    for i=0:255
        N0 = sum(sum(img<i));
        N1 = count_pixel - N0;
        omega0 = N0 / count_pixel;
        omega1 = 1 - omega0;
        mu0 = sum(img(img<i)) / N0;
        mu1 = sum(img(img>=i)) / N1;
        g = omega0 * omega1 * (mu0 - mu1) ^ 2;
        if g > maximum
            maximum = g;
            optimal_threshold = i;
        end
    end
end


%% 自适应中值滤波adaptive_median_filter
function f = adaptive_median_filter (g, Smax) 
% 判断邻域是否合理
if (Smax <= 1) || (Smax/2 == round(Smax/2)) || (Smax ~= round(Smax)) 
    error ('SMAX must be an odd integer > 1.') 
end
% 
f = g; 
f(:) = 0;
% 标记是否已处理过
alreadyProcessed = false (size(g)); 
% 开始自适应滤波 
for k = 3:2:Smax 
    zmin = ordfilt2(g, 1, ones(k, k),'symmetric');
    zmax = ordfilt2(g, k * k, ones(k, k), 'symmetric'); 
    zmed = medfilt2(g, [k k], 'symmetric'); 
% 判断是否进入进程B    
    processUsingLevelB  = (zmed > zmin) & (zmax > zmed) & ~alreadyProcessed;
% 若g不是脉冲，保留原值
    zB = (g > zmin) & (zmax > g); 
    outputZxy = processUsingLevelB & zB; 
% 若是脉冲，用Zmed替换
    outputZmed = processUsingLevelB & ~zB; 
    f (outputZxy) = g(outputZxy); 
    f (outputZmed) = zmed(outputZmed);
% 已处理记录
    alreadyProcessed = alreadyProcessed | processUsingLevelB; 
% 是否退出
    if all (alreadyProcessed (:)) 
        break; 
    end 
end
% 大于窗口尺寸后，Zxy替换成Zmed输出
f (~alreadyProcessed) = zmed (~alreadyProcessed);
end