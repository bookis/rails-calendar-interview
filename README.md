# Rails Calendar - Technical Interview

This is a simple calendar application showing the current week. Users can create events with a title, start time, and end time.

## Getting Started

```bash
bundle install
bin/rails db:migrate
bin/rails server
```

Visit `http://localhost:3000` to see the calendar.

## Your Tasks

You have three tasks to complete. Feel free to ask questions at any point.

---

### Task 1: Edit Events

Add the ability to edit existing events.

**Requirements:**
- Add a small edit icon (or button) to each event that appears on hover
- Clicking the edit icon should open the modal form pre-filled with the event's data
- After saving, the user should see a success message and the updated event

**Hints:**
- You'll need to add routes and controller actions
- Consider how to reuse the existing form partial
- Think about how the modal will know which event to edit

---

### Task 2: Event Attendees

Add attendees to events. Attendees are identified by their email address.

**Requirements:**
- Both the create and edit forms should have a field for attendees
- Attendees should be entered as a comma-separated list of email addresses
- Attendees should be stored and displayed with each event

**Considerations:**
- How will you model attendees in the database?
- How will you handle the comma-separated input in the form?

---

### Task 3: Notification System

Build a notification system to notify attendees when they're added to an event.

**Requirements:**
- Design a system that supports multiple notification adapters (email, SMS, Slack, etc.)
- For now, implement only a **logging adapter** that logs what notification would be sent
- The log should include: the recipient, the notification type/channel, and the message content
- When attendees are added to an event, a notification should be triggered

**Considerations:**
- How will you structure the code to easily add new adapters later?
- Where should the notification logic live?
- What information does each adapter need?

**Note:** You do not need to integrate with any actual notification services. The logging adapter should simply output to the Rails logger what *would* be sent.

---

## Evaluation

We're looking for:
- Clean, readable code
- Good object-oriented design
- Appropriate use of Rails conventions
- Thoughtful database design
- Clear communication of your thought process

Take your time, ask questions, and talk through your approach as you work.
