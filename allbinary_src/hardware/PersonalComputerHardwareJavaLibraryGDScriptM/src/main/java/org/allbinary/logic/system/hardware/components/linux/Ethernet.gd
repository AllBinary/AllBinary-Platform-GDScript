# Generated Code Do Not Modify
# package org.allbinary.logic.system.hardware.components.linux
class_name Ethernet
extends JObject

const jinterfaces_Ethernet = " HardwareComponentInterface EthernetInterface "
const jclassname_Ethernet = "org.allbinary.logic.system.hardware.components.linux.Ethernet"
var data = null

func jfields_Ethernet():
    return self

func jinit_Ethernet_1(data):
    super.jinit_JObject_0()
    self.jfields_Ethernet()
    self.data = data
    return self

func compareTo_1(componentInterface):
    return true

func toString_0():
    return self.data

