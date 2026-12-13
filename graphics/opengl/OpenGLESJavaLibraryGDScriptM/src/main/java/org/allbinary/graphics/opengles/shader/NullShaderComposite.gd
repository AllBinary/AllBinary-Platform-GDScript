# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles.shader
class_name NullShaderComposite
extends ShaderComposite

const jinterfaces_NullShaderComposite = " "
const jclassname_NullShaderComposite = "org.allbinary.graphics.opengles.shader.NullShaderComposite"
static var instance = null
static func jget_instance():
    jclinit_NullShaderComposite()
    return instance
static func jset_instance(value):
    jclinit_NullShaderComposite()
    instance = value
    return value

static var jclinitstate_NullShaderComposite = false
static func jclinit_NullShaderComposite():
    if jclinitstate_NullShaderComposite:
        return
    jclinitstate_NullShaderComposite = true
    instance = NullShaderComposite.JAnon1.jnew(null).jinit_NullShaderComposite_8(OpenGLCapabilities.getInstance_0().VERSION_2_0, [JShader.new().jinit_JShader_0(), JShader.new().jinit_JShader_0()], CompositeShaderUpdater.getInstance_0(), ShaderInitializer.getInstance_0(), ModelViewProjection.getInstance_0(), NullOpenGLProcessorFactory.getInstance_0(), NullOpenGLProcessorFactory.getInstance_0(), NullOpenGLProcessorFactory.getInstance_0()).jfields_JAnon1()

func jfields_NullShaderComposite():
    return self

static func getInstance_0():
    jclinit_NullShaderComposite()
    return NullShaderComposite.instance

func jinit_NullShaderComposite_8(requiresOpenGLVersion, shaderArray, compositeShaderUpdater, shaderInitializer, modelViewProjection, colorOpenGLProcessor, vertexOpenGLProcessor, disableProgramShaderOpenGLProcessor):
    jclinit_NullShaderComposite()
    super.jinit_ShaderComposite_8(requiresOpenGLVersion, shaderArray, compositeShaderUpdater, shaderInitializer, modelViewProjection, colorOpenGLProcessor, vertexOpenGLProcessor, disableProgramShaderOpenGLProcessor)
    self.jfields_NullShaderComposite()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.useProgramShaderOpenGLProcessor = NullOpenGLProcessorFactory.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

class JAnon1 extends NullShaderComposite:
    const jinterfaces_JAnon1 = " "
    const jclassname_JAnon1 = "JAnon1"
    var jouter = null
    static func jnew(o):
        var r = JAnon1.new()
        r.jouter = o
        return r
    func jfields_JAnon1():
        return self
    
    func init_1(gl):
        pass

