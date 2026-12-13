# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles
class_name OpenGLCapabilities
extends JObject

const jinterfaces_OpenGLCapabilities = " "
const jclassname_OpenGLCapabilities = "org.allbinary.graphics.opengles.OpenGLCapabilities"
var logUtil = null
var CUSTOM_GL_SURFACE_VIEW = true
var stringUtil = null
var initialized = false
var glVersionString = null
var glShaderVersionString = null
var shaderVersion = 0
var glRenderer = null
var glVendor = null
var glExtensions = null
var possiblyAccelerated = false
var acceleratedString = null
var maxTextureSize = 64
var VERSION_1_0 = "1.0"
var VERSION_1_1 = "1.1"
var VERSION_2_0 = "2.0"
var VERSION_3_0 = "3.0"
var VERSION_3_1 = "3.1"
var VERSION_3_2 = "3.2"
var VERSION_HIGHER_THAN_EXISTS = "999.999"
var VERSION_UNK = "Unk"
var GL_EXT_GPU_SHADER_100 = "GL_ARB_shading_language_100"
var GL_EXT_GPU_SHADER4 = "GL_EXT_gpu_shader4"
var glVersion = null
var glInstanceVersion = null
var glExtensionDrawTexture = false
var glThreedDrawTexture = false
var glExtensionGPUShader4 = false
var glExtensionGPUShader100 = false
var vertexBufferObjectSupport = false
static var instance = null
static func jget_instance():
    jclinit_OpenGLCapabilities()
    return instance
static func jset_instance(value):
    jclinit_OpenGLCapabilities()
    instance = value
    return value

static var jclinitstate_OpenGLCapabilities = false
static func jclinit_OpenGLCapabilities():
    if jclinitstate_OpenGLCapabilities:
        return
    jclinitstate_OpenGLCapabilities = true
    instance = OpenGLCapabilities.new().jinit_OpenGLCapabilities_0()

func jfields_OpenGLCapabilities():
    self.logUtil = LogUtil.getInstance_0()
    self.stringUtil = StringUtil.getInstance_0()
    self.glVersionString = self.stringUtil.EMPTY_STRING
    self.glShaderVersionString = self.stringUtil.EMPTY_STRING
    self.glRenderer = self.stringUtil.EMPTY_STRING
    self.glVendor = self.stringUtil.EMPTY_STRING
    self.glExtensions = self.stringUtil.EMPTY_STRING
    self.acceleratedString = self.stringUtil.EMPTY_STRING
    self.glVersion = self.glVersionString
    self.glInstanceVersion = self.VERSION_UNK
    return self

static func getInstance_0():
    jclinit_OpenGLCapabilities()
    return OpenGLCapabilities.instance

func jinit_OpenGLCapabilities_0():
    jclinit_OpenGLCapabilities()
    super.jinit_JObject_0()
    self.jfields_OpenGLCapabilities()
    pass
    return self

func isInitialized_0():
    return self.initialized

func requireInitialization_0():
    pass

func initCapabilities_1(gl):
    var METHOD_NAME = "initGLCapabilities"
    while true:
        var features = Features.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var openGLFeatureFactory = OpenGLFeatureFactory.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var openGLImageSpecificFactory = OpenGLImageSpecificFactory.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var stringBuffer = StringMaker.new().jinit_StringMaker_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.glVersionString = gl.glGetString_1(GL10.jget_GL_VERSION())
        if JThrowable.any_pending and JThrowable.pending != null: break
        var GL_SHADING_LANGUAGE_VERSION = 0x8b8c
        self.glShaderVersionString = gl.glGetString_1(GL_SHADING_LANGUAGE_VERSION)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.glShaderVersionString == null):
            self.glShaderVersionString = self.stringUtil.EMPTY_STRING
        while true:
            if ((self.glShaderVersionString != null) and (J.s_indexOf_1(self.glShaderVersionString, 46) >= 0)):
                var startIndex = J.s_lastIndexOf_1(self.glShaderVersionString, 32)
                if JThrowable.any_pending and JThrowable.pending != null: break
                if (startIndex >= 0):
                    self.glShaderVersionString = J.s_substring_1(self.glShaderVersionString, (((int(startIndex + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                    if JThrowable.any_pending and JThrowable.pending != null: break
                if JThrowable.any_pending and JThrowable.pending != null: break
                self.shaderVersion = Integer.parseInt_1(J.s_replace_2(self.glShaderVersionString, CommonSeps.getInstance_0().PERIOD, StringUtil.getInstance_0().EMPTY_STRING))
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            var commonStrings = CommonStrings.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            self.logUtil.put_4(commonStrings.EXCEPTION, self, METHOD_NAME, e)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.glRenderer = gl.glGetString_1(GL10.jget_GL_RENDERER())
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.glVendor = gl.glGetString_1(GL10.jget_GL_VENDOR())
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.glExtensions = gl.glGetString_1(GL10.jget_GL_EXTENSIONS())
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (J.s_indexOf_1(self.glExtensions, self.GL_EXT_GPU_SHADER_100) >= 0):
            self.glExtensionGPUShader100 = true
        else:
            self.glExtensionGPUShader100 = false
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (J.s_indexOf_1(self.glExtensions, self.GL_EXT_GPU_SHADER4) >= 0):
            self.glExtensionGPUShader4 = true
        else:
            self.glExtensionGPUShader4 = false
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.glRenderer == null):
            self.glRenderer = self.stringUtil.EMPTY_STRING
        if (J.s_indexOf_1(J.s_toLowerCase_0(self.glRenderer), "pixelflinger") >= 0):
            self.acceleratedString = (J.jstrs("Probably Not for ") + J.jstrs(self.glRenderer))
            self.possiblyAccelerated = false
        else:
            self.acceleratedString = (J.jstrs("Probably for ") + J.jstrs(self.glRenderer))
            self.possiblyAccelerated = true
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.glExtensionDrawTexture = false
        if (self.glVersionString == null):
            self.glVersionString = self.stringUtil.EMPTY_STRING
            self.glVersion = self.VERSION_UNK
        elif (J.s_indexOf_1(self.glVersionString, " 1.0") >= 0):
            self.glVersion = self.VERSION_1_0
        elif (J.s_indexOf_1(self.glVersionString, " 1.1") >= 0):
            self.glVersion = self.VERSION_1_1
        else:
            self.glVersion = self.VERSION_UNK
        if JThrowable.any_pending and JThrowable.pending != null: break
        if J.jinstanceof(gl, "GL11"):
            self.glInstanceVersion = self.VERSION_1_1
        elif J.jinstanceof(gl, "GL10"):
            self.glInstanceVersion = self.VERSION_1_0
        if (self.glVendor == null):
            self.glVendor = self.stringUtil.EMPTY_STRING
        if (self.glExtensions == null):
            self.glExtensions = self.stringUtil.EMPTY_STRING
        if self.possiblyAccelerated:
            PreLogUtil.put_3(J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1("VBO:?").appendboolean_1((J.jsame(self.glInstanceVersion, self.VERSION_1_1))).append_1("||").appendboolean_1(isExtension_1(openGLFeatureFactory.OPENGL_VERTEX_BUFFER_OBJECT))), self, METHOD_NAME)
            if JThrowable.any_pending and JThrowable.pending != null: break
            if ((J.jsame(self.glInstanceVersion, self.VERSION_1_1) or isExtension_1(openGLFeatureFactory.OPENGL_VERTEX_BUFFER_OBJECT))):
                if AndroidUtil.isAndroid_0():
                    PreLogUtil.put_3("VBO implementation was detected, but disabled by default for Android", self, METHOD_NAME)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                else:
                    PreLogUtil.put_3("VBO implementation was detected, but disabled for now", self, METHOD_NAME)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var stringUtil = StringUtil.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if features.isDefault_1(openGLFeatureFactory.OPENGL_AUTO_SELECT):
            if self.vertexBufferObjectSupport:
                openGLImageSpecificFactory.setImageFactory_1(OpenGLESGL11VBOImageFactory.new().jinit_OpenGLESGL11VBOImageFactory_0())
                if JThrowable.any_pending and JThrowable.pending != null: break
            else:
                stringBuffer.append_1("OpenGL is on but ")
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1(stringUtil.toString_1(openGLFeatureFactory.OPENGL_DRAW_TEXTURE))
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1(" was not available")
                if JThrowable.any_pending and JThrowable.pending != null: break
                PreLogUtil.put_3(J.d_toString_0(stringBuffer), self, METHOD_NAME)
                if JThrowable.any_pending and JThrowable.pending != null: break
                openGLImageSpecificFactory.setImageFactory_1(OpenGLESGL10ImageFactory.new().jinit_OpenGLESGL10ImageFactory_0())
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
        else:
            stringBuffer.append_1(stringUtil.toString_1(openGLFeatureFactory.OPENGL_AUTO_SELECT))
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1(" is not on")
            if JThrowable.any_pending and JThrowable.pending != null: break
            PreLogUtil.put_3(J.d_toString_0(stringBuffer), self, METHOD_NAME)
            if JThrowable.any_pending and JThrowable.pending != null: break
            openGLImageSpecificFactory.setImageFactory_1(OpenGLESGL10ImageFactory.new().jinit_OpenGLESGL10ImageFactory_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var maxTextureSizeArray = J.jnewarray(1, 0)
        gl.glGetIntegerv_3(GL10.jget_GL_MAX_TEXTURE_SIZE(), maxTextureSizeArray, 0)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.maxTextureSize = maxTextureSizeArray[0]
        self.initialized = true
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var commonStrings = CommonStrings.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.logUtil.put_4(commonStrings.EXCEPTION, self, METHOD_NAME, e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func isExtension_1(gameFeature):
    var index = J.s_indexOf_1(self.glExtensions, gameFeature.getName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return false
    if (index >= 0):
        return true
    else:
        return false

func isGlExtensionDrawTexture_0():
    requireInitialization_0()
    if JThrowable.any_pending and JThrowable.pending != null: return false
    return self.glExtensionDrawTexture

func isGlExtensionGPUShader100_0():
    return self.glExtensionGPUShader100

func isGlExtensionGPUShader4_0():
    requireInitialization_0()
    if JThrowable.any_pending and JThrowable.pending != null: return false
    return self.glExtensionGPUShader4

func getGlVersion_0():
    requireInitialization_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return self.glVersion

func getGlVersionString_0():
    requireInitialization_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return self.glVersionString

func getGlShaderVersion_0():
    requireInitialization_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return self.glShaderVersionString

func isGlThreedDrawTexture_0():
    requireInitialization_0()
    if JThrowable.any_pending and JThrowable.pending != null: return false
    return self.glThreedDrawTexture

func getGlRenderer_0():
    requireInitialization_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return self.glRenderer

func isVertexBufferObjectSupport_0():
    requireInitialization_0()
    if JThrowable.any_pending and JThrowable.pending != null: return false
    return self.vertexBufferObjectSupport

func isTextureSizeValid_1(widthAndHeight):
    requireInitialization_0()
    if JThrowable.any_pending and JThrowable.pending != null: return false
    if (self.maxTextureSize >= widthAndHeight):
        return true
    return false

func toString_0():
    var commonSeps = CommonSeps.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1("GL_VERSION: ")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.glVersionString)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(" GL_SHADING_LANGUAGE_VERSION: ")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.glShaderVersionString)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(" GL_RENDERER: ")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.glRenderer)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(" GL_VENDOR: ")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.glVendor)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(commonSeps.NEW_LINE)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(" Is Accelerated: ")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.acceleratedString)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(commonSeps.NEW_LINE)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(" VBO Support: ")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.appendboolean_1(isVertexBufferObjectSupport_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(commonSeps.NEW_LINE)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(" Max Texture Size: ")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.appendint_1(self.maxTextureSize)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(commonSeps.NEW_LINE)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(" GL_EXTENSIONS: ")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    while true:
        var tokenizer = Tokenizer.new().jinit_Tokenizer_1(commonSeps.SPACE)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var list = tokenizer.getTokensFromString_2(self.glExtensions, BasicArrayListD.new().jinit_BasicArrayListD_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        var size = list.size_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if true:
            var index = 0
            while (index < size):
                stringBuffer.append_1(commonSeps.NEW_LINE)
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1(self.stringUtil.toString_1(list.objectArray[index]))
                if JThrowable.any_pending and JThrowable.pending != null: break
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var commonStrings = CommonStrings.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        PreLogUtil.putOE_4(commonStrings.EXCEPTION, self, commonStrings.TOSTRING, e)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.d_toString_0(stringBuffer)

