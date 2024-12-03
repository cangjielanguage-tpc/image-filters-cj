/*
 * Copyright (c) Cangjie Library Team 2023-2023. All rights reserved.
 * Description:
 */

/**
 * @file The file declars the Contrast class.
 */
package lena

/**
 * The class is Contrast
 * @since 0.32.5
 */
import std.math

class ContrastFilter{
    public static func contrast(pixels: CommonImage, amount: Float64): CommonImage {
        let level = math.pow(amount / 100.0 + 1.0, 2.0)
        let data = pixels.data
        var r: Int64 = 0
        var g: Int64 = 0
        var b: Int64 = 0
        for (i in 0..data.size) {
            r = data[i]
            g = data[i + 1]
            b = data[i + 2]
            r = Int64(Float64(r) / 255.0)
            r = Int64(Float64(r) - 0.5)
            r = Int64(Float64(r) * level)
            r = Int64(Float64(r) + 0.5)
            r = Int64(Float64(r) * 255.0)
            g = Int64(Float64(g) / 255.0)
            g = Int64(Float64(g) - 0.5)
            g = Int64(Float64(g) * level)
            g = Int64(Float64(g) + 0.5)
            g = Int64(Float64(g) * 255.0)
            b = Int64(Float64(b) / 255.0)
            b = Int64(Float64(b) - 0.5)
            b = Int64(Float64(b) * level)
            b = Int64(Float64(b) + 0.5)
            b = Int64(Float64(b) * 255.0)
            if (r < 0) {
                r = 0
            } else if (r > 255) {
                r = 255
            }
            if (g < 0) {
                g = 0
            } else if (g > 255) {
                g = 255
            }
            if (b < 0) {
                b = 0
            } else if (b > 255) {
                b = 255
            }
            data[i] = r
            data[i + 1] = g
            data[i + 2] = b
        }
        return pixels
    }
}