/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package lena

import std.math

func convolution(pixels: CommonImage, kernel: Array<Float64>): CommonImage {
    let side = Int64(math.round(math.sqrt(Float64(kernel.size))))
    let halfSide = side / 2
    let src = pixels.data
    let canvasWidth = pixels.getWidth()
    let canvasHeight = pixels.getHeight()
    var y = 0
    var outputData = CommonImage(canvasWidth, canvasHeight)
    while (y < canvasHeight) {
        var x = 0
        while (x < canvasWidth) {
            let dstOff = (y * canvasWidth + x) * 4
            var sumReds = 0.0
            var sumGreens = 0.0
            var sumBlues = 0.0
            var kernelY = 0
            while (kernelY < side) {
                var kernelX = 0
                while (kernelX < side) {
                    let currentKernelY = y + kernelY - halfSide
                    let currentKernelX = x + kernelX - halfSide
                    if (currentKernelY >= 0 && currentKernelY < canvasHeight && currentKernelX >= 0 && currentKernelX < canvasWidth) {
                        let offset = (currentKernelY * canvasWidth + currentKernelX) * 4
                        let weight = kernel[kernelY * side + kernelX]
                        sumReds += Float64(src[offset] & 255) * weight
                        sumGreens += Float64(src[offset + 1] & 255) * weight
                        sumBlues += Float64(src[offset + 2] & 255) * weight
                    }
                    kernelX++
                }
                kernelY++
            }
            outputData.data[dstOff] = truncate(Int64(sumReds))
            outputData.data[dstOff + 1] = truncate(Int64(sumGreens))
            outputData.data[dstOff + 2] = truncate(Int64(sumBlues))
            outputData.data[dstOff + 3] = 255
            x++
        }
        y++
    }
    return outputData
}
