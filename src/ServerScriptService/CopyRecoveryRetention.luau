--!strict
-- Server-only admission controller. Reserve capacity BEFORE starting a copy.
-- Callbacks must not yield. Exhaustion never releases physical quarantine.
local Queue = if script then require(script.Parent.CopyRecoveryQueue) else nil
local Retention = {}
type Recovery = () -> (boolean, {string})
type Ticket = {state: string, recover: Recovery?}
function Retention.new(capacity: number, attempts: number, delay: number, queueModule: any?)
    local factory = queueModule or Queue
    assert(factory, "CopyRecoveryQueue dependency required")
    local queue = factory.new(capacity, attempts, delay)
    local tickets: {[number]: Ticket} = {}
    local serial = 0
    local count = 0
    local controller = {}
    function controller.reserve(): number?
        if count >= capacity then return nil end
        serial += 1
        tickets[serial] = {state = "reserved"}
        count += 1
        return serial
    end
    function controller.complete(id: number): boolean
        local ticket = tickets[id]
        if not ticket or ticket.state ~= "reserved" then return false end
        tickets[id] = nil
        count -= 1
        return true
    end
    function controller.retain(id: number, recover: Recovery, now: number): boolean
        local ticket = tickets[id]
        if not ticket or ticket.state ~= "reserved" then return false end
        local function wrapped(): (boolean, {string})
            local done, remaining = recover()
            if done then
                tickets[id] = nil
                count -= 1
            end
            return done, remaining
        end
        ticket.recover = wrapped
        ticket.state = "held"
        if queue.enqueue(wrapped, now) then ticket.state = "queued" end
        return true
    end
    function controller.step(now: number, budget: number): number
        local processed, exhausted = queue.step(now, budget)
        for _, job in exhausted do
            for _, ticket in tickets do
                if ticket.recover == job.recover then
                    ticket.state = "held"
                    break
                end
            end
        end
        return processed
    end
    -- Explicit retry only after a changed condition; never automatically loop exhausted jobs.
    function controller.retry(id: number, now: number): boolean
        local ticket = tickets[id]
        if not ticket or ticket.state ~= "held" or not ticket.recover then return false end
        if not queue.enqueue(ticket.recover, now) then return false end
        ticket.state = "queued"
        return true
    end
    function controller.count(): number return count end
    function controller.state(id: number): string?
        local ticket = tickets[id]
        return if ticket then ticket.state else nil
    end
    return controller
end
return Retention
