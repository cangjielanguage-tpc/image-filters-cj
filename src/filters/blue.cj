package lena

class BlueFilter {
    public static func blue(pixels: CommonImage): CommonImage {
        var i = 0
        while (i < pixels.len) {
            pixels.data[i] = 0
            pixels.data[i + 1] = 0
            i += pixels.channel
        }
        return pixels
    }
}
