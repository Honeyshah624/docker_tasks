Title: Controlled Communication Between Docker Containers

In this project, you will create three Docker containers and configure their networking rules so that each container can communicate with only one specific container while being restricted from communicating with another.

The goal is to understand how Docker networking works and how communication between containers can be controlled using networking configurations or firewall rules.

You will design a communication pattern where each container can ping only one other container but is blocked from pinging another container.

Communication Rules

You must create three containers:

* Container 1
* Container 2
* Container 3
  The communication rules should be:

Container 1	Can ping Container 2	Cannot ping Container 3

Container 2	Can ping Container 3	Cannot ping Container 1

Container 3	Can ping Container 1	Cannot ping Container 2
