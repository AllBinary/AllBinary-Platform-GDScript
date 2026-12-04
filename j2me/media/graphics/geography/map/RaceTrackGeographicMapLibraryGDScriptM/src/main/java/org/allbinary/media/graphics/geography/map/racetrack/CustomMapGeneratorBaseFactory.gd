# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.racetrack
class_name CustomMapGeneratorBaseFactory
extends JObject

const jinterfaces_CustomMapGeneratorBaseFactory = " "
const jclassname_CustomMapGeneratorBaseFactory = "org.allbinary.media.graphics.geography.map.racetrack.CustomMapGeneratorBaseFactory"
static var instance = null
static func jget_instance():
    jclinit_CustomMapGeneratorBaseFactory()
    return instance
static func jset_instance(value):
    jclinit_CustomMapGeneratorBaseFactory()
    instance = value
    return value

static var jclinitstate_CustomMapGeneratorBaseFactory = false
static func jclinit_CustomMapGeneratorBaseFactory():
    if jclinitstate_CustomMapGeneratorBaseFactory:
        return
    jclinitstate_CustomMapGeneratorBaseFactory = true
    instance = CustomMapGeneratorBaseFactory.new().jinit_CustomMapGeneratorBaseFactory_0()

func jfields_CustomMapGeneratorBaseFactory():
    return self

static func getInstance_0():
    jclinit_CustomMapGeneratorBaseFactory()
    return CustomMapGeneratorBaseFactory.instance

func jinit_CustomMapGeneratorBaseFactory_0():
    jclinit_CustomMapGeneratorBaseFactory()
    super.jinit_JObject_0()
    self.jfields_CustomMapGeneratorBaseFactory()
    pass
    return self

func create_1(raceTrackGeographicMap):
    return CustomMapGeneratorBase.new().jinit_CustomMapGeneratorBase_0()

