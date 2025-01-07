/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package lena

class MirrorFilter <: Filter {
    public override func apply(pixels: CommonImage, amount: Int64): CommonImage {
        var tmp = [0, 0, 0, 0]
        let width = pixels.width * 4
        var h = 0
        while (h < pixels.height) {
            let offset = h * width
            let middle = pixels.width / 2
            var w = 0
            while (w < middle) {
                let pos = w * 4
                let pxl = pos + offset
                let lastPxl = width - pos - 4 + offset
                tmp[0] = pixels.data[pxl]
                tmp[1] = pixels.data[pxl + 1]
                tmp[2] = pixels.data[pxl + 2]
                tmp[3] = pixels.data[pxl + 3]
                pixels.data[pxl] = pixels.data[lastPxl]
                pixels.data[pxl + 1] = pixels.data[lastPxl + 1]
                pixels.data[pxl + 2] = pixels.data[lastPxl + 2]
                pixels.data[pxl + 3] = pixels.data[lastPxl + 3]
                pixels.data[lastPxl] = tmp[0]
                pixels.data[lastPxl + 1] = tmp[1]
                pixels.data[lastPxl + 2] = tmp[2]
                pixels.data[lastPxl + 3] = tmp[3]
                w++
            }
            h++
        }
        return pixels
    }
}