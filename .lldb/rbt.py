import lldb

def rbt(debugger, command, exe_ctx, result, internal_dict):
    """rbt [N] - backtrace with frame #0 last; optionally only the N innermost frames."""
    thread = exe_ctx.GetThread()
    if not thread.IsValid():
        result.SetError("no thread selected")
        return
    total = thread.GetNumFrames()
    count = min(int(command), total) if command.strip() else total
    selected = thread.GetSelectedFrame().GetFrameID()
    for i in reversed(range(count)):
        marker = "* " if i == selected else "  "
        result.AppendMessage(marker + str(thread.GetFrameAtIndex(i)))

def __lldb_init_module(debugger, internal_dict):
    debugger.HandleCommand("command script add --overwrite -f rbt.rbt rbt")
