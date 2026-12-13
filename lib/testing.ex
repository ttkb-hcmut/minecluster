defmodule Testings do
  def run(suite\\"connect_say_hi") do
    case suite do
      "connect_say_hi" ->
        t_configure_node()
        t_start()
        t_connectTo()
        t_msg()
        t_disconnect()
    end
  end
  def t_configure_node() do
    Wit.runCommand(["config","guiSocket","nil"])
    Wit.runCommand(["config","cookie","ballsack"])
    Wit.runCommand(["config","logLevel","info","detail","warning","error"])
  end
  def t_connectTo() do
    case IO.gets("Enter the address to connect to: ") do
      "" -> nil
      a -> Wit.runCommand(["connect",a])
    end
  end
  def t_start() do
    Wit.runCommand(["start"])
  end
  def t_msg() do
    Wit.runCommand(["msg","Hello World"])
  end
  def t_disconnect() do
    Wit.runCommand(["stop"])
  end
end
