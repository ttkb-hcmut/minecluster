We define that a system is _portable_, or self-contained, if using it doens't require pulling more files from external sources, which are remote sources and environmental, platform-specific runtimes. For example, an application with all DLLs and an exe to start is portable; an online installer wouldn't be portable; an offline installer is portable if it simply extracts files eg. GTA 4 Patcher, although it is not singular because to use it you need to go through installation steps. For example, a JAR / Mix application is cross-platform, but not portable because it depends on a local JVM / ERTS installation.

We define that a system is _singular_ if it can be executed / its main flow can be entered by one step. For example, Obsidian (the appimage) is singular. Prism isn't singular because it goes through a setup program.

We define that a system is _stateless_

Achieving these non-functional requirements isn't simple, and most of the time not realistic. So far there is no generalizing framework to achieve these; Elixir's Burrito is close to this as it wraps a BEAM application to be bundled with an ERTS, but there are other dynamic dependencies eg. Firebase, the Python interpreter, which are beyond the scope of Elixir. Instead, we have developed a methodology
