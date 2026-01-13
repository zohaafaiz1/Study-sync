# Study Sync – All-in-One Study App

End-to-end desktop study companion built with **C# WinForms**, integrating notes management, goal tracking, Pomodoro timers, AI assistance, and lifestyle tracking into a single platform.

---

## Project Overview

Study Sync helps students organize study materials, track academic progress, and stay productive.  
The application provides a structured repository for notes, dashboards for goal tracking, to-do lists, AI-assisted guidance, and curated educational resources—all in one interface.

---

## Architecture

- **UI Layer:** Windows Forms interface for all user interactions  
- **Business Logic Layer:** Handles goal calculations, AI recommendations, notifications, and productivity tools  
- **Data Access Layer:** Manages database operations for notes, user profiles, tasks, and activity tracking  
- **Database:** SQL Server / SQLite  
- **AI Assistant:** Mini AI assistant for instant study help  

---

## Features

### User Accounts & Profile Management
- Secure registration and login  
- Password reset  
- Editable profile with picture, bio, and interests  

### Study Notes Repository
- Upload, view, rate, and tag notes by subject/topic  
- Filter notes by rating and relevance  

### Goal Tracking & Productivity Tools
- Create, edit, and track academic goals  
- To-do list with priorities and deadlines  
- Pomodoro timer for focused study  

### Collaboration & Discussions
- Comment and reply on notes  
- Engage in peer discussions  

### Targeted Grade & Score Suggestions
- Input current scores and target grades  
- Receive mark combination suggestions for planning assessments  

### Lifestyle & Activity Tracker
- Track water intake, sleep, gym, and daily prayers  
- Categorize activities for balanced routines  

### Curated Educational Resources
- Subject-wise playlists and video links  

---

## Workflows

- **Notes Management:** Structured database with subject/topic tagging and rating system  
- **Task Management:** Tracks tasks, due dates, priorities, and goal completion metrics  
- **Progress Tracking:** Calculates goal completion percentages and study performance  
- **AI Assistance:** Provides instant explanations and guidance for study queries  

---

## Tech Stack

- **Language:** C#  
- **Framework:** WinForms  
- **Database:** SQL Server / SQLite  
- **Project Management:** Trello  
- **Version Control:** GitHub  


---

## Testing & Quality Assurance

- **Username:** 1–20 characters, invalid: 0 or >20  
- **Password:** 4–20 characters, invalid: <4 or >20  
- **Note Title:** 1–100 characters, invalid: 0 or >100  
- **File Type:** PDF only, invalid: other types  
- **Rating:** 1–5 stars, invalid: <1 or >5  
- **Goal Tracker:** 0–100%, invalid: <0 or >100  
- **Comments:** ≤300 characters, invalid: >300  

---

## Team & Responsibilities

| Team Member   | Role                                                                 |
|---------------|----------------------------------------------------------------------|
| Areeba Umair  | Project Lead, Frontend & Backend Development (Auth & Database)      |
| Zoha Faiz     | UI/UX Design, Frontend & Backend Development (Notes Upload, Profile Page) |

---

## Lessons Learned

- Clear team communication ensures smooth workflow  
- Early UI and database planning reduces development time  
- Practical application strengthens software engineering concepts  
- Layered architecture simplifies debugging and testing  
- Flexibility allows adaptation to unexpected challenges  
- Agile tools like Trello streamline task management
