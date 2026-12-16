# Generated Code Do Not Modify
# package org.allbinary.game.input.form
class_name PrimaryWaypointHelper
extends JObject

const jinterfaces_PrimaryWaypointHelper = " "
const jclassname_PrimaryWaypointHelper = "org.allbinary.game.input.form.PrimaryWaypointHelper"
var waypointLayer_pPrimaryWaypointHelper = null
static var instance = null
static func jget_instance():
    jclinit_PrimaryWaypointHelper()
    return instance
static func jset_instance(value):
    jclinit_PrimaryWaypointHelper()
    instance = value
    return value

static var jclinitstate_PrimaryWaypointHelper = false
static func jclinit_PrimaryWaypointHelper():
    if jclinitstate_PrimaryWaypointHelper:
        return
    jclinitstate_PrimaryWaypointHelper = true
    instance = PrimaryWaypointHelper.new().jinit_PrimaryWaypointHelper_0()

func jfields_PrimaryWaypointHelper():
    self.waypointLayer_pPrimaryWaypointHelper = NullPathFindingLayer.jget_NULL_PATH_FINDING_LAYER()
    return self

static func getInstance_0():
    jclinit_PrimaryWaypointHelper()
    return PrimaryWaypointHelper.instance

func jinit_PrimaryWaypointHelper_0():
    jclinit_PrimaryWaypointHelper()
    super.jinit_JObject_0()
    self.jfields_PrimaryWaypointHelper()
    pass
    return self

func getWaypointLayer_0():
    return self.waypointLayer_pPrimaryWaypointHelper

func setWaypointLayer_1(waypointLayer):
    self.waypointLayer_pPrimaryWaypointHelper = waypointLayer

