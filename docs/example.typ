Consider a user who sets up to host a server for their friend group to play.

This requires them to have the server program running on their machine, by either keep it running consistently and always available, or on demand has to start up the server. Both of these approaches puts limitation on the freedom of the person hosting the server and/or the people who wishes to play on the server.

At this point, a natural progression is to rent an SaaS or a dedicated Minecraft SaaS server hosting solution. However the current offerings on the market is either paid, which makes it less accessible to a large chunk of the player base that can't afford it, and free servers with great restriction on performance or server uptime. It is also unideal for the cases where your group already can run the server well, with the only limitation is just having it up consistently and doesn't need extra computation power that renting a server can provide and the cost associated with it

A more technical user would dedicate a machine for persistent running, and expose their machine to the internet via port forwarding, or use a VPN like Tailscale and expose through there more securely. // meh idk if we should mention this here as we will also be using tailscale like services to manage ports and connections

With our program, they can simply set up a cluster of them and their friend users to become a distributed cluster where any one of them can host the server for themselves whenever the need of the server comes. They have options to:
 - Join the server if someone is already hosting the server
 - Host the server if nobody is hosting the server
 - Onboard a new player to the group to become part of the cluster
//  - (Home)
//  - (Group)
//  - (config)
 //more USECASES rather than program descriptions here... 
The transferance of the handing off the hosting responsibility and the most up to date files are handled automatically using user's configuration (lets say they use Firebase or another file hosting service to be the cold storage for when nobody is there to hand off to) and the players only need to handle being able to connect to eachother's IP via Tailscale or similar


