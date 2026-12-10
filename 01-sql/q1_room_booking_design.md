# Q1 · Room-booking table design

**Problem:** a `ProjectRoomBookings(roomNum, startTime, endTime, groupName)` table, with times as whole hours between 7 and 18, allows two errors. A booking can end before it starts, and a new booking can overlap an existing booking for the same room.

**Proposed design:** the table should enforce these conditions:

1. The start time is greater than or equal to 7 and less than 18.
2. The end time is greater than 7 and less than or equal to 18.
3. The start time is before the end time in each row.
4. A new booking's start time does not fall between the start and end times of bookings already entered for that room.
