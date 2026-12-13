# Generated Code Do Not Modify
# package org.allbinary.logic.system.hardware.components.linux
class_name Video
extends JObject

const jinterfaces_Video = " HardwareComponentInterface VideoInterface "
const jclassname_Video = "org.allbinary.logic.system.hardware.components.linux.Video"
var data = null

func jfields_Video():
    return self

func jinit_Video_1(data):
    super.jinit_JObject_0()
    self.jfields_Video()
    self.data = data
    return self

func compareTo_1(componentInterface):
    return true

func toString_0():
    return self.data

