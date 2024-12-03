package lena

class LaplacianFilter {
    public static func laplacian(pixels: CommonImage): CommonImage {
        let oper: Array<Float64> = [0.0, -1.0, 0.0, -1.0, 4.0, -1.0, 0.0, -1.0, 0.0]
        return convolution(pixels, oper)
    }
}
