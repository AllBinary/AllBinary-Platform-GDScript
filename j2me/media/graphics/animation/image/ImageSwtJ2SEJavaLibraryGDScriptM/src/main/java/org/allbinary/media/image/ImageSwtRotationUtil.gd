# Generated Code Do Not Modify
# package org.allbinary.media.image
class_name ImageSwtRotationUtil
extends JObject

const jinterfaces_ImageSwtRotationUtil = " "
const jclassname_ImageSwtRotationUtil = "org.allbinary.media.image.ImageSwtRotationUtil"
var logUtil = null
var commonStrings = null
var imageUtil = null
var gameFeatureFactory = null
var features = null
var NO_COPY = "SWT should not copy images after initial loading as the alpha is not honored"
static var instance = null
static func jget_instance():
    jclinit_ImageSwtRotationUtil()
    return instance
static func jset_instance(value):
    jclinit_ImageSwtRotationUtil()
    instance = value
    return value

static var jclinitstate_ImageSwtRotationUtil = false
static func jclinit_ImageSwtRotationUtil():
    if jclinitstate_ImageSwtRotationUtil:
        return
    jclinitstate_ImageSwtRotationUtil = true
    instance = ImageSwtRotationUtil.new().jinit_ImageSwtRotationUtil_0()

func jfields_ImageSwtRotationUtil():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    self.imageUtil = ImageUtil.getInstance_0()
    self.gameFeatureFactory = GameFeatureFactory.getInstance_0()
    self.features = Features.getInstance_0()
    return self

static func getInstance_0():
    jclinit_ImageSwtRotationUtil()
    return ImageSwtRotationUtil.instance

func jinit_ImageSwtRotationUtil_0():
    jclinit_ImageSwtRotationUtil()
    super.jinit_JObject_0()
    self.jfields_ImageSwtRotationUtil()
    pass
    return self

func getRotatedImage_2(bufferedImage, totalAngle):
    if (not self.features.isFeature_1(self.gameFeatureFactory.POST_IMAGE_LOADING_MODIFICATION)):
        self.logUtil.putF_3(self.NO_COPY, self, self.commonStrings.CONSTRUCTOR)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return bufferedImage
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return bufferedImage

func getRotatedImage2_4(bufferedImage, newBufferedImage, gc, angle):
    if (not self.features.isFeature_1(self.gameFeatureFactory.POST_IMAGE_LOADING_MODIFICATION)):
        self.logUtil.putF_3(self.NO_COPY, self, self.commonStrings.CONSTRUCTOR)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return bufferedImage
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return bufferedImage

func rotateImage_4(originalSwtImage, newSwtImage, gc, totalAngle):
    return getRotatedImage2_4(originalSwtImage, newSwtImage, gc, totalAngle)

func getRotatedImageSWT_4(bufferedImage, newSwtImage, gc, totalAngle):
    return getRotatedImage2_4(bufferedImage, newSwtImage, gc, totalAngle)

func getRotatedImages_3(bufferedImage, numberOfFrames, totalAngle):
    var bufferedImageArray = J.jnewarray(numberOfFrames, null)
    var angle = 0
    var size = J.jlen(bufferedImageArray)
    if true:
        var index = 0
        while (index < size):
            angle = (((int((J.jdiv(totalAngle, size)) * index) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            bufferedImageArray[index] = getRotatedImage_2(bufferedImage, angle)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return bufferedImageArray

func createSpriteImage_1(bufferedImageArray):
    var columns = 9
    var rows = 0
    var size = J.jlen(bufferedImageArray)
    if (size < columns):
        columns = size
    rows = (J.jdiv(size, columns))
    if (J.jrem(size, columns) != 0):
        rows = J.jint(rows + 1)
    var firstBufferedImage = bufferedImageArray[0]
    var imageData = firstBufferedImage.getImageData_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var bufferedImage = self.imageUtil.create_2((((int(imageData.width * columns) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(imageData.height * rows) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var gc = EclipseGC.new().jinit_EclipseGC_1(bufferedImage)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    gc.setAntialias_1(EclipseSWT.jget_ON())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    gc.setInterpolation_1(EclipseSWT.jget_HIGH())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var columnIndex = 0
    var rowIndex = 0
    var nextBufferedImage = null
    if true:
        var index = 0
        while (index < size):
            if ((J.jdiv(index, 9) != 0) and (J.jrem(index, 9) == 0)):
                rowIndex = J.jint(rowIndex + 1)
                columnIndex = 0
            nextBufferedImage = bufferedImageArray[index]
            imageData = nextBufferedImage.getImageData_0()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            gc.drawImage_9(bufferedImage, 0, 0, bufferedImage.getBounds_0().width, bufferedImage.getBounds_0().height, (((int(imageData.width * columnIndex) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(imageData.height * rowIndex) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), imageData.width, imageData.height)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            columnIndex = J.jint(columnIndex + 1)
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    gc.dispose_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return bufferedImage

