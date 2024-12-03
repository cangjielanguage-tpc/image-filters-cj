package lena

class SharpenFilter{
    public static func sharpen(pixels: CommonImage): CommonImage {
        let oper = [0.0, -0.2, 0.0, -0.2, 1.8, -0.2, 0.0, -0.2, 0.0]
        return convolution(pixels, oper)
    }
}