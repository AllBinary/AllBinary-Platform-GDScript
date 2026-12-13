# Generated Code Do Not Modify
# package org.allbinary.animation.image
class_name AllBinaryJ2SEImageRotationAnimation
extends ImageBaseRotationAnimation

const jinterfaces_AllBinaryJ2SEImageRotationAnimation = " "
const jclassname_AllBinaryJ2SEImageRotationAnimation = "org.allbinary.animation.image.AllBinaryJ2SEImageRotationAnimation"
var imageRotationUtil = null
var imageModifierUtil = null
var realOriginalImage = null
var originalImageArray = null
var twoImages = null
var imageToShow = null
var bufferedImageIndex = 0
var lastScaleX = 1.0
var lastScaleY = 1.0
var scaleX = 1.0
var scaleY = 1.0
var maxScaleX = 0.0
var maxScaleY = 0.0
var alphaProcessor = null
var setColorProcessor = null
var changeColorProcessor = null
var scaleProcessor = null

func jfields_AllBinaryJ2SEImageRotationAnimation():
    self.imageRotationUtil = ImageRotationUtil.getInstance_0()
    self.imageModifierUtil = ImageModifierUtil.getInstanceOrCreate_0()
    self.originalImageArray = J.jnewarray(1, null)
    self.twoImages = J.jnewarray(2, null)
    self.alphaProcessor = ModifierBaseProcessor.getInstance_0()
    self.setColorProcessor = ModifierBaseProcessor.getInstance_0()
    self.changeColorProcessor = ModifierBaseProcessor.getInstance_0()
    self.scaleProcessor = ScaleProcessor.getInstance_0()
    return self

func jinit_AllBinaryJ2SEImageRotationAnimation_5(originalImage, image, angleInfo, totalAngle, animationBehavior):
    super.jinit_ImageBaseRotationAnimation_4(image, angleInfo, totalAngle, animationBehavior)
    self.jfields_AllBinaryJ2SEImageRotationAnimation()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.realOriginalImage = originalImage
    self.originalImageArray[0] = originalImage
    self.imageToShow = image
    self.twoImages[0] = image
    self.twoImages[1] = ImageCopyUtil.getInstance_0().createImageForRotation_1(image)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func setBasicColorP_1(basicColor):
    var changed = false
    if ((getBasicColorP_0() == null) or (J.d_intValue_0(getBasicColorP_0()) != basicColor.intValue_0())):
        changed = true
    if JThrowable.any_pending and JThrowable.pending != null: return
    super.setBasicColorP_1(basicColor)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if changed:
        self.setColorProcessor = SetColorProcessor.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        updateImage_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func changeBasicColor_1(basicColor):
    var changed = false
    if ((getChangeBasicColor_0() == null) or (J.d_intValue_0(getChangeBasicColor_0()) != basicColor.intValue_0())):
        changed = true
    if JThrowable.any_pending and JThrowable.pending != null: return
    super.changeBasicColor_1(basicColor)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if changed:
        self.changeColorProcessor = ChangeColorProcessor.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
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

func setScale_2(scaleX, scaleY):
    self.scaleX = scaleX
    self.scaleY = scaleY
    if ((self.scaleX != self.lastScaleX) or (self.scaleY != self.lastScaleY)):
        self.scaleProcessor.update_8(self.realOriginalImage, self.originalImageArray, self.twoImages, self.bufferedImageIndex, self.scaleX, self.scaleY, self.maxScaleX, self.maxScaleY)
        if JThrowable.any_pending and JThrowable.pending != null: return
        updateImage_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.lastScaleX = self.scaleX
    self.lastScaleY = self.scaleY

func setMaxScale_2(maxScaleX, maxScaleY):
    self.maxScaleX = maxScaleX
    self.maxScaleY = maxScaleY
    self.scaleProcessor.update_8(self.realOriginalImage, self.originalImageArray, self.twoImages, self.bufferedImageIndex, self.scaleX, self.scaleY, self.maxScaleX, self.maxScaleY)
    if JThrowable.any_pending and JThrowable.pending != null: return
    updateImage_0()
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
    self.imageRotationUtil.rotateImage_3(self.originalImageArray[0], self.twoImages[self.bufferedImageIndex], (((int(self.angleInfo.getAngle_0() + 90) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.alphaProcessor.updateAlpha_5(self.imageModifierUtil, NullImage.jget_NULL_IMAGE(), self.twoImages[self.bufferedImageIndex], 0, self.alphaP)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.setColorProcessor.updateColor_5(self.imageModifierUtil, NullImage.jget_NULL_IMAGE(), self.twoImages[self.bufferedImageIndex], 0, self.basicColor)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.changeColorProcessor.updateColor_5(self.imageModifierUtil, NullImage.jget_NULL_IMAGE(), self.twoImages[self.bufferedImageIndex], 0, self.changeBasicColorP)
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

func close_0():
    super.close_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var disposalUtil = DisposalUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var size2 = J.jlen(self.twoImages)
    if true:
        var index = 0
        while (index < size2):
            disposalUtil.disposeImage_1(self.twoImages[index])
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var size = J.jlen(self.originalImageArray)
    if true:
        var index = 0
        while (index < size):
            disposalUtil.disposeImage_1(self.originalImageArray[index])
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return
    disposalUtil.disposeImage_1(self.realOriginalImage)
    if JThrowable.any_pending and JThrowable.pending != null: return
    disposalUtil.disposeImage_1(self.imageToShow)
    if JThrowable.any_pending and JThrowable.pending != null: return

func finalize_0():
    super.finalize_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var disposalUtil = DisposalUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var size2 = J.jlen(self.twoImages)
    if true:
        var index = 0
        while (index < size2):
            disposalUtil.disposeImage_1(self.twoImages[index])
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var size = J.jlen(self.originalImageArray)
    if true:
        var index = 0
        while (index < size):
            disposalUtil.disposeImage_1(self.originalImageArray[index])
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return
    disposalUtil.disposeImage_1(self.realOriginalImage)
    if JThrowable.any_pending and JThrowable.pending != null: return
    disposalUtil.disposeImage_1(self.imageToShow)
    if JThrowable.any_pending and JThrowable.pending != null: return

