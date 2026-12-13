# Generated Code Do Not Modify
# package org.allbinary.business.user.quoterequest
class_name QuoteRequest
extends JObject

const jinterfaces_QuoteRequest = " "
const jclassname_QuoteRequest = "org.allbinary.business.user.quoterequest.QuoteRequest"
var logUtil = null
var commonStrings = null
var id = null
var userName = null
var projectInfo = null
var userComments = null
var budget = null
var timeFrame = null
var comments = null

func jfields_QuoteRequest():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    return self

func jinit_QuoteRequest_2(userName, request):
    super.jinit_JObject_0()
    self.jfields_QuoteRequest()
    var quoteRequestData = QuoteRequestData.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.id = QuoteRequestIdGenerator.new().jinit_QuoteRequestIdGenerator_0().getNext_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setUserName_1(userName)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setProjectInfo_1(request.getParameter_1(quoteRequestData.PROJECT_INFO))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setUserComments_1(request.getParameter_1(quoteRequestData.CUSTOMER_COMMENTS))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setBudget_1(request.getParameter_1(quoteRequestData.BUDGET))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setTimeFrame_1(request.getParameter_1(quoteRequestData.TIMEFRAME))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setComments_1(request.getParameter_1(quoteRequestData.COMMENTS))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().TAGHELPER):
        self.logUtil.putF_3((J.jstrs("Created with: ") + J.jstr(toHashMap_0())), self, self.commonStrings.CONSTRUCTOR)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_QuoteRequest_1(hashMap):
    super.jinit_JObject_0()
    self.jfields_QuoteRequest()
    var quoteRequestData = QuoteRequestData.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.id = hashMap.get_1(quoteRequestData.ID)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setUserName_1(hashMap.get_1(UserData.USERNAME))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setProjectInfo_1(hashMap.get_1(quoteRequestData.PROJECT_INFO))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setUserComments_1(hashMap.get_1(quoteRequestData.CUSTOMER_COMMENTS))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setBudget_1(hashMap.get_1(quoteRequestData.BUDGET))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setTimeFrame_1(hashMap.get_1(quoteRequestData.TIMEFRAME))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setComments_1(hashMap.get_1(quoteRequestData.COMMENTS))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().TAGHELPER):
        self.logUtil.putF_3((J.jstrs("Created with: ") + J.jstr(toHashMap_0())), self, self.commonStrings.CONSTRUCTOR)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func isValid_0():
    while true:
        var valid = true
        if (((self.userName == null) or (J.s_length_0(self.userName) < 4)) or (J.s_length_0(self.userName) > 250)):
            valid = false
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (((self.projectInfo == null) or (J.s_length_0(self.projectInfo) < 0)) or (J.s_length_0(self.projectInfo) > AbSqlData.MAXBLOB)):
            valid = false
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (((self.userComments == null) or (J.s_length_0(self.userComments) < 0)) or (J.s_length_0(self.userComments) > AbSqlData.MAXBLOB)):
            valid = false
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (((self.budget == null) or (J.s_length_0(self.budget) < 0)) or (J.s_length_0(self.budget) > AbSqlData.MAXBLOB)):
            valid = false
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (((self.timeFrame == null) or (J.s_length_0(self.timeFrame) < 0)) or (J.s_length_0(self.timeFrame) > AbSqlData.MAXBLOB)):
            valid = false
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (((self.comments == null) or (J.s_length_0(self.comments) < 0)) or (J.s_length_0(self.comments) > AbSqlData.MAXBLOB)):
            valid = false
        if JThrowable.any_pending and JThrowable.pending != null: break
        return valid
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
            self.logUtil.put_4("Failed to validate form", self, self.commonStrings.IS_VALID, e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func validationInfo_0():
    while true:
        var stringBuffer = StringMaker.new().jinit_StringMaker_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (((self.userName == null) or (J.s_length_0(self.userName) < 4)) or (J.s_length_0(self.userName) > 250)):
            stringBuffer.append_1("Please enter a User Name with more than 4 characters.<br>")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (((self.projectInfo == null) or (J.s_length_0(self.projectInfo) < 0)) or (J.s_length_0(self.projectInfo) > AbSqlData.MAXBLOB)):
            stringBuffer.append_1((J.jstrs((J.jstrs("Please enter Project Info with less than ") + J.jstr(AbSqlData.MAXBLOB))) + J.jstrs(" characters.<br>")))
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (((self.userComments == null) or (J.s_length_0(self.userComments) < 0)) or (J.s_length_0(self.userComments) > AbSqlData.MAXBLOB)):
            stringBuffer.append_1((J.jstrs((J.jstrs("Please enter User Comments with less than ") + J.jstr(AbSqlData.MAXBLOB))) + J.jstrs(" characters.<br>")))
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (((self.budget == null) or (J.s_length_0(self.budget) < 0)) or (J.s_length_0(self.budget) > AbSqlData.MAXBLOB)):
            stringBuffer.append_1((J.jstrs((J.jstrs("Please enter Budget with less than ") + J.jstr(AbSqlData.MAXBLOB))) + J.jstrs(" characters.<br>")))
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (((self.timeFrame == null) or (J.s_length_0(self.timeFrame) < 0)) or (J.s_length_0(self.timeFrame) > AbSqlData.MAXBLOB)):
            stringBuffer.append_1((J.jstrs((J.jstrs("Please enter time frame with less than ") + J.jstr(AbSqlData.MAXBLOB))) + J.jstrs(" characters.<br>")))
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (((self.comments == null) or (J.s_length_0(self.comments) < 0)) or (J.s_length_0(self.comments) > AbSqlData.MAXBLOB)):
            stringBuffer.append_1((J.jstrs((J.jstrs("Please enter comments with less than ") + J.jstr(AbSqlData.MAXBLOB))) + J.jstrs(" characters.<br>")))
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN71581 = J.d_toString_0(stringBuffer)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN71581
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
            self.logUtil.put_4("Failed to generate validation error info", self, "validationInfo()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return "Error Validating Form"
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func toVector_0():
    var values = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.add_1(self.id)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.add_1(self.userName)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.add_1(self.projectInfo)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.add_1(self.userComments)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.add_1(self.budget)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.add_1(self.timeFrame)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.add_1(self.comments)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var calendar = Calendar.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var time = J.jnewstring(J.d_toString_0(calendar.getTimeInMillis_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.add_1(time)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.add_1(time)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return values

func toHashMap_0():
    var quoteRequestData = QuoteRequestData.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var values = StdUtil.getInstance_0().createHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.put_2(UserData.USERNAME, self.userName)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.put_2(quoteRequestData.PROJECT_INFO, self.projectInfo)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.put_2(quoteRequestData.CUSTOMER_COMMENTS, self.userComments)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.put_2(quoteRequestData.BUDGET, self.budget)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.put_2(quoteRequestData.TIMEFRAME, self.timeFrame)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.put_2(quoteRequestData.COMMENTS, self.comments)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var calendar = Calendar.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var time = J.jnewstring(J.d_toString_0(calendar.getTimeInMillis_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    values.put_2(EntryData.getInstance_0().LASTMODIFIED, time)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return values

func setUserName_1(value):
    self.userName = value

func setProjectInfo_1(value):
    self.projectInfo = value

func setUserComments_1(value):
    self.userComments = value

func setBudget_1(value):
    self.budget = value

func setTimeFrame_1(value):
    self.timeFrame = value

func setComments_1(value):
    self.comments = value
    var stringUtil = StringUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (self.comments == null):
        self.comments = stringUtil.EMPTY_STRING

func getUserName_0():
    return self.userName

func getProjectInfo_0():
    return self.projectInfo

func getUserComments_0():
    return self.userComments

func getBudget_0():
    return self.budget

func getTimeFrame_0():
    return self.timeFrame

func getComments_0():
    return self.comments

