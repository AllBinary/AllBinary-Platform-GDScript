# Generated Code Do Not Modify
# package org.allbinary.game.layer
class_name AdvancedRTSLayerUtil
extends JObject

const jinterfaces_AdvancedRTSLayerUtil = " "
const jclassname_AdvancedRTSLayerUtil = "org.allbinary.game.layer.AdvancedRTSLayerUtil"
static var instance = null
static func jget_instance():
    jclinit_AdvancedRTSLayerUtil()
    return instance
static func jset_instance(value):
    jclinit_AdvancedRTSLayerUtil()
    instance = value
    return value

static var jclinitstate_AdvancedRTSLayerUtil = false
static func jclinit_AdvancedRTSLayerUtil():
    if jclinitstate_AdvancedRTSLayerUtil:
        return
    jclinitstate_AdvancedRTSLayerUtil = true
    instance = AdvancedRTSLayerUtil.new().jinit_AdvancedRTSLayerUtil_0()

func jfields_AdvancedRTSLayerUtil():
    return self

func jinit_AdvancedRTSLayerUtil_0():
    jclinit_AdvancedRTSLayerUtil()
    super.jinit_JObject_0()
    self.jfields_AdvancedRTSLayerUtil()
    return self

static func getInstance_0():
    jclinit_AdvancedRTSLayerUtil()
    return AdvancedRTSLayerUtil.instance

func createFakeRTSLayerHashtable_1(baseRaceTrackGeographicMap):
    var hashtable = RTSLayerUtil.getInstance_0().createFakeRTSLayerHashtable_1(baseRaceTrackGeographicMap)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashtable.put_2(WorkWaypoint.jget_ID(), SmallIntegerSingletonFactory.getInstance_0().getAt_1(50))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return hashtable

