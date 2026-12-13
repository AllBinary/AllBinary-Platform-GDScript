# Generated Code Do Not Modify
# package org.allbinary.business.user.modules.customer.affiliate
class_name AffiliateUser
extends User

const jinterfaces_AffiliateUser = " "
const jclassname_AffiliateUser = "org.allbinary.business.user.modules.customer.affiliate.AffiliateUser"
var affiliateSales = null

func jfields_AffiliateUser():
    return self

func jinit_AffiliateUser_0():
    super.jinit_User_0()
    self.jfields_AffiliateUser()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.affiliateSales = AffiliateSales.new().jinit_AffiliateSales_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_AffiliateUser_1(userHashMap):
    super.jinit_User_1(userHashMap)
    self.jfields_AffiliateUser()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.affiliateSales = AffiliateSales.new().jinit_AffiliateSales_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func validateSession_1(weblisketSession):
    super.validateSession_1(weblisketSession)
    if JThrowable.any_pending and JThrowable.pending != null: return
    updateSession_1(weblisketSession)
    if JThrowable.any_pending and JThrowable.pending != null: return

func updateSession_1(weblisketSession):
    weblisketSession.setStoreName_1(getPermissions_0())
    if JThrowable.any_pending and JThrowable.pending != null: return

func isSessionValid_0():
    return self.affiliateSales.isValid_0()

