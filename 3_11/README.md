# Exercise 3.11: Kubernetes diagram

The diagram shows a Kubernetes cluster running two applications: a
game server and a blog. It has three host machines (Node 1, 2 and 3),
and all three are used. My computer talks to the cluster with kubectl,
and HTTP requests from the internet reach the blog through its Service.

The diagram is in kubernetes-diagram.svg, with a text version in
kubernetes-diagram.md. The public link to the image is:

https://raw.githubusercontent.com/haseeb721/exercises-security-and-optimization/main/3_11/kubernetes-diagram.svg

The labels used are Cluster, Pod, Container, Service and Volume. A Pod
holds one or more Containers that share the same network, a Service
sends traffic to the right Pods, a Volume keeps data after a Pod
restarts, and the control plane decides which Node runs each Pod.
