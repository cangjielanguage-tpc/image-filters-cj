/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package lena

class PrewittHorizontalFilter <: Filter {
    public override func apply(pixels: CommonImage, amount: Int64): CommonImage {
        let divider = 3.0
        let oper: Array<Float64> = [1.0 / divider, 1.0 / divider, 1.0 / divider, 0.0, 0.0, 0.0, -1.0 / divider, -1.0 / divider, -1.0 / divider]
        return convolution(pixels, oper)
    }
}

