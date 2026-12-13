# Generated Code Do Not Modify
# package org.allbinary.media.image
class_name ImageJ2MEScaleUtil
extends JObject

const jinterfaces_ImageJ2MEScaleUtil = " "
const jclassname_ImageJ2MEScaleUtil = "org.allbinary.media.image.ImageJ2MEScaleUtil"
var logUtil = null
static var instance = null
static func jget_instance():
    jclinit_ImageJ2MEScaleUtil()
    return instance
static func jset_instance(value):
    jclinit_ImageJ2MEScaleUtil()
    instance = value
    return value

static var jclinitstate_ImageJ2MEScaleUtil = false
static func jclinit_ImageJ2MEScaleUtil():
    if jclinitstate_ImageJ2MEScaleUtil:
        return
    jclinitstate_ImageJ2MEScaleUtil = true
    instance = ImageJ2MEScaleUtil.new().jinit_ImageJ2MEScaleUtil_0()

func jfields_ImageJ2MEScaleUtil():
    self.logUtil = LogUtil.getInstance_0()
    return self

static func getInstance_0():
    jclinit_ImageJ2MEScaleUtil()
    return ImageJ2MEScaleUtil.instance

func jinit_ImageJ2MEScaleUtil_0():
    jclinit_ImageJ2MEScaleUtil()
    super.jinit_JObject_0()
    self.jfields_ImageJ2MEScaleUtil()
    pass
    return self

func scaleArray_3(images, width, height):
    var scaledImages = J.jnewarray(J.jlen(images), null)
    if true:
        var index = J.jlen(images)
        var jfor0 = true
        while true:
            if jfor0:
                jfor0 = false
            else:
                pass
            index = J.jint(index - 1)
            var jtemp1 = index
            if not ((jtemp1 >= 0)): break
            scaledImages[index] = scale_3(images[index], width, height)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return scaledImages

func scale_3(image, width, height):
    var originalPlayNImage = null
    if image.isMutable_0():
        var originalHTMLImage = image
        originalPlayNImage = originalHTMLImage.getImage_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    else:
        var originalHTMLImage = image
        originalPlayNImage = originalHTMLImage.getImage_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var scaledImage = JImage.createImageWH_2(width, height)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var htmlImage = scaledImage
    var scaledPlayNImage = htmlImage.getImage_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var canvas = (PlayN.getInstance_0().graphics_0()).get_1(scaledPlayNImage)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    canvas.drawScale_9(originalPlayNImage, 0, 0, scaledImage.getWidth_0(), scaledImage.getHeight_0(), 0, 0, image.getWidth_0(), image.getHeight_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return scaledImage

