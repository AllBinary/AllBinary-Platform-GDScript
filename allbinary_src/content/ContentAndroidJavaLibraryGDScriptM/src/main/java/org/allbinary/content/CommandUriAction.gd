# Generated Code Do Not Modify
# package org.allbinary.content
class_name CommandUriAction
extends JObject

const jinterfaces_CommandUriAction = " "
const jclassname_CommandUriAction = "org.allbinary.content.CommandUriAction"
var logUtil = null
var hashtable = null
static var instance = null
static func jget_instance():
    jclinit_CommandUriAction()
    return instance
static func jset_instance(value):
    jclinit_CommandUriAction()
    instance = value
    return value

static var jclinitstate_CommandUriAction = false
static func jclinit_CommandUriAction():
    if jclinitstate_CommandUriAction:
        return
    jclinitstate_CommandUriAction = true
    instance = CommandUriAction.new().jinit_CommandUriAction_0()

func jfields_CommandUriAction():
    self.logUtil = LogUtil.getInstance_0()
    self.hashtable = StdUtil.getInstance_0().createHashtable_0()
    return self

func jinit_CommandUriAction_0():
    jclinit_CommandUriAction()
    super.jinit_JObject_0()
    self.jfields_CommandUriAction()
    return self

static func getInstance_0():
    jclinit_CommandUriAction()
    return CommandUriAction.instance

func add_2(command, url):
    self.hashtable.put_2(command, url)
    if JThrowable.any_pending and JThrowable.pending != null: return

func process_1(command):
    while true:
        var intent = getIntent_1(command)
        if JThrowable.any_pending and JThrowable.pending != null: break
        ResourceUtil.getInstance_0().getContext_0().startActivity_1(intent)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var commonStrings = CommonStrings.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.logUtil.put_4(commonStrings.EXCEPTION, self, commonStrings.PROCESS, e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func getIntent_1(command):
    var url = self.hashtable.get_1(command)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var uri = Uri.parse_1(url)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var intent = Intent.new().jinit_Intent_2(Intent.ACTION_VIEW, uri)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return intent

