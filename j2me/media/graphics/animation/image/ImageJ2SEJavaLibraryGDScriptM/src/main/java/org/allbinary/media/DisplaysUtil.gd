# Generated Code Do Not Modify
# package org.allbinary.media
class_name DisplaysUtil
extends JObject

const jinterfaces_DisplaysUtil = " "
const jclassname_DisplaysUtil = "org.allbinary.media.DisplaysUtil"
static var instance = null
static func jget_instance():
    jclinit_DisplaysUtil()
    return instance
static func jset_instance(value):
    jclinit_DisplaysUtil()
    instance = value
    return value

static var jclinitstate_DisplaysUtil = false
static func jclinit_DisplaysUtil():
    if jclinitstate_DisplaysUtil:
        return
    jclinitstate_DisplaysUtil = true
    instance = DisplaysUtil.new().jinit_DisplaysUtil_0()

func jfields_DisplaysUtil():
    return self

func jinit_DisplaysUtil_0():
    jclinit_DisplaysUtil()
    super.jinit_JObject_0()
    self.jfields_DisplaysUtil()
    return self

static func getInstance_0():
    jclinit_DisplaysUtil()
    return DisplaysUtil.instance

func getPrimaryScreenSize_0():
    var dimension = Toolkit.getDefaultToolkit_0().getScreenSize_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return Rectangle.new().jinit_Rectangle_3(PointFactory.getInstance_0().ZERO_ZERO, dimension.width, dimension.height)

func getScreenSizesAsRectangleArray_0():
    var graphicsEnvironment = GraphicsEnvironment.getLocalGraphicsEnvironment_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var graphicsDeviceArray = graphicsEnvironment.getScreenDevices_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var graphicsDevice = null
    var displayMode = null
    var rectangle = null
    var size = J.jlen(graphicsDeviceArray)
    var rectangleArray = J.jnewarray(size, null)
    if true:
        var index = 0
        while (index < size):
            graphicsDevice = graphicsDeviceArray[index]
            displayMode = graphicsDevice.getDisplayMode_0()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            rectangle = Rectangle.new().jinit_Rectangle_3(PointFactory.getInstance_0().ZERO_ZERO, displayMode.getWidth_0(), displayMode.getHeight_0())
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            rectangleArray[index] = rectangle
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return rectangleArray

