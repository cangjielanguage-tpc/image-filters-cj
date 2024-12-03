package lena

func filterImage(selector: ImageCanvas, filter: Filter, image: ImageElement, amount!: Int64 = 0): Unit {
    let args: (CommonImage, Int64) = (getImage(image), amount)
    let filteredImage = filter.apply(args)
    printCanvas(selector, filteredImage)
}