# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles.vbo
class_name VertexAttributePointerVBOOpenGLProcessor
extends ObjectThreedOpenGLProcessor

const jinterfaces_VertexAttributePointerVBOOpenGLProcessor = " "
const jclassname_VertexAttributePointerVBOOpenGLProcessor = "org.allbinary.graphics.opengles.vbo.VertexAttributePointerVBOOpenGLProcessor"
static var instance = null
static func jget_instance():
    jclinit_VertexAttributePointerVBOOpenGLProcessor()
    return instance
static func jset_instance(value):
    jclinit_VertexAttributePointerVBOOpenGLProcessor()
    instance = value
    return value

static var jclinitstate_VertexAttributePointerVBOOpenGLProcessor = false
static func jclinit_VertexAttributePointerVBOOpenGLProcessor():
    if jclinitstate_VertexAttributePointerVBOOpenGLProcessor:
        return
    jclinitstate_VertexAttributePointerVBOOpenGLProcessor = true
    instance = VertexAttributePointerVBOOpenGLProcessor.new().jinit_VertexAttributePointerVBOOpenGLProcessor_0()

func jfields_VertexAttributePointerVBOOpenGLProcessor():
    return self

static func getInstance_0():
    jclinit_VertexAttributePointerVBOOpenGLProcessor()
    return VertexAttributePointerVBOOpenGLProcessor.instance

func jinit_VertexAttributePointerVBOOpenGLProcessor_0():
    jclinit_VertexAttributePointerVBOOpenGLProcessor()
    super.jinit_ObjectThreedOpenGLProcessor_0()
    self.jfields_VertexAttributePointerVBOOpenGLProcessor()
    pass
    return self

func process_2(gl, anyType):
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
    return

