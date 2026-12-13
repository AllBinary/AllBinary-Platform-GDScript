# Generated Code Do Not Modify
# package admin.tags
class_name BasicGroupItemsTag
extends TableTag

const jinterfaces_BasicGroupItemsTag = " "
const jclassname_BasicGroupItemsTag = "admin.tags.BasicGroupItemsTag"
var propertiesHashMap = null

func jfields_BasicGroupItemsTag():
    return self

func jinit_BasicGroupItemsTag_0():
    super.jinit_TableTag_0()
    self.jfields_BasicGroupItemsTag()
    setTagHelperFactory_1(BasicGroupItemsHelperFactory.new().jinit_BasicGroupItemsHelperFactory_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setTagRequestHelperFactory_1(BasicGroupItemsRequestHelperFactory.new().jinit_BasicGroupItemsRequestHelperFactory_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

