package lena

class BigGaussianFilter {
    public static func bigGaussian(pixels: CommonImage): CommonImage {
        let divider = 159.0
        let oper: Array<Float64> = [2.0 / divider, 4.0 / divider, 5.0 / divider, 4.0 / divider, 2.0 / divider, 4.0 / divider, 9.0 / divider, 12.0 / divider, 9.0 / divider, 4.0 / divider, 5.0 / divider, 12.0 / divider, 15.0 / divider, 12.0 / divider, 5.0 / divider, 4.0 / divider, 9.0 / divider, 12.0 / divider, 9.0 / divider, 4.0 / divider, 2.0 / divider, 4.0 / divider, 5.0 / divider, 4.0 / divider, 2.0 / divider]
        return convolution(pixels, oper)
    }
}