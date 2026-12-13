# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles
class_name TextureAttributePointerOpenGLProcessor
extends ObjectThreedOpenGLProcessor

const jinterfaces_TextureAttributePointerOpenGLProcessor = " "
const jclassname_TextureAttributePointerOpenGLProcessor = "org.allbinary.graphics.opengles.TextureAttributePointerOpenGLProcessor"
static var instance = null
static func jget_instance():
    jclinit_TextureAttributePointerOpenGLProcessor()
    return instance
static func jset_instance(value):
    jclinit_TextureAttributePointerOpenGLProcessor()
    instance = value
    return value

static var jclinitstate_TextureAttributePointerOpenGLProcessor = false
static func jclinit_TextureAttributePointerOpenGLProcessor():
    if jclinitstate_TextureAttributePointerOpenGLProcessor:
        return
    jclinitstate_TextureAttributePointerOpenGLProcessor = true
    instance = TextureAttributePointerOpenGLProcessor.new().jinit_TextureAttributePointerOpenGLProcessor_0()

func jfields_TextureAttributePointerOpenGLProcessor():
    return self

static func getInstance_0():
    jclinit_TextureAttributePointerOpenGLProcessor()
    return TextureAttributePointerOpenGLProcessor.instance

func jinit_TextureAttributePointerOpenGLProcessor_0():
    jclinit_TextureAttributePointerOpenGLProcessor()
    super.jinit_ObjectThreedOpenGLProcessor_0()
    self.jfields_TextureAttributePointerOpenGLProcessor()
    pass
    return self

func process_2(gl, anyType):
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
    return

