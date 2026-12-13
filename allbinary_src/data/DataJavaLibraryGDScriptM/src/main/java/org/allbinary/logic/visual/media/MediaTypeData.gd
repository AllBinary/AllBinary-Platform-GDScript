# Generated Code Do Not Modify
# package org.allbinary.logic.visual.media
class_name MediaTypeData
extends JObject

const jinterfaces_MediaTypeData = " "
const jclassname_MediaTypeData = "org.allbinary.logic.visual.media.MediaTypeData"
var RESIZABLE_MEDIA = "RESIZABLE_MEDIA"
var NOT_RESIZABLE_MEDIA = "NOT_RESIZABLE_MEDIA"
static var instance = null
static func jget_instance():
    jclinit_MediaTypeData()
    return instance
static func jset_instance(value):
    jclinit_MediaTypeData()
    instance = value
    return value

static var jclinitstate_MediaTypeData = false
static func jclinit_MediaTypeData():
    if jclinitstate_MediaTypeData:
        return
    jclinitstate_MediaTypeData = true
    instance = MediaTypeData.new().jinit_MediaTypeData_0()

func jfields_MediaTypeData():
    return self

static func getInstance_0():
    jclinit_MediaTypeData()
    return MediaTypeData.instance

func jinit_MediaTypeData_0():
    jclinit_MediaTypeData()
    super.jinit_JObject_0()
    self.jfields_MediaTypeData()
    pass
    return self

