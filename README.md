# the_dynmic_state_shard

## State Management and Performance

- The app uses a single immutable AppState object to represent the entire application state, including the full list of Task objects.

- Both Task and AppState are generated with Freezed, giving us a copyWith method that makes it easy to create a new state based on the previous one while keeping immutability intact.

- To prevent unnecessary widget rebuilds, the UI uses Provider’s select method. This allows a widget to subscribe to only the specific field it cares about, instead of listening to changes in the entire state object.

- As a result, UI elements like the title bar never rebuild when tasks are added or updated, even though the overall application state has changed.