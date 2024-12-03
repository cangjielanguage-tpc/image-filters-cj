package lena
class RedFilter {
    public static func red(pixels: CommonImage): CommonImage {
        let d = pixels.data
        var i = 0
        while (i < d.size) {
            d[i] = d[i]
            d[i + 1] = 0
            d[i + 2] = 0
            i += 4
        }
        return pixels
    }
}

