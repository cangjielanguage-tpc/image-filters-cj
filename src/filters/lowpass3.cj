package lena

class Lowpass3Filter {
    public static func lowpass3(pixels: CommonImage): CommonImage {
        let k = 1.0 / Float64(9)
        let oper = [k, k, k, k, k, k, k, k, k]
        return convolution(pixels, oper)
    }
}