# Generated Code Do Not Modify
# package org.allbinary.game.input
class_name SelectRTSLayerVisitorFactory
extends JObject

const jinterfaces_SelectRTSLayerVisitorFactory = " SelectRTSLayerVisitorFactoryInterface "
const jclassname_SelectRTSLayerVisitorFactory = "org.allbinary.game.input.SelectRTSLayerVisitorFactory"
static var instance = null
static func jget_instance():
    jclinit_SelectRTSLayerVisitorFactory()
    return instance
static func jset_instance(value):
    jclinit_SelectRTSLayerVisitorFactory()
    instance = value
    return value

static var jclinitstate_SelectRTSLayerVisitorFactory = false
static func jclinit_SelectRTSLayerVisitorFactory():
    if jclinitstate_SelectRTSLayerVisitorFactory:
        return
    jclinitstate_SelectRTSLayerVisitorFactory = true
    instance = SelectRTSLayerVisitorFactory.new().jinit_SelectRTSLayerVisitorFactory_0()

func jfields_SelectRTSLayerVisitorFactory():
    return self

static func getInstance_0():
    jclinit_SelectRTSLayerVisitorFactory()
    return SelectRTSLayerVisitorFactory.instance

func jinit_SelectRTSLayerVisitorFactory_0():
    jclinit_SelectRTSLayerVisitorFactory()
    super.jinit_JObject_0()
    self.jfields_SelectRTSLayerVisitorFactory()
    pass
    return self

func create_1(selectedRTSLayersPlayerGameInput):
    return SelectRTSLayerVisitor.new().jinit_SelectRTSLayerVisitor_0()

