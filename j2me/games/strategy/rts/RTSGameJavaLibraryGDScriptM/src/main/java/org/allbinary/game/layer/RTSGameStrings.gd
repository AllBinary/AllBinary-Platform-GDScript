# Generated Code Do Not Modify
# package org.allbinary.game.layer
class_name RTSGameStrings
extends JObject

const jinterfaces_RTSGameStrings = " "
const jclassname_RTSGameStrings = "org.allbinary.game.layer.RTSGameStrings"
var DRAG_TO_SPOT = "Please Drag"
var NOT_YOURS = "Not Yours"
var NEW_UNIT = "New Unit"
var NEW_WAYPOINT = "New Waypoint"
var BUILDING = "Building"
var UPGRADE = "Upgrading"
var DOWNGRADE = "Downgrading"
var NO_MONEY = "Not Enough Money"
var SPOT_TAKEN = "Spot Taken"
var BUILDING_COLLISION = "Building Collision"
var STRUCTURE_TO_CLOSE = "Building To Close"
var MAP_EDGE = "Map Edge"
var ROAD_COLLISION = "Road Collision"
var SELECT_BUILD_SPOT = "Select Build Spot"
var BUILD_ON_PATH = "Not On Path"
var DRAGGABLE = "Draggable"
static var instance = null
static func jget_instance():
    jclinit_RTSGameStrings()
    return instance
static func jset_instance(value):
    jclinit_RTSGameStrings()
    instance = value
    return value

static var jclinitstate_RTSGameStrings = false
static func jclinit_RTSGameStrings():
    if jclinitstate_RTSGameStrings:
        return
    jclinitstate_RTSGameStrings = true
    instance = RTSGameStrings.new().jinit_RTSGameStrings_0()

func jfields_RTSGameStrings():
    return self

func jinit_RTSGameStrings_0():
    jclinit_RTSGameStrings()
    super.jinit_JObject_0()
    self.jfields_RTSGameStrings()
    return self

static func getInstance_0():
    jclinit_RTSGameStrings()
    return RTSGameStrings.instance

