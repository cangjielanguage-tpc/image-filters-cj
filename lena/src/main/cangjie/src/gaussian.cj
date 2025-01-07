/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package lena

class GaussianFilter <: Filter {
    public override func apply(pixels: CommonImage, amount: Int64): CommonImage {
        let divider = 16.0
        let oper: Array<Float64> = [1.0 / divider, 2.0 / divider, 1.0 / divider, 2.0 / divider, 4.0 / divider, 2.0 / divider, 1.0 / divider, 2.0 / divider, 1.0 / divider]
        return convolution(pixels, oper)
    }
}