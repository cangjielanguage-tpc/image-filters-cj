/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package lena
class BrightnessFilter <: Filter {
    public override func apply(pixels: CommonImage, amount: Int64): CommonImage {
        let level = Int64(Float64(255) * (Float64(amount) / 100.0))
        var i = 0
        while (i < pixels.len) {
            pixels.data[i] = truncate(pixels.data[i] + level)
            pixels.data[i + 1] = truncate(pixels.data[i + 1] + level)
            pixels.data[i + 2] = truncate(pixels.data[i + 2] + level)
            i += 4
        }
        return pixels
    }
}