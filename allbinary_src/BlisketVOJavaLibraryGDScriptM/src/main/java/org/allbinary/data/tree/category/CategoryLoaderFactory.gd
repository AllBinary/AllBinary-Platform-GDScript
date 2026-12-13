# Generated Code Do Not Modify
# package org.allbinary.data.tree.category
class_name CategoryLoaderFactory
extends JObject

const jinterfaces_CategoryLoaderFactory = " "
const jclassname_CategoryLoaderFactory = "org.allbinary.data.tree.category.CategoryLoaderFactory"

func jfields_CategoryLoaderFactory():
    return self

func jinit_CategoryLoaderFactory_0():
    super.jinit_JObject_0()
    self.jfields_CategoryLoaderFactory()
    pass
    return self

static func getInstance_1(categoryFactoryInterface):
    var logUtil = LogUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    while true:
        var jreturnN67489 = CategoryLoader.new().jinit_CategoryLoader_1(categoryFactoryInterface)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN67489
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var commonStrings = CommonStrings.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().ENTITYFACTORYERROR):
            logUtil.put_4(commonStrings.EXCEPTION, "CategoryNodeFactory", commonStrings.GET_INSTANCE, e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

