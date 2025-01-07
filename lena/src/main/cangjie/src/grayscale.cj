/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package lena

class GrayscaleFilter <: Filter {
    public override func apply(pixels: CommonImage, amount: Int64): CommonImage {
        var i = 0
        while (i < pixels.data.size) {
            let r = pixels.data[i]
            let g = pixels.data[i + 1]
            let b = pixels.data[i + 2]
            let gray = truncate(Int64(Float64(0.2126 * Float64(r)) + 0.7152 * Float64(g) + 0.0722 * Float64(b)))
            pixels.data[i] = gray
            pixels.data[i + 1] = gray
            pixels.data[i + 2] = gray
            i += 4
        }
        return pixels
    }
}