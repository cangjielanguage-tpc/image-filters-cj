/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights resvered.
 */
package ohos_app_cangjie_entry
import ohos.image.PixelMap
import ohos.image.createImageSource
import ohos.image.ImageSource
import ohos.image.ImageInfo
import ohos.image.Size
import ohos.resource_manager.*
import ohos.ability.getStageContext

public class PixelMapUtils {
    public static func createPixelMap(srcResource: ?CJResource, context: ?AbilityContext): (pixelMap: ?PixelMap, width: Int64, height: Int64) {
        var strUri: ?String = Option<String>.None
        var dataArray: ?Array<Byte> = Option<Array<Byte>>.None
        var pixelMap: ?PixelMap = Option<PixelMap>.None
        var width: Int64 = 0
        var height: Int64 = 0
        var error: Bool = false

        let resourceManager = getResourceManager(context)
        dataArray = resourceManager.getMediaContent(Int32(srcResource.getOrThrow().id), 0)
        let imageSource: ImageSource = if (let Some(v) <- dataArray) {
            createImageSource(v)
        } else {
            throw Exception("ImageSource failed !!!")
        }
        let imageInfo: ImageInfo = imageSource.getImageInfo()
        width = Int64(imageInfo.size.width)
        height = Int64(imageInfo.size.height)
        pixelMap = imageSource.createPixelMap()
        imageSource.Release()
        error = true

        return (pixelMap, width, height);
    }

    private static func getResourceManager(context: ?AbilityContext): ResourceManager {
        let contexts: AbilityContext = if (let Some(v) <- context) {
            v
        } else {
            GlobalContext.getContext().getAbilityContext().getOrThrow()
        }
        let resourceManager: ResourceManager = ResourceManager.getResourceManager(getStageContext(contexts))
        return resourceManager
    }
}
