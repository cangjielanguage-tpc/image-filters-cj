package lena

class PrewittVerticalFilter {

    public static func prewittVertical(pixels: CommonImage): CommonImage {
        let divider = 3.0
        let oper: Array<Float64> = [-1.0 / divider, 0.0, 1.0 / divider, -1.0 / divider, 0.0, 1.0 / divider, -1.0 / divider, 0.0, 1.0 / divider]
        return convolution(pixels, oper)
    }
}

