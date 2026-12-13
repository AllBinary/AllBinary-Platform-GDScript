# Generated Code Do Not Modify
# package org.allbinary.media.image
class_name ImageCopyUtil
extends JObject

const jinterfaces_ImageCopyUtil = " "
const jclassname_ImageCopyUtil = "org.allbinary.media.image.ImageCopyUtil"
var logUtil = null
var imageCreationUtil = null
var anchor = 0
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
    self.imageCreationUtil = ImageCreationUtil.getInstance_0()
    self.anchor = Anchor.jget_TOP_LEFT()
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
    return createImage_1(originalImage)

func createImage_1(originalImage):
    var image = self.imageCreationUtil.createImageWH_2(originalImage.getWidth_0(), originalImage.getHeight_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if image.isMutable_0():
        image.getGraphics_0().drawImage_4(originalImage, 0, 0, self.anchor)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return image
    else:
        JThrowable.jraise(Exception.new().jinit_Exception_1("Not Mutable"))
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func createImageScale_3(originalImage, canvasScale, resize):
    var newWidth = J.jd2i((J.jtofloat(J.jtofloat(originalImage.getWidth_0()) * canvasScale)))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var newHeight = J.jd2i((J.jtofloat(J.jtofloat(originalImage.getHeight_0()) * canvasScale)))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if resize:
        if (newWidth < newHeight):
            newWidth = newHeight
        if (newHeight < newWidth):
            newHeight = newWidth
    var image = self.imageCreationUtil.createImageWH_2(newWidth, newHeight)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if image.isMutable_0():
        var halfWidthDelta = J.jdiv(((((int(newWidth - originalImage.getWidth_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), 2)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        var halfHeightDelta = J.jdiv(((((int(newHeight - originalImage.getHeight_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), 2)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        var graphics = image.getGraphics_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        graphics.drawImage_4(originalImage, halfWidthDelta, halfHeightDelta, self.anchor)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return image
    else:
        JThrowable.jraise(Exception.new().jinit_Exception_1("Not Mutable"))
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

