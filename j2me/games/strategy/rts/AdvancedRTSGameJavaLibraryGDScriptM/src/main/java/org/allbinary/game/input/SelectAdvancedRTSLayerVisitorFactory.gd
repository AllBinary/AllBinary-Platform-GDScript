# Generated Code Do Not Modify
# package org.allbinary.game.input
class_name SelectAdvancedRTSLayerVisitorFactory
extends JObject

const jinterfaces_SelectAdvancedRTSLayerVisitorFactory = " SelectRTSLayerVisitorFactoryInterface "
const jclassname_SelectAdvancedRTSLayerVisitorFactory = "org.allbinary.game.input.SelectAdvancedRTSLayerVisitorFactory"
static var instance = null
static func jget_instance():
    jclinit_SelectAdvancedRTSLayerVisitorFactory()
    return instance
static func jset_instance(value):
    jclinit_SelectAdvancedRTSLayerVisitorFactory()
    instance = value
    return value

static var jclinitstate_SelectAdvancedRTSLayerVisitorFactory = false
static func jclinit_SelectAdvancedRTSLayerVisitorFactory():
    if jclinitstate_SelectAdvancedRTSLayerVisitorFactory:
        return
    jclinitstate_SelectAdvancedRTSLayerVisitorFactory = true
    instance = SelectAdvancedRTSLayerVisitorFactory.new().jinit_SelectAdvancedRTSLayerVisitorFactory_0()

func jfields_SelectAdvancedRTSLayerVisitorFactory():
    return self

static func getInstance_0():
    jclinit_SelectAdvancedRTSLayerVisitorFactory()
    return SelectAdvancedRTSLayerVisitorFactory.instance

func jinit_SelectAdvancedRTSLayerVisitorFactory_0():
    jclinit_SelectAdvancedRTSLayerVisitorFactory()
    super.jinit_JObject_0()
    self.jfields_SelectAdvancedRTSLayerVisitorFactory()
    pass
    return self

func create_1(selectedRTSLayersPlayerGameInput):
    return SelectAdvancedRTSLayerVisitor.new().jinit_SelectAdvancedRTSLayerVisitor_1(selectedRTSLayersPlayerGameInput)

