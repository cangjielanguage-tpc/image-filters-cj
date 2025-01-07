/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package lena

class SharpenFilter <: Filter {
    public override func apply(pixels: CommonImage, amount: Int64): CommonImage {
        let oper = [0.0, -0.2, 0.0, -0.2, 1.8, -0.2, 0.0, -0.2, 0.0]
        return convolution(pixels, oper)
    }
}