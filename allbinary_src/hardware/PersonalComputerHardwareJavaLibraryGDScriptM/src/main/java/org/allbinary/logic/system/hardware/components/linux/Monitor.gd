# Generated Code Do Not Modify
# package org.allbinary.logic.system.hardware.components.linux
class_name Monitor
extends JObject

const jinterfaces_Monitor = " HardwareComponentInterface MonitorInterface "
const jclassname_Monitor = "org.allbinary.logic.system.hardware.components.linux.Monitor"
var data = null

func jfields_Monitor():
    return self

func jinit_Monitor_1(data):
    super.jinit_JObject_0()
    self.jfields_Monitor()
    self.data = data
    return self

func compareTo_1(componentInterface):
    return true

func toString_0():
    return self.data

