# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles
class_name EnableFacesShaderOpenGLProcessor
extends ObjectThreedOpenGLProcessor

const jinterfaces_EnableFacesShaderOpenGLProcessor = " "
const jclassname_EnableFacesShaderOpenGLProcessor = "org.allbinary.graphics.opengles.EnableFacesShaderOpenGLProcessor"
static var instance = null
static func jget_instance():
    jclinit_EnableFacesShaderOpenGLProcessor()
    return instance
static func jset_instance(value):
    jclinit_EnableFacesShaderOpenGLProcessor()
    instance = value
    return value

static var jclinitstate_EnableFacesShaderOpenGLProcessor = false
static func jclinit_EnableFacesShaderOpenGLProcessor():
    if jclinitstate_EnableFacesShaderOpenGLProcessor:
        return
    jclinitstate_EnableFacesShaderOpenGLProcessor = true
    instance = EnableFacesShaderOpenGLProcessor.new().jinit_EnableFacesShaderOpenGLProcessor_0()

func jfields_EnableFacesShaderOpenGLProcessor():
    return self

static func getInstance_0():
    jclinit_EnableFacesShaderOpenGLProcessor()
    return EnableFacesShaderOpenGLProcessor.instance

func jinit_EnableFacesShaderOpenGLProcessor_0():
    jclinit_EnableFacesShaderOpenGLProcessor()
    super.jinit_ObjectThreedOpenGLProcessor_0()
    self.jfields_EnableFacesShaderOpenGLProcessor()
    pass
    return self

func process_2(gl, anyType):
    pass

