# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.game.skill
class_name GameSkill
extends JObject

const jinterfaces_GameSkill = " "
const jclassname_GameSkill = "org.allbinary.input.automation.module.game.skill.GameSkill"
var gameSkillType = null
var extra = null
var time = 0
var vector = null
var GAME_SKILL_LABEL = "GameSkill: "
var EXTRA_LABEL = "Extra: "
var TIME_LABEL = "Time: "
static var hashMap = null
static func jget_hashMap():
    jclinit_GameSkill()
    return hashMap
static func jset_hashMap(value):
    jclinit_GameSkill()
    hashMap = value
    return value

static var jclinitstate_GameSkill = false
static func jclinit_GameSkill():
    if jclinitstate_GameSkill:
        return
    jclinitstate_GameSkill = true
    hashMap = StdUtil.getInstance_0().createHashMap_0()

func jfields_GameSkill():
    return self

func jinit_GameSkill_3(gameSkillType, extra, time):
    jclinit_GameSkill()
    super.jinit_JObject_0()
    self.jfields_GameSkill()
    setGameSkillType_1(gameSkillType)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setExtra_1(extra)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setTime_1(time)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.vector = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    GameSkill.hashMap.put_2(J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1(getGameSkillType_0().getName_0()).append_1(CommonSeps.getInstance_0().SPACE).append_1(extra)), self)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getGameSkillType_0():
    return self.gameSkillType

func setGameSkillType_1(gameSkillType):
    self.gameSkillType = gameSkillType

func getExtra_0():
    return self.extra

func setExtra_1(extra):
    self.extra = extra

func getTime_0():
    return self.time

func setTime_1(time):
    self.time = time

func addProperty_1(gameSkillPropertyInterface):
    self.vector.add_1(gameSkillPropertyInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return

func getProperties_0():
    return self.vector

static func getInstance_2(gameSkillType, extra):
    jclinit_GameSkill()
    return GameSkill.hashMap.get_1(J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1(gameSkillType.getName_0()).append_1(CommonSeps.getInstance_0().SPACE).append_1(extra)))

func toString_0():
    var commonSeps = CommonSeps.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.GAME_SKILL_LABEL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(J.d_toString_0(getGameSkillType_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(commonSeps.SPACE)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.EXTRA_LABEL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(getExtra_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(commonSeps.SPACE)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.TIME_LABEL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.appendlong_1(getTime_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.d_toString_0(stringBuffer)

