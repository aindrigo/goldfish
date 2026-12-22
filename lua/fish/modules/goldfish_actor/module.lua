MODULE.Dependencies = { "goldfish_base", "goldfish_sync", "serial" } -- goldfish_sync for ready event

function MODULE:PreEnable()
    goldfish.actor = {}
    goldfish.actor.registry = {}
    goldfish.actor.objects = {}
    goldfish.actor.queue = {}
    goldfish.actor.states = {}

    --- @enum goldfish.actor.OperationType
    goldfish.actor.OperationType = {
        VariableSet = 0,
        VariableReset = 1,

        ObjectCreate = 2,
        ObjectDestroy = 3,

        RemoteProcedureCall = 4
    }

    goldfish.actor.serialSettings = serial.Profile.PERSISTENCE
    goldfish.actor._type = type
    function type(v)
        if istable(v) then
            local mt = getmetatable(v)
            if istable(mt) and mt.__actor_name then
                return mt.__actor_name
            end
        end

        return goldfish.actor._type(v)
    end

end

function MODULE:PostDisable()
    type = goldfish.actor._type
    goldfish.actor = nil
end
