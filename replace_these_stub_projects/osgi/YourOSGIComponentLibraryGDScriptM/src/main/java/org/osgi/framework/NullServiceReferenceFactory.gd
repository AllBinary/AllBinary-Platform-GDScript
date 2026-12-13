# Generated Code Do Not Modify
# package org.osgi.framework
class_name NullServiceReferenceFactory
extends JObject

const jinterfaces_NullServiceReferenceFactory = " "
const jclassname_NullServiceReferenceFactory = "org.osgi.framework.NullServiceReferenceFactory"
var NULL_SERVICE_REFERENCE = null
static var instance = null
static func jget_instance():
    jclinit_NullServiceReferenceFactory()
    return instance
static func jset_instance(value):
    jclinit_NullServiceReferenceFactory()
    instance = value
    return value

static var jclinitstate_NullServiceReferenceFactory = false
static func jclinit_NullServiceReferenceFactory():
    if jclinitstate_NullServiceReferenceFactory:
        return
    jclinitstate_NullServiceReferenceFactory = true
    instance = NullServiceReferenceFactory.new().jinit_NullServiceReferenceFactory_0()

func jfields_NullServiceReferenceFactory():
    self.NULL_SERVICE_REFERENCE = NullServiceReference.new().jinit_NullServiceReference_0()
    return self

func jinit_NullServiceReferenceFactory_0():
    jclinit_NullServiceReferenceFactory()
    super.jinit_JObject_0()
    self.jfields_NullServiceReferenceFactory()
    return self

static func getInstance_0():
    jclinit_NullServiceReferenceFactory()
    return NullServiceReferenceFactory.instance

