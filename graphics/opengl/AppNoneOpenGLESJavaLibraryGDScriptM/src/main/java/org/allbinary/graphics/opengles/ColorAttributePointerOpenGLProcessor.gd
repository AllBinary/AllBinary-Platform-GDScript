# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles
class_name ColorAttributePointerOpenGLProcessor
extends ObjectThreedOpenGLProcessor

const jinterfaces_ColorAttributePointerOpenGLProcessor = " "
const jclassname_ColorAttributePointerOpenGLProcessor = "org.allbinary.graphics.opengles.ColorAttributePointerOpenGLProcessor"
static var instance = null
static func jget_instance():
    jclinit_ColorAttributePointerOpenGLProcessor()
    return instance
static func jset_instance(value):
    jclinit_ColorAttributePointerOpenGLProcessor()
    instance = value
    return value

static var jclinitstate_ColorAttributePointerOpenGLProcessor = false
static func jclinit_ColorAttributePointerOpenGLProcessor():
    if jclinitstate_ColorAttributePointerOpenGLProcessor:
        return
    jclinitstate_ColorAttributePointerOpenGLProcessor = true
    instance = ColorAttributePointerOpenGLProcessor.new().jinit_ColorAttributePointerOpenGLProcessor_0()

func jfields_ColorAttributePointerOpenGLProcessor():
    return self

static func getInstance_0():
    jclinit_ColorAttributePointerOpenGLProcessor()
    return ColorAttributePointerOpenGLProcessor.instance

func jinit_ColorAttributePointerOpenGLProcessor_0():
    jclinit_ColorAttributePointerOpenGLProcessor()
    super.jinit_ObjectThreedOpenGLProcessor_0()
    self.jfields_ColorAttributePointerOpenGLProcessor()
    pass
    return self

func process_2(gl, anyType):
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
    return

