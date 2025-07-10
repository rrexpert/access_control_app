# Access Control App

## Overview

This is a Ruby on Rails application for organization-based and age-based access control. It features:
- Organization membership and role-based permissions
- Age-based participation spaces and content filtering
- Parental consent workflow for minors
- Organization analytics and reporting

## Features
- **User Registration** with age verification and parental consent for users under 13
- **Organizations**: Create, join, and manage organizations
- **Roles**: Admin/member roles with permissions
- **Participation Spaces**: Age-group specific spaces within organizations
- **Activities**: Content within participation spaces, filtered by age
- **Analytics**: Admins can view member stats and recent activity

## Setup Instructions

1. **Clone the repository**
   ```sh
   git clone <your-repo-url>
   cd access_control_app
   ```

2. **Install dependencies**
   ```sh
   bundle install
   yarn install # if using JS dependencies
   ```

3. **Set up the database**
   ```sh
   rails db:setup
   # or, if you want to reset:
   # rails db:drop db:create db:migrate db:seed
   ```

4. **Run the server**
   ```sh
   rails server
   # or for development with Procfile:
   # bin/dev
   ```

5. **Access the app**
   - Visit [http://localhost:3000](http://localhost:3000) in your browser.

## Usage Flow
1. **Sign up** as a new user (parental consent required for under 13)
2. **Create an organization** (must be 18+)
3. **Join organizations** and request membership
4. **Admins** approve/reject membership requests
5. **Create participation spaces** for different age groups
6. **Create activities** within spaces
7. **View analytics** as an admin

## Notes
- Only users 18+ can create organizations
- Parental consent is enforced for users under 13
- All sensitive actions are protected by role and age-based policies

## Testing
- Run tests with:
  ```sh
  rails test
  ```

## License
MIT
