# 📄 Product Requirement Document (PRD)
## Product: Badminton Matchmaking App

---

## 1. Overview
This application helps badminton communities play more enjoyably with a rating-based matchmaking system.  
Goals:  
- Balance games between amateur and experienced players.  
- Motivate players through rating & season systems.  
- Support both **single** and **double** modes with separate MMRs.  

---

## 2. Objectives
- Ensure fair gameplay.  
- Provide balanced rotation between single & double matches.  
- Create a fun progression system without being overly competitive.  

---

## 3. User Stories

### MVP

**MVP Checklist (User Story Format):**
- [ ] As a player, I can join the matchmaking queue and get automatically paired for single or double matches.
- [ ] As a player, I can play in casual mode (no rating update) and ranked mode (rating update).
- [ ] As an admin, I can create new matches and update match scores.
- [ ] As a player, I can see the status of matches (In Progress, Finished).
- [ ] As a player, I can see my rating updated after each match.

---

### Further Development

**Further Development Checklist (User Story Format):**
- [ ] As a player, I want a season system where season duration is configurable and ratings are soft-reset at the end of each season.
- [ ] As a player, I want to see a leaderboard for each season to track my position in the community.
- [ ] As a player, I want to earn badges and achievements for reaching certain milestones (e.g., “Play 10 times in a week”, “5-win streak”).
- [ ] As a player, I want an automatic and fair rotation system between single and double modes.
- [ ] As an admin, I want to view player statistics and rating history.
- [ ] As a player, I want to see my match history and progress across different seasons.

---

## 4. Matchmaking Logic

### 4.1 Rating System
- Use an **Elo/Glicko-like system**.  
- Two MMRs:  
  - **SingleMMR** → for 1v1 mode.  
  - **DoubleMMR** → for 2v2 mode.  

### 4.2 Elo Formula
Basic formula:
```
R_new = R_old + K * (S - E)
E = 1 / (1 + 10^((R_opponent - R_player)/400))
```

- **R_old** = previous rating  
- **K** = constant (e.g., 32)  
- **S** = actual result (1 = win, 0 = lose, 0.5 = draw)  
- **E** = expected score (probability of winning)  

### 4.3 Match Formation
- All players who mark themselves as "Ready" enter the **queue**.  
- The system checks the number of players:  
  - If **even** → can be divided into single or double matches.  
  - If **many players** → the system rotates (e.g., one round single, next round double).  
- If **only 4 players** and there is a large skill gap → pairing uses **damage control**:  
  - Double: Strong + Weak vs Medium + Medium.  
  - Single: choose pairing with the smallest rating difference.  
  - Rating updates are adjusted (minimal MMR loss for those who lose against much stronger players).  

### 4.4 Pairing Logic (Double)
- Calculate **team strength** = (MMR Player A + MMR Player B) / 2.  
- Find a combination of 4 players that minimizes the difference in team strength.  
- If perfect balance is not possible, choose the best combination (acceptable threshold).  

### 4.5 Match Flow & Score Handling
- Only players who mark themselves as "Ready" enter the queue and can be matched.  
- After a match is formed, its status becomes **In Progress**, and all players can see it.  
- **Admin/moderator** who creates the match is also responsible for **updating the score** for each match.  
- Updated scores immediately trigger MMR calculations for involved players.  
- There is no self-report or confirmation mechanism from other players for the MVP phase.

---

## 5. Elo Calculation Example

### 5.1 Single Match
- Player A rating = **1500**  
- Player B rating = **1700**  
- K = 32  
- Player A wins.  

Calculate Expected Score:  
- `E_A = 1 / (1 + 10^((1700-1500)/400)) = 0.36`  
- `E_B = 1 - 0.36 = 0.64`  

Update Rating:  
- Player A (win): `1500 + 32 * (1 - 0.36) = 1520.5`  
- Player B (lose): `1700 + 32 * (0 - 0.64) = 1679.5`  

---

### 5.2 Double Match
- Team 1: Player A (1500) + Player B (1400) → Avg = 1450  
- Team 2: Player C (1600) + Player D (1550) → Avg = 1575  
- K = 32  
- Result: Team 1 wins.  

Expected Score:  
- `E_Team1 = 1 / (1 + 10^((1575-1450)/400)) = 0.31`  
- `E_Team2 = 0.69`  

Update for each player:  
- Team 1 (win):  
  - Player A: `1500 + 32 * (1 - 0.31) = 1522`  
  - Player B: `1400 + 32 * (1 - 0.31) = 1422`  
- Team 2 (lose):  
  - Player C: `1600 + 32 * (0 - 0.69) = 1578`  
  - Player D: `1550 + 32 * (0 - 0.69) = 1528`  

---

## 6. Season System
- **Season length:** configurable.  
- **Soft reset:** after each season, ratings are adjusted towards the average (e.g., 60% of previous rating + 40% baseline).  
- Leaderboard per season.  

---

## 7. Rotation & Fairness
- The system records the number of single vs double matches per user.  
- If there is an imbalance → the system prioritizes users for the mode they have played less.  
- Admin can override the mode (if the community wants full double/single).  

---

## 8. Gamification
- Badges & achievements (e.g., “Play 10 times in a week”, “5-win streak”).  
- Casual mode: play without rating updates (for fun).  
- Ranked mode: play with rating updates.  

---

## 9. Key Metrics
- Average match balance (difference in team ratings < 100 points).  
- Player retention rate per season.  
- Number of games per session.  
