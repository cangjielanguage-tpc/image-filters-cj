/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package lena
import std.unittest.mock.NoneMatcher
import ohos.image.PixelMap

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

    /**
     * 获取toString
     *
     * @return toString
     */
    public override func toString(): String {
        match (this) {
            case Invert => "Invert"
            case Contrast(contrast) => "Contrast"
            case Mirror => "Mirror"
            case Red => "Red"
            case Green => "Green"
            case Blue => "Blue"
            case Brightness(brightness) => "Brightness"
            case Sepia => "Sepia"
            case Saturation => "Saturation"
            case Thresholding(thresholding) => "Thresholding"
            case Grayscale => "Grayscale"
            case Noise(noise) => "Noise"
            case Gamma => "Gamma"
            case Roberts => "Roberts"
            case Lowpass3 => "Lowpass3"
            case Lowpass5 => "Lowpass5"
            case Highpass => "Highpass"
            case Laplacian => "Laplacian"
            case PrewittVertical => "PrewittVertical"
            case PrewittHorizontal => "PrewittHorizontal"
            case Sharpen => "Sharpen"
            case SobelVertical => "SobelVertical"
            case SobelHorizontal => "SobelHorizontal"
            case Gaussian => "Gaussian"
            case BigGaussian => "BigGaussian"
            case Canny => "Canny"
        }
    }
}

public func applyFilter(image: PixelMap, filterType: FilterType) {
    var filter: Filter
    var amount: Int64
    (filter, amount) = getFilter(filterType)
    return filter.apply(image, amount)
}

func getFilter(filterType: FilterType): (Filter, Int64) {
    var filter: Filter
    var amount: Int64
    (filter, amount) = match(filterType) {
        case FilterType.Invert => (InvertFilter(), 0)
        case FilterType.Contrast(contrast) => (ContrastFilter(), contrast)
        case FilterType.Mirror => (MirrorFilter(), 0)
        case FilterType.Red => (RedFilter(), 0)
        case FilterType.Green => (GreenFilter(), 0)
        case FilterType.Blue => (BlueFilter(), 0)
        case FilterType.Brightness(brightness) => (BrightnessFilter(), brightness)
        case FilterType.Sepia => (SepiaFilter(), 0)
        case FilterType.Saturation => (SaturationFilter(), 0)
        case FilterType.Thresholding(thresholding) => (ThresholdingFilter(), thresholding)
        case FilterType.Grayscale => (GrayscaleFilter(), 0)
        case FilterType.Noise(noise) => (NoiseFilter(), noise)
        case FilterType.Gamma => (GammaFilter(), 0)
        case FilterType.Roberts => (RobertsFilter(), 0)
        case FilterType.Lowpass3 => (Lowpass3Filter(), 0)
        case FilterType.Lowpass5 => (Lowpass5Filter(), 0)
        case FilterType.Highpass => (HighpassFilter(), 0)
        case FilterType.Laplacian => (LaplacianFilter(), 0)
        case FilterType.PrewittVertical => (PrewittVerticalFilter(), 0)
        case FilterType.PrewittHorizontal => (PrewittHorizontalFilter(), 0)
        case FilterType.Sharpen => (SharpenFilter(), 0)
        case FilterType.SobelVertical => (SobelVerticalFilter(), 0)
        case FilterType.SobelHorizontal => (SobelHorizontalFilter(), 0)
        case FilterType.Gaussian => (GaussianFilter(), 0)
        case FilterType.BigGaussian => (BigGaussianFilter(), 0)
        case FilterType.Canny => (CannyFilter(), 0)
    }
    return (filter, amount)
}
