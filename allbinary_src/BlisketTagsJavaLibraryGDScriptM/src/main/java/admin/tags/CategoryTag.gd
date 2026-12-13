# Generated Code Do Not Modify
# package admin.tags
class_name CategoryTag
extends TableTag

const jinterfaces_CategoryTag = " "
const jclassname_CategoryTag = "admin.tags.CategoryTag"
var logUtil = null
var xsl = null

func jfields_CategoryTag():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_CategoryTag_0():
    super.jinit_TableTag_0()
    self.jfields_CategoryTag()
    setTagHelperFactory_1(CategoryHelperFactory.new().jinit_CategoryHelperFactory_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setTagRequestHelperFactory_1(CategoryRequestHelperFactory.new().jinit_CategoryRequestHelperFactory_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func setXsl_1(value):
    self.xsl = value

func viewCategory_0():
    while true:
        var anyType = CategoryRequestHelperFactory.new().jinit_CategoryRequestHelperFactory_0().getInstance_2(getPropertiesHashMap_0(), self.pageContext)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var helperClass = J.d_getClass_0(anyType)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var method = helperClass.getMethod_2("viewCategory", null)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var result = method.invoke_2(anyType, null)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return result
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "LicensingException")):
        var e = JThrowable.take()
        JThrowable.jraise(e)
        return J.jnil()
    elif JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var error = "Failed to view a Category"
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "viewCategory()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return error
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func viewCategories_0():
    while true:
        var anyType = CategoryRequestHelperFactory.new().jinit_CategoryRequestHelperFactory_0().getInstance_2(getPropertiesHashMap_0(), self.pageContext)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var helperClass = J.d_getClass_0(anyType)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var method = helperClass.getMethod_2("viewCategories", null)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var result = method.invoke_2(anyType, null)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return result
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "LicensingException")):
        var e = JThrowable.take()
        JThrowable.jraise(e)
        return J.jnil()
    elif JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var error = "Failed to view a Categories"
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "viewCategories()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return error
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func doStartTag_0():
    while true:
        if isEnabled_0():
            if (getCommand_0() != null):
                getPropertiesHashMap_0().put_2(TransformInfoData.getInstance_0().TEMPLATEFILENAME, self.xsl)
                if JThrowable.any_pending and JThrowable.pending != null: break
                if (J.d_compareTo_1(getCommand_0(), CategoryData.getInstance_0().VIEW) == 0):
                    var output = viewCategory_0()
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().JSPTAGEXTRAOUTPUT):
                        self.pageContext.getOut_0().print_1(output)
                        if JThrowable.any_pending and JThrowable.pending != null: break
                    if JThrowable.any_pending and JThrowable.pending != null: break
                elif (J.d_compareTo_1(getCommand_0(), CategoryData.getInstance_0().VIEW) == 0):
                    var output = viewCategories_0()
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().JSPTAGEXTRAOUTPUT):
                        self.pageContext.getOut_0().print_1(output)
                        if JThrowable.any_pending and JThrowable.pending != null: break
                    if JThrowable.any_pending and JThrowable.pending != null: break
                else:
                    var jreturnN68856 = super.doStartTag_0()
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    return jreturnN68856
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return J.jstaticof(CategoryTag, "SKIP_BODY")
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "LicensingException")):
        var e = JThrowable.take()
        AbResponseHandler.sendJspTagLicensingRedirect_2(self.pageContext, e)
        if JThrowable.any_pending and JThrowable.pending != null: return 0
        return J.jstaticof(CategoryTag, "SKIP_BODY")
    elif JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        AbResponseHandler.sendJspTagRedirect_2(self.pageContext, e)
        if JThrowable.any_pending and JThrowable.pending != null: return 0
        return J.jstaticof(CategoryTag, "SKIP_BODY")
    if JThrowable.any_pending and JThrowable.pending != null: return 0

