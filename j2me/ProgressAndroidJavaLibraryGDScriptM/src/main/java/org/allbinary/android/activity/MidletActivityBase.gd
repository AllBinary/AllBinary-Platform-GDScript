# Generated Code Do Not Modify
# package org.allbinary.android.activity
class_name MidletActivityBase
extends Activity

const jinterfaces_MidletActivityBase = " GameFeatureListenerInterface GameInitializedListenerInterface SimpleProgressActivityInterface KeyInputViewCompositeInterface GenericMotionEventVerifyInterface "
const jclassname_MidletActivityBase = "org.allbinary.android.activity.MidletActivityBase"

func jfields_MidletActivityBase():
    return self

func jinit_MidletActivityBase_0():
    super.jinit_Activity_0()
    self.jfields_MidletActivityBase()
    return self

func onGameFeatureChange_1(gameFeatureEvent):
    pass

func onEvent_1(eventObject):
    pass

func onGameInitialized_1(gameInitializedEvent):
    pass

func onSetProgress_2(value, text):
    pass

func onDismissProgress_1(animationSequence):
    pass

func onShowProgress_2(indeterminate, animationSequence):
    pass

func getRootView_0():
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
    return J.jnil()

func getView_0():
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
    return J.jnil()

func setKeyInputView_1(keyInputView):
    pass

func onGenericMotionEvent_1(event):
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
    return false

