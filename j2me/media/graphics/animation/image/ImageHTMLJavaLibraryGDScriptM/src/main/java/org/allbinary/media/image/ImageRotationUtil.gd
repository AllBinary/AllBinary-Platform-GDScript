# Generated Code Do Not Modify
# package org.allbinary.media.image
class_name ImageRotationUtil
extends JObject

const jinterfaces_ImageRotationUtil = " "
const jclassname_ImageRotationUtil = "org.allbinary.media.image.ImageRotationUtil"
static var instance = null
static func jget_instance():
    jclinit_ImageRotationUtil()
    return instance
static func jset_instance(value):
    jclinit_ImageRotationUtil()
    instance = value
    return value

static var jclinitstate_ImageRotationUtil = false
static func jclinit_ImageRotationUtil():
    if jclinitstate_ImageRotationUtil:
        return
    jclinitstate_ImageRotationUtil = true
    instance = ImageRotationUtil.new().jinit_ImageRotationUtil_0()

func jfields_ImageRotationUtil():
    return self

static func getInstance_0():
    jclinit_ImageRotationUtil()
    return ImageRotationUtil.instance

func jinit_ImageRotationUtil_0():
    jclinit_ImageRotationUtil()
    super.jinit_JObject_0()
    self.jfields_ImageRotationUtil()
    pass
    return self

func createRotatedImage_2(originalImage, rotationInDegrees):
    var image = ImageCreationUtil.getInstance_0().getInstance_2(originalImage.getWidth_0(), originalImage.getHeight_0())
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
        var canvasSurface = htmlImage.getCanvasSurface_1(canvasImage)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        canvasSurface.translate_2((originalPlayNImage.width_0() / 2), (originalPlayNImage.height_0() / 2))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        canvasSurface.rotate_1(J.jtofloat(Math.toRadians_1(rotationInDegrees)))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        canvasSurface.drawImage_3(originalPlayNImage, ((-originalPlayNImage.width_0()) / 2), ((-originalPlayNImage.height_0()) / 2))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return image
    else:
        JThrowable.jraise(Exception.new().jinit_Exception_1("Not Mutable"))
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

