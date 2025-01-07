/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package lena

class HighpassFilter <: Filter {
    public override func apply(pixels: CommonImage, amount: Int64): CommonImage {
        let oper: Array<Float64> = [-1.0, -1.0, -1.0, -1.0, 8.0, -1.0, -1.0, -1.0, -1.0]
        return convolution(pixels, oper)
    }
}