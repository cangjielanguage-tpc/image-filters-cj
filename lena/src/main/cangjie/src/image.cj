/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package lena
import ohos.component.*
import ohos.image.PixelMap
import ohos.image.createPixelMap
import ohos.image.InitializationOptions
import ohos.image.Size

public class CommonImage {
    public var height: Int64 = 0
    public var width: Int64 = 0
    public let channel: Int64 = 4
    public var len: Int64 = 0
    public var data: Array<Int64> = Array<Int64>() // RGBA_8888

    public init() {}

    public init(width: Int64, height: Int64) {
        this.width = width
        this.height = height
        this.len = Int64(this.width * this.height * this.channel)
        this.data = Array<Int64>(this.len, item: 0)
    }

//    public init(width: Int64, height: Int64, data: Array<UInt8>) {
//        this.width = width
//        this.height = height
//        this.len = Int64(this.width * this.height * this.channel)
//        this.data = data
//    }

    public init(pixelMap: PixelMap) {
        let imageInfo = pixelMap.getImageInfo()
        this.width = Int64(imageInfo.size.width)
        this.height = Int64(imageInfo.size.height)
        this.len = Int64(this.width * this.height * this.channel)
        this.data = Array<Int64>(this.len, item: 0)
        var colors = Array<UInt8>(this.len, {i => UInt8(0)})
        pixelMap.readPixelsToBuffer(colors)
        var i = 0
        while (i < this.len) {
            this.data[i] = Int64(colors[i])
            this.data[i + 1] = Int64(colors[i + 1])
            this.data[i + 1] = Int64(colors[i + 2])
            this.data[i + 1] = Int64(colors[i + 3])
            i += 4
        }
    }

    public func getHeight(): Int64 {
        return height
    }

    public func getWidth(): Int64 {
        return width
    }

    public func toImagePixelMap(): PixelMap {
        var color : Array<UInt8> = Array<UInt8>(this.len, {i => UInt8(0)})
        for (i in 0..this.len) {color[i] = UInt8(truncate(this.data[i]))}
        let opts = InitializationOptions(editable: true, pixelFormat: RGBA_8888,
            size: Size(height: Int32(this.height), width: Int32(this.width)))

        return createPixelMap(color, opts)
    }
}

