/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package lena
class RedFilter <: Filter {
    public override func apply(pixels: CommonImage, amount: Int64): CommonImage {
        let d = pixels.data
        var i = 0
        while (i < d.size) {
            d[i + 1] = 0
            d[i + 2] = 0
            i += 4
        }
        return pixels
    }
}

