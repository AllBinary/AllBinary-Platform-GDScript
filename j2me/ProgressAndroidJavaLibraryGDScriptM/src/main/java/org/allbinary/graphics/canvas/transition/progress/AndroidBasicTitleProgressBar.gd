# Generated Code Do Not Modify
# package org.allbinary.graphics.canvas.transition.progress
class_name AndroidBasicTitleProgressBar
extends ProgressCanvas

const jinterfaces_AndroidBasicTitleProgressBar = " DisplayChangeEventListener "
const jclassname_AndroidBasicTitleProgressBar = "org.allbinary.graphics.canvas.transition.progress.AndroidBasicTitleProgressBar"
var showTitleProgressBarRunnable = null
var dismissTitleProgressBarRunnable = null
var titleProgressDialogPortionSetProgressRunnable = null
var titleProgressDialogSetProgressRunnable = null
var midletActivity = null
var portion = 0
var IMAGE = null
var image = null
var animation = null
static var RESOURCE = "ProgressImage"
static func jget_RESOURCE():
    return RESOURCE
static func jset_RESOURCE(value):
    RESOURCE = value
    return value
static var background_AndroidBasicTitleProgressBar = 0
static func jget_background():
    return background_AndroidBasicTitleProgressBar
static func jset_background(value):
    background_AndroidBasicTitleProgressBar = value
    return value

func jfields_AndroidBasicTitleProgressBar():
    self.showTitleProgressBarRunnable = NullRunnable.getInstance_0()
    self.dismissTitleProgressBarRunnable = NullRunnable.getInstance_0()
    self.titleProgressDialogPortionSetProgressRunnable = NullRunnable.getInstance_0()
    self.titleProgressDialogSetProgressRunnable = NullRunnable.getInstance_0()
    self.midletActivity = AndroidUtil.jget_NULL_ACTIVITY()
    self.IMAGE = J.jnewarray(4, null)
    self.image = NullImage.jget_NULL_IMAGE()
    self.animation = NullAnimationFactory.getFactoryInstance_0().getInstance_1(0)
    return self

func jinit_AndroidBasicTitleProgressBar_3(title, backgroundBasicColor, foregroundBasicColor):
    super.jinit_ProgressCanvas_3(title, backgroundBasicColor, foregroundBasicColor)
    self.jfields_AndroidBasicTitleProgressBar()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    init_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    DisplayChangeEventHandler.getInstance_0().addListenerInterface_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var size = J.jlen(self.IMAGE)
    if true:
        var index = 0
        while (index < size):
            self.IMAGE[index] = NullImage.jget_NULL_IMAGE()
            index = J.jint(index + 1)
    return self

func init_0():
    while true:
        if (AndroidBasicTitleProgressBar.background_AndroidBasicTitleProgressBar != 0):
            ResourceUtil.getInstance_0().addResource_2(AndroidBasicTitleProgressBar.RESOURCE, AndroidBasicTitleProgressBar.background_AndroidBasicTitleProgressBar)
            if JThrowable.any_pending and JThrowable.pending != null: break
            GameFeatureImageCacheFactory.init_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            self.image = ImageCacheFactory.getInstance_0().getWithKey_1(AndroidBasicTitleProgressBar.RESOURCE)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, self.commonStrings.INIT, e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func initActivity_1(activity):
    while true:
        if not J.jsame(self.midletActivity, activity):
            self.midletActivity = activity
            self.showTitleProgressBarRunnable = ShowTitleProgressBarRunnable.new().jinit_ShowTitleProgressBarRunnable_2(self.midletActivity, self)
            if JThrowable.any_pending and JThrowable.pending != null: break
            self.dismissTitleProgressBarRunnable = DismissTitleProgressBarRunnable.new().jinit_DismissTitleProgressBarRunnable_2(self.midletActivity, self)
            if JThrowable.any_pending and JThrowable.pending != null: break
            self.titleProgressDialogSetProgressRunnable = TitleProgressBarSetProgressRunnable.new().jinit_TitleProgressBarSetProgressRunnable_2(self.midletActivity, self)
            if JThrowable.any_pending and JThrowable.pending != null: break
            self.titleProgressDialogPortionSetProgressRunnable = TitleProgressBarPortionSetProgressRunnable.new().jinit_TitleProgressBarPortionSetProgressRunnable_2(self.midletActivity, self)
            if JThrowable.any_pending and JThrowable.pending != null: break
            loadProgressImages_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        updateCurrent_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, self.commonStrings.INIT, e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func updateCurrent_0():
    while true:
        if (not isBackground_0()):
            self.animation = NullAnimationFactory.getFactoryInstance_0().getInstance_1(0)
            if JThrowable.any_pending and JThrowable.pending != null: break
        elif (AndroidBasicTitleProgressBar.background_AndroidBasicTitleProgressBar != 0):
            var displayInfo = DisplayInfoSingleton.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var currentImage = null
            if displayInfo.isPortrait_0():
                currentImage = getImage_1(0)
                if JThrowable.any_pending and JThrowable.pending != null: break
            else:
                currentImage = getImage_1(2)
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
            if (currentImage == null):
                self.animation = NullAnimationFactory.getFactoryInstance_0().getInstance_1(0)
                if JThrowable.any_pending and JThrowable.pending != null: break
            else:
                self.animation = ImageAnimation.new().jinit_ImageAnimation_2(currentImage, AnimationBehavior.getInstance_0())
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, self.commonStrings.UPDATE, e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func onEvent_1(eventObject):
    ForcedLogUtil.log_2(EventStrings.getInstance_0().PERFORMANCE_MESSAGE, self)
    if JThrowable.any_pending and JThrowable.pending != null: return

func onDisplayChangeEvent_1(displayChangeEvent):
    while true:
        loadProgressImages_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        updateCurrent_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.putF_3((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(ExceptionUtil.getInstance_0().getStackTrace_1(e))), self, self.canvasStrings.ON_DISPLAY_CHANGE_EVENT)
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.animation = NullAnimationFactory.getFactoryInstance_0().getInstance_1(0)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func loadProgressImages_0():
    while true:
        var displayInfo = DisplayInfoSingleton.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var lastWidth = displayInfo.getLastWidth_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var lastHeight = displayInfo.getLastHeight_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if displayInfo.isPortraitWH_2(lastWidth, lastHeight):
            setImages_3(0, lastWidth, lastHeight)
            if JThrowable.any_pending and JThrowable.pending != null: break
        else:
            setImages_3(2, lastWidth, lastHeight)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "IllegalArgumentException")):
        var e = JThrowable.take()
        self.logUtil.putF_3((J.jstrs("IllegalArgumentException ") + J.jstrs(ExceptionUtil.getInstance_0().getStackTrace_1(e))), self, "loadProgressImages")
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.animation = NullAnimationFactory.getFactoryInstance_0().getInstance_1(0)
        if JThrowable.any_pending and JThrowable.pending != null: return
    elif JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.putF_3((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(ExceptionUtil.getInstance_0().getStackTrace_1(e))), self, "loadProgressImages")
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.animation = NullAnimationFactory.getFactoryInstance_0().getInstance_1(0)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func isInitialized_0():
    if not J.jsame(self.midletActivity, AndroidUtil.jget_NULL_ACTIVITY()):
        return true
    else:
        return false

func start_0():
    while true:
        self.logUtil.putF_3(self.commonStrings.START, self, self.commonStrings.START_METHOD_NAME)
        if JThrowable.any_pending and JThrowable.pending != null: break
        super.start_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.midletActivity.runOnUiThread_1(self.showTitleProgressBarRunnable)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, self.commonStrings.START_METHOD_NAME, e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func end_0():
    while true:
        self.logUtil.putF_3(self.commonStrings.START, self, self.commonStrings.END_METHOD_NAME)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.midletActivity.runOnUiThread_1(self.dismissTitleProgressBarRunnable)
        if JThrowable.any_pending and JThrowable.pending != null: break
        super.end_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, self.commonStrings.END_METHOD_NAME, e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func addEarlyPortion_3(value, text, index):
    while true:
        self.portion = value
        super.addEarlyPortion_3(value, text, index)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if not J.jsame(self.midletActivity, AndroidUtil.jget_NULL_ACTIVITY()):
            self.midletActivity.runOnUiThread_1(self.titleProgressDialogPortionSetProgressRunnable)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, self.ADD_PORTION, e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func addPortion_3(value, text, index):
    while true:
        self.portion = value
        super.addPortion_3(value, text, index)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.midletActivity.runOnUiThread_1(self.titleProgressDialogPortionSetProgressRunnable)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, self.ADD_PORTION, e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func addNormalPortion_2(value, text):
    while true:
        self.portion = value
        super.addNormalPortion_2(value, text)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.midletActivity.runOnUiThread_1(self.titleProgressDialogPortionSetProgressRunnable)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, self.ADD_PORTION, e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func setValue_1(value):
    while true:
        super.setValue_1(value)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.midletActivity.runOnUiThread_1(self.titleProgressDialogSetProgressRunnable)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "setValue", e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func waitUntilDisplayed_0():
    pass

func setImages_3(index, lastWidth, lastHeight):
    var image = self.image
    if not J.jsame(image, NullImage.jget_NULL_IMAGE()):
        if Features.getInstance_0().isFeature_1(MainFeatureFactory.getInstance_0().FULL_SCREEN):
            if J.jsame(self.IMAGE[index], NullImage.jget_NULL_IMAGE()):
                self.IMAGE[index] = ImageScaleUtil.getInstance_0().createImage2_7(ImageCacheFactory.getInstance_0(), image, J.jtofloat(lastWidth), J.jtofloat(image.getWidth_0()), J.jtofloat(J.jtofloat(lastHeight) - 20.0), J.jtofloat(image.getHeight_0()), false)
                if JThrowable.any_pending and JThrowable.pending != null: return
            if JThrowable.any_pending and JThrowable.pending != null: return
        else:
            var nextIndex = (((int(index + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            if J.jsame(self.IMAGE[nextIndex], NullImage.jget_NULL_IMAGE()):
                self.IMAGE[nextIndex] = ImageScaleUtil.getInstance_0().createImage2_7(ImageCacheFactory.getInstance_0(), image, J.jtofloat(lastWidth), J.jtofloat(image.getWidth_0()), J.jtofloat(J.jtofloat(lastHeight) - 28.0), J.jtofloat(image.getHeight_0()), false)
                if JThrowable.any_pending and JThrowable.pending != null: return
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func initOpenGL_1(graphics):
    self.logUtil.putF_3(self.commonStrings.START, self, self.commonStrings.INIT)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.image = GameFeatureImageCacheFactory.getInstance_0().getWithKey_1(AndroidBasicTitleProgressBar.RESOURCE)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var preResourceImageUtil = PreResourceImageUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var size = J.jlen(self.IMAGE)
    if true:
        var index = 0
        while (index < size):
            if not J.jsame(self.IMAGE[index], NullImage.jget_NULL_IMAGE()):
                self.IMAGE[index] = preResourceImageUtil.encapsulate_1(self.IMAGE[index])
                if JThrowable.any_pending and JThrowable.pending != null: return
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return
    updateCurrent_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func update_1(graphics):
    self.logUtil.putF_3(self.commonStrings.START, self, self.commonStrings.UPDATE)
    if JThrowable.any_pending and JThrowable.pending != null: return
    initOpenGL_1(graphics)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.image = GameFeatureImageCacheFactory.getInstance_0().getWithKey_1(AndroidBasicTitleProgressBar.RESOURCE)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var preResourceImageUtil = PreResourceImageUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var size = J.jlen(self.IMAGE)
    if true:
        var index = 0
        while (index < size):
            if not J.jsame(self.IMAGE[index], NullImage.jget_NULL_IMAGE()):
                preResourceImageUtil.update_2(graphics, self.IMAGE[index])
                if JThrowable.any_pending and JThrowable.pending != null: return
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return

func getImage_1(index):
    var image = NullImage.jget_NULL_IMAGE()
    if Features.getInstance_0().isFeature_1(MainFeatureFactory.getInstance_0().FULL_SCREEN):
        image = self.IMAGE[index]
    else:
        image = self.IMAGE[(((int(index + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return image

func paint2_1(graphics):
    while true:
        self.animation.paintXY_3(graphics, 0, 20)
        if JThrowable.any_pending and JThrowable.pending != null: break
        super.paint2_1(graphics)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, self.canvasStrings.PAINT, e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

static func setBackgroundResource_1(background):
    AndroidBasicTitleProgressBar.background_AndroidBasicTitleProgressBar = background

func setBackground_1(background):
    super.setBackground_1(background)
    if JThrowable.any_pending and JThrowable.pending != null: return
    updateCurrent_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func setPortion_1(portion):
    self.portion = portion

func getPortion_0():
    return self.portion

