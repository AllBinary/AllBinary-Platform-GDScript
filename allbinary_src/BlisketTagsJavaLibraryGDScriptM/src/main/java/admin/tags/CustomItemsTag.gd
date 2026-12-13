# Generated Code Do Not Modify
# package admin.tags
class_name CustomItemsTag
extends TableTag

const jinterfaces_CustomItemsTag = " "
const jclassname_CustomItemsTag = "admin.tags.CustomItemsTag"

func jfields_CustomItemsTag():
    return self

func jinit_CustomItemsTag_0():
    super.jinit_TableTag_0()
    self.jfields_CustomItemsTag()
    setTagHelperFactory_1(CustomItemsHelperFactory.new().jinit_CustomItemsHelperFactory_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setTagRequestHelperFactory_1(CustomItemsRequestHelperFactory.new().jinit_CustomItemsRequestHelperFactory_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

