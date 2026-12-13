# Generated Code Do Not Modify
# package org.allbinary.game.layer.unit
class_name DecalAnimationInterfaceFactory
extends JObject

const jinterfaces_DecalAnimationInterfaceFactory = " "
const jclassname_DecalAnimationInterfaceFactory = "org.allbinary.game.layer.unit.DecalAnimationInterfaceFactory"
static var instance = null
static func jget_instance():
    jclinit_DecalAnimationInterfaceFactory()
    return instance
static func jset_instance(value):
    jclinit_DecalAnimationInterfaceFactory()
    instance = value
    return value

static var jclinitstate_DecalAnimationInterfaceFactory = false
static func jclinit_DecalAnimationInterfaceFactory():
    if jclinitstate_DecalAnimationInterfaceFactory:
        return
    jclinitstate_DecalAnimationInterfaceFactory = true
    instance = DecalAnimationInterfaceFactory.new().jinit_DecalAnimationInterfaceFactory_0()

func jfields_DecalAnimationInterfaceFactory():
    return self

func jinit_DecalAnimationInterfaceFactory_0():
    jclinit_DecalAnimationInterfaceFactory()
    super.jinit_JObject_0()
    self.jfields_DecalAnimationInterfaceFactory()
    return self

static func getInstance_0():
    jclinit_DecalAnimationInterfaceFactory()
    return DecalAnimationInterfaceFactory.instance

func getAnimationFactory_2(basicGameResources, basicColor):
    var animationInterfaceFactoryInterface = null
    if J.jsame(basicColor, BasicColorFactory.getInstance_0().RED):
        animationInterfaceFactoryInterface = FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance_0().get_1(basicGameResources.RESOURCE)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    else:
        animationInterfaceFactoryInterface = NullRotationAnimationFactory.getFactoryInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return animationInterfaceFactoryInterface

