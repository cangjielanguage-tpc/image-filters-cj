package lena

class HighpassFilter{
    func highpass(pixels: CommonImage): CommonImage {
        let oper: Array<Float64> = [-1.0, -1.0, -1.0, -1.0, 8.0, -1.0, -1.0, -1.0, -1.0]
        return convolution(pixels, oper)
    }
}