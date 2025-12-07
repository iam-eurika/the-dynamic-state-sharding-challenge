# the_dynmic_state_shard

## State management and performance.
- This app uses a single immutable object `AppState` as a state object, which includes the lists of `Task`s . 
- The `Task` and `AppState` classes are generated with a copyWith method from freezed which is used for copy data from the older state into a new one with the necessary changes.

- In order to avoid unecessary widget rebuilds, we leverage on provider's select method which allows us to listen to specific parts of our state to avoid unessary rebuilds.

