package ohos_app_cangjie_entry

internal import ohos.base.*
internal import ohos.component.*
internal import ohos.state_manage.SubscriberManager
internal import ohos.state_manage.ObservedProperty
internal import ohos.state_manage.LocalStorage
internal import ohos.ability.AbilityContext
import ohos.state_macro_manage.Entry
import ohos.state_macro_manage.Component
import ohos.state_macro_manage.State
import ohos.state_macro_manage.r
import lena.applyFilter
import lena.FilterType
import ohos.image.*
import lena.printCanvas
import ohos.resource_manager.__GenerateResource__

@Entry
@Component
class EntryView {
    private var filterTypes: Array<ArrayType> = [
            ArrayType('Noise(200)', FilterType.Noise(200)),
            ArrayType('Noise(30)', FilterType.Noise(30)),
            ArrayType('Noise(10)', FilterType.Noise(10)),
            ArrayType('Noise(5)', FilterType.Noise(5)),
            ArrayType('Noise(1)', FilterType.Noise(1)),
            ArrayType('Contrast(100)', FilterType.Contrast(100)),
            ArrayType('Contrast(50)', FilterType.Contrast(50)),
            ArrayType('Contrast(-50)', FilterType.Contrast(-50)),
            ArrayType('Contrast(-100)', FilterType.Contrast(-100)),
            ArrayType('Grayscale', FilterType.Grayscale),
            ArrayType('Brightness(-50)', FilterType.Brightness(-50)),
            ArrayType('Brightness(50)', FilterType.Brightness(50)),
            ArrayType('Canny', FilterType.Canny),
            ArrayType('Red', FilterType.Red),
            ArrayType('Blue', FilterType.Blue),
            ArrayType('Green', FilterType.Green),
            ArrayType('Gamma', FilterType.Gamma),
            ArrayType('Invert', FilterType.Invert),
            ArrayType('Mirror', FilterType.Mirror),
            ArrayType('Thresholding(128)', FilterType.Thresholding(128)),
            ArrayType('Sepia', FilterType.Sepia),
            ArrayType('Saturation', FilterType.Saturation),
            ArrayType('Roberts', FilterType.Roberts),
            ArrayType('Highpass', FilterType.Highpass),
            ArrayType('Lowpass3', FilterType.Lowpass3),
            ArrayType('Lowpass5', FilterType.Lowpass5),
            ArrayType('Laplacian', FilterType.Laplacian),
            ArrayType('Gaussian', FilterType.Gaussian),
            ArrayType('BigGaussian', FilterType.BigGaussian),
            ArrayType('PrewittHorizontal', FilterType.PrewittHorizontal),
            ArrayType('PrewittVertical', FilterType.PrewittVertical),
            ArrayType('SobelHorizontal', FilterType.SobelHorizontal),
            ArrayType('SobelVertical', FilterType.SobelVertical),
            ArrayType('Sharpen', FilterType.Sharpen)
        ]

    private var selectOptions: Array<SelectOption> = [
            SelectOption('Noise(200)', icon:@r(app.media.startIcon)),
            SelectOption('Noise(30)', icon:@r(app.media.startIcon)),
            SelectOption('Noise(10)', icon:@r(app.media.startIcon)),
            SelectOption('Noise(5)', icon:@r(app.media.startIcon)),
            SelectOption('Noise(1)', icon:@r(app.media.startIcon)),
            SelectOption('Contrast(100)', icon:@r(app.media.startIcon)),
            SelectOption('Contrast(50)', icon:@r(app.media.startIcon)),
            SelectOption('Contrast(-50)', icon:@r(app.media.startIcon)),
            SelectOption('Contrast(-100)', icon:@r(app.media.startIcon)),
            SelectOption('Grayscale', icon:@r(app.media.startIcon)),
            SelectOption('Brightness(-50)', icon:@r(app.media.startIcon)),
            SelectOption('Brightness(50)', icon:@r(app.media.startIcon)),
            SelectOption('Canny', icon:@r(app.media.startIcon)),
            SelectOption('Red', icon:@r(app.media.startIcon)),
            SelectOption('Blue', icon:@r(app.media.startIcon)),
            SelectOption('Green', icon:@r(app.media.startIcon)),
            SelectOption('Gamma', icon:@r(app.media.startIcon)),
            SelectOption('Invert', icon:@r(app.media.startIcon)),
            SelectOption('Mirror', icon:@r(app.media.startIcon)),
            SelectOption('Thresholding(128)', icon:@r(app.media.startIcon)),
            SelectOption('Sepia', icon:@r(app.media.startIcon)),
            SelectOption('Saturation', icon:@r(app.media.startIcon)),
            SelectOption('Roberts', icon:@r(app.media.startIcon)),
            SelectOption('Highpass', icon:@r(app.media.startIcon)),
            SelectOption('Lowpass3', icon:@r(app.media.startIcon)),
            SelectOption('Lowpass5', icon:@r(app.media.startIcon)),
            SelectOption('Laplacian', icon:@r(app.media.startIcon)),
            SelectOption('Gaussian', icon:@r(app.media.startIcon)),
            SelectOption('BigGaussian', icon:@r(app.media.startIcon)),
            SelectOption('PrewittHorizontal', icon:@r(app.media.startIcon)),
            SelectOption('PrewittVertical', icon:@r(app.media.startIcon)),
            SelectOption('SobelHorizontal', icon:@r(app.media.startIcon)),
            SelectOption('SobelVertical', icon:@r(app.media.startIcon)),
            SelectOption('Sharpen', icon:@r(app.media.startIcon))
        ]
    @State
    var selectIndex: Int32 = 0;

    @State
    var rawImg: ?PixelMap = Option<PixelMap>.None
    @State
    var imgWidth: Int64 = 0;
    @State
    var imgHeight: Int64 = 0;

    @State
    var appliedFilters: String = "";

    var settings: RenderingContextSettings = RenderingContextSettings(antialias: true)

    @State
    var context: CanvasRenderingContext2D = CanvasRenderingContext2D(this.settings)

    protected override func aboutToAppear() {
        resetImage()
    }

    func resetImage() {
        try {
            let (pixelMap, width, height) = PixelMapUtils.createPixelMap(@r(app.media.lena), getGlobalAbilityContext())
            this.rawImg = pixelMap
            this.imgWidth = width
            this.imgHeight = height
        } catch (e: Exception) {
            AppLog.info("resetImage: load lena.png failed, fallback to gray image")
            this.imgHeight = 800
            this.imgWidth = 600
            let color : Array<UInt8> = Array<UInt8>(Int64(this.imgHeight * this.imgWidth * 4)) {
                idx => if (idx % 4 != 3) { 55 } else { 255 }
            }
            let opts : InitializationOptions = InitializationOptions(editable: true, pixelFormat: RGBA_8888,
                size: Size(height: Int32(this.imgHeight), width: Int32(this.imgWidth)))
            this.rawImg = createPixelMap(color, opts)
        }
    }
    func build() {
        Stack(Alignment.Top) {
            Column {
                Row {
                    Select(this.selectOptions).selected(this.selectIndex).value(
                        this.filterTypes[Int64(this.selectIndex)].name).backgroundColor(0x3dc49d)
                    .onSelect({index: Int32, text: String =>
                            this.selectIndex = index
                    })

                    Button("Apply").onClick({evt =>
                        this.rawImg = applyFilter(this.rawImg.getOrThrow(), this.filterTypes[Int64(this.selectIndex)].filterType)
                        this.appliedFilters += this.filterTypes[Int64(this.selectIndex)].name + ' '
                        this.context.drawImage(this.rawImg.getOrThrow(), 0, 0, imgWidth, imgHeight, 0, 0, imgWidth, imgHeight)
                    })
                }
                Row {
                    Button("Remove Filter").onClick({evt =>
                        resetImage()
                        this.appliedFilters = ""
                        printCanvas(this.context, this.rawImg.getOrThrow())
                    })
                }
                Text(this.appliedFilters)
                Row {
                    Canvas(this.context).onReady({ =>
                        this.context.drawImage(this.rawImg.getOrThrow(), 0, 0, imgWidth, imgHeight, 0, 0, imgWidth, imgHeight)
                    })
                }
            }
        }
    }
}

class ArrayType {
    var name: String;
    var filterType: FilterType;
    public init(name: String, filterType: FilterType) {
        this.name = name
        this.filterType = filterType
    }
}
