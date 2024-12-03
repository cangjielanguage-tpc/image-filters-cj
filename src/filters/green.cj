package lena

class GreenFilter{
func green(pixels: CommonImage): CommonImage {
        let d = pixels.data
        for (i in 0..d.size) {
            if (i >= 4) {
                d[i] = 0
                d[i + 2] = 0
            }
        }
        return pixels
    }
}
