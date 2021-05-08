# AppSettings States

```mermaid
%% https://mermaid-js.github.io/mermaid/#/stateDiagram?id=state-diagrams

stateDiagram-v2
    [*] --> AppsettingsState: Kickoff
    state AppsettingsState {
        [*] --> Loading: Load
        Loading --> Initialized: Success
        Loading --> Error: Error
        Initialized --> UpdatingState: InputReceived
        UpdatingState --> Initialized: Successful
        UpdatingState --> Error: Error
        Initialized --> Leaving: Leave
        Error --> [*]
        Leaving --> [*]
    }
```
