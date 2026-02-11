local socket = require("socket")
local client = socket.tcp()

client:connect("localhost", 12345)
-- client:send("Hello Server!\n")

local response = client:receive()
print("Server response: " .. response)
client:close()