# VidyaSetu Role System - Quick Reference

## Files Changed (5 files)

```
public/views/landing.html       ← Role selector UI
public/views/newcall.html        ← Role selector UI
public/js/common.js              ← URL with role parameter
public/js/client.js              ← Role detection + UI control
ROLE_SYSTEM_IMPLEMENTATION.md    ← Full documentation
```

---

## URL Format

```
Before: /join/roomname
After:  /join/roomname?role=student
        /join/roomname?role=teacher
```

---

## UI Changes

### Join Page (Before Join)
```
┌─────────────────────────────┐
│      Join as:               │
│  ┌─────────┐  ┌──────────┐ │
│  │ Student │  │ Teacher  │ │  ← New role selector
│  └─────────┘  └──────────┘ │
│                             │
│  Room Name: [_________]     │
│  [Join Room]                │
└─────────────────────────────┘
```

### Meeting Room (After Join)

**Teacher sees:**
```
Settings Menu:
├── Mute All          ✓ visible
├── Hide Everyone     ✓ visible
├── Remove User       ✓ visible
├── Lock Room         ✓ visible
└── Unlock Room       ✓ visible
```

**Student sees:**
```
Settings Menu:
├── Mute All          ✗ hidden
├── Hide Everyone     ✗ hidden
├── Remove User       ✗ hidden
├── Lock Room         ✗ hidden
└── Unlock Room       ✗ hidden
```

---

## Code Snippets

### 1. Get Role from URL (client.js)
```javascript
function getPeerRole() {
    const role = getQueryParam('role');
    return (role === 'teacher' || role === 'student') ? role : 'student';
}
```

### 2. Pass Role in URL (common.js)
```javascript
const role = document.querySelector('input[name="userRole"]:checked').value;
window.location.href = '/join/' + roomName + '?role=' + role;
```

### 3. Control UI Based on Role (client.js)
```javascript
{ element: muteEveryoneBtn, display: buttons.settings.showMuteEveryoneBtn && myPeerRole === 'teacher' }
{ element: lockRoomBtn, display: buttons.settings.showLockRoomBtn && myPeerRole === 'teacher' }
```

### 4. Send Role to Server (client.js)
```javascript
sendToServer('join', {
    peer_name: myPeerName,
    peer_role: myPeerRole,  // ← Role included
    ...
});
```

---

## Testing Commands

### Quick Test
```bash
# 1. Restart server
node app/src/server.js

# 2. Open browser
http://localhost:3000

# 3. Test URLs directly:
http://localhost:3000/join/test?role=teacher
http://localhost:3000/join/test?role=student
```

### Browser Console Check
```javascript
// In meeting room, open console and type:
console.log('My role:', myPeerRole);
// Should show: "teacher" or "student"
```

---

## Teacher-Only Controls

| Control | Button ID | Visible to Teacher | Visible to Student |
|---------|-----------|-------------------|-------------------|
| Mute All | `muteEveryoneBtn` | ✓ Yes | ✗ No |
| Hide Everyone | `hideEveryoneBtn` | ✓ Yes | ✗ No |
| Eject Everyone | `ejectEveryoneBtn` | ✓ Yes | ✗ No |
| Lock Room | `lockRoomBtn` | ✓ Yes | ✗ No |
| Unlock Room | `unlockRoomBtn` | ✓ Yes | ✗ No |

---

## Default Behavior

- **No role specified:** Defaults to `student`
- **Invalid role:** Defaults to `student`
- **Valid roles:** `teacher` or `student` only

---

## What's NOT Changed

✅ WebRTC signaling  
✅ Socket connections  
✅ Video/audio streaming  
✅ Screen sharing  
✅ Chat functionality  
✅ File sharing  
✅ Existing routes  
✅ Server logic  

---

## Restart Server

```bash
# Stop current server (Ctrl+C)
# Then run:
node app/src/server.js
```

---

## Done! 🎉

The role system is now active. Test it by:
1. Restart server
2. Open landing page
3. Select Teacher or Student
4. Join a room
5. Check if controls appear correctly
