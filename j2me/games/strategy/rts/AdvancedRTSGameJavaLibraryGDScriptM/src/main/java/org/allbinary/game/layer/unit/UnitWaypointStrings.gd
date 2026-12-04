# Generated Code Do Not Modify
# package org.allbinary.game.layer.unit
class_name UnitWaypointStrings
extends JObject

const jinterfaces_UnitWaypointStrings = " "
const jclassname_UnitWaypointStrings = "org.allbinary.game.layer.unit.UnitWaypointStrings"
var PATHING = "Pathing"
var WANDERING = "Order?"
var THINKING = "Thinking"
var THINKING_ABOUT_TARGET = "Hmmm"
var TARGET = "Target"
var KILL = "Kill!"
var STOP = "Stop"
var WAYPOINT_DESTROYED_SHORT = "Uh Oh"
var WAYPOINT_DESTROYED = "Waypoint Destroyed"
var ALL_VISITED_SHORT = "Arrived"
var ALL_VISITED = "All Visited"
var ALREADY_THERE_SHORT = "Again?"
var ALREADY_THERE = "Already There"
var NEXT_PATH_NODE = null
var _ALL_VISITED_SHORT = " Arrived"
var _ALREADY_THERE_SHORT = " Again?"
var VISITED_MOST_OF_THE_PATH = " visited most of the path"
var RETURNING_AS_WAYPOINT_PATH_LIST = " returning as waypointPathsList was runningWaypointPathList"
static var instance = null
static func jget_instance():
    jclinit_UnitWaypointStrings()
    return instance
static func jset_instance(value):
    jclinit_UnitWaypointStrings()
    instance = value
    return value

static var jclinitstate_UnitWaypointStrings = false
static func jclinit_UnitWaypointStrings():
    if jclinitstate_UnitWaypointStrings:
        return
    jclinitstate_UnitWaypointStrings = true
    instance = UnitWaypointStrings.new().jinit_UnitWaypointStrings_0()

func jfields_UnitWaypointStrings():
    self.NEXT_PATH_NODE = (J.jstrs(CommonLabels.getInstance_0().NEXT) + J.jstrs(" Path Node"))
    return self

func jinit_UnitWaypointStrings_0():
    jclinit_UnitWaypointStrings()
    super.jinit_JObject_0()
    self.jfields_UnitWaypointStrings()
    return self

static func getInstance_0():
    jclinit_UnitWaypointStrings()
    return UnitWaypointStrings.instance

