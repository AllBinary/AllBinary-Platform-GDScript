# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map
class_name PathData
extends JObject

const jinterfaces_PathData = " "
const jclassname_PathData = "org.allbinary.media.graphics.geography.map.PathData"
var OFFSET = 400
static var instance = null
static func jget_instance():
    jclinit_PathData()
    return instance
static func jset_instance(value):
    jclinit_PathData()
    instance = value
    return value

static var jclinitstate_PathData = false
static func jclinit_PathData():
    if jclinitstate_PathData:
        return
    jclinitstate_PathData = true
    instance = PathData.new().jinit_PathData_0()

func jfields_PathData():
    return self

func jinit_PathData_0():
    jclinit_PathData()
    super.jinit_JObject_0()
    self.jfields_PathData()
    return self

static func getInstance_0():
    jclinit_PathData()
    return PathData.instance

