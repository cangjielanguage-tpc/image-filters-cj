/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package lena

class BlueFilter <: Filter {
    public override func apply(pixels: CommonImage, amount: Int64): CommonImage {
        var i = 0
        while (i < pixels.len) {
            pixels.data[i] = 0
            pixels.data[i + 1] = 0
            i += pixels.channel
        }
        return pixels
    }
}
