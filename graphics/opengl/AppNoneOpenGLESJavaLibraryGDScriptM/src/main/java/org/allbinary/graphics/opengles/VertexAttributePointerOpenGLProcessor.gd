# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles
class_name VertexAttributePointerOpenGLProcessor
extends ObjectThreedOpenGLProcessor

const jinterfaces_VertexAttributePointerOpenGLProcessor = " "
const jclassname_VertexAttributePointerOpenGLProcessor = "org.allbinary.graphics.opengles.VertexAttributePointerOpenGLProcessor"
static var instance = null
static func jget_instance():
    jclinit_VertexAttributePointerOpenGLProcessor()
    return instance
static func jset_instance(value):
    jclinit_VertexAttributePointerOpenGLProcessor()
    instance = value
    return value

static var jclinitstate_VertexAttributePointerOpenGLProcessor = false
static func jclinit_VertexAttributePointerOpenGLProcessor():
    if jclinitstate_VertexAttributePointerOpenGLProcessor:
        return
    jclinitstate_VertexAttributePointerOpenGLProcessor = true
    instance = VertexAttributePointerOpenGLProcessor.new().jinit_VertexAttributePointerOpenGLProcessor_0()

func jfields_VertexAttributePointerOpenGLProcessor():
    return self

static func getInstance_0():
    jclinit_VertexAttributePointerOpenGLProcessor()
    return VertexAttributePointerOpenGLProcessor.instance

func jinit_VertexAttributePointerOpenGLProcessor_0():
    jclinit_VertexAttributePointerOpenGLProcessor()
    super.jinit_ObjectThreedOpenGLProcessor_0()
    self.jfields_VertexAttributePointerOpenGLProcessor()
    pass
    return self

func process_2(gl, anyType):
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
    return

