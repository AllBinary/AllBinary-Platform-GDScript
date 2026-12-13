# Generated Code Do Not Modify
# package org.allbinary.logic.system.hardware.components.linux
class_name Bridge
extends JObject

const jinterfaces_Bridge = " HardwareComponentInterface BridgeInterface "
const jclassname_Bridge = "org.allbinary.logic.system.hardware.components.linux.Bridge"
var data = null

func jfields_Bridge():
    return self

func jinit_Bridge_1(data):
    super.jinit_JObject_0()
    self.jfields_Bridge()
    self.data = data
    return self

func compareTo_1(componentInterface):
    return true

func toString_0():
    return self.data

