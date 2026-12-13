# Generated Code Do Not Modify
# package org.allbinary.media.image
class_name ImageScaleUtil
extends JObject

const jinterfaces_ImageScaleUtil = " "
const jclassname_ImageScaleUtil = "org.allbinary.media.image.ImageScaleUtil"
var imageUtil = null
var imageJ2SEUtil = null
var imageCreationUtil = null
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
    self.imageUtil = ImageUtil.getInstance_0()
    self.imageJ2SEUtil = ImageJ2SEUtil.getInstance_0()
    self.imageCreationUtil = ImageCreationUtil.getInstance_0()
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
    var width = originalImage.getWidth_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var height = originalImage.getHeight_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var scaleX = J.jtofloat(scaleNominatorX / scaleDenominatorX)
    var scaleY = J.jtofloat(scaleNominatorY / scaleDenominatorY)
    var image = null
    if cached:
        image = imageCache.get_3(getClass_0().getName_0(), J.jd2i((J.jtofloat(J.jtofloat(width) * scaleX))), J.jd2i((J.jtofloat(J.jtofloat(height) * scaleY))))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    else:
        image = imageCache.get_3("createImage", J.jd2i((J.jtofloat(J.jtofloat(width) * scaleX))), J.jd2i((J.jtofloat(J.jtofloat(height) * scaleY))))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    scale_5(originalImage, image, scaleX, scaleY, true)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return image

func scale2_8(originalImage, originalImageArray, ximageToShowArray, unused, scaleX, scaleY, maxScaleX, maxScaleY):
    if ((J.jtofloat(maxScaleX * J.jtofloat(originalImage.getWidth_0())) > J.jtofloat(originalImageArray[0].getWidth_0())) or (J.jtofloat(maxScaleY * J.jtofloat(originalImage.getHeight_0())) > J.jtofloat(originalImageArray[0].getHeight_0()))):
        originalImageArray[0] = self.imageCreationUtil.createImage_4(originalImage.getWidth_0(), originalImage.getHeight_0(), maxScaleX, maxScaleY)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    scale_5(originalImage, originalImageArray[0], scaleX, scaleY, false)
    if JThrowable.any_pending and JThrowable.pending != null: return

func scale_5(originalImage, newMaxSizeImage, scaleX, scaleY, clear):
    var bufferedImage = self.imageUtil.getBufferedImage_1(originalImage)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var newBufferedImage = self.imageUtil.getBufferedImage_1(newMaxSizeImage)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var at = AffineTransform.getScaleInstance_2(scaleX, scaleY)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var g = newBufferedImage.createGraphics_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if clear:
        g.setBackground_1(self.imageJ2SEUtil.TRANSPARENT_COLOR)
        if JThrowable.any_pending and JThrowable.pending != null: return
        g.clearRect_4(0, 0, newBufferedImage.getWidth_0(), newBufferedImage.getHeight_0())
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    g.drawRenderedImage_2(bufferedImage, at)
    if JThrowable.any_pending and JThrowable.pending != null: return
    g.dispose_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

