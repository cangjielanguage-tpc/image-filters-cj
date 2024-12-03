package lena

public class CommonImage {
    public var height: Int64 = 0
    public var width: Int64 = 0
    public var channel: Int64 = 4
    public var len: Int64 = 0
    public var data: Array<Int64> = Array<Int64>()

    public init() {}

    public init(width: Int64, height: Int64) {
        this.width = width
        this.height = height
        this.channel = 4
        this.len = Int64(this.width * this.height * 4)
        this.data = Array<Int64>(this.len, item: 0)
    }

    public init(width: Int64, height: Int64, data: Array<Int64>) {
        this.width = width
        this.height = height
        this.channel = 4
        this.len = Int64(this.width * this.height * this.channel)
        this.data = data
    }

    public func getHeight(): Int64 {
        return height
    }

    public func getWidth(): Int64 {
        return width
    }
}


/* 以下代码均为MOCK */
public class ImageElement {
    public var height: Int64 = 0
    public var width: Int64 = 0
    public var data: Array<Int64> = Array<Int64>()

    public func getContext(name: String) {
        return ImageContext()
    }
}

public class ImageCanvas {
    public var height: Int64 = 0
    public var width: Int64 = 0
    public var channel: Int64 = 4
    public var len: Int64 = 0
    public var data: Array<Int64> = Array<Int64>()

    public init() {}

    public init(width: Int64, height: Int64) {
        this.width = width
        this.height = height
        this.channel = 4
        this.len = Int64(this.width * this.height * 4)
        this.data = Array<Int64>(this.len, item: 0)
    }
    
    public func getContext(name: String): ImageContext {
        return ImageContext()
    }

    
    public func createGraphics(): ImageContext {
        return ImageContext()
    }
}

public class ImageContext {
    public var height: Int64 = 0
    public var width: Int64 = 0
    public var data: Array<Int64> = Array<Int64>()

    public func drawImage(image: ImageElement, height: Int64, width: Int64) {
        this.height = height
        this.width = width
        this.data = image.data
    }

    public func getImageData(sx: Int64, sy: Int64, sw: Int64, sh: Int64): CommonImage {
        return CommonImage(this.width, this.height, this.data)
    }

    public func putImageData(image: CommonImage, sx: Int64, sy: Int64): Unit {
        this.height = image.height
        this.width = image.width
        this.data = image.data
    }
}

public class Document {
    public func createElement(name: String):ImageElement {
        return ImageElement()
    }
}