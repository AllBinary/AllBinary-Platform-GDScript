# Generated Code Do Not Modify
# package org.allbinary.logic.system.hardware.components.linux
class_name HardDriveController
extends JObject

const jinterfaces_HardDriveController = " HardwareComponentInterface HardDriveControllerInterface "
const jclassname_HardDriveController = "org.allbinary.logic.system.hardware.components.linux.HardDriveController"
var data = null

func jfields_HardDriveController():
    return self

func jinit_HardDriveController_1(data):
    super.jinit_JObject_0()
    self.jfields_HardDriveController()
    self.data = data
    return self

func compareTo_1(componentInterface):
    return true

func toString_0():
    return self.data

