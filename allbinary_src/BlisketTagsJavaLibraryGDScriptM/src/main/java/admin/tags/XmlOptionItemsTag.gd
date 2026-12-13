# Generated Code Do Not Modify
# package admin.tags
class_name XmlOptionItemsTag
extends TableTag

const jinterfaces_XmlOptionItemsTag = " "
const jclassname_XmlOptionItemsTag = "admin.tags.XmlOptionItemsTag"

func jfields_XmlOptionItemsTag():
    return self

func jinit_XmlOptionItemsTag_0():
    super.jinit_TableTag_0()
    self.jfields_XmlOptionItemsTag()
    setTagHelperFactory_1(XmlOptionItemsHelperFactory.new().jinit_XmlOptionItemsHelperFactory_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setTagRequestHelperFactory_1(XmlOptionItemsRequestHelperFactory.new().jinit_XmlOptionItemsRequestHelperFactory_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

