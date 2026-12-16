# Generated Code Do Not Modify
# package org.allbinary.game.layer.building
class_name BuildingPropertiesFactory
extends JObject

const jinterfaces_BuildingPropertiesFactory = " "
const jclassname_BuildingPropertiesFactory = "org.allbinary.game.layer.building.BuildingPropertiesFactory"
var damageFloatersPaintableInterface = null
static var instance = null
static func jget_instance():
    jclinit_BuildingPropertiesFactory()
    return instance
static func jset_instance(value):
    jclinit_BuildingPropertiesFactory()
    instance = value
    return value

static var jclinitstate_BuildingPropertiesFactory = false
static func jclinit_BuildingPropertiesFactory():
    if jclinitstate_BuildingPropertiesFactory:
        return
    jclinitstate_BuildingPropertiesFactory = true
    instance = BuildingPropertiesFactory.new().jinit_BuildingPropertiesFactory_0()

func jfields_BuildingPropertiesFactory():
    self.damageFloatersPaintableInterface = NullPaintable.getInstance_0()
    return self

func jinit_BuildingPropertiesFactory_0():
    jclinit_BuildingPropertiesFactory()
    super.jinit_JObject_0()
    self.jfields_BuildingPropertiesFactory()
    return self

static func getInstance_0():
    jclinit_BuildingPropertiesFactory()
    return BuildingPropertiesFactory.instance

func getEfficiencyPerLevel_1(buildingLayer):
    return (((int(J.jdiv(10000, buildingLayer.getMaxLevel_0()) + J.jrem(10000, buildingLayer.getMaxLevel_0())) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)

func getDamageFloaters_1(buildingLayer):
    var damageFloaters = DamageFloaters.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if Features.getInstance_0().isFeature_1(GameFeatureFactory.getInstance_0().DAMAGE_FLOATERS):
        damageFloaters = PtsDamageFloaters.new().jinit_PtsDamageFloaters_1(buildingLayer)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        self.damageFloatersPaintableInterface = damageFloaters
    else:
        damageFloaters = DamageFloaters.new().jinit_DamageFloaters_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return damageFloaters

func getHealthBar_1(buildingLayer):
    var healthBar = NullPaintable.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if Features.getInstance_0().isFeature_1(GameFeatureFactory.getInstance_0().HEALTH_BARS):
        healthBar = HealthBar.new().jinit_HealthBar_4(buildingLayer, buildingLayer.getHealthInterface_0(), HealthBarTwodAnimation.new().jinit_HealthBarTwodAnimation_2(buildingLayer, BasicHudFactory.getInstance_0().BOTTOMLEFT), J.jint(-1))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return healthBar

func getHashtable_0():
    return StdUtil.getInstance_0().createHashtable_0()

func getTrackingEvent_1(buildingLayer):
    return TrackingEvent.new().jinit_TrackingEvent_1(buildingLayer)

