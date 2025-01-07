/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package lena
import ohos.component.*
import ohos.image.PixelMap

public func filterImage(ctx: CanvasRenderingContext2D, filterType: FilterType, image: PixelMap): Unit {
    var filter: Filter
    var amount: Int64
    (filter, amount) = getFilter(filterType)
    let filteredImage = filter.apply(image, amount)
    printCanvas(ctx, filteredImage)
}

public func printCanvas(ctx: CanvasRenderingContext2D, image: PixelMap): Unit {
    let imageSize = image.getImageInfo().size
    let width = Int64(imageSize.width)
    let height = Int64(imageSize.height)
    ctx.drawImage(image, 0, 0, width, height, 0, 0, width, height)
}

public func redrawCanvas(ctx: CanvasRenderingContext2D, filterType: FilterType, width: Int64, height: Int64): Unit {
    var imagePixelMap = ctx.getPixelMap(0, 0, width, height)
    var filter: Filter
    var amount: Int64
    (filter, amount) = getFilter(filterType)
    printCanvas(ctx, filter.apply(imagePixelMap, amount))
}
