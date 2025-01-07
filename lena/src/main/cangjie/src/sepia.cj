/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package lena
import std.math.*

public class SepiaFilter <: Filter {
    public override func apply(pixels: CommonImage, amount: Int64): CommonImage {
        var i = 0
        while(i < pixels.data.size) {
            pixels.data[i] = truncate(0.3 * Float64(pixels.data[i]) + 0.59 * Float64(pixels.data[i + 1]) + 0.11 * Float64(pixels.data[i + 2]))
            pixels.data[i + 1] = pixels.data[i]
            pixels.data[i + 2] = pixels.data[i]
            pixels.data[i] += 40
            pixels.data[i + 1] += 20
            pixels.data[i + 2] -= 20
            if (pixels.data[i] > 255) {
                pixels.data[i] = 255
            }
            if (pixels.data[i + 1] > 255) {
                pixels.data[i + 1] = 255
            }
            if (pixels.data[i + 2] > 255) {
                pixels.data[i + 2] = 255
            }
            i += 4
        }
        return pixels
    }
}