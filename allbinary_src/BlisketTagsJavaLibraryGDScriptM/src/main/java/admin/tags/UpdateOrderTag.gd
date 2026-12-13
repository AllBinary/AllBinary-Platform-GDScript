# Generated Code Do Not Modify
# package admin.tags
class_name UpdateOrderTag
extends TableTag

const jinterfaces_UpdateOrderTag = " "
const jclassname_UpdateOrderTag = "admin.tags.UpdateOrderTag"

func jfields_UpdateOrderTag():
    return self

func jinit_UpdateOrderTag_0():
    super.jinit_TableTag_0()
    self.jfields_UpdateOrderTag()
    setTagHelperFactory_1(UpdateOrderHelperFactory.new().jinit_UpdateOrderHelperFactory_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setTagRequestHelperFactory_1(UpdateOrderHelperFactory.new().jinit_UpdateOrderHelperFactory_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

