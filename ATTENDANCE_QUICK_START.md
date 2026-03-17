# Roll Call Feature - Quick Start

## What It Does
Teachers can instantly download a formatted attendance list of all present students with one click.

---

## Files Changed (2 files)

```
public/views/client.html    ← Added "Take Roll Call" button
public/js/client.js          ← Added roll call logic (3 functions)
```

---

## How to Use

### As Teacher:

1. Join classroom as teacher
2. Click settings icon (⚙️)
3. Click "Take Roll Call" button
4. Choose format:
   - CSV (for Excel/Sheets)
   - TXT (for printing)
5. File downloads automatically!

### As Student:

Button is hidden - students can't see it.

---

## What Gets Downloaded

### File Name:
```
VidyaSetu_Attendance_[RoomName]_[Timestamp].csv
VidyaSetu_Attendance_[RoomName]_[Timestamp].txt
```

### Contents:
- Room name
- Date & time
- Total participants
- List of all present:
  - Name
  - Role (Teacher/Student)
  - Status (Present)

---

## Example Output

### CSV (opens in Excel):
```
VidyaSetu Classroom Attendance
Room: java-class
Date & Time: January 17, 2026, 10:30 AM
Total Participants: 4

No.,Name,Role,Status
1,"Prof. Sharma","teacher","Present (Teacher)"
2,"Amit","student","Present"
3,"Priya","student","Present"
4,"Rahul","student","Present"
```

### TXT (formatted document):
```
═══════════════════════════════════════════════════════
           VIDYASETU CLASSROOM ATTENDANCE              
═══════════════════════════════════════════════════════

Room Name:        java-class
Date & Time:      January 17, 2026, 10:30 AM
Total Present:    4

───────────────────────────────────────────────────────
  ATTENDANCE LIST
───────────────────────────────────────────────────────

  1. 👨‍🏫 Prof. Sharma
     Role: Teacher
     Status: Present (Teacher)

  2. 👨‍🎓 Amit
     Role: Student
     Status: Present

  3. 👨‍🎓 Priya
     Role: Student
     Status: Present

  4. 👨‍🎓 Rahul
     Role: Student
     Status: Present
```

---

## Technical Details

### How It Works:
1. Reads `allPeers` object (live WebRTC connections)
2. Adds teacher (self)
3. Sorts by role, then alphabetically
4. Formats as CSV or TXT
5. Triggers browser download

### No Server Required:
- Pure client-side
- No API calls
- No database
- Instant snapshot

---

## Testing

```bash
# 1. Restart server
node app/src/server.js

# 2. Open as teacher
http://localhost:3000/join/test?role=teacher

# 3. Open as students (different browsers/tabs)
http://localhost:3000/join/test?role=student

# 4. Teacher: Click settings → Take Roll Call
# 5. Download CSV or TXT
# 6. Verify all participants are listed
```

---

## Button Location

```
Settings Panel (⚙️)
├── Mute everyone
├── Hide everyone
├── Eject everyone
├── Take Roll Call      ← NEW! (Teacher only)
├── Lock room
└── Unlock room
```

---

## Code Added

### Button (client.html):
```html
<button id="takeRollCallBtn">
    <i class="fas fa-clipboard-check"></i> Take Roll Call
</button>
```

### Functions (client.js):
```javascript
takeRollCall()           // Main function
downloadRollCallCSV()    // CSV export
downloadRollCallTXT()    // TXT export
```

---

## Benefits

✅ **Saves Time:** 2 seconds vs 10 minutes  
✅ **Zero Errors:** No manual typing mistakes  
✅ **Professional:** Formatted documents  
✅ **Instant:** No waiting for server  
✅ **Multiple Formats:** CSV + TXT  
✅ **Timestamped:** Automatic date/time  
✅ **Sorted:** Teachers first, then alphabetical  

---

## Use Cases

- Daily attendance at class start
- Mid-class participation check
- End-of-class record
- Submit to administration
- Grading participation
- Multiple snapshots per session

---

## Restart & Test

```bash
# Stop server: Ctrl+C
# Start server:
node app/src/server.js

# Test URL:
http://localhost:3000
```

Done! 🎉
