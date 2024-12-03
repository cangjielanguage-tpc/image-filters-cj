package lena

class RobertsFilter {
    public static func roberts(pixels: CommonImage): CommonImage {
        let oper = [0.0, 0.0, 0.0, 1.0, -1.0, 0.0, 0.0, 0.0, 0.0]
        return convolution(pixels, oper)
    }
}
