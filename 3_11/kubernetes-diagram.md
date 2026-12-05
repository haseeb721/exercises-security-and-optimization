# Kubernetes diagram

The same diagram as an SVG is in kubernetes-diagram.svg. This is the
text version, so it can be read and edited by hand.

```mermaid
flowchart TB
  PC["My computer (kubectl)"] --> CP["Control plane: API server, scheduler, controller"]
  Internet["Internet (HTTP request)"] --> SVC_BLOG["Service: blog"]
  SVC_BLOG --> BLOG2["Pod: blog (Node 2)"]
  SVC_BLOG --> BLOG3["Pod: blog replica (Node 3)"]
  SVC_GAME["Service: game"] --> GAME1["Pod: game-server (Node 1)"]
  SVC_GAME --> GAME3["Pod: game-server replica (Node 3)"]

  subgraph Cluster["Cluster"]
    CP
    SVC_BLOG
    SVC_GAME
    subgraph Node1["Node 1 (host machine)"]
      GAME1 --> C1["Container: game server"]
      GAME1 --> C2["Container: logger"]
      V1["Volume: game data"]
    end
    subgraph Node2["Node 2 (host machine)"]
      BLOG2 --> C3["Container: blog website"]
      V2["Volume: blog uploads"]
    end
    subgraph Node3["Node 3 (host machine)"]
      BLOG3 --> C4["Container: blog website"]
      GAME3 --> C5["Container: game server"]
    end
  end
```
