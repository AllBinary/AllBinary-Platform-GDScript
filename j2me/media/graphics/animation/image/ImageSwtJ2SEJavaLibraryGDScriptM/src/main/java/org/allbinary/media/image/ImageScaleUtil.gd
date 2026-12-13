# Generated Code Do Not Modify
# package org.allbinary.media.image
class_name ImageScaleUtil
extends JObject

const jinterfaces_ImageScaleUtil = " "
const jclassname_ImageScaleUtil = "org.allbinary.media.image.ImageScaleUtil"
var logUtil = null
var commonStrings = null
var imageCopyUtil = null
var gameFeatureFactory = null
var features = null
var NO_COPY = "SWT should not copy images after initial loading as the alpha is not honored"
static var instance = null
static func jget_instance():
    jclinit_ImageScaleUtil()
    return instance
static func jset_instance(value):
    jclinit_ImageScaleUtil()
    instance = value
    return value

static var jclinitstate_ImageScaleUtil = false
static func jclinit_ImageScaleUtil():
    if jclinitstate_ImageScaleUtil:
        return
    jclinitstate_ImageScaleUtil = true
    instance = ImageScaleUtil.new().jinit_ImageScaleUtil_0()

func jfields_ImageScaleUtil():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    self.imageCopyUtil = ImageCopyUtil.getInstance_0()
    self.gameFeatureFactory = GameFeatureFactory.getInstance_0()
    self.features = Features.getInstance_0()
    return self

static func getInstance_0():
    jclinit_ImageScaleUtil()
    return ImageScaleUtil.instance

func jinit_ImageScaleUtil_0():
    jclinit_ImageScaleUtil()
    super.jinit_JObject_0()
    self.jfields_ImageScaleUtil()
    pass
    return self

func createImage2_7(imageCache, originalImage, scaleNominatorX, scaleDenominatorX, scaleNominatorY, scaleDenominatorY, cached):
    return createImage3_8(imageCache, originalImage, scaleNominatorX, scaleDenominatorX, scaleNominatorY, scaleDenominatorY, cached, true)

func createImage3_8(imageCache, originalImage, scaleNominatorX, scaleDenominatorX, scaleNominatorY, scaleDenominatorY, cached, mutable):
    if (not self.features.isFeature_1(self.gameFeatureFactory.POST_IMAGE_LOADING_MODIFICATION)):
        self.logUtil.putF_3(self.NO_COPY, self, self.commonStrings.CONSTRUCTOR)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return originalImage
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var width = originalImage.getWidth_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var height = originalImage.getHeight_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var scaleX = J.jtofloat(scaleNominatorX / scaleDenominatorX)
    var scaleY = J.jtofloat(scaleNominatorY / scaleDenominatorY)
    var scaledImage = self.imageCopyUtil.createImageWH_4(originalImage, J.jd2i((J.jtofloat(scaleX * J.jtofloat(width)))), J.jd2i((J.jtofloat(scaleY * J.jtofloat(height)))), mutable)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return scaledImage

func scale2_8(originalImage, originalImageArray, ximageToShowArray, unused, scaleX, scaleY, maxScaleX, maxScaleY):
    scale_9(originalImage, originalImageArray, ximageToShowArray, unused, scaleX, scaleY, maxScaleX, maxScaleY, true)
    if JThrowable.any_pending and JThrowable.pending != null: return

func scale_9(originalImage, originalImageArray, ximageToShowArray, unused, scaleX, scaleY, maxScaleX, maxScaleY, mutable):
    var width = originalImage.getWidth_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var height = originalImage.getHeight_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var scaledImage = self.imageCopyUtil.createImageWH_4(originalImage, J.jd2i((J.jtofloat(scaleX * J.jtofloat(width)))), J.jd2i((J.jtofloat(scaleY * J.jtofloat(height)))), mutable)
    if JThrowable.any_pending and JThrowable.pending != null: return
    originalImageArray[0] = scaledImage

