# Generated Code Do Not Modify
# package org.allbinary.game.layer.waypoint
class_name WaypointInfoHudPaintableSingleton
extends JObject

const jinterfaces_WaypointInfoHudPaintableSingleton = " "
const jclassname_WaypointInfoHudPaintableSingleton = "org.allbinary.game.layer.waypoint.WaypointInfoHudPaintableSingleton"
static var instance = null
static func jget_instance():
    jclinit_WaypointInfoHudPaintableSingleton()
    return instance
static func jset_instance(value):
    jclinit_WaypointInfoHudPaintableSingleton()
    instance = value
    return value

static var jclinitstate_WaypointInfoHudPaintableSingleton = false
static func jclinit_WaypointInfoHudPaintableSingleton():
    if jclinitstate_WaypointInfoHudPaintableSingleton:
        return
    jclinitstate_WaypointInfoHudPaintableSingleton = true
    instance = WaypointInfoHudPaintable.new().jinit_WaypointInfoHudPaintable_0()

func jfields_WaypointInfoHudPaintableSingleton():
    return self

func jinit_WaypointInfoHudPaintableSingleton_0():
    jclinit_WaypointInfoHudPaintableSingleton()
    super.jinit_JObject_0()
    self.jfields_WaypointInfoHudPaintableSingleton()
    return self

static func getInstance_0():
    jclinit_WaypointInfoHudPaintableSingleton()
    return WaypointInfoHudPaintableSingleton.instance

