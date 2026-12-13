# Generated Code Do Not Modify
# package org.allbinary.animation.image
class_name AllBinaryNoFlickerAndroidImageRotationAnimation
extends ImageBaseRotationAnimation

const jinterfaces_AllBinaryNoFlickerAndroidImageRotationAnimation = " "
const jclassname_AllBinaryNoFlickerAndroidImageRotationAnimation = "org.allbinary.animation.image.AllBinaryNoFlickerAndroidImageRotationAnimation"
var imageModifierUtil = null
var androidImageUtil = null
var matrix = null
var halfWidth = 0
var halfHeight = 0
var increment = 0
var originalImage = null
var twoImages = null
var imageToShow = null
var bufferedImageIndex = 0

func jfields_AllBinaryNoFlickerAndroidImageRotationAnimation():
    self.imageModifierUtil = ImageModifierUtil.getInstanceOrCreate_0()
    self.androidImageUtil = AndroidImageUtil.getInstance_0()
    self.matrix = Matrix.new().jinit_Matrix_0()
    self.twoImages = J.jnewarray(2, null)
    return self

func jinit_AllBinaryNoFlickerAndroidImageRotationAnimation_5(originalImage, image, angleInfo, totalAngle, animationBehavior):
    super.jinit_ImageBaseRotationAnimation_4(image, angleInfo, totalAngle, animationBehavior)
    self.jfields_AllBinaryNoFlickerAndroidImageRotationAnimation()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.originalImage = originalImage
    self.halfWidth = ((image.getWidth_0() >> (1 & 31)))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.halfHeight = ((image.getHeight_0() >> (1 & 31)))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.increment = (self.angleInfo.getAngleIncrementInfo_0().getAngleIncrement_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.imageToShow = image
    self.twoImages[0] = image
    self.twoImages[1] = ImageCopyUtil.getInstance_0().createImage_1(image)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func setBasicColorP_1(basicColor):
    var changed = false
    if ((getBasicColorP_0() == null) or (J.d_intValue_0(getBasicColorP_0()) != basicColor.intValue_0())):
        self.imageModifierUtil.setColor_4(self.originalImage, self.imageToShow, 0, basicColor)
        if JThrowable.any_pending and JThrowable.pending != null: return
        changed = true
    if JThrowable.any_pending and JThrowable.pending != null: return
    super.setBasicColorP_1(basicColor)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if changed:
        self.matrix.setRotate_3(0.0, J.jtofloat(self.halfWidth), J.jtofloat(self.halfHeight))
        if JThrowable.any_pending and JThrowable.pending != null: return
        updateImage_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func changeBasicColor_1(basicColor):
    setBasicColorP_1(basicColor)
    if JThrowable.any_pending and JThrowable.pending != null: return

func setAlpha_1(alpha):
    var changed = false
    if (self.alphaP != alpha):
        changed = true
    super.setAlpha_1(alpha)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.imageModifierUtil.setAlpha_4(self.originalImage, self.imageToShow, 0, self.alphaP)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if changed:
        self.matrix.setRotate_3(0.0, J.jtofloat(self.halfWidth), J.jtofloat(self.halfHeight))
        if JThrowable.any_pending and JThrowable.pending != null: return
        updateImage_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func nextRotation_0():
    super.nextRotation_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.matrix.setRotate_3(J.jtofloat(self.increment), J.jtofloat(self.halfWidth), J.jtofloat(self.halfHeight))
    if JThrowable.any_pending and JThrowable.pending != null: return
    updateImage_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func previousRotation_0():
    super.previousRotation_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.matrix.setRotate_3(J.jtofloat((-self.increment)), J.jtofloat(self.halfWidth), J.jtofloat(self.halfHeight))
    if JThrowable.any_pending and JThrowable.pending != null: return
    updateImage_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func updateImage_0():
    self.androidImageUtil.rotate_4(self.twoImages[self.bufferedImageIndex], self.originalImage, self.matrix, self.imageModifierUtil.paint)
    if JThrowable.any_pending and JThrowable.pending != null: return
    swap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func setFrame_1(index):
    var currentFrame = self.circularIndexUtil.getIndex_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.circularIndexUtil.setIndex_1(index)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var newFrame = self.circularIndexUtil.getIndex_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.angleInfo.adjustAngle_1(newFrame)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.matrix.setRotate_3(J.jtofloat(J.jtofloat(((((int(newFrame - currentFrame) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) * J.jtofloat(self.increment)), J.jtofloat(self.halfWidth), J.jtofloat(self.halfHeight))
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

