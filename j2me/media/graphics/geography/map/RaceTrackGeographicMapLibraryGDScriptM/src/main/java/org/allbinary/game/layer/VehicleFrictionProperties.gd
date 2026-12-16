# Generated Code Do Not Modify
# package org.allbinary.game.layer
class_name VehicleFrictionProperties
extends FrictionProperties

const jinterfaces_VehicleFrictionProperties = " "
const jclassname_VehicleFrictionProperties = "org.allbinary.game.layer.VehicleFrictionProperties"
var TIRE_FRICTION_NOMINATOR_pVehicleFrictionProperties = 0
var BRAKE_FRICTION_NOMINATOR_pVehicleFrictionProperties = 0
var AIR_FRICTION_NOMINATOR_pVehicleFrictionProperties = 0
var CRASH_FRICTION_NOMINATOR_pVehicleFrictionProperties = 0

func jfields_VehicleFrictionProperties():
    return self

func jinit_VehicleFrictionProperties_4(tireFriction, brakeFriction, airFriction, crashFriction):
    super.jinit_FrictionProperties_0()
    self.jfields_VehicleFrictionProperties()
    self.TIRE_FRICTION_NOMINATOR_pVehicleFrictionProperties = (((int(FrictionData.getFrictionDenominator_0() - tireFriction) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.BRAKE_FRICTION_NOMINATOR_pVehicleFrictionProperties = (((int(FrictionData.getFrictionDenominator_0() - brakeFriction) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.AIR_FRICTION_NOMINATOR_pVehicleFrictionProperties = (((int(FrictionData.getFrictionDenominator_0() - airFriction) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.CRASH_FRICTION_NOMINATOR_pVehicleFrictionProperties = (((int(FrictionData.getFrictionDenominator_0() - crashFriction) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getTireFrictionNominator_0():
    return self.TIRE_FRICTION_NOMINATOR_pVehicleFrictionProperties

func getBrakeFrictionNominator_0():
    return self.BRAKE_FRICTION_NOMINATOR_pVehicleFrictionProperties

func getAirFrictionNominator_0():
    return self.AIR_FRICTION_NOMINATOR_pVehicleFrictionProperties

func getCrashFrictionNominator_0():
    return self.CRASH_FRICTION_NOMINATOR_pVehicleFrictionProperties

