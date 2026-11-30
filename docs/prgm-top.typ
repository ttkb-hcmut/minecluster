#let note = [Spiritual continuation of kinten's Programming with top-level]

#let content = [
The iex is exposed to a library of tools: functions and modules from the current projects and others, they are used as a kind of shell command for the user to interact with the current project system just as the shell interacts with the kernel. This is just one instance of the known available techniques in Programming with top-level, we continue where we left off.

Like most CLIs, the iex can be used to show values and types aka. inspection. Elixir is extra special to provide the specialized $"IO"."inspect"$ function which is specialized for debug logging, it prints nested structures and with great details.

Elixir is a compiled programming language, an Elixir project (usually managed by Mix) is compiled when starting an iex shell. When there are source code changes, the user should restart the iex shell. But the user can choose to in-place code reload via $"Code"."reload"$. The behavior is that, a new module will be loaded and will supersede the old module. All Elixir code are stateless, so supersession is sound.
]
