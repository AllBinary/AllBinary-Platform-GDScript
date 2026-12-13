# Generated Code Do Not Modify
# package org.allbinary.logic.system.hardware.components.linux
class_name Usb
extends JObject

const jinterfaces_Usb = " HardwareComponentInterface UsbInterface "
const jclassname_Usb = "org.allbinary.logic.system.hardware.components.linux.Usb"
var data = null

func jfields_Usb():
    return self

func jinit_Usb_1(data):
    super.jinit_JObject_0()
    self.jfields_Usb()
    self.data = data
    return self

func compareTo_1(componentInterface):
    return true

func toString_0():
    return self.data

