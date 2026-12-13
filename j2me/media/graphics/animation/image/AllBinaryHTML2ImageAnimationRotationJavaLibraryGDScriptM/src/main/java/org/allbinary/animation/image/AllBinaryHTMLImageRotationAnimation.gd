# Generated Code Do Not Modify
# package org.allbinary.animation.image
class_name AllBinaryHTMLImageRotationAnimation
extends ImageBaseRotationAnimation

const jinterfaces_AllBinaryHTMLImageRotationAnimation = " "
const jclassname_AllBinaryHTMLImageRotationAnimation = "org.allbinary.animation.image.AllBinaryHTMLImageRotationAnimation"
var imageRotationUtil = null
var imageModifierUtil = null
var originalImage = null
var twoImages = null
var canvasSurfaceArray = null
var imageToShow = null
var bufferedImageIndex = 0
var alphaProcessor = null

func jfields_AllBinaryHTMLImageRotationAnimation():
    self.imageRotationUtil = ImageRotationUtil.getInstance_0()
    self.imageModifierUtil = ImageModifierUtil.getInstanceOrCreate_0()
    self.twoImages = J.jnewarray(2, null)
    self.canvasSurfaceArray = J.jnewarray(2, null)
    self.alphaProcessor = AlphaBaseProcessor.getInstance_0()
    return self

func jinit_AllBinaryHTMLImageRotationAnimation_5(originalImage, image, angleInfo, totalAngle, animationBehavior):
    super.jinit_ImageBaseRotationAnimation_4(image, angleInfo, totalAngle, animationBehavior)
    self.jfields_AllBinaryHTMLImageRotationAnimation()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.originalImage = originalImage
    self.imageToShow = image
    self.twoImages[0] = image
    self.twoImages[1] = ImageCopyUtil.getInstance_0().createImage_1(image)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.canvasSurfaceArray[0] = getCanvasSurface_1(self.twoImages[0])
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.canvasSurfaceArray[1] = getCanvasSurface_1(self.twoImages[1])
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getCanvasSurface_1(image):
    var htmlImage = image
    var canvasImage = htmlImage.getImage_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var playN = PlayN.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var htmlGraphics = playN.graphics_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var canvas = htmlGraphics.get_1(canvasImage)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    canvas.translate_2(J.jdiv(self.originalImage.getWidth_0(), 2), J.jdiv(self.originalImage.getHeight_0(), 2))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return canvas

func setBasicColorP_1(basicColor):
    var changed = false
    if ((getBasicColorP_0() == null) or (J.d_intValue_0(getBasicColorP_0()) != basicColor.intValue_0())):
        changed = true
    if JThrowable.any_pending and JThrowable.pending != null: return
    super.setBasicColorP_1(basicColor)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if changed:
        updateImage_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func setAlpha_1(alpha):
    var changed = false
    if (self.alphaP != alpha):
        changed = true
    super.setAlpha_1(alpha)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if changed:
        self.alphaProcessor = AlphaProcessor.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        updateImage_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func nextRotation_0():
    super.nextRotation_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    updateImage_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func previousRotation_0():
    super.previousRotation_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    updateImage_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func updateImage_0():
    var canvasSurface = self.canvasSurfaceArray[self.bufferedImageIndex]
    canvasSurface.save_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.imageRotationUtil.rotateImageCanvasSurfaceClear_4(self.originalImage, self.twoImages[self.bufferedImageIndex], canvasSurface, (((int(self.angleInfo.getAngle_0() + 90) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.alphaProcessor.setAlpha_4(self.imageModifierUtil, self.originalImage, self.twoImages[self.bufferedImageIndex], self.alphaP)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.imageRotationUtil.drawImage_3(self.originalImage, self.imageToShow, canvasSurface)
    if JThrowable.any_pending and JThrowable.pending != null: return
    canvasSurface.restore_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    swap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func setFrame_1(index):
    super.setFrame_1(index)
    if JThrowable.any_pending and JThrowable.pending != null: return
    updateImage_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func swap_0():
    self.imageToShow = self.twoImages[self.bufferedImageIndex]
    if (self.bufferedImageIndex == 0):
        self.bufferedImageIndex = 1
    else:
        self.bufferedImageIndex = 0

func paintXY_3(graphics, x, y):
    graphics.drawImage_4(self.imageToShow, x, y, self.anchor)
    if JThrowable.any_pending and JThrowable.pending != null: return

