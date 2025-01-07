/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package lena

class SaturationFilter <: Filter {
    public override func apply(pixels: CommonImage, amount: Int64): CommonImage {
        let level = 2.9
        let RW = 0.3086
        let RG = 0.6084
        let RB = 0.082
        let RW0 = (1.0 - level) * RW + level
        let RW1 = (1.0 - level) * RW
        let RW2 = (1.0 - level) * RW
        let RG0 = (1.0 - level) * RG
        let RG1 = (1.0 - level) * RG + level
        let RG2 = (1.0 - level) * RG
        let RB0 = (1.0 - level) * RB
        let RB1 = (1.0 - level) * RB
        let RB2 = (1.0 - level) * RB + level
        var i = 0
        while (i < pixels.data.size) {
            pixels.data[i] = truncate(RW0 * Float64(pixels.data[i]) + RW1 * Float64(pixels.data[i + 1]) + RW2 * Float64(pixels.data[i + 2]))
            pixels.data[i + 1] = truncate(RW0 * Float64(pixels.data[i]) + RW1 * Float64(pixels.data[i + 1]) + RW2 * Float64(pixels.data[i + 2]))
            pixels.data[i + 2] = truncate(RW0 * Float64(pixels.data[i]) + RW1 * Float64(pixels.data[i + 1]) + RW2 * Float64(pixels.data[i + 2]))
            i += 4
        }
        return pixels
    }
}
