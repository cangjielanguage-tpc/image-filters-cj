/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package lena

import std.math
class NonMaximumSuppression {
    public static func nonMaximumSuppression(pixels: CommonImage, direction: Array<Float64>): CommonImage {
        let side = Int64(math.round(math.sqrt(25.0)))
        let halfSide = side / 2
        let src = pixels.data
        let canvasWidth = pixels.getWidth()
        let canvasHeight = pixels.getHeight()
        let outputData = CommonImage()
        var y = 0
        while (y < canvasHeight) {
            var x = 0
            while (x < canvasWidth) {
                let dstOff = (y * canvasWidth + x) * 4
                var maxReds = src[dstOff] & 255
                var maxGreens = src[dstOff + 1] & 255
                var maxBlues = src[dstOff + 2] & 255
                var kernelY = 0
                while (kernelY < side) {
                    var kernelX = 0
                    while (kernelX < side) {
                        let currentKernelY = y + kernelY - halfSide
                        let currentKernelX = x + kernelX - halfSide
                        if (currentKernelY >= 0 && currentKernelY < canvasHeight && currentKernelX >= 0 && currentKernelX < canvasWidth) {
                            let offset = (currentKernelY * canvasWidth + currentKernelX) * 4
                            let currentKernelAngle = atan2(Float64(currentKernelY - y), Float64(currentKernelX - x))
                            maxReds = if (Float64(src[offset]) * math.abs(math.cos(direction[dstOff] - currentKernelAngle)) > Float64(maxReds)) { 0 } else { maxReds }
                            maxGreens = if (Float64(src[offset + 1]) * math.abs(math.cos(direction[dstOff + 1] - currentKernelAngle)) > Float64(maxGreens)) { 0 } else { maxGreens }
                            maxBlues = if (Float64(src[offset + 2]) * math.abs(math.cos(direction[dstOff + 2] - currentKernelAngle)) > Float64(maxBlues)) { 0 } else { maxBlues }
                        }
                        kernelX++
                    }
                    kernelY++
                }
                outputData.data[dstOff] = truncate(Int64(maxReds * 2))
                outputData.data[dstOff + 1] = truncate(Int64(maxGreens * 2))
                outputData.data[dstOff + 2] = truncate(Int64(maxBlues * 2))
                outputData.data[dstOff + 3] = 255
                x++
            }
            y++
        }
        return outputData
    }
}
