/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package lena

class SobelHorizontalFilter <: Filter {
    public override func apply(pixels: CommonImage, amount: Int64): CommonImage {
        let divider = 4.0
        let oper = [1.0 / divider, 2.0 / divider, 1.0 / divider, 0.0, 0.0, 0.0, -1.0 / divider, -2.0 / divider, -1.0 / divider]
        var temppixels = pixels
        temppixels = convolution(temppixels, oper)
        return temppixels
    }
}