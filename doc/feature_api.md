# Lena图像处理库

## 支持接口

### applyFilter

对 PixelMap 直接应用指定滤镜，返回处理后的新 PixelMap。<br>

```cangjie
public func applyFilter(image: PixelMap, filterType: FilterType): PixelMap
```
##### 参数：

`image`: PixelMap类型，需要处理的图像。<br>
`filterType`: FilterType枚举类型，指定应用的滤镜类型。<br>
##### 返回值：

处理好的PixelMap，RGBA_8888 格式 <br>


### filterImage

在Canvas上下文中绘制并应用滤镜（结果直接绘制到画布，无返回值）。<br>

```cangjie
public func filterImage(ctx: CanvasRenderingContext2D, filterType: FilterType, image: PixelMap): Unit
```
##### 参数：

`ctx`: CanvasRenderingContext2D类型，绘图上下文。<br>
`filterType`: FilterType枚举类型，指定应用的滤镜类型。<br>
`image`: PixelMap类型，需要处理的图像。<br>
##### 返回值：

无（Unit），滤镜结果绘制到 ctx 对应的画布。<br>


### printCanvas

把 PixelMap 原样绘制到画布，用于去除滤镜后重绘。<br>

```cangjie
public func printCanvas(ctx: CanvasRenderingContext2D, image: PixelMap): Unit
```


### redrawCanvas

从画布的指定区域取回像素，应用滤镜后重新绘制回画布（无返回值）。<br>

```cangjie
public func redrawCanvas(ctx: CanvasRenderingContext2D, filterType: FilterType, width: Int64, height: Int64): Unit
```
##### 参数：

`ctx`: CanvasRenderingContext2D类型，绘图上下文。<br>
`filterType`: FilterType枚举类型，指定应用的滤镜类型。<br>
`width`: Int64类型，取回并重绘的区域宽度。<br>
`height`: Int64类型，取回并重绘的区域高度。<br>

### 支持的FilterType
```cangjie
public enum FilterType <: ToString {
    // 反色滤波
    | Invert
    // 对比度滤波
    | Contrast(Int64)
    // 镜像滤波
    | Mirror
    // 红色滤波
    | Red
    // 绿色滤波
    | Green
    // 蓝色滤波
    | Blue
    // 亮度滤波
    | Brightness(Int64)
    // 深褐色滤波
    | Sepia
    // 饱和度滤波
    | Saturation
    // 阈值滤波
    | Thresholding(Int64)
    // 灰度滤波
    | Grayscale
    // 噪点滤波
    | Noise(Int64)
    // Gamma
    | Gamma
    // Roberts 滤波
    | Roberts
    // 低通3x3滤波
    | Lowpass3
    // 低通5x5滤波
    | Lowpass5
    // 高通滤波
    | Highpass
    // Laplacian 滤波
    | Laplacian
    // Prewitt 垂直滤波
    | PrewittVertical
    // Prewitt 水平滤波
    | PrewittHorizontal
    // 锐化滤波
    | Sharpen
    // Sobel 垂直滤波
    | SobelVertical
    // Sobel 水平滤波
    | SobelHorizontal
    // 高斯滤波
    | Gaussian
    // 大高斯滤波
    | BigGaussian
    // Canny 边缘检测滤波
    | Canny
}
```
