# Generated Code Do Not Modify
# package org.allbinary.game.layer
class_name RTSLayer2LogHelper
extends JObject

const jinterfaces_RTSLayer2LogHelper = " "
const jclassname_RTSLayer2LogHelper = "org.allbinary.game.layer.RTSLayer2LogHelper"
static var instance = null
static func jget_instance():
    jclinit_RTSLayer2LogHelper()
    return instance
static func jset_instance(value):
    jclinit_RTSLayer2LogHelper()
    instance = value
    return value

static var jclinitstate_RTSLayer2LogHelper = false
static func jclinit_RTSLayer2LogHelper():
    if jclinitstate_RTSLayer2LogHelper:
        return
    jclinitstate_RTSLayer2LogHelper = true
    instance = RTSLayer2LogHelper.new().jinit_RTSLayer2LogHelper_0()

func jfields_RTSLayer2LogHelper():
    return self

func jinit_RTSLayer2LogHelper_0():
    jclinit_RTSLayer2LogHelper()
    super.jinit_JObject_0()
    self.jfields_RTSLayer2LogHelper()
    return self

static func getInstance_0():
    jclinit_RTSLayer2LogHelper()
    return RTSLayer2LogHelper.instance

func steeringUp_1(pathFindingLayerInterface):
    pass

func steeringFireOrStop_1(pathFindingLayerInterface):
    pass

func buildingAbove_1(pathFindingLayerInterface):
    pass

func buildingChaseLeft_2(pathFindingLayerInterface, angle):
    pass

func buildingChaseRight_2(pathFindingLayerInterface, angle):
    pass

func buildingDown_1(pathFindingLayerInterface):
    pass

func buildingChaseDown_2(pathFindingLayerInterface, angle):
    pass

func buildingChaseUp_2(pathFindingLayerInterface, angle):
    pass

func buildingLeft_0():
    pass

func buildingRight_0():
    pass

