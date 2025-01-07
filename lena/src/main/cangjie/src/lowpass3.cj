/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package lena

class Lowpass3Filter <: Filter {
    public override func apply(pixels: CommonImage, amount: Int64): CommonImage {
        let k = 1.0 / Float64(9)
        let oper = [k, k, k, k, k, k, k, k, k]
        return convolution(pixels, oper)
    }
}