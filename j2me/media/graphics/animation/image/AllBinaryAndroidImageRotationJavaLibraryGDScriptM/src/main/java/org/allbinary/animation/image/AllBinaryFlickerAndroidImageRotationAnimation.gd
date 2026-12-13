# Generated Code Do Not Modify
# package org.allbinary.animation.image
class_name AllBinaryFlickerAndroidImageRotationAnimation
extends ImageBaseRotationAnimation

const jinterfaces_AllBinaryFlickerAndroidImageRotationAnimation = " "
const jclassname_AllBinaryFlickerAndroidImageRotationAnimation = "org.allbinary.animation.image.AllBinaryFlickerAndroidImageRotationAnimation"
var imageModifierUtil = null
var androidImageUtil = null
var matrix = null
var halfWidth = 0
var halfHeight = 0
var increment = 0
var originalImage = null

func jfields_AllBinaryFlickerAndroidImageRotationAnimation():
    self.imageModifierUtil = ImageModifierUtil.getInstanceOrCreate_0()
    self.androidImageUtil = AndroidImageUtil.getInstance_0()
    self.matrix = Matrix.new().jinit_Matrix_0()
    return self

func jinit_AllBinaryFlickerAndroidImageRotationAnimation_5(originalImage, image, angleInfo, totalAngle, animationBehavior):
    super.jinit_ImageBaseRotationAnimation_4(image, angleInfo, totalAngle, animationBehavior)
    self.jfields_AllBinaryFlickerAndroidImageRotationAnimation()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.originalImage = originalImage
    self.halfWidth = ((image.getWidth_0() >> (1 & 31)))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.halfHeight = ((image.getHeight_0() >> (1 & 31)))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.increment = (self.angleInfo.getAngleIncrementInfo_0().getAngleIncrement_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func setBasicColorP_1(basicColor):
    var changed = false
    if ((getBasicColorP_0() == null) or (J.d_intValue_0(getBasicColorP_0()) != basicColor.intValue_0())):
        self.imageModifierUtil.setColor_4(self.originalImage, getImage_0(), 0, basicColor)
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
    self.imageModifierUtil.setAlpha_4(self.originalImage, getImage_0(), 0, self.alphaP)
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
    self.androidImageUtil.rotate_4(getImage_0(), self.originalImage, self.matrix, self.imageModifierUtil.paint)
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

