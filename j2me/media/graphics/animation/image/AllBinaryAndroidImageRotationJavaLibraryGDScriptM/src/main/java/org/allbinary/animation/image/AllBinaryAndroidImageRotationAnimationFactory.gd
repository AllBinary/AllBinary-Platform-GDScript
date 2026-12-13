# Generated Code Do Not Modify
# package org.allbinary.animation.image
class_name AllBinaryAndroidImageRotationAnimationFactory
extends BaseImageAnimationFactory

const jinterfaces_AllBinaryAndroidImageRotationAnimationFactory = " "
const jclassname_AllBinaryAndroidImageRotationAnimationFactory = "org.allbinary.animation.image.AllBinaryAndroidImageRotationAnimationFactory"
var angleIncrement = 0
var resizeCanvasForRotation = false

func jfields_AllBinaryAndroidImageRotationAnimationFactory():
    return self

static func createFactory_4(image, width, height, animationBehaviorFactory):
    return AllBinaryAndroidImageRotationAnimationFactory.new().jinit_AllBinaryAndroidImageRotationAnimationFactory_6(image, width, height, J.jshort((J.jdiv(AngleFactory.getInstance_0().TOTAL_ANGLE, GameConfigurationCentral.getInstance_0().getGameControlFidelity_0()))), animationBehaviorFactory, false)

static func createFactoryA_5(image, width, height, angleIncrement, animationBehaviorFactory):
    return AllBinaryAndroidImageRotationAnimationFactory.new().jinit_AllBinaryAndroidImageRotationAnimationFactory_6(image, width, height, angleIncrement, animationBehaviorFactory, false)

static func createFactoryU_2(image, animationBehaviorFactory):
    var androidImageRotationAnimationFactory = AllBinaryAndroidImageRotationAnimationFactory.new().jinit_AllBinaryAndroidImageRotationAnimationFactory_6(image, image.getWidth_0(), image.getHeight_0(), J.jshort((J.jdiv(AngleFactory.getInstance_0().TOTAL_ANGLE, GameConfigurationCentral.getInstance_0().getGameControlFidelity_0()))), animationBehaviorFactory, false)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    androidImageRotationAnimationFactory.init_2((((int(-((image.getWidth_0() >> (2 & 31)))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(-((image.getHeight_0() >> (2 & 31)))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return androidImageRotationAnimationFactory

static func createFactoryDXYU_4(image, dx, dy, animationBehaviorFactory):
    var androidImageRotationAnimationFactory = AllBinaryAndroidImageRotationAnimationFactory.new().jinit_AllBinaryAndroidImageRotationAnimationFactory_6(image, image.getWidth_0(), image.getHeight_0(), J.jshort((J.jdiv(AngleFactory.getInstance_0().TOTAL_ANGLE, GameConfigurationCentral.getInstance_0().getGameControlFidelity_0()))), animationBehaviorFactory, false)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    androidImageRotationAnimationFactory.init_2(dx, dy)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return androidImageRotationAnimationFactory

static func createFactoryADXY_8(image, width, height, dx, dy, angleIncrement, animationBehaviorFactory, resizeCanvasForRotation):
    var androidImageRotationAnimationFactory = AllBinaryAndroidImageRotationAnimationFactory.new().jinit_AllBinaryAndroidImageRotationAnimationFactory_6(image, width, height, angleIncrement, animationBehaviorFactory, resizeCanvasForRotation)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    androidImageRotationAnimationFactory.init_2(dx, dy)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return androidImageRotationAnimationFactory

func init_2(dx, dy):
    self.animationFactoryInitializationVisitor.dx = dx
    self.animationFactoryInitializationVisitor.dy = dy
    self.animationFactoryInitializationVisitor.originalDx = dx
    self.animationFactoryInitializationVisitor.originalDy = dy

func jinit_AllBinaryAndroidImageRotationAnimationFactory_6(image, width, height, angleIncrement, animationBehaviorFactory, resizeCanvasForRotation):
    super.jinit_BaseImageAnimationFactory_7(image, PrimitiveIntUtil.getArrayInstance_0(), width, height, 0, 0, animationBehaviorFactory)
    self.jfields_AllBinaryAndroidImageRotationAnimationFactory()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.angleIncrement = angleIncrement
    self.resizeCanvasForRotation = resizeCanvasForRotation
    return self

func getCanvasImage_0():
    var features = Features.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (self.resizeCanvasForRotation and (not features.isDefault_1(OpenGLFeatureFactory.getInstance_0().OPENGL))):
        return ImageCopyUtil.getInstance_0().createImageScale_3(getImage_0(), 1.44, false)
    else:
        return getImage_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func getInstance_1(instanceId):
    var canvasImage = getCanvasImage_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var scaledImage = self.animationFactoryImageScaleUtil.createImage_5(canvasImage, self.animationFactoryInitializationVisitor.width, self.animationFactoryInitializationVisitor.height, self.scaleProperties.scaleWidth, self.scaleProperties.scaleHeight)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var copyOfScaledImage = ImageCopyUtil.getInstance_0().createImage_1(scaledImage)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if ((self.animationFactoryInitializationVisitor.dx != 0) or (self.animationFactoryInitializationVisitor.dy != 0)):
        self.animationFactoryImageScaleUtil.processAdjust_1(self)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return AllBinaryAdjustedAndroidImageRotationAnimation.new().jinit_AllBinaryAdjustedAndroidImageRotationAnimation_7(scaledImage, copyOfScaledImage, AngleInfo.getInstance_1(self.angleIncrement), AngleFactory.getInstance_0().TOTAL_ANGLE, self.animationFactoryInitializationVisitor.dx, self.animationFactoryInitializationVisitor.dy, self.animationBehaviorFactory.getOrCreateInstance_0())
    else:
        return AllBinaryFlickerAndroidImageRotationAnimation.new().jinit_AllBinaryFlickerAndroidImageRotationAnimation_5(scaledImage, copyOfScaledImage, AngleInfo.getInstance_1(self.angleIncrement), AngleFactory.getInstance_0().TOTAL_ANGLE, self.animationBehaviorFactory.getOrCreateInstance_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

