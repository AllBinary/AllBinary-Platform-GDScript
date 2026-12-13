# Generated Code Do Not Modify
# package org.allbinary.game.health
class_name HealthBarFactory
extends JObject

const jinterfaces_HealthBarFactory = " "
const jclassname_HealthBarFactory = "org.allbinary.game.health.HealthBarFactory"

func jfields_HealthBarFactory():
    return self

func jinit_HealthBarFactory_0():
    super.jinit_JObject_0()
    self.jfields_HealthBarFactory()
    return self

func getInstance_4(layerInterface, healthInterface, location, direction):
    if OpenGLFeatureUtil.getInstance_0().isAnyThreed_0():
        var featuredAnimationInterfaceFactoryInterfaceFactory = FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        var healthBarAnimationInterfaceFactory = featuredAnimationInterfaceFactoryInterfaceFactory.get_1(Health.jget_NAME())
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return HealthBar.new().jinit_HealthBar_4(layerInterface, healthInterface, healthBarAnimationInterfaceFactory.getInstanceByLocation_2(layerInterface, location), direction)
    else:
        return HealthBar.new().jinit_HealthBar_4(layerInterface, healthInterface, HealthBarTwodAnimation.new().jinit_HealthBarTwodAnimation_2(layerInterface, location), direction)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

