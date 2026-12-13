# Generated Code Do Not Modify
# package org.allbinary.media.image
class_name ImageScaleUtil
extends JObject

const jinterfaces_ImageScaleUtil = " "
const jclassname_ImageScaleUtil = "org.allbinary.media.image.ImageScaleUtil"
var playnUtil = null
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
    self.playnUtil = HTMLPlaynUtil.getInstance_0()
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
    var scaleX = J.jtofloat(scaleNominatorX / scaleDenominatorX)
    var scaleY = J.jtofloat(scaleNominatorY / scaleDenominatorY)
    return createImage_5(imageCache, originalImage, scaleX, scaleY, cached)

func createImage_5(imageCache, originalImage, scaleX, scaleY, cached):
    return createImageInternal_3(originalImage, scaleX, scaleY)

func createImageInternal_3(originalImage, scaleX, scaleY):
    var image = ImageCreationUtil.getInstance_0().createImageWH_2(J.jd2i((J.jtofloat(J.jtofloat(originalImage.getWidth_0()) * scaleX))), J.jd2i((J.jtofloat(J.jtofloat(originalImage.getHeight_0()) * scaleY))))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if image.isMutable_0():
        var originalPlayNImage = null
        if originalImage.isMutable_0():
            var originalHTMLImage = originalImage
            originalPlayNImage = originalHTMLImage.getImage_0()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        else:
            var originalHTMLImage = originalImage
            originalPlayNImage = originalHTMLImage.getImage_0()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        var htmlImage = image
        var canvasImage = htmlImage.getImage_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        var canvas = self.playnUtil.getCanvas_1(canvasImage)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        canvas.drawScale_9(originalPlayNImage, 0, 0, image.getWidth_0(), image.getHeight_0(), 0, 0, originalImage.getWidth_0(), originalImage.getHeight_0())
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return image
    else:
        JThrowable.jraise(Exception.new().jinit_Exception_1("Not Mutable"))
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

