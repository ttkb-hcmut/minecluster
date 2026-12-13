defmodule Testings do
  def run(suite\\"hello_world") do
    case suite do
      "join_group" ->
        t_configure_node()
        t_start()
        t_connect_to()
        t_create_group()
      "create_group" ->
        t_configure_node()
        t_start()
        t_create_group()
      "hello_world" ->
        t_configure_node()
        t_start()
        t_connect_to()
        t_msg()
        t_disconnect()
    end
  end
  def t_create_group(name\\"t_create_group")do
    Wit.runCommand(["group","delete",name])
    Wit.runCommand(["group","make",name])
    Wit.runCommand(["group","status"])
    Wit.runCommand(["group","server","java","1.20.1"])
    Wit.runCommand(["group","status"])
  end
  def t_configure_node() do
    Wit.runCommand(["config","guiSocket","nil"])
    Wit.runCommand(["config","cookie","ballsack"])
    Wit.runCommand(["config","logLevel","info","detail","warning","error"])
  end
  def t_connect_to() do
    case IO.gets("Enter the <address> <cookie> separated by a space to connect to: ") |> String.split(" ") do
      [] -> nil
      [a] -> Wit.runCommand(["connect",String.trim(a),"ballsack"])
      [a,c] -> Wit.runCommand(["connect",a,c])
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
