# Generated Code Do Not Modify
# package org.allbinary.media.image
class_name ImageRotationUtil
extends JObject

const jinterfaces_ImageRotationUtil = " "
const jclassname_ImageRotationUtil = "org.allbinary.media.image.ImageRotationUtil"
var playnUtil = null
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
    self.playnUtil = HTMLPlaynUtil.getInstance_0()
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
        var htmlImage = image
        var canvasImage = htmlImage.getImage_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        var canvas = self.playnUtil.getCanvas_1(canvasImage)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        canvas.save_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        canvas.clear_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        canvas.translate_2(J.jdiv(originalImage.getWidth_0(), 2), J.jdiv(originalImage.getHeight_0(), 2))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        var image2 = rotateImageCanvasSurface_4(originalImage, image, canvas, totalAngle)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        drawImage_3(originalImage, image, canvas)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        canvas.restore_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return image2
    else:
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func rotateImageCanvasSurfaceClear_4(originalImage, image, canvasSurface, totalAngle):
    if image.isMutable_0():
        canvasSurface.translate_2(J.jdiv((((int(-originalImage.getWidth_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 2), J.jdiv((((int(-originalImage.getHeight_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 2))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        canvasSurface.clear_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        canvasSurface.translate_2(J.jdiv(originalImage.getWidth_0(), 2), J.jdiv(originalImage.getHeight_0(), 2))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return rotateImageCanvasSurface_4(originalImage, image, canvasSurface, totalAngle)
    else:
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func rotateImageCanvasSurface_4(originalImage, image, canvasSurface, totalAngle):
    if image.isMutable_0():
        canvasSurface.rotate_1(J.jtofloat(Math.toRadians_1(totalAngle)))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return image
    else:
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func drawImage_3(originalImage, image, canvasSurface):
    var originalPlayNImage = null
    if originalImage.isMutable_0():
        var originalHTMLImage = originalImage
        originalPlayNImage = originalHTMLImage.getImage_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        var originalHTMLImage = originalImage
        originalPlayNImage = originalHTMLImage.getImage_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    canvasSurface.draw_3(originalPlayNImage, J.jdiv((((int(-originalImage.getWidth_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 2), J.jdiv((((int(-originalImage.getHeight_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 2))
    if JThrowable.any_pending and JThrowable.pending != null: return

func createRotatedImage_2(originalImage, rotationInDegrees):
    var image = ImageCreationUtil.getInstance_0().createImageWH_2(originalImage.getWidth_0(), originalImage.getHeight_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var rotatedImage = rotateImage_3(originalImage, image, rotationInDegrees)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (rotatedImage == null):
        JThrowable.jraise(Exception.new().jinit_Exception_1("Not Mutable"))
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return rotatedImage

