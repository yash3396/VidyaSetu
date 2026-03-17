# VidyaSetu Role System Implementation

## Overview
Simple Teacher/Student role system added without database or authentication.

---

## Files Modified

### 1. **public/views/landing.html**
**Changes:** Added role selection UI with radio buttons

**Location:** Before room name input field

**Code Added:**
```html
<!-- Role Selection -->
<div class="role-selector" style="margin-bottom: 16px; text-align: center;">
    <label style="display: block; margin-bottom: 8px; font-weight: 500; color: #fff;">Join as:</label>
    <div class="role-buttons" style="display: flex; gap: 12px; justify-content: center;">
        <label class="role-option" style="flex: 1; max-width: 150px;">
            <input type="radio" name="userRole" value="student" checked style="display: none;">
            <span class="role-btn" style="display: block; padding: 10px 20px; border: 2px solid #5658dd; border-radius: 6px; cursor: pointer; transition: all 0.3s; background: transparent; color: #fff;">
                <i class="fas fa-user-graduate"></i> Student
            </span>
        </label>
        <label class="role-option" style="flex: 1; max-width: 150px;">
            <input type="radio" name="userRole" value="teacher" style="display: none;">
            <span class="role-btn" style="display: block; padding: 10px 20px; border: 2px solid #5658dd; border-radius: 6px; cursor: pointer; transition: all 0.3s; background: transparent; color: #fff;">
                <i class="fas fa-chalkboard-teacher"></i> Teacher
            </span>
        </label>
    </div>
</div>
```

---

### 2. **public/views/newcall.html**
**Changes:** Same role selection UI as landing.html

**Location:** Before room name input field

---

### 3. **public/js/common.js**

#### A. Modified `joinRoom()` function
**Purpose:** Include role parameter in URL

**Before:**
```javascript
window.location.href = '/join/' + roomName;
```

**After:**
```javascript
// Get selected role
const selectedRole = document.querySelector('input[name="userRole"]:checked');
const role = selectedRole ? selectedRole.value : 'student';

// Include role in URL
window.location.href = '/join/' + roomName + '?role=' + role;
```

#### B. Added role selector styling logic
**Purpose:** Toggle button active state

**Code Added at end of file:**
```javascript
// #########################################################
// ROLE SELECTOR STYLING
// #########################################################

document.addEventListener('DOMContentLoaded', function() {
    const roleOptions = document.querySelectorAll('.role-option');
    
    roleOptions.forEach(option => {
        const radio = option.querySelector('input[type="radio"]');
        const btn = option.querySelector('.role-btn');
        
        // Set initial state
        if (radio.checked) {
            btn.style.background = '#5658dd';
            btn.style.color = '#fff';
        }
        
        // Handle click
        option.addEventListener('click', function() {
            // Reset all buttons
            roleOptions.forEach(opt => {
                const otherBtn = opt.querySelector('.role-btn');
                otherBtn.style.background = 'transparent';
                otherBtn.style.color = '#fff';
            });
            
            // Activate clicked button
            btn.style.background = '#5658dd';
            btn.style.color = '#fff';
        });
    });
});
```

---

### 4. **public/js/client.js**

#### A. Added role variable
**Location:** Line ~551 (with other peer variables)

**Code Added:**
```javascript
let myPeerRole = getPeerRole(); // Get role from URL (teacher/student)
```

#### B. Added `getPeerRole()` function
**Location:** After `generateRandomName()` function (~line 1205)

**Code Added:**
```javascript
/**
 * Get Peer Role from URL query params
 * @returns {string} Peer Role (teacher or student)
 */
function getPeerRole() {
    const role = getQueryParam('role');
    console.log('Peer role from URL:', role);
    // Default to student if not specified or invalid
    return (role === 'teacher' || role === 'student') ? role : 'student';
}
```

#### C. Modified button display logic
**Location:** ~line 1624 (displayElements for settings buttons)

**Changed:**
```javascript
// Settings buttons
displayElements([
    { element: activeRoomsBtn, display: buttons.settings.showActiveRoomsBtn },
    { element: micOptionsDiv, display: buttons.settings.showMicOptionsBtn || isPresenter },
    { element: captionEveryoneBtn, display: buttons.settings.showCaptionEveryoneBtn },
    { element: muteEveryoneBtn, display: buttons.settings.showMuteEveryoneBtn && myPeerRole === 'teacher' },
    { element: hideEveryoneBtn, display: buttons.settings.showHideEveryoneBtn && myPeerRole === 'teacher' },
    { element: ejectEveryoneBtn, display: buttons.settings.showEjectEveryoneBtn && myPeerRole === 'teacher' },
    { element: lockRoomBtn, display: buttons.settings.showLockRoomBtn && myPeerRole === 'teacher' },
    { element: unlockRoomBtn, display: buttons.settings.showUnlockRoomBtn && myPeerRole === 'teacher' },
    ...
]);
```

**Effect:** Only teachers see:
- Mute All button
- Hide Everyone button
- Eject Everyone button
- Lock/Unlock Room buttons

#### D. Modified `joinToChannel()` function
**Location:** ~line 2418

**Added:**
```javascript
console.log('User role:', myPeerRole);
sendToServer('join', {
    ...
    peer_role: myPeerRole,  // <-- Added this line
    ...
});
```

---

## How It Works

### 1. User Flow
1. User visits landing page or newcall page
2. Selects role: **Student** (default) or **Teacher**
3. Enters room name
4. Clicks "Join Room"
5. URL includes role: `/join/roomname?role=teacher` or `/join/roomname?role=student`

### 2. Role Detection
- `getPeerRole()` reads `?role=` from URL
- Defaults to `student` if not specified or invalid
- Stored in `myPeerRole` variable

### 3. UI Control
- Teacher role: Shows all control buttons
- Student role: Hides teacher-only buttons:
  - Mute All
  - Hide Everyone
  - Eject Everyone (Remove User)
  - Lock/Unlock Classroom

### 4. Role Transmission
- Role sent to server in `join` event as `peer_role`
- Server can access it but doesn't need to modify signaling logic
- Role is session-based (no persistence)

---

## Testing

### Test as Student:
1. Go to landing page
2. Select "Student" (default)
3. Enter room name: `test-room`
4. Join
5. Verify URL: `/join/test-room?role=student`
6. Check settings - should NOT see:
   - Mute All button
   - Remove User button
   - Lock Room button

### Test as Teacher:
1. Go to landing page
2. Select "Teacher"
3. Enter room name: `test-room`
4. Join
5. Verify URL: `/join/test-room?role=teacher`
6. Check settings - should see:
   - Mute All button
   - Remove User button
   - Lock Room button

### Test Mixed Room:
1. Open two browser windows
2. Window 1: Join as Teacher
3. Window 2: Join as Student (same room)
4. Verify:
   - Teacher sees all controls
   - Student doesn't see teacher controls
   - Both can communicate normally

---

## What Was NOT Modified

✅ **NOT changed:**
- `app/src/server.js` - No signaling logic modified
- Socket connection logic
- WebRTC peer connection logic
- Existing API routes
- Database (none used)
- Authentication (none added)

✅ **Preserved:**
- All existing WebRTC functionality
- Room joining/leaving
- Video/audio streaming
- Screen sharing
- Chat functionality
- File sharing

---

## Limitations

1. **No Persistence:** Role is session-based only
2. **No Validation:** Server doesn't enforce role permissions (client-side only)
3. **URL-Based:** Anyone can change `?role=teacher` in URL
4. **No Authentication:** No login required

---

## Future Enhancements (Optional)

If you want to add server-side validation later:

1. **Server-side role validation:**
   - Store roles in server memory (Map/Object)
   - Validate role on control actions
   - Reject unauthorized actions

2. **Room creator = Teacher:**
   - First person to join = automatic teacher
   - Others = students

3. **Password-protected teacher role:**
   - Teacher password in room settings
   - Validate before allowing teacher role

---

## Summary

✅ Role selection UI added to join pages  
✅ Role passed in URL query parameter  
✅ Role detected and stored in client  
✅ Teacher-only controls hidden for students  
✅ Role sent to server (available for future use)  
✅ No database or authentication required  
✅ WebRTC functionality unchanged  

**Result:** Simple, lightweight role system that works immediately without breaking existing features.
