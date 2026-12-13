# Generated Code Do Not Modify
# package org.allbinary.media.image
class_name ImageCopyUtil
extends JObject

const jinterfaces_ImageCopyUtil = " "
const jclassname_ImageCopyUtil = "org.allbinary.media.image.ImageCopyUtil"
var logUtil = null
var commonStrings = null
var gameFeatureFactory = null
var features = null
var openGLFeatureFactory = null
var openGLUtil = null
var openGLESImageExclusionUtil = null
var NO_COPY = "SWT should not copy images after initial loading as the alpha is not honored"
var UNABLE = "Unable to scale image without dimensions"
var INFORMATION = "about_"
var LEADERBOARD = "leaderboard"
static var instance = null
static func jget_instance():
    jclinit_ImageCopyUtil()
    return instance
static func jset_instance(value):
    jclinit_ImageCopyUtil()
    instance = value
    return value

static var jclinitstate_ImageCopyUtil = false
static func jclinit_ImageCopyUtil():
    if jclinitstate_ImageCopyUtil:
        return
    jclinitstate_ImageCopyUtil = true
    instance = ImageCopyUtil.new().jinit_ImageCopyUtil_0()

func jfields_ImageCopyUtil():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    self.gameFeatureFactory = GameFeatureFactory.getInstance_0()
    self.features = Features.getInstance_0()
    self.openGLFeatureFactory = OpenGLFeatureFactory.getInstance_0()
    self.openGLUtil = OpenGLUtil.getInstance_0()
    self.openGLESImageExclusionUtil = OpenGLESImageExclusionUtil.getInstance_0()
    return self

static func getInstance_0():
    jclinit_ImageCopyUtil()
    return ImageCopyUtil.instance

func jinit_ImageCopyUtil_0():
    jclinit_ImageCopyUtil()
    super.jinit_JObject_0()
    self.jfields_ImageCopyUtil()
    pass
    return self

func createImageForRotation_1(originalImage):
    if self.features.isFeature_1(self.openGLFeatureFactory.OPENGL):
        var image = originalImage
        image = SwtOpenGLESImageBridge.addImage_2(self.openGLUtil, image)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return image
    else:
        return createImage_1(originalImage)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func createImage_1(originalImage):
    if (not self.features.isFeature_1(self.gameFeatureFactory.POST_IMAGE_LOADING_MODIFICATION)):
        self.logUtil.putF_3(self.NO_COPY, self, self.commonStrings.CONSTRUCTOR)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return originalImage
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var originalImage2 = originalImage
    if self.features.isFeature_1(self.openGLFeatureFactory.OPENGL):
        if (originalImage.getType_0() >= OpenGLESImage.jget_TYPE()):
            var openGLESImage = SwtOpenGLESImageBridge.getOpenGLESImage_1(originalImage)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            originalImage2 = SwtOpenGLESImageBridge.getBitmapImage_1(openGLESImage)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var image = null
    if originalImage2.isMutable_0():
        var originalMutableImage = originalImage2
        image = SwtMutableImage.new().jinit_SwtMutableImage_1_EclipseImage(SwtDeviceComponent.createImage_1_EclipseImageData(originalMutableImage.image.getImageData_0()))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    else:
        var originalImmutableImage = originalImage2
        image = SwtMutableImage.new().jinit_SwtMutableImage_1_EclipseImage(SwtDeviceComponent.createImage_1_EclipseImageData(originalImmutableImage.image.getImageData_0()))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    image = SwtOpenGLESImageBridge.addImage_2(self.openGLUtil, image)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return image

func createImageWH_4(originalImage, width, height, mutable):
    var originalImage2 = originalImage
    if (not self.features.isFeature_1(self.gameFeatureFactory.POST_IMAGE_LOADING_MODIFICATION)):
        self.logUtil.putF_3(self.NO_COPY, self, self.commonStrings.CONSTRUCTOR)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return originalImage
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if self.features.isFeature_1(self.openGLFeatureFactory.OPENGL):
        if SwtOpenGLESImageBridge.isCustomScaling_2(self.openGLESImageExclusionUtil, originalImage):
            return createImage2_4(originalImage, width, height, mutable)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if (originalImage.getType_0() >= OpenGLESImage.jget_TYPE()):
            var openGLESImage = SwtOpenGLESImageBridge.getOpenGLESImage_1(originalImage)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            originalImage2 = SwtOpenGLESImageBridge.getBitmapImage_1(openGLESImage)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var image = null
    if (originalImage2.isMutable_0() and mutable):
        var originalMutableImage = originalImage2
        if (originalMutableImage.getImage_0() != null):
            var imageData2 = originalMutableImage.image.getImageData_0()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            var imageData = imageData2.scaledTo_2(width, height)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            image = SwtMutableImage.new().jinit_SwtMutableImage_1_EclipseImage(SwtDeviceComponent.createImage_1_EclipseImageData(imageData))
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        else:
            image = SwtMutableImage.new().jinit_SwtMutableImage_2_String_PostLoadImageProcessor(originalMutableImage.getName_0(), PostLoadSwtMutableImageProcessor.new().jinit_PostLoadSwtMutableImageProcessor_1(originalMutableImage))
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    else:
        var originalImmutableImage = originalImage2
        if (originalImmutableImage.getImage_0() != null):
            var imageData2 = originalImmutableImage.image.getImageData_0()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if ((width > 0) and (height > 0)):
                var imageData = imageData2.scaledTo_2(width, height)
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                image = SwtImmutableImage.new().jinit_SwtImmutableImage_2_String_EclipseImage(originalImage.getName_0(), SwtDeviceComponent.createImage_1_EclipseImageData(imageData))
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            else:
                self.logUtil.putF_3(self.UNABLE, self, self.commonStrings.CONSTRUCTOR)
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                image = SwtImmutableImage.new().jinit_SwtImmutableImage_2_String_PostLoadImageProcessor(originalImmutableImage.getName_0(), PostLoadSwtImmutableImageProcessor.new().jinit_PostLoadSwtImmutableImageProcessor_1(originalImmutableImage))
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        else:
            image = SwtImmutableImage.new().jinit_SwtImmutableImage_2_String_PostLoadImageProcessor(originalImmutableImage.getName_0(), PostLoadSwtImmutableImageProcessor.new().jinit_PostLoadSwtImmutableImageProcessor_1(originalImmutableImage))
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    image = SwtOpenGLESImageBridge.addImage_2(self.openGLUtil, image)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return image

func createImage2_4(originalImage, width, height, mutable):
    var originalImage2 = originalImage
    if (not self.features.isFeature_1(self.gameFeatureFactory.POST_IMAGE_LOADING_MODIFICATION)):
        self.logUtil.putF_3(self.NO_COPY, self, self.commonStrings.CONSTRUCTOR)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return originalImage
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var image = null
    if self.features.isFeature_1(self.openGLFeatureFactory.OPENGL):
        var displayInfoSingleton = DisplayInfoSingleton.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if (originalImage.getType_0() >= OpenGLESImage.jget_TYPE()):
            var openGLESImage = SwtOpenGLESImageBridge.getOpenGLESImage_1(originalImage)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            var openGLESImageProperties = openGLESImage.openGLESImageProperties
            var openGLWidth = openGLESImage.openGLBitmap.getWidth_0()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            var openGLHeight = openGLESImage.openGLBitmap.getHeight_0()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            openGLESImageProperties.scaleX2 = (J.jtofloat((J.jtofloat(width)) / J.jtofloat(openGLWidth)))
            openGLESImageProperties.scaleX = openGLESImageProperties.scaleX2
            openGLESImageProperties.scaleY2 = (J.jtofloat((J.jtofloat(height)) / J.jtofloat(openGLHeight)))
            openGLESImageProperties.scaleY = openGLESImageProperties.scaleY2
            openGLESImageProperties.scaleX = J.jtofloat(openGLESImageProperties.scaleX * 0.75)
            openGLESImageProperties.scaleY = J.jtofloat(openGLESImageProperties.scaleY * 0.75)
            if (J.jrem(originalImage.getHeight_0(), 2) != 0):
                openGLESImageProperties.scaleX2 = J.jtofloat(openGLESImageProperties.scaleX2 + J.jtofloat(1.0 / J.jtofloat(openGLWidth)))
                openGLESImageProperties.scaleY2 = J.jtofloat(openGLESImageProperties.scaleY2 + J.jtofloat(1.0 / J.jtofloat(openGLHeight)))
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            image = SwtOpenGLESImageBridge.asImage_1(openGLESImage)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        else:
            image = originalImage
            var openGLESImage = SwtOpenGLESImageBridge.getOpenGLESImage_1(SwtOpenGLESImageBridge.addImage_2(self.openGLUtil, image))
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            var openGLESImageProperties = openGLESImage.openGLESImageProperties
            openGLESImageProperties.scaleX2 = (J.jtofloat((J.jtofloat(width)) / J.jtofloat(openGLESImage.getWidth_0())))
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            openGLESImageProperties.scaleX = openGLESImageProperties.scaleX2
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            openGLESImageProperties.scaleY2 = (J.jtofloat((J.jtofloat(height)) / J.jtofloat(openGLESImage.getHeight_0())))
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            openGLESImageProperties.scaleY = openGLESImageProperties.scaleY2
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if J.s_startsWith_1(image.getName_0(), self.INFORMATION):
                openGLESImage.openGLESImageTranslate = OpenGLESDeviceImageTranslate.new().jinit_OpenGLESDeviceImageTranslate_0()
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                var openGLESDeviceImageTranslate = openGLESImage.openGLESImageTranslate
                openGLESDeviceImageTranslate.translateX = J.jtofloat(J.jtofloat(J.jtofloat(displayInfoSingleton.getLastWidth_0()) / 1.4) / openGLESImageProperties.scaleX)
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                openGLESDeviceImageTranslate.translateY = J.jtofloat(J.jtofloat(J.jdiv(displayInfoSingleton.getLastHeight_0(), 4)) / openGLESImageProperties.scaleY)
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                openGLESImageProperties.scaleX = J.jtofloat(openGLESImageProperties.scaleX * 0.25)
                openGLESImageProperties.scaleY = J.jtofloat(openGLESImageProperties.scaleY * 0.25)
            else:
                openGLESImageProperties.scaleX = J.jtofloat(openGLESImageProperties.scaleX * 0.75)
                openGLESImageProperties.scaleY = J.jtofloat(openGLESImageProperties.scaleY * 0.75)
                if J.s_startsWith_1(image.getName_0(), self.LEADERBOARD):
                    openGLESImage.openGLESImageTranslate = OpenGLESDeviceImageTranslate.new().jinit_OpenGLESDeviceImageTranslate_0()
                    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                    var openGLESDeviceImageTranslate = openGLESImage.openGLESImageTranslate
                    openGLESDeviceImageTranslate.translateX = J.jtofloat(J.jtofloat(J.jdiv((((int(-displayInfoSingleton.getLastWidth_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 40)) / openGLESImageProperties.scaleX)
                    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                if J.s_startsWith_1(image.getName_0(), self.LEADERBOARD):
                    pass
                else:
                    openGLESImageProperties.scaleX = 1.0
                    openGLESImageProperties.scaleY = 1.0
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            image = SwtOpenGLESImageBridge.asImage_1(openGLESImage)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    else:
        if (originalImage2.isMutable_0() and mutable):
            var originalMutableImage = originalImage2
            if (originalMutableImage.getImage_0() != null):
                var imageData2 = originalMutableImage.image.getImageData_0()
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                var imageData = imageData2.scaledTo_2(width, height)
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                image = SwtMutableImage.new().jinit_SwtMutableImage_1_EclipseImage(SwtDeviceComponent.createImage_1_EclipseImageData(imageData))
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            else:
                image = SwtMutableImage.new().jinit_SwtMutableImage_2_String_PostLoadImageProcessor(originalMutableImage.getName_0(), PostLoadSwtMutableImageProcessor.new().jinit_PostLoadSwtMutableImageProcessor_1(originalMutableImage))
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        else:
            var originalImmutableImage = originalImage2
            if (originalImmutableImage.getImage_0() != null):
                var imageData2 = originalImmutableImage.image.getImageData_0()
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                var imageData = imageData2.scaledTo_2(width, height)
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                image = SwtImmutableImage.new().jinit_SwtImmutableImage_2_String_EclipseImage(originalImage.getName_0(), SwtDeviceComponent.createImage_1_EclipseImageData(imageData))
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            else:
                image = SwtImmutableImage.new().jinit_SwtImmutableImage_2_String_PostLoadImageProcessor(originalImmutableImage.getName_0(), PostLoadSwtImmutableImageProcessor.new().jinit_PostLoadSwtImmutableImageProcessor_1(originalImmutableImage))
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        image = SwtOpenGLESImageBridge.addImage_2(self.openGLUtil, image)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return image

func createImageScale_3(originalImage, canvasScale, resize):
    if (not self.features.isFeature_1(self.gameFeatureFactory.POST_IMAGE_LOADING_MODIFICATION)):
        self.logUtil.putF_3(self.NO_COPY, self, self.commonStrings.CONSTRUCTOR)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return originalImage
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var newWidth = J.jd2i((J.jtofloat(J.jtofloat(originalImage.getWidth_0()) * canvasScale)))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var newHeight = J.jd2i((J.jtofloat(J.jtofloat(originalImage.getHeight_0()) * canvasScale)))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if resize:
        if (newWidth < newHeight):
            newWidth = newHeight
        if (newHeight < newWidth):
            newHeight = newWidth
    var image = createImageWH_4(originalImage, newWidth, newHeight, true)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if image.isMutable_0():
        var originalImageData = (originalImage.getImage_0()).getImageData_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        var mutableImage2 = image
        var halfWidthDelta = J.jdiv(((((int(newWidth - originalImage.getWidth_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), 2)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        var halfHeightDelta = J.jdiv(((((int(newHeight - originalImage.getHeight_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), 2)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        var originalPixelArray = J.jnewarray((((int(originalImage.getWidth_0() * originalImage.getHeight_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        var newPixelArray = J.jnewarray((((int(image.getWidth_0() * image.getHeight_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        var width = originalImage.getWidth_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        var height = originalImage.getHeight_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if true:
            var i = 0
            while (i < height):
                originalImageData.getPixels_5_int_int_int_intArr_int(0, i, width, originalPixelArray, ((((int(i * width) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                i = J.jint(i + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if true:
            var index = halfWidthDelta
            while (index < width):
                if true:
                    var index2 = halfHeightDelta
                    while (index2 < height):
                        newPixelArray[(((int(index + ((((int(index2 * width) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)] = originalPixelArray[(((int(((((int(index - halfWidthDelta) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + ((((int(((((int(index2 - halfHeightDelta) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) * width) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]
                        index2 = J.jint(index2 + 1)
                index = J.jint(index + 1)
        (mutableImage2.getImage_0()).getImageData_0().setPixels_5_int_int_int_intArr_int(0, 0, image.getWidth_0(), newPixelArray, 0)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return image
    else:
        var originalImmutableImage = image
        var originalImageData = (originalImage.getImage_0()).getImageData_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        var halfWidthDelta = J.jdiv(((((int(newWidth - originalImage.getWidth_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), 2)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        var halfHeightDelta = J.jdiv(((((int(newHeight - originalImage.getHeight_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), 2)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        var originalPixelArray = J.jnewarray((((int(originalImage.getWidth_0() * originalImage.getHeight_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        var newPixelArray = J.jnewarray((((int(image.getWidth_0() * image.getHeight_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        var width = originalImage.getWidth_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        var height = originalImage.getHeight_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if true:
            var i = 0
            while (i < height):
                originalImageData.getPixels_5_int_int_int_intArr_int(0, i, width, originalPixelArray, ((((int(i * width) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                i = J.jint(i + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if true:
            var index = halfWidthDelta
            while (index < width):
                if true:
                    var index2 = halfHeightDelta
                    while (index2 < height):
                        newPixelArray[(((int(index + ((((int(index2 * width) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)] = originalPixelArray[(((int(((((int(index - halfWidthDelta) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + ((((int(((((int(index2 - halfHeightDelta) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) * width) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]
                        index2 = J.jint(index2 + 1)
                index = J.jint(index + 1)
        (originalImmutableImage.getImage_0()).getImageData_0().setPixels_5_int_int_int_intArr_int(0, 0, image.getWidth_0(), newPixelArray, 0)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return image
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

