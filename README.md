# MATLAB 深度网络设计器示例

用 28 × 28 单通道图像搭建一个小型分类网络。示例只需 MATLAB 和支持 `dlnetwork` 的 Deep Learning Toolbox，无需下载数据或预训练权重。

在 MATLAB 中把当前文件夹切换到本仓库，运行

```matlab
net = exampleNetwork();
deepNetworkDesigner(net)
```

默认输出 10 个类别。调用 `exampleNetwork(2)` 可改成二分类。输入应为已缩放的单精度图像，网络不再做额外归一化。全局平均池化把 8 张特征图压缩为 8 个数，再交给全连接层。网络尚未训练，输出不能用作实际分类结果。

运行 `testExampleNetwork` 可在不打开图形界面的情况下检查两种类别数、批次大小和概率和。若设计器无法启动，可先用 `which deepNetworkDesigner` 检查工具箱路径，并参阅 [MathWorks 的 Deep Network Designer 文档](https://www.mathworks.com/help/deeplearning/ref/deepnetworkdesigner-app.html)。
