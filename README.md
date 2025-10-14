Eventbrite Clone

This project is a simplified clone of Eventbrite, built with Ruby on Rails using PostgreSQL as the database. It allows users to create, manage, and view events in their city.

Features

User authentication with Devise

Bootstrap integration for responsive design

PWA (Progressive Web App) support

Event management:

Create, edit, and view events

Validations on date, duration, and price

User profile pages:

Display user information and created events

Accessible only by the authenticated user

Email notifications:

Welcome email after registration

Notification to event creators when a new participant joins

Pages

Home page: Lists all events

User profile: Shows personal information and created events

New event page: Form to create an event

Event show page: Displays details of a specific event

Technologies

Ruby on Rails 7

PostgreSQL

Devise (authentication)

Bootstrap (UI)

Letter Opener (local email preview)

PWA configuration

Setup

Clone the repository:

git clone https://github.com/yourusername/eventbrite.git
cd eventbrite


Install dependencies:

bundle install


Set up the database:

rails db:create db:migrate db:seed


Start the server:

rails server


Visit http://localhost:3000

Future Improvements

Event participation system

Image uploads

Admin dashboard