package lena

func printCanvas(selector: ImageCanvas, image: CommonImage): Unit {
    selector.width = image.width
    selector.height = image.height

    let ctx = selector.getContext("2d")
    ctx.putImageData(image, 0, 0)
}