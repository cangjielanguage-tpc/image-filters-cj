package lena


func redrawCanvas(selector: ImageCanvas, filter: Filter): Unit {
    var ctx = selector.getContext("2d")
    let args = (ctx.getImageData(0, 0, selector.width, selector.height), 0)
    printCanvas(selector, filter.apply(args))
}
