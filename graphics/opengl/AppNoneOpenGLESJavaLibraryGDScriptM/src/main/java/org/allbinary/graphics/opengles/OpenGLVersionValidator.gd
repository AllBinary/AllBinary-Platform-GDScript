# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles
class_name OpenGLVersionValidator
extends JObject

const jinterfaces_OpenGLVersionValidator = " "
const jclassname_OpenGLVersionValidator = "org.allbinary.graphics.opengles.OpenGLVersionValidator"
var EGL_CONTEXT_CLIENT_VERSION_VALUE = (((int(-1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
static var instance = null
static func jget_instance():
    jclinit_OpenGLVersionValidator()
    return instance
static func jset_instance(value):
    jclinit_OpenGLVersionValidator()
    instance = value
    return value

static var jclinitstate_OpenGLVersionValidator = false
static func jclinit_OpenGLVersionValidator():
    if jclinitstate_OpenGLVersionValidator:
        return
    jclinitstate_OpenGLVersionValidator = true
    instance = OpenGLVersionValidator.new().jinit_OpenGLVersionValidator_0()

func jfields_OpenGLVersionValidator():
    return self

func jinit_OpenGLVersionValidator_0():
    jclinit_OpenGLVersionValidator()
    super.jinit_JObject_0()
    self.jfields_OpenGLVersionValidator()
    return self

static func getInstance_0():
    jclinit_OpenGLVersionValidator()
    return OpenGLVersionValidator.instance

func isGL31OrHigher_0():
    return false

func isAvailable_1(glVersionRequired):
    return false

func setShaderComposite_2(shaderComposite, anyType):
    pass

