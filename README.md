<div align="center">
<h1>image-filters-cj</h1>
</div>


<p align="center">
<img alt="" src="https://img.shields.io/badge/release-v2.0.0-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/build-pass-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/cjc-v1.1.3-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/project-open-brightgreen" style="display: inline-block;" />
</p>

## 介绍

image-filters-cj 是图像处理库 [lena.js](https://github.com/davidsonfellipe/lena.js) 的 Cangjie 移植版本，用于对图片添加滤波器。
### 效果展示

![效果展示1](./doc/image/lena4.gif )


![效果展示1](./doc/image/lena1.gif )


![效果展示1](./doc/image/lena2.gif )


![效果展示1](./doc/image/lena3.gif )

### 特性

支持的Filters：
- 反色滤镜 | Invert
- 对比度滤镜 | Contrast
- 镜像滤镜 | Mirror
- 红色滤镜 | Red
- 绿色滤镜 | Green
- 蓝色滤镜 | Blue
- 亮度滤镜 | Brightness
- 深褐色滤镜 | Sepia
- 饱和度滤镜 | Saturation
- 阈值滤镜 | Thresholding
- 灰度滤镜 | Grayscale
- 噪点滤镜 | Noise
- Gamma滤镜 | Gamma
- Roberts滤镜 | Roberts
- 低通3x3滤镜 | Lowpass3
- 低通5x5滤镜 | Lowpass5
- 高通滤镜 | Highpass
- Laplacian滤镜 | Laplacian
- Prewitt垂直滤镜 | PrewittVertical
- Prewitt水平滤镜 | PrewittHorizontal
- 锐化滤镜 | Sharpen
- Sobel垂直滤镜 | SobelVertical
- Sobel水平滤镜 | SobelHorizontal
- 高斯滤镜 | Gaussian
- 大高斯滤镜 | BigGaussian
- Canny边缘检测滤镜 | Canny

支持多种Filters叠加


## 软件架构

### 源码目录

```shell
├─AppScope
├─doc
├─entry
│  ├─cjpm.toml
│  └─src
│      └─main
│          ├─cangjie
│          └─resources
├─lena
│  ├─cjpm.toml
│  └─src
│      └─main
│          ├─cangjie
│          └─resources
└─hvigor

```

- `AppScope` 全局资源存放目录和应用全局信息配置目录
- `doc` API文档和使用手册存放目录
- `entry` 工程模块 - 编译生成一个HAP
- `entry cjpm.toml` entry 模块的仓颉工程配置（6.1.1 默认放在模块根目录）
- `entry src` APP代码目录
- `entry src main` APP项目目录
- `entry src main cangjie` 仓颉代码目录（对应 cjpm.toml 中的 src-dir）
- `entry src main resources` 资源文件目录
- `lena` 工程模块 - 编译生成一个har包
- `lena cjpm.toml` lena 模块的仓颉工程配置（6.1.1 默认放在模块根目录）
- `lena src` 模块代码目录
- `lena src main` 模块项目目录
- `lena src main cangjie` 仓颉代码目录（对应 cjpm.toml 中的 src-dir）
- `lena src main resources` 资源文件目录
- `hvigor` 构建工具目录

### 接口说明

主要类和函数接口说明详见 [API](doc/feature_api.md)

## 使用说明

### 编译构建

1. 通过module引入
    1. 克隆下载项目
    2. 将library模块拷贝到应用项目下
    3. 修改自身应用 entry 下的 oh-package.json5 文件，在 dependencies 字段添加 "lena": "file:../lena"
       ```json
       {
          "name": "entry",
          "version": "1.0.0",
          "description": "Please describe the basic information.",
          "main": "",
          "author": "",
          "license": "",
         "dependencies": {
             "lena": "file:../lena"
         }
       }
       ```
    4. 修改自身应用 entry 下的 cjpm.toml 文件（6.1.1 默认位于模块根目录，即 `entry/cjpm.toml`），在 [dependencies] 字段下添加
        ``` toml
        [dependencies.lena]
          path = "../lena"
        ```
       toml变为
        ``` toml
        [dependencies]
          [dependencies.lena]
            path = "../lena"
        ```
    5. 在项目中使用 import lena.* 引用该项目
       ```cangjie
       import lena.*
       ```

### 功能示例
lena 对外提供 4 个接口，`rawImg` 为应用自行取得的 `PixelMap`（本仓库 DEMO 通过 entry 内的 `PixelMapUtils.createPixelMap` 从媒体资源载入）：

```cangjie
import lena.*
import ohos.image.PixelMap

// 1. 直接对 PixelMap 应用滤镜，返回处理后的新 PixelMap
let filtered: PixelMap = applyFilter(rawImg, FilterType.Contrast(50))

// 2. 在 Canvas 上下文中应用滤镜并绘制到画布（无返回值）
filterImage(context, FilterType.Sepia, rawImg)

// 3. 从画布指定区域取回像素、应用滤镜后重新绘制回画布
redrawCanvas(context, FilterType.Grayscale, imgWidth, imgHeight)

// 4. 把 PixelMap 原样绘制到画布，用于展示原图
printCanvas(context, rawImg)
```

在 Cangjie UI 页面中的典型用法：

```cangjie
@Entry
@Component
class EntryView {
    @State var rawImg: ?PixelMap = Option<PixelMap>.None
    @State var imgWidth: Int64 = 0
    @State var imgHeight: Int64 = 0

    var settings: RenderingContextSettings = RenderingContextSettings(antialias: true)
    var context: CanvasRenderingContext2D = CanvasRenderingContext2D(this.settings)

    protected override func aboutToAppear() {
        resetImage()
    }

    func resetImage() {
        // PixelMapUtils / getGlobalAbilityContext 为 DEMO 内的辅助实现，不由 lena 导出
        let (pixelMap, width, height) = PixelMapUtils.createPixelMap(@r(app.media.lena), getGlobalAbilityContext())
        this.rawImg = pixelMap
        this.imgWidth = width
        this.imgHeight = height
    }
    
    func build() {
        Column {
            Button("Apply").onClick({evt =>
                this.rawImg = applyFilter(this.rawImg.getOrThrow(), FilterType.Contrast(50))
                this.context.drawImage(this.rawImg.getOrThrow(), 0, 0, imgWidth, imgHeight, 0, 0, imgWidth, imgHeight)
            })
            Button("Remove Filter").onClick({evt =>
                resetImage()
                this.context.drawImage(this.rawImg.getOrThrow(), 0, 0, imgWidth, imgHeight, 0, 0, imgWidth, imgHeight)
            })
            Row {
                Canvas(this.context).onReady({ =>
                    this.context.drawImage(this.rawImg.getOrThrow(), 0, 0, imgWidth, imgHeight, 0, 0, imgWidth, imgHeight)
                })
            }
        }
    }
}
```
仅演示API使用，详细例子可参考[DEMO](./entry/src/main/cangjie/index.cj)。

## 约束与限制

在下述版本验证通过：

    DevEco Studio 6.1.1 Release(6.1.1.280)

## 开源协议

本项目基于 [MIT License](https://gitcode.com/Cangjie-TPC/image-filters-cj/blob/develop/LISCENCE)。

## 参与贡献

欢迎给我们提交PR，欢迎给我们提交Issue，欢迎参与任何形式的贡献。

