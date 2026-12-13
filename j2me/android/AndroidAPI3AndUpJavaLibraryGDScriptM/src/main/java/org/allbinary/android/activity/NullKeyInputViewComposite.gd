# Generated Code Do Not Modify
# package org.allbinary.android.activity
class_name NullKeyInputViewComposite
extends JObject

const jinterfaces_NullKeyInputViewComposite = " KeyInputViewCompositeInterface "
const jclassname_NullKeyInputViewComposite = "org.allbinary.android.activity.NullKeyInputViewComposite"
static var NULL_KEY_INPUT_VIEW_COMPOSITE = null
static func jget_NULL_KEY_INPUT_VIEW_COMPOSITE():
    jclinit_NullKeyInputViewComposite()
    return NULL_KEY_INPUT_VIEW_COMPOSITE
static func jset_NULL_KEY_INPUT_VIEW_COMPOSITE(value):
    jclinit_NullKeyInputViewComposite()
    NULL_KEY_INPUT_VIEW_COMPOSITE = value
    return value

static var jclinitstate_NullKeyInputViewComposite = false
static func jclinit_NullKeyInputViewComposite():
    if jclinitstate_NullKeyInputViewComposite:
        return
    jclinitstate_NullKeyInputViewComposite = true
    NULL_KEY_INPUT_VIEW_COMPOSITE = NullKeyInputViewComposite.new().jinit_NullKeyInputViewComposite_0()

func jfields_NullKeyInputViewComposite():
    return self

func jinit_NullKeyInputViewComposite_0():
    jclinit_NullKeyInputViewComposite()
    super.jinit_JObject_0()
    self.jfields_NullKeyInputViewComposite()
    return self

func setKeyInputView_1(keyInputView):
    pass

func getRootView_0():
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
    return J.jnil()

func getView_0():
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
    return J.jnil()

func runOnUiThread_1(action):
    pass

