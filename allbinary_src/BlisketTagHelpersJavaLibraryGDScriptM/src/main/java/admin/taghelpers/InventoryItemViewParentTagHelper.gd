# Generated Code Do Not Modify
# package admin.taghelpers
class_name InventoryItemViewParentTagHelper
extends JObject

const jinterfaces_InventoryItemViewParentTagHelper = " "
const jclassname_InventoryItemViewParentTagHelper = "admin.taghelpers.InventoryItemViewParentTagHelper"
static var instance = null
static func jget_instance():
    jclinit_InventoryItemViewParentTagHelper()
    return instance
static func jset_instance(value):
    jclinit_InventoryItemViewParentTagHelper()
    instance = value
    return value

static var jclinitstate_InventoryItemViewParentTagHelper = false
static func jclinit_InventoryItemViewParentTagHelper():
    if jclinitstate_InventoryItemViewParentTagHelper:
        return
    jclinitstate_InventoryItemViewParentTagHelper = true
    instance = InventoryItemViewParentTagHelper.new().jinit_InventoryItemViewParentTagHelper_0()

func jfields_InventoryItemViewParentTagHelper():
    return self

func jinit_InventoryItemViewParentTagHelper_0():
    jclinit_InventoryItemViewParentTagHelper()
    super.jinit_JObject_0()
    self.jfields_InventoryItemViewParentTagHelper()
    return self

static func getInstance_0():
    jclinit_InventoryItemViewParentTagHelper()
    return InventoryItemViewParentTagHelper.instance

func getInventoryItemView_1(inventoryTag):
    if (inventoryTag != null):
        checkForValidationViewHelper_1(inventoryTag.getHelper_0())
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        var validationViewHelper = inventoryTag.getHelper_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        var viewObject = validationViewHelper.getViewObject_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if not J.jsame(viewObject.getTypeId_0(), InventoryItemView.TYPE_ID):
            var stringBuffer = StringMaker.new().jinit_StringMaker_0()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            stringBuffer.append_1("Must have ")
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            stringBuffer.append_1("InventoryItemView and not: ")
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            stringBuffer.append_1(J.d_getClass_0(inventoryTag.getHelper_0()).getName_0())
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            JThrowable.jraise(Exception.new().jinit_Exception_1(J.d_toString_0(stringBuffer)))
            return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return viewObject
    else:
        JThrowable.jraise(Exception.new().jinit_Exception_1("Must have parent tag."))
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func getDownloadableInventoryItemView_1(inventoryTag):
    if (inventoryTag != null):
        checkForValidationViewHelper_1(inventoryTag.getHelper_0())
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        var validationViewHelper = inventoryTag.getHelper_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        var viewObject = validationViewHelper.getViewObject_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if not J.jsame(viewObject.getTypeId_0(), DownloadableInventoryItemView.TYPE_ID):
            var stringBuffer = StringMaker.new().jinit_StringMaker_0()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            stringBuffer.append_1("Must have ")
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            stringBuffer.append_1("DownloadableInventoryItemView and not: ")
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            stringBuffer.append_1(J.d_getClass_0(inventoryTag.getHelper_0()).getName_0())
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            JThrowable.jraise(Exception.new().jinit_Exception_1(J.d_toString_0(stringBuffer)))
            return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return viewObject
    else:
        JThrowable.jraise(Exception.new().jinit_Exception_1("Must have parent tag."))
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func getRequestMapInterface_1(inventoryTag):
    if (inventoryTag != null):
        checkForValidationViewHelper_1(inventoryTag.getHelper_0())
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        var validationViewHelper = inventoryTag.getHelper_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        var viewObject = validationViewHelper.getViewObject_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if (not J.jsame(viewObject.getTypeId_0(), InventoryItemView.TYPE_ID) and not J.jsame(viewObject.getTypeId_0(), DownloadableInventoryItemView.TYPE_ID)):
            var stringBuffer = StringMaker.new().jinit_StringMaker_0()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            stringBuffer.append_1("Must have ")
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            stringBuffer.append_1("specific TYPE_ID and not: ")
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            stringBuffer.append_1(J.d_getClass_0(inventoryTag.getHelper_0()).getName_0())
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            JThrowable.jraise(Exception.new().jinit_Exception_1(J.d_toString_0(stringBuffer)))
            return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return viewObject
    else:
        JThrowable.jraise(Exception.new().jinit_Exception_1("Must have parent tag."))
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func checkForValidationViewHelper_1(helperObject):
    if (not (J.jinstanceof(helperObject, "ValidationViewHelper"))):
        var stringBuffer = StringMaker.new().jinit_StringMaker_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        stringBuffer.append_1("Must have ")
        if JThrowable.any_pending and JThrowable.pending != null: return
        stringBuffer.append_1("ValidationViewHelper")
        if JThrowable.any_pending and JThrowable.pending != null: return
        stringBuffer.append_1("and not: ")
        if JThrowable.any_pending and JThrowable.pending != null: return
        stringBuffer.append_1(J.d_getClass_0(helperObject).getName_0())
        if JThrowable.any_pending and JThrowable.pending != null: return
        JThrowable.jraise(Exception.new().jinit_Exception_1(J.d_toString_0(stringBuffer)))
        return
    if JThrowable.any_pending and JThrowable.pending != null: return

