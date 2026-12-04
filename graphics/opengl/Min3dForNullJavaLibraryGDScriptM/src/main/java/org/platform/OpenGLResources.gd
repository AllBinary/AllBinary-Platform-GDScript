# Generated Code Do Not Modify
# package org.platform
class_name OpenGLResources
extends JObject

const jinterfaces_OpenGLResources = " "
const jclassname_OpenGLResources = "org.platform.OpenGLResources"
static var instance = null
static func jget_instance():
    jclinit_OpenGLResources()
    return instance
static func jset_instance(value):
    jclinit_OpenGLResources()
    instance = value
    return value

static var jclinitstate_OpenGLResources = false
static func jclinit_OpenGLResources():
    if jclinitstate_OpenGLResources:
        return
    jclinitstate_OpenGLResources = true
    instance = OpenGLResources.new().jinit_OpenGLResources_0()

func jfields_OpenGLResources():
    return self

func jinit_OpenGLResources_0():
    jclinit_OpenGLResources()
    super.jinit_JObject_0()
    self.jfields_OpenGLResources()
    return self

static func getInstance_0():
    jclinit_OpenGLResources()
    return OpenGLResources.instance

func init_0():
    pass

func isExcluded_1(name):
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
    return false

func getIdentifier_3(name, defType, defPackage):
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
    return 0

func openRawResource_1(id):
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
    return J.jnil()

func openRawResourceFromName_1(resourceName):
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
    return J.jnil()

func getResourceAsStream_1(resourceName):
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
    return J.jnil()

func getPackageName_0():
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
    return J.jnil()

