# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles.vbo
class_name ColorAttributePointerVBOOpenGLProcessor
extends ObjectThreedOpenGLProcessor

const jinterfaces_ColorAttributePointerVBOOpenGLProcessor = " "
const jclassname_ColorAttributePointerVBOOpenGLProcessor = "org.allbinary.graphics.opengles.vbo.ColorAttributePointerVBOOpenGLProcessor"
static var instance = null
static func jget_instance():
    jclinit_ColorAttributePointerVBOOpenGLProcessor()
    return instance
static func jset_instance(value):
    jclinit_ColorAttributePointerVBOOpenGLProcessor()
    instance = value
    return value

static var jclinitstate_ColorAttributePointerVBOOpenGLProcessor = false
static func jclinit_ColorAttributePointerVBOOpenGLProcessor():
    if jclinitstate_ColorAttributePointerVBOOpenGLProcessor:
        return
    jclinitstate_ColorAttributePointerVBOOpenGLProcessor = true
    instance = ColorAttributePointerVBOOpenGLProcessor.new().jinit_ColorAttributePointerVBOOpenGLProcessor_0()

func jfields_ColorAttributePointerVBOOpenGLProcessor():
    return self

static func getInstance_0():
    jclinit_ColorAttributePointerVBOOpenGLProcessor()
    return ColorAttributePointerVBOOpenGLProcessor.instance

func jinit_ColorAttributePointerVBOOpenGLProcessor_0():
    jclinit_ColorAttributePointerVBOOpenGLProcessor()
    super.jinit_ObjectThreedOpenGLProcessor_0()
    self.jfields_ColorAttributePointerVBOOpenGLProcessor()
    pass
    return self

func process_2(gl, anyType):
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
    return

