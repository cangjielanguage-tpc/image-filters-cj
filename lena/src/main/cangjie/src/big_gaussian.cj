/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package lena

class BigGaussianFilter <: Filter {
    public override func apply(pixels: CommonImage, amount: Int64): CommonImage {
        let divider = 159.0
        let oper: Array<Float64> = [2.0 / divider, 4.0 / divider, 5.0 / divider, 4.0 / divider, 2.0 / divider, 4.0 / divider, 9.0 / divider, 12.0 / divider, 9.0 / divider, 4.0 / divider, 5.0 / divider, 12.0 / divider, 15.0 / divider, 12.0 / divider, 5.0 / divider, 4.0 / divider, 9.0 / divider, 12.0 / divider, 9.0 / divider, 4.0 / divider, 2.0 / divider, 4.0 / divider, 5.0 / divider, 4.0 / divider, 2.0 / divider]
        return convolution(pixels, oper)
    }
}