# Generated Code Do Not Modify
# package tags
class_name TagStrings
extends JObject

const jinterfaces_TagStrings = " "
const jclassname_TagStrings = "tags.TagStrings"
var DO_START_TAG = "doStartTag"
static var instance = null
static func jget_instance():
    jclinit_TagStrings()
    return instance
static func jset_instance(value):
    jclinit_TagStrings()
    instance = value
    return value

static var jclinitstate_TagStrings = false
static func jclinit_TagStrings():
    if jclinitstate_TagStrings:
        return
    jclinitstate_TagStrings = true
    instance = TagStrings.new().jinit_TagStrings_0()

func jfields_TagStrings():
    return self

func jinit_TagStrings_0():
    jclinit_TagStrings()
    super.jinit_JObject_0()
    self.jfields_TagStrings()
    return self

static func getInstance_0():
    jclinit_TagStrings()
    return TagStrings.instance

