# Generated Code Do Not Modify
# package org.allbinary.animation.image
class_name AllBinaryJ2SEImageRotationAnimationFactory
extends BaseImageAnimationFactory

const jinterfaces_AllBinaryJ2SEImageRotationAnimationFactory = " "
const jclassname_AllBinaryJ2SEImageRotationAnimationFactory = "org.allbinary.animation.image.AllBinaryJ2SEImageRotationAnimationFactory"
var angleIncrementP = 0
var resizeCanvasForRotation = false

func jfields_AllBinaryJ2SEImageRotationAnimationFactory():
    return self

static func createDXY_8(image, width, height, dx, dy, angleIncrement, animationBehaviorFactory, resizeCanvasForRotation):
    var imageRotationAnimationFactory = AllBinaryJ2SEImageRotationAnimationFactory.new().jinit_AllBinaryJ2SEImageRotationAnimationFactory_6(image, width, height, angleIncrement, animationBehaviorFactory, resizeCanvasForRotation)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    imageRotationAnimationFactory.animationFactoryInitializationVisitor.dx = dx
    imageRotationAnimationFactory.animationFactoryInitializationVisitor.dy = dy
    imageRotationAnimationFactory.animationFactoryInitializationVisitor.originalDx = dx
    imageRotationAnimationFactory.animationFactoryInitializationVisitor.originalDy = dy
    return imageRotationAnimationFactory

func jinit_AllBinaryJ2SEImageRotationAnimationFactory_6(image, width, height, angleIncrement, animationBehaviorFactory, resizeCanvasForRotation):
    super.jinit_BaseImageAnimationFactory_7(image, PrimitiveIntUtil.getArrayInstance_0(), width, height, 0, 0, animationBehaviorFactory)
    self.jfields_AllBinaryJ2SEImageRotationAnimationFactory()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.angleIncrementP = angleIncrement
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
    var imageCopyUtil = ImageCopyUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var canvasImage = getCanvasImage_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var scaledImage = self.animationFactoryImageScaleUtil.createImage_5(canvasImage, self.animationFactoryInitializationVisitor.width, self.animationFactoryInitializationVisitor.height, self.scaleProperties.scaleWidth, self.scaleProperties.scaleHeight)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var openGLUtil = OpenGLUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    scaledImage = openGLUtil.addImage_1(scaledImage)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var copyOfScaledImage = imageCopyUtil.createImageForRotation_1(scaledImage)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if ((self.animationFactoryInitializationVisitor.dx != 0) or (self.animationFactoryInitializationVisitor.dy != 0)):
        self.animationFactoryImageScaleUtil.processAdjust_1(self)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return AllBinaryAdjustedJ2SEImageRotationAnimation.new().jinit_AllBinaryAdjustedJ2SEImageRotationAnimation_7(scaledImage, copyOfScaledImage, AngleInfo.getInstance_1(self.angleIncrementP), AngleFactory.getInstance_0().TOTAL_ANGLE, self.animationFactoryInitializationVisitor.dx, self.animationFactoryInitializationVisitor.dy, self.animationBehaviorFactory.getOrCreateInstance_0())
    else:
        return AllBinaryJ2SEImageRotationAnimation.new().jinit_AllBinaryJ2SEImageRotationAnimation_5(scaledImage, copyOfScaledImage, AngleInfo.getInstance_1(self.angleIncrementP), AngleFactory.getInstance_0().TOTAL_ANGLE, self.animationBehaviorFactory.getOrCreateInstance_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func getAngleIncrement_0():
    return self.angleIncrementP

