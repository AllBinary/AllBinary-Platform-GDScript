# Generated Code Do Not Modify
# package admin.tags
class_name StaticPagesTag
extends TableTag

const jinterfaces_StaticPagesTag = " "
const jclassname_StaticPagesTag = "admin.tags.StaticPagesTag"
var logUtil = null
var xslFile = null

func jfields_StaticPagesTag():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_StaticPagesTag_0():
    super.jinit_TableTag_0()
    self.jfields_StaticPagesTag()
    setTagHelperFactory_1(StaticPagesHelperFactory.new().jinit_StaticPagesHelperFactory_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setTagRequestHelperFactory_1(StaticPagesRequestHelperFactory.new().jinit_StaticPagesRequestHelperFactory_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func setXsl_1(value):
    self.xslFile = value

func generateStaticPages_0():
    while true:
        var anyType = StaticPagesRequestHelperFactory.new().jinit_StaticPagesRequestHelperFactory_0().getInstance_2(getPropertiesHashMap_0(), self.pageContext)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var helperClass = J.d_getClass_0(anyType)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var method = helperClass.getMethod_2("generateStaticPages", null)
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
        var error = "Failed to generate staticpages table"
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "generateStaticPages()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return error
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func makePublic_0():
    while true:
        var anyType = StaticPagesRequestHelperFactory.new().jinit_StaticPagesRequestHelperFactory_0().getInstance_2(getPropertiesHashMap_0(), self.pageContext)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var helperClass = J.d_getClass_0(anyType)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var method = helperClass.getMethod_2("makePublic", null)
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
        var error = "Failed to makePublic"
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "makePublic()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return error
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func doStartTag_0():
    while true:
        if isEnabled_0():
            if (getCommand_0() != null):
                if (J.d_compareTo_1(getCommand_0(), SearchData.GENERATESTATICPAGES) == 0):
                    getPropertiesHashMap_0().put_2(TransformInfoData.getInstance_0().TEMPLATEFILENAME, self.xslFile)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    var output = generateStaticPages_0()
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().JSPTAGEXTRAOUTPUT):
                        self.pageContext.getOut_0().print_1(output)
                        if JThrowable.any_pending and JThrowable.pending != null: break
                    if JThrowable.any_pending and JThrowable.pending != null: break
                elif (J.d_compareTo_1(getCommand_0(), SearchData.MAKEPUBLIC) == 0):
                    var output = makePublic_0()
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().JSPTAGEXTRAOUTPUT):
                        self.pageContext.getOut_0().print_1(output)
                        if JThrowable.any_pending and JThrowable.pending != null: break
                    if JThrowable.any_pending and JThrowable.pending != null: break
                else:
                    var jreturnN68788 = super.doStartTag_0()
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    return jreturnN68788
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return J.jstaticof(StaticPagesTag, "SKIP_BODY")
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "LicensingException")):
        var e = JThrowable.take()
        AbResponseHandler.sendJspTagLicensingRedirect_2(self.pageContext, e)
        if JThrowable.any_pending and JThrowable.pending != null: return 0
        return J.jstaticof(StaticPagesTag, "SKIP_BODY")
    elif JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        AbResponseHandler.sendJspTagRedirect_2(self.pageContext, e)
        if JThrowable.any_pending and JThrowable.pending != null: return 0
        return J.jstaticof(StaticPagesTag, "SKIP_BODY")
    if JThrowable.any_pending and JThrowable.pending != null: return 0

