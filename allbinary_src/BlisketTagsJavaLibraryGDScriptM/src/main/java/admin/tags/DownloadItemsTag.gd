# Generated Code Do Not Modify
# package admin.tags
class_name DownloadItemsTag
extends TableTag

const jinterfaces_DownloadItemsTag = " "
const jclassname_DownloadItemsTag = "admin.tags.DownloadItemsTag"

func jfields_DownloadItemsTag():
    return self

func jinit_DownloadItemsTag_0():
    super.jinit_TableTag_0()
    self.jfields_DownloadItemsTag()
    setTagHelperFactory_1(DownloadItemsHelperFactory.new().jinit_DownloadItemsHelperFactory_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setTagRequestHelperFactory_1(DownloadItemsRequestHelperFactory.new().jinit_DownloadItemsRequestHelperFactory_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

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
                if JThrowable.any_pending and JThrowable.pending != null: break
                var jreturnN66242 = super.doStartTag_0()
                if JThrowable.any_pending and JThrowable.pending != null: break
                return jreturnN66242
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return J.jstaticof(DownloadItemsTag, "SKIP_BODY")
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        AbResponseHandler.sendJspTagRedirect_2(self.pageContext, e)
        if JThrowable.any_pending and JThrowable.pending != null: return 0
        return J.jstaticof(DownloadItemsTag, "SKIP_BODY")
    if JThrowable.any_pending and JThrowable.pending != null: return 0

