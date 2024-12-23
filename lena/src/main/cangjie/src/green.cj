package lena

class GreenFilter <: Filter {
    public override func apply(pixels: CommonImage, amount: Int64): CommonImage {
        let d = pixels.data
        var i = 0
        while (i < d.size) {
            d[i] = 0
            d[i + 2] = 0
            i += 4
        }
        return pixels
    }
}
