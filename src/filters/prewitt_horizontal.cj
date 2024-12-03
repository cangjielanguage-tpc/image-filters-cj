package lena

class PrewittHorizontalFilter {

    public static func prewittHorizontal(pixels: CommonImage): CommonImage {
        let divider = 3.0
        let oper: Array<Float64> = [1.0 / divider, 1.0 / divider, 1.0 / divider, 0.0, 0.0, 0.0, -1.0 / divider, -1.0 / divider, -1.0 / divider]
        return convolution(pixels, oper)
    }
}

