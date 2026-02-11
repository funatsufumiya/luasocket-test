local socket = require("socket")
local server = socket.tcp()
server:bind("localhost", 12345)
server:listen(5)

print("Listening localhost:12345 ...")

while true do
    local client = server:accept()
    print("New client connected. Sent hello client and close.")
    client:send("Hello Client!\n")
    client:close()
end