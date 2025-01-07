/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package lena

import std.random.Random

class NoiseFilter <: Filter {
    public override func apply(pixels: CommonImage, amount: Int64): CommonImage {
        let level = Float64(amount) * 255.0 * 0.1
        let random = Random()
        var i = 0
        while (i < pixels.len) {
            let randomValue = Int64((0.5 - random.nextFloat64()) * level)
            pixels.data[i] = truncate(Int64(pixels.data[i]) + randomValue)
            pixels.data[i + 1] = truncate(Int64(pixels.data[i + 1]) + randomValue)
            pixels.data[i + 2] = truncate(Int64(pixels.data[i + 2]) + randomValue)
            i += 4
        }
        return pixels
    }
}