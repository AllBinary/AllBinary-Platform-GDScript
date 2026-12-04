# Generated Code Do Not Modify
# package org.allbinary.game.layer
class_name RTSLayerLogHelper
extends JObject

const jinterfaces_RTSLayerLogHelper = " "
const jclassname_RTSLayerLogHelper = "org.allbinary.game.layer.RTSLayerLogHelper"
static var instance = null
static func jget_instance():
    jclinit_RTSLayerLogHelper()
    return instance
static func jset_instance(value):
    jclinit_RTSLayerLogHelper()
    instance = value
    return value

static var jclinitstate_RTSLayerLogHelper = false
static func jclinit_RTSLayerLogHelper():
    if jclinitstate_RTSLayerLogHelper:
        return
    jclinitstate_RTSLayerLogHelper = true
    instance = RTSLayerLogHelper.new().jinit_RTSLayerLogHelper_0()

func jfields_RTSLayerLogHelper():
    return self

func jinit_RTSLayerLogHelper_0():
    jclinit_RTSLayerLogHelper()
    super.jinit_JObject_0()
    self.jfields_RTSLayerLogHelper()
    return self

static func getInstance_0():
    jclinit_RTSLayerLogHelper()
    return RTSLayerLogHelper.instance

func setClosestGeographicMapCellHistory_2(associatedAdvancedRTSGameLayer, pathsList):
    pass

func trackTo_5(associatedAdvancedRTSGameLayer, nextUnvisitedPathGeographicMapCellPosition, dx, dy, reason):
    pass

func turnTo_8(associatedAdvancedRTSGameLayer, dx, dy, angleInfo, angle, movementAngle, evading, targetAngle):
    pass

func doneMoving_1(associatedAdvancedRTSGameLayer):
    pass

func closeEnough_1(associatedAdvancedRTSGameLayer):
    pass

func movingLeft_1(associatedAdvancedRTSGameLayer):
    pass

func movingRight_1(associatedAdvancedRTSGameLayer):
    pass

func movingUp_1(associatedAdvancedRTSGameLayer):
    pass

func movingDown_1(associatedAdvancedRTSGameLayer):
    pass

func currentMoveEnded_1(associatedAdvancedRTSGameLayer):
    pass

func evade_1(associatedAdvancedRTSGameLayer):
    pass

func rotateLeft_1(associatedAdvancedRTSGameLayer):
    pass

func rotateRight_1(associatedAdvancedRTSGameLayer):
    pass

func handle_2(associatedAdvancedRTSGameLayer, movementAngle):
    pass

func noRotation_1(associatedAdvancedRTSGameLayer):
    pass

func notOnPath_4(associatedAdvancedRTSGameLayer, geographicMapCellHistory, currentGeographicMapCellPosition, pathList):
    pass

