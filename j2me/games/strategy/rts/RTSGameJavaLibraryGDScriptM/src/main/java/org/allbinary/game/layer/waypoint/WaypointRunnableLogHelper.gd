# Generated Code Do Not Modify
# package org.allbinary.game.layer.waypoint
class_name WaypointRunnableLogHelper
extends JObject

const jinterfaces_WaypointRunnableLogHelper = " "
const jclassname_WaypointRunnableLogHelper = "org.allbinary.game.layer.waypoint.WaypointRunnableLogHelper"
static var instance = null
static func jget_instance():
    jclinit_WaypointRunnableLogHelper()
    return instance
static func jset_instance(value):
    jclinit_WaypointRunnableLogHelper()
    instance = value
    return value

static var jclinitstate_WaypointRunnableLogHelper = false
static func jclinit_WaypointRunnableLogHelper():
    if jclinitstate_WaypointRunnableLogHelper:
        return
    jclinitstate_WaypointRunnableLogHelper = true
    instance = WaypointRunnableLogHelper.new().jinit_WaypointRunnableLogHelper_0()

func jfields_WaypointRunnableLogHelper():
    return self

func jinit_WaypointRunnableLogHelper_0():
    jclinit_WaypointRunnableLogHelper()
    super.jinit_JObject_0()
    self.jfields_WaypointRunnableLogHelper()
    return self

static func getInstance_0():
    jclinit_WaypointRunnableLogHelper()
    return WaypointRunnableLogHelper.instance

func start_1(pathFindingLayerInterface):
    pass

func end_1(pathFindingLayerInterface):
    pass

