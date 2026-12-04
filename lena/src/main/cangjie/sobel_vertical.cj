package lena

class SobelVerticalFilter <: Filter {
    public override func apply(pixels: CommonImage, amount: Int64): CommonImage {
        var divider = 4.0
        var oper: Array<Float64> = [1.0 / divider, 0.0, -1.0 / divider, 2.0 / divider, 0.0, -2.0 / divider, 1.0 / divider, 0.0, -1.0 / divider]
        return convolution(pixels, oper)
    }
}