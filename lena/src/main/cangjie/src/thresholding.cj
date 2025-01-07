/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package lena

class ThresholdingFilter <: Filter {
    public override func apply(pixels: CommonImage, amount: Int64): CommonImage {
        var tempa = amount
        if (tempa == 0) {
            tempa = 128
        }
        var i = 0
        while (i < Int64(pixels.data.size)) {
            let r = pixels.data[Int64(i)]
            let g = pixels.data[Int64(i + 1)]
            let b = pixels.data[Int64(i + 2)]
            let v = 0.2126 * Float64(r) + 0.7152 * Float64(g) + 0.0722 * Float64(b)
            let value = (if (v > Float64(tempa)) { 255 } else { 0 })
            pixels.data[Int64(i)] = value
            pixels.data[Int64(i + 1)] = value
            pixels.data[Int64(i + 2)] = value
            i += 4
        }
        return pixels
    }
}