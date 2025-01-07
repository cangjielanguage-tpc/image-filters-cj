/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package lena

class GammaFilter <: Filter {
    public override func apply(pixels: CommonImage, amount: Int64): CommonImage {
        let k_gamma = 1.3
        var table = Array<Int64>(256) { idx => truncate((Float64(idx) / 255.0) ** k_gamma * 255.0) };
        var i = 0
        while (i < pixels.data.size) {
            pixels.data[i] = table[pixels.data[i]]
            pixels.data[i + 1] = table[pixels.data[i + 1]]
            pixels.data[i + 2] = table[pixels.data[i + 2]]
            i += 4
        }
        return pixels
    }
}