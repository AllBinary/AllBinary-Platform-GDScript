# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles
class_name OpenGLConfiguration
extends JObject

const jinterfaces_OpenGLConfiguration = " "
const jclassname_OpenGLConfiguration = "org.allbinary.graphics.opengles.OpenGLConfiguration"
var logUtil = null
var FILE = "OpenGLConfiguration.dat"
var commonStrings = null
var tsUtil = null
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
    self.tsUtil = TsUtil.getInstance_0()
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
    while true:
        if FileFactory.getInstance_0().isFile_1(self.FILE):
            read_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
        else:
            write_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, self.commonStrings.CONSTRUCTOR, e)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func read_0():
    var openGLFeatureFactory = OpenGLFeatureFactory.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var fileInputStreamFactory = FileStreamFactory.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var fileInputStream = fileInputStreamFactory.getFileInputStreamInstance_2(StringUtil.getInstance_0().EMPTY_STRING, self.FILE)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var dataInputStream = DataInputStream.new().jinit_DataInputStream_1(fileInputStream)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var openGLValue = dataInputStream.readInt_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (openGLValue == 0):
        setOpenGL_1(false)
        if JThrowable.any_pending and JThrowable.pending != null: return
    elif (openGLValue == 1):
        setOpenGL_1(true)
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        JThrowable.jraise(Exception.new().jinit_Exception_1("Invalid OpenGL Setting"))
        return
    if JThrowable.any_pending and JThrowable.pending != null: return
    var version = dataInputStream.readUTF_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (self.tsUtil.compareTo_2(version, openGLFeatureFactory.OPENGL_AUTO_SELECT.getName_0()) == 0):
        setVersionSelector_1(openGLFeatureFactory.OPENGL_AUTO_SELECT)
        if JThrowable.any_pending and JThrowable.pending != null: return
    elif (self.tsUtil.compareTo_2(version, openGLFeatureFactory.OPENGL_MINIMUM.getName_0()) == 0):
        setVersionSelector_1(openGLFeatureFactory.OPENGL_MINIMUM)
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        JThrowable.jraise(Exception.new().jinit_Exception_1((J.jstrs("OpenGLConfiguration: Error reading version selector: ") + J.jstrs(version))))
        return
    if JThrowable.any_pending and JThrowable.pending != null: return
    var type = dataInputStream.readUTF_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (self.tsUtil.compareTo_2(type, openGLFeatureFactory.OPENGL_AS_GAME_THREAD.getName_0()) == 0):
        setType_1(openGLFeatureFactory.OPENGL_AS_GAME_THREAD)
        if JThrowable.any_pending and JThrowable.pending != null: return
    elif (self.tsUtil.compareTo_2(type, openGLFeatureFactory.OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS.getName_0()) == 0):
        setType_1(openGLFeatureFactory.OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS)
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        JThrowable.jraise(Exception.new().jinit_Exception_1("OpenGLConfiguration: Error reading image color"))
        return
    if JThrowable.any_pending and JThrowable.pending != null: return
    var imageColor = dataInputStream.readUTF_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (self.tsUtil.compareTo_2(imageColor, openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444.getName_0()) == 0):
        setImageColor_1(openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444)
        if JThrowable.any_pending and JThrowable.pending != null: return
    elif (self.tsUtil.compareTo_2(imageColor, openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444.getName_0()) == 0):
        setImageColor_1(openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444)
        if JThrowable.any_pending and JThrowable.pending != null: return
    elif (self.tsUtil.compareTo_2(imageColor, openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444.getName_0()) == 0):
        setImageColor_1(openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444)
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        JThrowable.jraise(Exception.new().jinit_Exception_1((J.jstrs("OpenGLConfiguration: Error reading image color: ") + J.jstrs(imageColor))))
        return
    if JThrowable.any_pending and JThrowable.pending != null: return
    var color = dataInputStream.readUTF_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (self.tsUtil.compareTo_2(color, openGLFeatureFactory.OPENGL_COLOR_DEPTH_4444.getName_0()) == 0):
        setColor_1(openGLFeatureFactory.OPENGL_COLOR_DEPTH_4444)
        if JThrowable.any_pending and JThrowable.pending != null: return
    elif (self.tsUtil.compareTo_2(color, openGLFeatureFactory.OPENGL_COLOR_DEPTH_565.getName_0()) == 0):
        setColor_1(openGLFeatureFactory.OPENGL_COLOR_DEPTH_565)
        if JThrowable.any_pending and JThrowable.pending != null: return
    elif (self.tsUtil.compareTo_2(color, openGLFeatureFactory.OPENGL_COLOR_DEPTH_8888.getName_0()) == 0):
        setColor_1(openGLFeatureFactory.OPENGL_COLOR_DEPTH_8888)
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        JThrowable.jraise(Exception.new().jinit_Exception_1((J.jstrs("OpenGLConfiguration: Error reading color: ") + J.jstrs(color))))
        return
    if JThrowable.any_pending and JThrowable.pending != null: return
    PreLogUtil.put_3((J.jstrs("Read Configuration: ") + J.jstrs(toString_0())), self, "read")
    if JThrowable.any_pending and JThrowable.pending != null: return

func write_0():
    var closeable = NullCloseable.jget_NULL_CLOSEABLE()
    while true:
        PreLogUtil.put_3((J.jstrs("Write Configuration: ") + J.jstrs(toString_0())), self, "write")
        if JThrowable.any_pending and JThrowable.pending != null: break
        var fileInputStreamFactory = FileStreamFactory.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var fileOutputStream = fileInputStreamFactory.getFileOutputStreamInstance_2(StringUtil.getInstance_0().EMPTY_STRING, self.FILE)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var dataOutputStream = AbDataOutputStream.new().jinit_AbDataOutputStream_1(fileOutputStream)
        if JThrowable.any_pending and JThrowable.pending != null: break
        closeable = dataOutputStream
        if isOpenGL_0():
            dataOutputStream.writeInt_1(1)
            if JThrowable.any_pending and JThrowable.pending != null: break
        else:
            dataOutputStream.writeInt_1(0)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        dataOutputStream.writeUTF_1(getVersionSelector_0().getName_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        dataOutputStream.writeUTF_1(getType_0().getName_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        dataOutputStream.writeUTF_1(getImageColor_0().getName_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        dataOutputStream.writeUTF_1(getColor_0().getName_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        dataOutputStream.flush_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        JThrowable.jraise(e)
        return
    if true:
        StreamUtil.getInstance_0().close_1(closeable)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func init_0():
    var features = Features.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if ChangedGameFeatureListener.getInstance_0().isChangedFeature_1(MainFeatureFactory.getInstance_0().STATIC):
        var openGLFeatureFactory = OpenGLFeatureFactory.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        if isOpenGL_0():
            if ((features.isFeature_1(openGLFeatureFactory.OPENGL_2D) or features.isFeature_1(openGLFeatureFactory.OPENGL_3D)) or features.isFeature_1(openGLFeatureFactory.OPENGL_2D_AND_3D)):
                if (not features.isDefault_1(OpenGLFeatureFactory.getInstance_0().OPENGL)):
                    self.logUtil.putF_3("Turning on OpenGL as Default", self, self.commonStrings.INIT)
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
                self.logUtil.putF_3("OpenGL is enabled, but this game does not support OpenGL (Probably from installing with the same package name from a game that had OpenGL available)", self, self.commonStrings.INIT)
                if JThrowable.any_pending and JThrowable.pending != null: return
            if JThrowable.any_pending and JThrowable.pending != null: return
        else:
            self.logUtil.putF_3("OpenGL is Off", self, self.commonStrings.INIT)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        if (isOpenGL_0() and (not features.isDefault_1(OpenGLFeatureFactory.getInstance_0().OPENGL))):
            PreLogUtil.put_3("OpenGL is set but not Enabled since statics where not cleared (Reboot or Complete exit is Required)", self, self.commonStrings.INIT)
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
    if modified:
        write_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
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

