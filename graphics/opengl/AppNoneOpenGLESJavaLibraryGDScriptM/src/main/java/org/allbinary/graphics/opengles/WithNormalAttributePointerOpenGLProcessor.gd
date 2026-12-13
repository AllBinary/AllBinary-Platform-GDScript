# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles
class_name WithNormalAttributePointerOpenGLProcessor
extends ObjectThreedOpenGLProcessor

const jinterfaces_WithNormalAttributePointerOpenGLProcessor = " "
const jclassname_WithNormalAttributePointerOpenGLProcessor = "org.allbinary.graphics.opengles.WithNormalAttributePointerOpenGLProcessor"
static var instance = null
static func jget_instance():
    jclinit_WithNormalAttributePointerOpenGLProcessor()
    return instance
static func jset_instance(value):
    jclinit_WithNormalAttributePointerOpenGLProcessor()
    instance = value
    return value

static var jclinitstate_WithNormalAttributePointerOpenGLProcessor = false
static func jclinit_WithNormalAttributePointerOpenGLProcessor():
    if jclinitstate_WithNormalAttributePointerOpenGLProcessor:
        return
    jclinitstate_WithNormalAttributePointerOpenGLProcessor = true
    instance = WithNormalAttributePointerOpenGLProcessor.new().jinit_WithNormalAttributePointerOpenGLProcessor_0()

func jfields_WithNormalAttributePointerOpenGLProcessor():
    return self

static func getInstance_0():
    jclinit_WithNormalAttributePointerOpenGLProcessor()
    return WithNormalAttributePointerOpenGLProcessor.instance

func jinit_WithNormalAttributePointerOpenGLProcessor_0():
    jclinit_WithNormalAttributePointerOpenGLProcessor()
    super.jinit_ObjectThreedOpenGLProcessor_0()
    self.jfields_WithNormalAttributePointerOpenGLProcessor()
    pass
    return self

func process_2(gl, aObject3d):
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
    return

