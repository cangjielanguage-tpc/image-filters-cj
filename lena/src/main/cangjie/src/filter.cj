package lena
import ohos.image.PixelMap

public open class Filter {
    protected open func apply(pixels: CommonImage, amount: Int64): CommonImage {
        throw Exception("Filter error!!")
    }

    public func apply(pixels: PixelMap, amount: Int64): PixelMap {
        return apply(CommonImage(pixels), amount).toImagePixelMap()
    }
}