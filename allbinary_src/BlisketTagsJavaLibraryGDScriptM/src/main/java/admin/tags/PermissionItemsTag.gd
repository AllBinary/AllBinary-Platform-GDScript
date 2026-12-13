# Generated Code Do Not Modify
# package admin.tags
class_name PermissionItemsTag
extends TableTag

const jinterfaces_PermissionItemsTag = " "
const jclassname_PermissionItemsTag = "admin.tags.PermissionItemsTag"

func jfields_PermissionItemsTag():
    return self

func jinit_PermissionItemsTag_0():
    super.jinit_TableTag_0()
    self.jfields_PermissionItemsTag()
    setTagHelperFactory_1(PermissionItemsHelperFactory.new().jinit_PermissionItemsHelperFactory_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setTagRequestHelperFactory_1(PermissionItemsRequestHelperFactory.new().jinit_PermissionItemsRequestHelperFactory_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

