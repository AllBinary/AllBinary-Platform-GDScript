# Generated Code Do Not Modify
# package org.allbinary.game.layer.building
class_name SimulatedBuildingPropertiesFactory
extends BuildingPropertiesFactory

const jinterfaces_SimulatedBuildingPropertiesFactory = " "
const jclassname_SimulatedBuildingPropertiesFactory = "org.allbinary.game.layer.building.SimulatedBuildingPropertiesFactory"
static var instanceC = null
static func jget_instanceC():
    jclinit_SimulatedBuildingPropertiesFactory()
    return instanceC
static func jset_instanceC(value):
    jclinit_SimulatedBuildingPropertiesFactory()
    instanceC = value
    return value

static var jclinitstate_SimulatedBuildingPropertiesFactory = false
static func jclinit_SimulatedBuildingPropertiesFactory():
    if jclinitstate_SimulatedBuildingPropertiesFactory:
        return
    jclinitstate_SimulatedBuildingPropertiesFactory = true
    instanceC = SimulatedBuildingPropertiesFactory.new().jinit_SimulatedBuildingPropertiesFactory_0()

func jfields_SimulatedBuildingPropertiesFactory():
    return self

func jinit_SimulatedBuildingPropertiesFactory_0():
    jclinit_SimulatedBuildingPropertiesFactory()
    super.jinit_BuildingPropertiesFactory_0()
    self.jfields_SimulatedBuildingPropertiesFactory()
    return self

static func getInstance_0():
    jclinit_SimulatedBuildingPropertiesFactory()
    return SimulatedBuildingPropertiesFactory.instanceC

func getEfficiencyPerLevel_1(buildingLayer):
    return 0

func getDamageFloaters_1(buildingLayer):
    var damageFloaters = DamageFloaters.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    self.damageFloatersPaintableInterface = damageFloaters
    return damageFloaters

func getHealthBar_1(buildingLayer):
    return NullPaintable.getInstance_0()

func getHashtable_0():
    return StdUtil.getInstance_0().NULL_TABLE

func getTrackingEvent_1(buildingLayer):
    return TrackingEvent.new().jinit_TrackingEvent_1(TrackingEventHandler.getInstance_0())

