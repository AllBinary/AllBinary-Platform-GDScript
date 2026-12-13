# Generated Code Do Not Modify
# package org.allbinary.logic.system.hardware.components.linux
class_name PCI
extends JObject

const jinterfaces_PCI = " HardwareComponentInterface VideoInterface "
const jclassname_PCI = "org.allbinary.logic.system.hardware.components.linux.PCI"
var data = null

func jfields_PCI():
    return self

func jinit_PCI_1(data):
    super.jinit_JObject_0()
    self.jfields_PCI()
    self.data = data
    return self

func compareTo_1(componentInterface):
    return true

func toString_0():
    return self.data

