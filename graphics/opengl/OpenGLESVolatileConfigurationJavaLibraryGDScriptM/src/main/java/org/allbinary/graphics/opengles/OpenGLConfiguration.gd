# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles
class_name OpenGLConfiguration
extends JObject

const jinterfaces_OpenGLConfiguration = " "
const jclassname_OpenGLConfiguration = "org.allbinary.graphics.opengles.OpenGLConfiguration"
var logUtil = null
var commonStrings = null
var opengl = false
var type = null
var imageColor = null
var color = null
var versionSelector = null
static var instance = null
static func jget_instance():
    jclinit_OpenGLConfiguration()
    return instance
static func jset_instance(value):
    jclinit_OpenGLConfiguration()
    instance = value
    return value

static var jclinitstate_OpenGLConfiguration = false
static func jclinit_OpenGLConfiguration():
    if jclinitstate_OpenGLConfiguration:
        return
    jclinitstate_OpenGLConfiguration = true
    instance = NullUtil.getInstance_0().NULL_OBJECT

func jfields_OpenGLConfiguration():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    self.type = OpenGLFeatureFactory.getInstance_0().OPENGL_AS_GAME_THREAD
    self.imageColor = OpenGLFeatureFactory.getInstance_0().IMAGE_COLOR_DEPTH_4444
    self.color = OpenGLFeatureFactory.getInstance_0().IMAGE_COLOR_DEPTH_4444
    self.versionSelector = OpenGLFeatureFactory.getInstance_0().OPENGL_AUTO_SELECT
    return self

static func getInstance_0():
    jclinit_OpenGLConfiguration()
    if J.jsame(OpenGLConfiguration.instance, NullUtil.getInstance_0().NULL_OBJECT):
        OpenGLConfiguration.instance = OpenGLConfiguration.new().jinit_OpenGLConfiguration_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return OpenGLConfiguration.instance

func jinit_OpenGLConfiguration_0():
    jclinit_OpenGLConfiguration()
    super.jinit_JObject_0()
    self.jfields_OpenGLConfiguration()
    pass
    return self

func write_0():
    pass

func init_0():
    var features = Features.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if ChangedGameFeatureListener.getInstance_0().isChangedFeature_1(MainFeatureFactory.getInstance_0().STATIC):
        if isOpenGL_0():
            if (not features.isDefault_1(OpenGLFeatureFactory.getInstance_0().OPENGL)):
                self.logUtil.putF_3("Turning on OpenGL", self, self.commonStrings.INIT)
                if JThrowable.any_pending and JThrowable.pending != null: return
                features.addDefault_1(OpenGLFeatureFactory.getInstance_0().OPENGL)
                if JThrowable.any_pending and JThrowable.pending != null: return
                self.logUtil.putF_3((J.jstrs("Using OpenGL Type Feature: ") + J.jstr(getType_0())), self, self.commonStrings.INIT)
                if JThrowable.any_pending and JThrowable.pending != null: return
                features.addDefault_1(getType_0())
                if JThrowable.any_pending and JThrowable.pending != null: return
                self.logUtil.putF_3((J.jstrs("Using OpenGL ImageColor Feature: ") + J.jstr(getImageColor_0())), self, self.commonStrings.INIT)
                if JThrowable.any_pending and JThrowable.pending != null: return
                features.addDefault_1(getImageColor_0())
                if JThrowable.any_pending and JThrowable.pending != null: return
                self.logUtil.putF_3((J.jstrs("Using OpenGL Color Feature: ") + J.jstr(getColor_0())), self, self.commonStrings.INIT)
                if JThrowable.any_pending and JThrowable.pending != null: return
                features.addDefault_1(getColor_0())
                if JThrowable.any_pending and JThrowable.pending != null: return
                self.logUtil.putF_3((J.jstrs("Using OpenGL Version Selector Feature: ") + J.jstr(getVersionSelector_0())), self, self.commonStrings.INIT)
                if JThrowable.any_pending and JThrowable.pending != null: return
                features.addDefault_1(getVersionSelector_0())
                if JThrowable.any_pending and JThrowable.pending != null: return
            if JThrowable.any_pending and JThrowable.pending != null: return
        else:
            self.logUtil.putF_3("OpenGL is Off", self, self.commonStrings.INIT)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        if (isOpenGL_0() and (not features.isDefault_1(OpenGLFeatureFactory.getInstance_0().OPENGL))):
            PreLogUtil.put_3("OpenGL is set but not Enabled since Statics where not cleared (Reboot or Complete exit is Required)", self, self.commonStrings.INIT)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    PreLogUtil.put_3(toString_0(), self, self.commonStrings.INIT)
    if JThrowable.any_pending and JThrowable.pending != null: return

func update_2(gameFeature, colorLocked):
    var features = Features.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var openGLFeatureFactory = OpenGLFeatureFactory.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var modified = false
    if J.jsame(gameFeature, openGLFeatureFactory.OPENGL):
        if features.isFeature_1(gameFeature):
            if (not isOpenGL_0()):
                setOpenGL_1(true)
                if JThrowable.any_pending and JThrowable.pending != null: return
                modified = true
            if JThrowable.any_pending and JThrowable.pending != null: return
        else:
            if isOpenGL_0():
                setOpenGL_1(false)
                if JThrowable.any_pending and JThrowable.pending != null: return
                modified = true
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (J.jsame(gameFeature, openGLFeatureFactory.OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS) or J.jsame(gameFeature, openGLFeatureFactory.OPENGL_AS_GAME_THREAD)):
        if features.isFeature_1(gameFeature):
            if not J.jsame(gameFeature, getType_0()):
                setType_1(gameFeature)
                if JThrowable.any_pending and JThrowable.pending != null: return
                modified = true
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    if ((J.jsame(gameFeature, openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444) or J.jsame(gameFeature, openGLFeatureFactory.IMAGE_COLOR_DEPTH_565)) or J.jsame(gameFeature, openGLFeatureFactory.IMAGE_COLOR_DEPTH_8888)):
        if features.isFeature_1(gameFeature):
            if not J.jsame(getImageColor_0(), gameFeature):
                setImageColor_1(gameFeature)
                if JThrowable.any_pending and JThrowable.pending != null: return
                if colorLocked:
                    if J.jsame(gameFeature, openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444):
                        setColor_1(openGLFeatureFactory.OPENGL_COLOR_DEPTH_4444)
                        if JThrowable.any_pending and JThrowable.pending != null: return
                    elif J.jsame(gameFeature, openGLFeatureFactory.IMAGE_COLOR_DEPTH_565):
                        setColor_1(openGLFeatureFactory.OPENGL_COLOR_DEPTH_565)
                        if JThrowable.any_pending and JThrowable.pending != null: return
                    elif J.jsame(gameFeature, openGLFeatureFactory.IMAGE_COLOR_DEPTH_8888):
                        setColor_1(openGLFeatureFactory.OPENGL_COLOR_DEPTH_8888)
                        if JThrowable.any_pending and JThrowable.pending != null: return
                    if JThrowable.any_pending and JThrowable.pending != null: return
                if JThrowable.any_pending and JThrowable.pending != null: return
                modified = true
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    if ((J.jsame(gameFeature, openGLFeatureFactory.OPENGL_COLOR_DEPTH_4444) or J.jsame(gameFeature, openGLFeatureFactory.OPENGL_COLOR_DEPTH_565)) or J.jsame(gameFeature, openGLFeatureFactory.OPENGL_COLOR_DEPTH_8888)):
        if features.isFeature_1(gameFeature):
            if not J.jsame(getColor_0(), gameFeature):
                setColor_1(gameFeature)
                if JThrowable.any_pending and JThrowable.pending != null: return
                modified = true
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (J.jsame(gameFeature, openGLFeatureFactory.OPENGL_AUTO_SELECT) or J.jsame(gameFeature, openGLFeatureFactory.OPENGL_MINIMUM)):
        if features.isFeature_1(gameFeature):
            setVersionSelector_1(gameFeature)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
        modified = true
    if JThrowable.any_pending and JThrowable.pending != null: return

func setOpenGL_1(opengl):
    self.opengl = opengl

func isOpenGL_0():
    return self.opengl

func setImageColor_1(imageColor):
    self.imageColor = imageColor

func getImageColor_0():
    return self.imageColor

func setColor_1(color):
    self.color = color

func getColor_0():
    return self.color

func setVersionSelector_1(versionSelector):
    self.versionSelector = versionSelector

func getVersionSelector_0():
    return self.versionSelector

func setType_1(type):
    self.type = type

func getType_0():
    return self.type

func toString_0():
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var stringUtil = StringUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(" isOpenGL: ")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.appendboolean_1(isOpenGL_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(" VersionSelector: ")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(stringUtil.toString_1(getVersionSelector_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(" Type: ")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(stringUtil.toString_1(getType_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(" Image Color: ")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(stringUtil.toString_1(getImageColor_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(" Color: ")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(stringUtil.toString_1(getColor_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.d_toString_0(stringBuffer)

