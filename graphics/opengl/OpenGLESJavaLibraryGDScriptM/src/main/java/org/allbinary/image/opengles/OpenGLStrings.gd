# Generated Code Do Not Modify
# package org.allbinary.image.opengles
class_name OpenGLStrings
extends JObject

const jinterfaces_OpenGLStrings = " "
const jclassname_OpenGLStrings = "org.allbinary.image.opengles.OpenGLStrings"
var GL_ERROR_LABEL = "GLError: "
var SET = "set(GL10)"
static var instance = null
static func jget_instance():
    jclinit_OpenGLStrings()
    return instance
static func jset_instance(value):
    jclinit_OpenGLStrings()
    instance = value
    return value

static var jclinitstate_OpenGLStrings = false
static func jclinit_OpenGLStrings():
    if jclinitstate_OpenGLStrings:
        return
    jclinitstate_OpenGLStrings = true
    instance = OpenGLStrings.new().jinit_OpenGLStrings_0()

func jfields_OpenGLStrings():
    return self

func jinit_OpenGLStrings_0():
    jclinit_OpenGLStrings()
    super.jinit_JObject_0()
    self.jfields_OpenGLStrings()
    return self

static func getInstance_0():
    jclinit_OpenGLStrings()
    return OpenGLStrings.instance

