/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package lena

class Lowpass5Filter <: Filter {
    public override func apply(pixels: CommonImage, amount: Int64): CommonImage {
        let k = 1.0 / 25.0
        let oper = Array<Float64>(25) { _ => k }
        return convolution(pixels, oper)
    }
}