# skillswap

Skill-exchange platform for CC316 + PC3180 (BSIT 3A DAY, Group PAUS).

## Stack
React + Vite · Node.js + Express · MySQL (XAMPP) · Gmail (nodemailer)

## Features
- Register / login with roles: student, instructor, admin
- Post skill offers and requests, browse and search
- Swap requests (accept / decline / cancel)
- TF-IDF recommender (emerging technology feature)
- Gmail email notifications

## Setup
1. Start Apache and MySQL in XAMPP, then import `database/schema.sql` in phpMyAdmin.
2. Backend:
   cd server
   copy .env.example .env   (then fill in the values)
   npm install
   npm start
3. Frontend (new terminal):
   cd client
   npm install
   npm run dev
4. Open http://localhost:5173

## Group
Januell A. Bucag (leader), Pitogo Justin John, Etulle John Kirk, Otod Ephraem, Pepito Jay Patrick
