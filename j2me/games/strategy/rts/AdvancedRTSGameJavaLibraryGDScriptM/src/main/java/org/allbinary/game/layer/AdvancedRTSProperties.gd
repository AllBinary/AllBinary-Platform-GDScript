# Generated Code Do Not Modify
# package org.allbinary.game.layer
class_name AdvancedRTSProperties
extends JObject

const jinterfaces_AdvancedRTSProperties = " "
const jclassname_AdvancedRTSProperties = "org.allbinary.game.layer.AdvancedRTSProperties"
var shakeListener = null
var vibration = null
var duration = 0
var waypointBehaviorBase = null

func jfields_AdvancedRTSProperties():
    return self

static func createPropertiesSimulated_0():
    return AdvancedRTSProperties.new().jinit_AdvancedRTSProperties_4(NoShakeAnimationListener.jget_NO_SHAKE_ANIMATION_LISTENER(), AllBinaryNoVibration.jget_NO_VIBRATION(), 0, WaypointBehaviorBase.new().jinit_WaypointBehaviorBase_0())

static func createProperties_0():
    return AdvancedRTSProperties.new().jinit_AdvancedRTSProperties_4(ShakeAnimationListenerFactory.getInstance_0(), AllBinaryVibration.getInstance_0(), (((int(J.d_intValue_0(GameConfigurationCentral.getInstance_0().VIBRATION.getValue_0()) * 100) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), WaypointBehaviorBase.new().jinit_WaypointBehaviorBase_0())

func jinit_AdvancedRTSProperties_4(shakeListener, vibration, duration, waypointBehaviorBase):
    super.jinit_JObject_0()
    self.jfields_AdvancedRTSProperties()
    self.shakeListener = shakeListener
    self.vibration = vibration
    self.duration = duration
    self.waypointBehaviorBase = waypointBehaviorBase
    return self

