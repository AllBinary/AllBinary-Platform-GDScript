# Generated Code Do Not Modify
# package org.allbinary.game.layer
class_name VehicleProperties
extends JObject

const jinterfaces_VehicleProperties = " "
const jclassname_VehicleProperties = "org.allbinary.game.layer.VehicleProperties"
var velocityProperties = null
var vehicleFrictionProperties = null

func jfields_VehicleProperties():
    return self

func jinit_VehicleProperties_2(velocityProperties, vehicleFrictionProperties):
    super.jinit_JObject_0()
    self.jfields_VehicleProperties()
    self.velocityProperties = velocityProperties
    self.vehicleFrictionProperties = vehicleFrictionProperties
    return self

func getVehicleFrictionProperties_0():
    return self.vehicleFrictionProperties

func setVehicleFrictionProperties_1(vehicleFrictionProperties):
    self.vehicleFrictionProperties = vehicleFrictionProperties

func getVelocityProperties_0():
    return self.velocityProperties

