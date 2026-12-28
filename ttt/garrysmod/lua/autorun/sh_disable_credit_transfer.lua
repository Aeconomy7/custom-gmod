-- Disables credit transfers between players (shop "Transfer" tab and ttt_transfer_credits command).
-- TTT2 checks the TTT2CanTransferCredits hook on both realms:
--   client - greys out the Transfer button and shows the returned message
--   server - rejects the transfer before any credits move

if SERVER then
    AddCSLuaFile()
end

hook.Add("TTT2CanTransferCredits", "TRT_DisableCreditTransfer", function(sender, recipient, credits)
    return false, "Credit transfers are disabled on this server."
end)
