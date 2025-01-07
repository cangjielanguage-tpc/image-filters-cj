/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package lena

import std.collection.ArrayList

class CannyFilter <: Filter {
    public override func apply(pixels: CommonImage, amount: Int64): CommonImage {
        var temppixels = pixels
        temppixels = BigGaussianFilter().apply(temppixels, 0)
        let deltaX = SobelHorizontalFilter().apply(temppixels, 0)
        let deltaY = SobelVerticalFilter().apply(temppixels, 0)
        let r = gradient(deltaX, deltaY)
        let lp = LaplacianFilter().apply(temppixels, amount)
        temppixels = NonMaximumSuppression.nonMaximumSuppression(lp, r[1])
        temppixels = ThresholdingFilter().apply(temppixels, 8)
        return temppixels
    }
}
