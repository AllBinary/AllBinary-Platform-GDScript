# Generated Code Do Not Modify
# package org.allbinary.animation.image
class_name AllBinaryHTMLImageRotationAnimationFactory
extends BaseImageAnimationFactory

const jinterfaces_AllBinaryHTMLImageRotationAnimationFactory = " "
const jclassname_AllBinaryHTMLImageRotationAnimationFactory = "org.allbinary.animation.image.AllBinaryHTMLImageRotationAnimationFactory"
var angleIncrement = 0

func jfields_AllBinaryHTMLImageRotationAnimationFactory():
    return self

static func createFactoryADXY_7(image, width, height, dx, dy, angleIncrement, animationBehaviorFactory):
    var htmlImageRotationAnimationFactory = AllBinaryHTMLImageRotationAnimationFactory.new().jinit_AllBinaryHTMLImageRotationAnimationFactory_5(image, width, height, angleIncrement, animationBehaviorFactory)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    htmlImageRotationAnimationFactory.init_2(dx, dy)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return htmlImageRotationAnimationFactory

func jinit_AllBinaryHTMLImageRotationAnimationFactory_5(image, width, height, angleIncrement, animationBehaviorFactory):
    super.jinit_BaseImageAnimationFactory_7(image, PrimitiveIntUtil.getArrayInstance_0(), width, height, 0, 0, animationBehaviorFactory)
    self.jfields_AllBinaryHTMLImageRotationAnimationFactory()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.angleIncrement = angleIncrement
    return self

func init_2(dx, dy):
    self.animationFactoryInitializationVisitor.dx = dx
    self.animationFactoryInitializationVisitor.dy = dy
    self.animationFactoryInitializationVisitor.originalDx = dx
    self.animationFactoryInitializationVisitor.originalDy = dy

func getInstance_1(instanceId):
    var scaledImage = self.animationFactoryImageScaleUtil.createImage_5(getImage_0(), self.animationFactoryInitializationVisitor.width, self.animationFactoryInitializationVisitor.height, self.scaleProperties.scaleWidth, self.scaleProperties.scaleHeight)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var copyOfScaledImage = ImageCopyUtil.getInstance_0().createImage_1(scaledImage)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if ((self.animationFactoryInitializationVisitor.dx != 0) or (self.animationFactoryInitializationVisitor.dy != 0)):
        self.animationFactoryImageScaleUtil.processAdjust_1(self)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return AllBinaryAdjustedHTMLImageRotationAnimation.new().jinit_AllBinaryAdjustedHTMLImageRotationAnimation_7(scaledImage, copyOfScaledImage, AngleInfo.getInstance_1(getAngleIncrement_0()), AngleFactory.getInstance_0().TOTAL_ANGLE, self.animationFactoryInitializationVisitor.dx, self.animationFactoryInitializationVisitor.dy, self.animationBehaviorFactory.getOrCreateInstance_0())
    else:
        return AllBinaryHTMLImageRotationAnimation.new().jinit_AllBinaryHTMLImageRotationAnimation_5(scaledImage, copyOfScaledImage, AngleInfo.getInstance_1(self.angleIncrement), AngleFactory.getInstance_0().TOTAL_ANGLE, self.animationBehaviorFactory.getOrCreateInstance_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func getAngleIncrement_0():
    return self.angleIncrement

