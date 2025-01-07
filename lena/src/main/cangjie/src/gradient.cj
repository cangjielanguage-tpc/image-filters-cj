/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package lena

import std.math.*

func gradient(deltaX: CommonImage, deltaY: CommonImage): (Array<Int64>, Array<Float64>) {
    let srcX = deltaX.data
    let canvasWidth = deltaX.getWidth()
    let canvasHeight = deltaX.getHeight()
    let srcY = deltaY.data
    let outputData = Array<Int64>(srcX.size) { _ => 0 }
    let outputDataDir = Array<Float64>(srcX.size) { _ => 0.0 }
    var y = 0
    while (y < canvasHeight) {
        var x = 0
        while (x < canvasWidth) {
            let dstOff = (y * canvasWidth + x) * 4
            outputData[dstOff] = Int64(sqrt(pow(Float64(srcX[dstOff]), 2) + pow(Float64(srcY[dstOff]), 2)))
            outputData[dstOff + 1] = Int64(sqrt(pow(Float64(srcX[dstOff + 1]), 2) + pow(Float64(srcY[dstOff + 1]), 2)))
            outputData[dstOff + 2] = Int64(sqrt(pow(Float64(srcX[dstOff + 2]), 2) + pow(Float64(srcY[dstOff + 2]), 2)))
            outputData[dstOff + 3] = 255
            outputDataDir[dstOff] = atan2(Float64(srcY[dstOff]), Float64(srcX[dstOff]))
            outputDataDir[dstOff + 1] = atan2(Float64(srcY[dstOff + 1]), Float64(srcX[dstOff + 1]))
            outputDataDir[dstOff + 2] = atan2(Float64(srcY[dstOff + 2]), Float64(srcX[dstOff + 2]))
            outputDataDir[dstOff + 3] = 255.0
            x++
        }
        y++
    }
    let result = ( outputData, outputDataDir )
    return result
}