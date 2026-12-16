# Generated Code Do Not Modify
# package org.allbinary.game.layer
class_name VehicleProperties
extends JObject

const jinterfaces_VehicleProperties = " "
const jclassname_VehicleProperties = "org.allbinary.game.layer.VehicleProperties"
var velocityProperties_pVehicleProperties = null
var vehicleFrictionProperties_pVehicleProperties = null

func jfields_VehicleProperties():
    return self

func jinit_VehicleProperties_2(velocityProperties, vehicleFrictionProperties):
    super.jinit_JObject_0()
    self.jfields_VehicleProperties()
    self.velocityProperties_pVehicleProperties = velocityProperties
    self.vehicleFrictionProperties_pVehicleProperties = vehicleFrictionProperties
    return self

func getVehicleFrictionProperties_0():
    return self.vehicleFrictionProperties_pVehicleProperties

func setVehicleFrictionProperties_1(vehicleFrictionProperties):
    self.vehicleFrictionProperties_pVehicleProperties = vehicleFrictionProperties

func getVelocityProperties_0():
    return self.velocityProperties_pVehicleProperties

