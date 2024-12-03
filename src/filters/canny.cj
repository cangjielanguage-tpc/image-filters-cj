package lena

import std.collection.ArrayList

class CannyFilter{
    public static func canny(pixels: CommonImage): CommonImage {
        var temppixels = pixels
        temppixels = BigGaussianFilter.bigGaussian(temppixels)
        let deltaX = SobelHorizontalFilter.sobelHorizontal(temppixels)
        let deltaY = SobelVerticalFilter.sobelVertical(temppixels)
        let r = gradient(deltaX, deltaY)
        let lp = LaplacianFilter.laplacian(temppixels)
        temppixels = NonMaximumSuppression.nonMaximumSuppression(lp, r[1])
        temppixels = ThresholdingFilter.thresholding(temppixels, 8)
        return temppixels
    }
}
