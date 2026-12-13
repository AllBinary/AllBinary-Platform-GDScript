# Generated Code Do Not Modify
# package org.allbinary.animation.image
class_name LazyImageRotationAnimationFactory
extends JObject

const jinterfaces_LazyImageRotationAnimationFactory = " AnimationInterfaceFactoryInterface "
const jclassname_LazyImageRotationAnimationFactory = "org.allbinary.animation.image.LazyImageRotationAnimationFactory"
var layoutIndex = 0
var animationInterfaceFactoryInterface = null
var scaleProperties = null

func jfields_LazyImageRotationAnimationFactory():
    self.scaleProperties = ScaleProperties.jget_instance()
    return self

func jinit_LazyImageRotationAnimationFactory_3(layoutIndex, associatedLazyAnimationId, animationInterfaceFactoryInterface):
    super.jinit_JObject_0()
    self.jfields_LazyImageRotationAnimationFactory()
    self.layoutIndex = layoutIndex
    self.animationInterfaceFactoryInterface = animationInterfaceFactoryInterface
    ImageCacheFactory.getInstance_0().hasAnyLazyAnimationFactories = true
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if J.jsame(self.animationInterfaceFactoryInterface.animationBehaviorFactory, AnimationBehaviorFactory.getInstance_0()):
        ForcedLogUtil.log_2("Using default AnimationBehaviorFactory with IndexedAnimationFactory", self)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getInstance_1(instanceId):
    if self.animationInterfaceFactoryInterface.getImage_0().isReady_0():
        self.animationInterfaceFactoryInterface.setInitialScale_1(self.scaleProperties)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return self.animationInterfaceFactoryInterface.getInstance_1(instanceId)
    else:
        return LazyImageRotationAnimation.new().jinit_LazyImageRotationAnimation_5(self.layoutIndex, instanceId, self.scaleProperties, self.animationInterfaceFactoryInterface, self.animationInterfaceFactoryInterface.animationBehaviorFactory.getOrCreateInstance_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func setInitialScale_1(scaleProperties):
    self.scaleProperties = scaleProperties

