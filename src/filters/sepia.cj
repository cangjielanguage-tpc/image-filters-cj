/*
 * Copyright (c) Cangjie Library Team 2023-2023. All rights reserved.
 */

/**
 * @file
 * SepiaFilter
 */
package lena
import std.math.*
public class SepiaFilter {
    public init() { }
    public static func sepia(pixels: CommonImage): CommonImage {
    for (i in 0..pixels.data.size) {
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
    }
    return pixels
    }
}