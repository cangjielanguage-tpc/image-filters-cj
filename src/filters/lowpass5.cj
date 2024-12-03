package lena

class Lowpass5Filter {
    func lowpass5(pixels: CommonImage): CommonImage {
        let k = 1.0 / 25.0
        let oper = Array<Float64>(25) { _ => k }
        return convolution(pixels, oper)
    }
}