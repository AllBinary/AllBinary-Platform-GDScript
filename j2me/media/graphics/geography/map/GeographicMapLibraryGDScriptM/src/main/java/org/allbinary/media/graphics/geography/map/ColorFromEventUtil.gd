# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map
class_name ColorFromEventUtil
extends JObject

const jinterfaces_ColorFromEventUtil = " "
const jclassname_ColorFromEventUtil = "org.allbinary.media.graphics.geography.map.ColorFromEventUtil"
var YELLOW_pColorFromEventUtil = null
var COLOR_INT = 0
static var instance = null
static func jget_instance():
    jclinit_ColorFromEventUtil()
    return instance
static func jset_instance(value):
    jclinit_ColorFromEventUtil()
    instance = value
    return value

static var jclinitstate_ColorFromEventUtil = false
static func jclinit_ColorFromEventUtil():
    if jclinitstate_ColorFromEventUtil:
        return
    jclinitstate_ColorFromEventUtil = true
    instance = ColorFromEventUtil.new().jinit_ColorFromEventUtil_0()

func jfields_ColorFromEventUtil():
    self.YELLOW_pColorFromEventUtil = BasicColorFactory.getInstance_0().YELLOW
    self.COLOR_INT = self.YELLOW_pColorFromEventUtil.intValue_0()
    return self

func jinit_ColorFromEventUtil_0():
    jclinit_ColorFromEventUtil()
    super.jinit_JObject_0()
    self.jfields_ColorFromEventUtil()
    return self

static func getInstance_0():
    jclinit_ColorFromEventUtil()
    return ColorFromEventUtil.instance

func getForegroundColor_1(gameCanvasInterface):
    var color = self.YELLOW_pColorFromEventUtil
    var geographicMapCompositeInterface = gameCanvasInterface.getLayerManager_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface_0()[0]
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (geographicMapInterface != null):
        var foregroundBasicColor = geographicMapInterface.getForegroundBasicColor_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        color = foregroundBasicColor
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return color

