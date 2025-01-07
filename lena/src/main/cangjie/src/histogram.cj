/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package lena
import ohos.component.*
import ohos.image.*

public class Histogram {
    public func histogram(image: PixelMap): Array<Array<Int64>> {
        let pixels = CommonImage(image)
        let zeroedArray = Array<Int64>(256) { _ => 0 }
        let histogramTemp = [zeroedArray.clone(), zeroedArray.clone(), zeroedArray.clone()]
        var i = 0
        while (i < pixels.data.size) {
            histogramTemp[0][pixels.data[i]] += 1
            histogramTemp[1][pixels.data[i + 1]] += 1
            histogramTemp[2][pixels.data[i + 2]] += 1
            i += 4
        }
        return histogramTemp
    }
}
