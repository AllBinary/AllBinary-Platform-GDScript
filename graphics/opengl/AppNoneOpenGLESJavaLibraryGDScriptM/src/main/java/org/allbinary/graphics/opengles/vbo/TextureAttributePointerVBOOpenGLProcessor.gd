# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles.vbo
class_name TextureAttributePointerVBOOpenGLProcessor
extends ObjectThreedOpenGLProcessor

const jinterfaces_TextureAttributePointerVBOOpenGLProcessor = " "
const jclassname_TextureAttributePointerVBOOpenGLProcessor = "org.allbinary.graphics.opengles.vbo.TextureAttributePointerVBOOpenGLProcessor"
static var instance = null
static func jget_instance():
    jclinit_TextureAttributePointerVBOOpenGLProcessor()
    return instance
static func jset_instance(value):
    jclinit_TextureAttributePointerVBOOpenGLProcessor()
    instance = value
    return value

static var jclinitstate_TextureAttributePointerVBOOpenGLProcessor = false
static func jclinit_TextureAttributePointerVBOOpenGLProcessor():
    if jclinitstate_TextureAttributePointerVBOOpenGLProcessor:
        return
    jclinitstate_TextureAttributePointerVBOOpenGLProcessor = true
    instance = TextureAttributePointerVBOOpenGLProcessor.new().jinit_TextureAttributePointerVBOOpenGLProcessor_0()

func jfields_TextureAttributePointerVBOOpenGLProcessor():
    return self

static func getInstance_0():
    jclinit_TextureAttributePointerVBOOpenGLProcessor()
    return TextureAttributePointerVBOOpenGLProcessor.instance

func jinit_TextureAttributePointerVBOOpenGLProcessor_0():
    jclinit_TextureAttributePointerVBOOpenGLProcessor()
    super.jinit_ObjectThreedOpenGLProcessor_0()
    self.jfields_TextureAttributePointerVBOOpenGLProcessor()
    pass
    return self

func process_2(gl, anyType):
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
    return

