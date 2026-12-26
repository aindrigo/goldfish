util.AddNetworkString( "goldfish.command.run" )

function MODULE.Hooks:PlayerSay( client, text )
    if text[1] ~= "/" then return end

    local commandName, flags, tokens = goldfish.command.GetTokensAndFlags( text )
    local realCommandName = goldfish.command.GetRealCommandName( commandName )

    local issue, problemToken = goldfish.command.VerifyTokensAndFlags( realCommandName, flags, tokens )

    if issue then
        client:ChatPrint( ("%s: %s - %s"):format( commandName, issue, problemToken ) )
        return false
    end

    text = text:sub( #commandName, -1 )

    local command = goldfish.command.list[realCommandName]
    if command.adminOnly and not client:IsAdmin() then return end
    if command.superAdminOnly and not client:IsSuperAdmin() then return end

    local output = goldfish.command.Run( command, tokens, flags, text, client )
    if istable( output )then
        for i = 1, #output do
            client:ChatPrint( output[i] )
        end
    elseif isstring( output ) then
        client:ChatPrint( output )
    end

    return false
end
