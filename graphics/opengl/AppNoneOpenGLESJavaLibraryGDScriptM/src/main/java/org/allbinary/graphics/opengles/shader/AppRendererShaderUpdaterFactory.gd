# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles.shader
class_name AppRendererShaderUpdaterFactory
extends ShaderUpdater

const jinterfaces_AppRendererShaderUpdaterFactory = " "
const jclassname_AppRendererShaderUpdaterFactory = "org.allbinary.graphics.opengles.shader.AppRendererShaderUpdaterFactory"
var NULL_SHADER_COMPOSITE_ARRAY = null
var shaderCompositeArray = null
var shaderOpenGLProcessorArray = null
static var instanceC = null
static func jget_instanceC():
    jclinit_AppRendererShaderUpdaterFactory()
    return instanceC
static func jset_instanceC(value):
    jclinit_AppRendererShaderUpdaterFactory()
    instanceC = value
    return value

static var jclinitstate_AppRendererShaderUpdaterFactory = false
static func jclinit_AppRendererShaderUpdaterFactory():
    if jclinitstate_AppRendererShaderUpdaterFactory:
        return
    jclinitstate_AppRendererShaderUpdaterFactory = true
    instanceC = AppRendererShaderUpdaterFactory.new().jinit_AppRendererShaderUpdaterFactory_0()

func jfields_AppRendererShaderUpdaterFactory():
    self.NULL_SHADER_COMPOSITE_ARRAY = J.jnewarray(0, null)
    self.shaderCompositeArray = self.NULL_SHADER_COMPOSITE_ARRAY
    self.shaderOpenGLProcessorArray = J.jnewarray(0, null)
    return self

func jinit_AppRendererShaderUpdaterFactory_0():
    jclinit_AppRendererShaderUpdaterFactory()
    super.jinit_ShaderUpdater_0()
    self.jfields_AppRendererShaderUpdaterFactory()
    return self

static func getInstance_0():
    jclinit_AppRendererShaderUpdaterFactory()
    return AppRendererShaderUpdaterFactory.instanceC

func getTestShaders_0():
    return self.shaderOpenGLProcessorArray

func setShaderComposite_1(object3d):
    pass

