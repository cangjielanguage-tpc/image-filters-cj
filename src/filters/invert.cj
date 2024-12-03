package lena

class InvertFilter{
    public static func invert(pixels: CommonImage): CommonImage {
        var i = 0
        while (i < pixels.data.size) {
            pixels.data[i] = 255 - pixels.data[i]
            pixels.data[i + 1] = 255 - pixels.data[i + 1]
            pixels.data[i + 2] = 255 - pixels.data[i + 2]
            i += 4
        }
        return pixels
    }
}