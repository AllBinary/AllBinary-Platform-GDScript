# Generated Code Do Not Modify
# package admin.tags
class_name ParentInventoryTagHelper
extends JObject

const jinterfaces_ParentInventoryTagHelper = " "
const jclassname_ParentInventoryTagHelper = "admin.tags.ParentInventoryTagHelper"
static var instance = null
static func jget_instance():
    jclinit_ParentInventoryTagHelper()
    return instance
static func jset_instance(value):
    jclinit_ParentInventoryTagHelper()
    instance = value
    return value

static var jclinitstate_ParentInventoryTagHelper = false
static func jclinit_ParentInventoryTagHelper():
    if jclinitstate_ParentInventoryTagHelper:
        return
    jclinitstate_ParentInventoryTagHelper = true
    instance = ParentInventoryTagHelper.new().jinit_ParentInventoryTagHelper_0()

func jfields_ParentInventoryTagHelper():
    return self

func jinit_ParentInventoryTagHelper_0():
    jclinit_ParentInventoryTagHelper()
    super.jinit_JObject_0()
    self.jfields_ParentInventoryTagHelper()
    return self

static func getInstance_0():
    jclinit_ParentInventoryTagHelper()
    return ParentInventoryTagHelper.instance

func isValid_2(tagClass, parentTag):
    if (parentTag == null):
        JThrowable.jraise(Exception.new().jinit_Exception_1("Must have parent tag."))
        return
    elif (not (J.jinstanceof(parentTag, "HelperTag"))):
        var stringBuffer = StringMaker.new().jinit_StringMaker_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        stringBuffer.append_1("Must have at least a ")
        if JThrowable.any_pending and JThrowable.pending != null: return
        stringBuffer.append_1("tags.HelperTag")
        if JThrowable.any_pending and JThrowable.pending != null: return
        stringBuffer.append_1(" as parent")
        if JThrowable.any_pending and JThrowable.pending != null: return
        stringBuffer.append_1("and not: ")
        if JThrowable.any_pending and JThrowable.pending != null: return
        stringBuffer.append_1(J.d_getClass_0(parentTag).getName_0())
        if JThrowable.any_pending and JThrowable.pending != null: return
        JThrowable.jraise(Exception.new().jinit_Exception_1(J.d_toString_0(stringBuffer)))
        return
    if JThrowable.any_pending and JThrowable.pending != null: return

