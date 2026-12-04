# Generated Code Do Not Modify
# package org.allbinary.game.layer
class_name VehicleFrictionProperties
extends FrictionProperties

const jinterfaces_VehicleFrictionProperties = " "
const jclassname_VehicleFrictionProperties = "org.allbinary.game.layer.VehicleFrictionProperties"
var TIRE_FRICTION_NOMINATOR = 0
var BRAKE_FRICTION_NOMINATOR = 0
var AIR_FRICTION_NOMINATOR = 0
var CRASH_FRICTION_NOMINATOR = 0

func jfields_VehicleFrictionProperties():
    return self

func jinit_VehicleFrictionProperties_4(tireFriction, brakeFriction, airFriction, crashFriction):
    super.jinit_FrictionProperties_0()
    self.jfields_VehicleFrictionProperties()
    self.TIRE_FRICTION_NOMINATOR = J.jint(FrictionData.getFrictionDenominator_0() - tireFriction)
    if JThrowable.pending != null: return self
    self.BRAKE_FRICTION_NOMINATOR = J.jint(FrictionData.getFrictionDenominator_0() - brakeFriction)
    if JThrowable.pending != null: return self
    self.AIR_FRICTION_NOMINATOR = J.jint(FrictionData.getFrictionDenominator_0() - airFriction)
    if JThrowable.pending != null: return self
    self.CRASH_FRICTION_NOMINATOR = J.jint(FrictionData.getFrictionDenominator_0() - crashFriction)
    if JThrowable.pending != null: return self
    return self

func getTireFrictionNominator_0():
    return self.TIRE_FRICTION_NOMINATOR

func getBrakeFrictionNominator_0():
    return self.BRAKE_FRICTION_NOMINATOR

func getAirFrictionNominator_0():
    return self.AIR_FRICTION_NOMINATOR

func getCrashFrictionNominator_0():
    return self.CRASH_FRICTION_NOMINATOR

