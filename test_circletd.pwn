/*

 	Test of include c_textdraw

*/

#include <a_samp>
#include <foreach>
#include <zcmd>
#include <sscanf2>
#include <c_textdraw>

public OnFilterScriptInit()
{
	return 1;
}

public OnFilterScriptExit()
{
	return 1;
}


CMD:create(playerid, params[])
{
	new	text[6], Float:coord[4];
	if(sscanf(params, "s[6]ffF(320.0)F(240.0)", text, coord[0], coord[1], coord[2], coord[3])) return SendClientMessage(playerid, -1, "Correct usage: \"/create [text] [radius] [diff] [x] [y]\"");
	if(!TD_DestroyCircle(playerid)) TD_CreateCircle(playerid, text, 0x000000FF, coord[2], coord[3], coord[0], coord[1]);
	return true;
}

CMD:activate(playerid, params[])
{
	TD_ActivateCircle(playerid, 0x00FFFFFF, strval(params));
	return true;
}

CMD:stop(playerid, params[])
{
	TD_StopCircle(playerid);
	return true;
}

CMD:destroy(playerid, params[])
{
	TD_DestroyCircle(playerid);
	return true;
}

CMD:resume(playerid, params[])
{
	TD_ResumeCircle(playerid);
	return true;
}

CMD:pause(playerid, params[])
{
	TD_PauseCircle(playerid);
	return true;
}

public OnPlayerCircleFinish(playerid)
{
	SendClientMessage(playerid, 0xFFFFFFFF, "Finished!");
	return true;
}
