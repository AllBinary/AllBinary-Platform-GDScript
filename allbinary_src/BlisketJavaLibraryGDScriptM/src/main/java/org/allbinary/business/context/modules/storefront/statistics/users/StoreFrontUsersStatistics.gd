# Generated Code Do Not Modify
# package org.allbinary.business.context.modules.storefront.statistics.users
class_name StoreFrontUsersStatistics
extends JObject

const jinterfaces_StoreFrontUsersStatistics = " StoreFrontUsersStatisticsInterface "
const jclassname_StoreFrontUsersStatistics = "org.allbinary.business.context.modules.storefront.statistics.users.StoreFrontUsersStatistics"
var totalNumberOfUsers = null
var totalUsersByRoleHashMap = null

func jfields_StoreFrontUsersStatistics():
    return self

func jinit_StoreFrontUsersStatistics_1(storeFrontInterface):
    super.jinit_JObject_0()
    self.jfields_StoreFrontUsersStatistics()
    self.totalUsersByRoleHashMap = StdUtil.getInstance_0().createHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var userEntityInterface = UserEntityFactory.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var userVector = userEntityInterface.getCustomers_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.totalNumberOfUsers = userVector.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var size = userVector.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if true:
        var index = 0
        while (index < size):
            var userInterface = userVector.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return self
            var nextUserRole = userInterface.getRole_0()
            if JThrowable.any_pending and JThrowable.pending != null: return self
            var currentNumberOfUsersForRole = getNewTotal_1(nextUserRole)
            if JThrowable.any_pending and JThrowable.pending != null: return self
            self.totalUsersByRoleHashMap.put_2(nextUserRole, currentNumberOfUsersForRole)
            if JThrowable.any_pending and JThrowable.pending != null: return self
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getNewTotal_1(userRole):
    var numberOfUsersForRoleLong = self.totalUsersByRoleHashMap.get_1(userRole)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (numberOfUsersForRoleLong == null):
        numberOfUsersForRoleLong = 0
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return (J.d_longValue_0(numberOfUsersForRoleLong) + 1)

func getNumberOfUsers_0():
    return self.totalNumberOfUsers

func getNumberOfUsersByRole_1(role):
    var totalForRole = self.totalUsersByRoleHashMap.get_1(role)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return totalForRole

func toHashMap_0():
    var hashMap = StdUtil.getInstance_0().createHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(StoreFrontUsersStatisticsData.getInstance_0().NUMBEROFUSERS, J.d_toString_0(getNumberOfUsers_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var setOfUserRoles = self.totalUsersByRoleHashMap.keySet_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var nextUserRole = null
    var userRoleArray = setOfUserRoles.toArray_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var size = J.jlen(userRoleArray)
    if true:
        var index = 0
        while (index < size):
            nextUserRole = userRoleArray[index]
            var totalForRole = self.totalUsersByRoleHashMap.get_1(nextUserRole)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            hashMap.put_2(J.d_toString_0(nextUserRole), J.d_toString_0(totalForRole))
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return hashMap

func toVector_0():
    return J.jnil()

func getKey_0():
    return J.jnil()

