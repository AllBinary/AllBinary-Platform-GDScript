# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles
class_name OpenGLUtil
extends JObject

const jinterfaces_OpenGLUtil = " "
const jclassname_OpenGLUtil = "org.allbinary.graphics.opengles.OpenGLUtil"
var logUtil = null
var commonStrings = null
var renderStrings = null
var canvasStrings = null
var displayInfoSingleton = null
var preResourceImageUtil = null
var lockObject = null
var anyType = null
var list = null
var runnableList = null
var created = false
var surfaceCreatedAndInitialized = false
static var instance = null
static func jget_instance():
    jclinit_OpenGLUtil()
    return instance
static func jset_instance(value):
    jclinit_OpenGLUtil()
    instance = value
    return value

static var jclinitstate_OpenGLUtil = false
static func jclinit_OpenGLUtil():
    if jclinitstate_OpenGLUtil:
        return
    jclinitstate_OpenGLUtil = true
    instance = OpenGLUtil.new().jinit_OpenGLUtil_0()

func jfields_OpenGLUtil():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    self.renderStrings = RendererStrings.getInstance_0()
    self.canvasStrings = CanvasStrings.getInstance_0()
    self.displayInfoSingleton = DisplayInfoSingleton.getInstance_0()
    self.preResourceImageUtil = PreResourceImageUtil.getInstance_0()
    self.lockObject = SynchObject.new().jinit_SynchObject_0()
    self.anyType = SynchObject.new().jinit_SynchObject_0()
    self.list = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.runnableList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    return self

func jinit_OpenGLUtil_0():
    jclinit_OpenGLUtil()
    super.jinit_JObject_0()
    self.jfields_OpenGLUtil()
    return self

static func getInstance_0():
    jclinit_OpenGLUtil()
    return OpenGLUtil.instance

func onSurfaceCreated_1(gl):
    while true:
        if (not self.created):
            self.created = true
            PreLogUtil.put_3((J.jstrs(CommonLabels.getInstance_0().START_LABEL) + J.jstrs(J.d_toString_0(OpenGLCapabilities.getInstance_0()))), self, self.renderStrings.ON_SURFACE_CREATED)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, self.renderStrings.ON_SURFACE_CREATED, e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func onSurfaceCreated_2(gl, loadTextures):
    while true:
        loadTextures.load_1(gl)
        if JThrowable.any_pending and JThrowable.pending != null: break
        OpenGLLogUtil.getInstance_0().logError_1(gl)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, self.renderStrings.ON_SURFACE_CREATED, e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func onSurfaceChanged_2(gl, graphics):
    if (not self.surfaceCreatedAndInitialized):
        graphics.init_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.surfaceCreatedAndInitialized = true
    if JThrowable.any_pending and JThrowable.pending != null: return
    graphics.update_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var progressCanvas = ProgressCanvasFactory.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    progressCanvas.update_1(graphics)
    if JThrowable.any_pending and JThrowable.pending != null: return
    (OpenGLImageCacheFactory.getInstance_0()).update_1(gl)
    if JThrowable.any_pending and JThrowable.pending != null: return
    processRunnables_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    set_1(gl)
    if JThrowable.any_pending and JThrowable.pending != null: return

func addImage_1(image):
    var encapsulateImage = self.preResourceImageUtil.encapsulate_1(image)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if not J.jsame(encapsulateImage, image):
        if true:
            var jguardN88334 = JMonitor.acquire(self.anyType)
            self.list.add_1(encapsulateImage)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            jguardN88334.release()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return encapsulateImage
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return image

func clear_0():
    if true:
        var jguardN88482 = JMonitor.acquire(self.anyType)
        self.list.clear_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        jguardN88482.release()
    if JThrowable.any_pending and JThrowable.pending != null: return

func addRunnable_1(runnable):
    if true:
        var jguardN88556 = JMonitor.acquire(self.lockObject)
        if (not self.runnableList.contains_1(runnable)):
            self.runnableList.add_1(runnable)
            if JThrowable.any_pending and JThrowable.pending != null: return
            self.displayInfoSingleton.add_1(self.canvasStrings.SCALED_IMAGES)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
        jguardN88556.release()
    if JThrowable.any_pending and JThrowable.pending != null: return

func processRunnables_0():
    if true:
        var jguardN88763 = JMonitor.acquire(self.lockObject)
        var runnable = null
        var size = self.runnableList.size_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        if true:
            var index = 0
            while (index < size):
                runnable = self.runnableList.get_1(index)
                if JThrowable.any_pending and JThrowable.pending != null: return
                runnable.run_0()
                if JThrowable.any_pending and JThrowable.pending != null: return
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.runnableList.clear_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        jguardN88763.release()
    if JThrowable.any_pending and JThrowable.pending != null: return

func set_1(gl):
    var size = self.list.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var image = null
    if true:
        var index2 = 0
        while (index2 < size):
            image = self.list.get_1(index2)
            if JThrowable.any_pending and JThrowable.pending != null: return
            image.set_1(gl)
            if JThrowable.any_pending and JThrowable.pending != null: return
            index2 = J.jint(index2 + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return

