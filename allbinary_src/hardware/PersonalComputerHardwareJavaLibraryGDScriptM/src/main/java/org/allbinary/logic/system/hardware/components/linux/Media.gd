# Generated Code Do Not Modify
# package org.allbinary.logic.system.hardware.components.linux
class_name Media
extends JObject

const jinterfaces_Media = " HardwareComponentInterface MediaInterface "
const jclassname_Media = "org.allbinary.logic.system.hardware.components.linux.Media"
var data = null

func jfields_Media():
    return self

func jinit_Media_1(data):
    super.jinit_JObject_0()
    self.jfields_Media()
    self.data = data
    return self

func compareTo_1(componentInterface):
    return true

func toString_0():
    return self.data

