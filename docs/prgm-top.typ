#let note = [Spiritual continuation of kinten's Programming with top-level]

#let content = [
The iex is exposed to a library of tools: functions and modules from the current projects and others, they are used as a kind of shell command for the user to interact with the current project system just as the shell interacts with the kernel. This is just one instance of the known available techniques in Programming with top-level, we continue where we left off.

Like most CLIs, the iex can be used to show values and types aka. inspection. Elixir is extra special to provide the specialized $"IO"."inspect"$ function which is specialized for debug logging, it prints nested structures and with great details.

Elixir is a compiled programming language, an Elixir project (usually managed by Mix) is compiled when starting an iex shell. When there are source code changes, the user should restart the iex shell. But the user can choose to in-place code reload via $"Code"."reload"$. The behavior is that, a new module will be loaded and will supersede the old module. All Elixir code are stateless, so supersession is sound.

Logging to screen is very pleasant for async, concurrent code. The CLI prompt doesn't get clipped for new async messages, something that most CLIs don't support.

The interactive shell also exposes itself through a rich API set ie. through the $"IEx"$ module, demonstrating iex's high programmability. It's possible to configure history behavior, syntax highlighting, etc.

_Example_. For $"Firebase"_0$, the development environment involves an editor to write code, and an interactive Elixir shell instance to execute and test the code. Specifically, code changes can be sync-ed with the Elixir shell by running $"Code"."reload"$, which creates a new $"Firebase"_0$ module which supersedes the previous one of the same name. The user can then use the new code. In the same $"Firebase"_0$ module, standalone test functions can be created. These functions aren't used by production code so they will be eliminated in production compilation. But they are available in the Elixir shell which is development mode. The user can run these functions individually. These are unit tests and intergration tests, they assert the flow of an average library user. These tests also dual-purpose as example code.
]

(#note)

#content
