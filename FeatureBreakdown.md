As an esports fan (USER)

- I want to be able to watch a livestream of a match of my favorite players so I can cheer for them live and learn from how they play  
- (core?) I want to be able to see matches results/ ongoing tournaments so I can keep up with the scene even when I miss a live match

As a player (USER)

- (core) I want to be able to enter a match against players of my skill level so the games are balanced and fun instead of one-sided stomps  
- (core) I want to be able to create/join/leave a team to enter the tournament so I can play and compete together with my friends  
- Find other players and explore their profiles so I can find teammates, scout opponents and compare my stats with others

As a tournament organizer (USER)

- (core?) I want to be able to create/remove/manage matches so the tournament bracket runs smoothly and on schedule  
- (core?) I want to be able to create/remove/manage tournament   
- I want to be able to ban players from my tournaments so I can keep cheaters and toxic players out of my events  
- I want to be able to manage livestreams of my tournaments so fans can follow my events and the tournament gets more exposure  
  - select which matches are to be streamed, select who can watch…

As an administrator (HOST)

- I want to be able to create/remove rules so the platform's code of conduct stays clear and up to date  
- (core) I want to be able to ban users who violate the rules server-wide so we have a chill environment with no rude players or cheaters

# 

# 

# 

# Esports Platform

### Core features and responsibilities

#### Feature: Entering a match

I want to be able to enter a match against players of my skill level so the games are balanced and fun instead of one-sided stomps

#### Feature breakdown

1. Player clicks a button to enter the matchmaking queue  
2. System gets information about player’s stats and geographical location  
3. System polls players from the queue with close rankings and geographical location  
4. The lobby is created as soon as there are enough players with close stats  
- Ensure  
- Ensure that every players’ client receive notification about a match found  
- Ensure every player clicked “Accept match” button was successfully connected to the lobby  
5. Players’ clients are connected to a server with the game lobby and then the match begins  
6. After game finishes, system collects players stats and match results and updates players ELO based on the results

#### Responsibilities

…

### Feature: Watching a livestream

As an esports fan I want to be able to watch a livestream of a match of my favorite players so I can cheer for them live and learn from how they play

#### Feature breakdown

1. Multiple ongoing matches are available for streaming  
2. User can search through them by the players in each of them  
3. User can pick any of the livestreams that are public or that they are allowed to watch by the organizer  
4. User can watch the livestream from the pov of any of the players  
5. User can engage with the livestream’s chat

#### Responsibilities

Searching through livestreams responsibilities

- Maintain a list of all running streams indexed by all the players in them  
- Fetch the correct stream (or streams if player is looking through past streams rather than live ones)   
- Only find streams that the current user can watch

Responsibilities of Authorizing user to watch

- for each stream keep whether it’s public or private \- if it is private keep a list of users who can watch  
- allow the search to fetch which streams are available for the currently searching user

Responsibilities of streaming itself 

- deliver the actual streams to the users  
- keep the streams from the pov of each player and allow the user to switch between them

Streaming chat responsibilities

- keep the chat history  
- allow users to send messages in the chat  
- allow kicking toxic users from the livestream chat

### Feature: Creating/Joining a Team

As a player, I want to be able to create/join/leave a team to enter the tournament so I can play and compete together with my friends

#### Feature breakdown

1. The player opens the team management page.  
2. The player chooses to create a new team or join an existing one.  
3. If creating a team, the player enters a team name.  
4. The system checks whether the team name is available.  
5. The system creates the team and assigns the player as its owner.  
6. If joining a team, the player searches for an existing team.  
7. The player sends a request to join the selected team.  
8. The team owner accepts or rejects the request.  
9. System updates the team membership.  
10. Players can leave the team.

#### Responsibilities

Team creation responsibilities:

- Validate team information.  
- Check team name availability.  
- Create and store team information.  
- Assign team ownership.

Team membership responsibilities:

- Search for existing teams.  
- Process team join requests.  
- Notify team owners about requests.  
- Allow owners to accept or reject requests.  
- Update team membership records.  
- Allow players to leave teams.

Team authorization responsibilities:

- Verify permission to manage a team.  
- Prevent unauthorized changes to team membership.  
- Handle team ownership when an owner leaves.

Team information responsibilities:

- Retrieve team details.  
- Display team members.  
- Maintain updated team information.

# Feature: Creating/Managing a Tournament

As a tournament organizer, I want to be able to create, remove, and manage tournaments so I can organize competitive events and allow players and teams to participate.

#### Feature breakdown

1. The organizer opens the tournament management page.  
2. The organizer chooses to create a new tournament.  
3. The organizer enters tournament information:  
* Tournament name and description  
* Game  
* Tournament format (single elimination, round robin, etc.)  
* Maximum number of participating teams/players  
* Registration deadline and tournament start date  
* Tournament rules  
4. The system validates the provided information.  
5. The system creates the tournament and assigns the current user as its organizer.  
6. The organizer opens registration for players/teams.  
7. Players or team owners submit registration requests.  
8. The system verifies that participants meet the tournament requirements and that free slots are available.  
9. Once registration closes, the system generates the tournament bracket based on the selected format.  
10. The tournament begins, and its status is updated as matches are played.  
11. The organizer can view and update tournament information, cancel the tournament, or remove a draft tournament.  
12. When all tournament matches are completed, the system marks the tournament as finished and stores its final results.

#### Responsibilities

Tournament creation responsibilities:

* Validate tournament information.  
* Create and store tournament data.  
* Assign tournament ownership to the organizer.  
* Ensure tournament settings are consistent (valid dates, participant limits, supported formats).

Tournament registration responsibilities:

* Allow players/teams to register for tournaments.  
* Verify participant eligibility.  
* Prevent duplicate registrations.  
* Enforce participant limits.  
* Maintain the list of registered participants.

Tournament lifecycle responsibilities:

* Maintain tournament status (Draft, Registration Open, In Progress, Completed, Cancelled).  
* Open and close registration.  
* Generate tournament brackets based on tournament format.  
* Track tournament progress based on match results.  
* Store final tournament standings.

Tournament management responsibilities:

* Allow organizers to update tournament information.  
* Allow organizers to cancel tournaments.  
* Allow deletion of draft tournaments.  
* Prevent invalid changes after a tournament has started.  
* Notify participants about important tournament changes.

Tournament authorization responsibilities:

* Verify that a user has permission to create tournaments.  
* Ensure that only authorized organizers can modify their tournaments.  
* Prevent unauthorized changes to tournament settings and participants.

# Feature: Creating and Managing Tournament Matches

As a tournament organizer, I want to be able to create, schedule, update, and cancel matches within my tournament so that participants know when and against whom they play, and the tournament progresses correctly.

#### Feature breakdown

1. The organizer opens a tournament they manage and navigates to its matches.  
2. The system displays the tournament’s existing matches, including participants, scheduled times, and current statuses.  
3. The organizer selects a match generated from the tournament bracket or creates a match where the tournament format allows it.  
4. The organizer enters or updates match information:  
   * Participating players or teams.  
   * Tournament round or bracket position.  
   * Scheduled start time.  
   * Match-specific instructions.  
5. The system validates the information:  
   * Participants are registered and eligible for the tournament.  
   * A player or team is not assigned to both sides.  
   * The match is consistent with the tournament format and bracket.  
   * The scheduled time does not conflict with another scheduled match for either participant.  
6. The system saves the match and notifies the participants about its creation or any relevant changes.  
7. When play begins, the system records the match as in progress.  
8. When play ends, the system retrieves the result from the game integration. If automatic retrieval is unavailable, the organizer enters the result manually.  
9. The system validates the result and records the match as completed once an authoritative result is available.  
10. The system updates the tournament bracket or standings and assigns participants to subsequent matches where applicable.  
11. Before a match starts, the organizer can reschedule or cancel it. A match may be deleted only if it has not started and deletion does not invalidate the bracket.  
12. If a recorded result needs correction, the organizer uses a separate correction flow. The system checks whether dependent matches have started before allowing changes.

#### Responsibilities:

Match creation and scheduling responsibilities

* Create matches manually or accept matches generated by tournament management.  
* Associate each match with its tournament and round.  
* Validate participant eligibility and bracket consistency.  
* Store match details and scheduled start times.  
* Detect scheduling conflicts involving the same participants.

Match lifecycle responsibilities

* Maintain match statuses: Scheduled, In Progress, Completed, and Cancelled.  
* Allow only valid status transitions.  
* Record actual start and completion times.  
* Restrict changes after a match has started.  
* Prevent deletion of matches with recorded results or dependent matches.

Match result responsibilities

* Receive results from the game integration or authorized manual entry.  
* Validate scores and determine the outcome according to tournament rules.  
* Prevent duplicate result processing.  
* Store the result and its source.  
* Record corrections and prevent changes that would invalidate matches already underway.

Tournament progression responsibilities

* Notify tournament management when a match result is finalized.  
* Advance participants according to the tournament format.  
* Update standings or bracket positions.  
* Handle corrections without advancing participants twice.

Authorization and notification responsibilities

* Verify that the organizer has permission to manage the tournament’s matches.  
* Prevent unauthorized changes to participants, schedules, and results.  
* Notify affected participants about scheduling changes and cancellations.  
* Keep an audit history of important changes.

