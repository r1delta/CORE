// Survival skill tree. Titanfall Online read this from resource/tfodata_r1/survival_skill_tree.csv through
// GetSurvivalSkillTree_Native(); the rows and field names are that table's. Loaded by the server, client and UI VMs.
// Indexed by skill code. Codes 1 to 3 are the three tech types (the tactical ability picked at the start).
// precondition_skill: the code that must be learned first (0 = none). script_string: what the server runs
// (ApplySkill_ScriptString). mod_string: "<slot> <weapon mod>" for skills that add a weapon mod instead.
// used_skill_point: how many skills (the tech type counts) must be learned before this one; every skill costs one point.
// Changes from Titanfall Online's table: Move Speed 1 (code 4) is the survivors' speed without skills, so the code is
// free; each tech type's branch is its cooldown skill, then a Pilot Kit (Stealth Kit, Minion Detector within
// SURVIVAL_MINION_DETECTOR_RADIUS, Run & Gun), then its duration skill, in place of the permanent ability.

const SURVIVAL_SKILL_COUNT = 26	// the highest skill code

function GetSurvivalSkillTree()
{
	local tree = {}
	tree[ 1 ] <- { skill_code = 1, precondition_skill = 0, script_string = "", mod_string = "", used_skill_point = 0, print_name = "#WPN_CLOAK" }
	tree[ 2 ] <- { skill_code = 2, precondition_skill = 0, script_string = "", mod_string = "", used_skill_point = 0, print_name = "#WPN_RADAR" }
	tree[ 3 ] <- { skill_code = 3, precondition_skill = 0, script_string = "", mod_string = "", used_skill_point = 0, print_name = "#WPN_STIM" }
	tree[ 5 ] <- { skill_code = 5, precondition_skill = 0, script_string = "SetMoveSpeed 0", mod_string = "", used_skill_point = 2, print_name = "#SKILL_MOVE_SPEED_UP_2" }
	tree[ 6 ] <- { skill_code = 6, precondition_skill = 5, script_string = "EnableDoubleJump", mod_string = "", used_skill_point = 4, print_name = "#SKILL_DOUBLE_JUMP" }
	tree[ 7 ] <- { skill_code = 7, precondition_skill = 6, script_string = "EnableWallRun", mod_string = "", used_skill_point = 8, print_name = "#SKILL_WALL_RUN" }
	tree[ 8 ] <- { skill_code = 8, precondition_skill = 0, script_string = "IncreaseMaxHP +200", mod_string = "", used_skill_point = 4, print_name = "#SKILL_MAX_HP_UP" }
	tree[ 9 ] <- { skill_code = 9, precondition_skill = 0, script_string = "SetPrimaryWeapon mp_weapon_g2", mod_string = "", used_skill_point = 4, print_name = "#SKILL_PRIMARY_WEAPON" }
	tree[ 10 ] <- { skill_code = 10, precondition_skill = 9, script_string = "", mod_string = "primary damage_x15", used_skill_point = 4, print_name = "#SKILL_PRIMARY_UP" }
	tree[ 11 ] <- { skill_code = 11, precondition_skill = 1, script_string = "", mod_string = "offhand1 cooltime_x15", used_skill_point = 2, print_name = "#SKILL_OFFHAND1_COOL_TIME" }
	tree[ 12 ] <- { skill_code = 12, precondition_skill = 11, script_string = "GivePassive pas_stealth_movement", mod_string = "", used_skill_point = 6, print_name = "#GEAR_STEALTH_KIT" }
	tree[ 13 ] <- { skill_code = 13, precondition_skill = 12, script_string = "", mod_string = "offhand1 duration_x15", used_skill_point = 10, print_name = "#SKILL_OFFHAND1_DURATION" }
	tree[ 14 ] <- { skill_code = 14, precondition_skill = 2, script_string = "", mod_string = "offhand1 cooltime_x15", used_skill_point = 2, print_name = "#SKILL_OFFHAND1_COOL_TIME" }
	tree[ 15 ] <- { skill_code = 15, precondition_skill = 14, script_string = "EnableMinionDetector", mod_string = "", used_skill_point = 6, print_name = "#GEAR_AI_DETECTION" }
	tree[ 16 ] <- { skill_code = 16, precondition_skill = 15, script_string = "", mod_string = "offhand1 duration_x15", used_skill_point = 10, print_name = "#SKILL_OFFHAND1_DURATION" }
	tree[ 17 ] <- { skill_code = 17, precondition_skill = 3, script_string = "", mod_string = "offhand1 cooltime_x15", used_skill_point = 2, print_name = "#SKILL_OFFHAND1_COOL_TIME" }
	tree[ 18 ] <- { skill_code = 18, precondition_skill = 17, script_string = "GivePassive pas_run_and_gun", mod_string = "", used_skill_point = 6, print_name = "#GEAR_RUNGUN_KIT" }
	tree[ 19 ] <- { skill_code = 19, precondition_skill = 18, script_string = "", mod_string = "offhand1 duration_x15", used_skill_point = 10, print_name = "#SKILL_OFFHAND1_DURATION" }
	tree[ 20 ] <- { skill_code = 20, precondition_skill = 0, script_string = "GiveOffhand0 mp_weapon_frag_grenade", mod_string = "", used_skill_point = 0, print_name = "#WPN_FRAG_GRENADE" }
	tree[ 21 ] <- { skill_code = 21, precondition_skill = 20, script_string = "", mod_string = "offhand0 ordnance_ammo_1", used_skill_point = 4, print_name = "#SKILL_OFFHAND0_AMMO_1" }
	tree[ 22 ] <- { skill_code = 22, precondition_skill = 21, script_string = "", mod_string = "offhand0 ordnance_ammo_2", used_skill_point = 6, print_name = "#SKILL_OFFHAND0_AMMO_2" }
	tree[ 23 ] <- { skill_code = 23, precondition_skill = 0, script_string = "EnableTitan", mod_string = "", used_skill_point = 6, print_name = "#SKILL_ENABLE_TITAN" }
	tree[ 24 ] <- { skill_code = 24, precondition_skill = 23, script_string = "EnableTitanOffhand0", mod_string = "", used_skill_point = 8, print_name = "#SKILL_TITAN_OFFHAND1" }
	tree[ 25 ] <- { skill_code = 25, precondition_skill = 23, script_string = "EnableTitanOffhand1", mod_string = "", used_skill_point = 8, print_name = "#SKILL_TITAN_OFFHAND0" }
	tree[ 26 ] <- { skill_code = 26, precondition_skill = 0, script_string = "EnableHacking", mod_string = "", used_skill_point = 2, print_name = "#SKILL_ENABLE_HACKING" }
	return tree
}
