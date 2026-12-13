# Generated Code Do Not Modify
# package admin.tags
class_name SpecialItemsTag
extends TableTag

const jinterfaces_SpecialItemsTag = " "
const jclassname_SpecialItemsTag = "admin.tags.SpecialItemsTag"

func jfields_SpecialItemsTag():
    return self

func jinit_SpecialItemsTag_0():
    super.jinit_TableTag_0()
    self.jfields_SpecialItemsTag()
    setTagHelperFactory_1(SpecialItemsHelperFactory.new().jinit_SpecialItemsHelperFactory_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setTagRequestHelperFactory_1(SpecialItemsRequestHelperFactory.new().jinit_SpecialItemsRequestHelperFactory_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

