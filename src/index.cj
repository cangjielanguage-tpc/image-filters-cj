package lena
public class ImageFilters {

    public static func javaMain(args: Array<String>): Unit {
        let invert = InvertFilter()
        let contrast = ContrastFilter()
        let mirror = MirrorFilter()
        let red = RedFilter()
        let green = GreenFilter()
        let blue = BlueFilter()
        let brightness = BrightnessFilter()
        let sepia = SepiaFilter()
        let saturation = SaturationFilter()
        let thresholding = ThresholdingFilter()
        let grayscale = GrayscaleFilter()
        let noise = NoiseFilter()
        let roberts = RobertsFilter()
        let lowpass3 = Lowpass3Filter()
        let lowpass5 = Lowpass5Filter()
        let highpass = HighpassFilter()
        let laplacian = LaplacianFilter()
        let prewittVertical = PrewittVerticalFilter()
        let prewittHorizontal = PrewittHorizontalFilter()
        let sharpen = SharpenFilter()
        let sobelVertical = SobelVerticalFilter()
        let sobelHorizontal = SobelHorizontalFilter()
        let gaussian = GaussianFilter()
        let bigGaussian = BigGaussianFilter()
        let canny = CannyFilter()
    }
}
