package lena

class GaussianFilter {
    func gaussian(pixels: CommonImage): CommonImage {
        let divider = 16.0
        let oper: Array<Float64> = [1.0 / divider, 2.0 / divider, 1.0 / divider, 2.0 / divider, 4.0 / divider, 2.0 / divider, 1.0 / divider, 2.0 / divider, 1.0 / divider]
        return convolution(pixels, oper)
    }
}