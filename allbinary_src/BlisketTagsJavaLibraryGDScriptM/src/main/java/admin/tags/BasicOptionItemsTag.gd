# Generated Code Do Not Modify
# package admin.tags
class_name BasicOptionItemsTag
extends TableTag

const jinterfaces_BasicOptionItemsTag = " "
const jclassname_BasicOptionItemsTag = "admin.tags.BasicOptionItemsTag"
var propertiesHashMap = null

func jfields_BasicOptionItemsTag():
    return self

func jinit_BasicOptionItemsTag_0():
    super.jinit_TableTag_0()
    self.jfields_BasicOptionItemsTag()
    setTagHelperFactory_1(BasicOptionItemsHelperFactory.new().jinit_BasicOptionItemsHelperFactory_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setTagRequestHelperFactory_1(BasicOptionItemsRequestHelperFactory.new().jinit_BasicOptionItemsRequestHelperFactory_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

