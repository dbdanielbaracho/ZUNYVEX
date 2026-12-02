--!strict
-- Server-only. Callbacks must not yield. Exhausted jobs retain quarantine.
local Queue = {}
type Job = {recover: () -> (boolean, {string}), due: number, attempts: number}
function Queue.new(capacity: number, maxAttempts: number, baseDelay: number)
    assert(capacity >= 1 and capacity % 1 == 0)
    assert(maxAttempts >= 1 and maxAttempts <= 20 and maxAttempts % 1 == 0)
    assert(baseDelay > 0 and baseDelay < math.huge)
    local jobs: {Job} = {}
    local q = {}
    function q.count(): number return #jobs end
    function q.enqueue(recover: () -> (boolean, {string}), now: number): boolean
        if #jobs >= capacity then return false end
        table.insert(jobs, {recover = recover, due = now + baseDelay, attempts = 0})
        return true
    end
    -- Caller must retain callbacks rejected at capacity and exhausted jobs.
    function q.step(now: number, budget: number): (number, {Job})
        local processed = 0
        local exhausted: {Job} = {}
        local i = 1
        while i <= #jobs and processed < budget do
            local job = jobs[i]
            if job.due <= now then
                processed += 1
                job.attempts += 1
                local ok, done = pcall(job.recover)
                if ok and done == true then
                    table.remove(jobs, i)
                elseif job.attempts >= maxAttempts then
                    table.insert(exhausted, job)
                    table.remove(jobs, i)
                else
                    job.due = now + baseDelay * 2 ^ (job.attempts - 1)
                    i += 1
                end
            else
                i += 1
            end
        end
        return processed, exhausted
    end
    return q
end
return Queue
