# Generated Code Do Not Modify
# package org.allbinary.media.image
class_name ImageRotationUtil
extends JObject

const jinterfaces_ImageRotationUtil = " "
const jclassname_ImageRotationUtil = "org.allbinary.media.image.ImageRotationUtil"
var imageJ2SERotationUtil = null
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
    self.imageJ2SERotationUtil = ImageJ2SERotationUtil.getInstance_0()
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

func rotateImage_3(originalImage, image, totalAngle):
    if image.isMutable_0():
        var j2seImage = image
        var newBufferedImage = j2seImage.getImage_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        var originalAwtImage = null
        if originalImage.isMutable_0():
            var originalJ2SEImage = originalImage
            originalAwtImage = originalJ2SEImage.getImage_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
        else:
            var originalJ2SEImage = originalImage
            originalAwtImage = originalJ2SEImage.getImage_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.imageJ2SERotationUtil.rotateImage_3(originalAwtImage, newBufferedImage, totalAngle)
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        PreLogUtil.putOE_4("Not Mutable", self, "getRotatedImage", Exception.new().jinit_Exception_0())
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func createRotatedImage_2(originalImage, rotationInDegrees):
    var image = ImageCreationUtil.getInstance_0().createImageWH_2(originalImage.getWidth_0(), originalImage.getHeight_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if image.isMutable_0():
        var originalAwtImage = null
        if originalImage.isMutable_0():
            var originalJ2SEImage = originalImage
            originalAwtImage = originalJ2SEImage.getImage_0()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        else:
            var originalJ2SEImage = originalImage
            originalAwtImage = originalJ2SEImage.getImage_0()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        var j2seImage = image
        var newBufferedImage = j2seImage.getImage_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        var bufferedImage = self.imageJ2SERotationUtil.createRotatedImage_3(originalAwtImage, newBufferedImage, rotationInDegrees)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return image
    else:
        JThrowable.jraise(Exception.new().jinit_Exception_1("Not Mutable"))
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

