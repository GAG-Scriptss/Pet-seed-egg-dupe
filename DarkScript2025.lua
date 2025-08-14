-- Define the URL for the external script
local url = "https://pastefy.app/1tYO03Je/raw"

-- Simple output for debugging
print("Attempting to load script from:", url)

-- Attempt to retrieve the script
local success, response = pcall(function()
    return game:HttpGet(url)
end)

-- Check if the request succeeded
if success and response then
    print("Script loaded successfully. Executing now...")
    local executeFunction, loadError = loadstring(response)
    
    if executeFunction then
        executeFunction()
        print("Script executed without errors.")
    else
        warn("Error while loading script:", loadError)
    end
else
    warn("Failed to retrieve script from URL.")
end
