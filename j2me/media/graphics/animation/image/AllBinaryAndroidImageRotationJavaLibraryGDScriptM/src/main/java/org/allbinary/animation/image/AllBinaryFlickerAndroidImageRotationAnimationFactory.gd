# Generated Code Do Not Modify
# package org.allbinary.animation.image
class_name AllBinaryFlickerAndroidImageRotationAnimationFactory
extends JObject

const jinterfaces_AllBinaryFlickerAndroidImageRotationAnimationFactory = " AnimationInterfaceFactoryInterface "
const jclassname_AllBinaryFlickerAndroidImageRotationAnimationFactory = "org.allbinary.animation.image.AllBinaryFlickerAndroidImageRotationAnimationFactory"
var image = null
var angleIncrement = 0
var animationBehaviorFactory = null

func jfields_AllBinaryFlickerAndroidImageRotationAnimationFactory():
    self.image = NullImage.jget_NULL_IMAGE()
    return self

func jinit_AllBinaryFlickerAndroidImageRotationAnimationFactory_5(image, width, height, angleIncrement, animationBehaviorFactory):
    super.jinit_JObject_0()
    self.jfields_AllBinaryFlickerAndroidImageRotationAnimationFactory()
    setImage_1(image)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.angleIncrement = angleIncrement
    self.animationBehaviorFactory = animationBehaviorFactory
    return self

func getInstance_1(instanceId):
    var image = ImageCopyUtil.getInstance_0().createImage_1(getImage_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return AllBinaryFlickerAndroidImageRotationAnimation.new().jinit_AllBinaryFlickerAndroidImageRotationAnimation_5(getImage_0(), image, AngleInfo.getInstance_1(self.angleIncrement), AngleFactory.getInstance_0().TOTAL_ANGLE, self.animationBehaviorFactory.getOrCreateInstance_0())

func getAngleIncrement_0():
    return self.angleIncrement

func setImage_1(image):
    self.image = image

func getImage_0():
    return self.image

func setInitialScale_1(scaleProperties):
    pass

