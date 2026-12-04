# Generated Code Do Not Modify
# package org.allbinary.game.layer
class_name NullRTSLayer
extends NullPathFindingLayer

const jinterfaces_NullRTSLayer = " RTSPlayerLayerInterface "
const jclassname_NullRTSLayer = "org.allbinary.game.layer.NullRTSLayer"
static var NULL_RTS_LAYER = null
static func jget_NULL_RTS_LAYER():
    jclinit_NullRTSLayer()
    return NULL_RTS_LAYER
static func jset_NULL_RTS_LAYER(value):
    jclinit_NullRTSLayer()
    NULL_RTS_LAYER = value
    return value

static var jclinitstate_NullRTSLayer = false
static func jclinit_NullRTSLayer():
    if jclinitstate_NullRTSLayer:
        return
    jclinitstate_NullRTSLayer = true
    NULL_RTS_LAYER = NullRTSLayer.new().jinit_NullRTSLayer_0()

func jfields_NullRTSLayer():
    return self

func jinit_NullRTSLayer_0():
    jclinit_NullRTSLayer()
    super.jinit_NullPathFindingLayer_0()
    self.jfields_NullRTSLayer()
    return self

func getName_0():
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
    return J.jnil()

func processInput_1(layerManager):
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
    return

func initInputProcessors_0():
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
    return

func getGameNotificationHud_0():
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
    return J.jnil()

func getCurrentScrollSelectionForm_0():
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
    return J.jnil()

func setCurrentScrollSelectionForm_1(currentScrollSelectionForm):
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
    return

func getBuildingScrollSelectionForm_0():
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
    return J.jnil()

func getPlayerGameInput_0():
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
    return J.jnil()

func onEvent_1(eventObject):
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
    return

func onDestroyed_1(destroyedEvent):
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
    return

func processTick_1(allBinaryLayerManager):
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
    return

func getCapital_0():
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
    return J.jnil()

func getRTSFormInput_0():
    return NullRTSFormInputFactory.getInstance_0()

func add_1(sound):
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
    return

func getPlayerOwnedRTSLayers_0():
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
    return J.jnil()

func implmentsArtificialIntelligenceCompositeInterface_0():
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
    return false

