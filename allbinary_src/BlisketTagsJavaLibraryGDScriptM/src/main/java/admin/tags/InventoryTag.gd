# Generated Code Do Not Modify
# package admin.tags
class_name InventoryTag
extends TableTag

const jinterfaces_InventoryTag = " "
const jclassname_InventoryTag = "admin.tags.InventoryTag"
var storeName = null

func jfields_InventoryTag():
    return self

func jinit_InventoryTag_0():
    super.jinit_TableTag_0()
    self.jfields_InventoryTag()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setTagHelperFactory_1(InventoryHelperFactory.new().jinit_InventoryHelperFactory_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setTagRequestHelperFactory_1(InventoryRequestHelperFactory.new().jinit_InventoryRequestHelperFactory_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func setStoreName_1(value):
    self.storeName = value

func doStartTag_0():
    while true:
        if isEnabled_0():
            if (getCommand_0() != null):
                if ((((J.d_compareTo_1(getCommand_0(), GLOBALS2.BACKUP) != 0) and (J.d_compareTo_1(getCommand_0(), GLOBALS2.RESTORE) != 0)) and (J.d_compareTo_1(getCommand_0(), self.commonStrings.CREATE) != 0)) and (J.d_compareTo_1(getCommand_0(), self.commonStrings.DROP) != 0)):
                    var parentTag = getParent_0()
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    ParentInventoryTagHelper.getInstance_0().isValid_2(self, parentTag)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    getPropertiesHashMap_0().put_2(AbTagData.PARENT, parentTag)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    getPropertiesHashMap_0().put_2(StoreFrontData.getInstance_0().NAME, self.storeName)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                if JThrowable.any_pending and JThrowable.pending != null: break
                var jreturnN66450 = super.doStartTag_0()
                if JThrowable.any_pending and JThrowable.pending != null: break
                return jreturnN66450
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return J.jstaticof(InventoryTag, "SKIP_BODY")
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        AbResponseHandler.sendJspTagRedirect_2(self.pageContext, e)
        if JThrowable.any_pending and JThrowable.pending != null: return 0
        return J.jstaticof(InventoryTag, "SKIP_BODY")
    if JThrowable.any_pending and JThrowable.pending != null: return 0

